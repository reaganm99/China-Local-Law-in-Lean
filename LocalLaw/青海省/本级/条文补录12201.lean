import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第一条（节选）　为了保障和规范省人民代表大会常务委员会（以下简称常务委员会）依法行使职权，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》及其他有关法律规定，结合常务委员会工作实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_07c7abefa00e_1 : Rule :=
  ⟨["保障和规范省人民代表大会常务委员会（以下简称常务委员会）依法行使职权"], some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》及其他有关法律规定", some "结合常务委员会工作实际"⟩
theorem rule_07c7abefa00e_1 (e : Review) :
    linked check_07c7abefa00e_1 e = true ↔ e.sameVersion = true ∧ check_07c7abefa00e_1.goals ≠ [] ∧
      (∀ g ∈ check_07c7abefa00e_1.goals, e.supported g = true) ∧
      (∀ s, check_07c7abefa00e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_07c7abefa00e_1.background = some s → e.identified s = true) :=
  linked_iff check_07c7abefa00e_1 e
set_option maxRecDepth 4096 in
example : tests check_07c7abefa00e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286165af2081
原文节选
第一条（节选）　为了加强省人民代表大会常务委员会（以下简称常委会）自身建设，使常委会组成人员依法履行职责，根据宪法、法律的有关规定，结合常委会的工作实际，制定本守则。
制定目的与依据及本地背景核对
-/
def check_d11d357d96b4_1 : Rule :=
  ⟨["加强省人民代表大会常务委员会（以下简称常委会）自身建设", "使常委会组成人员依法履行职责"], some "根据宪法、法律的有关规定", some "结合常委会的工作实际"⟩
theorem rule_d11d357d96b4_1 (e : Review) :
    linked check_d11d357d96b4_1 e = true ↔ e.sameVersion = true ∧ check_d11d357d96b4_1.goals ≠ [] ∧
      (∀ g ∈ check_d11d357d96b4_1.goals, e.supported g = true) ∧
      (∀ s, check_d11d357d96b4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d11d357d96b4_1.background = some s → e.identified s = true) :=
  linked_iff check_d11d357d96b4_1 e
set_option maxRecDepth 4096 in
example : tests check_d11d357d96b4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第一条（节选）　为进一步加强省人民代表大会常务委员会（以下简称常委会）自身建设，规范常委会组成人员的履职行为，充分发挥常委会组成人员的作用，根据《青海省人民代表大会常务委员会议事规则》《青海省人民代表大会常务委员会组成人员守则》和《中共中央关于加强和改进人大代表、政协委员有关工作的通知》（中发〔2016〕3号）的规定及精神，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_9617f1cc44be_1 : Rule :=
  ⟨["进一步加强省人民代表大会常务委员会（以下简称常委会）自身建设", "规范常委会组成人员的履职行为", "充分发挥常委会组成人员的作用"], some "根据《青海省人民代表大会常务委员会议事规则》《青海省人民代表大会常务委员会组成人员守则》和《中共中央关于加强和改进人大代表、政协委员有关工作的通知》（中发〔2016〕3号）的规定及精神", some "结合本省实际"⟩
theorem rule_9617f1cc44be_1 (e : Review) :
    linked check_9617f1cc44be_1 e = true ↔ e.sameVersion = true ∧ check_9617f1cc44be_1.goals ≠ [] ∧
      (∀ g ∈ check_9617f1cc44be_1.goals, e.supported g = true) ∧
      (∀ s, check_9617f1cc44be_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9617f1cc44be_1.background = some s → e.identified s = true) :=
  linked_iff check_9617f1cc44be_1 e
set_option maxRecDepth 4096 in
example : tests check_9617f1cc44be_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第一条（节选）　为了实施《中华人民共和国产品质量法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_21f017c20b8f_1 : Rule :=
  ⟨["实施《中华人民共和国产品质量法》"], none, some "结合本省实际"⟩
theorem rule_21f017c20b8f_1 (e : Review) :
    linked check_21f017c20b8f_1 e = true ↔ e.sameVersion = true ∧ check_21f017c20b8f_1.goals ≠ [] ∧
      (∀ g ∈ check_21f017c20b8f_1.goals, e.supported g = true) ∧
      (∀ s, check_21f017c20b8f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_21f017c20b8f_1.background = some s → e.identified s = true) :=
  linked_iff check_21f017c20b8f_1 e
set_option maxRecDepth 4096 in
example : tests check_21f017c20b8f_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第一条（节选）　为了保证本省地方各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法），结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_934efe060df5_1 : Rule :=
  ⟨["保证本省地方各级人民代表大会代表依法行使代表职权", "履行代表义务", "发挥代表作用"], some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）", some "结合本省实际"⟩
