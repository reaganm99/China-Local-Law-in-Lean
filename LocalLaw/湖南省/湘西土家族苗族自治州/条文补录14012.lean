import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第一条（节选）　为了加强湘西世界地质公园的资源保护、管理和合理利用，促进可持续发展，根据有关法律、法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_da424802ed23_1 : Rule :=
  ⟨["加强湘西世界地质公园的资源保护、管理和合理利用", "促进可持续发展"], some "根据有关法律、法规", some "结合本州实际"⟩
theorem rule_da424802ed23_1 (e : Review) :
    linked check_da424802ed23_1 e = true ↔ e.sameVersion = true ∧ check_da424802ed23_1.goals ≠ [] ∧
      (∀ g ∈ check_da424802ed23_1.goals, e.supported g = true) ∧
      (∀ s, check_da424802ed23_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_da424802ed23_1.background = some s → e.identified s = true) :=
  linked_iff check_da424802ed23_1 e
set_option maxRecDepth 4096 in
example : tests check_da424802ed23_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第一条（节选）　为了规范农村村民住房建设活动，节约集约用地，推动乡村振兴，根据有关法律法规，结合本州实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_26d9d4c6c0ea_1 : Rule :=
  ⟨["规范农村村民住房建设活动", "节约集约用地", "推动乡村振兴"], some "根据有关法律法规", some "结合本州实际"⟩
theorem rule_26d9d4c6c0ea_1 (e : Review) :
    linked check_26d9d4c6c0ea_1 e = true ↔ e.sameVersion = true ∧ check_26d9d4c6c0ea_1.goals ≠ [] ∧
      (∀ g ∈ check_26d9d4c6c0ea_1.goals, e.supported g = true) ∧
      (∀ s, check_26d9d4c6c0ea_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_26d9d4c6c0ea_1.background = some s → e.identified s = true) :=
  linked_iff check_26d9d4c6c0ea_1 e
set_option maxRecDepth 4096 in
example : tests check_26d9d4c6c0ea_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，铸牢中华民族共同体意识，提升全州公民文明素养，促进公民文明行为，推进全域文明创建，依据相关法律、法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_41ac4967feaa_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "铸牢中华民族共同体意识", "提升全州公民文明素养", "促进公民文明行为", "推进全域文明创建"], some "依据相关法律、法规", some "结合本州实际"⟩
theorem rule_41ac4967feaa_1 (e : Review) :
    linked check_41ac4967feaa_1 e = true ↔ e.sameVersion = true ∧ check_41ac4967feaa_1.goals ≠ [] ∧
      (∀ g ∈ check_41ac4967feaa_1.goals, e.supported g = true) ∧
      (∀ s, check_41ac4967feaa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_41ac4967feaa_1.background = some s → e.identified s = true) :=
  linked_iff check_41ac4967feaa_1 e
set_option maxRecDepth 4096 in
example : tests check_41ac4967feaa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第一条（节选）　为了加强对浦市历史文化名镇的保护管理，继承和弘扬民族优秀文化遗产，根据《中华人民共和国文物保护法》、《中华人民共和国城乡规划法》和国务院《历史文化名城名镇名村保护条例》等法律法规的规定，结合本地实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e88c8f675ce4_1 : Rule :=
  ⟨["加强对浦市历史文化名镇的保护管理", "继承和弘扬民族优秀文化遗产"], some "根据《中华人民共和国文物保护法》、《中华人民共和国城乡规划法》和国务院《历史文化名城名镇名村保护条例》等法律法规的规定", some "结合本地实际"⟩
theorem rule_e88c8f675ce4_1 (e : Review) :
    linked check_e88c8f675ce4_1 e = true ↔ e.sameVersion = true ∧ check_e88c8f675ce4_1.goals ≠ [] ∧
      (∀ g ∈ check_e88c8f675ce4_1.goals, e.supported g = true) ∧
      (∀ s, check_e88c8f675ce4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e88c8f675ce4_1.background = some s → e.identified s = true) :=
  linked_iff check_e88c8f675ce4_1 e
set_option maxRecDepth 4096 in
example : tests check_e88c8f675ce4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第一条（节选）　为了规范物业管理活动，促进物业服务企业诚信经营，维护业主和物业服务企业的合法权益，根据《中华人民共和国民法典》、国务院《物业管理条例》《湖南省物业管理条例》等有关法律法规，结合本州实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_e38925bb941b_1 : Rule :=
  ⟨["规范物业管理活动", "促进物业服务企业诚信经营", "维护业主和物业服务企业的合法权益"], some "根据《中华人民共和国民法典》、国务院《物业管理条例》《湖南省物业管理条例》等有关法律法规", some "结合本州实际"⟩
theorem rule_e38925bb941b_1 (e : Review) :
    linked check_e38925bb941b_1 e = true ↔ e.sameVersion = true ∧ check_e38925bb941b_1.goals ≠ [] ∧
      (∀ g ∈ check_e38925bb941b_1.goals, e.supported g = true) ∧
      (∀ s, check_e38925bb941b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e38925bb941b_1.background = some s → e.identified s = true) :=
  linked_iff check_e38925bb941b_1 e
set_option maxRecDepth 4096 in
example : tests check_e38925bb941b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第一条（节选）　为了加强芙蓉镇历史文化名镇的保护与管理，根据《中华人民共和国文物保护法》《中华人民共和国城乡规划法》和国务院《历史文化名城名镇名村保护条例》等法律法规的规定，结合本地实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b671976286e9_1 : Rule :=
  ⟨["加强芙蓉镇历史文化名镇的保护与管理"], some "根据《中华人民共和国文物保护法》《中华人民共和国城乡规划法》和国务院《历史文化名城名镇名村保护条例》等法律法规的规定", some "结合本地实际"⟩
theorem rule_b671976286e9_1 (e : Review) :
    linked check_b671976286e9_1 e = true ↔ e.sameVersion = true ∧ check_b671976286e9_1.goals ≠ [] ∧
      (∀ g ∈ check_b671976286e9_1.goals, e.supported g = true) ∧
      (∀ s, check_b671976286e9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b671976286e9_1.background = some s → e.identified s = true) :=
  linked_iff check_b671976286e9_1 e
set_option maxRecDepth 4096 in
example : tests check_b671976286e9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第一条（节选）　为了加强对边城(即茶峒)历史文化名镇的保护管理，根据《中华人民共和国文物保护法》、《中华人民共和国城乡规划法》和国务院《历史文化名城名镇名村保护条例》等法律法规的规定，结合本地实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_175780ba3bc3_1 : Rule :=
  ⟨["加强对边城(即茶峒)历史文化名镇的保护管理"], some "根据《中华人民共和国文物保护法》、《中华人民共和国城乡规划法》和国务院《历史文化名城名镇名村保护条例》等法律法规的规定", some "结合本地实际"⟩
theorem rule_175780ba3bc3_1 (e : Review) :
    linked check_175780ba3bc3_1 e = true ↔ e.sameVersion = true ∧ check_175780ba3bc3_1.goals ≠ [] ∧
      (∀ g ∈ check_175780ba3bc3_1.goals, e.supported g = true) ∧
      (∀ s, check_175780ba3bc3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_175780ba3bc3_1.background = some s → e.identified s = true) :=
  linked_iff check_175780ba3bc3_1 e
set_option maxRecDepth 4096 in
example : tests check_175780ba3bc3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
