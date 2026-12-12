import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第六条（节选）　户外广告牌、电子广告屏、候车亭、公共汽车和轨道交通车辆以及建设工地围挡的管理单位，应当按照规定刊播、展示生活垃圾分类和减量公益广告。
明示办理依据核对
-/
def check_2c29fa8beeac_6 : Rule :=
  ⟨"户外广告牌、电子广告屏、候车亭、公共汽车和轨道交通车辆以及建设工地围挡的管理单位，应当", false, "按照规定", "刊播、展示生活垃圾分类和减量公益广告", .rules, false⟩
theorem rule_2c29fa8beeac_6 (e : Evidence) :
    review check_2c29fa8beeac_6 e = .met ↔ observed check_2c29fa8beeac_6 e :=
  met_iff check_2c29fa8beeac_6 e
example : tests check_2c29fa8beeac_6 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
