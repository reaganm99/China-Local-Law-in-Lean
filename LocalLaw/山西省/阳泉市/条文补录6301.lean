import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第十二条（节选）　住宅小区成立业主大会后，应当按照规定划转业主交存的住宅专项维修资金，
明示办理依据核对
-/
def check_28d1f0f418bf_12 : Rule :=
  ⟨"住宅小区成立业主大会后，应当", false, "按照规定", "划转业主交存的住宅专项维修资金", .rules, false⟩
theorem rule_28d1f0f418bf_12 (e : Evidence) :
    review check_28d1f0f418bf_12 e = .met ↔ observed check_28d1f0f418bf_12 e :=
  met_iff check_28d1f0f418bf_12 e
example : tests check_28d1f0f418bf_12 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第二十九条（节选）　新建物业应当按照规定配建物业管理用房和其他配套设施设备。
明示办理依据核对
-/
def check_464a96bedbd1_29 : Rule :=
  ⟨"新建物业应当", false, "按照规定", "配建物业管理用房和其他配套设施设备", .rules, false⟩
theorem rule_464a96bedbd1_29 (e : Evidence) :
    review check_464a96bedbd1_29 e = .met ↔ observed check_464a96bedbd1_29 e :=
  met_iff check_464a96bedbd1_29 e
example : tests check_464a96bedbd1_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
