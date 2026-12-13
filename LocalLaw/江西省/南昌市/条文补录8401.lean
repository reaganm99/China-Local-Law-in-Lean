import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第四条（节选）　市、县(区)人民政府负责本行政区域内历史文化名城的保护和管理工作，
属地管辖及办理职责核对
-/
def check_1b54e1fab548_4 : Rule :=
  ⟨"市、县(区)人民政府", .ordinary, some "本行政区域内", "历史文化名城的保护和管理工作"⟩
theorem rule_1b54e1fab548_4 (e : Evidence) :
    review check_1b54e1fab548_4 e = .responsible ↔ withinRemit check_1b54e1fab548_4 e :=
  responsible_iff check_1b54e1fab548_4 e
example : tests check_1b54e1fab548_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第十七条（节选）　机场、港口、火车站、长途汽车站等单位负责辖区内环境卫生、服务设施、公共秩序的管理工作。
属地管辖及办理职责核对
-/
def check_9618c25b6bd6_17 : Rule :=
  ⟨"机场、港口、火车站、长途汽车站等单位", .ordinary, some "辖区内", "环境卫生、服务设施、公共秩序的管理工作"⟩
theorem rule_9618c25b6bd6_17 (e : Evidence) :
    review check_9618c25b6bd6_17 e = .responsible ↔ withinRemit check_9618c25b6bd6_17 e :=
  responsible_iff check_9618c25b6bd6_17 e
example : tests check_9618c25b6bd6_17 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
