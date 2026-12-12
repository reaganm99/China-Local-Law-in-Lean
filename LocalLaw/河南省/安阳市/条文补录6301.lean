import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第十七条（节选）　城管执法人员进行执法活动，应当按规定着装，
明示办理依据核对
-/
def check_075d1a84ec31_17 : Rule :=
  ⟨"城管执法人员进行执法活动，应当", false, "按规定", "着装", .rules, false⟩
theorem rule_075d1a84ec31_17 (e : Evidence) :
    review check_075d1a84ec31_17 e = .met ↔ observed check_075d1a84ec31_17 e :=
  met_iff check_075d1a84ec31_17 e
example : tests check_075d1a84ec31_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第十条（节选）　双方订立合同时应当依照有关规定明确各方的消防安全责任。
明示办理依据核对
-/
def check_ed58b16a7439_10 : Rule :=
  ⟨"双方订立合同时应当", false, "依照有关规定", "明确各方的消防安全责任", .rules, false⟩
theorem rule_ed58b16a7439_10 (e : Evidence) :
    review check_ed58b16a7439_10 e = .met ↔ observed check_ed58b16a7439_10 e :=
  met_iff check_ed58b16a7439_10 e
example : tests check_ed58b16a7439_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
