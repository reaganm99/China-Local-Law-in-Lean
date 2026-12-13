import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第二条（节选）　本市城市规划区内停车场的规划、建设、管理和使用，以及机动车和非机动车停放管理活动，适用本条例。
直接适用与事项核对
-/
def check_e272a4ac54cd_2 : Rule :=
  ⟨some "本市城市规划区内", "停车场的规划、建设、管理和使用，以及机动车和非机动车停放管理活动", .direct, "本条例", false⟩
theorem rule_e272a4ac54cd_2 (e : Evidence) :
    review check_e272a4ac54cd_2 e = expected check_e272a4ac54cd_2 ↔ applies check_e272a4ac54cd_2 e :=
  conclusion_iff check_e272a4ac54cd_2 e
example : tests check_e272a4ac54cd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第四十六条（节选）　市辖县（市）停车场的规划、建设、管理和使用，以及机动车和非机动车停放管理活动，可以参照本条例执行。
可选参照与事项核对
-/
def check_e272a4ac54cd_46 : Rule :=
  ⟨none, "市辖县（市）停车场的规划、建设、管理和使用，以及机动车和非机动车停放管理活动", .optional, "本条例执行", false⟩
theorem rule_e272a4ac54cd_46 (e : Evidence) :
    review check_e272a4ac54cd_46 e = expected check_e272a4ac54cd_46 ↔ applies check_e272a4ac54cd_46 e :=
  conclusion_iff check_e272a4ac54cd_46 e
example : tests check_e272a4ac54cd_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第二十八条（节选）　国家机关、社会团体、企事业单位内部使用的文化体育设施的开放、服务和管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_95eacf9f6f5d_28 : Rule :=
  ⟨none, "国家机关、社会团体、企事业单位内部使用的文化体育设施的开放、服务和管理", .optional, "本条例执行", false⟩
theorem rule_95eacf9f6f5d_28 (e : Evidence) :
    review check_95eacf9f6f5d_28 e = expected check_95eacf9f6f5d_28 ↔ applies check_95eacf9f6f5d_28 e :=
  conclusion_iff check_95eacf9f6f5d_28 e
example : tests check_95eacf9f6f5d_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第七十六条（节选）　市人民代表大会及其常务委员会作出有关法规性质的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_7e25c278474b_76 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规性质的决定", .direct, "本条例的有关规定", true⟩
theorem rule_7e25c278474b_76 (e : Evidence) :
    review check_7e25c278474b_76 e = expected check_7e25c278474b_76 ↔ applies check_7e25c278474b_76 e :=
  conclusion_iff check_7e25c278474b_76 e
example : tests check_7e25c278474b_76 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
