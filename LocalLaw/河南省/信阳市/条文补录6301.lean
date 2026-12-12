import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第十二条（节选）　大中型公共场所的公共停车场应当按照相关标准设置并标明无障碍停车位，
明示办理依据核对
-/
def check_878f8b2750ab_12 : Rule :=
  ⟨"大中型公共场所的公共停车场应当", false, "按照相关标准", "设置并标明无障碍停车位", .standard, false⟩
theorem rule_878f8b2750ab_12 (e : Evidence) :
    review check_878f8b2750ab_12 e = .met ↔ observed check_878f8b2750ab_12 e :=
  met_iff check_878f8b2750ab_12 e
example : tests check_878f8b2750ab_12 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
