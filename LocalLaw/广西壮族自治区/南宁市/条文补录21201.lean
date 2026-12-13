import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第五条（节选）　市、县（市、区）人民政府商务部门是本市会展业的主管部门，负责会展行业的促进、指导、服务和管理等工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b283db976a91_5 : Rule := ⟨"本市会展业的主管部门", "市、县（市、区）人民政府商务部门"⟩
def included_b283db976a91_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b283db976a91_5.term = .yes ∧
  r.description check_b283db976a91_5.meaning = .yes
theorem rule_b283db976a91_5 (r : Review) (h : included_b283db976a91_5 r) :
    assess check_b283db976a91_5 r = .conflict ↔ r.usage check_b283db976a91_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b283db976a91_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b283db976a91_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第四条（节选）　市、县（市、区）人民政府民政部门是本行政区域居家社区养老服务工作的主管部门，负责居家社区养老服务的监督管理和指导推进工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ee41caa27c41_4 : Rule := ⟨"本行政区域居家社区养老服务工作的主管部门", "市、县（市、区）人民政府民政部门"⟩
def included_ee41caa27c41_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ee41caa27c41_4.term = .yes ∧
  r.description check_ee41caa27c41_4.meaning = .yes
theorem rule_ee41caa27c41_4 (r : Review) (h : included_ee41caa27c41_4 r) :
    assess check_ee41caa27c41_4 r = .conflict ↔ r.usage check_ee41caa27c41_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ee41caa27c41_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ee41caa27c41_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
