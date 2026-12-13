import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第一条（节选）　为了传承和弘扬中医药，保障和促进中医药事业发展，保护公众健康，根据《中华人民共和国中医药法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2856aecad94c_1 : Rule :=
  ⟨["传承和弘扬中医药，保障和促进中医药事业发展，保护公众健康"], some "根据《中华人民共和国中医药法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_2856aecad94c_1 (e : Review) :
    linked check_2856aecad94c_1 e = true ↔ e.sameVersion = true ∧ check_2856aecad94c_1.goals ≠ [] ∧
      (∀ g ∈ check_2856aecad94c_1.goals, e.supported g = true) ∧
      (∀ s, check_2856aecad94c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2856aecad94c_1.background = some s → e.identified s = true) :=
  linked_iff check_2856aecad94c_1 e
set_option maxRecDepth 4096 in
example : tests check_2856aecad94c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，弘扬社会主义核心价值观，根据《中华人民共和国反家庭暴力法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a22419e101fd_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，弘扬社会主义核心价值观"], some "根据《中华人民共和国反家庭暴力法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_a22419e101fd_1 (e : Review) :
    linked check_a22419e101fd_1 e = true ↔ e.sameVersion = true ∧ check_a22419e101fd_1.goals ≠ [] ∧
      (∀ g ∈ check_a22419e101fd_1.goals, e.supported g = true) ∧
      (∀ s, check_a22419e101fd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a22419e101fd_1.background = some s → e.identified s = true) :=
  linked_iff check_a22419e101fd_1 e
set_option maxRecDepth 4096 in
example : tests check_a22419e101fd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，筑牢国家重要生态安全屏障，保障生态安全，促进国家生态文明高地建设，根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5b2da4494e73_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，筑牢国家重要生态安全屏障，保障生态安全，促进国家生态文明高地建设"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_5b2da4494e73_1 (e : Review) :
    linked check_5b2da4494e73_1 e = true ↔ e.sameVersion = true ∧ check_5b2da4494e73_1.goals ≠ [] ∧
      (∀ g ∈ check_5b2da4494e73_1.goals, e.supported g = true) ∧
      (∀ s, check_5b2da4494e73_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5b2da4494e73_1.background = some s → e.identified s = true) :=
  linked_iff check_5b2da4494e73_1 e
set_option maxRecDepth 4096 in
example : tests check_5b2da4494e73_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第一条（节选）　为了加强电信设施建设与保护，保障电信设施安全和通信畅通，维护电信用户和电信业务经营者的合法权益，维护公共安全，保障公共利益，促进经济社会发展，根据《中华人民共和国网络安全法》《中华人民共和国电信条例》和有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_78c568db1442_1 : Rule :=
  ⟨["加强电信设施建设与保护，保障电信设施安全和通信畅通，维护电信用户和电信业务经营者的合法权益，维护公共安全，保障公共利益，促进经济社会发展"], some "根据《中华人民共和国网络安全法》《中华人民共和国电信条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_78c568db1442_1 (e : Review) :
    linked check_78c568db1442_1 e = true ↔ e.sameVersion = true ∧ check_78c568db1442_1.goals ≠ [] ∧
      (∀ g ∈ check_78c568db1442_1.goals, e.supported g = true) ∧
      (∀ s, check_78c568db1442_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_78c568db1442_1.background = some s → e.identified s = true) :=
  linked_iff check_78c568db1442_1 e
set_option maxRecDepth 4096 in
example : tests check_78c568db1442_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第一条（节选）　为了保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进国家生态文明高地建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_3080f840915f_1 : Rule :=
  ⟨["保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进国家生态文明高地建设，促进人与自然和谐共生"], some "根据《中华人民共和国野生动物保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_3080f840915f_1 (e : Review) :
    linked check_3080f840915f_1 e = true ↔ e.sameVersion = true ∧ check_3080f840915f_1.goals ≠ [] ∧
      (∀ g ∈ check_3080f840915f_1.goals, e.supported g = true) ∧
      (∀ s, check_3080f840915f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3080f840915f_1.background = some s → e.identified s = true) :=
  linked_iff check_3080f840915f_1 e
set_option maxRecDepth 4096 in
example : tests check_3080f840915f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
