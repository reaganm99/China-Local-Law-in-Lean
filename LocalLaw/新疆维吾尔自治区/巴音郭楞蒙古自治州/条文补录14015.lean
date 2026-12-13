import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第一条（节选）　为了规范库尔勒香梨产业发展相关活动，保障库尔勒香梨质量安全，提高库尔勒香梨果品品质，促进库尔勒香梨产业高质量发展，根据有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4649d597b744_1 : Rule :=
  ⟨["规范库尔勒香梨产业发展相关活动", "保障库尔勒香梨质量安全", "提高库尔勒香梨果品品质", "促进库尔勒香梨产业高质量发展"], some "根据有关法律法规", some "结合自治州实际"⟩
theorem rule_4649d597b744_1 (e : Review) :
    linked check_4649d597b744_1 e = true ↔ e.sameVersion = true ∧ check_4649d597b744_1.goals ≠ [] ∧
      (∀ g ∈ check_4649d597b744_1.goals, e.supported g = true) ∧
      (∀ s, check_4649d597b744_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4649d597b744_1.background = some s → e.identified s = true) :=
  linked_iff check_4649d597b744_1 e
set_option maxRecDepth 4096 in
example : tests check_4649d597b744_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第一条（节选）　为了深入开展文化润疆，铸牢中华民族共同体意识，促进各民族交往交流交融，推动自治州文化旅游产业高质量发展，建设文化旅游强州，根据有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8d5572ddccb9_1 : Rule :=
  ⟨["深入开展文化润疆", "铸牢中华民族共同体意识", "促进各民族交往交流交融", "推动自治州文化旅游产业高质量发展", "建设文化旅游强州"], some "根据有关法律法规", some "结合自治州实际"⟩
theorem rule_8d5572ddccb9_1 (e : Review) :
    linked check_8d5572ddccb9_1 e = true ↔ e.sameVersion = true ∧ check_8d5572ddccb9_1.goals ≠ [] ∧
      (∀ g ∈ check_8d5572ddccb9_1.goals, e.supported g = true) ∧
      (∀ s, check_8d5572ddccb9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8d5572ddccb9_1.background = some s → e.identified s = true) :=
  linked_iff check_8d5572ddccb9_1 e
set_option maxRecDepth 4096 in
example : tests check_8d5572ddccb9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第一条（节选）　为了加强燃气管理，维护燃气市场秩序，保障公民生命、财产安全和公共安全，促进燃气事业发展，根据国务院《城镇燃气管理条例》等有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c0fb7ef6d5ce_1 : Rule :=
  ⟨["加强燃气管理", "维护燃气市场秩序", "保障公民生命、财产安全和公共安全", "促进燃气事业发展"], some "根据国务院《城镇燃气管理条例》等有关法律、法规", some "结合自治州实际"⟩
theorem rule_c0fb7ef6d5ce_1 (e : Review) :
    linked check_c0fb7ef6d5ce_1 e = true ↔ e.sameVersion = true ∧ check_c0fb7ef6d5ce_1.goals ≠ [] ∧
      (∀ g ∈ check_c0fb7ef6d5ce_1.goals, e.supported g = true) ∧
      (∀ s, check_c0fb7ef6d5ce_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c0fb7ef6d5ce_1.background = some s → e.identified s = true) :=
  linked_iff check_c0fb7ef6d5ce_1 e
set_option maxRecDepth 4096 in
example : tests check_c0fb7ef6d5ce_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务企业的合法权益，改善人居环境，建设和谐社区，根据《中华人民共和国物权法》、国务院《物业管理条例》《新疆维吾尔自治区物业管理条例》及有关法律法规，结合巴音郭楞蒙古自治州实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_7544b42e8e33_1 : Rule :=
  ⟨["规范物业管理活动", "维护业主和物业服务企业的合法权益", "改善人居环境", "建设和谐社区"], some "根据《中华人民共和国物权法》、国务院《物业管理条例》《新疆维吾尔自治区物业管理条例》及有关法律法规", some "结合巴音郭楞蒙古自治州实际"⟩
theorem rule_7544b42e8e33_1 (e : Review) :
    linked check_7544b42e8e33_1 e = true ↔ e.sameVersion = true ∧ check_7544b42e8e33_1.goals ≠ [] ∧
      (∀ g ∈ check_7544b42e8e33_1.goals, e.supported g = true) ∧
      (∀ s, check_7544b42e8e33_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7544b42e8e33_1.background = some s → e.identified s = true) :=
  linked_iff check_7544b42e8e33_1 e
set_option maxRecDepth 4096 in
example : tests check_7544b42e8e33_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第一条（节选）　为了促进自治州红枣产业高质量发展，推动乡村振兴，带动农民增收，根据有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_81d2a4ff27d0_1 : Rule :=
  ⟨["促进自治州红枣产业高质量发展", "推动乡村振兴", "带动农民增收"], some "根据有关法律法规", some "结合自治州实际"⟩
theorem rule_81d2a4ff27d0_1 (e : Review) :
    linked check_81d2a4ff27d0_1 e = true ↔ e.sameVersion = true ∧ check_81d2a4ff27d0_1.goals ≠ [] ∧
      (∀ g ∈ check_81d2a4ff27d0_1.goals, e.supported g = true) ∧
      (∀ s, check_81d2a4ff27d0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_81d2a4ff27d0_1.background = some s → e.identified s = true) :=
  linked_iff check_81d2a4ff27d0_1 e
set_option maxRecDepth 4096 in
example : tests check_81d2a4ff27d0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护社会公共秩序，改善市容环境卫生，加强城市文明建设，根据有关法律、法规，结合库尔勒市城区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_abde26052107_1 : Rule :=
  ⟨["规范养犬行为", "保障公民健康和人身安全", "维护社会公共秩序", "改善市容环境卫生", "加强城市文明建设"], some "根据有关法律、法规", some "结合库尔勒市城区实际"⟩
theorem rule_abde26052107_1 (e : Review) :
    linked check_abde26052107_1 e = true ↔ e.sameVersion = true ∧ check_abde26052107_1.goals ≠ [] ∧
      (∀ g ∈ check_abde26052107_1.goals, e.supported g = true) ∧
      (∀ s, check_abde26052107_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_abde26052107_1.background = some s → e.identified s = true) :=
  linked_iff check_abde26052107_1 e
set_option maxRecDepth 4096 in
example : tests check_abde26052107_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第一条（节选）　为保护和改善开都河流域生态环境，坚持生态优先和绿色发展理念，推进生态文明建设，促进流域内经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水法》等有关法律、法规，结合巴音郭楞蒙古自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_573fad5025a7_1 : Rule :=
  ⟨["保护和改善开都河流域生态环境", "坚持生态优先和绿色发展理念", "推进生态文明建设", "促进流域内经济社会可持续发展"], some "根据《中华人民共和国环境保护法》《中华人民共和国水法》等有关法律、法规", some "结合巴音郭楞蒙古自治州（以下简称自治州）实际"⟩
theorem rule_573fad5025a7_1 (e : Review) :
    linked check_573fad5025a7_1 e = true ↔ e.sameVersion = true ∧ check_573fad5025a7_1.goals ≠ [] ∧
      (∀ g ∈ check_573fad5025a7_1.goals, e.supported g = true) ∧
      (∀ s, check_573fad5025a7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_573fad5025a7_1.background = some s → e.identified s = true) :=
  linked_iff check_573fad5025a7_1 e
set_option maxRecDepth 4096 in
example : tests check_573fad5025a7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
