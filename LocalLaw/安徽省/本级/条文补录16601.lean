import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第一条（节选）　为了规范和加强征兵工作，根据《中华人民共和国兵役法》《征兵工作条例》和有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_57076d6f3e8a_1 : Rule :=
  ⟨["规范和加强征兵工作"], some "根据《中华人民共和国兵役法》《征兵工作条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_57076d6f3e8a_1 (e : Review) :
    linked check_57076d6f3e8a_1 e = true ↔ e.sameVersion = true ∧ check_57076d6f3e8a_1.goals ≠ [] ∧
      (∀ g ∈ check_57076d6f3e8a_1.goals, e.supported g = true) ∧
      (∀ s, check_57076d6f3e8a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_57076d6f3e8a_1.background = some s → e.identified s = true) :=
  linked_iff check_57076d6f3e8a_1 e
set_option maxRecDepth 4096 in
example : tests check_57076d6f3e8a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第一条（节选）　为了加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护地理信息安全，根据《中华人民共和国测绘法》和有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_90df118e1e40_1 : Rule :=
  ⟨["加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护地理信息安全"], some "根据《中华人民共和国测绘法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_90df118e1e40_1 (e : Review) :
    linked check_90df118e1e40_1 e = true ↔ e.sameVersion = true ∧ check_90df118e1e40_1.goals ≠ [] ∧
      (∀ g ∈ check_90df118e1e40_1.goals, e.supported g = true) ∧
      (∀ s, check_90df118e1e40_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_90df118e1e40_1.background = some s → e.identified s = true) :=
  linked_iff check_90df118e1e40_1 e
set_option maxRecDepth 4096 in
example : tests check_90df118e1e40_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第一条（节选）　为了加强自然保护区的建设和管理，保育自然资源，保护生物多样性，守护自然生态，促进人与自然和谐共生，根据《中华人民共和国自然保护区条例》和有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_49216ee8e179_1 : Rule :=
  ⟨["加强自然保护区的建设和管理，保育自然资源，保护生物多样性，守护自然生态，促进人与自然和谐共生"], some "根据《中华人民共和国自然保护区条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_49216ee8e179_1 (e : Review) :
    linked check_49216ee8e179_1 e = true ↔ e.sameVersion = true ∧ check_49216ee8e179_1.goals ≠ [] ∧
      (∀ g ∈ check_49216ee8e179_1.goals, e.supported g = true) ∧
      (∀ s, check_49216ee8e179_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_49216ee8e179_1.background = some s → e.identified s = true) :=
  linked_iff check_49216ee8e179_1 e
set_option maxRecDepth 4096 in
example : tests check_49216ee8e179_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
