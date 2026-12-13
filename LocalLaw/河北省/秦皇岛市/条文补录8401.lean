import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处按照各自职责负责辖区内促进国际一流旅游城市建设工作。
属地管辖及办理职责核对
-/
def check_c2c9a1e27bee_5 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", .division, some "辖区内", "促进国际一流旅游城市建设工作"⟩
theorem rule_c2c9a1e27bee_5 (e : Evidence) :
    review check_c2c9a1e27bee_5 e = .responsible ↔ withinRemit check_c2c9a1e27bee_5 e :=
  responsible_iff check_c2c9a1e27bee_5 e
example : tests check_c2c9a1e27bee_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
