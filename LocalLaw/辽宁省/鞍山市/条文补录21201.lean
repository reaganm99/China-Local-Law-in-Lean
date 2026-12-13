import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第十九条（节选）　本市燃气经营包括管道燃气经营、瓶装燃气经营、燃气汽车加气站经营以及其他燃气经营。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8474f0cee302_19 : Rule := ⟨"本市燃气经营", "管道燃气经营、瓶装燃气经营、燃气汽车加气站经营以及其他燃气经营"⟩
def included_8474f0cee302_19 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8474f0cee302_19.term = .yes ∧
  r.description check_8474f0cee302_19.meaning = .yes
theorem rule_8474f0cee302_19 (r : Review) (h : included_8474f0cee302_19 r) :
    assess check_8474f0cee302_19 r = .conflict ↔ r.usage check_8474f0cee302_19.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8474f0cee302_19 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8474f0cee302_19 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第四十二条（节选）　市政基础设施包括交通系统（包括道路、桥梁、隧道、地下通道、天桥等）、供电系统、燃气系统、给排水系统、通信系统、供热系统、防洪系统、污水处理厂、垃圾填埋场等及其附属设施。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d40a66d9fc36_42 : Rule := ⟨"市政基础设施", "交通系统（包括道路、桥梁、隧道、地下通道、天桥等）、供电系统、燃气系统、给排水系统、通信系统、供热系统、防洪系统、污水处理厂、垃圾填埋场等及其附属设施"⟩
def included_d40a66d9fc36_42 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d40a66d9fc36_42.term = .yes ∧
  r.description check_d40a66d9fc36_42.meaning = .yes
theorem rule_d40a66d9fc36_42 (r : Review) (h : included_d40a66d9fc36_42 r) :
    assess check_d40a66d9fc36_42 r = .conflict ↔ r.usage check_d40a66d9fc36_42.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d40a66d9fc36_42 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d40a66d9fc36_42 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
