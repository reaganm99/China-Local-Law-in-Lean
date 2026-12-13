import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第一条（节选）　为了保障和促进保定国家高新技术产业开发区（以下简称高新区）建设和发展，充分发挥创新驱动重要载体作用，根据有关法律法规规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_06886133f445_1 : Rule :=
  ⟨["保障和促进保定国家高新技术产业开发区（以下简称高新区）建设和发展", "充分发挥创新驱动重要载体作用"], some "根据有关法律法规规定", some "结合本市实际"⟩
theorem rule_06886133f445_1 (e : Review) :
    linked check_06886133f445_1 e = true ↔ e.sameVersion = true ∧ check_06886133f445_1.goals ≠ [] ∧
      (∀ g ∈ check_06886133f445_1.goals, e.supported g = true) ∧
      (∀ s, check_06886133f445_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_06886133f445_1.background = some s → e.identified s = true) :=
  linked_iff check_06886133f445_1 e
set_option maxRecDepth 4096 in
example : tests check_06886133f445_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第一条（节选）　为了加强历史文化名城保护，继承和弘扬优秀历史文化，延续城市文脉，持续提升城市文化软实力，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》国务院《历史文化名城名镇名村保护条例》等有关法律法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_58cdca8ade8f_1 : Rule :=
  ⟨["加强历史文化名城保护", "继承和弘扬优秀历史文化", "延续城市文脉", "持续提升城市文化软实力"], some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》国务院《历史文化名城名镇名村保护条例》等有关法律法规的规定", some "结合本市实际"⟩
theorem rule_58cdca8ade8f_1 (e : Review) :
    linked check_58cdca8ade8f_1 e = true ↔ e.sameVersion = true ∧ check_58cdca8ade8f_1.goals ≠ [] ∧
      (∀ g ∈ check_58cdca8ade8f_1.goals, e.supported g = true) ∧
      (∀ s, check_58cdca8ade8f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_58cdca8ade8f_1.background = some s → e.identified s = true) :=
  linked_iff check_58cdca8ade8f_1 e
set_option maxRecDepth 4096 in
example : tests check_58cdca8ade8f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第一条（节选）　为了加强城市园林绿化的建设和管理，保护和改善生态环境，加快建设美丽宜居的公园城市，打造现代化品质生活之城，根据国务院《城市绿化条例》《河北省绿化条例》和有关法律法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c0c1300d0bb2_1 : Rule :=
  ⟨["加强城市园林绿化的建设和管理", "保护和改善生态环境", "加快建设美丽宜居的公园城市", "打造现代化品质生活之城"], some "根据国务院《城市绿化条例》《河北省绿化条例》和有关法律法规的规定", some "结合本市实际"⟩
theorem rule_c0c1300d0bb2_1 (e : Review) :
    linked check_c0c1300d0bb2_1 e = true ↔ e.sameVersion = true ∧ check_c0c1300d0bb2_1.goals ≠ [] ∧
      (∀ g ∈ check_c0c1300d0bb2_1.goals, e.supported g = true) ∧
      (∀ s, check_c0c1300d0bb2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c0c1300d0bb2_1.background = some s → e.identified s = true) :=
  linked_iff check_c0c1300d0bb2_1 e
set_option maxRecDepth 4096 in
example : tests check_c0c1300d0bb2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第一条（节选）　为了加强对清西陵的保护和管理，根据《中华人民共和国文物保护法》等有关法律法规，结合清西陵文物保护和管理工作实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4166e0b9b397_1 : Rule :=
  ⟨["加强对清西陵的保护和管理"], some "根据《中华人民共和国文物保护法》等有关法律法规", some "结合清西陵文物保护和管理工作实际"⟩
theorem rule_4166e0b9b397_1 (e : Review) :
    linked check_4166e0b9b397_1 e = true ↔ e.sameVersion = true ∧ check_4166e0b9b397_1.goals ≠ [] ∧
      (∀ g ∈ check_4166e0b9b397_1.goals, e.supported g = true) ∧
      (∀ s, check_4166e0b9b397_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4166e0b9b397_1.background = some s → e.identified s = true) :=
  linked_iff check_4166e0b9b397_1 e
set_option maxRecDepth 4096 in
example : tests check_4166e0b9b397_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第一条（节选）　为了加强白石山景区的管理，有效保护和合理利用旅游资源，根据国务院《风景名胜区条例》《河北省风景名胜区条例》等有关法律法规的规定，结合白石山景区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0fd1376cb0b7_1 : Rule :=
  ⟨["加强白石山景区的管理", "有效保护和合理利用旅游资源"], some "根据国务院《风景名胜区条例》《河北省风景名胜区条例》等有关法律法规的规定", some "结合白石山景区实际"⟩
theorem rule_0fd1376cb0b7_1 (e : Review) :
    linked check_0fd1376cb0b7_1 e = true ↔ e.sameVersion = true ∧ check_0fd1376cb0b7_1.goals ≠ [] ∧
      (∀ g ∈ check_0fd1376cb0b7_1.goals, e.supported g = true) ∧
      (∀ s, check_0fd1376cb0b7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0fd1376cb0b7_1.background = some s → e.identified s = true) :=
  linked_iff check_0fd1376cb0b7_1 e
set_option maxRecDepth 4096 in
example : tests check_0fd1376cb0b7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
