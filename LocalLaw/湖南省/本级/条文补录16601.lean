import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第一条（节选）　为了加强外来物种的管理，防治外来物种危害，保护生物多样性，维护生态安全，保障人体健康，根据国家有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a23e6517915b_1 : Rule :=
  ⟨["加强外来物种的管理，防治外来物种危害，保护生物多样性，维护生态安全，保障人体健康"], some "根据国家有关法律、行政法规", some "结合本省实际"⟩
theorem rule_a23e6517915b_1 (e : Review) :
    linked check_a23e6517915b_1 e = true ↔ e.sameVersion = true ∧ check_a23e6517915b_1.goals ≠ [] ∧
      (∀ g ∈ check_a23e6517915b_1.goals, e.supported g = true) ∧
      (∀ s, check_a23e6517915b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a23e6517915b_1.background = some s → e.identified s = true) :=
  linked_iff check_a23e6517915b_1 e
set_option maxRecDepth 4096 in
example : tests check_a23e6517915b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第一条（节选）　为了有效预防和妥善处理学生人身伤害事故，保护学生和学校的合法权益，维护正常的教育教学秩序，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_9d2f422ff47c_1 : Rule :=
  ⟨["有效预防和妥善处理学生人身伤害事故，保护学生和学校的合法权益，维护正常的教育教学秩序"], some "根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_9d2f422ff47c_1 (e : Review) :
    linked check_9d2f422ff47c_1 e = true ↔ e.sameVersion = true ∧ check_9d2f422ff47c_1.goals ≠ [] ∧
      (∀ g ∈ check_9d2f422ff47c_1.goals, e.supported g = true) ∧
      (∀ s, check_9d2f422ff47c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9d2f422ff47c_1.background = some s → e.identified s = true) :=
  linked_iff check_9d2f422ff47c_1 e
set_option maxRecDepth 4096 in
example : tests check_9d2f422ff47c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第一条（节选）　为了保障和促进中医药传承创新发展，保护人民生命安全和身体健康，根据《中华人民共和国中医药法》和有关法律、行政法规的规定，结合本省实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_74c4c22163d5_1 : Rule :=
  ⟨["保障和促进中医药传承创新发展，保护人民生命安全和身体健康"], some "根据《中华人民共和国中医药法》和有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_74c4c22163d5_1 (e : Review) :
    linked check_74c4c22163d5_1 e = true ↔ e.sameVersion = true ∧ check_74c4c22163d5_1.goals ≠ [] ∧
      (∀ g ∈ check_74c4c22163d5_1.goals, e.supported g = true) ∧
      (∀ s, check_74c4c22163d5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_74c4c22163d5_1.background = some s → e.identified s = true) :=
  linked_iff check_74c4c22163d5_1 e
set_option maxRecDepth 4096 in
example : tests check_74c4c22163d5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，促进家庭和谐、社会稳定，培育和践行社会主义核心价值观，根据《中华人民共和国反家庭暴力法》等法律的规定，结合本省实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_953d6b5ac9f7_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，促进家庭和谐、社会稳定，培育和践行社会主义核心价值观"], some "根据《中华人民共和国反家庭暴力法》等法律的规定", some "结合本省实际"⟩
theorem rule_953d6b5ac9f7_1 (e : Review) :
    linked check_953d6b5ac9f7_1 e = true ↔ e.sameVersion = true ∧ check_953d6b5ac9f7_1.goals ≠ [] ∧
      (∀ g ∈ check_953d6b5ac9f7_1.goals, e.supported g = true) ∧
      (∀ s, check_953d6b5ac9f7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_953d6b5ac9f7_1.background = some s → e.identified s = true) :=
  linked_iff check_953d6b5ac9f7_1 e
