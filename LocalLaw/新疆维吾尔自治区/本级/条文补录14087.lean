import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第五条（节选）　自治区交通运输主管部门负责全区公路建设工程质量监督管理工作；
属地管辖及办理职责核对
-/
def check_296239ff5565_5 : Rule :=
  ⟨"自治区交通运输主管部门", .ordinary, some "全区", "公路建设工程质量监督管理工作"⟩
theorem rule_296239ff5565_5 (e : Evidence) :
    review check_296239ff5565_5 e = .responsible ↔ withinRemit check_296239ff5565_5 e :=
  responsible_iff check_296239ff5565_5 e
example : tests check_296239ff5565_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第五条（节选）　自治区人民政府住房和城乡建设行政主管部门，负责全区城市房屋权属登记工作的监督管理。
属地管辖及办理职责核对
-/
def check_9305dbd0e8f0_5 : Rule :=
  ⟨"自治区人民政府住房和城乡建设行政主管部门", .ordinary, some "全区", "城市房屋权属登记工作的监督管理"⟩
theorem rule_9305dbd0e8f0_5 (e : Evidence) :
    review check_9305dbd0e8f0_5 e = .responsible ↔ withinRemit check_9305dbd0e8f0_5 e :=
  responsible_iff check_9305dbd0e8f0_5 e
example : tests check_9305dbd0e8f0_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
