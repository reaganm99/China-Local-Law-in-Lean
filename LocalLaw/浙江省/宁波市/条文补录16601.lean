import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第一条（节选）　为了加强甬江、奉化江、余姚江河道的管理，保障防洪（潮）安全，改善水生态环境，发挥河道的综合效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《浙江省河道管理条例》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_786be5bc8a2a_1 : Rule :=
  ⟨["加强甬江、奉化江、余姚江河道的管理，保障防洪（潮）安全，改善水生态环境，发挥河道的综合效益"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《浙江省河道管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_786be5bc8a2a_1 (e : Review) :
    linked check_786be5bc8a2a_1 e = true ↔ e.sameVersion = true ∧ check_786be5bc8a2a_1.goals ≠ [] ∧
      (∀ g ∈ check_786be5bc8a2a_1.goals, e.supported g = true) ∧
      (∀ s, check_786be5bc8a2a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_786be5bc8a2a_1.background = some s → e.identified s = true) :=
  linked_iff check_786be5bc8a2a_1 e
set_option maxRecDepth 4096 in
example : tests check_786be5bc8a2a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁波市经营燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
原文节选
第一条（节选）　为了加强烟花爆竹安全管理，防止环境污染，减少火灾和人身伤害事故，保障公共安全和人身、财产的安全，维护社会秩序，根据国务院《烟花爆竹安全管理条例》，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_e866cfd8a3b3_1 : Rule :=
  ⟨["加强烟花爆竹安全管理，防止环境污染，减少火灾和人身伤害事故，保障公共安全和人身、财产的安全，维护社会秩序"], some "根据国务院《烟花爆竹安全管理条例》", some "结合本市实际"⟩
theorem rule_e866cfd8a3b3_1 (e : Review) :
    linked check_e866cfd8a3b3_1 e = true ↔ e.sameVersion = true ∧ check_e866cfd8a3b3_1.goals ≠ [] ∧
      (∀ g ∈ check_e866cfd8a3b3_1.goals, e.supported g = true) ∧
      (∀ s, check_e866cfd8a3b3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e866cfd8a3b3_1.background = some s → e.identified s = true) :=
  linked_iff check_e866cfd8a3b3_1 e
set_option maxRecDepth 4096 in
example : tests check_e866cfd8a3b3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第一条（节选）　为了规范遗体捐献工作，发展医学科学事业，促进社会主义精神文明建设，根据有关法律、行政法规，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_9b3b24247644_1 : Rule :=
  ⟨["规范遗体捐献工作，发展医学科学事业，促进社会主义精神文明建设"], some "根据有关法律、行政法规", some "结合本市实际情况"⟩
theorem rule_9b3b24247644_1 (e : Review) :
    linked check_9b3b24247644_1 e = true ↔ e.sameVersion = true ∧ check_9b3b24247644_1.goals ≠ [] ∧
      (∀ g ∈ check_9b3b24247644_1.goals, e.supported g = true) ∧
      (∀ s, check_9b3b24247644_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9b3b24247644_1.background = some s → e.identified s = true) :=
  linked_iff check_9b3b24247644_1 e
set_option maxRecDepth 4096 in
example : tests check_9b3b24247644_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第一条（节选）　为了预防和制止家庭暴力,保护家庭成员合法权益,维护平等、和睦、文明的家庭关系,促进家庭和谐、社会稳定,弘扬和践行社会主义核心价值观,根据《中华人民共和国反家庭暴力法》《浙江省预防和制止家庭暴力条例》等法律、法规,结合本市实际,制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_12ca3594e2e8_1 : Rule :=
  ⟨["预防和制止家庭暴力,保护家庭成员合法权益,维护平等、和睦、文明的家庭关系,促进家庭和谐、社会稳定,弘扬和践行社会主义核心价值观"], some "根据《中华人民共和国反家庭暴力法》《浙江省预防和制止家庭暴力条例》等法律、法规", some "结合本市实际"⟩
theorem rule_12ca3594e2e8_1 (e : Review) :
    linked check_12ca3594e2e8_1 e = true ↔ e.sameVersion = true ∧ check_12ca3594e2e8_1.goals ≠ [] ∧
      (∀ g ∈ check_12ca3594e2e8_1.goals, e.supported g = true) ∧
      (∀ s, check_12ca3594e2e8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_12ca3594e2e8_1.background = some s → e.identified s = true) :=
  linked_iff check_12ca3594e2e8_1 e
set_option maxRecDepth 4096 in
example : tests check_12ca3594e2e8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
