import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，建设社会主义现代化美丽新宁夏，根据《中华人民共和国乡村振兴促进法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c19e42ea53c4_1 : Rule :=
  ⟨["全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", "加快农业农村现代化", "建设社会主义现代化美丽新宁夏"], some "根据《中华人民共和国乡村振兴促进法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_c19e42ea53c4_1 (e : Review) :
    linked check_c19e42ea53c4_1 e = true ↔ e.sameVersion = true ∧ check_c19e42ea53c4_1.goals ≠ [] ∧
      (∀ g ∈ check_c19e42ea53c4_1.goals, e.supported g = true) ∧
      (∀ s, check_c19e42ea53c4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c19e42ea53c4_1.background = some s → e.identified s = true) :=
  linked_iff check_c19e42ea53c4_1 e
set_option maxRecDepth 4096 in
example : tests check_c19e42ea53c4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第一条（节选）　为了促进人口与经济、社会、资源、环境全面协调可持续发展，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展，根据《中华人民共和国人口与计划生育法》及有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d5e54530b5b8_1 : Rule :=
  ⟨["促进人口与经济、社会、资源、环境全面协调可持续发展", "推动实现适度生育水平", "优化人口结构", "促进人口长期均衡发展"], some "根据《中华人民共和国人口与计划生育法》及有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_d5e54530b5b8_1 (e : Review) :
    linked check_d5e54530b5b8_1 e = true ↔ e.sameVersion = true ∧ check_d5e54530b5b8_1.goals ≠ [] ∧
      (∀ g ∈ check_d5e54530b5b8_1.goals, e.supported g = true) ∧
      (∀ s, check_d5e54530b5b8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d5e54530b5b8_1.background = some s → e.identified s = true) :=
  linked_iff check_d5e54530b5b8_1 e
set_option maxRecDepth 4096 in
example : tests check_d5e54530b5b8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第一条（节选）　为了加强人才资源开发，根据国家有关规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6375452b8989_1 : Rule :=
  ⟨["加强人才资源开发"], some "根据国家有关规定", some "结合自治区实际"⟩
theorem rule_6375452b8989_1 (e : Review) :
    linked check_6375452b8989_1 e = true ↔ e.sameVersion = true ∧ check_6375452b8989_1.goals ≠ [] ∧
      (∀ g ∈ check_6375452b8989_1.goals, e.supported g = true) ∧
      (∀ s, check_6375452b8989_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6375452b8989_1.background = some s → e.identified s = true) :=
  linked_iff check_6375452b8989_1 e
