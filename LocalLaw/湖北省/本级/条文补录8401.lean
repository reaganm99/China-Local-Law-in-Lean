import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第五条（节选）　省人民政府有关部门按照职责分工负责开发区的具体指导、管理和服务工作。
机构职责及分工核对
-/
def check_6bc1d3a5fdd7_5 : Rule :=
  ⟨"省人民政府有关部门", .division, none, "开发区的具体指导、管理和服务工作"⟩
theorem rule_6bc1d3a5fdd7_5 (e : Evidence) :
    review check_6bc1d3a5fdd7_5 e = .responsible ↔ withinRemit check_6bc1d3a5fdd7_5 e :=
  responsible_iff check_6bc1d3a5fdd7_5 e
example : tests check_6bc1d3a5fdd7_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第十三条（节选）　测绘行政主管部门和房产行政主管部门按照职责分工负责房产测绘及成果应用的监督管理。
机构职责及分工核对
-/
def check_ee0d4604dfa3_13 : Rule :=
  ⟨"测绘行政主管部门和房产行政主管部门", .division, none, "房产测绘及成果应用的监督管理"⟩
theorem rule_ee0d4604dfa3_13 (e : Evidence) :
    review check_ee0d4604dfa3_13 e = .responsible ↔ withinRemit check_ee0d4604dfa3_13 e :=
  responsible_iff check_ee0d4604dfa3_13 e
example : tests check_ee0d4604dfa3_13 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
