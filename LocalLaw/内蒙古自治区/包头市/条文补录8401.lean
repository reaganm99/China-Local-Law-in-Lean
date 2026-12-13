import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第三十八条（节选）　市、旗县区人民政府卫生行政主管部门负责本行政区域内农村牧区生活饮用水卫生的检测、监督工作，
属地管辖及办理职责核对
-/
def check_dd076b7da067_38 : Rule :=
  ⟨"市、旗县区人民政府卫生行政主管部门", .ordinary, some "本行政区域内", "农村牧区生活饮用水卫生的检测、监督工作"⟩
theorem rule_dd076b7da067_38 (e : Evidence) :
    review check_dd076b7da067_38 e = .responsible ↔ withinRemit check_dd076b7da067_38 e :=
  responsible_iff check_dd076b7da067_38 e
example : tests check_dd076b7da067_38 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
