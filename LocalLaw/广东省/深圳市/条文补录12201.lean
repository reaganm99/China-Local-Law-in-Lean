import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第一条（节选）　为了规范深圳市人民代表大会常务委员会（以下简称市人大常委会）任免国家机关工作人员工作，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》《中华人民共和国公职人员政务处分法》和《广东省各级人民代表大会常务委员会人事任免办法》等法律、法规，结合深圳市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_35651e14deb9_1 : Rule :=
  ⟨["规范深圳市人民代表大会常务委员会（以下简称市人大常委会）任免国家机关工作人员工作"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》《中华人民共和国公职人员政务处分法》和《广东省各级人民代表大会常务委员会人事任免办法》等法律、法规", some "结合深圳市实际"⟩
theorem rule_35651e14deb9_1 (e : Review) :
    linked check_35651e14deb9_1 e = true ↔ e.sameVersion = true ∧ check_35651e14deb9_1.goals ≠ [] ∧
      (∀ g ∈ check_35651e14deb9_1.goals, e.supported g = true) ∧
      (∀ s, check_35651e14deb9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_35651e14deb9_1.background = some s → e.identified s = true) :=
  linked_iff check_35651e14deb9_1 e
set_option maxRecDepth 4096 in
example : tests check_35651e14deb9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第一条（节选）　为了规范深圳市人民代表大会（以下简称市人民代表大会）代表议案的办理工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》、《深圳市人民代表大会议事规则》等法律、法规的有关规定，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_058c7ceaaf3c_1 : Rule :=
  ⟨["规范深圳市人民代表大会（以下简称市人民代表大会）代表议案的办理工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》、《深圳市人民代表大会议事规则》等法律、法规的有关规定", some "结合本市实际"⟩
theorem rule_058c7ceaaf3c_1 (e : Review) :
    linked check_058c7ceaaf3c_1 e = true ↔ e.sameVersion = true ∧ check_058c7ceaaf3c_1.goals ≠ [] ∧
      (∀ g ∈ check_058c7ceaaf3c_1.goals, e.supported g = true) ∧
      (∀ s, check_058c7ceaaf3c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_058c7ceaaf3c_1.background = some s → e.identified s = true) :=
  linked_iff check_058c7ceaaf3c_1 e
set_option maxRecDepth 4096 in
example : tests check_058c7ceaaf3c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第一条（节选）　为了规范养犬行为，保障人体健康和人身安全，维护市容环境和社会秩序，制定本条例。
制定目的中多项目标核对
-/
def check_34e6d804f432_1 : Rule :=
  ⟨["规范养犬行为", "保障人体健康和人身安全", "维护市容环境和社会秩序"], none, none⟩
theorem rule_34e6d804f432_1 (e : Review) :
    linked check_34e6d804f432_1 e = true ↔ e.sameVersion = true ∧ check_34e6d804f432_1.goals ≠ [] ∧
      (∀ g ∈ check_34e6d804f432_1.goals, e.supported g = true) ∧
      (∀ s, check_34e6d804f432_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_34e6d804f432_1.background = some s → e.identified s = true) :=
  linked_iff check_34e6d804f432_1 e
set_option maxRecDepth 4096 in
example : tests check_34e6d804f432_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第一条（节选）　为了实施《中华人民共和国人民调解法》，结合深圳市实际，制定本办法。
制定目的与本地前提核对
-/
def check_121760d8b423_1 : Rule :=
  ⟨["实施《中华人民共和国人民调解法》"], none, some "结合深圳市实际"⟩
theorem rule_121760d8b423_1 (e : Review) :
    linked check_121760d8b423_1 e = true ↔ e.sameVersion = true ∧ check_121760d8b423_1.goals ≠ [] ∧
      (∀ g ∈ check_121760d8b423_1.goals, e.supported g = true) ∧
      (∀ s, check_121760d8b423_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_121760d8b423_1.background = some s → e.identified s = true) :=
  linked_iff check_121760d8b423_1 e
set_option maxRecDepth 4096 in
example : tests check_121760d8b423_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
