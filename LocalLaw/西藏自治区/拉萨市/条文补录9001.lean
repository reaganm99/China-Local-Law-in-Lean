import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第二十八条（节选）　代表应通过视察、专题调研等活动，深入实际，
列明手段与对应事项核对
-/
def check_fc288d91b5cd_28 : Rule :=
  ⟨"代表应通过", ["视察", "专题调研"], "活动", "深入实际"⟩
theorem rule_fc288d91b5cd_28 (e : Evidence) :
    review check_fc288d91b5cd_28 e = .listed ↔ matched check_fc288d91b5cd_28 e :=
  listed_iff check_fc288d91b5cd_28 e
example : tests check_fc288d91b5cd_28 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
