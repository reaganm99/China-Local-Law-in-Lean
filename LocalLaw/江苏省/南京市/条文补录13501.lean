import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第八十七条（节选）　本条例适用范围之外的物业管理及其监督活动参照本条例执行。
参照依据与可比性记录
-/
def check_0d36b2fd5de1_87 : Rule :=
  ⟨"本条例适用范围之外的物业管理及其监督活动", "本条例", "执行", .reference⟩
theorem rule_0d36b2fd5de1_87 (e : Evidence) :
    documented check_0d36b2fd5de1_87 e = true ↔ e.sameVersion = true ∧ e.inScope check_0d36b2fd5de1_87.matter = .yes ∧
      e.identified check_0d36b2fd5de1_87.basis = .yes ∧ e.fits check_0d36b2fd5de1_87.matter check_0d36b2fd5de1_87.basis = .yes ∧
      condition check_0d36b2fd5de1_87.mode e = true ∧ e.performed check_0d36b2fd5de1_87.basis check_0d36b2fd5de1_87.action = .yes :=
  documented_iff check_0d36b2fd5de1_87 e
example : tests check_0d36b2fd5de1_87 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第五十三条（节选）　农村企业、公共设施、公益事业以及集中新建的农村房屋等建设项目，应当在相关行政主管部门的指导和监督下，按照国家建设相关法律、法规进行，验收合格方可交付使用。
转引依据与办理记录
-/
def check_6d2f56e34b06_53 : Rule :=
  ⟨"农村企业、公共设施、公益事业以及集中新建的农村房屋等建设项目，应当在相关行政主管部门的指导和监督下，", "国家建设相关法律、法规", "进行，验收合格方可交付使用", .direct⟩
theorem rule_6d2f56e34b06_53 (e : Evidence) :
    documented check_6d2f56e34b06_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_6d2f56e34b06_53.matter = .yes ∧
      e.identified check_6d2f56e34b06_53.basis = .yes ∧ e.fits check_6d2f56e34b06_53.matter check_6d2f56e34b06_53.basis = .yes ∧
      condition check_6d2f56e34b06_53.mode e = true ∧ e.performed check_6d2f56e34b06_53.basis check_6d2f56e34b06_53.action = .yes :=
  documented_iff check_6d2f56e34b06_53 e
example : tests check_6d2f56e34b06_53 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
