import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第一条（节选）　为了有效保护和合理利用丽江古城世界文化遗产，根据有关法律、法规，结合丽江实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_94c6a4fb732b_1 : Rule :=
  ⟨["有效保护和合理利用丽江古城世界文化遗产"], some "根据有关法律、法规", some "结合丽江实际"⟩
theorem rule_94c6a4fb732b_1 (e : Review) :
    linked check_94c6a4fb732b_1 e = true ↔ e.sameVersion = true ∧ check_94c6a4fb732b_1.goals ≠ [] ∧
      (∀ g ∈ check_94c6a4fb732b_1.goals, e.supported g = true) ∧
      (∀ s, check_94c6a4fb732b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_94c6a4fb732b_1.background = some s → e.identified s = true) :=
  linked_iff check_94c6a4fb732b_1 e
set_option maxRecDepth 4096 in
example : tests check_94c6a4fb732b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第一条（节选）　为了规范云南省人民代表大会常务委员会（以下简称省人大常委会）行使任免地方国家机关工作人员的职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等有关法律，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_07c036b9f43e_1 : Rule :=
  ⟨["规范云南省人民代表大会常务委员会（以下简称省人大常委会）行使任免地方国家机关工作人员的职权"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等有关法律", some "结合本省实际"⟩
theorem rule_07c036b9f43e_1 (e : Review) :
    linked check_07c036b9f43e_1 e = true ↔ e.sameVersion = true ∧ check_07c036b9f43e_1.goals ≠ [] ∧
      (∀ g ∈ check_07c036b9f43e_1.goals, e.supported g = true) ∧
      (∀ s, check_07c036b9f43e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_07c036b9f43e_1.background = some s → e.identified s = true) :=
  linked_iff check_07c036b9f43e_1 e
set_option maxRecDepth 4096 in
example : tests check_07c036b9f43e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第一条（节选）　为了规范省人民代表大会常务委员会（以下简称省人大常委会）依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_0669701bbd59_1 : Rule :=
  ⟨["规范省人民代表大会常务委员会（以下简称省人大常委会）依法行使讨论、决定重大事项的职权"], some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定", some "结合本省实际"⟩
theorem rule_0669701bbd59_1 (e : Review) :
    linked check_0669701bbd59_1 e = true ↔ e.sameVersion = true ∧ check_0669701bbd59_1.goals ≠ [] ∧
      (∀ g ∈ check_0669701bbd59_1.goals, e.supported g = true) ∧
      (∀ s, check_0669701bbd59_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0669701bbd59_1.background = some s → e.identified s = true) :=
  linked_iff check_0669701bbd59_1 e
set_option maxRecDepth 4096 in
example : tests check_0669701bbd59_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第一条（节选）　为了规范供用电行为，维护供用电秩序，保障供电企业和用户的合法权益，促进经济社会发展，根据《中华人民共和国电力法》、国务院《电力供应与使用条例》等法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_84dfb87b5f1a_1 : Rule :=
  ⟨["规范供用电行为", "维护供用电秩序", "保障供电企业和用户的合法权益", "促进经济社会发展"], some "根据《中华人民共和国电力法》、国务院《电力供应与使用条例》等法律、法规", some "结合本省实际"⟩
theorem rule_84dfb87b5f1a_1 (e : Review) :
    linked check_84dfb87b5f1a_1 e = true ↔ e.sameVersion = true ∧ check_84dfb87b5f1a_1.goals ≠ [] ∧
      (∀ g ∈ check_84dfb87b5f1a_1.goals, e.supported g = true) ∧
      (∀ s, check_84dfb87b5f1a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_84dfb87b5f1a_1.background = some s → e.identified s = true) :=
  linked_iff check_84dfb87b5f1a_1 e
set_option maxRecDepth 4096 in
example : tests check_84dfb87b5f1a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第一条（节选）　为了贯彻习近平文化思想，促进公共图书馆事业高质量发展，保障公民基本文化权益，提高公民科学文化素质和社会文明程度，坚定文化自信，铸牢中华民族共同体意识，推进云南文化强省建设，根据《中华人民共和国公共图书馆法》、《中华人民共和国公共文化服务保障法》和国务院《全民阅读促进条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3da02191aee0_1 : Rule :=
  ⟨["贯彻习近平文化思想", "促进公共图书馆事业高质量发展", "保障公民基本文化权益", "提高公民科学文化素质和社会文明程度", "坚定文化自信", "铸牢中华民族共同体意识", "推进云南文化强省建设"], some "根据《中华人民共和国公共图书馆法》、《中华人民共和国公共文化服务保障法》和国务院《全民阅读促进条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_3da02191aee0_1 (e : Review) :
    linked check_3da02191aee0_1 e = true ↔ e.sameVersion = true ∧ check_3da02191aee0_1.goals ≠ [] ∧
      (∀ g ∈ check_3da02191aee0_1.goals, e.supported g = true) ∧
      (∀ s, check_3da02191aee0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3da02191aee0_1.background = some s → e.identified s = true) :=
  linked_iff check_3da02191aee0_1 e
set_option maxRecDepth 4096 in
example : tests check_3da02191aee0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第一条（节选）　为了加强和规范市辖区、不设区的市、县、自治县人民代表大会常务委员会（以下简称县级人大常委会）街道工作委员会工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e59ace26e153_1 : Rule :=
  ⟨["加强和规范市辖区、不设区的市、县、自治县人民代表大会常务委员会（以下简称县级人大常委会）街道工作委员会工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律规定", some "结合本省实际"⟩
theorem rule_e59ace26e153_1 (e : Review) :
    linked check_e59ace26e153_1 e = true ↔ e.sameVersion = true ∧ check_e59ace26e153_1.goals ≠ [] ∧
      (∀ g ∈ check_e59ace26e153_1.goals, e.supported g = true) ∧
      (∀ s, check_e59ace26e153_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e59ace26e153_1.background = some s → e.identified s = true) :=
  linked_iff check_e59ace26e153_1 e
set_option maxRecDepth 4096 in
example : tests check_e59ace26e153_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第一条（节选）　为了对基本农田实行特殊保护，促进农业生产和社会经济的可持续发展，根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和国务院发布的《基本农田保护条例》，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9db4b5cfef9b_1 : Rule :=
  ⟨["对基本农田实行特殊保护", "促进农业生产和社会经济的可持续发展"], some "根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和国务院发布的《基本农田保护条例》", some "结合本省实际"⟩
theorem rule_9db4b5cfef9b_1 (e : Review) :
    linked check_9db4b5cfef9b_1 e = true ↔ e.sameVersion = true ∧ check_9db4b5cfef9b_1.goals ≠ [] ∧
      (∀ g ∈ check_9db4b5cfef9b_1.goals, e.supported g = true) ∧
      (∀ s, check_9db4b5cfef9b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9db4b5cfef9b_1.background = some s → e.identified s = true) :=
  linked_iff check_9db4b5cfef9b_1 e
set_option maxRecDepth 4096 in
example : tests check_9db4b5cfef9b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第一条（节选）　为实施《中华人民共和国工会法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_422f3b11db0d_1 : Rule :=
  ⟨["实施《中华人民共和国工会法》"], none, some "结合本省实际"⟩
theorem rule_422f3b11db0d_1 (e : Review) :
    linked check_422f3b11db0d_1 e = true ↔ e.sameVersion = true ∧ check_422f3b11db0d_1.goals ≠ [] ∧
      (∀ g ∈ check_422f3b11db0d_1.goals, e.supported g = true) ∧
      (∀ s, check_422f3b11db0d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_422f3b11db0d_1.background = some s → e.identified s = true) :=
  linked_iff check_422f3b11db0d_1 e
set_option maxRecDepth 4096 in
example : tests check_422f3b11db0d_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第一条（节选）　为了实施《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_338b9f9fd12f_1 : Rule :=
  ⟨["实施《中华人民共和国村民委员会组织法》"], none, some "结合本省实际"⟩
theorem rule_338b9f9fd12f_1 (e : Review) :
    linked check_338b9f9fd12f_1 e = true ↔ e.sameVersion = true ∧ check_338b9f9fd12f_1.goals ≠ [] ∧
      (∀ g ∈ check_338b9f9fd12f_1.goals, e.supported g = true) ∧
      (∀ s, check_338b9f9fd12f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_338b9f9fd12f_1.background = some s → e.identified s = true) :=
  linked_iff check_338b9f9fd12f_1 e
set_option maxRecDepth 4096 in
example : tests check_338b9f9fd12f_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第一条（节选）　为了实施《中华人民共和国水法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_69744c08ff10_1 : Rule :=
  ⟨["实施《中华人民共和国水法》"], none, some "结合本省实际"⟩
theorem rule_69744c08ff10_1 (e : Review) :
    linked check_69744c08ff10_1 e = true ↔ e.sameVersion = true ∧ check_69744c08ff10_1.goals ≠ [] ∧
      (∀ g ∈ check_69744c08ff10_1.goals, e.supported g = true) ∧
      (∀ s, check_69744c08ff10_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_69744c08ff10_1.background = some s → e.identified s = true) :=
  linked_iff check_69744c08ff10_1 e
set_option maxRecDepth 4096 in
example : tests check_69744c08ff10_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第一条（节选）　为了发展慈善事业，弘扬慈善文化，规范慈善活动，保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益，促进社会进步，共享发展成果，根据《中华人民共和国慈善法》（以下简称慈善法）等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_df51939f6279_1 : Rule :=
  ⟨["发展慈善事业", "弘扬慈善文化", "规范慈善活动", "保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益", "促进社会进步", "共享发展成果"], some "根据《中华人民共和国慈善法》（以下简称慈善法）等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_df51939f6279_1 (e : Review) :
    linked check_df51939f6279_1 e = true ↔ e.sameVersion = true ∧ check_df51939f6279_1.goals ≠ [] ∧
      (∀ g ∈ check_df51939f6279_1.goals, e.supported g = true) ∧
      (∀ s, check_df51939f6279_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_df51939f6279_1.background = some s → e.identified s = true) :=
  linked_iff check_df51939f6279_1 e
set_option maxRecDepth 4096 in
example : tests check_df51939f6279_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第一条（节选）　为了预防和抗御干旱，保障城乡生活、生产和生态用水安全，减轻旱灾影响和损失，根据《中华人民共和国水法》等法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a6530fa5b52f_1 : Rule :=
  ⟨["预防和抗御干旱", "保障城乡生活、生产和生态用水安全", "减轻旱灾影响和损失"], some "根据《中华人民共和国水法》等法律、法规", some "结合本省实际"⟩
theorem rule_a6530fa5b52f_1 (e : Review) :
    linked check_a6530fa5b52f_1 e = true ↔ e.sameVersion = true ∧ check_a6530fa5b52f_1.goals ≠ [] ∧
      (∀ g ∈ check_a6530fa5b52f_1.goals, e.supported g = true) ∧
      (∀ s, check_a6530fa5b52f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a6530fa5b52f_1.background = some s → e.identified s = true) :=
  linked_iff check_a6530fa5b52f_1 e
set_option maxRecDepth 4096 in
example : tests check_a6530fa5b52f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第一条（节选）　为了加强抚仙湖保护，防治水污染，保护和改善流域生态环境，保障生态安全，促进生态文明建设和经济社会高质量发展，牢固树立和践行绿水青山就是金山银山的理念，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_825220ef7a38_1 : Rule :=
  ⟨["加强抚仙湖保护", "防治水污染", "保护和改善流域生态环境", "保障生态安全", "促进生态文明建设和经济社会高质量发展", "牢固树立和践行绿水青山就是金山银山的理念", "实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、行政法规", some "结合实际"⟩
theorem rule_825220ef7a38_1 (e : Review) :
    linked check_825220ef7a38_1 e = true ↔ e.sameVersion = true ∧ check_825220ef7a38_1.goals ≠ [] ∧
      (∀ g ∈ check_825220ef7a38_1.goals, e.supported g = true) ∧
      (∀ s, check_825220ef7a38_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_825220ef7a38_1.background = some s → e.identified s = true) :=
  linked_iff check_825220ef7a38_1 e
set_option maxRecDepth 4096 in
example : tests check_825220ef7a38_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第一条（节选）　为了加强星云湖保护，防治水污染，保护和改善流域生态环境，保障生态安全，促进生态文明建设和经济社会高质量发展，牢固树立和践行绿水青山就是金山银山的理念，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国湿地保护法》等法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ca9129c41251_1 : Rule :=
  ⟨["加强星云湖保护", "防治水污染", "保护和改善流域生态环境", "保障生态安全", "促进生态文明建设和经济社会高质量发展", "牢固树立和践行绿水青山就是金山银山的理念", "实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国湿地保护法》等法律、行政法规", some "结合实际"⟩
theorem rule_ca9129c41251_1 (e : Review) :
    linked check_ca9129c41251_1 e = true ↔ e.sameVersion = true ∧ check_ca9129c41251_1.goals ≠ [] ∧
      (∀ g ∈ check_ca9129c41251_1.goals, e.supported g = true) ∧
      (∀ s, check_ca9129c41251_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ca9129c41251_1.background = some s → e.identified s = true) :=
  linked_iff check_ca9129c41251_1 e
set_option maxRecDepth 4096 in
example : tests check_ca9129c41251_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第一条（节选）　为了加强杞麓湖保护，防治水污染，保护和改善流域生态环境，保障生态安全，促进生态文明建设和经济社会高质量发展，牢固树立和践行绿水青山就是金山银山的理念，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国湿地保护法》等法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3987c82b6028_1 : Rule :=
  ⟨["加强杞麓湖保护", "防治水污染", "保护和改善流域生态环境", "保障生态安全", "促进生态文明建设和经济社会高质量发展", "牢固树立和践行绿水青山就是金山银山的理念", "实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国湿地保护法》等法律、行政法规", some "结合实际"⟩
theorem rule_3987c82b6028_1 (e : Review) :
    linked check_3987c82b6028_1 e = true ↔ e.sameVersion = true ∧ check_3987c82b6028_1.goals ≠ [] ∧
      (∀ g ∈ check_3987c82b6028_1.goals, e.supported g = true) ∧
      (∀ s, check_3987c82b6028_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3987c82b6028_1.background = some s → e.identified s = true) :=
  linked_iff check_3987c82b6028_1 e
set_option maxRecDepth 4096 in
example : tests check_3987c82b6028_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，规范丧葬行为，根据国务院发布的《殡葬管理条例》，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4491ad461c80_1 : Rule :=
  ⟨["加强殡葬管理", "推进殡葬改革", "规范丧葬行为"], some "根据国务院发布的《殡葬管理条例》", some "结合本省实际"⟩
theorem rule_4491ad461c80_1 (e : Review) :
    linked check_4491ad461c80_1 e = true ↔ e.sameVersion = true ∧ check_4491ad461c80_1.goals ≠ [] ∧
      (∀ g ∈ check_4491ad461c80_1.goals, e.supported g = true) ∧
      (∀ s, check_4491ad461c80_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4491ad461c80_1.background = some s → e.identified s = true) :=
  linked_iff check_4491ad461c80_1 e
set_option maxRecDepth 4096 in
example : tests check_4491ad461c80_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第一条（节选）　为保障母亲和婴儿健康、提高出生人口素质，根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》）和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_edad8907ec2f_1 : Rule :=
  ⟨["保障母亲和婴儿健康、提高出生人口素质"], some "根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》）和有关法律、法规", some "结合本省实际"⟩
theorem rule_edad8907ec2f_1 (e : Review) :
    linked check_edad8907ec2f_1 e = true ↔ e.sameVersion = true ∧ check_edad8907ec2f_1.goals ≠ [] ∧
      (∀ g ∈ check_edad8907ec2f_1.goals, e.supported g = true) ∧
      (∀ s, check_edad8907ec2f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_edad8907ec2f_1.background = some s → e.identified s = true) :=
  linked_iff check_edad8907ec2f_1 e
set_option maxRecDepth 4096 in
example : tests check_edad8907ec2f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第一条（节选）　为了加强泸沽湖保护，防治水污染，保护和改善流域生态环境，保障生态安全，促进生态文明建设和经济社会高质量发展，牢固树立和践行绿水青山就是金山银山的理念，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《中华人民共和国湿地保护法》、国务院《风景名胜区条例》等法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_73344a18beca_1 : Rule :=
  ⟨["加强泸沽湖保护", "防治水污染", "保护和改善流域生态环境", "保障生态安全", "促进生态文明建设和经济社会高质量发展", "牢固树立和践行绿水青山就是金山银山的理念", "实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《中华人民共和国湿地保护法》、国务院《风景名胜区条例》等法律、行政法规", some "结合实际"⟩
theorem rule_73344a18beca_1 (e : Review) :
    linked check_73344a18beca_1 e = true ↔ e.sameVersion = true ∧ check_73344a18beca_1.goals ≠ [] ∧
      (∀ g ∈ check_73344a18beca_1.goals, e.supported g = true) ∧
      (∀ s, check_73344a18beca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_73344a18beca_1.background = some s → e.identified s = true) :=
  linked_iff check_73344a18beca_1 e
set_option maxRecDepth 4096 in
example : tests check_73344a18beca_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第一条（节选）　为了加强滇池保护，防治水污染，保护和改善流域生态环境，保障生态安全，促进生态文明建设和经济社会高质量发展，牢固树立和践行绿水青山就是金山银山的理念，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《中华人民共和国湿地保护法》等法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d6c95ee6fdca_1 : Rule :=
  ⟨["加强滇池保护", "防治水污染", "保护和改善流域生态环境", "保障生态安全", "促进生态文明建设和经济社会高质量发展", "牢固树立和践行绿水青山就是金山银山的理念", "实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《中华人民共和国湿地保护法》等法律、行政法规", some "结合实际"⟩
theorem rule_d6c95ee6fdca_1 (e : Review) :
    linked check_d6c95ee6fdca_1 e = true ↔ e.sameVersion = true ∧ check_d6c95ee6fdca_1.goals ≠ [] ∧
      (∀ g ∈ check_d6c95ee6fdca_1.goals, e.supported g = true) ∧
      (∀ s, check_d6c95ee6fdca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d6c95ee6fdca_1.background = some s → e.identified s = true) :=
  linked_iff check_d6c95ee6fdca_1 e
set_option maxRecDepth 4096 in
example : tests check_d6c95ee6fdca_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第一条（节选）　为了加强程海保护，防治水污染，保护和改善流域生态环境，保障生态安全，促进生态文明建设和经济社会高质量发展，牢固树立和践行绿水青山就是金山银山的理念，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《中华人民共和国湿地保护法》等法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_aa0082819e1f_1 : Rule :=
  ⟨["加强程海保护", "防治水污染", "保护和改善流域生态环境", "保障生态安全", "促进生态文明建设和经济社会高质量发展", "牢固树立和践行绿水青山就是金山银山的理念", "实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《中华人民共和国湿地保护法》等法律、行政法规", some "结合实际"⟩
theorem rule_aa0082819e1f_1 (e : Review) :
    linked check_aa0082819e1f_1 e = true ↔ e.sameVersion = true ∧ check_aa0082819e1f_1.goals ≠ [] ∧
      (∀ g ∈ check_aa0082819e1f_1.goals, e.supported g = true) ∧
      (∀ s, check_aa0082819e1f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aa0082819e1f_1.background = some s → e.identified s = true) :=
  linked_iff check_aa0082819e1f_1 e
set_option maxRecDepth 4096 in
example : tests check_aa0082819e1f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第一条（节选）　为了加强统计管理，保障统计资料的准确性、及时性和严肃性，为国民经济和社会发展提供科学决策依据，根据《中华人民共和国统计法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_db7f0d5d78cf_1 : Rule :=
  ⟨["加强统计管理", "保障统计资料的准确性、及时性和严肃性", "为国民经济和社会发展提供科学决策依据"], some "根据《中华人民共和国统计法》和有关法律、法规", some "结合本省实际"⟩
theorem rule_db7f0d5d78cf_1 (e : Review) :
    linked check_db7f0d5d78cf_1 e = true ↔ e.sameVersion = true ∧ check_db7f0d5d78cf_1.goals ≠ [] ∧
      (∀ g ∈ check_db7f0d5d78cf_1.goals, e.supported g = true) ∧
      (∀ s, check_db7f0d5d78cf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_db7f0d5d78cf_1.background = some s → e.identified s = true) :=
  linked_iff check_db7f0d5d78cf_1 e
set_option maxRecDepth 4096 in
example : tests check_db7f0d5d78cf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第一条（节选）　为规范行政事业性收费行为，加强对行政事业性收费的监督管理，制止非法收费，维护国家利益，保护公民、法人和其它组织的合法权益，根据国家有关法律、法规规定，结合云南实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fc47210bdaa4_1 : Rule :=
  ⟨["规范行政事业性收费行为", "加强对行政事业性收费的监督管理", "制止非法收费", "维护国家利益", "保护公民、法人和其它组织的合法权益"], some "根据国家有关法律、法规规定", some "结合云南实际"⟩
theorem rule_fc47210bdaa4_1 (e : Review) :
    linked check_fc47210bdaa4_1 e = true ↔ e.sameVersion = true ∧ check_fc47210bdaa4_1.goals ≠ [] ∧
      (∀ g ∈ check_fc47210bdaa4_1.goals, e.supported g = true) ∧
      (∀ s, check_fc47210bdaa4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fc47210bdaa4_1.background = some s → e.identified s = true) :=
  linked_iff check_fc47210bdaa4_1 e
set_option maxRecDepth 4096 in
example : tests check_fc47210bdaa4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第一条（节选）　为了加强阳宗海保护，防治水污染，保护和改善流域生态环境，保障生态安全，促进生态文明建设和经济社会高质量发展，牢固树立和践行绿水青山就是金山银山的理念，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a6c1c93fcfac_1 : Rule :=
  ⟨["加强阳宗海保护", "防治水污染", "保护和改善流域生态环境", "保障生态安全", "促进生态文明建设和经济社会高质量发展", "牢固树立和践行绿水青山就是金山银山的理念", "实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、行政法规", some "结合实际"⟩
theorem rule_a6c1c93fcfac_1 (e : Review) :
    linked check_a6c1c93fcfac_1 e = true ↔ e.sameVersion = true ∧ check_a6c1c93fcfac_1.goals ≠ [] ∧
      (∀ g ∈ check_a6c1c93fcfac_1.goals, e.supported g = true) ∧
      (∀ s, check_a6c1c93fcfac_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a6c1c93fcfac_1.background = some s → e.identified s = true) :=
  linked_iff check_a6c1c93fcfac_1 e
set_option maxRecDepth 4096 in
example : tests check_a6c1c93fcfac_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
