import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第十条（节选）　市人民代表大会及其常务委员会通过建立立法咨询专家库、立法联系点等途径，完善地方立法支持体系，
列明手段与对应事项核对
-/
def check_31c058ae6067_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过", ["建立立法咨询专家库", "立法联系点"], "途径", "完善地方立法支持体系"⟩
theorem rule_31c058ae6067_10 (e : Evidence) :
    review check_31c058ae6067_10 e = .listed ↔ matched check_31c058ae6067_10 e :=
  listed_iff check_31c058ae6067_10 e
example : tests check_31c058ae6067_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
