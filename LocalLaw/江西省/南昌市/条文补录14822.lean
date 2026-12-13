import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第一条（节选）　为了优化投资环境，保障投资者和企业的合法权益，促进经济和社会全面发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f9422a839238_1 : Rule :=
  ⟨["优化投资环境", "保障投资者和企业的合法权益", "促进经济和社会全面发展"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_f9422a839238_1 (e : Review) :
    linked check_f9422a839238_1 e = true ↔ e.sameVersion = true ∧ check_f9422a839238_1.goals ≠ [] ∧
      (∀ g ∈ check_f9422a839238_1.goals, e.supported g = true) ∧
      (∀ s, check_f9422a839238_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9422a839238_1.background = some s → e.identified s = true) :=
  linked_iff check_f9422a839238_1 e
set_option maxRecDepth 4096 in
example : tests check_f9422a839238_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第一条（节选）　为了加强城市公共汽车电车（以下简称公共汽车电车）客运管理，维护公共汽车电车客运秩序，保障乘客和经营者的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_abe2e8cb0423_1 : Rule :=
  ⟨["加强城市公共汽车电车（以下简称公共汽车电车）客运管理", "维护公共汽车电车客运秩序", "保障乘客和经营者的合法权益"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_abe2e8cb0423_1 (e : Review) :
    linked check_abe2e8cb0423_1 e = true ↔ e.sameVersion = true ∧ check_abe2e8cb0423_1.goals ≠ [] ∧
      (∀ g ∈ check_abe2e8cb0423_1.goals, e.supported g = true) ∧
      (∀ s, check_abe2e8cb0423_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_abe2e8cb0423_1.background = some s → e.identified s = true) :=
  linked_iff check_abe2e8cb0423_1 e
set_option maxRecDepth 4096 in
example : tests check_abe2e8cb0423_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第一条（节选）　为了加强本市城市出租汽车的管理，维护正常的营运秩序和交通秩序，保障乘客、承租人、经营者及出租汽车驾驶员的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0f9b0e745a36_1 : Rule :=
  ⟨["加强本市城市出租汽车的管理", "维护正常的营运秩序和交通秩序", "保障乘客、承租人、经营者及出租汽车驾驶员的合法权益"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_0f9b0e745a36_1 (e : Review) :
    linked check_0f9b0e745a36_1 e = true ↔ e.sameVersion = true ∧ check_0f9b0e745a36_1.goals ≠ [] ∧
      (∀ g ∈ check_0f9b0e745a36_1.goals, e.supported g = true) ∧
      (∀ s, check_0f9b0e745a36_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0f9b0e745a36_1.background = some s → e.identified s = true) :=
  linked_iff check_0f9b0e745a36_1 e
set_option maxRecDepth 4096 in
example : tests check_0f9b0e745a36_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第一条（节选）　为预防和治理城市水土流失，保护城市水土资源，改善生态环境，促进经济和社会可持续发展，根据《中华人民共和国水土保持法》《中华人民共和国水土保持法实施条例》《江西省实施〈中华人民共和国水土保持法〉办法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_57e9a59c4355_1 : Rule :=
  ⟨["预防和治理城市水土流失", "保护城市水土资源", "改善生态环境", "促进经济和社会可持续发展"], some "根据《中华人民共和国水土保持法》《中华人民共和国水土保持法实施条例》《江西省实施〈中华人民共和国水土保持法〉办法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_57e9a59c4355_1 (e : Review) :
    linked check_57e9a59c4355_1 e = true ↔ e.sameVersion = true ∧ check_57e9a59c4355_1.goals ≠ [] ∧
      (∀ g ∈ check_57e9a59c4355_1.goals, e.supported g = true) ∧
      (∀ s, check_57e9a59c4355_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_57e9a59c4355_1.background = some s → e.identified s = true) :=
  linked_iff check_57e9a59c4355_1 e
set_option maxRecDepth 4096 in
example : tests check_57e9a59c4355_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第一条（节选）　为了发展城市绿化事业，改善城市生活环境和生态环境，增进人民身心健康，促进城市现代化建设，根据《中华人民共和国城乡规划法》和国务院《城市绿化条例》及其他有关法律、法规的规定，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_a6ecceefda9d_1 : Rule :=
  ⟨["发展城市绿化事业", "改善城市生活环境和生态环境", "增进人民身心健康", "促进城市现代化建设"], some "根据《中华人民共和国城乡规划法》和国务院《城市绿化条例》及其他有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_a6ecceefda9d_1 (e : Review) :
    linked check_a6ecceefda9d_1 e = true ↔ e.sameVersion = true ∧ check_a6ecceefda9d_1.goals ≠ [] ∧
      (∀ g ∈ check_a6ecceefda9d_1.goals, e.supported g = true) ∧
      (∀ s, check_a6ecceefda9d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a6ecceefda9d_1.background = some s → e.identified s = true) :=
  linked_iff check_a6ecceefda9d_1 e
set_option maxRecDepth 4096 in
example : tests check_a6ecceefda9d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第一条（节选）　为了加强森林公园管理，保护和合理利用森林资源，发展森林旅游，改善生态环境，根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_edc15a268f3c_1 : Rule :=
  ⟨["加强森林公园管理", "保护和合理利用森林资源", "发展森林旅游", "改善生态环境"], some "根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》和其他有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_edc15a268f3c_1 (e : Review) :
    linked check_edc15a268f3c_1 e = true ↔ e.sameVersion = true ∧ check_edc15a268f3c_1.goals ≠ [] ∧
      (∀ g ∈ check_edc15a268f3c_1.goals, e.supported g = true) ∧
      (∀ s, check_edc15a268f3c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_edc15a268f3c_1.background = some s → e.identified s = true) :=
  linked_iff check_edc15a268f3c_1 e
set_option maxRecDepth 4096 in
example : tests check_edc15a268f3c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，保护土地资源和环境，促进社会主义精神文明建设，根据国务院《殡葬管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0929beb286f5_1 : Rule :=
  ⟨["加强殡葬管理", "推进殡葬改革", "保护土地资源和环境", "促进社会主义精神文明建设"], some "根据国务院《殡葬管理条例》和其他有关法律、法规", some "结合本市实际"⟩
theorem rule_0929beb286f5_1 (e : Review) :
    linked check_0929beb286f5_1 e = true ↔ e.sameVersion = true ∧ check_0929beb286f5_1.goals ≠ [] ∧
      (∀ g ∈ check_0929beb286f5_1.goals, e.supported g = true) ∧
      (∀ s, check_0929beb286f5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0929beb286f5_1.background = some s → e.identified s = true) :=
  linked_iff check_0929beb286f5_1 e
set_option maxRecDepth 4096 in
example : tests check_0929beb286f5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第一条（节选）　为加强对滕王阁名胜区的保护，促进旅游事业发展，根据国家有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_93f65d7999e0_1 : Rule :=
  ⟨["加强对滕王阁名胜区的保护", "促进旅游事业发展"], some "根据国家有关法律、法规", some "结合本市实际"⟩
theorem rule_93f65d7999e0_1 (e : Review) :
    linked check_93f65d7999e0_1 e = true ↔ e.sameVersion = true ∧ check_93f65d7999e0_1.goals ≠ [] ∧
      (∀ g ∈ check_93f65d7999e0_1.goals, e.supported g = true) ∧
      (∀ s, check_93f65d7999e0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_93f65d7999e0_1.background = some s → e.identified s = true) :=
  linked_iff check_93f65d7999e0_1 e
set_option maxRecDepth 4096 in
example : tests check_93f65d7999e0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第一条（节选）　为了弘扬社会正气，鼓励见义勇为行为，保障见义勇为人员的合法权益，促进社会主义精神文明建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9d688e19a9fb_1 : Rule :=
  ⟨["弘扬社会正气", "鼓励见义勇为行为", "保障见义勇为人员的合法权益", "促进社会主义精神文明建设"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_9d688e19a9fb_1 (e : Review) :
    linked check_9d688e19a9fb_1 e = true ↔ e.sameVersion = true ∧ check_9d688e19a9fb_1.goals ≠ [] ∧
      (∀ g ∈ check_9d688e19a9fb_1.goals, e.supported g = true) ∧
      (∀ s, check_9d688e19a9fb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9d688e19a9fb_1.background = some s → e.identified s = true) :=
  linked_iff check_9d688e19a9fb_1 e
set_option maxRecDepth 4096 in
example : tests check_9d688e19a9fb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第一条（节选）　为规范南昌经济技术开发区（以下简称开发区）的管理，保障开发区健康有序可持续发展，发挥开发区对本市经济发展的促进作用，根据国家有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7a9ee90f8115_1 : Rule :=
  ⟨["规范南昌经济技术开发区（以下简称开发区）的管理", "保障开发区健康有序可持续发展", "发挥开发区对本市经济发展的促进作用"], some "根据国家有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_7a9ee90f8115_1 (e : Review) :
    linked check_7a9ee90f8115_1 e = true ↔ e.sameVersion = true ∧ check_7a9ee90f8115_1.goals ≠ [] ∧
      (∀ g ∈ check_7a9ee90f8115_1.goals, e.supported g = true) ∧
      (∀ s, check_7a9ee90f8115_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7a9ee90f8115_1.background = some s → e.identified s = true) :=
  linked_iff check_7a9ee90f8115_1 e
set_option maxRecDepth 4096 in
example : tests check_7a9ee90f8115_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第一条（节选）　为了促进和保障南昌高新技术产业开发区（以下简称高新区）的建设和可持续发展，为高新技术企业提供优质高效服务和良好的法治环境，根据法律、法规的有关规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_047e107cf487_1 : Rule :=
  ⟨["促进和保障南昌高新技术产业开发区（以下简称高新区）的建设和可持续发展", "为高新技术企业提供优质高效服务和良好的法治环境"], some "根据法律、法规的有关规定", some "结合本市实际"⟩
theorem rule_047e107cf487_1 (e : Review) :
    linked check_047e107cf487_1 e = true ↔ e.sameVersion = true ∧ check_047e107cf487_1.goals ≠ [] ∧
      (∀ g ∈ check_047e107cf487_1.goals, e.supported g = true) ∧
      (∀ s, check_047e107cf487_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_047e107cf487_1.background = some s → e.identified s = true) :=
  linked_iff check_047e107cf487_1 e
set_option maxRecDepth 4096 in
example : tests check_047e107cf487_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