theorem rule_934efe060df5_1 (e : Review) :
    linked check_934efe060df5_1 e = true ↔ e.sameVersion = true ∧ check_934efe060df5_1.goals ≠ [] ∧
      (∀ g ∈ check_934efe060df5_1.goals, e.supported g = true) ∧
      (∀ s, check_934efe060df5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_934efe060df5_1.background = some s → e.identified s = true) :=
  linked_iff check_934efe060df5_1 e
set_option maxRecDepth 4096 in
example : tests check_934efe060df5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第一条（节选）　为了实施《中华人民共和国农村土地承包法》（以下简称农村土地承包法），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_3f743455ffc4_1 : Rule :=
  ⟨["实施《中华人民共和国农村土地承包法》（以下简称农村土地承包法）"], none, some "结合本省实际"⟩
theorem rule_3f743455ffc4_1 (e : Review) :
    linked check_3f743455ffc4_1 e = true ↔ e.sameVersion = true ∧ check_3f743455ffc4_1.goals ≠ [] ∧
      (∀ g ∈ check_3f743455ffc4_1.goals, e.supported g = true) ∧
      (∀ s, check_3f743455ffc4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3f743455ffc4_1.background = some s → e.identified s = true) :=
  linked_iff check_3f743455ffc4_1 e
set_option maxRecDepth 4096 in
example : tests check_3f743455ffc4_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第一条（节选）　为了实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）,保障和规范各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权,结合本省实际,制定本办法。
制定目的与本地前提核对
-/
def check_29cdf146ee94_1 : Rule :=
  ⟨["实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）", "保障和规范各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权"], none, some "结合本省实际"⟩
theorem rule_29cdf146ee94_1 (e : Review) :
    linked check_29cdf146ee94_1 e = true ↔ e.sameVersion = true ∧ check_29cdf146ee94_1.goals ≠ [] ∧
      (∀ g ∈ check_29cdf146ee94_1.goals, e.supported g = true) ∧
      (∀ s, check_29cdf146ee94_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_29cdf146ee94_1.background = some s → e.identified s = true) :=
  linked_iff check_29cdf146ee94_1 e
set_option maxRecDepth 4096 in
example : tests check_29cdf146ee94_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第一条（节选）　为了实施《中华人民共和国城乡规划法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_06da40a84176_1 : Rule :=
  ⟨["实施《中华人民共和国城乡规划法》"], none, some "结合本省实际"⟩
theorem rule_06da40a84176_1 (e : Review) :
    linked check_06da40a84176_1 e = true ↔ e.sameVersion = true ∧ check_06da40a84176_1.goals ≠ [] ∧
      (∀ g ∈ check_06da40a84176_1.goals, e.supported g = true) ∧
      (∀ s, check_06da40a84176_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_06da40a84176_1.background = some s → e.identified s = true) :=
  linked_iff check_06da40a84176_1 e
set_option maxRecDepth 4096 in
example : tests check_06da40a84176_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第一条（节选）　为加强我省居民委员会的建设，根据《中华人民共和国城市居民委员会组织法》第二十二条的规定，结合我省实际情况，制定本办法。
制定目的与依据及本地背景核对
-/
def check_2e3d8934cd13_1 : Rule :=
  ⟨["加强我省居民委员会的建设"], some "根据《中华人民共和国城市居民委员会组织法》第二十二条的规定", some "结合我省实际情况"⟩
theorem rule_2e3d8934cd13_1 (e : Review) :
    linked check_2e3d8934cd13_1 e = true ↔ e.sameVersion = true ∧ check_2e3d8934cd13_1.goals ≠ [] ∧
      (∀ g ∈ check_2e3d8934cd13_1.goals, e.supported g = true) ∧
      (∀ s, check_2e3d8934cd13_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2e3d8934cd13_1.background = some s → e.identified s = true) :=
  linked_iff check_2e3d8934cd13_1 e
set_option maxRecDepth 4096 in
example : tests check_2e3d8934cd13_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第一条（节选）　为了实施《中华人民共和国妇女权益保障法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_dfad5a081c20_1 : Rule :=
  ⟨["实施《中华人民共和国妇女权益保障法》"], none, some "结合本省实际"⟩
theorem rule_dfad5a081c20_1 (e : Review) :
    linked check_dfad5a081c20_1 e = true ↔ e.sameVersion = true ∧ check_dfad5a081c20_1.goals ≠ [] ∧
      (∀ g ∈ check_dfad5a081c20_1.goals, e.supported g = true) ∧
      (∀ s, check_dfad5a081c20_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dfad5a081c20_1.background = some s → e.identified s = true) :=
  linked_iff check_dfad5a081c20_1 e
set_option maxRecDepth 4096 in
example : tests check_dfad5a081c20_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第一条（节选）　为了实施《中华人民共和国工会法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_caa763980188_1 : Rule :=
  ⟨["实施《中华人民共和国工会法》"], none, some "结合本省实际"⟩
