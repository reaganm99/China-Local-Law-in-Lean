import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第六十条（节选）　县级市、区人民政府负责本行政区域内拆迁安置房小区物业管理的领导、协调、考核工作，
属地管辖及办理职责核对
-/
def check_0ff0fc08b1af_60 : Rule :=
  ⟨"县级市、区人民政府", .ordinary, some "本行政区域内", "拆迁安置房小区物业管理的领导、协调、考核工作"⟩
theorem rule_0ff0fc08b1af_60 (e : Evidence) :
    review check_0ff0fc08b1af_60 e = .responsible ↔ withinRemit check_0ff0fc08b1af_60 e :=
  responsible_iff check_0ff0fc08b1af_60 e
example : tests check_0ff0fc08b1af_60 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第六条（节选）　镇人民政府、街道办事处具体负责本辖区内社区戒毒康复工作。
属地管辖及办理职责核对
-/
def check_53e35a4c877b_6 : Rule :=
  ⟨"镇人民政府、街道办事处", .specific, some "本辖区内", "社区戒毒康复工作"⟩
theorem rule_53e35a4c877b_6 (e : Evidence) :
    review check_53e35a4c877b_6 e = .responsible ↔ withinRemit check_53e35a4c877b_6 e :=
  responsible_iff check_53e35a4c877b_6 e
example : tests check_53e35a4c877b_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