set_option maxRecDepth 4096 in
example : tests check_6375452b8989_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第一条（节选）　为了保障自治区人民代表大会代表依法行使提出建议、批评和意见的权利，提高办理代表建议、批评和意见的工作质量，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8ced354526ef_1 : Rule :=
  ⟨["保障自治区人民代表大会代表依法行使提出建议、批评和意见的权利", "提高办理代表建议、批评和意见的工作质量"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定", some "结合自治区实际"⟩
theorem rule_8ced354526ef_1 (e : Review) :
    linked check_8ced354526ef_1 e = true ↔ e.sameVersion = true ∧ check_8ced354526ef_1.goals ≠ [] ∧
      (∀ g ∈ check_8ced354526ef_1.goals, e.supported g = true) ∧
      (∀ s, check_8ced354526ef_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8ced354526ef_1.background = some s → e.identified s = true) :=
  linked_iff check_8ced354526ef_1 e
set_option maxRecDepth 4096 in
example : tests check_8ced354526ef_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第一条（节选）　为了保障自治区人民代表大会常务委员会（以下简称常务委员会）依法行使人事任免职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》及有关规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_68a99bfa92ab_1 : Rule :=
  ⟨["保障自治区人民代表大会常务委员会（以下简称常务委员会）依法行使人事任免职权"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》及有关规定", some "结合自治区实际"⟩
theorem rule_68a99bfa92ab_1 (e : Review) :
    linked check_68a99bfa92ab_1 e = true ↔ e.sameVersion = true ∧ check_68a99bfa92ab_1.goals ≠ [] ∧
      (∀ g ∈ check_68a99bfa92ab_1.goals, e.supported g = true) ∧
      (∀ s, check_68a99bfa92ab_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_68a99bfa92ab_1.background = some s → e.identified s = true) :=
  linked_iff check_68a99bfa92ab_1 e
set_option maxRecDepth 4096 in
example : tests check_68a99bfa92ab_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第一条（节选）　为了加强自治区人民代表大会常务委员会自身建设，使常务委员会组成人员更好地履行职责、开展工作，根据宪法和有关法律的规定，结合常委会工作实际，制定本守则。
制定目的与依据及本地背景核对
-/
def check_f1655069e720_1 : Rule :=
  ⟨["加强自治区人民代表大会常务委员会自身建设", "使常务委员会组成人员更好地履行职责、开展工作"], some "根据宪法和有关法律的规定", some "结合常委会工作实际"⟩
theorem rule_f1655069e720_1 (e : Review) :
    linked check_f1655069e720_1 e = true ↔ e.sameVersion = true ∧ check_f1655069e720_1.goals ≠ [] ∧
      (∀ g ∈ check_f1655069e720_1.goals, e.supported g = true) ∧
      (∀ s, check_f1655069e720_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f1655069e720_1.background = some s → e.identified s = true) :=
  linked_iff check_f1655069e720_1 e
set_option maxRecDepth 4096 in
example : tests check_f1655069e720_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第一条（节选）　为了健全宁夏回族自治区人民代表大会常务委员会的议事程序，保障和规范其行使职权，根据宪法、地方各级人民代表大会和地方各级人民政府组织法、立法法、监督法的有关规定，结合工作实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_aff1184042ef_1 : Rule :=
  ⟨["健全宁夏回族自治区人民代表大会常务委员会的议事程序", "保障和规范其行使职权"], some "根据宪法、地方各级人民代表大会和地方各级人民政府组织法、立法法、监督法的有关规定", some "结合工作实际"⟩
theorem rule_aff1184042ef_1 (e : Review) :
    linked check_aff1184042ef_1 e = true ↔ e.sameVersion = true ∧ check_aff1184042ef_1.goals ≠ [] ∧
      (∀ g ∈ check_aff1184042ef_1.goals, e.supported g = true) ∧
      (∀ s, check_aff1184042ef_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aff1184042ef_1.background = some s → e.identified s = true) :=
  linked_iff check_aff1184042ef_1 e
set_option maxRecDepth 4096 in
example : tests check_aff1184042ef_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第一条（节选）　为了规范价格行为，维护市场价格秩序，发挥市场配置资源的决定性作用，保障消费者和经营者的合法权益，促进经济和社会发展，根据《中华人民共和国价格法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3496d91579d0_1 : Rule :=
  ⟨["规范价格行为", "维护市场价格秩序", "发挥市场配置资源的决定性作用", "保障消费者和经营者的合法权益", "促进经济和社会发展"], some "根据《中华人民共和国价格法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_3496d91579d0_1 (e : Review) :
    linked check_3496d91579d0_1 e = true ↔ e.sameVersion = true ∧ check_3496d91579d0_1.goals ≠ [] ∧
      (∀ g ∈ check_3496d91579d0_1.goals, e.supported g = true) ∧
      (∀ s, check_3496d91579d0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3496d91579d0_1.background = some s → e.identified s = true) :=
  linked_iff check_3496d91579d0_1 e
set_option maxRecDepth 4096 in
example : tests check_3496d91579d0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第一条（节选）　为了完善企业民主管理制度，建立稳定和谐的劳动关系，保障职工民主权利，维护职工合法权益，促进企业科学发展，根据有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_aa984d44aca1_1 : Rule :=
  ⟨["完善企业民主管理制度", "建立稳定和谐的劳动关系", "保障职工民主权利", "维护职工合法权益", "促进企业科学发展"], some "根据有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_aa984d44aca1_1 (e : Review) :
    linked check_aa984d44aca1_1 e = true ↔ e.sameVersion = true ∧ check_aa984d44aca1_1.goals ≠ [] ∧
      (∀ g ∈ check_aa984d44aca1_1.goals, e.supported g = true) ∧
      (∀ s, check_aa984d44aca1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aa984d44aca1_1.background = some s → e.identified s = true) :=
  linked_iff check_aa984d44aca1_1 e
set_option maxRecDepth 4096 in
example : tests check_aa984d44aca1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力，推进治理体系和治理能力现代化，推动高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5c38f80eb4a8_1 : Rule :=
  ⟨["持续优化营商环境", "维护市场主体合法权益", "激发市场主体活力", "推进治理体系和治理能力现代化", "推动高质量发展"], some "根据国务院《优化营商环境条例》和有关法律、行政法规规定", some "结合自治区实际"⟩
theorem rule_5c38f80eb4a8_1 (e : Review) :
    linked check_5c38f80eb4a8_1 e = true ↔ e.sameVersion = true ∧ check_5c38f80eb4a8_1.goals ≠ [] ∧
      (∀ g ∈ check_5c38f80eb4a8_1.goals, e.supported g = true) ∧
      (∀ s, check_5c38f80eb4a8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5c38f80eb4a8_1.background = some s → e.identified s = true) :=
  linked_iff check_5c38f80eb4a8_1 e
set_option maxRecDepth 4096 in
example : tests check_5c38f80eb4a8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第一条（节选）　为了发展体育运动，增强人民体质，促进体育事业与经济社会协同发展，根据《中华人民共和国体育法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d998ad322815_1 : Rule :=
  ⟨["发展体育运动", "增强人民体质", "促进体育事业与经济社会协同发展"], some "根据《中华人民共和国体育法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_d998ad322815_1 (e : Review) :
    linked check_d998ad322815_1 e = true ↔ e.sameVersion = true ∧ check_d998ad322815_1.goals ≠ [] ∧
      (∀ g ∈ check_d998ad322815_1.goals, e.supported g = true) ∧
      (∀ s, check_d998ad322815_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d998ad322815_1.background = some s → e.identified s = true) :=
  linked_iff check_d998ad322815_1 e
set_option maxRecDepth 4096 in
example : tests check_d998ad322815_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第一条（节选）　为了加强供用热管理，提高供热质量，规范供用热行为，维护热用户、供热单位和热源单位的合法权益，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_99fc5d1f9424_1 : Rule :=
  ⟨["加强供用热管理", "提高供热质量", "规范供用热行为", "维护热用户、供热单位和热源单位的合法权益"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_99fc5d1f9424_1 (e : Review) :
    linked check_99fc5d1f9424_1 e = true ↔ e.sameVersion = true ∧ check_99fc5d1f9424_1.goals ≠ [] ∧
      (∀ g ∈ check_99fc5d1f9424_1.goals, e.supported g = true) ∧
      (∀ s, check_99fc5d1f9424_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_99fc5d1f9424_1.background = some s → e.identified s = true) :=
  linked_iff check_99fc5d1f9424_1 e
set_option maxRecDepth 4096 in
example : tests check_99fc5d1f9424_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第一条（节选）　为了规范供用电行为，维护供用电秩序，保障电力运行安全，保护供用电双方合法权益，促进经济社会发展，根据《中华人民共和国电力法》、国务院《电力供应与使用条例》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_83a6481c4672_1 : Rule :=
  ⟨["规范供用电行为", "维护供用电秩序", "保障电力运行安全", "保护供用电双方合法权益", "促进经济社会发展"], some "根据《中华人民共和国电力法》、国务院《电力供应与使用条例》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_83a6481c4672_1 (e : Review) :
    linked check_83a6481c4672_1 e = true ↔ e.sameVersion = true ∧ check_83a6481c4672_1.goals ≠ [] ∧
      (∀ g ∈ check_83a6481c4672_1.goals, e.supported g = true) ∧
      (∀ s, check_83a6481c4672_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_83a6481c4672_1.background = some s → e.identified s = true) :=
  linked_iff check_83a6481c4672_1 e
set_option maxRecDepth 4096 in
example : tests check_83a6481c4672_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第一条（节选）　为了加快实施创新驱动发展战略，促进科技成果转化为现实生产力，推动经济和社会发展，根据《中华人民共和国促进科技成果转化法》和有关法律、行政法规规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5b27dbb86639_1 : Rule :=
  ⟨["加快实施创新驱动发展战略", "促进科技成果转化为现实生产力", "推动经济和社会发展"], some "根据《中华人民共和国促进科技成果转化法》和有关法律、行政法规规定", some "结合自治区实际"⟩
theorem rule_5b27dbb86639_1 (e : Review) :
    linked check_5b27dbb86639_1 e = true ↔ e.sameVersion = true ∧ check_5b27dbb86639_1.goals ≠ [] ∧
      (∀ g ∈ check_5b27dbb86639_1.goals, e.supported g = true) ∧
      (∀ s, check_5b27dbb86639_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5b27dbb86639_1.background = some s → e.identified s = true) :=
  linked_iff check_5b27dbb86639_1 e
set_option maxRecDepth 4096 in
example : tests check_5b27dbb86639_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第一条（节选）　为了促进全民阅读，提高公民科学文化素质和社会文明程度，弘扬社会主义核心价值观，坚定文化自信，传承文明，根据《中华人民共和国公共文化服务保障法》和有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3627bc34ca93_1 : Rule :=
  ⟨["促进全民阅读", "提高公民科学文化素质和社会文明程度", "弘扬社会主义核心价值观", "坚定文化自信", "传承文明"], some "根据《中华人民共和国公共文化服务保障法》和有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_3627bc34ca93_1 (e : Review) :
    linked check_3627bc34ca93_1 e = true ↔ e.sameVersion = true ∧ check_3627bc34ca93_1.goals ≠ [] ∧
      (∀ g ∈ check_3627bc34ca93_1.goals, e.supported g = true) ∧
      (∀ s, check_3627bc34ca93_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3627bc34ca93_1.background = some s → e.identified s = true) :=
  linked_iff check_3627bc34ca93_1 e
set_option maxRecDepth 4096 in
example : tests check_3627bc34ca93_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第一条（节选）　为了加强公共文化服务体系建设，丰富人民群众精神文化生活，传承中华优秀传统文化，弘扬社会主义核心价值观，坚定文化自信，促进中国特色社会主义文化繁荣发展，提高人民群众文明素质，根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c500cf2f13d9_1 : Rule :=
  ⟨["加强公共文化服务体系建设", "丰富人民群众精神文化生活", "传承中华优秀传统文化", "弘扬社会主义核心价值观", "坚定文化自信", "促进中国特色社会主义文化繁荣发展", "提高人民群众文明素质"], some "根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_c500cf2f13d9_1 (e : Review) :
    linked check_c500cf2f13d9_1 e = true ↔ e.sameVersion = true ∧ check_c500cf2f13d9_1.goals ≠ [] ∧
      (∀ g ∈ check_c500cf2f13d9_1.goals, e.supported g = true) ∧
      (∀ s, check_c500cf2f13d9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c500cf2f13d9_1.background = some s → e.identified s = true) :=
  linked_iff check_c500cf2f13d9_1 e
set_option maxRecDepth 4096 in
example : tests check_c500cf2f13d9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第一条（节选）　为了规范公证活动，保障公证机构和公证员依法履行职责，预防纠纷，维护自然人、法人和非法人组织的合法权益，根据《中华人民共和国公证法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_84a55c1379d8_1 : Rule :=
  ⟨["规范公证活动", "保障公证机构和公证员依法履行职责", "预防纠纷", "维护自然人、法人和非法人组织的合法权益"], some "根据《中华人民共和国公证法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_84a55c1379d8_1 (e : Review) :
    linked check_84a55c1379d8_1 e = true ↔ e.sameVersion = true ∧ check_84a55c1379d8_1.goals ≠ [] ∧
      (∀ g ∈ check_84a55c1379d8_1.goals, e.supported g = true) ∧
      (∀ s, check_84a55c1379d8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_84a55c1379d8_1.background = some s → e.identified s = true) :=
  linked_iff check_84a55c1379d8_1 e
set_option maxRecDepth 4096 in
example : tests check_84a55c1379d8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第一条（节选）　为了加强公路路政管理，维护公路路产、路权，保障公路完好、安全、畅通，根据《中华人民共和国公路法》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1db3dfbe6d54_1 : Rule :=
  ⟨["加强公路路政管理", "维护公路路产、路权", "保障公路完好、安全、畅通"], some "根据《中华人民共和国公路法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_1db3dfbe6d54_1 (e : Review) :
    linked check_1db3dfbe6d54_1 e = true ↔ e.sameVersion = true ∧ check_1db3dfbe6d54_1.goals ≠ [] ∧
      (∀ g ∈ check_1db3dfbe6d54_1.goals, e.supported g = true) ∧
      (∀ s, check_1db3dfbe6d54_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1db3dfbe6d54_1.background = some s → e.identified s = true) :=
  linked_iff check_1db3dfbe6d54_1 e
set_option maxRecDepth 4096 in
example : tests check_1db3dfbe6d54_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第一条（节选）　为了加强六盘山、贺兰山、罗山国家级自然保护区（以下简称自然保护区）的建设和管理，保护自然环境和自然资源，促进自然保护区可持续发展，根据《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等有关法律、行政法规的规定，结合自然保护区的实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e8e069265bd5_1 : Rule :=
  ⟨["加强六盘山、贺兰山、罗山国家级自然保护区（以下简称自然保护区）的建设和管理", "保护自然环境和自然资源", "促进自然保护区可持续发展"], some "根据《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等有关法律、行政法规的规定", some "结合自然保护区的实际"⟩
theorem rule_e8e069265bd5_1 (e : Review) :
    linked check_e8e069265bd5_1 e = true ↔ e.sameVersion = true ∧ check_e8e069265bd5_1.goals ≠ [] ∧
      (∀ g ∈ check_e8e069265bd5_1.goals, e.supported g = true) ∧
      (∀ s, check_e8e069265bd5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e8e069265bd5_1.background = some s → e.identified s = true) :=
  linked_iff check_e8e069265bd5_1 e
set_option maxRecDepth 4096 in
example : tests check_e8e069265bd5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第一条（节选）　为了促进养老服务事业健康发展，保障老年人生活、健康和安全，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_89febef5e369_1 : Rule :=
  ⟨["促进养老服务事业健康发展", "保障老年人生活、健康和安全"], some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_89febef5e369_1 (e : Review) :
    linked check_89febef5e369_1 e = true ↔ e.sameVersion = true ∧ check_89febef5e369_1.goals ≠ [] ∧
      (∀ g ∈ check_89febef5e369_1.goals, e.supported g = true) ∧
      (∀ s, check_89febef5e369_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_89febef5e369_1.background = some s → e.identified s = true) :=
  linked_iff check_89febef5e369_1 e
set_option maxRecDepth 4096 in
example : tests check_89febef5e369_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第一条（节选）　为了加强农村公路建设和管理，促进农村经济社会发展，根据《中华人民共和国公路法》、《公路安全保护条例》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3fc55f51e8dd_1 : Rule :=
  ⟨["加强农村公路建设和管理", "促进农村经济社会发展"], some "根据《中华人民共和国公路法》、《公路安全保护条例》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_3fc55f51e8dd_1 (e : Review) :
    linked check_3fc55f51e8dd_1 e = true ↔ e.sameVersion = true ∧ check_3fc55f51e8dd_1.goals ≠ [] ∧
      (∀ g ∈ check_3fc55f51e8dd_1.goals, e.supported g = true) ∧
      (∀ s, check_3fc55f51e8dd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3fc55f51e8dd_1.background = some s → e.identified s = true) :=
  linked_iff check_3fc55f51e8dd_1 e
set_option maxRecDepth 4096 in
example : tests check_3fc55f51e8dd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第一条（节选）　为了稳定和完善以家庭承包经营为基础、统分结合的双层经营体制，加强农村集体经济承包合同的管理，保护合同双方的合法权益，促进农村生产力的发展，根据《中华人民共和国农业法》等法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5a3e4f3f5065_1 : Rule :=
  ⟨["稳定和完善以家庭承包经营为基础、统分结合的双层经营体制", "加强农村集体经济承包合同的管理", "保护合同双方的合法权益", "促进农村生产力的发展"], some "根据《中华人民共和国农业法》等法律法规", some "结合自治区实际"⟩
theorem rule_5a3e4f3f5065_1 (e : Review) :
    linked check_5a3e4f3f5065_1 e = true ↔ e.sameVersion = true ∧ check_5a3e4f3f5065_1.goals ≠ [] ∧
      (∀ g ∈ check_5a3e4f3f5065_1.goals, e.supported g = true) ∧
      (∀ s, check_5a3e4f3f5065_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5a3e4f3f5065_1.background = some s → e.identified s = true) :=
  linked_iff check_5a3e4f3f5065_1 e
set_option maxRecDepth 4096 in
example : tests check_5a3e4f3f5065_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第一条（节选）　为了保障社会主义市场经济健康发展，维护市场秩序，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益，根据《中华人民共和国反不正当竞争法》和有关法律、法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3d6bc906a97c_1 : Rule :=
  ⟨["保障社会主义市场经济健康发展", "维护市场秩序", "鼓励和保护公平竞争", "制止不正当竞争行为", "保护经营者和消费者的合法权益"], some "根据《中华人民共和国反不正当竞争法》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_3d6bc906a97c_1 (e : Review) :
    linked check_3d6bc906a97c_1 e = true ↔ e.sameVersion = true ∧ check_3d6bc906a97c_1.goals ≠ [] ∧
      (∀ g ∈ check_3d6bc906a97c_1.goals, e.supported g = true) ∧
      (∀ s, check_3d6bc906a97c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3d6bc906a97c_1.background = some s → e.identified s = true) :=
  linked_iff check_3d6bc906a97c_1 e
set_option maxRecDepth 4096 in
example : tests check_3d6bc906a97c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第一条（节选）　为了加强司法鉴定管理，规范司法鉴定活动，维护司法公正和当事人的合法权益，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9325cd749710_1 : Rule :=
  ⟨["加强司法鉴定管理", "规范司法鉴定活动", "维护司法公正和当事人的合法权益"], some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_9325cd749710_1 (e : Review) :
    linked check_9325cd749710_1 e = true ↔ e.sameVersion = true ∧ check_9325cd749710_1.goals ≠ [] ∧
      (∀ g ∈ check_9325cd749710_1.goals, e.supported g = true) ∧
      (∀ s, check_9325cd749710_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9325cd749710_1.background = some s → e.identified s = true) :=
  linked_iff check_9325cd749710_1 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第一条（节选）　为了规范自治区各级人民代表大会常务委员会规范性文件备案审查工作，加强对规范性文件的监督，维护宪法、法律权威，根据宪法、立法法、监督法等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3643bcdc3a72_1 : Rule :=
  ⟨["规范自治区各级人民代表大会常务委员会规范性文件备案审查工作", "加强对规范性文件的监督", "维护宪法、法律权威"], some "根据宪法、立法法、监督法等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》规定", some "结合自治区实际"⟩
theorem rule_3643bcdc3a72_1 (e : Review) :
    linked check_3643bcdc3a72_1 e = true ↔ e.sameVersion = true ∧ check_3643bcdc3a72_1.goals ≠ [] ∧
      (∀ g ∈ check_3643bcdc3a72_1.goals, e.supported g = true) ∧
      (∀ s, check_3643bcdc3a72_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3643bcdc3a72_1.background = some s → e.identified s = true) :=
  linked_iff check_3643bcdc3a72_1 e
set_option maxRecDepth 4096 in
example : tests check_3643bcdc3a72_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第一条（节选）　为了保护和改善生态环境，防治固体废物污染环境，节约和合理利用资源，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会高质量和可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_81eb94a0b204_1 : Rule :=
  ⟨["保护和改善生态环境", "防治固体废物污染环境", "节约和合理利用资源", "保障公众健康", "维护生态安全", "推进生态文明建设", "促进经济社会高质量和可持续发展"], some "根据《中华人民共和国生态环境法典》等法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_81eb94a0b204_1 (e : Review) :
    linked check_81eb94a0b204_1 e = true ↔ e.sameVersion = true ∧ check_81eb94a0b204_1.goals ≠ [] ∧
      (∀ g ∈ check_81eb94a0b204_1.goals, e.supported g = true) ∧
      (∀ s, check_81eb94a0b204_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_81eb94a0b204_1.background = some s → e.identified s = true) :=
  linked_iff check_81eb94a0b204_1 e
set_option maxRecDepth 4096 in
example : tests check_81eb94a0b204_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第一条（节选）　为了加强国土空间规划管理，优化国土空间开发保护格局，提升国土空间治理体系和治理能力现代化水平，促进经济社会高质量发展，根据《中华人民共和国土地管理法》、《中华人民共和国城乡规划法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2621b1950e60_1 : Rule :=
  ⟨["加强国土空间规划管理", "优化国土空间开发保护格局", "提升国土空间治理体系和治理能力现代化水平", "促进经济社会高质量发展"], some "根据《中华人民共和国土地管理法》、《中华人民共和国城乡规划法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_2621b1950e60_1 (e : Review) :
    linked check_2621b1950e60_1 e = true ↔ e.sameVersion = true ∧ check_2621b1950e60_1.goals ≠ [] ∧
      (∀ g ∈ check_2621b1950e60_1.goals, e.supported g = true) ∧
      (∀ s, check_2621b1950e60_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2621b1950e60_1.background = some s → e.identified s = true) :=
  linked_iff check_2621b1950e60_1 e
set_option maxRecDepth 4096 in
example : tests check_2621b1950e60_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第一条（节选）　为了加强土地管理，保护、开发土地资源，合理利用土地，切实保护耕地，促进社会经济的可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ff1f1d0a0ad6_1 : Rule :=
  ⟨["加强土地管理", "保护、开发土地资源", "合理利用土地", "切实保护耕地", "促进社会经济的可持续发展"], some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_ff1f1d0a0ad6_1 (e : Review) :
    linked check_ff1f1d0a0ad6_1 e = true ↔ e.sameVersion = true ∧ check_ff1f1d0a0ad6_1.goals ≠ [] ∧
      (∀ g ∈ check_ff1f1d0a0ad6_1.goals, e.supported g = true) ∧
      (∀ s, check_ff1f1d0a0ad6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ff1f1d0a0ad6_1.background = some s → e.identified s = true) :=
  linked_iff check_ff1f1d0a0ad6_1 e
set_option maxRecDepth 4096 in
example : tests check_ff1f1d0a0ad6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，保障公众健康，推动土壤资源永续利用，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_92d345c53998_1 : Rule :=
  ⟨["保护和改善生态环境", "防治土壤污染", "保障公众健康", "推动土壤资源永续利用", "推进生态文明建设", "促进经济社会可持续发展"], some "根据《中华人民共和国生态环境法典》等有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_92d345c53998_1 (e : Review) :
    linked check_92d345c53998_1 e = true ↔ e.sameVersion = true ∧ check_92d345c53998_1.goals ≠ [] ∧
      (∀ g ∈ check_92d345c53998_1.goals, e.supported g = true) ∧
      (∀ s, check_92d345c53998_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_92d345c53998_1.background = some s → e.identified s = true) :=
  linked_iff check_92d345c53998_1 e
set_option maxRecDepth 4096 in
example : tests check_92d345c53998_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第一条（节选）　为了加强和规范地方储备粮管理，增强政府宏观调控能力，维护粮食市场稳定，保证粮食安全，根据有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1fdda9137c3d_1 : Rule :=
  ⟨["加强和规范地方储备粮管理", "增强政府宏观调控能力", "维护粮食市场稳定", "保证粮食安全"], some "根据有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_1fdda9137c3d_1 (e : Review) :
    linked check_1fdda9137c3d_1 e = true ↔ e.sameVersion = true ∧ check_1fdda9137c3d_1.goals ≠ [] ∧
      (∀ g ∈ check_1fdda9137c3d_1.goals, e.supported g = true) ∧
      (∀ s, check_1fdda9137c3d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1fdda9137c3d_1.background = some s → e.identified s = true) :=
  linked_iff check_1fdda9137c3d_1 e
set_option maxRecDepth 4096 in
example : tests check_1fdda9137c3d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第一条（节选）　为了规范房地产开发经营行为，加强对城市房地产开发经营活动的监督管理，维护房地产市场秩序，促进和保障房地产业的健康发展，根据《中华人民共和国城市房地产管理法》、国务院《城市房地产开发经营管理条例》以及有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e556c6cd0450_1 : Rule :=
  ⟨["规范房地产开发经营行为", "加强对城市房地产开发经营活动的监督管理", "维护房地产市场秩序", "促进和保障房地产业的健康发展"], some "根据《中华人民共和国城市房地产管理法》、国务院《城市房地产开发经营管理条例》以及有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_e556c6cd0450_1 (e : Review) :
    linked check_e556c6cd0450_1 e = true ↔ e.sameVersion = true ∧ check_e556c6cd0450_1.goals ≠ [] ∧
      (∀ g ∈ check_e556c6cd0450_1.goals, e.supported g = true) ∧
      (∀ s, check_e556c6cd0450_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e556c6cd0450_1.background = some s → e.identified s = true) :=
  linked_iff check_e556c6cd0450_1 e
set_option maxRecDepth 4096 in
example : tests check_e556c6cd0450_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第一条（节选）　为了促进我区城市绿化事业的发展，改善城市生态环境，美化城市生活环境，根据国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b31bf001f97b_1 : Rule :=
  ⟨["促进我区城市绿化事业的发展", "改善城市生态环境", "美化城市生活环境"], some "根据国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_b31bf001f97b_1 (e : Review) :
    linked check_b31bf001f97b_1 e = true ↔ e.sameVersion = true ∧ check_b31bf001f97b_1.goals ≠ [] ∧
      (∀ g ∈ check_b31bf001f97b_1.goals, e.supported g = true) ∧
      (∀ s, check_b31bf001f97b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b31bf001f97b_1.background = some s → e.identified s = true) :=
  linked_iff check_b31bf001f97b_1 e
set_option maxRecDepth 4096 in
example : tests check_b31bf001f97b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第一条（节选）　为了加强城镇地下管线管理，保障城镇地下管线的有序建设和安全运行，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fbf0b50c0bdb_1 : Rule :=
  ⟨["加强城镇地下管线管理", "保障城镇地下管线的有序建设和安全运行"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_fbf0b50c0bdb_1 (e : Review) :
    linked check_fbf0b50c0bdb_1 e = true ↔ e.sameVersion = true ∧ check_fbf0b50c0bdb_1.goals ≠ [] ∧
      (∀ g ∈ check_fbf0b50c0bdb_1.goals, e.supported g = true) ∧
      (∀ s, check_fbf0b50c0bdb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fbf0b50c0bdb_1.background = some s → e.identified s = true) :=
  linked_iff check_fbf0b50c0bdb_1 e
set_option maxRecDepth 4096 in
example : tests check_fbf0b50c0bdb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第一条（节选）　为了对基本农田实行特殊保护，促进农业生产和社会经济的可持续发展，根据《中华人民共和国土地管理法》和国务院《基本农田保护条例》，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8cc958491582_1 : Rule :=
  ⟨["对基本农田实行特殊保护", "促进农业生产和社会经济的可持续发展"], some "根据《中华人民共和国土地管理法》和国务院《基本农田保护条例》", some "结合自治区实际"⟩
theorem rule_8cc958491582_1 (e : Review) :
    linked check_8cc958491582_1 e = true ↔ e.sameVersion = true ∧ check_8cc958491582_1.goals ≠ [] ∧
      (∀ g ∈ check_8cc958491582_1.goals, e.supported g = true) ∧
      (∀ s, check_8cc958491582_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8cc958491582_1.background = some s → e.identified s = true) :=
  linked_iff check_8cc958491582_1 e
set_option maxRecDepth 4096 in
example : tests check_8cc958491582_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第一条（节选）　为了保护和改善生态环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_693667c12bda_1 : Rule :=
  ⟨["保护和改善生态环境", "防治大气污染", "保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], some "根据《中华人民共和国生态环境法典》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_693667c12bda_1 (e : Review) :
    linked check_693667c12bda_1 e = true ↔ e.sameVersion = true ∧ check_693667c12bda_1.goals ≠ [] ∧
      (∀ g ∈ check_693667c12bda_1.goals, e.supported g = true) ∧
      (∀ s, check_693667c12bda_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_693667c12bda_1.background = some s → e.identified s = true) :=
  linked_iff check_693667c12bda_1 e
set_option maxRecDepth 4096 in
example : tests check_693667c12bda_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第一条（节选）　为促进奶产业高质量发展，保障生鲜乳和乳制品质量安全，根据《中华人民共和国畜牧法》、《中华人民共和国食品安全法》等法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ebafe9aca48f_1 : Rule :=
  ⟨["促进奶产业高质量发展", "保障生鲜乳和乳制品质量安全"], some "根据《中华人民共和国畜牧法》、《中华人民共和国食品安全法》等法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_ebafe9aca48f_1 (e : Review) :
    linked check_ebafe9aca48f_1 e = true ↔ e.sameVersion = true ∧ check_ebafe9aca48f_1.goals ≠ [] ∧
      (∀ g ∈ check_ebafe9aca48f_1.goals, e.supported g = true) ∧
      (∀ s, check_ebafe9aca48f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ebafe9aca48f_1.background = some s → e.identified s = true) :=
  linked_iff check_ebafe9aca48f_1 e
set_option maxRecDepth 4096 in
example : tests check_ebafe9aca48f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和顺与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、有关法律和国务院《宗教事务条例》等行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_cb084507879e_1 : Rule :=
  ⟨["保障公民宗教信仰自由", "维护宗教和顺与社会和谐", "规范宗教事务管理", "提高宗教工作法治化水平"], some "根据宪法、有关法律和国务院《宗教事务条例》等行政法规", some "结合自治区实际"⟩
theorem rule_cb084507879e_1 (e : Review) :
    linked check_cb084507879e_1 e = true ↔ e.sameVersion = true ∧ check_cb084507879e_1.goals ≠ [] ∧
      (∀ g ∈ check_cb084507879e_1.goals, e.supported g = true) ∧
      (∀ s, check_cb084507879e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cb084507879e_1.background = some s → e.identified s = true) :=
  linked_iff check_cb084507879e_1 e
set_option maxRecDepth 4096 in
example : tests check_cb084507879e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第一条（节选）　为了保障农产品质量安全，维护公众健康，促进农业和农村经济科学发展，根据《中华人民共和国农产品质量安全法》和有关法律、行政法规的规定，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_06422e514f3a_1 : Rule :=
  ⟨["保障农产品质量安全", "维护公众健康", "促进农业和农村经济科学发展"], some "根据《中华人民共和国农产品质量安全法》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_06422e514f3a_1 (e : Review) :
    linked check_06422e514f3a_1 e = true ↔ e.sameVersion = true ∧ check_06422e514f3a_1.goals ≠ [] ∧
      (∀ g ∈ check_06422e514f3a_1.goals, e.supported g = true) ∧
      (∀ s, check_06422e514f3a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_06422e514f3a_1.background = some s → e.identified s = true) :=
  linked_iff check_06422e514f3a_1 e
set_option maxRecDepth 4096 in
example : tests check_06422e514f3a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第一条（节选）　为了保障自治区各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和有关法律、法规的规定，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_b4591d5a5cb1_1 : Rule :=
  ⟨["保障自治区各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", "发展社会主义民主政治"], some "根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_b4591d5a5cb1_1 (e : Review) :
    linked check_b4591d5a5cb1_1 e = true ↔ e.sameVersion = true ∧ check_b4591d5a5cb1_1.goals ≠ [] ∧
      (∀ g ∈ check_b4591d5a5cb1_1.goals, e.supported g = true) ∧
      (∀ s, check_b4591d5a5cb1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b4591d5a5cb1_1.background = some s → e.identified s = true) :=
  linked_iff check_b4591d5a5cb1_1 e
set_option maxRecDepth 4096 in
example : tests check_b4591d5a5cb1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第一条（节选）　为贯彻实施《中华人民共和国工会法》，根据有关法律、行政法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_14a8966173ab_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国工会法》"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_14a8966173ab_1 (e : Review) :
    linked check_14a8966173ab_1 e = true ↔ e.sameVersion = true ∧ check_14a8966173ab_1.goals ≠ [] ∧
      (∀ g ∈ check_14a8966173ab_1.goals, e.supported g = true) ∧
      (∀ s, check_14a8966173ab_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_14a8966173ab_1.background = some s → e.identified s = true) :=
  linked_iff check_14a8966173ab_1 e
set_option maxRecDepth 4096 in
example : tests check_14a8966173ab_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第一条（节选）　为了实施《中华人民共和国残疾人保障法》,保障残疾人平等地充分参与社会生活，共享社会物质文化成果,制定本办法。
制定目的中多项目标核对
-/
def check_fba39083c630_1 : Rule :=
  ⟨["实施《中华人民共和国残疾人保障法》", "保障残疾人平等地充分参与社会生活", "共享社会物质文化成果"], none, none⟩
theorem rule_fba39083c630_1 (e : Review) :
    linked check_fba39083c630_1 e = true ↔ e.sameVersion = true ∧ check_fba39083c630_1.goals ≠ [] ∧
      (∀ g ∈ check_fba39083c630_1.goals, e.supported g = true) ∧
      (∀ s, check_fba39083c630_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fba39083c630_1.background = some s → e.identified s = true) :=
  linked_iff check_fba39083c630_1 e
set_option maxRecDepth 4096 in
example : tests check_fba39083c630_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第一条（节选）　为了实施《中华人民共和国水法》，结合自治区实际，制定本办法。
制定目的与本地前提核对
-/
def check_0422c44dafe8_1 : Rule :=
  ⟨["实施《中华人民共和国水法》"], none, some "结合自治区实际"⟩
theorem rule_0422c44dafe8_1 (e : Review) :
    linked check_0422c44dafe8_1 e = true ↔ e.sameVersion = true ∧ check_0422c44dafe8_1.goals ≠ [] ∧
      (∀ g ∈ check_0422c44dafe8_1.goals, e.supported g = true) ∧
      (∀ s, check_0422c44dafe8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0422c44dafe8_1.background = some s → e.identified s = true) :=
  linked_iff check_0422c44dafe8_1 e
set_option maxRecDepth 4096 in
example : tests check_0422c44dafe8_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第一条（节选）　为了推动全社会节约能源，提高能源利用效率，保护和改善环境，根据《中华人民共和国节约能源法》和有关法律、行政法规的规定，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_cc38368cd389_1 : Rule :=
  ⟨["推动全社会节约能源", "提高能源利用效率", "保护和改善环境"], some "根据《中华人民共和国节约能源法》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_cc38368cd389_1 (e : Review) :
    linked check_cc38368cd389_1 e = true ↔ e.sameVersion = true ∧ check_cc38368cd389_1.goals ≠ [] ∧
      (∀ g ∈ check_cc38368cd389_1.goals, e.supported g = true) ∧
      (∀ s, check_cc38368cd389_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cc38368cd389_1.background = some s → e.identified s = true) :=
  linked_iff check_cc38368cd389_1 e
set_option maxRecDepth 4096 in
example : tests check_cc38368cd389_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第一条（节选）　为保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，根据《中华人民共和国集会游行示威法》（以下简称《集会游行示威法》），结合本自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_a9b58b671801_1 : Rule :=
  ⟨["保障公民依法行使集会、游行、示威的权利", "维护社会安定和公共秩序"], some "根据《中华人民共和国集会游行示威法》（以下简称《集会游行示威法》）", some "结合本自治区实际"⟩
theorem rule_a9b58b671801_1 (e : Review) :
    linked check_a9b58b671801_1 e = true ↔ e.sameVersion = true ∧ check_a9b58b671801_1.goals ≠ [] ∧
      (∀ g ∈ check_a9b58b671801_1.goals, e.supported g = true) ∧
      (∀ s, check_a9b58b671801_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a9b58b671801_1.background = some s → e.identified s = true) :=
  linked_iff check_a9b58b671801_1 e
set_option maxRecDepth 4096 in
example : tests check_a9b58b671801_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1
原文节选
第一条（节选）　为彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_8d5af8915134_1 : Rule :=
  ⟨["彰显宪法权威", "激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法", "加强宪法实施"], some "根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》", some "结合自治区实际"⟩
theorem rule_8d5af8915134_1 (e : Review) :
    linked check_8d5af8915134_1 e = true ↔ e.sameVersion = true ∧ check_8d5af8915134_1.goals ≠ [] ∧
      (∀ g ∈ check_8d5af8915134_1.goals, e.supported g = true) ∧
      (∀ s, check_8d5af8915134_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8d5af8915134_1.background = some s → e.identified s = true) :=
  linked_iff check_8d5af8915134_1 e
set_option maxRecDepth 4096 in
example : tests check_8d5af8915134_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第一条（节选）　为了加强审计监督，维护财政经济秩序，提高财政资金使用效益，促进廉政建设，保障国民经济和社会健康发展，根据《中华人民共和国审计法》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4fb2fbdb2a09_1 : Rule :=
  ⟨["加强审计监督", "维护财政经济秩序", "提高财政资金使用效益", "促进廉政建设", "保障国民经济和社会健康发展"], some "根据《中华人民共和国审计法》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_4fb2fbdb2a09_1 (e : Review) :
    linked check_4fb2fbdb2a09_1 e = true ↔ e.sameVersion = true ∧ check_4fb2fbdb2a09_1.goals ≠ [] ∧
      (∀ g ∈ check_4fb2fbdb2a09_1.goals, e.supported g = true) ∧
      (∀ s, check_4fb2fbdb2a09_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4fb2fbdb2a09_1.background = some s → e.identified s = true) :=
  linked_iff check_4fb2fbdb2a09_1 e
set_option maxRecDepth 4096 in
example : tests check_4fb2fbdb2a09_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第一条（节选）　为了规范家庭服务经营行为，维护家庭服务业各方的合法权益，促进家庭服务业健康发展，根据有关法律、法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0a83b2fe9373_1 : Rule :=
  ⟨["规范家庭服务经营行为", "维护家庭服务业各方的合法权益", "促进家庭服务业健康发展"], some "根据有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_0a83b2fe9373_1 (e : Review) :
    linked check_0a83b2fe9373_1 e = true ↔ e.sameVersion = true ∧ check_0a83b2fe9373_1.goals ≠ [] ∧
      (∀ g ∈ check_0a83b2fe9373_1.goals, e.supported g = true) ∧
      (∀ s, check_0a83b2fe9373_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0a83b2fe9373_1.background = some s → e.identified s = true) :=
  linked_iff check_0a83b2fe9373_1 e
set_option maxRecDepth 4096 in
example : tests check_0a83b2fe9373_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第一条（节选）　为了加强对岩画的保护，根据《中华人民共和国文物保护法》和有关法律、行政法规的规定，制定本条例。
制定目的与明列依据核对
-/
def check_67b64eb1b442_1 : Rule :=
  ⟨["加强对岩画的保护"], some "根据《中华人民共和国文物保护法》和有关法律、行政法规的规定", none⟩
theorem rule_67b64eb1b442_1 (e : Review) :
    linked check_67b64eb1b442_1 e = true ↔ e.sameVersion = true ∧ check_67b64eb1b442_1.goals ≠ [] ∧
      (∀ g ∈ check_67b64eb1b442_1.goals, e.supported g = true) ∧
      (∀ s, check_67b64eb1b442_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_67b64eb1b442_1.background = some s → e.identified s = true) :=
  linked_iff check_67b64eb1b442_1 e
set_option maxRecDepth 4096 in
example : tests check_67b64eb1b442_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第一条（节选）　为了加强对建筑活动的监督管理，规范建筑市场秩序，保证建筑工程质量，促进建筑业健康发展，根据《中华人民共和国建筑法》的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_270a545e5fe5_1 : Rule :=
  ⟨["加强对建筑活动的监督管理", "规范建筑市场秩序", "保证建筑工程质量", "促进建筑业健康发展"], some "根据《中华人民共和国建筑法》的规定", some "结合自治区实际"⟩
theorem rule_270a545e5fe5_1 (e : Review) :
    linked check_270a545e5fe5_1 e = true ↔ e.sameVersion = true ∧ check_270a545e5fe5_1.goals ≠ [] ∧
      (∀ g ∈ check_270a545e5fe5_1.goals, e.supported g = true) ∧
      (∀ s, check_270a545e5fe5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_270a545e5fe5_1.background = some s → e.identified s = true) :=
  linked_iff check_270a545e5fe5_1 e
set_option maxRecDepth 4096 in
example : tests check_270a545e5fe5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第一条（节选）　为了加强建设工程造价管理，合理确定和有效控制工程造价，维护工程建设各方的合法权益，根据《中华人民共和国建筑法》和有关法律、行政法规规定，制定本条例。
制定目的与明列依据核对
-/
def check_dc8ed44634e3_1 : Rule :=
  ⟨["加强建设工程造价管理", "合理确定和有效控制工程造价", "维护工程建设各方的合法权益"], some "根据《中华人民共和国建筑法》和有关法律、行政法规规定", none⟩
theorem rule_dc8ed44634e3_1 (e : Review) :
    linked check_dc8ed44634e3_1 e = true ↔ e.sameVersion = true ∧ check_dc8ed44634e3_1.goals ≠ [] ∧
      (∀ g ∈ check_dc8ed44634e3_1.goals, e.supported g = true) ∧
      (∀ s, check_dc8ed44634e3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dc8ed44634e3_1.background = some s → e.identified s = true) :=
  linked_iff check_dc8ed44634e3_1 e
set_option maxRecDepth 4096 in
example : tests check_dc8ed44634e3_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第一条（节选）　为了促进开发区高质量发展，发挥开发区在改革开放、经济建设、科技创新中的引领、示范和带动作用，提升全区经济社会发展水平，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_85dc92405fb4_1 : Rule :=
  ⟨["促进开发区高质量发展", "发挥开发区在改革开放、经济建设、科技创新中的引领、示范和带动作用", "提升全区经济社会发展水平"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_85dc92405fb4_1 (e : Review) :
    linked check_85dc92405fb4_1 e = true ↔ e.sameVersion = true ∧ check_85dc92405fb4_1.goals ≠ [] ∧
      (∀ g ∈ check_85dc92405fb4_1.goals, e.supported g = true) ∧
      (∀ s, check_85dc92405fb4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_85dc92405fb4_1.background = some s → e.identified s = true) :=
  linked_iff check_85dc92405fb4_1 e
set_option maxRecDepth 4096 in
example : tests check_85dc92405fb4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第一条（节选）　为了传承黄河文明，弘扬黄河文化，加强对宁夏引黄古灌区世界灌溉工程遗产的保护，根据有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_12ea20c4d814_1 : Rule :=
  ⟨["传承黄河文明", "弘扬黄河文化", "加强对宁夏引黄古灌区世界灌溉工程遗产的保护"], some "根据有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_12ea20c4d814_1 (e : Review) :
    linked check_12ea20c4d814_1 e = true ↔ e.sameVersion = true ∧ check_12ea20c4d814_1.goals ≠ [] ∧
      (∀ g ∈ check_12ea20c4d814_1.goals, e.supported g = true) ∧
      (∀ s, check_12ea20c4d814_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_12ea20c4d814_1.background = some s → e.identified s = true) :=
  linked_iff check_12ea20c4d814_1 e
set_option maxRecDepth 4096 in
example : tests check_12ea20c4d814_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第一条（节选）　为了推动志愿服务事业健康有序发展，培育和践行社会主义核心价值观，促进社会文明进步，根据有关法律和国务院《志愿服务条例》等行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2ee503995010_1 : Rule :=
  ⟨["推动志愿服务事业健康有序发展", "培育和践行社会主义核心价值观", "促进社会文明进步"], some "根据有关法律和国务院《志愿服务条例》等行政法规", some "结合自治区实际"⟩
theorem rule_2ee503995010_1 (e : Review) :
    linked check_2ee503995010_1 e = true ↔ e.sameVersion = true ∧ check_2ee503995010_1.goals ≠ [] ∧
      (∀ g ∈ check_2ee503995010_1.goals, e.supported g = true) ∧
      (∀ s, check_2ee503995010_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2ee503995010_1.background = some s → e.identified s = true) :=
  linked_iff check_2ee503995010_1 e
set_option maxRecDepth 4096 in
example : tests check_2ee503995010_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第一条（节选）　为了发展慈善事业，弘扬慈善文化，规范慈善活动，保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益，践行社会主义核心价值观，促进社会进步，共享发展成果，根据《中华人民共和国慈善法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7d1cdf90eea6_1 : Rule :=
  ⟨["发展慈善事业", "弘扬慈善文化", "规范慈善活动", "保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益", "践行社会主义核心价值观", "促进社会进步", "共享发展成果"], some "根据《中华人民共和国慈善法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_7d1cdf90eea6_1 (e : Review) :
    linked check_7d1cdf90eea6_1 e = true ↔ e.sameVersion = true ∧ check_7d1cdf90eea6_1.goals ≠ [] ∧
      (∀ g ∈ check_7d1cdf90eea6_1.goals, e.supported g = true) ∧
      (∀ s, check_7d1cdf90eea6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7d1cdf90eea6_1.background = some s → e.identified s = true) :=
  linked_iff check_7d1cdf90eea6_1 e
set_option maxRecDepth 4096 in
example : tests check_7d1cdf90eea6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第一条（节选）　为了规范政府非税收入管理，健全公共财政职能，根据《中华人民共和国预算法》和有关法律、法规规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fbc7bc9088fc_1 : Rule :=
  ⟨["规范政府非税收入管理", "健全公共财政职能"], some "根据《中华人民共和国预算法》和有关法律、法规规定", some "结合自治区实际"⟩
theorem rule_fbc7bc9088fc_1 (e : Review) :
    linked check_fbc7bc9088fc_1 e = true ↔ e.sameVersion = true ∧ check_fbc7bc9088fc_1.goals ≠ [] ∧
      (∀ g ∈ check_fbc7bc9088fc_1.goals, e.supported g = true) ∧
      (∀ s, check_fbc7bc9088fc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fbc7bc9088fc_1.background = some s → e.identified s = true) :=
  linked_iff check_fbc7bc9088fc_1 e
set_option maxRecDepth 4096 in
example : tests check_fbc7bc9088fc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第一条（节选）　为了促进散装水泥推广应用，节约资源，保护和改善环境，根据《中华人民共和国循环经济促进法》等法律、法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d29709da019b_1 : Rule :=
  ⟨["促进散装水泥推广应用", "节约资源", "保护和改善环境"], some "根据《中华人民共和国循环经济促进法》等法律、法规的规定", some "结合自治区实际"⟩
theorem rule_d29709da019b_1 (e : Review) :
    linked check_d29709da019b_1 e = true ↔ e.sameVersion = true ∧ check_d29709da019b_1.goals ≠ [] ∧
      (∀ g ∈ check_d29709da019b_1.goals, e.supported g = true) ∧
      (∀ s, check_d29709da019b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d29709da019b_1.background = some s → e.identified s = true) :=
  linked_iff check_d29709da019b_1 e
set_option maxRecDepth 4096 in
example : tests check_d29709da019b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第一条（节选）　为了加强数据资源管理，保护数据权益，保障数据安全，健全数据要素基础制度，促进数据要素高效流通利用，推动数据赋能经济社会高质量发展，根据《中华人民共和国数据安全法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a517d136b85e_1 : Rule :=
  ⟨["加强数据资源管理", "保护数据权益", "保障数据安全", "健全数据要素基础制度", "促进数据要素高效流通利用", "推动数据赋能经济社会高质量发展"], some "根据《中华人民共和国数据安全法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_a517d136b85e_1 (e : Review) :
    linked check_a517d136b85e_1 e = true ↔ e.sameVersion = true ∧ check_a517d136b85e_1.goals ≠ [] ∧
      (∀ g ∈ check_a517d136b85e_1.goals, e.supported g = true) ∧
      (∀ s, check_a517d136b85e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a517d136b85e_1.background = some s → e.identified s = true) :=
  linked_iff check_a517d136b85e_1 e
set_option maxRecDepth 4096 in
example : tests check_a517d136b85e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排放污染，保护和改善大气环境，保障公众健康，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5131b4984288_1 : Rule :=
  ⟨["防治机动车和非道路移动机械排放污染", "保护和改善大气环境", "保障公众健康", "促进经济社会可持续发展"], some "根据《中华人民共和国生态环境法典》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_5131b4984288_1 (e : Review) :
    linked check_5131b4984288_1 e = true ↔ e.sameVersion = true ∧ check_5131b4984288_1.goals ≠ [] ∧
      (∀ g ∈ check_5131b4984288_1.goals, e.supported g = true) ∧
      (∀ s, check_5131b4984288_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5131b4984288_1.background = some s → e.identified s = true) :=
  linked_iff check_5131b4984288_1 e
set_option maxRecDepth 4096 in
example : tests check_5131b4984288_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第一条（节选）　为了规范村民委员会的选举工作，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_03e8974e4416_1 : Rule :=
  ⟨["规范村民委员会的选举工作", "保障村民依法行使民主权利"], some "根据《中华人民共和国村民委员会组织法》", some "结合自治区实际"⟩
theorem rule_03e8974e4416_1 (e : Review) :
    linked check_03e8974e4416_1 e = true ↔ e.sameVersion = true ∧ check_03e8974e4416_1.goals ≠ [] ∧
      (∀ g ∈ check_03e8974e4416_1.goals, e.supported g = true) ∧
      (∀ s, check_03e8974e4416_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_03e8974e4416_1.background = some s → e.identified s = true) :=
  linked_iff check_03e8974e4416_1 e
set_option maxRecDepth 4096 in
example : tests check_03e8974e4416_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第一条（节选）　为了提升枸杞品质，传承枸杞文化，促进枸杞产业高质量发展，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_acb9fa39af93_1 : Rule :=
  ⟨["提升枸杞品质", "传承枸杞文化", "促进枸杞产业高质量发展"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_acb9fa39af93_1 (e : Review) :
    linked check_acb9fa39af93_1 e = true ↔ e.sameVersion = true ∧ check_acb9fa39af93_1.goals ≠ [] ∧
      (∀ g ∈ check_acb9fa39af93_1.goals, e.supported g = true) ∧
      (∀ s, check_acb9fa39af93_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_acb9fa39af93_1.background = some s → e.identified s = true) :=
  linked_iff check_acb9fa39af93_1 e
set_option maxRecDepth 4096 in
example : tests check_acb9fa39af93_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进档案治理体系和治理能力现代化，促进自治区经济社会高质量发展，为中国特色社会主义事业服务，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ebb54f093d10_1 : Rule :=
  ⟨["加强档案管理", "规范档案收集、整理工作", "有效保护和利用档案", "提高档案信息化建设水平", "推进档案治理体系和治理能力现代化", "促进自治区经济社会高质量发展", "为中国特色社会主义事业服务"], some "根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律法规", some "结合自治区实际"⟩
theorem rule_ebb54f093d10_1 (e : Review) :
    linked check_ebb54f093d10_1 e = true ↔ e.sameVersion = true ∧ check_ebb54f093d10_1.goals ≠ [] ∧
      (∀ g ∈ check_ebb54f093d10_1.goals, e.supported g = true) ∧
      (∀ s, check_ebb54f093d10_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ebb54f093d10_1.background = some s → e.identified s = true) :=
  linked_iff check_ebb54f093d10_1 e
set_option maxRecDepth 4096 in
example : tests check_ebb54f093d10_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第一条（节选）　为了促进民族团结进步，铸牢中华民族共同体意识，推进中华民族共同体建设，根据宪法和《中华人民共和国民族团结进步促进法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_486237c3273b_1 : Rule :=
  ⟨["促进民族团结进步", "铸牢中华民族共同体意识", "推进中华民族共同体建设"], some "根据宪法和《中华人民共和国民族团结进步促进法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_486237c3273b_1 (e : Review) :
    linked check_486237c3273b_1 e = true ↔ e.sameVersion = true ∧ check_486237c3273b_1.goals ≠ [] ∧
      (∀ g ∈ check_486237c3273b_1.goals, e.supported g = true) ∧
      (∀ s, check_486237c3273b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_486237c3273b_1.background = some s → e.identified s = true) :=
  linked_iff check_486237c3273b_1 e
set_option maxRecDepth 4096 in
example : tests check_486237c3273b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第一条（节选）　为了优化民营经济发展环境，保证各类经济组织公平参与市场竞争，促进民营经济健康发展和民营经济人士健康成长，发挥民营经济在美丽新宁夏建设中的重要作用，根据《中华人民共和国民营经济促进法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_dd13725a4479_1 : Rule :=
  ⟨["优化民营经济发展环境", "保证各类经济组织公平参与市场竞争", "促进民营经济健康发展和民营经济人士健康成长", "发挥民营经济在美丽新宁夏建设中的重要作用"], some "根据《中华人民共和国民营经济促进法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_dd13725a4479_1 (e : Review) :
    linked check_dd13725a4479_1 e = true ↔ e.sameVersion = true ∧ check_dd13725a4479_1.goals ≠ [] ∧
      (∀ g ∈ check_dd13725a4479_1.goals, e.supported g = true) ∧
      (∀ s, check_dd13725a4479_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dd13725a4479_1.background = some s → e.identified s = true) :=
  linked_iff check_dd13725a4479_1 e
set_option maxRecDepth 4096 in
example : tests check_dd13725a4479_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第一条（节选）　为了保护和改善生态环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5481e0afd7a1_1 : Rule :=
  ⟨["保护和改善生态环境", "防治水污染", "保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], some "根据《中华人民共和国生态环境法典》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_5481e0afd7a1_1 (e : Review) :
    linked check_5481e0afd7a1_1 e = true ↔ e.sameVersion = true ∧ check_5481e0afd7a1_1.goals ≠ [] ∧
      (∀ g ∈ check_5481e0afd7a1_1.goals, e.supported g = true) ∧
      (∀ s, check_5481e0afd7a1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5481e0afd7a1_1.background = some s → e.identified s = true) :=
  linked_iff check_5481e0afd7a1_1 e
set_option maxRecDepth 4096 in
example : tests check_5481e0afd7a1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第一条（节选）　为了落实水资源刚性约束制度，强化自治区水资源节约集约利用，根据《中华人民共和国水法》、《中华人民共和国黄河保护法》等有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6c459d7cdb52_1 : Rule :=
  ⟨["落实水资源刚性约束制度", "强化自治区水资源节约集约利用"], some "根据《中华人民共和国水法》、《中华人民共和国黄河保护法》等有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_6c459d7cdb52_1 (e : Review) :
    linked check_6c459d7cdb52_1 e = true ↔ e.sameVersion = true ∧ check_6c459d7cdb52_1.goals ≠ [] ∧
      (∀ g ∈ check_6c459d7cdb52_1.goals, e.supported g = true) ∧
      (∀ s, check_6c459d7cdb52_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6c459d7cdb52_1.background = some s → e.identified s = true) :=
  linked_iff check_6c459d7cdb52_1 e
set_option maxRecDepth 4096 in
example : tests check_6c459d7cdb52_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第一条（节选）　为了加强对污染物排放的监督管理，保护和改善生态环境，根据《中华人民共和国生态环境法典》和有关法律、法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bed5e5192b3f_1 : Rule :=
  ⟨["加强对污染物排放的监督管理", "保护和改善生态环境"], some "根据《中华人民共和国生态环境法典》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_bed5e5192b3f_1 (e : Review) :
    linked check_bed5e5192b3f_1 e = true ↔ e.sameVersion = true ∧ check_bed5e5192b3f_1.goals ≠ [] ∧
      (∀ g ∈ check_bed5e5192b3f_1.goals, e.supported g = true) ∧
      (∀ s, check_bed5e5192b3f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bed5e5192b3f_1.background = some s → e.identified s = true) :=
  linked_iff check_bed5e5192b3f_1 e
set_option maxRecDepth 4096 in
example : tests check_bed5e5192b3f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第一条（节选）　为了加强河湖管理和保护，维护河湖生态，提升河湖综合功能，推进生态文明建设，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2bc87f90eaa3_1 : Rule :=
  ⟨["加强河湖管理和保护", "维护河湖生态", "提升河湖综合功能", "推进生态文明建设"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_2bc87f90eaa3_1 (e : Review) :
    linked check_2bc87f90eaa3_1 e = true ↔ e.sameVersion = true ∧ check_2bc87f90eaa3_1.goals ≠ [] ∧
      (∀ g ∈ check_2bc87f90eaa3_1.goals, e.supported g = true) ∧
      (∀ s, check_2bc87f90eaa3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2bc87f90eaa3_1.background = some s → e.identified s = true) :=
  linked_iff check_2bc87f90eaa3_1 e
set_option maxRecDepth 4096 in
example : tests check_2bc87f90eaa3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_35eb53f3edd1_1 : Rule :=
  ⟨["规范和促进法律援助工作", "保障公民和有关当事人的合法权益", "保障法律正确实施", "维护社会公平正义"], some "根据《中华人民共和国法律援助法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_35eb53f3edd1_1 (e : Review) :
    linked check_35eb53f3edd1_1 e = true ↔ e.sameVersion = true ∧ check_35eb53f3edd1_1.goals ≠ [] ∧
      (∀ g ∈ check_35eb53f3edd1_1.goals, e.supported g = true) ∧
      (∀ s, check_35eb53f3edd1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_35eb53f3edd1_1.background = some s → e.identified s = true) :=
  linked_iff check_35eb53f3edd1_1 e
set_option maxRecDepth 4096 in
example : tests check_35eb53f3edd1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第一条（节选）　为了进一步规范清真食品管理，根据《中华人民共和国民族区域自治法》《中华人民共和国食品安全法》等有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_90ce0cc03161_1 : Rule :=
  ⟨["进一步规范清真食品管理"], some "根据《中华人民共和国民族区域自治法》《中华人民共和国食品安全法》等有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_90ce0cc03161_1 (e : Review) :
    linked check_90ce0cc03161_1 e = true ↔ e.sameVersion = true ∧ check_90ce0cc03161_1.goals ≠ [] ∧
      (∀ g ∈ check_90ce0cc03161_1.goals, e.supported g = true) ∧
      (∀ s, check_90ce0cc03161_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_90ce0cc03161_1.background = some s → e.identified s = true) :=
  linked_iff check_90ce0cc03161_1 e
set_option maxRecDepth 4096 in
example : tests check_90ce0cc03161_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第一条（节选）　为了规范物业管理活动，维护业主及物业管理各方的合法权益，改善居民生活和工作环境，根据《中华人民共和国民法典》和国务院《物业管理条例》，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_165598f092ac_1 : Rule :=
  ⟨["规范物业管理活动", "维护业主及物业管理各方的合法权益", "改善居民生活和工作环境"], some "根据《中华人民共和国民法典》和国务院《物业管理条例》", some "结合自治区实际"⟩
theorem rule_165598f092ac_1 (e : Review) :
    linked check_165598f092ac_1 e = true ↔ e.sameVersion = true ∧ check_165598f092ac_1.goals ≠ [] ∧
      (∀ g ∈ check_165598f092ac_1.goals, e.supported g = true) ∧
      (∀ s, check_165598f092ac_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_165598f092ac_1.background = some s → e.identified s = true) :=
  linked_iff check_165598f092ac_1 e
set_option maxRecDepth 4096 in
example : tests check_165598f092ac_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第一条（节选）　为了加强生态保护红线管理，保障生态安全，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国土地管理法》、《中华人民共和国黄河保护法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b3316b2921b1_1 : Rule :=
  ⟨["加强生态保护红线管理", "保障生态安全", "推进生态文明建设"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国土地管理法》、《中华人民共和国黄河保护法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_b3316b2921b1_1 (e : Review) :
    linked check_b3316b2921b1_1 e = true ↔ e.sameVersion = true ∧ check_b3316b2921b1_1.goals ≠ [] ∧
      (∀ g ∈ check_b3316b2921b1_1.goals, e.supported g = true) ∧
      (∀ s, check_b3316b2921b1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b3316b2921b1_1.background = some s → e.identified s = true) :=
  linked_iff check_b3316b2921b1_1 e
set_option maxRecDepth 4096 in
example : tests check_b3316b2921b1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第一条（节选）　为了保护和改善生态环境，防治污染和其他公害，保障公众健康和生态环境权益，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9caedf8acae3_1 : Rule :=
  ⟨["保护和改善生态环境", "防治污染和其他公害", "保障公众健康和生态环境权益", "推进生态文明建设", "促进经济社会可持续发展"], some "根据《中华人民共和国生态环境法典》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_9caedf8acae3_1 (e : Review) :
    linked check_9caedf8acae3_1 e = true ↔ e.sameVersion = true ∧ check_9caedf8acae3_1.goals ≠ [] ∧
      (∀ g ∈ check_9caedf8acae3_1.goals, e.supported g = true) ∧
      (∀ s, check_9caedf8acae3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9caedf8acae3_1.background = some s → e.identified s = true) :=
  linked_iff check_9caedf8acae3_1 e
set_option maxRecDepth 4096 in
example : tests check_9caedf8acae3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第一条（节选）　为了加强生态环境保护宣传和普及生态环境教育，增强公民生态环境保护意识，弘扬生态文化，推进生态文明建设，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7edd445f21b1_1 : Rule :=
  ⟨["加强生态环境保护宣传和普及生态环境教育", "增强公民生态环境保护意识", "弘扬生态文化", "推进生态文明建设"], some "根据《中华人民共和国生态环境法典》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_7edd445f21b1_1 (e : Review) :
    linked check_7edd445f21b1_1 e = true ↔ e.sameVersion = true ∧ check_7edd445f21b1_1.goals ≠ [] ∧
      (∀ g ∈ check_7edd445f21b1_1.goals, e.supported g = true) ∧
      (∀ s, check_7edd445f21b1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7edd445f21b1_1.background = some s → e.identified s = true) :=
  linked_iff check_7edd445f21b1_1 e
set_option maxRecDepth 4096 in
example : tests check_7edd445f21b1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第一条（节选）　为了加强电力设施保护，保障电力建设、生产和供应的顺利进行，维护公共安全，根据《中华人民共和国电力法》和有关法律、法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_cde6c0e0527e_1 : Rule :=
  ⟨["加强电力设施保护", "保障电力建设、生产和供应的顺利进行", "维护公共安全"], some "根据《中华人民共和国电力法》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_cde6c0e0527e_1 (e : Review) :
    linked check_cde6c0e0527e_1 e = true ↔ e.sameVersion = true ∧ check_cde6c0e0527e_1.goals ≠ [] ∧
      (∀ g ∈ check_cde6c0e0527e_1.goals, e.supported g = true) ∧
      (∀ s, check_cde6c0e0527e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cde6c0e0527e_1.background = some s → e.identified s = true) :=
  linked_iff check_cde6c0e0527e_1 e
set_option maxRecDepth 4096 in
example : tests check_cde6c0e0527e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第一条（节选）　为了加强知识产权保护，激发全社会创新创造活力，发展新质生产力，推进知识产权强区建设，促进经济社会高质量发展，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_34823ee79c50_1 : Rule :=
  ⟨["加强知识产权保护", "激发全社会创新创造活力", "发展新质生产力", "推进知识产权强区建设", "促进经济社会高质量发展"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_34823ee79c50_1 (e : Review) :
    linked check_34823ee79c50_1 e = true ↔ e.sameVersion = true ∧ check_34823ee79c50_1.goals ≠ [] ∧
      (∀ g ∈ check_34823ee79c50_1.goals, e.supported g = true) ∧
      (∀ s, check_34823ee79c50_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_34823ee79c50_1.background = some s → e.identified s = true) :=
  linked_iff check_34823ee79c50_1 e
set_option maxRecDepth 4096 in
example : tests check_34823ee79c50_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第一条（节选）　为了加强矿产资源的勘查、开采管理工作，维护矿业秩序，保护矿产资源，促进矿业发展，根据《中华人民共和国矿产资源法》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c3bf56cf6a9a_1 : Rule :=
  ⟨["加强矿产资源的勘查、开采管理工作", "维护矿业秩序", "保护矿产资源", "促进矿业发展"], some "根据《中华人民共和国矿产资源法》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_c3bf56cf6a9a_1 (e : Review) :
    linked check_c3bf56cf6a9a_1 e = true ↔ e.sameVersion = true ∧ check_c3bf56cf6a9a_1.goals ≠ [] ∧
      (∀ g ∈ check_c3bf56cf6a9a_1.goals, e.supported g = true) ∧
      (∀ s, check_c3bf56cf6a9a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c3bf56cf6a9a_1.background = some s → e.identified s = true) :=
  linked_iff check_c3bf56cf6a9a_1 e
set_option maxRecDepth 4096 in
example : tests check_c3bf56cf6a9a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第一条（节选）　为了加强对社会保障资金的审计监督，确保社会保障资金的安全运行和有效使用，维护社会保障资金受益人的合法权益，根据《中华人民共和国审计法》和有关法律、法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4cfc2a16b61d_1 : Rule :=
  ⟨["加强对社会保障资金的审计监督", "确保社会保障资金的安全运行和有效使用", "维护社会保障资金受益人的合法权益"], some "根据《中华人民共和国审计法》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_4cfc2a16b61d_1 (e : Review) :
    linked check_4cfc2a16b61d_1 e = true ↔ e.sameVersion = true ∧ check_4cfc2a16b61d_1.goals ≠ [] ∧
      (∀ g ∈ check_4cfc2a16b61d_1.goals, e.supported g = true) ∧
      (∀ s, check_4cfc2a16b61d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4cfc2a16b61d_1.background = some s → e.identified s = true) :=
  linked_iff check_4cfc2a16b61d_1 e
set_option maxRecDepth 4096 in
example : tests check_4cfc2a16b61d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第一条（节选）　为了规范社会信用监督管理，维护信用主体合法权益，推进社会信用体系建设，提高社会诚信意识和信用水平，优化营商环境，创新社会治理，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_54615066a49c_1 : Rule :=
  ⟨["规范社会信用监督管理", "维护信用主体合法权益", "推进社会信用体系建设", "提高社会诚信意识和信用水平", "优化营商环境", "创新社会治理"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_54615066a49c_1 (e : Review) :
    linked check_54615066a49c_1 e = true ↔ e.sameVersion = true ∧ check_54615066a49c_1.goals ≠ [] ∧
      (∀ g ∈ check_54615066a49c_1.goals, e.supported g = true) ∧
      (∀ s, check_54615066a49c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_54615066a49c_1.background = some s → e.identified s = true) :=
  linked_iff check_54615066a49c_1 e
set_option maxRecDepth 4096 in
example : tests check_54615066a49c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第一条（节选）　为了加强社会科学普及工作，提高公民的社会科学文化素质，根据有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5f8f937f020a_1 : Rule :=
  ⟨["加强社会科学普及工作", "提高公民的社会科学文化素质"], some "根据有关法律、法规", some "结合自治区实际"⟩
theorem rule_5f8f937f020a_1 (e : Review) :
    linked check_5f8f937f020a_1 e = true ↔ e.sameVersion = true ∧ check_5f8f937f020a_1.goals ≠ [] ∧
      (∀ g ∈ check_5f8f937f020a_1.goals, e.supported g = true) ∧
      (∀ s, check_5f8f937f020a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5f8f937f020a_1.background = some s → e.identified s = true) :=
  linked_iff check_5f8f937f020a_1 e
set_option maxRecDepth 4096 in
example : tests check_5f8f937f020a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第一条（节选）　为了保护和培育林草植被，改善生态环境，维护生态安全，实现经济社会和生态环境的协调发展，根据《中华人民共和国草原法》、《中华人民共和国森林法》和有关法律、法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bc0cb4762cbd_1 : Rule :=
  ⟨["保护和培育林草植被", "改善生态环境", "维护生态安全", "实现经济社会和生态环境的协调发展"], some "根据《中华人民共和国草原法》、《中华人民共和国森林法》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_bc0cb4762cbd_1 (e : Review) :
    linked check_bc0cb4762cbd_1 e = true ↔ e.sameVersion = true ∧ check_bc0cb4762cbd_1.goals ≠ [] ∧
      (∀ g ∈ check_bc0cb4762cbd_1.goals, e.supported g = true) ∧
      (∀ s, check_bc0cb4762cbd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bc0cb4762cbd_1.background = some s → e.identified s = true) :=
  linked_iff check_bc0cb4762cbd_1 e
set_option maxRecDepth 4096 in
example : tests check_bc0cb4762cbd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第一条（节选）　为了促进科学技术进步，加快科技成果向现实生产力转化，推动科技创新支撑和引领经济社会发展，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_898d4aa30c8c_1 : Rule :=
  ⟨["促进科学技术进步", "加快科技成果向现实生产力转化", "推动科技创新支撑和引领经济社会发展"], some "根据《中华人民共和国科学技术进步法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_898d4aa30c8c_1 (e : Review) :
    linked check_898d4aa30c8c_1 e = true ↔ e.sameVersion = true ∧ check_898d4aa30c8c_1.goals ≠ [] ∧
      (∀ g ∈ check_898d4aa30c8c_1.goals, e.supported g = true) ∧
      (∀ s, check_898d4aa30c8c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_898d4aa30c8c_1.background = some s → e.identified s = true) :=
  linked_iff check_898d4aa30c8c_1 e
set_option maxRecDepth 4096 in
example : tests check_898d4aa30c8c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第一条（节选）　为了保障粮食有效供给，确保粮食安全，提高防范和抵御粮食安全风险能力，维护经济社会稳定，根据《中华人民共和国粮食安全保障法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_35c773aaf66f_1 : Rule :=
  ⟨["保障粮食有效供给", "确保粮食安全", "提高防范和抵御粮食安全风险能力", "维护经济社会稳定"], some "根据《中华人民共和国粮食安全保障法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_35c773aaf66f_1 (e : Review) :
    linked check_35c773aaf66f_1 e = true ↔ e.sameVersion = true ∧ check_35c773aaf66f_1.goals ≠ [] ∧
      (∀ g ∈ check_35c773aaf66f_1.goals, e.supported g = true) ∧
      (∀ s, check_35c773aaf66f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_35c773aaf66f_1.background = some s → e.identified s = true) :=
  linked_iff check_35c773aaf66f_1 e
set_option maxRecDepth 4096 in
example : tests check_35c773aaf66f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第一条（节选）　为了发展精神卫生事业，规范精神卫生服务，增进公民心理健康，维护精神障碍患者的合法权益，促进社会和谐稳定，根据《中华人民共和国精神卫生法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_375cf2a653a3_1 : Rule :=
  ⟨["发展精神卫生事业", "规范精神卫生服务", "增进公民心理健康", "维护精神障碍患者的合法权益", "促进社会和谐稳定"], some "根据《中华人民共和国精神卫生法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_375cf2a653a3_1 (e : Review) :
    linked check_375cf2a653a3_1 e = true ↔ e.sameVersion = true ∧ check_375cf2a653a3_1.goals ≠ [] ∧
      (∀ g ∈ check_375cf2a653a3_1.goals, e.supported g = true) ∧
      (∀ s, check_375cf2a653a3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_375cf2a653a3_1.background = some s → e.identified s = true) :=
  linked_iff check_375cf2a653a3_1 e
set_option maxRecDepth 4096 in
example : tests check_375cf2a653a3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第一条（节选）　为了促进绿色建筑发展，节约资源，提高人居环境质量，根据《中华人民共和国建筑法》《中华人民共和国节约能源法》等有关法律、行政法规规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_91cf92da8b5d_1 : Rule :=
  ⟨["促进绿色建筑发展", "节约资源", "提高人居环境质量"], some "根据《中华人民共和国建筑法》《中华人民共和国节约能源法》等有关法律、行政法规规定", some "结合自治区实际"⟩
theorem rule_91cf92da8b5d_1 (e : Review) :
    linked check_91cf92da8b5d_1 e = true ↔ e.sameVersion = true ∧ check_91cf92da8b5d_1.goals ≠ [] ∧
      (∀ g ∈ check_91cf92da8b5d_1.goals, e.supported g = true) ∧
      (∀ s, check_91cf92da8b5d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_91cf92da8b5d_1.background = some s → e.identified s = true) :=
  linked_iff check_91cf92da8b5d_1 e
set_option maxRecDepth 4096 in
example : tests check_91cf92da8b5d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，弘扬中华民族养老、孝老、敬老、助老的美德，根据《中华人民共和国老年人权益保障法》等法律、行政法规规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3a8c87355fcf_1 : Rule :=
  ⟨["保障老年人合法权益", "发展老龄事业", "弘扬中华民族养老、孝老、敬老、助老的美德"], some "根据《中华人民共和国老年人权益保障法》等法律、行政法规规定", some "结合自治区实际"⟩
theorem rule_3a8c87355fcf_1 (e : Review) :
    linked check_3a8c87355fcf_1 e = true ↔ e.sameVersion = true ∧ check_3a8c87355fcf_1.goals ≠ [] ∧
      (∀ g ∈ check_3a8c87355fcf_1.goals, e.supported g = true) ∧
      (∀ s, check_3a8c87355fcf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3a8c87355fcf_1.background = some s → e.identified s = true) :=
  linked_iff check_3a8c87355fcf_1 e
set_option maxRecDepth 4096 in
example : tests check_3a8c87355fcf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第一条（节选）　为了推进水资源节约集约利用，保障水安全，促进黄河流域生态保护和高质量发展先行区建设，根据《中华人民共和国水法》、《中华人民共和国黄河保护法》和国务院《节约用水条例》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fb7cbc8ec7c5_1 : Rule :=
  ⟨["推进水资源节约集约利用", "保障水安全", "促进黄河流域生态保护和高质量发展先行区建设"], some "根据《中华人民共和国水法》、《中华人民共和国黄河保护法》和国务院《节约用水条例》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_fb7cbc8ec7c5_1 (e : Review) :
    linked check_fb7cbc8ec7c5_1 e = true ↔ e.sameVersion = true ∧ check_fb7cbc8ec7c5_1.goals ≠ [] ∧
      (∀ g ∈ check_fb7cbc8ec7c5_1.goals, e.supported g = true) ∧
      (∀ s, check_fb7cbc8ec7c5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fb7cbc8ec7c5_1.background = some s → e.identified s = true) :=
  linked_iff check_fb7cbc8ec7c5_1 e
set_option maxRecDepth 4096 in
example : tests check_fb7cbc8ec7c5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第一条（节选）　为了防止和纠正违法的或者不当的行政行为，保护公民、法人和其他组织的合法权益，监督和保障行政机关依法行使职权，发挥行政复议化解行政争议的主渠道作用，健全行政复议体制机制，深入推进依法行政，根据《中华人民共和国行政复议法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_df8f935d28cb_1 : Rule :=
  ⟨["防止和纠正违法的或者不当的行政行为", "保护公民、法人和其他组织的合法权益", "监督和保障行政机关依法行使职权", "发挥行政复议化解行政争议的主渠道作用", "健全行政复议体制机制", "深入推进依法行政"], some "根据《中华人民共和国行政复议法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_df8f935d28cb_1 (e : Review) :
    linked check_df8f935d28cb_1 e = true ↔ e.sameVersion = true ∧ check_df8f935d28cb_1.goals ≠ [] ∧
      (∀ g ∈ check_df8f935d28cb_1.goals, e.supported g = true) ∧
      (∀ s, check_df8f935d28cb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_df8f935d28cb_1.background = some s → e.identified s = true) :=
  linked_iff check_df8f935d28cb_1 e
set_option maxRecDepth 4096 in
example : tests check_df8f935d28cb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第一条（节选）　为了奖励和保护见义勇为人员，弘扬社会正气，培育和践行社会主义核心价值观，根据有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d13b2347e786_1 : Rule :=
  ⟨["奖励和保护见义勇为人员", "弘扬社会正气", "培育和践行社会主义核心价值观"], some "根据有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_d13b2347e786_1 (e : Review) :
    linked check_d13b2347e786_1 e = true ↔ e.sameVersion = true ∧ check_d13b2347e786_1.goals ≠ [] ∧
      (∀ g ∈ check_d13b2347e786_1.goals, e.supported g = true) ∧
      (∀ s, check_d13b2347e786_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d13b2347e786_1.background = some s → e.identified s = true) :=
  linked_iff check_d13b2347e786_1 e
set_option maxRecDepth 4096 in
example : tests check_d13b2347e786_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第一条（节选）　为加强计算机信息系统安全保护,促进计算机应用和信息化建设的健康发展,维护国家安全、社会公共利益和公民、法人及其他组织的合法权益，根据《中华人民共和国计算机信息系统安全保护条例》及有关法律、行政法规的规定,制定本条例。
制定目的与明列依据核对
-/
def check_9eda0f7342eb_1 : Rule :=
  ⟨["加强计算机信息系统安全保护", "促进计算机应用和信息化建设的健康发展", "维护国家安全、社会公共利益和公民、法人及其他组织的合法权益"], some "根据《中华人民共和国计算机信息系统安全保护条例》及有关法律、行政法规的规定", none⟩
theorem rule_9eda0f7342eb_1 (e : Review) :
    linked check_9eda0f7342eb_1 e = true ↔ e.sameVersion = true ∧ check_9eda0f7342eb_1.goals ≠ [] ∧
      (∀ g ∈ check_9eda0f7342eb_1.goals, e.supported g = true) ∧
      (∀ s, check_9eda0f7342eb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9eda0f7342eb_1.background = some s → e.identified s = true) :=
  linked_iff check_9eda0f7342eb_1 e
set_option maxRecDepth 4096 in
example : tests check_9eda0f7342eb_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第一条（节选）　为了加强财政监督工作，规范财政监督行为，维护财政经济秩序，根据有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_19302e142b0f_1 : Rule :=
  ⟨["加强财政监督工作", "规范财政监督行为", "维护财政经济秩序"], some "根据有关法律、法规", some "结合自治区实际"⟩
theorem rule_19302e142b0f_1 (e : Review) :
    linked check_19302e142b0f_1 e = true ↔ e.sameVersion = true ∧ check_19302e142b0f_1.goals ≠ [] ∧
      (∀ g ∈ check_19302e142b0f_1.goals, e.supported g = true) ∧
      (∀ s, check_19302e142b0f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_19302e142b0f_1.background = some s → e.identified s = true) :=
  linked_iff check_19302e142b0f_1 e
set_option maxRecDepth 4096 in
example : tests check_19302e142b0f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第一条（节选）　为了加强贺兰山东麓葡萄酒产区保护，促进葡萄酒产业高质量发展，根据有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c53e3c463fea_1 : Rule :=
  ⟨["加强贺兰山东麓葡萄酒产区保护", "促进葡萄酒产业高质量发展"], some "根据有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_c53e3c463fea_1 (e : Review) :
    linked check_c53e3c463fea_1 e = true ↔ e.sameVersion = true ∧ check_c53e3c463fea_1.goals ≠ [] ∧
      (∀ g ∈ check_c53e3c463fea_1.goals, e.supported g = true) ∧
      (∀ s, check_c53e3c463fea_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c53e3c463fea_1.background = some s → e.identified s = true) :=
  linked_iff check_c53e3c463fea_1 e
set_option maxRecDepth 4096 in
example : tests check_c53e3c463fea_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输当事人的合法权益，根据《中华人民共和国道路运输条例》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3e211e1dfab8_1 : Rule :=
  ⟨["维护道路运输市场秩序", "保障道路运输安全", "保护道路运输当事人的合法权益"], some "根据《中华人民共和国道路运输条例》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_3e211e1dfab8_1 (e : Review) :
    linked check_3e211e1dfab8_1 e = true ↔ e.sameVersion = true ∧ check_3e211e1dfab8_1.goals ≠ [] ∧
      (∀ g ∈ check_3e211e1dfab8_1.goals, e.supported g = true) ∧
      (∀ s, check_3e211e1dfab8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3e211e1dfab8_1.background = some s → e.identified s = true) :=
  linked_iff check_3e211e1dfab8_1 e
set_option maxRecDepth 4096 in
example : tests check_3e211e1dfab8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第一条（节选）　为了加强长城及其环境风貌保护，规范长城利用行为，传承弘扬长城文化，根据《中华人民共和国文物保护法》《长城保护条例》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0653c7d0b8f3_1 : Rule :=
  ⟨["加强长城及其环境风貌保护", "规范长城利用行为", "传承弘扬长城文化"], some "根据《中华人民共和国文物保护法》《长城保护条例》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_0653c7d0b8f3_1 (e : Review) :
    linked check_0653c7d0b8f3_1 e = true ↔ e.sameVersion = true ∧ check_0653c7d0b8f3_1.goals ≠ [] ∧
      (∀ g ∈ check_0653c7d0b8f3_1.goals, e.supported g = true) ∧
      (∀ s, check_0653c7d0b8f3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0653c7d0b8f3_1.background = some s → e.identified s = true) :=
  linked_iff check_0653c7d0b8f3_1 e
set_option maxRecDepth 4096 in
example : tests check_0653c7d0b8f3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第一条（节选）　为了传承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护、保存工作，根据《中华人民共和国非物质文化遗产法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a37e4e8b3cfc_1 : Rule :=
  ⟨["传承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护、保存工作"], some "根据《中华人民共和国非物质文化遗产法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_a37e4e8b3cfc_1 (e : Review) :
    linked check_a37e4e8b3cfc_1 e = true ↔ e.sameVersion = true ∧ check_a37e4e8b3cfc_1.goals ≠ [] ∧
      (∀ g ∈ check_a37e4e8b3cfc_1.goals, e.supported g = true) ∧
      (∀ s, check_a37e4e8b3cfc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a37e4e8b3cfc_1.background = some s → e.identified s = true) :=
  linked_iff check_a37e4e8b3cfc_1 e
set_option maxRecDepth 4096 in
example : tests check_a37e4e8b3cfc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第一条（节选）　为了加强对预算的审查监督，强化预算约束，规范政府收支行为，保障经济社会的健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8df3b1e7bbc7_1 : Rule :=
  ⟨["加强对预算的审查监督", "强化预算约束", "规范政府收支行为", "保障经济社会的健康发展"], some "根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_8df3b1e7bbc7_1 (e : Review) :
    linked check_8df3b1e7bbc7_1 e = true ↔ e.sameVersion = true ∧ check_8df3b1e7bbc7_1.goals ≠ [] ∧
      (∀ g ∈ check_8df3b1e7bbc7_1.goals, e.supported g = true) ∧
      (∀ s, check_8df3b1e7bbc7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8df3b1e7bbc7_1.background = some s → e.identified s = true) :=
  linked_iff check_8df3b1e7bbc7_1 e
set_option maxRecDepth 4096 in
example : tests check_8df3b1e7bbc7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第一条（节选）　为了规范食品生产加工小作坊（以下简称食品小作坊）、小经营店和食品小摊点的生产经营行为，加强食品安全管理，保障公众身体健康，根据《中华人民共和国食品安全法》等法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a1ca83c44c25_1 : Rule :=
  ⟨["规范食品生产加工小作坊（以下简称食品小作坊）、小经营店和食品小摊点的生产经营行为", "加强食品安全管理", "保障公众身体健康"], some "根据《中华人民共和国食品安全法》等法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_a1ca83c44c25_1 (e : Review) :
    linked check_a1ca83c44c25_1 e = true ↔ e.sameVersion = true ∧ check_a1ca83c44c25_1.goals ≠ [] ∧
      (∀ g ∈ check_a1ca83c44c25_1.goals, e.supported g = true) ∧
      (∀ s, check_a1ca83c44c25_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a1ca83c44c25_1.background = some s → e.identified s = true) :=
  linked_iff check_a1ca83c44c25_1 e
set_option maxRecDepth 4096 in
example : tests check_a1ca83c44c25_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
