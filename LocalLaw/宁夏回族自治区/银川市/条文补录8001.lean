import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第二条（节选）　法律、法规对古树名木、义务植树另有规定的，从其规定。
另有规定援引核对
-/
def check_9a474c6cf8a8_2 : Rule :=
  ⟨"", "法律、法规对古树名木、义务植树另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_9a474c6cf8a8_2 (e : Evidence) :
    review check_9a474c6cf8a8_2 e = branch check_9a474c6cf8a8_2 ↔ matched check_9a474c6cf8a8_2 e :=
  branch_iff check_9a474c6cf8a8_2 e
example : tests check_9a474c6cf8a8_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第十七条（节选）　除法律法规另有规定外，公共机构应当将已有信息系统数据向智慧城市大数据平台迁移，并实现数据共享应用。
另有规定例外核对
-/
def check_92b08fe211a7_17 : Rule :=
  ⟨"除", "法律法规另有规定", "外，公共机构应当将已有信息系统数据向智慧城市大数据平台迁移，并实现数据共享应用", .law, [.regulation], false⟩
theorem rule_92b08fe211a7_17 (e : Evidence) :
    review check_92b08fe211a7_17 e = branch check_92b08fe211a7_17 ↔ matched check_92b08fe211a7_17 e :=
  branch_iff check_92b08fe211a7_17 e
example : tests check_92b08fe211a7_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第七条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_2ce60144cea6_7 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_2ce60144cea6_7 (e : Evidence) :
    review check_2ce60144cea6_7 e = branch check_2ce60144cea6_7 ↔ matched check_2ce60144cea6_7 e :=
  branch_iff check_2ce60144cea6_7 e
example : tests check_2ce60144cea6_7 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
