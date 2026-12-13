import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第一条（节选）　为了规范自治州人民代表大会常务委员会议事程序，保障其依法行使职权，根据宪法、地方各级人民代表大会和地方各级人民政府组织法及有关法律规定，结合自治州人民代表大会常务委员会工作实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_f49b044c4245_1 : Rule :=
  ⟨["规范自治州人民代表大会常务委员会议事程序", "保障其依法行使职权"], some "根据宪法、地方各级人民代表大会和地方各级人民政府组织法及有关法律规定", some "结合自治州人民代表大会常务委员会工作实际"⟩
theorem rule_f49b044c4245_1 (e : Review) :
    linked check_f49b044c4245_1 e = true ↔ e.sameVersion = true ∧ check_f49b044c4245_1.goals ≠ [] ∧
      (∀ g ∈ check_f49b044c4245_1.goals, e.supported g = true) ∧
      (∀ s, check_f49b044c4245_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f49b044c4245_1.background = some s → e.identified s = true) :=
  linked_iff check_f49b044c4245_1 e
set_option maxRecDepth 4096 in
example : tests check_f49b044c4245_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第一条（节选）　为促进冷水鱼产业高质量发展，发挥冷水鱼产业在经济社会发展中的作用，助力自治州乡村振兴事业，根据《中华人民共和国渔业法》等法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_474fde3fc94e_1 : Rule :=
  ⟨["促进冷水鱼产业高质量发展", "发挥冷水鱼产业在经济社会发展中的作用", "助力自治州乡村振兴事业"], some "根据《中华人民共和国渔业法》等法律、法规", some "结合自治州实际"⟩
theorem rule_474fde3fc94e_1 (e : Review) :
    linked check_474fde3fc94e_1 e = true ↔ e.sameVersion = true ∧ check_474fde3fc94e_1.goals ≠ [] ∧
      (∀ g ∈ check_474fde3fc94e_1.goals, e.supported g = true) ∧
      (∀ s, check_474fde3fc94e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_474fde3fc94e_1.background = some s → e.identified s = true) :=
  linked_iff check_474fde3fc94e_1 e
set_option maxRecDepth 4096 in
example : tests check_474fde3fc94e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第一条（节选）　为了保护和改善博尔塔拉河流域生态环境，规范博尔塔拉河流域管理，推进生态文明建设，促进流域内绿色经济高质量发展，根据《中华人民共和国环境保护法》《中华人民共和国水法》等法律、法规，结合博尔塔拉河流域实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_eb6ce32262eb_1 : Rule :=
  ⟨["保护和改善博尔塔拉河流域生态环境", "规范博尔塔拉河流域管理", "推进生态文明建设", "促进流域内绿色经济高质量发展"], some "根据《中华人民共和国环境保护法》《中华人民共和国水法》等法律、法规", some "结合博尔塔拉河流域实际"⟩
theorem rule_eb6ce32262eb_1 (e : Review) :
    linked check_eb6ce32262eb_1 e = true ↔ e.sameVersion = true ∧ check_eb6ce32262eb_1.goals ≠ [] ∧
      (∀ g ∈ check_eb6ce32262eb_1.goals, e.supported g = true) ∧
      (∀ s, check_eb6ce32262eb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eb6ce32262eb_1.background = some s → e.identified s = true) :=
  linked_iff check_eb6ce32262eb_1 e
set_option maxRecDepth 4096 in
example : tests check_eb6ce32262eb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第一条（节选）　为了保护和合理利用康养旅游资源，推动康养旅游区域协同，促进自治州康养旅游高质量发展，根据《中华人民共和国旅游法》《新疆维吾尔自治区旅游促进条例》等法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_326fc78b2464_1 : Rule :=
  ⟨["保护和合理利用康养旅游资源", "推动康养旅游区域协同", "促进自治州康养旅游高质量发展"], some "根据《中华人民共和国旅游法》《新疆维吾尔自治区旅游促进条例》等法律、法规", some "结合自治州实际"⟩
theorem rule_326fc78b2464_1 (e : Review) :
    linked check_326fc78b2464_1 e = true ↔ e.sameVersion = true ∧ check_326fc78b2464_1.goals ≠ [] ∧
      (∀ g ∈ check_326fc78b2464_1.goals, e.supported g = true) ∧
      (∀ s, check_326fc78b2464_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_326fc78b2464_1.background = some s → e.identified s = true) :=
  linked_iff check_326fc78b2464_1 e
set_option maxRecDepth 4096 in
example : tests check_326fc78b2464_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第一条（节选）　为保护赛里木湖生态环境，科学利用自然资源，促进生态与经济和社会可持续发展，根据《中华人民共和国环境保护法》《风景名胜区条例》等有关法律、法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3f5eb158991d_1 : Rule :=
  ⟨["保护赛里木湖生态环境", "科学利用自然资源", "促进生态与经济和社会可持续发展"], some "根据《中华人民共和国环境保护法》《风景名胜区条例》等有关法律、法规", some "结合实际"⟩
theorem rule_3f5eb158991d_1 (e : Review) :
    linked check_3f5eb158991d_1 e = true ↔ e.sameVersion = true ∧ check_3f5eb158991d_1.goals ≠ [] ∧
      (∀ g ∈ check_3f5eb158991d_1.goals, e.supported g = true) ∧
      (∀ s, check_3f5eb158991d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3f5eb158991d_1.background = some s → e.identified s = true) :=
  linked_iff check_3f5eb158991d_1 e
set_option maxRecDepth 4096 in
example : tests check_3f5eb158991d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第一条（节选）　为了促进和保障阿拉山口综合保税区高水平开放高质量发展，根据有关法律、法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f42c88df1007_1 : Rule :=
  ⟨["促进和保障阿拉山口综合保税区高水平开放高质量发展"], some "根据有关法律、法规", some "结合实际"⟩
theorem rule_f42c88df1007_1 (e : Review) :
    linked check_f42c88df1007_1 e = true ↔ e.sameVersion = true ∧ check_f42c88df1007_1.goals ≠ [] ∧
      (∀ g ∈ check_f42c88df1007_1.goals, e.supported g = true) ∧
      (∀ s, check_f42c88df1007_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f42c88df1007_1.background = some s → e.identified s = true) :=
  linked_iff check_f42c88df1007_1 e
set_option maxRecDepth 4096 in
example : tests check_f42c88df1007_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
