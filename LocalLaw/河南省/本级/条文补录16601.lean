import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第一条（节选）　为了传承创新发展中医药，推进健康河南建设，保护人民健康，根据《中华人民共和国中医药法》和有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_43f39eac41b4_1 : Rule :=
  ⟨["传承创新发展中医药，推进健康河南建设，保护人民健康"], some "根据《中华人民共和国中医药法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_43f39eac41b4_1 (e : Review) :
    linked check_43f39eac41b4_1 e = true ↔ e.sameVersion = true ∧ check_43f39eac41b4_1.goals ≠ [] ∧
      (∀ g ∈ check_43f39eac41b4_1.goals, e.supported g = true) ∧
      (∀ s, check_43f39eac41b4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_43f39eac41b4_1.background = some s → e.identified s = true) :=
  linked_iff check_43f39eac41b4_1 e
set_option maxRecDepth 4096 in
example : tests check_43f39eac41b4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，弘扬和践行社会主义核心价值观，促进家庭和谐、社会稳定，根据《中华人民共和国反家庭暴力法》和其他有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_88c8522c2377_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，弘扬和践行社会主义核心价值观，促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_88c8522c2377_1 (e : Review) :
    linked check_88c8522c2377_1 e = true ↔ e.sameVersion = true ∧ check_88c8522c2377_1.goals ≠ [] ∧
      (∀ g ∈ check_88c8522c2377_1.goals, e.supported g = true) ∧
      (∀ s, check_88c8522c2377_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_88c8522c2377_1.background = some s → e.identified s = true) :=
  linked_iff check_88c8522c2377_1 e
set_option maxRecDepth 4096 in
example : tests check_88c8522c2377_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第一条（节选）　为了维护国家安全，规范国家安全技术保卫工作，根据《中华人民共和国国家安全法》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5dacc0773899_1 : Rule :=
  ⟨["维护国家安全，规范国家安全技术保卫工作"], some "根据《中华人民共和国国家安全法》等法律、法规", some "结合本省实际"⟩
theorem rule_5dacc0773899_1 (e : Review) :
    linked check_5dacc0773899_1 e = true ↔ e.sameVersion = true ∧ check_5dacc0773899_1.goals ≠ [] ∧
      (∀ g ∈ check_5dacc0773899_1.goals, e.supported g = true) ∧
      (∀ s, check_5dacc0773899_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5dacc0773899_1.background = some s → e.identified s = true) :=
  linked_iff check_5dacc0773899_1 e
set_option maxRecDepth 4096 in
example : tests check_5dacc0773899_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第一条（节选）　为了保障因工作遭受事故伤害或者患职业病的职工获得医疗救治和经济补偿的合法权益，促进工伤预防和工伤康复，分散用人单位的工伤风险，促进社会和谐稳定，根据《中华人民共和国社会保险法》和国务院《工伤保险条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8c347c7af640_1 : Rule :=
  ⟨["保障因工作遭受事故伤害或者患职业病的职工获得医疗救治和经济补偿的合法权益，促进工伤预防和工伤康复，分散用人单位的工伤风险，促进社会和谐稳定"], some "根据《中华人民共和国社会保险法》和国务院《工伤保险条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_8c347c7af640_1 (e : Review) :
    linked check_8c347c7af640_1 e = true ↔ e.sameVersion = true ∧ check_8c347c7af640_1.goals ≠ [] ∧
      (∀ g ∈ check_8c347c7af640_1.goals, e.supported g = true) ∧
      (∀ s, check_8c347c7af640_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8c347c7af640_1.background = some s → e.identified s = true) :=
  linked_iff check_8c347c7af640_1 e
set_option maxRecDepth 4096 in
example : tests check_8c347c7af640_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第一条（节选）　为了规范和加强征兵工作，根据《中华人民共和国兵役法》、《征兵工作条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_84b20201eed3_1 : Rule :=
  ⟨["规范和加强征兵工作"], some "根据《中华人民共和国兵役法》、《征兵工作条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_84b20201eed3_1 (e : Review) :
    linked check_84b20201eed3_1 e = true ↔ e.sameVersion = true ∧ check_84b20201eed3_1.goals ≠ [] ∧
      (∀ g ∈ check_84b20201eed3_1.goals, e.supported g = true) ∧
      (∀ s, check_84b20201eed3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_84b20201eed3_1.background = some s → e.identified s = true) :=
  linked_iff check_84b20201eed3_1 e
