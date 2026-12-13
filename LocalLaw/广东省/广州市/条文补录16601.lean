import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第一条（节选）　为合理开发、利用、节约和保护水资源，发挥水资源的综合效益，实现水资源的可持续利用，防治洪涝灾害，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ec3525720597_1 : Rule :=
  ⟨["合理开发、利用、节约和保护水资源，发挥水资源的综合效益，实现水资源的可持续利用，防治洪涝灾害"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_ec3525720597_1 (e : Review) :
    linked check_ec3525720597_1 e = true ↔ e.sameVersion = true ∧ check_ec3525720597_1.goals ≠ [] ∧
      (∀ g ∈ check_ec3525720597_1.goals, e.supported g = true) ∧
      (∀ s, check_ec3525720597_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ec3525720597_1.background = some s → e.identified s = true) :=
  linked_iff check_ec3525720597_1 e
set_option maxRecDepth 4096 in
example : tests check_ec3525720597_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第一条（节选）　为加强流溪河流域水环境保护和水资源管理，增强防汛抗旱能力，保障饮用水水源安全，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《中华人民共和国防洪法》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d74ff28c1361_1 : Rule :=
  ⟨["加强流溪河流域水环境保护和水资源管理，增强防汛抗旱能力，保障饮用水水源安全"], some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《中华人民共和国防洪法》等法律、法规", some "结合本市实际"⟩
theorem rule_d74ff28c1361_1 (e : Review) :
    linked check_d74ff28c1361_1 e = true ↔ e.sameVersion = true ∧ check_d74ff28c1361_1.goals ≠ [] ∧
      (∀ g ∈ check_d74ff28c1361_1.goals, e.supported g = true) ∧
      (∀ s, check_d74ff28c1361_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d74ff28c1361_1.background = some s → e.identified s = true) :=
  linked_iff check_d74ff28c1361_1 e
set_option maxRecDepth 4096 in
example : tests check_d74ff28c1361_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，改善生态环境，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_67d15eb20b3b_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，改善生态环境，推进生态文明建设"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_67d15eb20b3b_1 (e : Review) :
    linked check_67d15eb20b3b_1 e = true ↔ e.sameVersion = true ∧ check_67d15eb20b3b_1.goals ≠ [] ∧
      (∀ g ∈ check_67d15eb20b3b_1.goals, e.supported g = true) ∧
      (∀ s, check_67d15eb20b3b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_67d15eb20b3b_1.background = some s → e.identified s = true) :=
  linked_iff check_67d15eb20b3b_1 e
set_option maxRecDepth 4096 in
example : tests check_67d15eb20b3b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第一条（节选）　为了加强对烟花爆竹的安全管理，保障公共安全和人身、财产安全，改善环境质量，根据《烟花爆竹安全管理条例》的规定，结合我市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_f869bbc21598_1 : Rule :=
  ⟨["加强对烟花爆竹的安全管理，保障公共安全和人身、财产安全，改善环境质量"], some "根据《烟花爆竹安全管理条例》的规定", some "结合我市实际"⟩
theorem rule_f869bbc21598_1 (e : Review) :
    linked check_f869bbc21598_1 e = true ↔ e.sameVersion = true ∧ check_f869bbc21598_1.goals ≠ [] ∧
      (∀ g ∈ check_f869bbc21598_1.goals, e.supported g = true) ∧
      (∀ s, check_f869bbc21598_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f869bbc21598_1.background = some s → e.identified s = true) :=
  linked_iff check_f869bbc21598_1 e
set_option maxRecDepth 4096 in
example : tests check_f869bbc21598_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
