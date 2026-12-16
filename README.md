# البنية التحتية لصناعة المحتوى

مستودع فيه أدوات مجانية مفتوحة المصدر بنستخدمها في صناعة المحتوى: من الفكرة والسكريبت لحد الصوت والصورة وإنتاج الفيديو.

كل الأدوات هنا مجانية بالكامل ومفتوحة المصدر. الرخص المسموح بيها: MIT أو Apache-2.0 أو GPL.

## المجلدات

| المجلد | بيعمل إيه |
| --- | --- |
| Scripts | التفكير والبحث وكتابة السكريبت |
| Audio | تحويل النص لكلام، تنظيف الصوت، التفريغ |
| Visuals | توليد الصور، إزالة الخلفية، المعالجة |
| Video_Automation | المونتاج البرمجي، الترجمة، إنتاج الفيديو، وقوالب جاهزة |

## خط سير العمل: فيديو واحد من الأول للآخر

الترتيب ده هو اللي بنمشي عليه في أي فيديو جديد، وكل خطوة مربوطة بأدواتها من المستودع:

1. **الفكرة** — بنسأل موديل محلي عندنا يشيل الورقة البيضا: [Ollama](https://github.com/ollama/ollama) أو [llama.cpp](https://github.com/ggml-org/llama.cpp) لو الجهاز ضعيف.
2. **البحث** — نجمع مصادر حقيقية قبل ما نكتب كلمة: [STORM](https://github.com/stanford-oval/storm) للبحث وبناء المسودة، و[Transformers](https://github.com/huggingface/transformers) للتلخيص والترجمة، و[youtube-transcript-api](https://github.com/jdepoix/youtube-transcript-api) لو المصدر فيديو موجود.
3. **السكريبت** — [LangChain](https://github.com/langchain-ai/langchain) يربط الخطوات: بحث، ثم كتابة، ثم مراجعة، وأي موديل من [Ollama](https://github.com/ollama/ollama) يكتب النص النهائي.
4. **الصوت** — تحويل السكريبت لكلام بـ [Kokoro](https://github.com/hexgrad/kokoro) أو [piper1-gpl](https://github.com/OHF-Voice/piper1-gpl)، وتنظيف المستوى بـ [pydub](https://github.com/jiaaro/pydub) و[Pedalboard](https://github.com/spotify/pedalboard)، والتأكد من النص بـ [Whisper](https://github.com/openai/whisper) أو [faster-whisper](https://github.com/SYSTRAN/faster-whisper).
5. **الصورة** — توليد الصور والكادرات بـ [ComfyUI](https://github.com/Comfy-Org/ComfyUI)، شيل الخلفية بـ [rembg](https://github.com/danielgatis/rembg)، أي معالجة أو كتابة نص على الصورة بـ [OpenCV](https://github.com/opencv/opencv)، والمخططات بـ [Excalidraw](https://github.com/excalidraw/excalidraw).
6. **المونتاج** — [FFmpeg](https://github.com/FFmpeg/FFmpeg) يعمل القص والدمج والرندر، و[MoviePy](https://github.com/Zulko/moviepy) لما نحتاج منطق برمجي في التركيب، و[Shotcut](https://github.com/mltframework/shotcut) للتعديل اليدوي، و[LosslessCut](https://github.com/mifi/lossless-cut) للقص السريع من غير إعادة ترميز.
7. **الترجمة والكابشن** — [Whisper](https://github.com/openai/whisper) يطلع التوقيتات، و[Subtitle Edit](https://github.com/SubtitleEdit/subtitleedit) يراجع ويظبط الملف، وFFmpeg يحرق الكابشن على الفيديو.
8. **النشر** — FFmpeg يطلع النسخة النهائية بالمقاس والجودة المطلوبة، ومن [youtube-transcript-api](https://github.com/jdepoix/youtube-transcript-api) نجيب نص أي فيديو منشور لإعادة استخدامه.

## كل الأدوات (23 أداة)

| # | الأداة | المجلد | وظيفتها في سطر | اللينك |
| --- | --- | --- | --- | --- |
| 1 | Ollama | Scripts | تشغيل موديلات لغوية على جهازنا من غير اشتراك | [لينك](https://github.com/ollama/ollama) |
| 2 | llama.cpp | Scripts | نفس الشغل بس أخف وأسرع على الأجهزة الضعيفة | [لينك](https://github.com/ggml-org/llama.cpp) |
| 3 | Transformers | Scripts | مكتبة موديلات للتلخيص والترجمة والتصنيف | [لينك](https://github.com/huggingface/transformers) |
| 4 | LangChain | Scripts | ربط الموديل بخطوات وأدوات بالترتيب | [لينك](https://github.com/langchain-ai/langchain) |
| 5 | STORM | Scripts | بحث من مصادر متعددة وبناء مسودة موثقة | [لينك](https://github.com/stanford-oval/storm) |
| 6 | Whisper | Audio | تفريغ صوتي دقيق وأساس الكابشن | [لينك](https://github.com/openai/whisper) |
| 7 | faster-whisper | Audio | نفس التفريغ بس أسرع وأقل ذاكرة | [لينك](https://github.com/SYSTRAN/faster-whisper) |
| 8 | piper1-gpl | Audio | تحويل نص لكلام سريع ومحلي | [لينك](https://github.com/OHF-Voice/piper1-gpl) |
| 9 | Kokoro | Audio | صوت TTS طبيعي وحجمه صغير | [لينك](https://github.com/hexgrad/kokoro) |
| 10 | eSpeak NG | Audio | محرك كلام بسيط للاختبار السريع | [لينك](https://github.com/espeak-ng/espeak-ng) |
| 11 | Pedalboard | Audio | تطبيع المستوى وفلتر وتقليل ضوضاء | [لينك](https://github.com/spotify/pedalboard) |
| 12 | pydub | Audio | قص ودمج وتغيير صيغ الصوت بكود بسيط | [لينك](https://github.com/jiaaro/pydub) |
| 13 | RVC WebUI | Audio | تحويل صوت لصوت تاني بموافقة صاحبه | [لينك](https://github.com/RVC-Project/Retrieval-based-Voice-Conversion-WebUI) |
| 14 | ComfyUI | Visuals | توليد صور بنظام عقد محلياً | [لينك](https://github.com/Comfy-Org/ComfyUI) |
| 15 | rembg | Visuals | إزالة خلفية الصور دفعة واحدة | [لينك](https://github.com/danielgatis/rembg) |
| 16 | OpenCV | Visuals | قص وتحجيم وكتابة نص على الصور والفيديو | [لينك](https://github.com/opencv/opencv) |
| 17 | Excalidraw | Visuals | رسم مخططات وشرح سريع للفيديوهات | [لينك](https://github.com/excalidraw/excalidraw) |
| 18 | FFmpeg | Video_Automation | قص ودمج وضغط وتحويل وحرق كابشن | [لينك](https://github.com/FFmpeg/FFmpeg) |
| 19 | MoviePy | Video_Automation | مونتاج بكود بايثون: كليب وصوت ونص | [لينك](https://github.com/Zulko/moviepy) |
| 20 | Shotcut | Video_Automation | مونتاج بواجهة رسومية للتعديل اليدوي | [لينك](https://github.com/mltframework/shotcut) |
| 21 | LosslessCut | Video_Automation | قص سريع من غير إعادة ترميز | [لينك](https://github.com/mifi/lossless-cut) |
| 22 | Subtitle Edit | Video_Automation | تعديل وترجمة ومزامنة ملفات الترجمة | [لينك](https://github.com/SubtitleEdit/subtitleedit) |
| 23 | youtube-transcript-api | Video_Automation | سحب نص فيديو موجود للبحث أو إعادة الاستخدام | [لينك](https://github.com/jdepoix/youtube-transcript-api) |

## أول مشروع نبدأه

أول مشروع: فيديو رأسي 30 ثانية عن البوت، بالترتيب ده:

1. سكريبت قصير من [Ollama](https://github.com/ollama/ollama) بعد بحث بـ [STORM](https://github.com/stanford-oval/storm).
2. تعليق صوتي بـ [Kokoro](https://github.com/hexgrad/kokoro)، وتنظيف بـ [Pedalboard](https://github.com/spotify/pedalboard).
3. كادرات: b-roll حقيقي + صورة أو اتنين من [ComfyUI](https://github.com/Comfy-Org/ComfyUI) بعد [rembg](https://github.com/danielgatis/rembg).
4. كابشن من [Whisper](https://github.com/openai/whisper) ومراجعة في [Subtitle Edit](https://github.com/SubtitleEdit/subtitleedit).
5. رندر بـ FFmpeg من القالب الجاهز.

### إزاي بنستدعي القوالب

- **على جهازنا:** انسخ `Video_Automation/render_vertical.sh` جنب ملفات المشروع، وحط الخام والتعليق الصوتي والـSRT في مجلد `input`، وشغّل:
  ```bash
  bash Video_Automation/render_vertical.sh input/broll.mp4 input/voice.wav input/subs.srt output/final.mp4
  ```
- **على سيرفرات GitHub ببلاش:** القالب `.github/workflows/render.yml` موجود في المستودع. من تبويب Actions اختار `render-vertical-video` ثم Run workflow وحدّد مسارات الملفات. المستودع لازم يكون عام عشان الساعات تبقى مجانية.

## قواعد المستودع

- كل أداة مذكورة هنا اتأكدنا من وجود مستودعها الرسمي على GitHub وقت الإضافة (ديسمبر 2026).
- ممنوع أي أداة مدفوعة أو باشتراك.
- ممنوع أي مفتاح أو توكن أو كلمة سر في أي ملف. الإعدادات الحساسة تتخزن في الخزنة، مش هنا.
- اللينكات كلها للمستودع الرسمي على GitHub.

## أدوات اتشالت وليه

- `yt-dlp` — رخصته Unlicense، مش من الرخص المسموحة هنا.
- `coqui-ai/TTS` — رخصته MPL-2.0.
- `rhasspy/piper` — المستودع متوقف (archived)، وبديله `piper1-gpl` موجود في مجلد الصوت.
- `open-webui` و `audacity` و `ultimatevocalremovergui` — الرخصة مش واضحة على GitHub (NOASSERTION)، فما أضفناهاش.
- `FFmpeg` رخصته LGPL-2.1 أو GPL-2.0 حسب البناء، وأضفناه لأنه أساس أي مونتاج برمجي.
