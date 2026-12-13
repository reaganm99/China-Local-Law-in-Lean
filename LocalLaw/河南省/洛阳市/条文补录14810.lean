import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第一条（节选）　为了保障职工的民主权利，促进企业改革和发展，根据《中华人民共和国工会法》、《中华人民共和国公司法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7cbb41a6faf5_1 : Rule :=
  ⟨["保障职工的民主权利", "促进企业改革和发展"], some "根据《中华人民共和国工会法》、《中华人民共和国公司法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_7cbb41a6faf5_1 (e : Review) :
    linked check_7cbb41a6faf5_1 e = true ↔ e.sameVersion = true ∧ check_7cbb41a6faf5_1.goals ≠ [] ∧
      (∀ g ∈ check_7cbb41a6faf5_1.goals, e.supported g = true) ∧
      (∀ s, check_7cbb41a6faf5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7cbb41a6faf5_1.background = some s → e.identified s = true) :=
  linked_iff check_7cbb41a6faf5_1 e
set_option maxRecDepth 4096 in
example : tests check_7cbb41a6faf5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第一条（节选）　为了加强洛阳市历史文化名城的保护与管理，保护和弘扬中华优秀传统文化，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1729a8f7a203_1 : Rule :=
  ⟨["加强洛阳市历史文化名城的保护与管理", "保护和弘扬中华优秀传统文化"], some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》等法律、法规", some "结合本市实际"⟩
theorem rule_1729a8f7a203_1 (e : Review) :
    linked check_1729a8f7a203_1 e = true ↔ e.sameVersion = true ∧ check_1729a8f7a203_1.goals ≠ [] ∧
      (∀ g ∈ check_1729a8f7a203_1.goals, e.supported g = true) ∧
      (∀ s, check_1729a8f7a203_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1729a8f7a203_1.background = some s → e.identified s = true) :=
  linked_iff check_1729a8f7a203_1 e
set_option maxRecDepth 4096 in
example : tests check_1729a8f7a203_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第一条（节选）　为了加强城市中小学校、幼儿园规划、建设和管理，促进教育事业的发展，根据《中华人民共和国教育法》、《中华人民共和国城乡规划法》等有关法律、法规规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9ad8c88dbd6b_1 : Rule :=
  ⟨["加强城市中小学校、幼儿园规划、建设和管理", "促进教育事业的发展"], some "根据《中华人民共和国教育法》、《中华人民共和国城乡规划法》等有关法律、法规规定", some "结合本市实际"⟩
theorem rule_9ad8c88dbd6b_1 (e : Review) :
    linked check_9ad8c88dbd6b_1 e = true ↔ e.sameVersion = true ∧ check_9ad8c88dbd6b_1.goals ≠ [] ∧
      (∀ g ∈ check_9ad8c88dbd6b_1.goals, e.supported g = true) ∧
      (∀ s, check_9ad8c88dbd6b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9ad8c88dbd6b_1.background = some s → e.identified s = true) :=
  linked_iff check_9ad8c88dbd6b_1 e
set_option maxRecDepth 4096 in
example : tests check_9ad8c88dbd6b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第一条（节选）　为合理开发利用和保护矿产资源，促进矿业持续健康发展，根据《中华人民共和国矿产资源法》和《河南省实施〈矿产资源法〉办法》等法律、法规，结合本市实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_5a6081d19124_1 : Rule :=
  ⟨["合理开发利用和保护矿产资源", "促进矿业持续健康发展"], some "根据《中华人民共和国矿产资源法》和《河南省实施〈矿产资源法〉办法》等法律、法规", some "结合本市实际"⟩
theorem rule_5a6081d19124_1 (e : Review) :
    linked check_5a6081d19124_1 e = true ↔ e.sameVersion = true ∧ check_5a6081d19124_1.goals ≠ [] ∧
      (∀ g ∈ check_5a6081d19124_1.goals, e.supported g = true) ∧
      (∀ s, check_5a6081d19124_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5a6081d19124_1.background = some s → e.identified s = true) :=
  linked_iff check_5a6081d19124_1 e
set_option maxRecDepth 4096 in
example : tests check_5a6081d19124_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第一条（节选）　为了加强集中供热（以下简称供热）管理，规范供热用热行为，提高供热服务质量，维护供热、用热双方的合法权益，保护环境，节约能源，改善民生，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1a591a385af0_1 : Rule :=
  ⟨["加强集中供热（以下简称供热）管理", "规范供热用热行为", "提高供热服务质量", "维护供热、用热双方的合法权益", "保护环境", "节约能源", "改善民生"], some "根据有关法律、法规规定", some "结合本市实际"⟩
theorem rule_1a591a385af0_1 (e : Review) :
    linked check_1a591a385af0_1 e = true ↔ e.sameVersion = true ∧ check_1a591a385af0_1.goals ≠ [] ∧
      (∀ g ∈ check_1a591a385af0_1.goals, e.supported g = true) ∧
      (∀ s, check_1a591a385af0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1a591a385af0_1.background = some s → e.identified s = true) :=
  linked_iff check_1a591a385af0_1 e
set_option maxRecDepth 4096 in
example : tests check_1a591a385af0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
