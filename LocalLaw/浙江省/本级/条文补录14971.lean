import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第一条（节选）　为了规范交通建设工程建设活动，加强交通建设工程监督管理，保障工程质量和安全生产,根据《中华人民共和国建筑法》《中华人民共和国安全生产法》《建设工程质量管理条例》《建设工程安全生产管理条例》等有关法律、行政法规规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_a0174035763a_1 : Rule :=
  ⟨["规范交通建设工程建设活动，加强交通建设工程监督管理，保障工程质量和安全生产"], some "根据《中华人民共和国建筑法》《中华人民共和国安全生产法》《建设工程质量管理条例》《建设工程安全生产管理条例》等有关法律、行政法规规定", some "结合本省实际"⟩
theorem rule_a0174035763a_1 (e : Review) :
    linked check_a0174035763a_1 e = true ↔ e.sameVersion = true ∧ check_a0174035763a_1.goals ≠ [] ∧
      (∀ g ∈ check_a0174035763a_1.goals, e.supported g = true) ∧
      (∀ s, check_a0174035763a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a0174035763a_1.background = some s → e.identified s = true) :=
  linked_iff check_a0174035763a_1 e
set_option maxRecDepth 4096 in
example : tests check_a0174035763a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第一条（节选）　为了规范价格行为，维护市场价格秩序，保护社会公共利益和消费者、经营者的合法权益，促进经济和社会发展，根据《中华人民共和国价格法》、《价格违法行为行政处罚规定》和有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f86e7cb33047_1 : Rule :=
  ⟨["规范价格行为，维护市场价格秩序，保护社会公共利益和消费者、经营者的合法权益，促进经济和社会发展"], some "根据《中华人民共和国价格法》、《价格违法行为行政处罚规定》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_f86e7cb33047_1 (e : Review) :
    linked check_f86e7cb33047_1 e = true ↔ e.sameVersion = true ∧ check_f86e7cb33047_1.goals ≠ [] ∧
      (∀ g ∈ check_f86e7cb33047_1.goals, e.supported g = true) ∧
      (∀ s, check_f86e7cb33047_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f86e7cb33047_1.background = some s → e.identified s = true) :=
  linked_iff check_f86e7cb33047_1 e
