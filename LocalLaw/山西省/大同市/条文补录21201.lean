import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第二十七条（节选）　煤矿采矿权人的法定代表人是煤炭资源开发利用和保护的第一责任人。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a58592d3c24a_27 : Rule := ⟨"煤炭资源开发利用和保护的第一责任人", "煤矿采矿权人的法定代表人"⟩
def included_a58592d3c24a_27 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a58592d3c24a_27.term = .yes ∧
  r.description check_a58592d3c24a_27.meaning = .yes
theorem rule_a58592d3c24a_27 (r : Review) (h : included_a58592d3c24a_27 r) :
    assess check_a58592d3c24a_27 r = .conflict ↔ r.usage check_a58592d3c24a_27.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a58592d3c24a_27 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a58592d3c24a_27 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第十五条（节选）　电梯使用单位是电梯安全的责任主体，电梯使用单位的主要负责人是电梯安全的第一责任人，对本单位使用的电梯安全负责。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_939d1fcd30ea_15 : Rule := ⟨"电梯安全的责任主体", "电梯使用单位"⟩
def included_939d1fcd30ea_15 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_939d1fcd30ea_15.term = .yes ∧
  r.description check_939d1fcd30ea_15.meaning = .yes
theorem rule_939d1fcd30ea_15 (r : Review) (h : included_939d1fcd30ea_15 r) :
    assess check_939d1fcd30ea_15 r = .conflict ↔ r.usage check_939d1fcd30ea_15.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_939d1fcd30ea_15 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_939d1fcd30ea_15 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第二条（节选）　恒山风景名胜区是国家级风景名胜区，包括恒山景区、悬空寺景区、点将台景区、城关景区、天赐沟景区、龙盆峪景区、大川岭景区、上桦岭景区、千佛岭景区、西河口景区、汤头温泉景区、凌云口景区、神溪景区。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3c85cd6c83a1_2 : Rule := ⟨"恒山风景名胜区是国家级风景名胜区", "恒山景区、悬空寺景区、点将台景区、城关景区、天赐沟景区、龙盆峪景区、大川岭景区、上桦岭景区、千佛岭景区、西河口景区、汤头温泉景区、凌云口景区、神溪景区"⟩
def included_3c85cd6c83a1_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3c85cd6c83a1_2.term = .yes ∧
  r.description check_3c85cd6c83a1_2.meaning = .yes
theorem rule_3c85cd6c83a1_2 (r : Review) (h : included_3c85cd6c83a1_2 r) :
    assess check_3c85cd6c83a1_2 r = .conflict ↔ r.usage check_3c85cd6c83a1_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3c85cd6c83a1_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3c85cd6c83a1_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
