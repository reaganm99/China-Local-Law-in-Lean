import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第三条（节选）　本条例所称商品条码，是国际商品流通领域通用的，由一组规则排列的条、空及其对应字符组成，用来表示商品生产者、商品名称等信息的标记。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a64179e8574b_3 : Rule := ⟨"商品条码", "国际商品流通领域通用的，由一组规则排列的条、空及其对应字符组成，用来表示商品生产者、商品名称等信息的标记"⟩
def included_a64179e8574b_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a64179e8574b_3.term = .yes ∧
  r.description check_a64179e8574b_3.meaning = .yes
theorem rule_a64179e8574b_3 (r : Review) (h : included_a64179e8574b_3 r) :
    assess check_a64179e8574b_3 r = .conflict ↔ r.usage check_a64179e8574b_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a64179e8574b_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a64179e8574b_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
