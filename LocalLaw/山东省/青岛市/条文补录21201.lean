import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《青岛市应缴公物处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181
原文节选
第三条（节选）　市和各区(市)财政部门是应缴公物处理管理工作的行政主管机关，按照规定的职责权限负责应缴公物处理的管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d24206c59446_3 : Rule := ⟨"应缴公物处理管理工作的行政主管机关", "市和各区(市)财政部门"⟩
def included_d24206c59446_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d24206c59446_3.term = .yes ∧
  r.description check_d24206c59446_3.meaning = .yes
theorem rule_d24206c59446_3 (r : Review) (h : included_d24206c59446_3 r) :
    assess check_d24206c59446_3 r = .conflict ↔ r.usage check_d24206c59446_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d24206c59446_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d24206c59446_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第六十七条（节选）　本条例所称入胶州湾河流是指直接入湾的海泊河、李村河、板桥坊河、楼山河、白沙河、墨水河、羊毛沟河、大沽河、跃进河、洋河、漕汶河、岛耳河、龙泉河、九曲河、辛安后河、辛安前河、南辛安前河、镰湾河；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d42550b1628a_67 : Rule := ⟨"本条例所称入胶州湾河流", "直接入湾的海泊河、李村河、板桥坊河、楼山河、白沙河、墨水河、羊毛沟河、大沽河、跃进河、洋河、漕汶河、岛耳河、龙泉河、九曲河、辛安后河、辛安前河、南辛安前河、镰湾河"⟩
def included_d42550b1628a_67 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d42550b1628a_67.term = .yes ∧
  r.description check_d42550b1628a_67.meaning = .yes
theorem rule_d42550b1628a_67 (r : Review) (h : included_d42550b1628a_67 r) :
    assess check_d42550b1628a_67 r = .conflict ↔ r.usage check_d42550b1628a_67.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d42550b1628a_67 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d42550b1628a_67 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
