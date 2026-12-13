import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第一条（节选）　为加强人大国有资产监督职能，规范国有资产监督工作，有效发挥国有资产在我省经济社会发展中的重要作用，根据《中共中央关于建立国务院向全国人大常委会报告国有资产管理情况制度的意见》（中发〔2017〕33号）和《中共青海省委关于建立省人民政府向省人大常委会报告国有资产管理情况制度的实施意见》（青发〔2018〕34号）要求，依据监督法、预算法、企业国有资产法等法律规定，结合我省实际，制定本实施办法。
首条整组目的和明示背景核对
-/
def check_cf03917619ca_1 : Rule :=
  ⟨["加强人大国有资产监督职能，规范国有资产监督工作，有效发挥国有资产在我省经济社会发展中的重要作用"], some "根据《中共中央关于建立国务院向全国人大常委会报告国有资产管理情况制度的意见》（中发〔2017〕33号）和《中共青海省委关于建立省人民政府向省人大常委会报告国有资产管理情况制度的实施意见》（青发〔2018〕34号）要求，依据监督法、预算法、企业国有资产法等法律规定", some "结合我省实际"⟩
theorem rule_cf03917619ca_1 (e : Review) :
    linked check_cf03917619ca_1 e = true ↔ e.sameVersion = true ∧ check_cf03917619ca_1.goals ≠ [] ∧
      (∀ g ∈ check_cf03917619ca_1.goals, e.supported g = true) ∧
      (∀ s, check_cf03917619ca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cf03917619ca_1.background = some s → e.identified s = true) :=
  linked_iff check_cf03917619ca_1 e
set_option maxRecDepth 4096 in
example : tests check_cf03917619ca_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，保障和监督警务辅助人员依法履行职责，维护警务辅助人员的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8259e09b21f0_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，保障和监督警务辅助人员依法履行职责，维护警务辅助人员的合法权益"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_8259e09b21f0_1 (e : Review) :
    linked check_8259e09b21f0_1 e = true ↔ e.sameVersion = true ∧ check_8259e09b21f0_1.goals ≠ [] ∧
      (∀ g ∈ check_8259e09b21f0_1.goals, e.supported g = true) ∧
      (∀ s, check_8259e09b21f0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8259e09b21f0_1.background = some s → e.identified s = true) :=
  linked_iff check_8259e09b21f0_1 e
set_option maxRecDepth 4096 in
example : tests check_8259e09b21f0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第一条（节选）　为了实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法），制定本细则。
首条整组目的和明示背景核对
-/
def check_3f133be2ef77_1 : Rule :=
  ⟨["实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）"], none, none⟩
theorem rule_3f133be2ef77_1 (e : Review) :
    linked check_3f133be2ef77_1 e = true ↔ e.sameVersion = true ∧ check_3f133be2ef77_1.goals ≠ [] ∧
      (∀ g ∈ check_3f133be2ef77_1.goals, e.supported g = true) ∧
      (∀ s, check_3f133be2ef77_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3f133be2ef77_1.background = some s → e.identified s = true) :=
  linked_iff check_3f133be2ef77_1 e
set_option maxRecDepth 4096 in
example : tests check_3f133be2ef77_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙等灾害，改善生态环境，保障经济社会可持续发展，根据《中华人民共和国水土保持法》及有关法律、行政法规，结合本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_c2d07e3a94ca_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙等灾害，改善生态环境，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》及有关法律、行政法规", some "结合本省实际"⟩
theorem rule_c2d07e3a94ca_1 (e : Review) :
    linked check_c2d07e3a94ca_1 e = true ↔ e.sameVersion = true ∧ check_c2d07e3a94ca_1.goals ≠ [] ∧
      (∀ g ∈ check_c2d07e3a94ca_1.goals, e.supported g = true) ∧
      (∀ s, check_c2d07e3a94ca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c2d07e3a94ca_1.background = some s → e.identified s = true) :=
  linked_iff check_c2d07e3a94ca_1 e
set_option maxRecDepth 4096 in
example : tests check_c2d07e3a94ca_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第一条（节选）　为了加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》、《气象灾害防御条例》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_6da46b3c6fbf_1 : Rule :=
  ⟨["加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全"], some "根据《中华人民共和国气象法》、《气象灾害防御条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_6da46b3c6fbf_1 (e : Review) :
    linked check_6da46b3c6fbf_1 e = true ↔ e.sameVersion = true ∧ check_6da46b3c6fbf_1.goals ≠ [] ∧
      (∀ g ∈ check_6da46b3c6fbf_1.goals, e.supported g = true) ∧
      (∀ s, check_6da46b3c6fbf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6da46b3c6fbf_1.background = some s → e.identified s = true) :=
  linked_iff check_6da46b3c6fbf_1 e
set_option maxRecDepth 4096 in
example : tests check_6da46b3c6fbf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第一条（节选）　为了加强对罚款和没收财物的管理，督促执法机关正确行使罚没处罚权，维护国家利益，保护自然人、法人和非法人组织的合法权益，根据法律、行政法规的有关规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_0ae117306670_1 : Rule :=
  ⟨["加强对罚款和没收财物的管理，督促执法机关正确行使罚没处罚权，维护国家利益，保护自然人、法人和非法人组织的合法权益"], some "根据法律、行政法规的有关规定", some "结合本省实际"⟩
theorem rule_0ae117306670_1 (e : Review) :
    linked check_0ae117306670_1 e = true ↔ e.sameVersion = true ∧ check_0ae117306670_1.goals ≠ [] ∧
      (∀ g ∈ check_0ae117306670_1.goals, e.supported g = true) ∧
      (∀ s, check_0ae117306670_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0ae117306670_1.background = some s → e.identified s = true) :=
  linked_iff check_0ae117306670_1 e
set_option maxRecDepth 4096 in
example : tests check_0ae117306670_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
