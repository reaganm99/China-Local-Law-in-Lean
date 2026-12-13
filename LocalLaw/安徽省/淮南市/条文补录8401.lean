import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第四条（节选）　街道办事处、乡镇人民政府按照职责分工，负责辖区内城市市容和环境卫生监督管理工作。
属地管辖及办理职责核对
-/
def check_8c9f6a70c9f2_4 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .division, some "辖区内", "城市市容和环境卫生监督管理工作"⟩
theorem rule_8c9f6a70c9f2_4 (e : Evidence) :
    review check_8c9f6a70c9f2_4 e = .responsible ↔ withinRemit check_8c9f6a70c9f2_4 e :=
  responsible_iff check_8c9f6a70c9f2_4 e
example : tests check_8c9f6a70c9f2_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
