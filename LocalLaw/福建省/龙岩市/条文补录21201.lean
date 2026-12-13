import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第三十四条（节选）　本条例所称中小学校、幼儿园建设用地是指各类中小学校、幼儿园的建筑用地、运动场地、绿化用地、家长接送区和临时停车区等现有用地和规划用地。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7629b2acbbe3_34 : Rule := ⟨"本条例所称中小学校、幼儿园建设用地", "各类中小学校、幼儿园的建筑用地、运动场地、绿化用地、家长接送区和临时停车区等现有用地和规划用地"⟩
def included_7629b2acbbe3_34 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7629b2acbbe3_34.term = .yes ∧
  r.description check_7629b2acbbe3_34.meaning = .yes
theorem rule_7629b2acbbe3_34 (r : Review) (h : included_7629b2acbbe3_34 r) :
    assess check_7629b2acbbe3_34 r = .conflict ↔ r.usage check_7629b2acbbe3_34.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7629b2acbbe3_34 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7629b2acbbe3_34 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