theorem rule_caa763980188_1 (e : Review) :
    linked check_caa763980188_1 e = true ↔ e.sameVersion = true ∧ check_caa763980188_1.goals ≠ [] ∧
      (∀ g ∈ check_caa763980188_1.goals, e.supported g = true) ∧
      (∀ s, check_caa763980188_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_caa763980188_1.background = some s → e.identified s = true) :=
  linked_iff check_caa763980188_1 e
set_option maxRecDepth 4096 in
example : tests check_caa763980188_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第一条（节选）　为了实施《中华人民共和国水法》（以下简称水法），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_df3cae04d503_1 : Rule :=
  ⟨["实施《中华人民共和国水法》（以下简称水法）"], none, some "结合本省实际"⟩
theorem rule_df3cae04d503_1 (e : Review) :
    linked check_df3cae04d503_1 e = true ↔ e.sameVersion = true ∧ check_df3cae04d503_1.goals ≠ [] ∧
      (∀ g ∈ check_df3cae04d503_1.goals, e.supported g = true) ∧
      (∀ s, check_df3cae04d503_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_df3cae04d503_1.background = some s → e.identified s = true) :=
  linked_iff check_df3cae04d503_1 e
set_option maxRecDepth 4096 in
example : tests check_df3cae04d503_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第一条（节选）　为了实施《中华人民共和国节约能源法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_c7cf16e358ea_1 : Rule :=
  ⟨["实施《中华人民共和国节约能源法》"], none, some "结合本省实际"⟩
theorem rule_c7cf16e358ea_1 (e : Review) :
    linked check_c7cf16e358ea_1 e = true ↔ e.sameVersion = true ∧ check_c7cf16e358ea_1.goals ≠ [] ∧
      (∀ g ∈ check_c7cf16e358ea_1.goals, e.supported g = true) ∧
      (∀ s, check_c7cf16e358ea_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c7cf16e358ea_1.background = some s → e.identified s = true) :=
  linked_iff check_c7cf16e358ea_1 e
set_option maxRecDepth 4096 in
example : tests check_c7cf16e358ea_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第一条（节选）　为了实施《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_066e86fbdc3a_1 : Rule :=
  ⟨["实施《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》"], none, some "结合本省实际"⟩
theorem rule_066e86fbdc3a_1 (e : Review) :
    linked check_066e86fbdc3a_1 e = true ↔ e.sameVersion = true ∧ check_066e86fbdc3a_1.goals ≠ [] ∧
      (∀ g ∈ check_066e86fbdc3a_1.goals, e.supported g = true) ∧
      (∀ s, check_066e86fbdc3a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_066e86fbdc3a_1.background = some s → e.identified s = true) :=
  linked_iff check_066e86fbdc3a_1 e
set_option maxRecDepth 4096 in
example : tests check_066e86fbdc3a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第一条（节选）　为了加强法制宣传教育，贯彻实施依法治国方略，树立公民的法律意识和法治观念，根据宪法和有关法律法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f407cb3cd8e6_1 : Rule :=
  ⟨["加强法制宣传教育", "贯彻实施依法治国方略", "树立公民的法律意识和法治观念"], some "根据宪法和有关法律法规", some "结合本省实际"⟩
theorem rule_f407cb3cd8e6_1 (e : Review) :
    linked check_f407cb3cd8e6_1 e = true ↔ e.sameVersion = true ∧ check_f407cb3cd8e6_1.goals ≠ [] ∧
      (∀ g ∈ check_f407cb3cd8e6_1.goals, e.supported g = true) ∧
      (∀ s, check_f407cb3cd8e6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f407cb3cd8e6_1.background = some s → e.identified s = true) :=
  linked_iff check_f407cb3cd8e6_1 e
set_option maxRecDepth 4096 in
example : tests check_f407cb3cd8e6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第一条（节选）　为了加强和规范社会科学普及工作，培育和践行社会主义核心价值观，提高公民的社会科学文化素质，提升全省文化软实力，打造青海精神高地，根据宪法及有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5d4de8d3b67a_1 : Rule :=
  ⟨["加强和规范社会科学普及工作", "培育和践行社会主义核心价值观", "提高公民的社会科学文化素质", "提升全省文化软实力", "打造青海精神高地"], some "根据宪法及有关法律、行政法规", some "结合本省实际"⟩
theorem rule_5d4de8d3b67a_1 (e : Review) :
    linked check_5d4de8d3b67a_1 e = true ↔ e.sameVersion = true ∧ check_5d4de8d3b67a_1.goals ≠ [] ∧
      (∀ g ∈ check_5d4de8d3b67a_1.goals, e.supported g = true) ∧
      (∀ s, check_5d4de8d3b67a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5d4de8d3b67a_1.background = some s → e.identified s = true) :=
  linked_iff check_5d4de8d3b67a_1 e
set_option maxRecDepth 4096 in
example : tests check_5d4de8d3b67a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
