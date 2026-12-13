import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第一条（节选）　为了加强公共汽车客运管理，维护公共汽车客运秩序，提高客运服务质量，保障乘客、经营者和从业人员的合法权益，根据本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_0c395085d9ab_1 : Rule :=
  ⟨["加强公共汽车客运管理，维护公共汽车客运秩序，提高客运服务质量，保障乘客、经营者和从业人员的合法权益"], none, some "根据本市实际情况"⟩
theorem rule_0c395085d9ab_1 (e : Review) :
    linked check_0c395085d9ab_1 e = true ↔ e.sameVersion = true ∧ check_0c395085d9ab_1.goals ≠ [] ∧
      (∀ g ∈ check_0c395085d9ab_1.goals, e.supported g = true) ∧
      (∀ s, check_0c395085d9ab_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0c395085d9ab_1.background = some s → e.identified s = true) :=
  linked_iff check_0c395085d9ab_1 e
set_option maxRecDepth 4096 in
example : tests check_0c395085d9ab_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文节选
第一条（节选）　为规范公安机关警务辅助人员管理，保障警务辅助人员合法权益，发挥警务辅助人员在公安工作中的协助作用，根据有关法律、法规，结合本市实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_8a100655474b_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，保障警务辅助人员合法权益，发挥警务辅助人员在公安工作中的协助作用"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_8a100655474b_1 (e : Review) :
    linked check_8a100655474b_1 e = true ↔ e.sameVersion = true ∧ check_8a100655474b_1.goals ≠ [] ∧
      (∀ g ∈ check_8a100655474b_1.goals, e.supported g = true) ∧
      (∀ s, check_8a100655474b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8a100655474b_1.background = some s → e.identified s = true) :=
  linked_iff check_8a100655474b_1 e
set_option maxRecDepth 4096 in
example : tests check_8a100655474b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁波市公筷使用规定》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f31c72731250
原文节选
第一条（节选）　为了促进公筷使用，提升餐桌文明素养，弘扬健康生活风尚，根据本市实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_f59c03f3795c_1 : Rule :=
  ⟨["促进公筷使用，提升餐桌文明素养，弘扬健康生活风尚"], none, some "根据本市实际"⟩
theorem rule_f59c03f3795c_1 (e : Review) :
    linked check_f59c03f3795c_1 e = true ↔ e.sameVersion = true ∧ check_f59c03f3795c_1.goals ≠ [] ∧
      (∀ g ∈ check_f59c03f3795c_1.goals, e.supported g = true) ∧
      (∀ s, check_f59c03f3795c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f59c03f3795c_1.background = some s → e.identified s = true) :=
  linked_iff check_f59c03f3795c_1 e
set_option maxRecDepth 4096 in
example : tests check_f59c03f3795c_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第一条（节选）　为了加强出租房安全管理，保护公民、法人和其他组织的人身财产安全，维护公共安全和社会秩序，根据《中华人民共和国消防法》《中华人民共和国治安管理处罚法》《中华人民共和国城市房地产管理法》《中华人民共和国安全生产法》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_51ede8742c23_1 : Rule :=
  ⟨["加强出租房安全管理，保护公民、法人和其他组织的人身财产安全，维护公共安全和社会秩序"], some "根据《中华人民共和国消防法》《中华人民共和国治安管理处罚法》《中华人民共和国城市房地产管理法》《中华人民共和国安全生产法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_51ede8742c23_1 (e : Review) :
    linked check_51ede8742c23_1 e = true ↔ e.sameVersion = true ∧ check_51ede8742c23_1.goals ≠ [] ∧
      (∀ g ∈ check_51ede8742c23_1.goals, e.supported g = true) ∧
      (∀ s, check_51ede8742c23_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_51ede8742c23_1.background = some s → e.identified s = true) :=
  linked_iff check_51ede8742c23_1 e
set_option maxRecDepth 4096 in
example : tests check_51ede8742c23_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第一条（节选）　为了预防和依法处置医疗纠纷，保护患者、医疗机构及其医务人员的合法权益，维护医疗秩序，保障医疗安全，根据《中华人民共和国侵权责任法》《中华人民共和国人民调解法》《医疗纠纷预防和处理条例》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_50d1ce11ad48_1 : Rule :=
  ⟨["预防和依法处置医疗纠纷，保护患者、医疗机构及其医务人员的合法权益，维护医疗秩序，保障医疗安全"], some "根据《中华人民共和国侵权责任法》《中华人民共和国人民调解法》《医疗纠纷预防和处理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_50d1ce11ad48_1 (e : Review) :
    linked check_50d1ce11ad48_1 e = true ↔ e.sameVersion = true ∧ check_50d1ce11ad48_1.goals ≠ [] ∧
      (∀ g ∈ check_50d1ce11ad48_1.goals, e.supported g = true) ∧
      (∀ s, check_50d1ce11ad48_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_50d1ce11ad48_1.background = some s → e.identified s = true) :=
  linked_iff check_50d1ce11ad48_1 e
set_option maxRecDepth 4096 in
example : tests check_50d1ce11ad48_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第一条（节选）　为了健全基层公共卫生服务体系，保障城乡居民享有优质、均衡、普惠的公共卫生服务，推动健康宁波建设高质量发展，根据《中华人民共和国基本医疗卫生与健康促进法》《突发公共卫生事件应急条例》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_13ec7d6d111d_1 : Rule :=
  ⟨["健全基层公共卫生服务体系，保障城乡居民享有优质、均衡、普惠的公共卫生服务，推动健康宁波建设高质量发展"], some "根据《中华人民共和国基本医疗卫生与健康促进法》《突发公共卫生事件应急条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_13ec7d6d111d_1 (e : Review) :
    linked check_13ec7d6d111d_1 e = true ↔ e.sameVersion = true ∧ check_13ec7d6d111d_1.goals ≠ [] ∧
      (∀ g ∈ check_13ec7d6d111d_1.goals, e.supported g = true) ∧
      (∀ s, check_13ec7d6d111d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_13ec7d6d111d_1.background = some s → e.identified s = true) :=
  linked_iff check_13ec7d6d111d_1 e
set_option maxRecDepth 4096 in
example : tests check_13ec7d6d111d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第一条（节选）　为了规范院前医疗急救服务行为，提高院前医疗急救服务水平，保障人民群众生命安全和身体健康，根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_459dbc8a5f25_1 : Rule :=
  ⟨["规范院前医疗急救服务行为，提高院前医疗急救服务水平，保障人民群众生命安全和身体健康"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_459dbc8a5f25_1 (e : Review) :
    linked check_459dbc8a5f25_1 e = true ↔ e.sameVersion = true ∧ check_459dbc8a5f25_1.goals ≠ [] ∧
      (∀ g ∈ check_459dbc8a5f25_1.goals, e.supported g = true) ∧
      (∀ s, check_459dbc8a5f25_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_459dbc8a5f25_1.background = some s → e.identified s = true) :=
  linked_iff check_459dbc8a5f25_1 e
set_option maxRecDepth 4096 in
example : tests check_459dbc8a5f25_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
