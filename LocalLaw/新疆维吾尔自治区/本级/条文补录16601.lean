import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第一条（节选）　为了加强便民警务站法治化、规范化、科学化建设，保障便民警务站依法履行职责，提高治安防控和服务群众水平，在维护社会稳定和长治久安中更好发挥作用，根据《中华人民共和国人民警察法》等有关法律、行政法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_9b4a4ddc488d_1 : Rule :=
  ⟨["加强便民警务站法治化、规范化、科学化建设，保障便民警务站依法履行职责，提高治安防控和服务群众水平，在维护社会稳定和长治久安中更好发挥作用"], some "根据《中华人民共和国人民警察法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_9b4a4ddc488d_1 (e : Review) :
    linked check_9b4a4ddc488d_1 e = true ↔ e.sameVersion = true ∧ check_9b4a4ddc488d_1.goals ≠ [] ∧
      (∀ g ∈ check_9b4a4ddc488d_1.goals, e.supported g = true) ∧
      (∀ s, check_9b4a4ddc488d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9b4a4ddc488d_1.background = some s → e.identified s = true) :=
  linked_iff check_9b4a4ddc488d_1 e
set_option maxRecDepth 4096 in
example : tests check_9b4a4ddc488d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第一条（节选）　为了保障自治区关键信息基础设施安全，维护网络安全，根据《中华人民共和国网络安全法》、国务院《关键信息基础设施安全保护条例》和有关法律、法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_379f0cf36cae_1 : Rule :=
  ⟨["保障自治区关键信息基础设施安全，维护网络安全"], some "根据《中华人民共和国网络安全法》、国务院《关键信息基础设施安全保护条例》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_379f0cf36cae_1 (e : Review) :
    linked check_379f0cf36cae_1 e = true ↔ e.sameVersion = true ∧ check_379f0cf36cae_1.goals ≠ [] ∧
      (∀ g ∈ check_379f0cf36cae_1.goals, e.supported g = true) ∧
      (∀ s, check_379f0cf36cae_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_379f0cf36cae_1.background = some s → e.identified s = true) :=
  linked_iff check_379f0cf36cae_1 e
