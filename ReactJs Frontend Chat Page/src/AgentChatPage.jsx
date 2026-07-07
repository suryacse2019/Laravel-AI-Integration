import React, { useState, useRef, useEffect } from "react";
import { Send, Loader2, Trash2, RadioTower, PackageSearch } from "lucide-react";

/**
 * AgentChatPage
 * ---------------------------------------------------------
 * Chat UI wired to the Laravel Gemini agent endpoint.
 *
 * POST {API_ENDPOINT}
 * Body:     { "message": "...", "history": [...] }
 * Response: {
 *   "reply": "...",
 *   "used_tool": true|false,
 *   "data": [ { id, name, category, price, stock, sku }, ... ] | null
 * }
 * ---------------------------------------------------------
 */

const API_ENDPOINT = "http://localhost:8000/api/chat"; // <-- your Laravel agent route

export default function AgentChatPage() {
  const [messages, setMessages] = useState([
    {
      id: crypto.randomUUID(),
      role: "agent",
      text: "Signal established. Ask me anything — I can also search the product catalog.",
      time: timestamp(),
      data: null,
    },
  ]);
  const [input, setInput] = useState("");
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);

  const scrollRef = useRef(null);
  const textareaRef = useRef(null);

  useEffect(() => {
    scrollRef.current?.scrollTo({ top: scrollRef.current.scrollHeight, behavior: "smooth" });
  }, [messages, loading]);

  useEffect(() => {
    if (textareaRef.current) {
      textareaRef.current.style.height = "0px";
      textareaRef.current.style.height = Math.min(textareaRef.current.scrollHeight, 160) + "px";
    }
  }, [input]);

  function timestamp() {
    return new Date().toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" });
  }

  async function sendMessage() {
    const trimmed = input.trim();
    if (!trimmed || loading) return;

    const userMsg = { id: crypto.randomUUID(), role: "user", text: trimmed, time: timestamp(), data: null };
    const nextMessages = [...messages, userMsg];
    setMessages(nextMessages);
    setInput("");
    setError(null);
    setLoading(true);

    try {
      const res = await fetch(API_ENDPOINT, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Accept: "application/json",
        },
        body: JSON.stringify({
          message: trimmed,
          history: nextMessages.map(({ role, text }) => ({ role, text })),
        }),
      });

      if (!res.ok) throw new Error(`Server responded ${res.status}`);

      const result = await res.json();
      const replyText = result.reply ?? "No response field found in API result.";

      setMessages((prev) => [
        ...prev,
        {
          id: crypto.randomUUID(),
          role: "agent",
          text: replyText,
          time: timestamp(),
          data: result.used_tool ? result.data : null,
        },
      ]);
    } catch (err) {
      setError(err.message || "Could not reach the agent API.");
    } finally {
      setLoading(false);
    }
  }

  function handleKeyDown(e) {
    if (e.key === "Enter" && !e.shiftKey) {
      e.preventDefault();
      sendMessage();
    }
  }

  function clearChat() {
    setMessages([
      {
        id: crypto.randomUUID(),
        role: "agent",
        text: "Channel cleared. Ready for a new prompt.",
        time: timestamp(),
        data: null,
      },
    ]);
    setError(null);
  }

  return (
    <div className="flex h-screen w-full flex-col bg-[#12161A] font-sans text-[#EDEBE4]">
      <style>{`
        @import url('https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@500;600;700&family=Inter:wght@400;500;600&family=JetBrains+Mono:wght@400;500&display=swap');
        .font-display { font-family: 'Space Grotesk', sans-serif; }
        .font-body { font-family: 'Inter', sans-serif; }
        .font-mono { font-family: 'JetBrains Mono', monospace; }
        @keyframes pulseDot {
          0%, 100% { opacity: 1; box-shadow: 0 0 0 0 rgba(125,226,196,0.55); }
          50% { opacity: 0.6; box-shadow: 0 0 0 6px rgba(125,226,196,0); }
        }
        .signal-dot { animation: pulseDot 2s ease-in-out infinite; }
        @keyframes bounce1 { 0%,80%,100%{transform:translateY(0)} 40%{transform:translateY(-4px)} }
        .dot-1 { animation: bounce1 1.2s infinite ease-in-out; }
        .dot-2 { animation: bounce1 1.2s infinite ease-in-out 0.15s; }
        .dot-3 { animation: bounce1 1.2s infinite ease-in-out 0.3s; }
        .scrollbar-thin::-webkit-scrollbar { width: 6px; }
        .scrollbar-thin::-webkit-scrollbar-thumb { background: #2A3138; border-radius: 4px; }
        textarea:focus { outline: none; }
      `}</style>

      {/* Header */}
      <header className="flex items-center justify-between border-b border-[#22282E] px-6 py-4">
        <div className="flex items-center gap-3">
          <div className="relative flex h-2.5 w-2.5 items-center justify-center">
            <span className="signal-dot absolute h-2.5 w-2.5 rounded-full bg-[#7DE2C4]"></span>
          </div>
          <div>
            <h1 className="font-display text-lg font-semibold tracking-tight text-[#EDEBE4]">
              Agent Console
            </h1>
            <p className="font-mono text-[11px] text-[#6B7278]">agent_01 · gemini bridge</p>
          </div>
        </div>
        <button
          onClick={clearChat}
          className="flex items-center gap-1.5 rounded-md border border-[#2A3138] px-3 py-1.5 font-mono text-xs text-[#9AA0A6] transition-colors hover:border-[#3A424A] hover:text-[#EDEBE4]"
        >
          <Trash2 size={13} />
          clear
        </button>
      </header>

      {/* Messages */}
      <div ref={scrollRef} className="scrollbar-thin flex-1 overflow-y-auto px-6 py-6">
        <div className="mx-auto flex max-w-2xl flex-col gap-5">
          {messages.map((m) => (
            <MessageBubble key={m.id} message={m} />
          ))}

          {loading && (
            <div className="flex items-start gap-3">
              <AgentAvatar />
              <div className="rounded-2xl rounded-tl-sm bg-[#1B2126] px-4 py-3">
                <div className="flex gap-1">
                  <span className="dot-1 h-1.5 w-1.5 rounded-full bg-[#6B7278]"></span>
                  <span className="dot-2 h-1.5 w-1.5 rounded-full bg-[#6B7278]"></span>
                  <span className="dot-3 h-1.5 w-1.5 rounded-full bg-[#6B7278]"></span>
                </div>
              </div>
            </div>
          )}

          {error && (
            <div className="mx-auto rounded-md border border-[#4A2A2A] bg-[#231818] px-4 py-2 font-mono text-xs text-[#E8A0A0]">
              connection_error: {error}
            </div>
          )}
        </div>
      </div>

      {/* Input bar */}
      <div className="border-t border-[#22282E] px-6 py-4">
        <div className="mx-auto flex max-w-2xl items-end gap-3 rounded-xl border border-[#2A3138] bg-[#171B1F] px-4 py-3 focus-within:border-[#3D4750]">
          <span className="font-mono pb-1 text-[#7DE2C4] select-none">&gt;</span>
          <textarea
            ref={textareaRef}
            value={input}
            onChange={(e) => setInput(e.target.value)}
            onKeyDown={handleKeyDown}
            rows={1}
            placeholder="Ask anything, or try: show electronics under 3000"
            className="font-body max-h-40 flex-1 resize-none bg-transparent text-sm leading-6 text-[#EDEBE4] placeholder-[#5B6167]"
          />
          <button
            onClick={sendMessage}
            disabled={loading || !input.trim()}
            className="flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-[#7DE2C4] text-[#0F1417] transition-opacity disabled:opacity-30"
          >
            {loading ? <Loader2 size={15} className="animate-spin" /> : <Send size={15} />}
          </button>
        </div>
        <p className="mx-auto mt-2 max-w-2xl font-mono text-[10px] text-[#4E545A]">
          enter to send · shift+enter for new line
        </p>
      </div>
    </div>
  );
}

