import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，弘扬和践行社会主义核心价值观，根据《中华人民共和国反家庭暴力法》等法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_169c35ea7c19_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，弘扬和践行社会主义核心价值观"], some "根据《中华人民共和国反家庭暴力法》等法律法规", some "结合本省实际"⟩
theorem rule_169c35ea7c19_1 (e : Review) :
    linked check_169c35ea7c19_1 e = true ↔ e.sameVersion = true ∧ check_169c35ea7c19_1.goals ≠ [] ∧
      (∀ g ∈ check_169c35ea7c19_1.goals, e.supported g = true) ∧
      (∀ s, check_169c35ea7c19_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_169c35ea7c19_1.background = some s → e.identified s = true) :=
  linked_iff check_169c35ea7c19_1 e
set_option maxRecDepth 4096 in
example : tests check_169c35ea7c19_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第一条（节选）　为了有效保护古茶树，规范古茶树的管理和利用，保护生物多样性，促进可持续发展，根据有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_7728ff36266a_1 : Rule :=
  ⟨["有效保护古茶树，规范古茶树的管理和利用，保护生物多样性，促进可持续发展"], some "根据有关法律、法规", some "结合本省实际"⟩
theorem rule_7728ff36266a_1 (e : Review) :
    linked check_7728ff36266a_1 e = true ↔ e.sameVersion = true ∧ check_7728ff36266a_1.goals ≠ [] ∧
      (∀ g ∈ check_7728ff36266a_1.goals, e.supported g = true) ∧
      (∀ s, check_7728ff36266a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7728ff36266a_1.background = some s → e.identified s = true) :=
  linked_iff check_7728ff36266a_1 e
set_option maxRecDepth 4096 in
example : tests check_7728ff36266a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第一条（节选）　为了加强建设工程抗震设防管理工作，提高建设工程抗震能力，减轻地震灾害，保护人民的生命和财产安全，根据《中华人民共和国防震减灾法》、《中华人民共和国建筑法》等有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_6f45621a6835_1 : Rule :=
  ⟨["加强建设工程抗震设防管理工作，提高建设工程抗震能力，减轻地震灾害，保护人民的生命和财产安全"], some "根据《中华人民共和国防震减灾法》、《中华人民共和国建筑法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_6f45621a6835_1 (e : Review) :
    linked check_6f45621a6835_1 e = true ↔ e.sameVersion = true ∧ check_6f45621a6835_1.goals ≠ [] ∧
      (∀ g ∈ check_6f45621a6835_1.goals, e.supported g = true) ∧
      (∀ s, check_6f45621a6835_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6f45621a6835_1.background = some s → e.identified s = true) :=
  linked_iff check_6f45621a6835_1 e
set_option maxRecDepth 4096 in
example : tests check_6f45621a6835_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源和生物多样性，维护生态安全，根据《中华人民共和国森林法》、国务院《森林防火条例》等有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_329dec0875f5_1 : Rule :=
  ⟨["有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源和生物多样性，维护生态安全"], some "根据《中华人民共和国森林法》、国务院《森林防火条例》等有关法律、法规", some "结合本省实际"⟩
theorem rule_329dec0875f5_1 (e : Review) :
    linked check_329dec0875f5_1 e = true ↔ e.sameVersion = true ∧ check_329dec0875f5_1.goals ≠ [] ∧
      (∀ g ∈ check_329dec0875f5_1.goals, e.supported g = true) ∧
      (∀ s, check_329dec0875f5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_329dec0875f5_1.background = some s → e.identified s = true) :=
  linked_iff check_329dec0875f5_1 e
set_option maxRecDepth 4096 in
example : tests check_329dec0875f5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第一条（节选）　为了加强水文管理，规范水文工作，发展水文事业，促进经济社会的可持续发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水文条例》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_233b9ca539c8_1 : Rule :=
  ⟨["加强水文管理，规范水文工作，发展水文事业，促进经济社会的可持续发展"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水文条例》等法律、法规", some "结合本省实际"⟩
theorem rule_233b9ca539c8_1 (e : Review) :
    linked check_233b9ca539c8_1 e = true ↔ e.sameVersion = true ∧ check_233b9ca539c8_1.goals ≠ [] ∧
      (∀ g ∈ check_233b9ca539c8_1.goals, e.supported g = true) ∧
      (∀ s, check_233b9ca539c8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_233b9ca539c8_1.background = some s → e.identified s = true) :=
  linked_iff check_233b9ca539c8_1 e
set_option maxRecDepth 4096 in
example : tests check_233b9ca539c8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能及生物多样性，筑牢国家西南生态安全屏障，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_bef07a7c59a9_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能及生物多样性，筑牢国家西南生态安全屏障，促进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国湿地保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_bef07a7c59a9_1 (e : Review) :
    linked check_bef07a7c59a9_1 e = true ↔ e.sameVersion = true ∧ check_bef07a7c59a9_1.goals ≠ [] ∧
      (∀ g ∈ check_bef07a7c59a9_1.goals, e.supported g = true) ∧
      (∀ s, check_bef07a7c59a9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bef07a7c59a9_1.background = some s → e.identified s = true) :=
  linked_iff check_bef07a7c59a9_1 e
set_option maxRecDepth 4096 in
example : tests check_bef07a7c59a9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第一条（节选）　为了保护生物多样性，保障生态安全，推进生态文明建设，促进经济社会可持续发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_79a220f59bf1_1 : Rule :=
  ⟨["保护生物多样性，保障生态安全，推进生态文明建设，促进经济社会可持续发展，实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》等法律、法规", some "结合本省实际"⟩
theorem rule_79a220f59bf1_1 (e : Review) :
    linked check_79a220f59bf1_1 e = true ↔ e.sameVersion = true ∧ check_79a220f59bf1_1.goals ≠ [] ∧
      (∀ g ∈ check_79a220f59bf1_1.goals, e.supported g = true) ∧
      (∀ s, check_79a220f59bf1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_79a220f59bf1_1.background = some s → e.identified s = true) :=
  linked_iff check_79a220f59bf1_1 e
set_option maxRecDepth 4096 in
example : tests check_79a220f59bf1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第一条（节选）　为了加强药品监督管理，保证药品质量，保障人体用药安全，维护人民身体健康和用药的合法权益，促进医药产业健康发展，根据《中华人民共和国药品管理法》（以下简称《药品管理法》）和《中华人民共和国药品管理法实施条例》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_517a249f2352_1 : Rule :=
  ⟨["加强药品监督管理，保证药品质量，保障人体用药安全，维护人民身体健康和用药的合法权益，促进医药产业健康发展"], some "根据《中华人民共和国药品管理法》（以下简称《药品管理法》）和《中华人民共和国药品管理法实施条例》等法律、法规", some "结合本省实际"⟩
theorem rule_517a249f2352_1 (e : Review) :
    linked check_517a249f2352_1 e = true ↔ e.sameVersion = true ∧ check_517a249f2352_1.goals ≠ [] ∧
      (∀ g ∈ check_517a249f2352_1.goals, e.supported g = true) ∧
      (∀ s, check_517a249f2352_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_517a249f2352_1.background = some s → e.identified s = true) :=
  linked_iff check_517a249f2352_1 e
set_option maxRecDepth 4096 in
example : tests check_517a249f2352_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
