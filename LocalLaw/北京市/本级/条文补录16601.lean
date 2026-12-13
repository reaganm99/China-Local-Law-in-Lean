import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第一条（节选）　为了预防和处理中小学生人身伤害事故，保护中小学生和学校的合法权益，根据国家有关法律法规，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d83eea7a6cd1_1 : Rule :=
  ⟨["预防和处理中小学生人身伤害事故，保护中小学生和学校的合法权益"], some "根据国家有关法律法规", some "结合本市实际情况"⟩
theorem rule_d83eea7a6cd1_1 (e : Review) :
    linked check_d83eea7a6cd1_1 e = true ↔ e.sameVersion = true ∧ check_d83eea7a6cd1_1.goals ≠ [] ∧
      (∀ g ∈ check_d83eea7a6cd1_1.goals, e.supported g = true) ∧
      (∀ s, check_d83eea7a6cd1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d83eea7a6cd1_1.background = some s → e.identified s = true) :=
  linked_iff check_d83eea7a6cd1_1 e
set_option maxRecDepth 4096 in
example : tests check_d83eea7a6cd1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第一条（节选）　为了加强本市公园的规划、建设、管理和保护，保护公园生态环境，维护生物多样性，促进公园事业的发展，创造良好的人居环境，根据本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ddf273c16e37_1 : Rule :=
  ⟨["加强本市公园的规划、建设、管理和保护，保护公园生态环境，维护生物多样性，促进公园事业的发展，创造良好的人居环境"], none, some "根据本市实际情况"⟩
theorem rule_ddf273c16e37_1 (e : Review) :
    linked check_ddf273c16e37_1 e = true ↔ e.sameVersion = true ∧ check_ddf273c16e37_1.goals ≠ [] ∧
      (∀ g ∈ check_ddf273c16e37_1.goals, e.supported g = true) ∧
      (∀ s, check_ddf273c16e37_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ddf273c16e37_1.background = some s → e.identified s = true) :=
  linked_iff check_ddf273c16e37_1 e
set_option maxRecDepth 4096 in
example : tests check_ddf273c16e37_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第一条（节选）　为了加强国防建设，保障征兵工作顺利进行，根据《中华人民共和国兵役法》和《征兵工作条例》以及其他有关法律、法规的规定，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_c8e0383d6045_1 : Rule :=
  ⟨["加强国防建设，保障征兵工作顺利进行"], some "根据《中华人民共和国兵役法》和《征兵工作条例》以及其他有关法律、法规的规定", some "结合本市实际情况"⟩
theorem rule_c8e0383d6045_1 (e : Review) :
    linked check_c8e0383d6045_1 e = true ↔ e.sameVersion = true ∧ check_c8e0383d6045_1.goals ≠ [] ∧
      (∀ g ∈ check_c8e0383d6045_1.goals, e.supported g = true) ∧
      (∀ s, check_c8e0383d6045_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c8e0383d6045_1.background = some s → e.identified s = true) :=
  linked_iff check_c8e0383d6045_1 e
set_option maxRecDepth 4096 in
example : tests check_c8e0383d6045_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源的可持续利用，保障首都生态安全，建设宜居城市，根据有关法律、法规，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_89753a224609_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源的可持续利用，保障首都生态安全，建设宜居城市"], some "根据有关法律、法规", some "结合本市实际情况"⟩
theorem rule_89753a224609_1 (e : Review) :
    linked check_89753a224609_1 e = true ↔ e.sameVersion = true ∧ check_89753a224609_1.goals ≠ [] ∧
      (∀ g ∈ check_89753a224609_1.goals, e.supported g = true) ∧
      (∀ s, check_89753a224609_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_89753a224609_1.background = some s → e.identified s = true) :=
  linked_iff check_89753a224609_1 e
