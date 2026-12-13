import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第四条（节选）　市、区县人民政府负责本行政区域内居民住宅区消防工作，
属地管辖及办理职责核对
-/
def check_077758eb21d3_4 : Rule :=
  ⟨"市、区县人民政府", .ordinary, some "本行政区域内", "居民住宅区消防工作"⟩
theorem rule_077758eb21d3_4 (e : Evidence) :
    review check_077758eb21d3_4 e = .responsible ↔ withinRemit check_077758eb21d3_4 e :=
  responsible_iff check_077758eb21d3_4 e
example : tests check_077758eb21d3_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
