import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第九条（节选）　凤凰山省级自然保护区核心保护区内的古茶树，按照自然保护地相关法律、行政法规进行保护。
转引依据与办理记录
-/
def check_c1244ccf90f3_9 : Rule :=
  ⟨"凤凰山省级自然保护区核心保护区内的古茶树，", "自然保护地相关法律、行政法规", "进行保护", .direct⟩
theorem rule_c1244ccf90f3_9 (e : Evidence) :
    documented check_c1244ccf90f3_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_c1244ccf90f3_9.matter = .yes ∧
      e.identified check_c1244ccf90f3_9.basis = .yes ∧ e.fits check_c1244ccf90f3_9.matter check_c1244ccf90f3_9.basis = .yes ∧
      condition check_c1244ccf90f3_9.mode e = true ∧ e.performed check_c1244ccf90f3_9.basis check_c1244ccf90f3_9.action = .yes :=
  documented_iff check_c1244ccf90f3_9 e
example : tests check_c1244ccf90f3_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第六条（节选）　鼓励市、县（区）依法成立志愿服务联合会，发挥其枢纽作用，履行引领、联合、服务、促进职责，按照章程规定，做好志愿服务活动开展的指导和服务协调工作，维护志愿服务组织、志愿服务队伍和志愿者的合法权益，凝聚志愿服务力量，推进志愿服务事业发展。
转引依据与办理记录
-/
def check_5a4520f509c9_6 : Rule :=
  ⟨"鼓励市、县（区）依法成立志愿服务联合会，发挥其枢纽作用，履行引领、联合、服务、促进职责，", "章程规定", "做好志愿服务活动开展的指导和服务协调工作，维护志愿服务组织、志愿服务队伍和志愿者的合法权益，凝聚志愿服务力量，推进志愿服务事业发展", .direct⟩
theorem rule_5a4520f509c9_6 (e : Evidence) :
    documented check_5a4520f509c9_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_5a4520f509c9_6.matter = .yes ∧
      e.identified check_5a4520f509c9_6.basis = .yes ∧ e.fits check_5a4520f509c9_6.matter check_5a4520f509c9_6.basis = .yes ∧
      condition check_5a4520f509c9_6.mode e = true ∧ e.performed check_5a4520f509c9_6.basis check_5a4520f509c9_6.action = .yes :=
  documented_iff check_5a4520f509c9_6 e
example : tests check_5a4520f509c9_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
