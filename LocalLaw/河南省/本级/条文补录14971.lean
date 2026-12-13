import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第一条（节选）　为了加强对人工影响天气工作的管理，防御和减轻气象灾害，根据《中华人民共和国气象法》和国务院《人工影响天气管理条例》等有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8d38401746cb_1 : Rule :=
  ⟨["加强对人工影响天气工作的管理，防御和减轻气象灾害"], some "根据《中华人民共和国气象法》和国务院《人工影响天气管理条例》等有关法律、法规", some "结合本省实际"⟩
theorem rule_8d38401746cb_1 (e : Review) :
    linked check_8d38401746cb_1 e = true ↔ e.sameVersion = true ∧ check_8d38401746cb_1.goals ≠ [] ∧
      (∀ g ∈ check_8d38401746cb_1.goals, e.supported g = true) ∧
      (∀ s, check_8d38401746cb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8d38401746cb_1.background = some s → e.identified s = true) :=
  linked_iff check_8d38401746cb_1 e
set_option maxRecDepth 4096 in
example : tests check_8d38401746cb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第一条（节选）　为了健全河南省人民代表大会常务委员会议事程序，保障和规范其行使职权，根据宪法和地方组织法等有关法律，总结省人民代表大会常务委员会（以下简称省人大常委会）工作的实践经验，制定本规则。
首条整组目的和明示背景核对
-/
def check_eeb93629a5ec_1 : Rule :=
  ⟨["健全河南省人民代表大会常务委员会议事程序，保障和规范其行使职权"], some "根据宪法和地方组织法等有关法律，总结省人民代表大会常务委员会（以下简称省人大常委会）工作的实践经验", none⟩
theorem rule_eeb93629a5ec_1 (e : Review) :
    linked check_eeb93629a5ec_1 e = true ↔ e.sameVersion = true ∧ check_eeb93629a5ec_1.goals ≠ [] ∧
      (∀ g ∈ check_eeb93629a5ec_1.goals, e.supported g = true) ∧
      (∀ s, check_eeb93629a5ec_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eeb93629a5ec_1.background = some s → e.identified s = true) :=
  linked_iff check_eeb93629a5ec_1 e
set_option maxRecDepth 4096 in
example : tests check_eeb93629a5ec_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第一条（节选）　为了维护公共场所治安秩序，保护公民的合法权益，促进社会主义精神文明建设，根据国家有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_3cac3d42e318_1 : Rule :=
  ⟨["维护公共场所治安秩序，保护公民的合法权益，促进社会主义精神文明建设"], some "根据国家有关法律、法规", some "结合本省实际"⟩
theorem rule_3cac3d42e318_1 (e : Review) :
    linked check_3cac3d42e318_1 e = true ↔ e.sameVersion = true ∧ check_3cac3d42e318_1.goals ≠ [] ∧
      (∀ g ∈ check_3cac3d42e318_1.goals, e.supported g = true) ∧
      (∀ s, check_3cac3d42e318_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3cac3d42e318_1.background = some s → e.identified s = true) :=
  linked_iff check_3cac3d42e318_1 e
set_option maxRecDepth 4096 in
example : tests check_3cac3d42e318_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第一条（节选）　为了促进医疗卫生与健康事业发展，保障公民享有基本医疗卫生服务，提高公民健康水平，推进健康河南建设，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_d03b0556b916_1 : Rule :=
  ⟨["促进医疗卫生与健康事业发展，保障公民享有基本医疗卫生服务，提高公民健康水平，推进健康河南建设"], some "根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_d03b0556b916_1 (e : Review) :
    linked check_d03b0556b916_1 e = true ↔ e.sameVersion = true ∧ check_d03b0556b916_1.goals ≠ [] ∧
      (∀ g ∈ check_d03b0556b916_1.goals, e.supported g = true) ∧
      (∀ s, check_d03b0556b916_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d03b0556b916_1.background = some s → e.identified s = true) :=
  linked_iff check_d03b0556b916_1 e
set_option maxRecDepth 4096 in
example : tests check_d03b0556b916_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，维护生态安全，保障经济社会可持续发展，根据《中华人民共和国水土保持法》及有关法律、法规，结合本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_2b68b592b27e_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，维护生态安全，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》及有关法律、法规", some "结合本省实际"⟩
theorem rule_2b68b592b27e_1 (e : Review) :
    linked check_2b68b592b27e_1 e = true ↔ e.sameVersion = true ∧ check_2b68b592b27e_1.goals ≠ [] ∧
      (∀ g ∈ check_2b68b592b27e_1.goals, e.supported g = true) ∧
      (∀ s, check_2b68b592b27e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b68b592b27e_1.background = some s → e.identified s = true) :=
  linked_iff check_2b68b592b27e_1 e
set_option maxRecDepth 4096 in
example : tests check_2b68b592b27e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第一条（节选）　为加强暂住人口管理，维护社会治安秩序，保护公民合法权益，保障改革开放和经济建设顺利进行，根据国家有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_97a24fc89460_1 : Rule :=
  ⟨["加强暂住人口管理，维护社会治安秩序，保护公民合法权益，保障改革开放和经济建设顺利进行"], some "根据国家有关法律、法规", some "结合本省实际"⟩
