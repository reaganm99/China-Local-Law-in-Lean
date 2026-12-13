import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第七十二条（节选）　探索创建适合市场主体的法治宣传新模式，采取以案释法、场景互动等方式提升法治宣传效能。
列明手段与对应事项核对
-/
def check_09cb5b8524e2_72 : Rule :=
  ⟨"探索创建适合市场主体的法治宣传新模式，采取", ["以案释法", "场景互动"], "方式", "提升法治宣传效能"⟩
theorem rule_09cb5b8524e2_72 (e : Evidence) :
    review check_09cb5b8524e2_72 e = .listed ↔ matched check_09cb5b8524e2_72 e :=
  listed_iff check_09cb5b8524e2_72 e
example : tests check_09cb5b8524e2_72 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
