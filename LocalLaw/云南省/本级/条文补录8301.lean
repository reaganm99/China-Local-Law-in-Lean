import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第一条（节选）　为了有效保护和合理利用三江并流世界自然遗产地资源，根据有关法律、法规，结合当地实际，制定本条例。
制定目的与概括依据核对
-/
def check_66a9e790836c_1 : Rule :=
  ⟨"有效保护和合理利用三江并流世界自然遗产地资源", [], some "有关法律、法规", "结合当地实际"⟩
theorem rule_66a9e790836c_1 (e : Point → Fact) :
    review check_66a9e790836c_1 e = .consistent ↔
    e (.aim check_66a9e790836c_1.purpose) = .yes ∧ e (.localFacts check_66a9e790836c_1.locality) = .yes ∧
    (∀ s ∈ check_66a9e790836c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_66a9e790836c_1.general, e (.general s) = .yes) :=
  consistent_iff check_66a9e790836c_1 e
example : tests check_66a9e790836c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第一条（节选）　为了改善中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_4c7f832d92d2_1 : Rule :=
  ⟨"改善中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用", ["中华人民共和国中小企业促进法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_4c7f832d92d2_1 (e : Point → Fact) :
    review check_4c7f832d92d2_1 e = .consistent ↔
    e (.aim check_4c7f832d92d2_1.purpose) = .yes ∧ e (.localFacts check_4c7f832d92d2_1.locality) = .yes ∧
    (∀ s ∈ check_4c7f832d92d2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4c7f832d92d2_1.general, e (.general s) = .yes) :=
  consistent_iff check_4c7f832d92d2_1 e
example : tests check_4c7f832d92d2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第一条（节选）　为保障企业职工和其他从业人员离退休后的基本生活，根据《中华人民共和国劳动法》，结合本省实际，制定本条例。
制定目的与具名依据核对
-/
def check_b22d08aeb300_1 : Rule :=
  ⟨"保障企业职工和其他从业人员离退休后的基本生活", ["中华人民共和国劳动法"], none, "结合本省实际"⟩
theorem rule_b22d08aeb300_1 (e : Point → Fact) :
    review check_b22d08aeb300_1 e = .consistent ↔
    e (.aim check_b22d08aeb300_1.purpose) = .yes ∧ e (.localFacts check_b22d08aeb300_1.locality) = .yes ∧
    (∀ s ∈ check_b22d08aeb300_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b22d08aeb300_1.general, e (.general s) = .yes) :=
  consistent_iff check_b22d08aeb300_1 e
example : tests check_b22d08aeb300_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第一条（节选）　为了促进我省民族自治地方科学技术进步，加速民族自治地方经济和社会的发展，根据《中华人民共和国宪法》《中华人民共和国民族区域自治法》和有关法律、法规，结合我省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7a5747c9611a_1 : Rule :=
  ⟨"促进我省民族自治地方科学技术进步，加速民族自治地方经济和社会的发展", ["中华人民共和国宪法", "中华人民共和国民族区域自治法"], some "和有关法律、法规", "结合我省实际"⟩
theorem rule_7a5747c9611a_1 (e : Point → Fact) :
    review check_7a5747c9611a_1 e = .consistent ↔
    e (.aim check_7a5747c9611a_1.purpose) = .yes ∧ e (.localFacts check_7a5747c9611a_1.locality) = .yes ∧
    (∀ s ∈ check_7a5747c9611a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7a5747c9611a_1.general, e (.general s) = .yes) :=
  consistent_iff check_7a5747c9611a_1 e
example : tests check_7a5747c9611a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第一条（节选）　为了加强对出版活动的管理，发展和繁荣出版事业，保障公民依法行使出版自由的权利，维护出版、印刷或者复制、发行单位和个人的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_2599469c35d0_1 : Rule :=
  ⟨"加强对出版活动的管理，发展和繁荣出版事业，保障公民依法行使出版自由的权利，维护出版、印刷或者复制、发行单位和个人的合法权益", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_2599469c35d0_1 (e : Point → Fact) :
    review check_2599469c35d0_1 e = .consistent ↔
    e (.aim check_2599469c35d0_1.purpose) = .yes ∧ e (.localFacts check_2599469c35d0_1.locality) = .yes ∧
    (∀ s ∈ check_2599469c35d0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2599469c35d0_1.general, e (.general s) = .yes) :=
  consistent_iff check_2599469c35d0_1 e
example : tests check_2599469c35d0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《云南省各级人民代表大会代表资格审查办法》
https://flk.npc.gov.cn/detail?id=ff808181983199e801984055af225cc2
原文节选
第一条（节选）　为依法审查代表资格，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_123ccfc81673_1 : Rule :=
  ⟨"依法审查代表资格", ["中华人民共和国全国人民代表大会和地方各级人民代表大会选举法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], none, "结合本省实际"⟩
theorem rule_123ccfc81673_1 (e : Point → Fact) :
    review check_123ccfc81673_1 e = .consistent ↔
    e (.aim check_123ccfc81673_1.purpose) = .yes ∧ e (.localFacts check_123ccfc81673_1.locality) = .yes ∧
    (∀ s ∈ check_123ccfc81673_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_123ccfc81673_1.general, e (.general s) = .yes) :=
  consistent_iff check_123ccfc81673_1 e
example : tests check_123ccfc81673_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第一条（节选）　为了保护和改善生态环境，防治固体废物污染环境，保障公众健康，维护生态安全，争当生态文明建设排头兵，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_88f520676101_1 : Rule :=
  ⟨"保护和改善生态环境，防治固体废物污染环境，保障公众健康，维护生态安全，争当生态文明建设排头兵，促进经济社会高质量发展", ["中华人民共和国生态环境法典"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_88f520676101_1 (e : Point → Fact) :
    review check_88f520676101_1 e = .consistent ↔
    e (.aim check_88f520676101_1.purpose) = .yes ∧ e (.localFacts check_88f520676101_1.locality) = .yes ∧
    (∀ s ∈ check_88f520676101_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_88f520676101_1.general, e (.general s) = .yes) :=
  consistent_iff check_88f520676101_1 e
example : tests check_88f520676101_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第一条（节选）　为了保护和改善生态环境，加强土壤污染防治，保障公众健康，推动土壤资源永续利用，争当生态文明建设排头兵，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ab2f3d2a2ddd_1 : Rule :=
  ⟨"保护和改善生态环境，加强土壤污染防治，保障公众健康，推动土壤资源永续利用，争当生态文明建设排头兵，促进经济社会可持续发展", ["中华人民共和国生态环境法典"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_ab2f3d2a2ddd_1 (e : Point → Fact) :
    review check_ab2f3d2a2ddd_1 e = .consistent ↔
    e (.aim check_ab2f3d2a2ddd_1.purpose) = .yes ∧ e (.localFacts check_ab2f3d2a2ddd_1.locality) = .yes ∧
    (∀ s ∈ check_ab2f3d2a2ddd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ab2f3d2a2ddd_1.general, e (.general s) = .yes) :=
  consistent_iff check_ab2f3d2a2ddd_1 e
example : tests check_ab2f3d2a2ddd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第一条（节选）　为了防治大气污染，保持大气环境质量优良，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7174976d2d29_1 : Rule :=
  ⟨"防治大气污染，保持大气环境质量优良，保障公众健康，推进生态文明建设，促进经济社会可持续发展", ["中华人民共和国生态环境法典"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_7174976d2d29_1 (e : Point → Fact) :
    review check_7174976d2d29_1 e = .consistent ↔
    e (.aim check_7174976d2d29_1.purpose) = .yes ∧ e (.localFacts check_7174976d2d29_1.locality) = .yes ∧
    (∀ s ∈ check_7174976d2d29_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7174976d2d29_1.general, e (.general s) = .yes) :=
  consistent_iff check_7174976d2d29_1 e
example : tests check_7174976d2d29_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第一条（节选）　为了保证本省各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_45c62a798ac7_1 : Rule :=
  ⟨"保证本省各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用", ["中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "和有关法律", "结合本省实际"⟩
theorem rule_45c62a798ac7_1 (e : Point → Fact) :
    review check_45c62a798ac7_1 e = .consistent ↔
    e (.aim check_45c62a798ac7_1.purpose) = .yes ∧ e (.localFacts check_45c62a798ac7_1.locality) = .yes ∧
    (∀ s ∈ check_45c62a798ac7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_45c62a798ac7_1.general, e (.general s) = .yes) :=
  consistent_iff check_45c62a798ac7_1 e
example : tests check_45c62a798ac7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》及有关法律法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_e50a3e8d0d6a_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], some "及有关法律法规", "结合本省实际"⟩
theorem rule_e50a3e8d0d6a_1 (e : Point → Fact) :
    review check_e50a3e8d0d6a_1 e = .consistent ↔
    e (.aim check_e50a3e8d0d6a_1.purpose) = .yes ∧ e (.localFacts check_e50a3e8d0d6a_1.locality) = .yes ∧
    (∀ s ∈ check_e50a3e8d0d6a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e50a3e8d0d6a_1.general, e (.general s) = .yes) :=
  consistent_iff check_e50a3e8d0d6a_1 e
example : tests check_e50a3e8d0d6a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第一条（节选）　为了发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人，根据《中华人民共和国家庭教育促进法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d0a85bb772f3_1 : Rule :=
  ⟨"发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人", ["中华人民共和国家庭教育促进法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_d0a85bb772f3_1 (e : Point → Fact) :
    review check_d0a85bb772f3_1 e = .consistent ↔
    e (.aim check_d0a85bb772f3_1.purpose) = .yes ∧ e (.localFacts check_d0a85bb772f3_1.locality) = .yes ∧
    (∀ s ∈ check_d0a85bb772f3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d0a85bb772f3_1.general, e (.general s) = .yes) :=
  consistent_iff check_d0a85bb772f3_1 e
example : tests check_d0a85bb772f3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第一条（节选）　为了促进全省少数民族教育事业的发展，根据《中华人民共和国民族区域自治法》、《中华人民共和国教育法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_e0f5dbee46f3_1 : Rule :=
  ⟨"促进全省少数民族教育事业的发展", ["中华人民共和国民族区域自治法", "中华人民共和国教育法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_e0f5dbee46f3_1 (e : Point → Fact) :
    review check_e0f5dbee46f3_1 e = .consistent ↔
    e (.aim check_e0f5dbee46f3_1.purpose) = .yes ∧ e (.localFacts check_e0f5dbee46f3_1.locality) = .yes ∧
    (∀ s ∈ check_e0f5dbee46f3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e0f5dbee46f3_1.general, e (.general s) = .yes) :=
  consistent_iff check_e0f5dbee46f3_1 e
example : tests check_e0f5dbee46f3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第一条（节选）　为加强建设工程招标投标管理，规范建筑市场交易行为，提高建设工程质量和投资效益，保护招标投标者的合法权益，根据有关法律、法规，结合我省实际，制定本条例。
制定目的与概括依据核对
-/
def check_573adf6dec53_1 : Rule :=
  ⟨"加强建设工程招标投标管理，规范建筑市场交易行为，提高建设工程质量和投资效益，保护招标投标者的合法权益", [], some "有关法律、法规", "结合我省实际"⟩
theorem rule_573adf6dec53_1 (e : Point → Fact) :
    review check_573adf6dec53_1 e = .consistent ↔
    e (.aim check_573adf6dec53_1.purpose) = .yes ∧ e (.localFacts check_573adf6dec53_1.locality) = .yes ∧
    (∀ s ∈ check_573adf6dec53_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_573adf6dec53_1.general, e (.general s) = .yes) :=
  consistent_iff check_573adf6dec53_1 e
example : tests check_573adf6dec53_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第一条（节选）　为了规范城市管理，提高城市公共服务水平，创建安全、有序、宜居、文明的城市环境，根据有关法律、法规，结合曲靖市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1b5e79f708cb_1 : Rule :=
  ⟨"规范城市管理，提高城市公共服务水平，创建安全、有序、宜居、文明的城市环境", [], some "有关法律、法规", "结合曲靖市实际"⟩
theorem rule_1b5e79f708cb_1 (e : Point → Fact) :
    review check_1b5e79f708cb_1 e = .consistent ↔
    e (.aim check_1b5e79f708cb_1.purpose) = .yes ∧ e (.localFacts check_1b5e79f708cb_1.locality) = .yes ∧
    (∀ s ∈ check_1b5e79f708cb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1b5e79f708cb_1.general, e (.general s) = .yes) :=
  consistent_iff check_1b5e79f708cb_1 e
example : tests check_1b5e79f708cb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第一条（节选）　为了规范机构编制管理，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_9e3bf129cc3b_1 : Rule :=
  ⟨"规范机构编制管理", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_9e3bf129cc3b_1 (e : Point → Fact) :
    review check_9e3bf129cc3b_1 e = .consistent ↔
    e (.aim check_9e3bf129cc3b_1.purpose) = .yes ∧ e (.localFacts check_9e3bf129cc3b_1.locality) = .yes ∧
    (∀ s ∈ check_9e3bf129cc3b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9e3bf129cc3b_1.general, e (.general s) = .yes) :=
  consistent_iff check_9e3bf129cc3b_1 e
example : tests check_9e3bf129cc3b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第一条（节选）　为了保护和合理利用林木种质资源，规范林木品种选育和林木种子生产经营、管理行为，维护林木种子生产经营者、使用者的合法权益，提高林木种子质量，推动林木种子产业化，发展现代种业，促进林业可持续发展和生态文明建设，根据《中华人民共和国种子法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b940776861cd_1 : Rule :=
  ⟨"保护和合理利用林木种质资源，规范林木品种选育和林木种子生产经营、管理行为，维护林木种子生产经营者、使用者的合法权益，提高林木种子质量，推动林木种子产业化，发展现代种业，促进林业可持续发展和生态文明建设", ["中华人民共和国种子法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_b940776861cd_1 (e : Point → Fact) :
    review check_b940776861cd_1 e = .consistent ↔
    e (.aim check_b940776861cd_1.purpose) = .yes ∧ e (.localFacts check_b940776861cd_1.locality) = .yes ∧
    (∀ s ∈ check_b940776861cd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b940776861cd_1.general, e (.general s) = .yes) :=
  consistent_iff check_b940776861cd_1 e
example : tests check_b940776861cd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，服务经济社会高质量发展，推进边疆治理体系和治理能力现代化，为中国特色社会主义事业服务，根据《中华人民共和国档案法》和《中华人民共和国档案法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_771023c484ae_1 : Rule :=
  ⟨"加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，服务经济社会高质量发展，推进边疆治理体系和治理能力现代化，为中国特色社会主义事业服务", ["中华人民共和国档案法", "中华人民共和国档案法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_771023c484ae_1 (e : Point → Fact) :
    review check_771023c484ae_1 e = .consistent ↔
    e (.aim check_771023c484ae_1.purpose) = .yes ∧ e (.localFacts check_771023c484ae_1.locality) = .yes ∧
    (∀ s ∈ check_771023c484ae_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_771023c484ae_1.general, e (.general s) = .yes) :=
  consistent_iff check_771023c484ae_1 e
example : tests check_771023c484ae_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第一条（节选）　为了将云南建设成为全国民族团结进步示范区，促进各民族共同团结奋斗、共同繁荣发展，实现中华民族一家亲，同心共筑中国梦的总目标，根据《中华人民共和国宪法》《中华人民共和国民族区域自治法》等有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2591f34581ed_1 : Rule :=
  ⟨"将云南建设成为全国民族团结进步示范区，促进各民族共同团结奋斗、共同繁荣发展，实现中华民族一家亲，同心共筑中国梦的总目标", ["中华人民共和国宪法", "中华人民共和国民族区域自治法"], some "等有关法律、法规的规定", "结合本省实际"⟩
theorem rule_2591f34581ed_1 (e : Point → Fact) :
    review check_2591f34581ed_1 e = .consistent ↔
    e (.aim check_2591f34581ed_1.purpose) = .yes ∧ e (.localFacts check_2591f34581ed_1.locality) = .yes ∧
    (∀ s ∈ check_2591f34581ed_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2591f34581ed_1.general, e (.general s) = .yes) :=
  consistent_iff check_2591f34581ed_1 e
example : tests check_2591f34581ed_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第一条（节选）　为了加强测绘管理，规范测绘行为，促进测绘事业发展，保障测绘事业为经济建设、社会发展和生态保护服务，维护国家地理信息安全，根据《中华人民共和国测绘法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b472300564e1_1 : Rule :=
  ⟨"加强测绘管理，规范测绘行为，促进测绘事业发展，保障测绘事业为经济建设、社会发展和生态保护服务，维护国家地理信息安全", ["中华人民共和国测绘法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_b472300564e1_1 (e : Point → Fact) :
    review check_b472300564e1_1 e = .consistent ↔
    e (.aim check_b472300564e1_1.purpose) = .yes ∧ e (.localFacts check_b472300564e1_1.locality) = .yes ∧
    (∀ s ∈ check_b472300564e1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b472300564e1_1.general, e (.general s) = .yes) :=
  consistent_iff check_b472300564e1_1 e
example : tests check_b472300564e1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第一条（节选）　为了保护和改善生态环境，防治环境污染，保障公众健康，创建生态文明建设排头兵，以高品质生态环境支撑高质量发展，以美丽云南建设全面推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7c44ac69deaa_1 : Rule :=
  ⟨"保护和改善生态环境，防治环境污染，保障公众健康，创建生态文明建设排头兵，以高品质生态环境支撑高质量发展，以美丽云南建设全面推进人与自然和谐共生的现代化", ["中华人民共和国生态环境法典"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_7c44ac69deaa_1 (e : Point → Fact) :
    review check_7c44ac69deaa_1 e = .consistent ↔
    e (.aim check_7c44ac69deaa_1.purpose) = .yes ∧ e (.localFacts check_7c44ac69deaa_1.locality) = .yes ∧
    (∀ s ∈ check_7c44ac69deaa_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7c44ac69deaa_1.general, e (.general s) = .yes) :=
  consistent_iff check_7c44ac69deaa_1 e
example : tests check_7c44ac69deaa_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第一条（节选）　为了加强和规范电信设施建设，保障电信设施安全和通信畅通，提供优质安全的电信服务，促进电信业健康发展，支撑数字化、网络化、智能化发展，根据《中华人民共和国电信条例》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_8c89f888c171_1 : Rule :=
  ⟨"加强和规范电信设施建设，保障电信设施安全和通信畅通，提供优质安全的电信服务，促进电信业健康发展，支撑数字化、网络化、智能化发展", ["中华人民共和国电信条例"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_8c89f888c171_1 (e : Point → Fact) :
    review check_8c89f888c171_1 e = .consistent ↔
    e (.aim check_8c89f888c171_1.purpose) = .yes ∧ e (.localFacts check_8c89f888c171_1.locality) = .yes ∧
    (∀ s ∈ check_8c89f888c171_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8c89f888c171_1.general, e (.general s) = .yes) :=
  consistent_iff check_8c89f888c171_1 e
example : tests check_8c89f888c171_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第一条（节选）　为提高劳动者职业技能水平，规范职业技能鉴定行为，根据《中华人民共和国劳动法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_e4a7f96d9fec_1 : Rule :=
  ⟨"提高劳动者职业技能水平，规范职业技能鉴定行为", ["中华人民共和国劳动法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_e4a7f96d9fec_1 (e : Point → Fact) :
    review check_e4a7f96d9fec_1 e = .consistent ↔
    e (.aim check_e4a7f96d9fec_1.purpose) = .yes ∧ e (.localFacts check_e4a7f96d9fec_1.locality) = .yes ∧
    (∀ s ∈ check_e4a7f96d9fec_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e4a7f96d9fec_1.general, e (.general s) = .yes) :=
  consistent_iff check_e4a7f96d9fec_1 e
example : tests check_e4a7f96d9fec_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第一条（节选）　为发挥职工代表大会的作用，保障职工民主权利的行使，维护职工的合法权益，建立和谐的劳动关系，促进企事业单位健康发展，根据《中华人民共和国劳动法》、《中华人民共和国工会法》、《中华人民共和国公司法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_70e25de10976_1 : Rule :=
  ⟨"发挥职工代表大会的作用，保障职工民主权利的行使，维护职工的合法权益，建立和谐的劳动关系，促进企事业单位健康发展", ["中华人民共和国劳动法", "中华人民共和国工会法", "中华人民共和国公司法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_70e25de10976_1 (e : Point → Fact) :
    review check_70e25de10976_1 e = .consistent ↔
    e (.aim check_70e25de10976_1.purpose) = .yes ∧ e (.localFacts check_70e25de10976_1.locality) = .yes ∧
    (∀ s ∈ check_70e25de10976_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_70e25de10976_1.general, e (.general s) = .yes) :=
  consistent_iff check_70e25de10976_1 e
example : tests check_70e25de10976_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第一条（节选）　为了厉行节约用水，提高用水效率和效益，实现水资源的可持续利用，促进国民经济和社会发展与水资源水环境承载能力相协调，根据《中华人民共和国水法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_61bb90e5f8bb_1 : Rule :=
  ⟨"厉行节约用水，提高用水效率和效益，实现水资源的可持续利用，促进国民经济和社会发展与水资源水环境承载能力相协调", ["中华人民共和国水法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_61bb90e5f8bb_1 (e : Point → Fact) :
    review check_61bb90e5f8bb_1 e = .consistent ↔
    e (.aim check_61bb90e5f8bb_1.purpose) = .yes ∧ e (.localFacts check_61bb90e5f8bb_1.locality) = .yes ∧
    (∀ s ∈ check_61bb90e5f8bb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_61bb90e5f8bb_1.general, e (.general s) = .yes) :=
  consistent_iff check_61bb90e5f8bb_1 e
example : tests check_61bb90e5f8bb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第一条（节选）　为了规范行业协会的组织和行为，促进行业协会健康发展，发挥其在经济社会建设中的作用，根据有关法律、法规规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_a92ef30ec1ab_1 : Rule :=
  ⟨"规范行业协会的组织和行为，促进行业协会健康发展，发挥其在经济社会建设中的作用", [], some "有关法律、法规规定", "结合本省实际"⟩
theorem rule_a92ef30ec1ab_1 (e : Point → Fact) :
    review check_a92ef30ec1ab_1 e = .consistent ↔
    e (.aim check_a92ef30ec1ab_1.purpose) = .yes ∧ e (.localFacts check_a92ef30ec1ab_1.locality) = .yes ∧
    (∀ s ∈ check_a92ef30ec1ab_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a92ef30ec1ab_1.general, e (.general s) = .yes) :=
  consistent_iff check_a92ef30ec1ab_1 e
example : tests check_a92ef30ec1ab_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《云南省补选省、自治州、设区的市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761ecdb187afa
原文节选
第一条（节选）　为依法补选出缺的省、自治州、设区的市的人民代表大会代表，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_e154f41831cd_1 : Rule :=
  ⟨"依法补选出缺的省、自治州、设区的市的人民代表大会代表", ["中华人民共和国全国人民代表大会和地方各级人民代表大会选举法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], none, "结合本省实际"⟩
theorem rule_e154f41831cd_1 (e : Point → Fact) :
    review check_e154f41831cd_1 e = .consistent ↔
    e (.aim check_e154f41831cd_1.purpose) = .yes ∧ e (.localFacts check_e154f41831cd_1.locality) = .yes ∧
    (∀ s ∈ check_e154f41831cd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e154f41831cd_1.general, e (.general s) = .yes) :=
  consistent_iff check_e154f41831cd_1 e
example : tests check_e154f41831cd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第一条（节选）　为了加强赤水河流域保护，践行绿水青山就是金山银山理念，促进资源合理高效利用，维护生态安全，推动绿色发展，推进人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b8ffb56a6d1d_1 : Rule :=
  ⟨"加强赤水河流域保护，践行绿水青山就是金山银山理念，促进资源合理高效利用，维护生态安全，推动绿色发展，推进人与自然和谐共生", ["中华人民共和国生态环境法典", "中华人民共和国长江保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_b8ffb56a6d1d_1 (e : Point → Fact) :
    review check_b8ffb56a6d1d_1 e = .consistent ↔
    e (.aim check_b8ffb56a6d1d_1.purpose) = .yes ∧ e (.localFacts check_b8ffb56a6d1d_1.locality) = .yes ∧
    (∀ s ∈ check_b8ffb56a6d1d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b8ffb56a6d1d_1.general, e (.general s) = .yes) :=
  consistent_iff check_b8ffb56a6d1d_1 e
example : tests check_b8ffb56a6d1d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第一条（节选）　为了加强边境管理，保持边境地区安全稳定，促进边境地区对外开放和经济社会发展，加快面向南亚东南亚辐射中心建设，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_7c834a18e29e_1 : Rule :=
  ⟨"加强边境管理，保持边境地区安全稳定，促进边境地区对外开放和经济社会发展，加快面向南亚东南亚辐射中心建设", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_7c834a18e29e_1 (e : Point → Fact) :
    review check_7c834a18e29e_1 e = .consistent ↔
    e (.aim check_7c834a18e29e_1.purpose) = .yes ∧ e (.localFacts check_7c834a18e29e_1.locality) = .yes ∧
    (∀ s ∈ check_7c834a18e29e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7c834a18e29e_1.general, e (.general s) = .yes) :=
  consistent_iff check_7c834a18e29e_1 e
example : tests check_7c834a18e29e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第一条（节选）　为了加强城乡规划管理，制止和查处违法建筑行为，提高城乡人居环境质量，根据《中华人民共和国城乡规划法》等法律、行政法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_4ed51133e6c5_1 : Rule :=
  ⟨"加强城乡规划管理，制止和查处违法建筑行为，提高城乡人居环境质量", ["中华人民共和国城乡规划法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_4ed51133e6c5_1 (e : Point → Fact) :
    review check_4ed51133e6c5_1 e = .consistent ↔
    e (.aim check_4ed51133e6c5_1.purpose) = .yes ∧ e (.localFacts check_4ed51133e6c5_1.locality) = .yes ∧
    (∀ s ∈ check_4ed51133e6c5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4ed51133e6c5_1.general, e (.general s) = .yes) :=
  consistent_iff check_4ed51133e6c5_1 e
example : tests check_4ed51133e6c5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第一条（节选）　为了规范集体合同行为，建立和谐稳定的劳动关系，保护职工和企业的合法权益，促进经济发展，根据《中华人民共和国劳动法》、《中华人民共和国工会法》，结合本省实际，制定本条例。
制定目的与具名依据核对
-/
def check_400fe869816a_1 : Rule :=
  ⟨"规范集体合同行为，建立和谐稳定的劳动关系，保护职工和企业的合法权益，促进经济发展", ["中华人民共和国劳动法", "中华人民共和国工会法"], none, "结合本省实际"⟩
theorem rule_400fe869816a_1 (e : Point → Fact) :
    review check_400fe869816a_1 e = .consistent ↔
    e (.aim check_400fe869816a_1.purpose) = .yes ∧ e (.localFacts check_400fe869816a_1.locality) = .yes ∧
    (∀ s ∈ check_400fe869816a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_400fe869816a_1.general, e (.general s) = .yes) :=
  consistent_iff check_400fe869816a_1 e
example : tests check_400fe869816a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

end LocalLaw.Supplement
