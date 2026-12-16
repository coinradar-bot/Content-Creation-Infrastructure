# Video_Automation — المونتاج وإنتاج الفيديو

| الأداة | الرخصة | بنستخدمها في إيه |
| --- | --- | --- |
| [FFmpeg](https://github.com/FFmpeg/FFmpeg) | LGPL-2.1 / GPL-2.0 حسب البناء | العمود الفقري: قص، دمج، ضغط، تحويل صيغ، تركيب صوت وكابشن محروق. |
| [MoviePy](https://github.com/Zulko/moviepy) | MIT | مونتاج بكود بايثون: تركيب كليب + صوت + نص + مؤثرات بسيطة. |
| [Shotcut](https://github.com/mltframework/shotcut) | GPL-3.0 | مونتاج بواجهة رسومية لما نحتاج تعديل يدوي دقيق. |
| [LosslessCut](https://github.com/mifi/lossless-cut) | GPL-2.0 | قص سريع من غير إعادة ترميز، من غير فقدان جودة. |
| [Subtitle Edit](https://github.com/SubtitleEdit/subtitleedit) | MIT | تعديل وترجمة ومزامنة ملفات الترجمة. |
| [youtube-transcript-api](https://github.com/jdepoix/youtube-transcript-api) | MIT | سحب نص فيديو موجود للبحث أو إعادة الاستخدام. |

## القوالب الجاهزة

- `render_vertical.sh` — ياخد فيديو خام + تعليق صوتي + ملف ترجمة SRT، ويطلع فيديو رأسياً 1080×1920 بالكابشن محروق على الصوت.
- `../.github/workflows/render.yml` — يشغّل نفس السكريبت على سيرفرات GitHub ببلاش (Actions) في المستودعات العامة، ويرفع الفيديو كـ artifact.

## طريقة التشغيل

```bash
bash Video_Automation/render_vertical.sh input/broll.mp4 input/voice.wav input/subs.srt output/final.mp4
```

مفيش أي مفتاح أو سر مطلوب في أي خطوة.
