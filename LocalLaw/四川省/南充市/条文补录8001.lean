import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第三十二条（节选）　违反本实施办法规定的行为，法律法规另有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_ca9bca9bef45_32 : Rule :=
  ⟨"违反本实施办法规定的行为，", "法律法规另有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_ca9bca9bef45_32 (e : Evidence) :
    review check_ca9bca9bef45_32 e = branch check_ca9bca9bef45_32 ↔ matched check_ca9bca9bef45_32 e :=
  branch_iff check_ca9bca9bef45_32 e
example : tests check_ca9bca9bef45_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_5e3af66f11c0_34 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_5e3af66f11c0_34 (e : Evidence) :
    review check_5e3af66f11c0_34 e = branch check_5e3af66f11c0_34 ↔ matched check_5e3af66f11c0_34 e :=
  branch_iff check_5e3af66f11c0_34 e
example : tests check_5e3af66f11c0_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规另有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_9f4dbcbcf9e2_43 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规另有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_9f4dbcbcf9e2_43 (e : Evidence) :
    review check_9f4dbcbcf9e2_43 e = branch check_9f4dbcbcf9e2_43 ↔ matched check_9f4dbcbcf9e2_43 e :=
  branch_iff check_9f4dbcbcf9e2_43 e
example : tests check_9f4dbcbcf9e2_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第二条（节选）　红色资源中涉及英雄烈士保护、文物保护、历史文化街区和历史建筑保护、档案管理等，法律法规已经有规定的，适用其规定。
另有规定援引核对
-/
def check_fc50e20508c1_2 : Rule :=
  ⟨"红色资源中涉及英雄烈士保护、文物保护、历史文化街区和历史建筑保护、档案管理等，", "法律法规已经有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_fc50e20508c1_2 (e : Evidence) :
    review check_fc50e20508c1_2 e = branch check_fc50e20508c1_2 ↔ matched check_fc50e20508c1_2 e :=
  branch_iff check_fc50e20508c1_2 e
example : tests check_fc50e20508c1_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
