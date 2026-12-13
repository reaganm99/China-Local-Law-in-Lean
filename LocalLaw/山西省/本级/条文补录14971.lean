import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第一条（节选）　为了保障和促进县域医疗卫生一体化改革，提升县域医疗和公共卫生服务能力，推动医疗卫生工作重心下移、医疗卫生资源下沉，解决基层群众看病难、看病贵问题，根据有关法律、行政法规，结合本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_1f56b77b9fd0_1 : Rule :=
  ⟨["保障和促进县域医疗卫生一体化改革，提升县域医疗和公共卫生服务能力，推动医疗卫生工作重心下移、医疗卫生资源下沉，解决基层群众看病难、看病贵问题"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_1f56b77b9fd0_1 (e : Review) :
    linked check_1f56b77b9fd0_1 e = true ↔ e.sameVersion = true ∧ check_1f56b77b9fd0_1.goals ≠ [] ∧
      (∀ g ∈ check_1f56b77b9fd0_1.goals, e.supported g = true) ∧
      (∀ s, check_1f56b77b9fd0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1f56b77b9fd0_1.background = some s → e.identified s = true) :=
  linked_iff check_1f56b77b9fd0_1 e
set_option maxRecDepth 4096 in
example : tests check_1f56b77b9fd0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第一条（节选）　为了实施《中华人民共和国村民委员会组织法》，根据本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_496b186005d9_1 : Rule :=
  ⟨["实施《中华人民共和国村民委员会组织法》"], none, some "根据本省实际"⟩
theorem rule_496b186005d9_1 (e : Review) :
    linked check_496b186005d9_1 e = true ↔ e.sameVersion = true ∧ check_496b186005d9_1.goals ≠ [] ∧
      (∀ g ∈ check_496b186005d9_1.goals, e.supported g = true) ∧
      (∀ s, check_496b186005d9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_496b186005d9_1.background = some s → e.identified s = true) :=
  linked_iff check_496b186005d9_1 e
set_option maxRecDepth 4096 in
example : tests check_496b186005d9_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第一条（节选）　为加强气象工作，提高气象预报水平，防御和减轻气象灾害，保障人民生命财产安全，合理开发利用和保护气候资源，促进经济建设和社会发展，根据有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_01531b6967f5_1 : Rule :=
  ⟨["加强气象工作，提高气象预报水平，防御和减轻气象灾害，保障人民生命财产安全，合理开发利用和保护气候资源，促进经济建设和社会发展"], some "根据有关法律、法规", some "结合本省实际"⟩
theorem rule_01531b6967f5_1 (e : Review) :
    linked check_01531b6967f5_1 e = true ↔ e.sameVersion = true ∧ check_01531b6967f5_1.goals ≠ [] ∧
      (∀ g ∈ check_01531b6967f5_1.goals, e.supported g = true) ∧
      (∀ s, check_01531b6967f5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_01531b6967f5_1.background = some s → e.identified s = true) :=
  linked_iff check_01531b6967f5_1 e
set_option maxRecDepth 4096 in
example : tests check_01531b6967f5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第一条（节选）　为加强气象灾害防御，避免或者减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会发展，根据《中华人民共和国气象法》等有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_19e7972f0834_1 : Rule :=
  ⟨["加强气象灾害防御，避免或者减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会发展"], some "根据《中华人民共和国气象法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_19e7972f0834_1 (e : Review) :
    linked check_19e7972f0834_1 e = true ↔ e.sameVersion = true ∧ check_19e7972f0834_1.goals ≠ [] ∧
      (∀ g ∈ check_19e7972f0834_1.goals, e.supported g = true) ∧
      (∀ s, check_19e7972f0834_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_19e7972f0834_1.background = some s → e.identified s = true) :=
  linked_iff check_19e7972f0834_1 e
set_option maxRecDepth 4096 in
example : tests check_19e7972f0834_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，维护警务辅助人员的合法权益，保障警务辅助人员依法履行职责，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ffd170fc038b_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，维护警务辅助人员的合法权益，保障警务辅助人员依法履行职责"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_ffd170fc038b_1 (e : Review) :
    linked check_ffd170fc038b_1 e = true ↔ e.sameVersion = true ∧ check_ffd170fc038b_1.goals ≠ [] ∧
      (∀ g ∈ check_ffd170fc038b_1.goals, e.supported g = true) ∧
      (∀ s, check_ffd170fc038b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ffd170fc038b_1.background = some s → e.identified s = true) :=
  linked_iff check_ffd170fc038b_1 e
set_option maxRecDepth 4096 in
example : tests check_ffd170fc038b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第一条（节选）　为了保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_e2e5ce352c7f_1 : Rule :=
  ⟨["保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_e2e5ce352c7f_1 (e : Review) :
    linked check_e2e5ce352c7f_1 e = true ↔ e.sameVersion = true ∧ check_e2e5ce352c7f_1.goals ≠ [] ∧
      (∀ g ∈ check_e2e5ce352c7f_1.goals, e.supported g = true) ∧
      (∀ s, check_e2e5ce352c7f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e2e5ce352c7f_1.background = some s → e.identified s = true) :=
  linked_iff check_e2e5ce352c7f_1 e
set_option maxRecDepth 4096 in
example : tests check_e2e5ce352c7f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
