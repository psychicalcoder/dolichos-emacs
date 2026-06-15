;;; -*- lexical-binding: t -*-

(leaf gptel
  :quelpa
  (transient
   :fetcher github
   :repo "magit/transient")
  (gptel :repo "karthink/gptel" :fetcher github)
  :require t
  :config
  (setq gptel-model "gemma3n:latest"
	gptel-backend (gptel-make-openai "OpenWebUI"
			:host "icdslab14:8080"
			:protocol "http"
			:key "sk-377f46bcdbbd484394635009e0e1d115"
			:endpoint "/api/chat/completions"
			:stream t
			:models '("gemma3n:latest" "deepseek-r1:1.5b" "llama3.2:latest"))))

(provide 'dolichos-ai)