set_option maxRecDepth 4096 in
example : tests check_379f0cf36cae_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第一条（节选）　为了加强卡拉麦里山有蹄类野生动物自治区级自然保护区的管理，保护珍贵、濒危野生动物及其栖息地，维护生物多样性和区域生态安全，根据《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》、《中华人民共和国自然保护区条例》和有关法律、法规，结合保护区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_0741402ce39f_1 : Rule :=
  ⟨["加强卡拉麦里山有蹄类野生动物自治区级自然保护区的管理，保护珍贵、濒危野生动物及其栖息地，维护生物多样性和区域生态安全"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》、《中华人民共和国自然保护区条例》和有关法律、法规", some "结合保护区实际"⟩
theorem rule_0741402ce39f_1 (e : Review) :
    linked check_0741402ce39f_1 e = true ↔ e.sameVersion = true ∧ check_0741402ce39f_1.goals ≠ [] ∧
      (∀ g ∈ check_0741402ce39f_1.goals, e.supported g = true) ∧
      (∀ s, check_0741402ce39f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0741402ce39f_1.background = some s → e.identified s = true) :=
  linked_iff check_0741402ce39f_1 e
set_option maxRecDepth 4096 in
example : tests check_0741402ce39f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，培育和践行社会主义核心价值观，促进家庭和谐，维护社会稳定和长治久安，根据《中华人民共和国反家庭暴力法》等法律法规，结合自治区实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_52977c5b15ff_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，培育和践行社会主义核心价值观，促进家庭和谐，维护社会稳定和长治久安"], some "根据《中华人民共和国反家庭暴力法》等法律法规", some "结合自治区实际"⟩
theorem rule_52977c5b15ff_1 (e : Review) :
    linked check_52977c5b15ff_1 e = true ↔ e.sameVersion = true ∧ check_52977c5b15ff_1.goals ≠ [] ∧
      (∀ g ∈ check_52977c5b15ff_1.goals, e.supported g = true) ∧
      (∀ s, check_52977c5b15ff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_52977c5b15ff_1.background = some s → e.identified s = true) :=
  linked_iff check_52977c5b15ff_1 e
set_option maxRecDepth 4096 in
example : tests check_52977c5b15ff_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第一条（节选）　为了维护国家安全，保卫人民安全，捍卫政治安全，维护新疆社会稳定和长治久安，根据《中华人民共和国国家安全法》和有关法律、行政法规，结合自治区实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_3eae60db6476_1 : Rule :=
  ⟨["维护国家安全，保卫人民安全，捍卫政治安全，维护新疆社会稳定和长治久安"], some "根据《中华人民共和国国家安全法》和有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_3eae60db6476_1 (e : Review) :
    linked check_3eae60db6476_1 e = true ↔ e.sameVersion = true ∧ check_3eae60db6476_1.goals ≠ [] ∧
      (∀ g ∈ check_3eae60db6476_1.goals, e.supported g = true) ∧
      (∀ s, check_3eae60db6476_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3eae60db6476_1.background = some s → e.identified s = true) :=
  linked_iff check_3eae60db6476_1 e
set_option maxRecDepth 4096 in
example : tests check_3eae60db6476_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第一条（节选）　为了保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》等有关法律、行政法规，结合自治区实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_305ee87dcfeb_1 : Rule :=
  ⟨["保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生"], some "根据《中华人民共和国野生动物保护法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_305ee87dcfeb_1 (e : Review) :
    linked check_305ee87dcfeb_1 e = true ↔ e.sameVersion = true ∧ check_305ee87dcfeb_1.goals ≠ [] ∧
      (∀ g ∈ check_305ee87dcfeb_1.goals, e.supported g = true) ∧
      (∀ s, check_305ee87dcfeb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_305ee87dcfeb_1.background = some s → e.identified s = true) :=
  linked_iff check_305ee87dcfeb_1 e
set_option maxRecDepth 4096 in
example : tests check_305ee87dcfeb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》《中华人民共和国湿地保护法》等有关法律、行政法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a8a0ffc29d56_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》《中华人民共和国湿地保护法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_a8a0ffc29d56_1 (e : Review) :
    linked check_a8a0ffc29d56_1 e = true ↔ e.sameVersion = true ∧ check_a8a0ffc29d56_1.goals ≠ [] ∧
      (∀ g ∈ check_a8a0ffc29d56_1.goals, e.supported g = true) ∧
      (∀ s, check_a8a0ffc29d56_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a8a0ffc29d56_1.background = some s → e.identified s = true) :=
  linked_iff check_a8a0ffc29d56_1 e
set_option maxRecDepth 4096 in
example : tests check_a8a0ffc29d56_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第一条（节选）　为了促进城乡环境卫生和生态环境持续改善，预防控制疾病，提高人民群众健康水平和生活品质，推进健康新疆建设，根据有关法律、行政法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a50b22545b23_1 : Rule :=
  ⟨["促进城乡环境卫生和生态环境持续改善，预防控制疾病，提高人民群众健康水平和生活品质，推进健康新疆建设"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_a50b22545b23_1 (e : Review) :
    linked check_a50b22545b23_1 e = true ↔ e.sameVersion = true ∧ check_a50b22545b23_1.goals ≠ [] ∧
      (∀ g ∈ check_a50b22545b23_1.goals, e.supported g = true) ∧
      (∀ s, check_a50b22545b23_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a50b22545b23_1.background = some s → e.identified s = true) :=
  linked_iff check_a50b22545b23_1 e
set_option maxRecDepth 4096 in
example : tests check_a50b22545b23_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第一条（节选）　为了加强网络文明建设，全面促进文明办网、文明用网、文明上网、文明兴网，根据《中华人民共和国网络安全法》、国务院《互联网信息服务管理办法》等法律、行政法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d5b18d4c8fee_1 : Rule :=
  ⟨["加强网络文明建设，全面促进文明办网、文明用网、文明上网、文明兴网"], some "根据《中华人民共和国网络安全法》、国务院《互联网信息服务管理办法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_d5b18d4c8fee_1 (e : Review) :
    linked check_d5b18d4c8fee_1 e = true ↔ e.sameVersion = true ∧ check_d5b18d4c8fee_1.goals ≠ [] ∧
      (∀ g ∈ check_d5b18d4c8fee_1.goals, e.supported g = true) ∧
      (∀ s, check_d5b18d4c8fee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d5b18d4c8fee_1.background = some s → e.identified s = true) :=
  linked_iff check_d5b18d4c8fee_1 e
set_option maxRecDepth 4096 in
example : tests check_d5b18d4c8fee_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第一条（节选）　为了保护、发展和合理利用野生植物资源，保护生物多样性，维护生态平衡，防治土地荒漠化，根据《中华人民共和国野生植物保护条例》和有关法律、法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e2f21b789202_1 : Rule :=
  ⟨["保护、发展和合理利用野生植物资源，保护生物多样性，维护生态平衡，防治土地荒漠化"], some "根据《中华人民共和国野生植物保护条例》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_e2f21b789202_1 (e : Review) :
    linked check_e2f21b789202_1 e = true ↔ e.sameVersion = true ∧ check_e2f21b789202_1.goals ≠ [] ∧
      (∀ g ∈ check_e2f21b789202_1.goals, e.supported g = true) ∧
      (∀ s, check_e2f21b789202_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e2f21b789202_1.background = some s → e.identified s = true) :=
  linked_iff check_e2f21b789202_1 e
set_option maxRecDepth 4096 in
example : tests check_e2f21b789202_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
