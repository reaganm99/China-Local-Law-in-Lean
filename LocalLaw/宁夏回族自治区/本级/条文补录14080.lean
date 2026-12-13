import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第二十五条（节选）　自治区人民政府农业行政主管部门负责全区承包合同的管理工作；
属地管辖及办理职责核对
-/
def check_5a3e4f3f5065_25 : Rule :=
  ⟨"自治区人民政府农业行政主管部门", .ordinary, some "全区", "承包合同的管理工作"⟩
theorem rule_5a3e4f3f5065_25 (e : Evidence) :
    review check_5a3e4f3f5065_25 e = .responsible ↔ withinRemit check_5a3e4f3f5065_25 e :=
  responsible_iff check_5a3e4f3f5065_25 e
example : tests check_5a3e4f3f5065_25 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