set_option maxRecDepth 4096 in
example : tests check_953d6b5ac9f7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第一条（节选）　为了规范数据处理活动，加强数据资源管理，保护数据权益，保障数据安全，促进数据共享开放和流通利用，推动数据要素赋能新质生产力，加快建设数据强省，全面服务经济社会高质量发展，根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》《中华人民共和国网络安全法》和国务院《政务数据共享条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_466adab482f1_1 : Rule :=
  ⟨["规范数据处理活动，加强数据资源管理，保护数据权益，保障数据安全，促进数据共享开放和流通利用，推动数据要素赋能新质生产力，加快建设数据强省，全面服务经济社会高质量发展"], some "根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》《中华人民共和国网络安全法》和国务院《政务数据共享条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_466adab482f1_1 (e : Review) :
    linked check_466adab482f1_1 e = true ↔ e.sameVersion = true ∧ check_466adab482f1_1.goals ≠ [] ∧
      (∀ g ∈ check_466adab482f1_1.goals, e.supported g = true) ∧
      (∀ s, check_466adab482f1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_466adab482f1_1.background = some s → e.identified s = true) :=
  linked_iff check_466adab482f1_1 e
set_option maxRecDepth 4096 in
example : tests check_466adab482f1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第一条（节选）　为了预防和减轻农业有害生物危害,加强植物保护,促进农业可持续发展,根据《中华人民共和国农业法》、《中华人民共和国农业技术推广法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_3b05063f65c1_1 : Rule :=
  ⟨["预防和减轻农业有害生物危害,加强植物保护,促进农业可持续发展"], some "根据《中华人民共和国农业法》、《中华人民共和国农业技术推广法》和其他有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_3b05063f65c1_1 (e : Review) :
    linked check_3b05063f65c1_1 e = true ↔ e.sameVersion = true ∧ check_3b05063f65c1_1.goals ≠ [] ∧
      (∀ g ∈ check_3b05063f65c1_1.goals, e.supported g = true) ∧
      (∀ s, check_3b05063f65c1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3b05063f65c1_1.background = some s → e.identified s = true) :=
  linked_iff check_3b05063f65c1_1 e
set_option maxRecDepth 4096 in
example : tests check_3b05063f65c1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第一条（节选）　为了加强水利工程管理，保障水利工程安全运行，保护人民生命财产安全，发挥水利工程的功能和效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国长江保护法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d4af416641b6_1 : Rule :=
  ⟨["加强水利工程管理，保障水利工程安全运行，保护人民生命财产安全，发挥水利工程的功能和效益"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国长江保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_d4af416641b6_1 (e : Review) :
    linked check_d4af416641b6_1 e = true ↔ e.sameVersion = true ∧ check_d4af416641b6_1.goals ≠ [] ∧
      (∀ g ∈ check_d4af416641b6_1.goals, e.supported g = true) ∧
      (∀ s, check_d4af416641b6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4af416641b6_1.background = some s → e.identified s = true) :=
  linked_iff check_d4af416641b6_1 e
set_option maxRecDepth 4096 in
example : tests check_d4af416641b6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第一条（节选）　为了规范通信设施的建设，提高通信服务质量，保障通信安全，促进通信业的健康发展，维护通信用户和通信业务经营者的合法权益，根据《中华人民共和国网络安全法》、国务院《电信条例》和有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_7fc5fe70fe96_1 : Rule :=
  ⟨["规范通信设施的建设，提高通信服务质量，保障通信安全，促进通信业的健康发展，维护通信用户和通信业务经营者的合法权益"], some "根据《中华人民共和国网络安全法》、国务院《电信条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_7fc5fe70fe96_1 (e : Review) :
    linked check_7fc5fe70fe96_1 e = true ↔ e.sameVersion = true ∧ check_7fc5fe70fe96_1.goals ≠ [] ∧
      (∀ g ∈ check_7fc5fe70fe96_1.goals, e.supported g = true) ∧
      (∀ s, check_7fc5fe70fe96_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7fc5fe70fe96_1.background = some s → e.identified s = true) :=
  linked_iff check_7fc5fe70fe96_1 e
set_option maxRecDepth 4096 in
example : tests check_7fc5fe70fe96_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
