import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第十一条（节选）　市人民代表大会及其常务委员会通过建立立法咨询专家库、基层立法联系点、立法研究基地等途径，完善地方立法支持体系。
列明手段与对应事项核对
-/
def check_f3d48d5c2350_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过", ["建立立法咨询专家库", "基层立法联系点", "立法研究基地"], "途径", "完善地方立法支持体系"⟩
theorem rule_f3d48d5c2350_11 (e : Evidence) :
    review check_f3d48d5c2350_11 e = .listed ↔ matched check_f3d48d5c2350_11 e :=
  listed_iff check_f3d48d5c2350_11 e
example : tests check_f3d48d5c2350_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
