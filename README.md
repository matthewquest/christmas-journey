# A Christmas Journey

An English, widescreen deck about Christmas customs. This repository publishes that deck first. The agent skill that will create and revise decks in the same form is specified here, and will be added when it actually works.

**[Download the deck (v15)](decks/christmas-journey/Christmas_Journey_15_Stops_v15_Professional_Layout_Final.pptx)**

## 这是什么

`A Christmas Journey` 是一份 15 页的英文演示文稿，宽屏。正文用短句讲圣诞季的时令、习俗和各地差异，并给画面配上地点与年份。

当前仓库里可以拿走的成品是 **v15**。Skill 还没有放进来。`.cursor/skills/` 里只有说明，没有可被调用的 `SKILL.md`。

## 文稿里的主题

文件共 15 页。相邻几页会重复同一组主题，一页里也会同时出现多个主题，所以页码并不等于「第 N 站」。文稿里按出现顺序能读到这些章节：

1. The Christmas Season
2. Counting Down to Christmas
3. Santa Claus
4. The Christmas Tree
5. Ornaments & Keepsakes
6. Wreaths & Garlands
7. Christmas Markets
8. Carols & Festive Lights
9. Food & Togetherness
10. The Sleigh & Reindeer
11. Rudolph
12. Chimneys & Stockings
13. Gifts & Greetings
14. Christmas Around the World

后部页面有结束语：Merry Christmas。

画面字幕里能直接读到的出处，记在 [ATTRIBUTION.md](ATTRIBUTION.md)。

## 怎么打开

用 PowerPoint、Keynote 或 LibreOffice Impress 打开：

`decks/christmas-journey/Christmas_Journey_15_Stops_v15_Professional_Layout_Final.pptx`

这份文件大约 91MB，里面嵌了大量图片。GitHub 单文件上限是 100MB，所以下一版如果继续变大，不要直接提交进 Git 历史，放到 Release，或改用 Git LFS。规则写在 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 仓库结构

```text
decks/christmas-journey/     已发布的文稿。v15 文件发布后不再改内容
docs/skill.md                未来 skill 的约定：做什么、不做什么、放在哪
docs/roadmap.md              从「只有文稿」到「skill 可用」的顺序
ATTRIBUTION.md               文稿字幕里出现的画面与出处
NOTICE                       许可盖住什么、盖不住什么
.cursor/skills/              skill 的预定位置。能用之后才加入 SKILL.md
```

机器可读的版本指针在 [decks/christmas-journey/deck.yml](decks/christmas-journey/deck.yml)。

## 许可

本仓库对**有权许可的原创文字和编排**使用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。

嵌入的照片、绘画和图书页面多数是第三方作品。CC BY 4.0 **不**把这些素材重新许可出去。使用、改作或再发布前，先看 [NOTICE](NOTICE) 和 [ATTRIBUTION.md](ATTRIBUTION.md)。

以后放进 `.cursor/skills/` 的说明和脚本，打算单独使用 MIT。在那部分真正加入之前，仓库里没有这份代码许可。

## 参与

改文稿、补出处、讨论 skill 怎么写，见 [CONTRIBUTING.md](CONTRIBUTING.md)。行为约定见 [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)。
