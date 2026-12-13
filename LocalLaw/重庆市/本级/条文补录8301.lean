import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第一条（节选）　为了加强乡、民族乡、镇人民代表大会的工作，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的有关规定，结合本市实际，制定本条例。
制定目的与具名依据核对
-/
def check_2469a33f4d6e_1 : Rule :=
  ⟨"加强乡、民族乡、镇人民代表大会的工作", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国全国人民代表大会和地方各级人民代表大会代表法", "中华人民共和国全国人民代表大会和地方各级人民代表大会选举法"], none, "结合本市实际"⟩
theorem rule_2469a33f4d6e_1 (e : Point → Fact) :
    review check_2469a33f4d6e_1 e = .consistent ↔
    e (.aim check_2469a33f4d6e_1.purpose) = .yes ∧ e (.localFacts check_2469a33f4d6e_1.locality) = .yes ∧
    (∀ s ∈ check_2469a33f4d6e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2469a33f4d6e_1.general, e (.general s) = .yes) :=
  consistent_iff check_2469a33f4d6e_1 e
example : tests check_2469a33f4d6e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境的协调、可持续发展，推行计划生育，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展，维护公民的合法权益，促进家庭幸福、民族繁荣与社会进步，根据《中华人民共和国人口与计划生育法》以及有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_300e74380f35_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境的协调、可持续发展，推行计划生育，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展，维护公民的合法权益，促进家庭幸福、民族繁荣与社会进步", ["中华人民共和国人口与计划生育法"], some "以及有关法律、行政法规", "结合本市实际"⟩
theorem rule_300e74380f35_1 (e : Point → Fact) :
    review check_300e74380f35_1 e = .consistent ↔
    e (.aim check_300e74380f35_1.purpose) = .yes ∧ e (.localFacts check_300e74380f35_1.locality) = .yes ∧
    (∀ s ∈ check_300e74380f35_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_300e74380f35_1.general, e (.general s) = .yes) :=
  consistent_iff check_300e74380f35_1 e
