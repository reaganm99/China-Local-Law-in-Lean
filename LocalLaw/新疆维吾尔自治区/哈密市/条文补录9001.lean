import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第二十三条（节选）　市、区（县）文旅行政部门对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，可以采取培养后继人才、扶持传承基地等方式，实行传承性保护。
可选手段及所属事项核对
-/
def check_982e49a788dd_23 : Rule :=
  ⟨"市、区（县）文旅行政部门对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，可以采取", ["培养后继人才", "扶持传承基地"], "方式", "实行传承性保护"⟩
theorem rule_982e49a788dd_23 (e : Evidence) :
    review check_982e49a788dd_23 e = .listed ↔ matched check_982e49a788dd_23 e :=
  listed_iff check_982e49a788dd_23 e
example : tests check_982e49a788dd_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
