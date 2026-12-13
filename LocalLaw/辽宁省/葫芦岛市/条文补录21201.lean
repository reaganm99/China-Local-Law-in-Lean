import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第四十七条（节选）　家庭厨余垃圾是指居民家庭日常生活过程中产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐性垃圾；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9309fe406a6e_47 : Rule := ⟨"家庭厨余垃圾", "居民家庭日常生活过程中产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐性垃圾"⟩
def included_9309fe406a6e_47 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9309fe406a6e_47.term = .yes ∧
  r.description check_9309fe406a6e_47.meaning = .yes
theorem rule_9309fe406a6e_47 (r : Review) (h : included_9309fe406a6e_47 r) :
    assess check_9309fe406a6e_47 r = .conflict ↔ r.usage check_9309fe406a6e_47.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9309fe406a6e_47 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9309fe406a6e_47 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
