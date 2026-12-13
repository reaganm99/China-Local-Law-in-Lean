import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第一条（节选）　为了加强城市绿化建设和管理，改善城市生态环境，美化生活环境，增进人民身心健康，根据国务院《城市绿化条例》及有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c00ed16539d1_1 : Rule :=
  ⟨["加强城市绿化建设和管理", "改善城市生态环境", "美化生活环境", "增进人民身心健康"], some "根据国务院《城市绿化条例》及有关法律、法规", some "结合本市实际"⟩
theorem rule_c00ed16539d1_1 (e : Review) :
    linked check_c00ed16539d1_1 e = true ↔ e.sameVersion = true ∧ check_c00ed16539d1_1.goals ≠ [] ∧
      (∀ g ∈ check_c00ed16539d1_1.goals, e.supported g = true) ∧
      (∀ s, check_c00ed16539d1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c00ed16539d1_1.background = some s → e.identified s = true) :=
  linked_iff check_c00ed16539d1_1 e
set_option maxRecDepth 4096 in
example : tests check_c00ed16539d1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第一条（节选）　为了加强对汉魏洛阳故城（以下简称汉魏故城）的保护，根据《中华人民共和国文物保护法》等法律、法规，结合汉魏故城现状和本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2788ff0531ad_1 : Rule :=
  ⟨["加强对汉魏洛阳故城（以下简称汉魏故城）的保护"], some "根据《中华人民共和国文物保护法》等法律、法规", some "结合汉魏故城现状和本市实际"⟩
theorem rule_2788ff0531ad_1 (e : Review) :
    linked check_2788ff0531ad_1 e = true ↔ e.sameVersion = true ∧ check_2788ff0531ad_1.goals ≠ [] ∧
      (∀ g ∈ check_2788ff0531ad_1.goals, e.supported g = true) ∧
      (∀ s, check_2788ff0531ad_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2788ff0531ad_1.background = some s → e.identified s = true) :=
  linked_iff check_2788ff0531ad_1 e
set_option maxRecDepth 4096 in
example : tests check_2788ff0531ad_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第一条（节选）　为了加强本市燃气管理，规范燃气经营和使用行为，维护燃气用户和燃气经营企业合法权益，保障公民生命财产安全和公共安全，促进燃气事业健康发展，根据国务院《城镇燃气管理条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_615ac503356b_1 : Rule :=
  ⟨["加强本市燃气管理", "规范燃气经营和使用行为", "维护燃气用户和燃气经营企业合法权益", "保障公民生命财产安全和公共安全", "促进燃气事业健康发展"], some "根据国务院《城镇燃气管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_615ac503356b_1 (e : Review) :
    linked check_615ac503356b_1 e = true ↔ e.sameVersion = true ∧ check_615ac503356b_1.goals ≠ [] ∧
      (∀ g ∈ check_615ac503356b_1.goals, e.supported g = true) ∧
      (∀ s, check_615ac503356b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_615ac503356b_1.background = some s → e.identified s = true) :=
  linked_iff check_615ac503356b_1 e
set_option maxRecDepth 4096 in
example : tests check_615ac503356b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
