import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第十六条（节选）　井盖、雨箅等设施出现堵塞、破损、移位、塌陷、丢失或者其他安全隐患的，所有权人或者管理人应当按照规定设置警示标志等防护措施，
明示办理依据核对
-/
def check_b29cbe1416e3_16 : Rule :=
  ⟨"井盖、雨箅等设施出现堵塞、破损、移位、塌陷、丢失或者其他安全隐患的，所有权人或者管理人应当", false, "按照规定", "设置警示标志等防护措施", .rules, false⟩
theorem rule_b29cbe1416e3_16 (e : Evidence) :
    review check_b29cbe1416e3_16 e = .met ↔ observed check_b29cbe1416e3_16 e :=
  met_iff check_b29cbe1416e3_16 e
example : tests check_b29cbe1416e3_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
