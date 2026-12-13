import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第一条（节选）　为了做好省人民代表大会常务委员会（以下简称省人大常委会）的人事任免工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等法律的规定，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_ca15c11ff6fa_1 : Rule :=
  ⟨["做好省人民代表大会常务委员会（以下简称省人大常委会）的人事任免工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等法律的规定", some "结合本省实际"⟩
theorem rule_ca15c11ff6fa_1 (e : Review) :
    linked check_ca15c11ff6fa_1 e = true ↔ e.sameVersion = true ∧ check_ca15c11ff6fa_1.goals ≠ [] ∧
      (∀ g ∈ check_ca15c11ff6fa_1.goals, e.supported g = true) ∧
      (∀ s, check_ca15c11ff6fa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ca15c11ff6fa_1.background = some s → e.identified s = true) :=
  linked_iff check_ca15c11ff6fa_1 e
set_option maxRecDepth 4096 in
example : tests check_ca15c11ff6fa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第一条（节选）　为了规范省人民代表大会常务委员会（以下简称常务委员会）立法听证活动，广泛听取人民群众意见，促进立法的科学化、民主化，提高立法质量，根据《中华人民共和国立法法》的规定，制定本规则。
制定目的与明列依据核对
-/
def check_a407cbedce81_1 : Rule :=
  ⟨["规范省人民代表大会常务委员会（以下简称常务委员会）立法听证活动", "广泛听取人民群众意见", "促进立法的科学化、民主化", "提高立法质量"], some "根据《中华人民共和国立法法》的规定", none⟩
theorem rule_a407cbedce81_1 (e : Review) :
    linked check_a407cbedce81_1 e = true ↔ e.sameVersion = true ∧ check_a407cbedce81_1.goals ≠ [] ∧
      (∀ g ∈ check_a407cbedce81_1.goals, e.supported g = true) ∧
      (∀ s, check_a407cbedce81_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a407cbedce81_1.background = some s → e.identified s = true) :=
  linked_iff check_a407cbedce81_1 e
set_option maxRecDepth 4096 in
example : tests check_a407cbedce81_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《甘肃省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d6bb34de1
原文节选
第一条（节选）　为了保障和规范甘肃省人民代表大会常务委员会（以下简称常务委员会）依法行使讨论、决定本行政区域内的重大事项的职权，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和国家其他有关法律的规定，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_b167f1712d38_1 : Rule :=
  ⟨["保障和规范甘肃省人民代表大会常务委员会（以下简称常务委员会）依法行使讨论、决定本行政区域内的重大事项的职权"], some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和国家其他有关法律的规定", some "结合本省实际"⟩
theorem rule_b167f1712d38_1 (e : Review) :
    linked check_b167f1712d38_1 e = true ↔ e.sameVersion = true ∧ check_b167f1712d38_1.goals ≠ [] ∧
      (∀ g ∈ check_b167f1712d38_1.goals, e.supported g = true) ∧
      (∀ s, check_b167f1712d38_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b167f1712d38_1.background = some s → e.identified s = true) :=
  linked_iff check_b167f1712d38_1 e
set_option maxRecDepth 4096 in
example : tests check_b167f1712d38_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第一条（节选）　为了优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康、高质量发展，稳定和扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》和国务院《优化营商环境条例》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8feb23118829_1 : Rule :=
  ⟨["优化中小企业经营环境", "保障中小企业公平参与市场竞争", "维护中小企业合法权益", "支持中小企业创业创新", "促进中小企业健康、高质量发展", "稳定和扩大城乡就业", "发挥中小企业在国民经济和社会发展中的重要作用"], some "根据《中华人民共和国中小企业促进法》和国务院《优化营商环境条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_8feb23118829_1 (e : Review) :
    linked check_8feb23118829_1 e = true ↔ e.sameVersion = true ∧ check_8feb23118829_1.goals ≠ [] ∧
      (∀ g ∈ check_8feb23118829_1.goals, e.supported g = true) ∧
      (∀ s, check_8feb23118829_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8feb23118829_1.background = some s → e.identified s = true) :=
  linked_iff check_8feb23118829_1 e
set_option maxRecDepth 4096 in
example : tests check_8feb23118829_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国工会法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_78619d819541_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国工会法》"], none, some "结合本省实际"⟩
theorem rule_78619d819541_1 (e : Review) :
    linked check_78619d819541_1 e = true ↔ e.sameVersion = true ∧ check_78619d819541_1.goals ≠ [] ∧
      (∀ g ∈ check_78619d819541_1.goals, e.supported g = true) ∧
      (∀ s, check_78619d819541_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_78619d819541_1.background = some s → e.identified s = true) :=
  linked_iff check_78619d819541_1 e
set_option maxRecDepth 4096 in
example : tests check_78619d819541_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国教师法》（以下简称《教师法》），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_3ffcf0a7a46a_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国教师法》（以下简称《教师法》）"], none, some "结合本省实际"⟩
theorem rule_3ffcf0a7a46a_1 (e : Review) :
    linked check_3ffcf0a7a46a_1 e = true ↔ e.sameVersion = true ∧ check_3ffcf0a7a46a_1.goals ≠ [] ∧
      (∀ g ∈ check_3ffcf0a7a46a_1.goals, e.supported g = true) ∧
      (∀ s, check_3ffcf0a7a46a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3ffcf0a7a46a_1.background = some s → e.identified s = true) :=
  linked_iff check_3ffcf0a7a46a_1 e
set_option maxRecDepth 4096 in
example : tests check_3ffcf0a7a46a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第一条（节选）　为贯彻实施《中华人民共和国母婴保健法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_27584b7c4922_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国母婴保健法》"], none, some "结合本省实际"⟩
theorem rule_27584b7c4922_1 (e : Review) :
    linked check_27584b7c4922_1 e = true ↔ e.sameVersion = true ∧ check_27584b7c4922_1.goals ≠ [] ∧
      (∀ g ∈ check_27584b7c4922_1.goals, e.supported g = true) ∧
      (∀ s, check_27584b7c4922_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_27584b7c4922_1.background = some s → e.identified s = true) :=
  linked_iff check_27584b7c4922_1 e
set_option maxRecDepth 4096 in
example : tests check_27584b7c4922_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《甘肃省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cab20177b14
原文节选
第一条（节选）　为彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，制定本办法。
制定目的与明列依据核对
-/
def check_0ef96a9ef18e_1 : Rule :=
  ⟨["彰显宪法权威", "激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法", "加强宪法实施"], some "根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》", none⟩
theorem rule_0ef96a9ef18e_1 (e : Review) :
    linked check_0ef96a9ef18e_1 e = true ↔ e.sameVersion = true ∧ check_0ef96a9ef18e_1.goals ≠ [] ∧
      (∀ g ∈ check_0ef96a9ef18e_1.goals, e.supported g = true) ∧
      (∀ s, check_0ef96a9ef18e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0ef96a9ef18e_1.background = some s → e.identified s = true) :=
  linked_iff check_0ef96a9ef18e_1 e
set_option maxRecDepth 4096 in
example : tests check_0ef96a9ef18e_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第一条（节选）　为了加强对长城及其环境风貌的保护，规范长城的利用行为，根据《中华人民共和国文物保护法》和国务院《长城保护条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3652e865cf0c_1 : Rule :=
  ⟨["加强对长城及其环境风貌的保护", "规范长城的利用行为"], some "根据《中华人民共和国文物保护法》和国务院《长城保护条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_3652e865cf0c_1 (e : Review) :
    linked check_3652e865cf0c_1 e = true ↔ e.sameVersion = true ∧ check_3652e865cf0c_1.goals ≠ [] ∧
      (∀ g ∈ check_3652e865cf0c_1.goals, e.supported g = true) ∧
      (∀ s, check_3652e865cf0c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3652e865cf0c_1.background = some s → e.identified s = true) :=
  linked_iff check_3652e865cf0c_1 e
set_option maxRecDepth 4096 in
example : tests check_3652e865cf0c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