set_option maxRecDepth 4096 in
example : tests check_89753a224609_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第一条（节选）　为了加强烟花爆竹安全管理，保障国家、集体财产和公民人身财产安全，改善环境质量，维护社会秩序，根据国家有关法律、法规，结合本市实际情况，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_5f1c931419f0_1 : Rule :=
  ⟨["加强烟花爆竹安全管理，保障国家、集体财产和公民人身财产安全，改善环境质量，维护社会秩序"], some "根据国家有关法律、法规", some "结合本市实际情况"⟩
theorem rule_5f1c931419f0_1 (e : Review) :
    linked check_5f1c931419f0_1 e = true ↔ e.sameVersion = true ∧ check_5f1c931419f0_1.goals ≠ [] ∧
      (∀ g ∈ check_5f1c931419f0_1.goals, e.supported g = true) ∧
      (∀ s, check_5f1c931419f0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5f1c931419f0_1.background = some s → e.identified s = true) :=
  linked_iff check_5f1c931419f0_1 e
set_option maxRecDepth 4096 in
example : tests check_5f1c931419f0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第一条（节选）　为了规范和推动献血工作，保证医疗临床用血需要和安全，保障献血者和用血者身体健康，弘扬社会主义核心价值观和人道主义精神，根据《中华人民共和国献血法》等法律、行政法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_04091771d681_1 : Rule :=
  ⟨["规范和推动献血工作，保证医疗临床用血需要和安全，保障献血者和用血者身体健康，弘扬社会主义核心价值观和人道主义精神"], some "根据《中华人民共和国献血法》等法律、行政法规", some "结合本市实际"⟩
theorem rule_04091771d681_1 (e : Review) :
    linked check_04091771d681_1 e = true ↔ e.sameVersion = true ∧ check_04091771d681_1.goals ≠ [] ∧
      (∀ g ∈ check_04091771d681_1.goals, e.supported g = true) ∧
      (∀ s, check_04091771d681_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_04091771d681_1.background = some s → e.identified s = true) :=
  linked_iff check_04091771d681_1 e
set_option maxRecDepth 4096 in
example : tests check_04091771d681_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第一条（节选）　为了加强精神卫生工作，提高公民的精神健康水平，保障精神疾病患者的合法权益，促进社会的和谐稳定，根据有关法律、法规，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_20a816d10e6c_1 : Rule :=
  ⟨["加强精神卫生工作，提高公民的精神健康水平，保障精神疾病患者的合法权益，促进社会的和谐稳定"], some "根据有关法律、法规", some "结合本市实际情况"⟩
theorem rule_20a816d10e6c_1 (e : Review) :
    linked check_20a816d10e6c_1 e = true ↔ e.sameVersion = true ∧ check_20a816d10e6c_1.goals ≠ [] ∧
      (∀ g ∈ check_20a816d10e6c_1.goals, e.supported g = true) ∧
      (∀ s, check_20a816d10e6c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_20a816d10e6c_1.background = some s → e.identified s = true) :=
  linked_iff check_20a816d10e6c_1 e
set_option maxRecDepth 4096 in
example : tests check_20a816d10e6c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第一条（节选）　为了保障公众生命健康权益，规范本市院前医疗急救服务，提高院前医疗急救服务能力和水平，及时、有效抢救急、危、重患者，根据有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_07bdbb0617bb_1 : Rule :=
  ⟨["保障公众生命健康权益，规范本市院前医疗急救服务，提高院前医疗急救服务能力和水平，及时、有效抢救急、危、重患者"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_07bdbb0617bb_1 (e : Review) :
    linked check_07bdbb0617bb_1 e = true ↔ e.sameVersion = true ∧ check_07bdbb0617bb_1.goals ≠ [] ∧
      (∀ g ∈ check_07bdbb0617bb_1.goals, e.supported g = true) ∧
      (∀ s, check_07bdbb0617bb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_07bdbb0617bb_1.background = some s → e.identified s = true) :=
  linked_iff check_07bdbb0617bb_1 e
set_option maxRecDepth 4096 in
example : tests check_07bdbb0617bb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
