import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第十一条（节选）　常务委员会通过年度立法计划、专项立法计划和地方立法项目规划储备库等形式，统筹安排立法工作。
列明手段与对应事项核对
-/
def check_e95efa563557_11 : Rule :=
  ⟨"常务委员会通过", ["年度立法计划", "专项立法计划和地方立法项目规划储备库"], "形式", "统筹安排立法工作"⟩
theorem rule_e95efa563557_11 (e : Evidence) :
    review check_e95efa563557_11 e = .listed ↔ matched check_e95efa563557_11 e :=
  listed_iff check_e95efa563557_11 e
example : tests check_e95efa563557_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
