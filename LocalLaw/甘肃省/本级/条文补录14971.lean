import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第一条（节选）　为了规范交通运输综合行政执法行为，监督和保障交通运输综合行政执法机构及其执法人员依法履行职责，保护公民、法人和其他组织的合法权益，促进交通运输事业高质量发展，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_62c94517d1d2_1 : Rule :=
  ⟨["规范交通运输综合行政执法行为，监督和保障交通运输综合行政执法机构及其执法人员依法履行职责，保护公民、法人和其他组织的合法权益，促进交通运输事业高质量发展"], some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_62c94517d1d2_1 (e : Review) :
    linked check_62c94517d1d2_1 e = true ↔ e.sameVersion = true ∧ check_62c94517d1d2_1.goals ≠ [] ∧
      (∀ g ∈ check_62c94517d1d2_1.goals, e.supported g = true) ∧
      (∀ s, check_62c94517d1d2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_62c94517d1d2_1.background = some s → e.identified s = true) :=
  linked_iff check_62c94517d1d2_1 e
set_option maxRecDepth 4096 in
example : tests check_62c94517d1d2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第一条（节选）　为了健全省人民代表大会常务委员会（以下简称常务委员会）议事程序，保障和规范其行使职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律，总结常务委员会工作的实践经验，制定本规则。
首条整组目的和明示背景核对
-/
def check_98e040e8498d_1 : Rule :=
  ⟨["健全省人民代表大会常务委员会（以下简称常务委员会）议事程序，保障和规范其行使职权"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律，总结常务委员会工作的实践经验", none⟩
theorem rule_98e040e8498d_1 (e : Review) :
    linked check_98e040e8498d_1 e = true ↔ e.sameVersion = true ∧ check_98e040e8498d_1.goals ≠ [] ∧
      (∀ g ∈ check_98e040e8498d_1.goals, e.supported g = true) ∧
      (∀ s, check_98e040e8498d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_98e040e8498d_1.background = some s → e.identified s = true) :=
  linked_iff check_98e040e8498d_1 e
set_option maxRecDepth 4096 in
example : tests check_98e040e8498d_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，发挥警务辅助人员在协助人民警察维护社会治安、预防和制止犯罪、服务人民群众等方面的作用，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_0038ef84349d_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，发挥警务辅助人员在协助人民警察维护社会治安、预防和制止犯罪、服务人民群众等方面的作用"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_0038ef84349d_1 (e : Review) :
    linked check_0038ef84349d_1 e = true ↔ e.sameVersion = true ∧ check_0038ef84349d_1.goals ≠ [] ∧
      (∀ g ∈ check_0038ef84349d_1.goals, e.supported g = true) ∧
      (∀ s, check_0038ef84349d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0038ef84349d_1.background = some s → e.identified s = true) :=
  linked_iff check_0038ef84349d_1 e
set_option maxRecDepth 4096 in
example : tests check_0038ef84349d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第一条（节选）　为实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（简称选举法）和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，制定本实施细则。
首条整组目的和明示背景核对
-/
def check_c41837ddbaee_1 : Rule :=
  ⟨["实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（简称选举法）和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》"], none, none⟩
theorem rule_c41837ddbaee_1 (e : Review) :
    linked check_c41837ddbaee_1 e = true ↔ e.sameVersion = true ∧ check_c41837ddbaee_1.goals ≠ [] ∧
      (∀ g ∈ check_c41837ddbaee_1.goals, e.supported g = true) ∧
      (∀ s, check_c41837ddbaee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c41837ddbaee_1.background = some s → e.identified s = true) :=
  linked_iff check_c41837ddbaee_1 e
set_option maxRecDepth 4096 in
example : tests check_c41837ddbaee_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第一条（节选）　为了实施《中华人民共和国突发事件应对法》，结合本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_3d2631f4608e_1 : Rule :=
  ⟨["实施《中华人民共和国突发事件应对法》"], none, some "结合本省实际"⟩
theorem rule_3d2631f4608e_1 (e : Review) :
    linked check_3d2631f4608e_1 e = true ↔ e.sameVersion = true ∧ check_3d2631f4608e_1.goals ≠ [] ∧
      (∀ g ∈ check_3d2631f4608e_1.goals, e.supported g = true) ∧
      (∀ s, check_3d2631f4608e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3d2631f4608e_1.background = some s → e.identified s = true) :=
  linked_iff check_3d2631f4608e_1 e
set_option maxRecDepth 4096 in
example : tests check_3d2631f4608e_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第一条（节选）　为了提高气象灾害防御能力，避免和减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_fbe069d32dbf_1 : Rule :=
  ⟨["提高气象灾害防御能力，避免和减轻气象灾害造成的损失，保障人民生命财产安全"], some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_fbe069d32dbf_1 (e : Review) :
    linked check_fbe069d32dbf_1 e = true ↔ e.sameVersion = true ∧ check_fbe069d32dbf_1.goals ≠ [] ∧
      (∀ g ∈ check_fbe069d32dbf_1.goals, e.supported g = true) ∧
      (∀ s, check_fbe069d32dbf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fbe069d32dbf_1.background = some s → e.identified s = true) :=
  linked_iff check_fbe069d32dbf_1 e
set_option maxRecDepth 4096 in
example : tests check_fbe069d32dbf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，维护生态安全，推动经济社会高质量发展，根据《中华人民共和国水土保持法》《中华人民共和国黄河保护法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_bf5fd5d5fa35_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，维护生态安全，推动经济社会高质量发展"], some "根据《中华人民共和国水土保持法》《中华人民共和国黄河保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_bf5fd5d5fa35_1 (e : Review) :
    linked check_bf5fd5d5fa35_1 e = true ↔ e.sameVersion = true ∧ check_bf5fd5d5fa35_1.goals ≠ [] ∧
      (∀ g ∈ check_bf5fd5d5fa35_1.goals, e.supported g = true) ∧
      (∀ s, check_bf5fd5d5fa35_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bf5fd5d5fa35_1.background = some s → e.identified s = true) :=
  linked_iff check_bf5fd5d5fa35_1 e
set_option maxRecDepth 4096 in
example : tests check_bf5fd5d5fa35_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