theorem rule_97a24fc89460_1 (e : Review) :
    linked check_97a24fc89460_1 e = true ↔ e.sameVersion = true ∧ check_97a24fc89460_1.goals ≠ [] ∧
      (∀ g ∈ check_97a24fc89460_1.goals, e.supported g = true) ∧
      (∀ s, check_97a24fc89460_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_97a24fc89460_1.background = some s → e.identified s = true) :=
  linked_iff check_97a24fc89460_1 e
set_option maxRecDepth 4096 in
example : tests check_97a24fc89460_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》和其他有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_fdb00678f43a_1 : Rule :=
  ⟨["保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人"], some "根据《中华人民共和国未成年人保护法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_fdb00678f43a_1 (e : Review) :
    linked check_fdb00678f43a_1 e = true ↔ e.sameVersion = true ∧ check_fdb00678f43a_1.goals ≠ [] ∧
      (∀ g ∈ check_fdb00678f43a_1.goals, e.supported g = true) ∧
      (∀ s, check_fdb00678f43a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fdb00678f43a_1.background = some s → e.identified s = true) :=
  linked_iff check_fdb00678f43a_1 e
set_option maxRecDepth 4096 in
example : tests check_fdb00678f43a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第一条（节选）　为了加强林地保护与管理，严格林地用途管制，维护生态安全，推进山水林田湖草沙一体化保护和系统治理，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国土地管理法》等有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_d27e3fa95473_1 : Rule :=
  ⟨["加强林地保护与管理，严格林地用途管制，维护生态安全，推进山水林田湖草沙一体化保护和系统治理"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国土地管理法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_d27e3fa95473_1 (e : Review) :
    linked check_d27e3fa95473_1 e = true ↔ e.sameVersion = true ∧ check_d27e3fa95473_1.goals ≠ [] ∧
      (∀ g ∈ check_d27e3fa95473_1.goals, e.supported g = true) ∧
      (∀ s, check_d27e3fa95473_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d27e3fa95473_1.background = some s → e.identified s = true) :=
  linked_iff check_d27e3fa95473_1 e
set_option maxRecDepth 4096 in
example : tests check_d27e3fa95473_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第一条（节选）　为了加强气象灾害的防御，避免或者减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会发展，根据《中华人民共和国气象法》及其他法律、法规的有关规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_c040931188e8_1 : Rule :=
  ⟨["加强气象灾害的防御，避免或者减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会发展"], some "根据《中华人民共和国气象法》及其他法律、法规的有关规定", some "结合本省实际"⟩
theorem rule_c040931188e8_1 (e : Review) :
    linked check_c040931188e8_1 e = true ↔ e.sameVersion = true ∧ check_c040931188e8_1.goals ≠ [] ∧
      (∀ g ∈ check_c040931188e8_1.goals, e.supported g = true) ∧
      (∀ s, check_c040931188e8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c040931188e8_1.background = some s → e.identified s = true) :=
  linked_iff check_c040931188e8_1 e
set_option maxRecDepth 4096 in
example : tests check_c040931188e8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第一条（节选）　为了加强社会治安综合治理工作，维护治安秩序和社会稳定，根据《全国人大常委会关于加强社会治安综合治理的决定》和有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_e3c15382db1c_1 : Rule :=
  ⟨["加强社会治安综合治理工作，维护治安秩序和社会稳定"], some "根据《全国人大常委会关于加强社会治安综合治理的决定》和有关法律、法规", some "结合本省实际"⟩
theorem rule_e3c15382db1c_1 (e : Review) :
    linked check_e3c15382db1c_1 e = true ↔ e.sameVersion = true ∧ check_e3c15382db1c_1.goals ≠ [] ∧
      (∀ g ∈ check_e3c15382db1c_1.goals, e.supported g = true) ∧
      (∀ s, check_e3c15382db1c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e3c15382db1c_1.background = some s → e.identified s = true) :=
  linked_iff check_e3c15382db1c_1 e
set_option maxRecDepth 4096 in
example : tests check_e3c15382db1c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第一条（节选）　为了完善社会治理体系，提升社会治理效能，推进社会治理现代化，维护国家政治安全、社会安定有序、人民安居乐业，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_414b8e932f98_1 : Rule :=
  ⟨["完善社会治理体系，提升社会治理效能，推进社会治理现代化，维护国家政治安全、社会安定有序、人民安居乐业"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_414b8e932f98_1 (e : Review) :
    linked check_414b8e932f98_1 e = true ↔ e.sameVersion = true ∧ check_414b8e932f98_1.goals ≠ [] ∧
      (∀ g ∈ check_414b8e932f98_1.goals, e.supported g = true) ∧
      (∀ s, check_414b8e932f98_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_414b8e932f98_1.background = some s → e.identified s = true) :=
  linked_iff check_414b8e932f98_1 e
set_option maxRecDepth 4096 in
example : tests check_414b8e932f98_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，保障警务辅助人员依法履行职责，维护警务辅助人员的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7a31d4aad759_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，保障警务辅助人员依法履行职责，维护警务辅助人员的合法权益"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_7a31d4aad759_1 (e : Review) :
    linked check_7a31d4aad759_1 e = true ↔ e.sameVersion = true ∧ check_7a31d4aad759_1.goals ≠ [] ∧
      (∀ g ∈ check_7a31d4aad759_1.goals, e.supported g = true) ∧
      (∀ s, check_7a31d4aad759_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7a31d4aad759_1.background = some s → e.identified s = true) :=
  linked_iff check_7a31d4aad759_1 e
set_option maxRecDepth 4096 in
example : tests check_7a31d4aad759_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
