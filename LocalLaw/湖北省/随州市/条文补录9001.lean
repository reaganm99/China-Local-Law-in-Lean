import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第十九条（节选）　对存续状态较好、具有市场潜力和发展优势的青铜器、漆器制作技艺等非物质文化遗产代表性项目，可以借助生产、流通等手段，实行生产性保护，
可选手段及所属事项核对
-/
def check_8fa10b9555eb_19 : Rule :=
  ⟨"对存续状态较好、具有市场潜力和发展优势的青铜器、漆器制作技艺等非物质文化遗产代表性项目，可以借助", ["生产", "流通"], "手段", "实行生产性保护"⟩
theorem rule_8fa10b9555eb_19 (e : Evidence) :
    review check_8fa10b9555eb_19 e = .listed ↔ matched check_8fa10b9555eb_19 e :=
  listed_iff check_8fa10b9555eb_19 e
example : tests check_8fa10b9555eb_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