set_option maxRecDepth 4096 in
example : tests check_84b20201eed3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第一条（节选）　为了加强水利工程的建设和管理，保障水利工程安全和运行，发挥水利工程功能和效益，促进经济社会高质量发展，根据《中华人民共和国水法》《中华人民共和国防洪法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_f39e607db339_1 : Rule :=
  ⟨["加强水利工程的建设和管理，保障水利工程安全和运行，发挥水利工程功能和效益，促进经济社会高质量发展"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_f39e607db339_1 (e : Review) :
    linked check_f39e607db339_1 e = true ↔ e.sameVersion = true ∧ check_f39e607db339_1.goals ≠ [] ∧
      (∀ g ∈ check_f39e607db339_1.goals, e.supported g = true) ∧
      (∀ s, check_f39e607db339_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f39e607db339_1.background = some s → e.identified s = true) :=
  linked_iff check_f39e607db339_1 e
set_option maxRecDepth 4096 in
example : tests check_f39e607db339_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第一条（节选）　为了加强水文管理，促进水文工作，更好地为开发利用水资源、防治水旱灾害、保护水环境提供服务，根据《中华人民共和国水法》、《中华人民共和国防洪法》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_458597ad7836_1 : Rule :=
  ⟨["加强水文管理，促进水文工作，更好地为开发利用水资源、防治水旱灾害、保护水环境提供服务"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》等法律、法规", some "结合本省实际"⟩
theorem rule_458597ad7836_1 (e : Review) :
    linked check_458597ad7836_1 e = true ↔ e.sameVersion = true ∧ check_458597ad7836_1.goals ≠ [] ∧
      (∀ g ∈ check_458597ad7836_1.goals, e.supported g = true) ∧
      (∀ s, check_458597ad7836_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_458597ad7836_1.background = some s → e.identified s = true) :=
  linked_iff check_458597ad7836_1 e
set_option maxRecDepth 4096 in
example : tests check_458597ad7836_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第一条（节选）　为了保障人民健康，践行大卫生、大健康理念，动员全社会力量，预防控制重大疾病，进一步提高社会卫生健康综合治理水平，促进社会主义物质文明和精神文明建设，根据国家有关法律、法规，结合我省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_7c426a115fcb_1 : Rule :=
  ⟨["保障人民健康，践行大卫生、大健康理念，动员全社会力量，预防控制重大疾病，进一步提高社会卫生健康综合治理水平，促进社会主义物质文明和精神文明建设"], some "根据国家有关法律、法规", some "结合我省实际"⟩
theorem rule_7c426a115fcb_1 (e : Review) :
    linked check_7c426a115fcb_1 e = true ↔ e.sameVersion = true ∧ check_7c426a115fcb_1.goals ≠ [] ∧
      (∀ g ∈ check_7c426a115fcb_1.goals, e.supported g = true) ∧
      (∀ s, check_7c426a115fcb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7c426a115fcb_1.background = some s → e.identified s = true) :=
  linked_iff check_7c426a115fcb_1 e
set_option maxRecDepth 4096 in
example : tests check_7c426a115fcb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第一条（节选）　为了规范电信市场秩序，维护电信用户和电信业务经营者的合法权益，加强电信基础设施建设，保障电信网络和信息安全，提高电信服务水平，促进经济社会高质量发展，根据《中华人民共和国网络安全法》《中华人民共和国电信条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_c2668f00ea28_1 : Rule :=
  ⟨["规范电信市场秩序，维护电信用户和电信业务经营者的合法权益，加强电信基础设施建设，保障电信网络和信息安全，提高电信服务水平，促进经济社会高质量发展"], some "根据《中华人民共和国网络安全法》《中华人民共和国电信条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_c2668f00ea28_1 (e : Review) :
    linked check_c2668f00ea28_1 e = true ↔ e.sameVersion = true ∧ check_c2668f00ea28_1.goals ≠ [] ∧
      (∀ g ∈ check_c2668f00ea28_1.goals, e.supported g = true) ∧
      (∀ s, check_c2668f00ea28_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c2668f00ea28_1.background = some s → e.identified s = true) :=
  linked_iff check_c2668f00ea28_1 e
set_option maxRecDepth 4096 in
example : tests check_c2668f00ea28_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第一条（节选）　为了规范畜牧业生产经营行为，保障畜禽产品供给和质量安全，保护和合理利用畜禽遗传资源，培育和推广畜禽优良品种，振兴畜禽种业，维护畜牧业生产经营者的合法权益，防范公共卫生风险，促进畜牧业高质量发展，根据《中华人民共和国畜牧法》和有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_f4d2cdaac189_1 : Rule :=
  ⟨["规范畜牧业生产经营行为，保障畜禽产品供给和质量安全，保护和合理利用畜禽遗传资源，培育和推广畜禽优良品种，振兴畜禽种业，维护畜牧业生产经营者的合法权益，防范公共卫生风险，促进畜牧业高质量发展"], some "根据《中华人民共和国畜牧法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_f4d2cdaac189_1 (e : Review) :
    linked check_f4d2cdaac189_1 e = true ↔ e.sameVersion = true ∧ check_f4d2cdaac189_1.goals ≠ [] ∧
      (∀ g ∈ check_f4d2cdaac189_1.goals, e.supported g = true) ∧
      (∀ s, check_f4d2cdaac189_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f4d2cdaac189_1.background = some s → e.identified s = true) :=
  linked_iff check_f4d2cdaac189_1 e
set_option maxRecDepth 4096 in
example : tests check_f4d2cdaac189_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第一条（节选）　为了保护、发展和合理利用野生植物资源，保护生物多样性，维护生态平衡，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国野生植物保护条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_172c9066cf00_1 : Rule :=
  ⟨["保护、发展和合理利用野生植物资源，保护生物多样性，维护生态平衡"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国野生植物保护条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_172c9066cf00_1 (e : Review) :
    linked check_172c9066cf00_1 e = true ↔ e.sameVersion = true ∧ check_172c9066cf00_1.goals ≠ [] ∧
      (∀ g ∈ check_172c9066cf00_1.goals, e.supported g = true) ∧
      (∀ s, check_172c9066cf00_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_172c9066cf00_1.background = some s → e.identified s = true) :=
  linked_iff check_172c9066cf00_1 e
set_option maxRecDepth 4096 in
example : tests check_172c9066cf00_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