set_option maxRecDepth 4096 in
example : tests check_f86e7cb33047_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第一条（节选）　为了规范公安机关警务辅助人员（以下简称辅警）管理，保障辅警依法履行职责，维护辅警合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_27ae4f0e088d_1 : Rule :=
  ⟨["规范公安机关警务辅助人员（以下简称辅警）管理，保障辅警依法履行职责，维护辅警合法权益"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_27ae4f0e088d_1 (e : Review) :
    linked check_27ae4f0e088d_1 e = true ↔ e.sameVersion = true ∧ check_27ae4f0e088d_1.goals ≠ [] ∧
      (∀ g ∈ check_27ae4f0e088d_1.goals, e.supported g = true) ∧
      (∀ s, check_27ae4f0e088d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_27ae4f0e088d_1.background = some s → e.identified s = true) :=
  linked_iff check_27ae4f0e088d_1 e
set_option maxRecDepth 4096 in
example : tests check_27ae4f0e088d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第一条（节选）　为了保障公民基本医疗需求，建立健全高质量现代医疗保障体系，推进健康浙江建设，根据《中华人民共和国社会保险法》《中华人民共和国基本医疗卫生与健康促进法》等有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_52971fd3a364_1 : Rule :=
  ⟨["保障公民基本医疗需求，建立健全高质量现代医疗保障体系，推进健康浙江建设"], some "根据《中华人民共和国社会保险法》《中华人民共和国基本医疗卫生与健康促进法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_52971fd3a364_1 (e : Review) :
    linked check_52971fd3a364_1 e = true ↔ e.sameVersion = true ∧ check_52971fd3a364_1.goals ≠ [] ∧
      (∀ g ∈ check_52971fd3a364_1.goals, e.supported g = true) ∧
      (∀ s, check_52971fd3a364_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_52971fd3a364_1.background = some s → e.identified s = true) :=
  linked_iff check_52971fd3a364_1 e
set_option maxRecDepth 4096 in
example : tests check_52971fd3a364_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第一条（节选）　为了防治地质灾害，避免和减轻地质灾害造成的损失，保护人民生命和财产安全，促进经济和社会可持续发展，根据《中华人民共和国突发事件应对法》、国务院《地质灾害防治条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ae19cd47572f_1 : Rule :=
  ⟨["防治地质灾害，避免和减轻地质灾害造成的损失，保护人民生命和财产安全，促进经济和社会可持续发展"], some "根据《中华人民共和国突发事件应对法》、国务院《地质灾害防治条例》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_ae19cd47572f_1 (e : Review) :
    linked check_ae19cd47572f_1 e = true ↔ e.sameVersion = true ∧ check_ae19cd47572f_1.goals ≠ [] ∧
      (∀ g ∈ check_ae19cd47572f_1.goals, e.supported g = true) ∧
      (∀ s, check_ae19cd47572f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ae19cd47572f_1.background = some s → e.identified s = true) :=
  linked_iff check_ae19cd47572f_1 e
set_option maxRecDepth 4096 in
example : tests check_ae19cd47572f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第一条（节选）　为了创新社会管理，提升公共服务能力，保障和改善民生，推动建立长三角区域社会保障卡居民服务一卡通，推进长三角区域高质量一体化发展，根据《长江三角洲区域一体化发展规划纲要》、相关法律和行政法规的规定，以及国家有关工作部署，经上海市、江苏省、安徽省、浙江省人民代表大会常务委员会共同研究，结合本省实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_5b730631ccdc_1 : Rule :=
  ⟨["创新社会管理，提升公共服务能力，保障和改善民生，推动建立长三角区域社会保障卡居民服务一卡通，推进长三角区域高质量一体化发展"], some "根据《长江三角洲区域一体化发展规划纲要》、相关法律和行政法规的规定，以及国家有关工作部署，经上海市、江苏省、安徽省、浙江省人民代表大会常务委员会共同研究", some "结合本省实际"⟩
theorem rule_5b730631ccdc_1 (e : Review) :
    linked check_5b730631ccdc_1 e = true ↔ e.sameVersion = true ∧ check_5b730631ccdc_1.goals ≠ [] ∧
      (∀ g ∈ check_5b730631ccdc_1.goals, e.supported g = true) ∧
      (∀ s, check_5b730631ccdc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5b730631ccdc_1.background = some s → e.identified s = true) :=
  linked_iff check_5b730631ccdc_1 e
set_option maxRecDepth 4096 in
example : tests check_5b730631ccdc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第一条（节选）　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障经济社会发展和人民生命财产安全，根据《中华人民共和国气象法》《气象灾害防御条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_97c2d006f5e4_1 : Rule :=
  ⟨["加强气象灾害防御，避免、减轻气象灾害造成的损失，保障经济社会发展和人民生命财产安全"], some "根据《中华人民共和国气象法》《气象灾害防御条例》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_97c2d006f5e4_1 (e : Review) :
    linked check_97c2d006f5e4_1 e = true ↔ e.sameVersion = true ∧ check_97c2d006f5e4_1.goals ≠ [] ∧
      (∀ g ∈ check_97c2d006f5e4_1.goals, e.supported g = true) ∧
      (∀ s, check_97c2d006f5e4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_97c2d006f5e4_1.background = some s → e.identified s = true) :=
  linked_iff check_97c2d006f5e4_1 e
set_option maxRecDepth 4096 in
example : tests check_97c2d006f5e4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第一条（节选）　为了加强沿海船舶边防治安管理，维护沿海边防治安秩序，保护公民生命财产安全，促进经济社会持续健康发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_2a1744aeb26f_1 : Rule :=
  ⟨["加强沿海船舶边防治安管理，维护沿海边防治安秩序，保护公民生命财产安全，促进经济社会持续健康发展"], some "根据有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_2a1744aeb26f_1 (e : Review) :
    linked check_2a1744aeb26f_1 e = true ↔ e.sameVersion = true ∧ check_2a1744aeb26f_1.goals ≠ [] ∧
      (∀ g ∈ check_2a1744aeb26f_1.goals, e.supported g = true) ∧
      (∀ s, check_2a1744aeb26f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2a1744aeb26f_1.background = some s → e.identified s = true) :=
  linked_iff check_2a1744aeb26f_1 e
set_option maxRecDepth 4096 in
example : tests check_2a1744aeb26f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第一条（节选）　为了规范院前医疗急救工作，提高院前医疗急救水平，促进院前医疗急救事业高质量发展，保障人民群众生命安全和身体健康，根据《中华人民共和国基本医疗卫生与健康促进法》和其他有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_eadb481e1c82_1 : Rule :=
  ⟨["规范院前医疗急救工作，提高院前医疗急救水平，促进院前医疗急救事业高质量发展，保障人民群众生命安全和身体健康"], some "根据《中华人民共和国基本医疗卫生与健康促进法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_eadb481e1c82_1 (e : Review) :
    linked check_eadb481e1c82_1 e = true ↔ e.sameVersion = true ∧ check_eadb481e1c82_1.goals ≠ [] ∧
      (∀ g ∈ check_eadb481e1c82_1.goals, e.supported g = true) ∧
      (∀ s, check_eadb481e1c82_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eadb481e1c82_1.background = some s → e.identified s = true) :=
  linked_iff check_eadb481e1c82_1 e
set_option maxRecDepth 4096 in
example : tests check_eadb481e1c82_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
