import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第四条（节选）　有农业的区、县人民政府农村集体资产管理工作行政主管部门和乡、镇人民政府，负责本行政区域内农村集体资产管理工作的指导和监督。
属地管辖及办理职责核对
-/
def check_3983896a840e_4 : Rule :=
  ⟨"有农业的区、县人民政府农村集体资产管理工作行政主管部门和乡、镇人民政府", .ordinary, some "本行政区域内", "农村集体资产管理工作的指导和监督"⟩
theorem rule_3983896a840e_4 (e : Evidence) :
    review check_3983896a840e_4 e = .responsible ↔ withinRemit check_3983896a840e_4 e :=
  responsible_iff check_3983896a840e_4 e
example : tests check_3983896a840e_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