example : tests check_300e74380f35_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第一条（节选）　为了规范和加强人民调解工作，及时化解民间纠纷，促进社会和谐稳定，根据《中华人民共和国民事诉讼法》、《人民调解委员会组织条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d7c2c61d3d90_1 : Rule :=
  ⟨"规范和加强人民调解工作，及时化解民间纠纷，促进社会和谐稳定", ["中华人民共和国民事诉讼法", "人民调解委员会组织条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_d7c2c61d3d90_1 (e : Point → Fact) :
    review check_d7c2c61d3d90_1 e = .consistent ↔
    e (.aim check_d7c2c61d3d90_1.purpose) = .yes ∧ e (.localFacts check_d7c2c61d3d90_1.locality) = .yes ∧
    (∀ s ∈ check_d7c2c61d3d90_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d7c2c61d3d90_1.general, e (.general s) = .yes) :=
  consistent_iff check_d7c2c61d3d90_1 e
example : tests check_d7c2c61d3d90_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第一条（节选）　为规范供用电行为，维护供用电秩序，保障供用电安全和社会公共利益，维护供电企业和用电人的合法权益，促进经济社会发展，根据《中华人民共和国电力法》等有关法律、行政法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9b38fdc929af_1 : Rule :=
  ⟨"规范供用电行为，维护供用电秩序，保障供用电安全和社会公共利益，维护供电企业和用电人的合法权益，促进经济社会发展", ["中华人民共和国电力法"], some "等有关法律、行政法规规定", "结合本市实际"⟩
theorem rule_9b38fdc929af_1 (e : Point → Fact) :
    review check_9b38fdc929af_1 e = .consistent ↔
    e (.aim check_9b38fdc929af_1.purpose) = .yes ∧ e (.localFacts check_9b38fdc929af_1.locality) = .yes ∧
    (∀ s ∈ check_9b38fdc929af_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9b38fdc929af_1.general, e (.general s) = .yes) :=
  consistent_iff check_9b38fdc929af_1 e
example : tests check_9b38fdc929af_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第一条（节选）　为了规范供销合作社的组织和行为，维护供销合作社合法权益，根据相关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b6d4c568f101_1 : Rule :=
  ⟨"规范供销合作社的组织和行为，维护供销合作社合法权益", [], some "相关法律、行政法规", "结合本市实际"⟩
theorem rule_b6d4c568f101_1 (e : Point → Fact) :
    review check_b6d4c568f101_1 e = .consistent ↔
    e (.aim check_b6d4c568f101_1.purpose) = .yes ∧ e (.localFacts check_b6d4c568f101_1.locality) = .yes ∧
    (∀ s ∈ check_b6d4c568f101_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b6d4c568f101_1.general, e (.general s) = .yes) :=
  consistent_iff check_b6d4c568f101_1 e
example : tests check_b6d4c568f101_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第一条（节选）　为了保持国家机关同人民群众的密切联系，保护信访人的合法权益，规范信访工作和信访行为，维护信访秩序，促进社会和谐，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1c2cf33144fc_1 : Rule :=
  ⟨"保持国家机关同人民群众的密切联系，保护信访人的合法权益，规范信访工作和信访行为，维护信访秩序，促进社会和谐", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_1c2cf33144fc_1 (e : Point → Fact) :
    review check_1c2cf33144fc_1 e = .consistent ↔
    e (.aim check_1c2cf33144fc_1.purpose) = .yes ∧ e (.localFacts check_1c2cf33144fc_1.locality) = .yes ∧
    (∀ s ∈ check_1c2cf33144fc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1c2cf33144fc_1.general, e (.general s) = .yes) :=
  consistent_iff check_1c2cf33144fc_1 e
example : tests check_1c2cf33144fc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第一条（节选）　为了加强公园规划、建设和管理，改善生态环境，美化城市，增进公民身心健康，根据有关法律、行政法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_52d3e02b61e6_1 : Rule :=
  ⟨"加强公园规划、建设和管理，改善生态环境，美化城市，增进公民身心健康", [], some "有关法律、行政法规的规定", "结合本市实际"⟩
theorem rule_52d3e02b61e6_1 (e : Point → Fact) :
    review check_52d3e02b61e6_1 e = .consistent ↔
    e (.aim check_52d3e02b61e6_1.purpose) = .yes ∧ e (.localFacts check_52d3e02b61e6_1.locality) = .yes ∧
    (∀ s ∈ check_52d3e02b61e6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_52d3e02b61e6_1.general, e (.general s) = .yes) :=
  consistent_iff check_52d3e02b61e6_1 e
example : tests check_52d3e02b61e6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第一条（节选）　为了规范养犬行为，保障公众人身财产安全，维护社会公共秩序和环境卫生，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_94ba3c592b64_1 : Rule :=
  ⟨"规范养犬行为，保障公众人身财产安全，维护社会公共秩序和环境卫生", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_94ba3c592b64_1 (e : Point → Fact) :
    review check_94ba3c592b64_1 e = .consistent ↔
    e (.aim check_94ba3c592b64_1.purpose) = .yes ∧ e (.localFacts check_94ba3c592b64_1.locality) = .yes ∧
    (∀ s ∈ check_94ba3c592b64_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_94ba3c592b64_1.general, e (.general s) = .yes) :=
  consistent_iff check_94ba3c592b64_1 e
example : tests check_94ba3c592b64_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第一条（节选）　为了促进社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益，优化营商环境，根据《中华人民共和国反不正当竞争法》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1e0c451093a7_1 : Rule :=
  ⟨"促进社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益，优化营商环境", ["中华人民共和国反不正当竞争法"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_1e0c451093a7_1 (e : Point → Fact) :
    review check_1e0c451093a7_1 e = .consistent ↔
    e (.aim check_1e0c451093a7_1.purpose) = .yes ∧ e (.localFacts check_1e0c451093a7_1.locality) = .yes ∧
    (∀ s ∈ check_1e0c451093a7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1e0c451093a7_1.general, e (.general s) = .yes) :=
  consistent_iff check_1e0c451093a7_1 e
example : tests check_1e0c451093a7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第一条（节选）　为了规范国家教育考试行为，保障国家教育考试的公正有序，维护参加国家教育考试人员的合法权益，根据《中华人民共和国教育法》及有关法律、行政法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_dcc49163d979_1 : Rule :=
  ⟨"规范国家教育考试行为，保障国家教育考试的公正有序，维护参加国家教育考试人员的合法权益", ["中华人民共和国教育法"], some "及有关法律、行政法规的规定", "结合本市实际"⟩
theorem rule_dcc49163d979_1 (e : Point → Fact) :
    review check_dcc49163d979_1 e = .consistent ↔
    e (.aim check_dcc49163d979_1.purpose) = .yes ∧ e (.localFacts check_dcc49163d979_1.locality) = .yes ∧
    (∀ s ∈ check_dcc49163d979_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dcc49163d979_1.general, e (.general s) = .yes) :=
  consistent_iff check_dcc49163d979_1 e
example : tests check_dcc49163d979_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第一条（节选）　为了规范土地房屋权属登记行为，保护土地房屋权利人合法权益，维护房地产市场秩序，根据《中华人民共和国民法典》、《中华人民共和国土地管理法》、《中华人民共和国城市房地产管理法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_093e81c0475a_1 : Rule :=
  ⟨"规范土地房屋权属登记行为，保护土地房屋权利人合法权益，维护房地产市场秩序", ["中华人民共和国民法典", "中华人民共和国土地管理法", "中华人民共和国城市房地产管理法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_093e81c0475a_1 (e : Point → Fact) :
    review check_093e81c0475a_1 e = .consistent ↔
    e (.aim check_093e81c0475a_1.purpose) = .yes ∧ e (.localFacts check_093e81c0475a_1.locality) = .yes ∧
    (∀ s ∈ check_093e81c0475a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_093e81c0475a_1.general, e (.general s) = .yes) :=
  consistent_iff check_093e81c0475a_1 e
example : tests check_093e81c0475a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第一条（节选）　为了科学制定城乡规划，加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡统筹发展和经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_be7bfb6ca5d0_1 : Rule :=
  ⟨"科学制定城乡规划，加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡统筹发展和经济社会全面协调可持续发展", ["中华人民共和国城乡规划法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_be7bfb6ca5d0_1 (e : Point → Fact) :
    review check_be7bfb6ca5d0_1 e = .consistent ↔
    e (.aim check_be7bfb6ca5d0_1.purpose) = .yes ∧ e (.localFacts check_be7bfb6ca5d0_1.locality) = .yes ∧
    (∀ s ∈ check_be7bfb6ca5d0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_be7bfb6ca5d0_1.general, e (.general s) = .yes) :=
  consistent_iff check_be7bfb6ca5d0_1 e
example : tests check_be7bfb6ca5d0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第一条（节选）　为了促进城市园林绿化事业发展，加强生态环境保护，改善人居环境，增进人民身心健康，根据《中华人民共和国城乡规划法》《城市绿化条例》等有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_11d468cecb90_1 : Rule :=
  ⟨"促进城市园林绿化事业发展，加强生态环境保护，改善人居环境，增进人民身心健康", ["中华人民共和国城乡规划法", "城市绿化条例"], some "等有关法律、行政法规", "结合本市实际"⟩
theorem rule_11d468cecb90_1 (e : Point → Fact) :
    review check_11d468cecb90_1 e = .consistent ↔
    e (.aim check_11d468cecb90_1.purpose) = .yes ∧ e (.localFacts check_11d468cecb90_1.locality) = .yes ∧
    (∀ s ∈ check_11d468cecb90_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_11d468cecb90_1.general, e (.general s) = .yes) :=
  consistent_iff check_11d468cecb90_1 e
example : tests check_11d468cecb90_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第一条（节选）　为了规范城镇房地产交易行为，维护房地产市场秩序，保障房地产权利人的合法权益，促进房地产市场健康发展，根据《中华人民共和国民法典》、《中华人民共和国城市房地产管理法》等法律和行政法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5ac1555f3637_1 : Rule :=
  ⟨"规范城镇房地产交易行为，维护房地产市场秩序，保障房地产权利人的合法权益，促进房地产市场健康发展", ["中华人民共和国民法典", "中华人民共和国城市房地产管理法"], some "等法律和行政法规的规定", "结合本市实际"⟩
theorem rule_5ac1555f3637_1 (e : Point → Fact) :
    review check_5ac1555f3637_1 e = .consistent ↔
    e (.aim check_5ac1555f3637_1.purpose) = .yes ∧ e (.localFacts check_5ac1555f3637_1.locality) = .yes ∧
    (∀ s ∈ check_5ac1555f3637_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5ac1555f3637_1.general, e (.general s) = .yes) :=
  consistent_iff check_5ac1555f3637_1 e
example : tests check_5ac1555f3637_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第一条（节选）　为了保证本市各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律的规定，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_a75e051f3c19_1 : Rule :=
  ⟨"保证本市各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用", ["中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "和有关法律的规定", "结合本市实际"⟩
theorem rule_a75e051f3c19_1 (e : Point → Fact) :
    review check_a75e051f3c19_1 e = .consistent ↔
    e (.aim check_a75e051f3c19_1.purpose) = .yes ∧ e (.localFacts check_a75e051f3c19_1.locality) = .yes ∧
    (∀ s ∈ check_a75e051f3c19_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a75e051f3c19_1.general, e (.general s) = .yes) :=
  consistent_iff check_a75e051f3c19_1 e
example : tests check_a75e051f3c19_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_9c2f813d52fd_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合本市实际"⟩
theorem rule_9c2f813d52fd_1 (e : Point → Fact) :
    review check_9c2f813d52fd_1 e = .consistent ↔
    e (.aim check_9c2f813d52fd_1.purpose) = .yes ∧ e (.localFacts check_9c2f813d52fd_1.locality) = .yes ∧
    (∀ s ∈ check_9c2f813d52fd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9c2f813d52fd_1.general, e (.general s) = .yes) :=
  consistent_iff check_9c2f813d52fd_1 e
example : tests check_9c2f813d52fd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第一条（节选）　为加强文物的保护和管理，根据《中华人民共和国文物保护法》和《中华人民共和国文物保护法实施条例》，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_03ddb6e88d9a_1 : Rule :=
  ⟨"加强文物的保护和管理", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例"], none, "结合本市实际"⟩
theorem rule_03ddb6e88d9a_1 (e : Point → Fact) :
    review check_03ddb6e88d9a_1 e = .consistent ↔
    e (.aim check_03ddb6e88d9a_1.purpose) = .yes ∧ e (.localFacts check_03ddb6e88d9a_1.locality) = .yes ∧
    (∀ s ∈ check_03ddb6e88d9a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_03ddb6e88d9a_1.general, e (.general s) = .yes) :=
  consistent_iff check_03ddb6e88d9a_1 e
example : tests check_03ddb6e88d9a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第一条（节选）　为了促进民族自治地方经济和社会发展，根据《中华人民共和国民族区域自治法》和《国务院实施〈中华人民共和国民族区域自治法〉若干规定》，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_637354c87c7d_1 : Rule :=
  ⟨"促进民族自治地方经济和社会发展", ["中华人民共和国民族区域自治法", "国务院实施〈中华人民共和国民族区域自治法〉若干规定"], none, "结合本市实际"⟩
theorem rule_637354c87c7d_1 (e : Point → Fact) :
    review check_637354c87c7d_1 e = .consistent ↔
    e (.aim check_637354c87c7d_1.purpose) = .yes ∧ e (.localFacts check_637354c87c7d_1.locality) = .yes ∧
    (∀ s ∈ check_637354c87c7d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_637354c87c7d_1.general, e (.general s) = .yes) :=
  consistent_iff check_637354c87c7d_1 e
example : tests check_637354c87c7d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第一条（节选）　为了加强审计监督，规范审计行为，维护财政经济秩序和社会公共利益，提高财政资金使用效益，促进廉政建设，保障国民经济和社会健康发展，根据《中华人民共和国审计法》《中华人民共和国审计法实施条例》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_81c1be8200d1_1 : Rule :=
  ⟨"加强审计监督，规范审计行为，维护财政经济秩序和社会公共利益，提高财政资金使用效益，促进廉政建设，保障国民经济和社会健康发展", ["中华人民共和国审计法", "中华人民共和国审计法实施条例"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_81c1be8200d1_1 (e : Point → Fact) :
    review check_81c1be8200d1_1 e = .consistent ↔
    e (.aim check_81c1be8200d1_1.purpose) = .yes ∧ e (.localFacts check_81c1be8200d1_1.locality) = .yes ∧
    (∀ s ∈ check_81c1be8200d1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_81c1be8200d1_1.general, e (.general s) = .yes) :=
  consistent_iff check_81c1be8200d1_1 e
example : tests check_81c1be8200d1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文节选
第一条（节选）　为了彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_72b4d846507d_1 : Rule :=
  ⟨"彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], none, "结合本市实际"⟩
theorem rule_72b4d846507d_1 (e : Point → Fact) :
    review check_72b4d846507d_1 e = .consistent ↔
    e (.aim check_72b4d846507d_1.purpose) = .yes ∧ e (.localFacts check_72b4d846507d_1.locality) = .yes ∧
    (∀ s ∈ check_72b4d846507d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_72b4d846507d_1.general, e (.general s) = .yes) :=
  consistent_iff check_72b4d846507d_1 e
example : tests check_72b4d846507d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第一条（节选）　为了推进家庭教育发展，促进未成年人全面健康成长，增进家庭幸福、社会和谐，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c88e19429304_1 : Rule :=
  ⟨"推进家庭教育发展，促进未成年人全面健康成长，增进家庭幸福、社会和谐", ["中华人民共和国教育法", "中华人民共和国未成年人保护法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_c88e19429304_1 (e : Point → Fact) :
    review check_c88e19429304_1 e = .consistent ↔
    e (.aim check_c88e19429304_1.purpose) = .yes ∧ e (.localFacts check_c88e19429304_1.locality) = .yes ∧
    (∀ s ∈ check_c88e19429304_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c88e19429304_1.general, e (.general s) = .yes) :=
  consistent_iff check_c88e19429304_1 e
example : tests check_c88e19429304_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第一条（节选）　为了加强建筑节能管理，降低建筑使用能耗，提高能源利用效率，根据《中华人民共和国节约能源法》、《中华人民共和国建筑法》、《中华人民共和国可再生能源法》及有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_16d9b2888cc0_1 : Rule :=
  ⟨"加强建筑节能管理，降低建筑使用能耗，提高能源利用效率", ["中华人民共和国节约能源法", "中华人民共和国建筑法", "中华人民共和国可再生能源法"], some "及有关法律、法规", "结合本市实际"⟩
theorem rule_16d9b2888cc0_1 (e : Point → Fact) :
    review check_16d9b2888cc0_1 e = .consistent ↔
    e (.aim check_16d9b2888cc0_1.purpose) = .yes ∧ e (.localFacts check_16d9b2888cc0_1.locality) = .yes ∧
    (∀ s ∈ check_16d9b2888cc0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_16d9b2888cc0_1.general, e (.general s) = .yes) :=
  consistent_iff check_16d9b2888cc0_1 e
example : tests check_16d9b2888cc0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第一条（节选）　为了发展慈善事业，弘扬慈善文化，规范慈善活动，保护慈善活动参与者的合法权益，培育和践行社会主义核心价值观，促进社会进步，共享发展成果，根据《中华人民共和国慈善法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ebebb7db639a_1 : Rule :=
  ⟨"发展慈善事业，弘扬慈善文化，规范慈善活动，保护慈善活动参与者的合法权益，培育和践行社会主义核心价值观，促进社会进步，共享发展成果", ["中华人民共和国慈善法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_ebebb7db639a_1 (e : Point → Fact) :
    review check_ebebb7db639a_1 e = .consistent ↔
    e (.aim check_ebebb7db639a_1.purpose) = .yes ∧ e (.localFacts check_ebebb7db639a_1.locality) = .yes ∧
    (∀ s ∈ check_ebebb7db639a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ebebb7db639a_1.general, e (.general s) = .yes) :=
  consistent_iff check_ebebb7db639a_1 e
example : tests check_ebebb7db639a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第一条（节选）　为了贯彻落实成渝地区双城经济圈建设战略部署，建设具有全国影响力的科技创新中心，强化现代化新重庆建设的科技支撑，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_502b691b0830_1 : Rule :=
  ⟨"贯彻落实成渝地区双城经济圈建设战略部署，建设具有全国影响力的科技创新中心，强化现代化新重庆建设的科技支撑", ["中华人民共和国科学技术进步法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_502b691b0830_1 (e : Point → Fact) :
    review check_502b691b0830_1 e = .consistent ↔
    e (.aim check_502b691b0830_1.purpose) = .yes ∧ e (.localFacts check_502b691b0830_1.locality) = .yes ∧
    (∀ s ∈ check_502b691b0830_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_502b691b0830_1.general, e (.general s) = .yes) :=
  consistent_iff check_502b691b0830_1 e
example : tests check_502b691b0830_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，促进文明行为，提高文明素养，推动高质量发展、创造高品质生活，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5d1e7e210deb_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华传统美德，促进文明行为，提高文明素养，推动高质量发展、创造高品质生活", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5d1e7e210deb_1 (e : Point → Fact) :
    review check_5d1e7e210deb_1 e = .consistent ↔
    e (.aim check_5d1e7e210deb_1.purpose) = .yes ∧ e (.localFacts check_5d1e7e210deb_1.locality) = .yes ∧
    (∀ s ∈ check_5d1e7e210deb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5d1e7e210deb_1.general, e (.general s) = .yes) :=
  consistent_iff check_5d1e7e210deb_1 e
example : tests check_5d1e7e210deb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第一条（节选）　为了加强保护管理和合理利用林地资源，根据《中华人民共和国森林法》和《中华人民共和国土地管理法》及有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2e959ad86fb5_1 : Rule :=
  ⟨"加强保护管理和合理利用林地资源", ["中华人民共和国森林法", "中华人民共和国土地管理法"], some "及有关法律、法规", "结合本市实际"⟩
theorem rule_2e959ad86fb5_1 (e : Point → Fact) :
    review check_2e959ad86fb5_1 e = .consistent ↔
    e (.aim check_2e959ad86fb5_1.purpose) = .yes ∧ e (.localFacts check_2e959ad86fb5_1.locality) = .yes ∧
    (∀ s ∈ check_2e959ad86fb5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2e959ad86fb5_1.general, e (.general s) = .yes) :=
  consistent_iff check_2e959ad86fb5_1 e
example : tests check_2e959ad86fb5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第一条（节选）　为了规范水路运输经营行为，维护水路运输市场秩序，保障水路运输安全，保护水路运输当事人的合法权益，促进水路运输业高质量发展，推进长江上游航运中心建设，根据《国内水路运输管理条例》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_fe14586dbbc0_1 : Rule :=
  ⟨"规范水路运输经营行为，维护水路运输市场秩序，保障水路运输安全，保护水路运输当事人的合法权益，促进水路运输业高质量发展，推进长江上游航运中心建设", ["国内水路运输管理条例"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_fe14586dbbc0_1 (e : Point → Fact) :
    review check_fe14586dbbc0_1 e = .consistent ↔
    e (.aim check_fe14586dbbc0_1.purpose) = .yes ∧ e (.localFacts check_fe14586dbbc0_1.locality) = .yes ∧
    (∀ s ∈ check_fe14586dbbc0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fe14586dbbc0_1.general, e (.general s) = .yes) :=
  consistent_iff check_fe14586dbbc0_1 e
example : tests check_fe14586dbbc0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第一条（节选）　为了保障河长制实施，加强河流管理保护工作，筑牢长江上游重要生态屏障，推进生态文明建设，根据《中华人民共和国水污染防治法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f39c581669da_1 : Rule :=
  ⟨"保障河长制实施，加强河流管理保护工作，筑牢长江上游重要生态屏障，推进生态文明建设", ["中华人民共和国水污染防治法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_f39c581669da_1 (e : Point → Fact) :
    review check_f39c581669da_1 e = .consistent ↔
    e (.aim check_f39c581669da_1.purpose) = .yes ∧ e (.localFacts check_f39c581669da_1.locality) = .yes ∧
    (∀ s ∈ check_f39c581669da_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f39c581669da_1.general, e (.general s) = .yes) :=
  consistent_iff check_f39c581669da_1 e
example : tests check_f39c581669da_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第一条（节选）　为了提高全社会的诚信意识和信用水平，创新社会治理机制，优化营商环境，保护信用主体的合法权益，弘扬社会主义核心价值观，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_380fb232551f_1 : Rule :=
  ⟨"提高全社会的诚信意识和信用水平，创新社会治理机制，优化营商环境，保护信用主体的合法权益，弘扬社会主义核心价值观", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_380fb232551f_1 (e : Point → Fact) :
    review check_380fb232551f_1 e = .consistent ↔
    e (.aim check_380fb232551f_1.purpose) = .yes ∧ e (.localFacts check_380fb232551f_1.locality) = .yes ∧
    (∀ s ∈ check_380fb232551f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_380fb232551f_1.general, e (.general s) = .yes) :=
  consistent_iff check_380fb232551f_1 e
example : tests check_380fb232551f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第一条（节选）　为了实施创新驱动发展战略，建设具有全国影响力的科技创新中心，打造重大科技成果诞生地和创新策源地，推动高质量发展，根据《中华人民共和国科学技术进步法》等有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5d8cb914bc4c_1 : Rule :=
  ⟨"实施创新驱动发展战略，建设具有全国影响力的科技创新中心，打造重大科技成果诞生地和创新策源地，推动高质量发展", ["中华人民共和国科学技术进步法"], some "等有关法律、行政法规", "结合本市实际"⟩
theorem rule_5d8cb914bc4c_1 (e : Point → Fact) :
    review check_5d8cb914bc4c_1 e = .consistent ↔
    e (.aim check_5d8cb914bc4c_1.purpose) = .yes ∧ e (.localFacts check_5d8cb914bc4c_1.locality) = .yes ∧
    (∀ s ∈ check_5d8cb914bc4c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5d8cb914bc4c_1.general, e (.general s) = .yes) :=
  consistent_iff check_5d8cb914bc4c_1 e
example : tests check_5d8cb914bc4c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第一条（节选）　为了加强红色资源的保护传承，发扬光荣革命传统，弘扬红岩精神，赓续红色血脉，培育和践行社会主义核心价值观，根据有关法律、行政法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_460a103c8bc2_1 : Rule :=
  ⟨"加强红色资源的保护传承，发扬光荣革命传统，弘扬红岩精神，赓续红色血脉，培育和践行社会主义核心价值观", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_460a103c8bc2_1 (e : Point → Fact) :
    review check_460a103c8bc2_1 e = .consistent ↔
    e (.aim check_460a103c8bc2_1.purpose) = .yes ∧ e (.localFacts check_460a103c8bc2_1.locality) = .yes ∧
    (∀ s ∈ check_460a103c8bc2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_460a103c8bc2_1.general, e (.general s) = .yes) :=
  consistent_iff check_460a103c8bc2_1 e
example : tests check_460a103c8bc2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第一条（节选）　为了科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在服务经济建设、社会发展中的重要作用，根据《中华人民共和国统计法》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_842985b7e795_1 : Rule :=
  ⟨"科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在服务经济建设、社会发展中的重要作用", ["中华人民共和国统计法"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_842985b7e795_1 (e : Point → Fact) :
    review check_842985b7e795_1 e = .consistent ↔
    e (.aim check_842985b7e795_1.purpose) = .yes ∧ e (.localFacts check_842985b7e795_1.locality) = .yes ∧
    (∀ s ∈ check_842985b7e795_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_842985b7e795_1.general, e (.general s) = .yes) :=
  consistent_iff check_842985b7e795_1 e
example : tests check_842985b7e795_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第一条（节选）　为绿化重庆，改善自然生态环境，促进社会主义物质文明和精神文明建设，根据国家有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6a51f6bb66ea_1 : Rule :=
  ⟨"绿化重庆，改善自然生态环境，促进社会主义物质文明和精神文明建设", [], some "国家有关法律、法规的规定", "结合本市实际"⟩
theorem rule_6a51f6bb66ea_1 (e : Point → Fact) :
    review check_6a51f6bb66ea_1 e = .consistent ↔
    e (.aim check_6a51f6bb66ea_1.purpose) = .yes ∧ e (.localFacts check_6a51f6bb66ea_1.locality) = .yes ∧
    (∀ s ∈ check_6a51f6bb66ea_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6a51f6bb66ea_1.general, e (.general s) = .yes) :=
  consistent_iff check_6a51f6bb66ea_1 e
example : tests check_6a51f6bb66ea_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第一条（节选）　为了规范行政执法行为，保障和促使行政执法主体依法行使职权，保护公民、法人和其他组织的合法权益，推进依法治市，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a1cf67ed8b99_1 : Rule :=
  ⟨"规范行政执法行为，保障和促使行政执法主体依法行使职权，保护公民、法人和其他组织的合法权益，推进依法治市", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a1cf67ed8b99_1 (e : Point → Fact) :
    review check_a1cf67ed8b99_1 e = .consistent ↔
    e (.aim check_a1cf67ed8b99_1.purpose) = .yes ∧ e (.localFacts check_a1cf67ed8b99_1.locality) = .yes ∧
    (∀ s ∈ check_a1cf67ed8b99_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a1cf67ed8b99_1.general, e (.general s) = .yes) :=
  consistent_iff check_a1cf67ed8b99_1 e
example : tests check_a1cf67ed8b99_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第一条（节选）　为了鼓励见义勇为行为，保障见义勇为人员的合法权益，弘扬社会正气，培育和践行社会主义核心价值观，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_96d0ed89e8f3_1 : Rule :=
  ⟨"鼓励见义勇为行为，保障见义勇为人员的合法权益，弘扬社会正气，培育和践行社会主义核心价值观", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_96d0ed89e8f3_1 (e : Point → Fact) :
    review check_96d0ed89e8f3_1 e = .consistent ↔
    e (.aim check_96d0ed89e8f3_1.purpose) = .yes ∧ e (.localFacts check_96d0ed89e8f3_1.locality) = .yes ∧
    (∀ s ∈ check_96d0ed89e8f3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_96d0ed89e8f3_1.general, e (.general s) = .yes) :=
  consistent_iff check_96d0ed89e8f3_1 e
example : tests check_96d0ed89e8f3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第一条（节选）　为了推行集体协商和集体合同制度，规范集体协商和订立、履行集体合同的行为，维护劳动者和用人单位的合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_eb6d09f35f2d_1 : Rule :=
  ⟨"推行集体协商和集体合同制度，规范集体协商和订立、履行集体合同的行为，维护劳动者和用人单位的合法权益，促进劳动关系和谐稳定", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_eb6d09f35f2d_1 (e : Point → Fact) :
    review check_eb6d09f35f2d_1 e = .consistent ↔
    e (.aim check_eb6d09f35f2d_1.purpose) = .yes ∧ e (.localFacts check_eb6d09f35f2d_1.locality) = .yes ∧
    (∀ s ∈ check_eb6d09f35f2d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eb6d09f35f2d_1.general, e (.general s) = .yes) :=
  consistent_iff check_eb6d09f35f2d_1 e
example : tests check_eb6d09f35f2d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第一条（节选）　为了优化青年创业环境，激发青年创业活力，以青年创业带动青年就业，推进全市域青年发展型城市建设，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ea51b41c1ea1_1 : Rule :=
  ⟨"优化青年创业环境，激发青年创业活力，以青年创业带动青年就业，推进全市域青年发展型城市建设", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_ea51b41c1ea1_1 (e : Point → Fact) :
    review check_ea51b41c1ea1_1 e = .consistent ↔
    e (.aim check_ea51b41c1ea1_1.purpose) = .yes ∧ e (.localFacts check_ea51b41c1ea1_1.locality) = .yes ∧
    (∀ s ∈ check_ea51b41c1ea1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ea51b41c1ea1_1.general, e (.general s) = .yes) :=
  consistent_iff check_ea51b41c1ea1_1 e
example : tests check_ea51b41c1ea1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第一条（节选）　为了加强对预算的审查监督，规范政府收支行为，强化预算约束，保障经济社会健康发展，根据《中华人民共和国预算法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_cba3fcc5f6a4_1 : Rule :=
  ⟨"加强对预算的审查监督，规范政府收支行为，强化预算约束，保障经济社会健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_cba3fcc5f6a4_1 (e : Point → Fact) :
    review check_cba3fcc5f6a4_1 e = .consistent ↔
    e (.aim check_cba3fcc5f6a4_1.purpose) = .yes ∧ e (.localFacts check_cba3fcc5f6a4_1.locality) = .yes ∧
    (∀ s ∈ check_cba3fcc5f6a4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cba3fcc5f6a4_1.general, e (.general s) = .yes) :=
  consistent_iff check_cba3fcc5f6a4_1 e
example : tests check_cba3fcc5f6a4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第一条（节选）　为了规范食品生产加工小作坊和食品摊贩的生产经营行为，保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_979be1d2888f_1 : Rule :=
  ⟨"规范食品生产加工小作坊和食品摊贩的生产经营行为，保证食品安全，保障公众身体健康和生命安全", ["中华人民共和国食品安全法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_979be1d2888f_1 (e : Point → Fact) :
    review check_979be1d2888f_1 e = .consistent ↔
    e (.aim check_979be1d2888f_1.purpose) = .yes ∧ e (.localFacts check_979be1d2888f_1.locality) = .yes ∧
    (∀ s ∈ check_979be1d2888f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_979be1d2888f_1.general, e (.general s) = .yes) :=
  consistent_iff check_979be1d2888f_1 e
example : tests check_979be1d2888f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
