import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第一条（节选）　为了规范企业工资集体协商行为，保障职工与企业双方的合法权益，构建和谐稳定的劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6678eb062d16_1 : Rule :=
  ⟨"规范企业工资集体协商行为，保障职工与企业双方的合法权益，构建和谐稳定的劳动关系", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_6678eb062d16_1 (e : Point → Fact) :
    review check_6678eb062d16_1 e = .consistent ↔
    e (.aim check_6678eb062d16_1.purpose) = .yes ∧ e (.localFacts check_6678eb062d16_1.locality) = .yes ∧
    (∀ s ∈ check_6678eb062d16_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6678eb062d16_1.general, e (.general s) = .yes) :=
  consistent_iff check_6678eb062d16_1 e
example : tests check_6678eb062d16_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第一条（节选）　为了加快发展新质生产力，促进低空经济高质量发展，打造具有核心竞争力和重要影响力的低空经济产业创新发展高地，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_87fabaf35add_1 : Rule :=
  ⟨"加快发展新质生产力，促进低空经济高质量发展，打造具有核心竞争力和重要影响力的低空经济产业创新发展高地", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_87fabaf35add_1 (e : Point → Fact) :
    review check_87fabaf35add_1 e = .consistent ↔
    e (.aim check_87fabaf35add_1.purpose) = .yes ∧ e (.localFacts check_87fabaf35add_1.locality) = .yes ∧
    (∀ s ∈ check_87fabaf35add_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_87fabaf35add_1.general, e (.general s) = .yes) :=
  consistent_iff check_87fabaf35add_1 e
example : tests check_87fabaf35add_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第一条（节选）　为促进本市行业协会发展，保护行业协会合法权益，规范行业协会的组织和行为，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_67a330f6da48_1 : Rule :=
  ⟨"促进本市行业协会发展，保护行业协会合法权益，规范行业协会的组织和行为", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_67a330f6da48_1 (e : Point → Fact) :
    review check_67a330f6da48_1 e = .consistent ↔
    e (.aim check_67a330f6da48_1.purpose) = .yes ∧ e (.localFacts check_67a330f6da48_1.locality) = .yes ∧
    (∀ s ∈ check_67a330f6da48_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_67a330f6da48_1.general, e (.general s) = .yes) :=
  consistent_iff check_67a330f6da48_1 e
example : tests check_67a330f6da48_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第一条（节选）　为了维护社会公共秩序和市容环境，保障公民身体健康和人身安全，加强养犬管理，规范养犬行为，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5109e43796b2_1 : Rule :=
  ⟨"维护社会公共秩序和市容环境，保障公民身体健康和人身安全，加强养犬管理，规范养犬行为", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5109e43796b2_1 (e : Point → Fact) :
    review check_5109e43796b2_1 e = .consistent ↔
    e (.aim check_5109e43796b2_1.purpose) = .yes ∧ e (.localFacts check_5109e43796b2_1.locality) = .yes ∧
    (∀ s ∈ check_5109e43796b2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5109e43796b2_1.general, e (.general s) = .yes) :=
  consistent_iff check_5109e43796b2_1 e
example : tests check_5109e43796b2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第一条（节选）　为了加强见义勇为人员的奖励和保护工作，保障见义勇为人员的合法权益，倡导见义勇为，弘扬社会正气，践行社会主义核心价值观，根据《江苏省奖励和保护见义勇为人员条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_58f8394d5e5b_1 : Rule :=
  ⟨"加强见义勇为人员的奖励和保护工作，保障见义勇为人员的合法权益，倡导见义勇为，弘扬社会正气，践行社会主义核心价值观", ["江苏省奖励和保护见义勇为人员条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_58f8394d5e5b_1 (e : Point → Fact) :
    review check_58f8394d5e5b_1 e = .consistent ↔
    e (.aim check_58f8394d5e5b_1.purpose) = .yes ∧ e (.localFacts check_58f8394d5e5b_1.locality) = .yes ∧
    (∀ s ∈ check_58f8394d5e5b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_58f8394d5e5b_1.general, e (.general s) = .yes) :=
  consistent_iff check_58f8394d5e5b_1 e
example : tests check_58f8394d5e5b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》、《江苏省残疾人保障条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_cd04728146cd_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法", "江苏省残疾人保障条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_cd04728146cd_1 (e : Point → Fact) :
    review check_cd04728146cd_1 e = .consistent ↔
    e (.aim check_cd04728146cd_1.purpose) = .yes ∧ e (.localFacts check_cd04728146cd_1.locality) = .yes ∧
    (∀ s ∈ check_cd04728146cd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cd04728146cd_1.general, e (.general s) = .yes) :=
  consistent_iff check_cd04728146cd_1 e
example : tests check_cd04728146cd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第一条（节选）　为了加强测绘管理，规范测绘行为，促进测绘事业发展，提高测绘公共服务保障能力，根据《中华人民共和国测绘法》《江苏省测绘地理信息条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e4502911af3b_1 : Rule :=
  ⟨"加强测绘管理，规范测绘行为，促进测绘事业发展，提高测绘公共服务保障能力", ["中华人民共和国测绘法", "江苏省测绘地理信息条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_e4502911af3b_1 (e : Point → Fact) :
    review check_e4502911af3b_1 e = .consistent ↔
    e (.aim check_e4502911af3b_1.purpose) = .yes ∧ e (.localFacts check_e4502911af3b_1.locality) = .yes ∧
    (∀ s ∈ check_e4502911af3b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e4502911af3b_1.general, e (.general s) = .yes) :=
  consistent_iff check_e4502911af3b_1 e
example : tests check_e4502911af3b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第一条（节选）　为了推动职业教育高质量发展，提高劳动者素质和技术技能水平，促进就业创业，加快发展新质生产力，打造产业科技创新高地，支撑中国式现代化无锡新实践，根据《中华人民共和国职业教育法》、《江苏省职业教育校企合作促进条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1b9d89d6a25f_1 : Rule :=
  ⟨"推动职业教育高质量发展，提高劳动者素质和技术技能水平，促进就业创业，加快发展新质生产力，打造产业科技创新高地，支撑中国式现代化无锡新实践", ["中华人民共和国职业教育法", "江苏省职业教育校企合作促进条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_1b9d89d6a25f_1 (e : Point → Fact) :
    review check_1b9d89d6a25f_1 e = .consistent ↔
    e (.aim check_1b9d89d6a25f_1.purpose) = .yes ∧ e (.localFacts check_1b9d89d6a25f_1.locality) = .yes ∧
    (∀ s ∈ check_1b9d89d6a25f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1b9d89d6a25f_1.general, e (.general s) = .yes) :=
  consistent_iff check_1b9d89d6a25f_1 e
example : tests check_1b9d89d6a25f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第一条（节选）　为了高水平建设国家级车联网先导区，强化技术创新引领，推动规模商业应用，提升智能交通水平，促进车联网产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1449a441bb63_1 : Rule :=
  ⟨"高水平建设国家级车联网先导区，强化技术创新引领，推动规模商业应用，提升智能交通水平，促进车联网产业高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_1449a441bb63_1 (e : Point → Fact) :
    review check_1449a441bb63_1 e = .consistent ↔
    e (.aim check_1449a441bb63_1.purpose) = .yes ∧ e (.localFacts check_1449a441bb63_1.locality) = .yes ∧
    (∀ s ∈ check_1449a441bb63_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1449a441bb63_1.general, e (.general s) = .yes) :=
  consistent_iff check_1449a441bb63_1 e
example : tests check_1449a441bb63_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