function AgentAvatar() {
  return (
    <div className="mt-0.5 flex h-7 w-7 shrink-0 items-center justify-center rounded-md bg-[#1B2126] border border-[#2A3138]">
      <RadioTower size={13} className="text-[#7DE2C4]" />
    </div>
  );
}

function MessageBubble({ message }) {
  const isUser = message.role === "user";
  return (
    <div className={`flex items-start gap-3 ${isUser ? "flex-row-reverse" : ""}`}>
      {!isUser && <AgentAvatar />}
      <div className={`flex max-w-[85%] flex-col ${isUser ? "items-end" : "items-start"}`}>
        <div
          className={`whitespace-pre-wrap px-4 py-3 text-[14px] leading-6 font-body ${
            isUser
              ? "rounded-2xl rounded-tr-sm bg-[#F2A65A] text-[#1A140C]"
              : "rounded-2xl rounded-tl-sm bg-[#1B2126] text-[#EDEBE4]"
          }`}
        >
          {message.text}
        </div>

        
        <span className="mt-1 px-1 font-mono text-[10px] text-[#565C62]">
          {isUser ? "you" : "agent_01"} · {message.time}
        </span>
      </div>
    </div>
  );
}

function ProductTable({ products }) {
  return (
    <div className="mt-2 w-full overflow-hidden rounded-xl border border-[#2A3138] bg-[#171B1F]">
      <div className="flex items-center gap-2 border-b border-[#2A3138] px-4 py-2">
        <PackageSearch size={13} className="text-[#7DE2C4]" />
        <span className="font-mono text-[11px] text-[#9AA0A6]">
          {products.length} result{products.length > 1 ? "s" : ""} from catalog
        </span>
      </div>
      <div className="scrollbar-thin overflow-x-auto">
        <table className="w-full text-left text-[13px]">
          <thead>
            <tr className="font-mono text-[10px] uppercase tracking-wide text-[#6B7278]">
              <th className="px-4 py-2 font-medium">Name</th>
              <th className="px-4 py-2 font-medium">Category</th>
              <th className="px-4 py-2 font-medium">Price</th>
              <th className="px-4 py-2 font-medium">Stock</th>
              <th className="px-4 py-2 font-medium">SKU</th>
            </tr>
          </thead>
          <tbody>
            {products.map((p) => (
              <tr key={p.id} className="border-t border-[#22282E] font-body text-[#EDEBE4]">
                <td className="px-4 py-2">{p.name}</td>
                <td className="px-4 py-2 text-[#9AA0A6]">{p.category}</td>
                <td className="px-4 py-2 text-[#7DE2C4]">₹{Number(p.price).toFixed(2)}</td>
                <td className="px-4 py-2 text-[#9AA0A6]">{p.stock}</td>
                <td className="px-4 py-2 font-mono text-[11px] text-[#6B7278]">{p.sku}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}