import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第十七条（节选）　对于信用记录良好的企业，可以按照规定降低涉企保证金比例、分期收缴。
可选办理依据核对
-/
def check_2395f509a9ed_17 : Rule :=
  ⟨"对于信用记录良好的企业，可以", true, "按照规定", "降低涉企保证金比例、分期收缴", .rules, false⟩
theorem rule_2395f509a9ed_17 (e : Evidence) :
    review check_2395f509a9ed_17 e = .met ↔ observed check_2395f509a9ed_17 e :=
  met_iff check_2395f509a9ed_17 e
example : tests check_2395f509a9ed_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第三十九条（节选）　户外广告牌、电子广告屏、候车亭、公共汽车和轨道交通车辆以及建设工地围挡的管理单位，应当按照规定刊播、展示生活垃圾分类和减量公益广告。
明示办理依据核对
-/
def check_bf401be61809_39 : Rule :=
  ⟨"户外广告牌、电子广告屏、候车亭、公共汽车和轨道交通车辆以及建设工地围挡的管理单位，应当", false, "按照规定", "刊播、展示生活垃圾分类和减量公益广告", .rules, false⟩
theorem rule_bf401be61809_39 (e : Evidence) :
    review check_bf401be61809_39 e = .met ↔ observed check_bf401be61809_39 e :=
  met_iff check_bf401be61809_39 e
example : tests check_bf401be61809_39 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
