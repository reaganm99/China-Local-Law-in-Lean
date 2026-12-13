import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护业主和物业服务人的合法权益，建设和谐宜居社区，根据《中华人民共和国民法典》和国务院《物业管理条例》等法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_594403bd1123_1 : Rule :=
  ⟨["规范住宅物业管理活动", "维护业主和物业服务人的合法权益", "建设和谐宜居社区"], some "根据《中华人民共和国民法典》和国务院《物业管理条例》等法律法规", some "结合自治州实际"⟩
theorem rule_594403bd1123_1 (e : Review) :
    linked check_594403bd1123_1 e = true ↔ e.sameVersion = true ∧ check_594403bd1123_1.goals ≠ [] ∧
      (∀ g ∈ check_594403bd1123_1.goals, e.supported g = true) ∧
      (∀ s, check_594403bd1123_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_594403bd1123_1.background = some s → e.identified s = true) :=
  linked_iff check_594403bd1123_1 e
set_option maxRecDepth 4096 in
example : tests check_594403bd1123_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第一条（节选）　为了加强公共文化服务体系建设，丰富人民群众精神文化生活，弘扬社会主义核心价值观，倡导和促进文明行为，增强文化自信，促进自治州城乡公共文化服务体系均衡发展，根据《中华人民共和国公共文化服务保障法》等有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0d34c929c5ad_1 : Rule :=
  ⟨["加强公共文化服务体系建设", "丰富人民群众精神文化生活", "弘扬社会主义核心价值观", "倡导和促进文明行为", "增强文化自信", "促进自治州城乡公共文化服务体系均衡发展"], some "根据《中华人民共和国公共文化服务保障法》等有关法律、法规", some "结合自治州实际"⟩
theorem rule_0d34c929c5ad_1 (e : Review) :
    linked check_0d34c929c5ad_1 e = true ↔ e.sameVersion = true ∧ check_0d34c929c5ad_1.goals ≠ [] ∧
      (∀ g ∈ check_0d34c929c5ad_1.goals, e.supported g = true) ∧
      (∀ s, check_0d34c929c5ad_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0d34c929c5ad_1.background = some s → e.identified s = true) :=
  linked_iff check_0d34c929c5ad_1 e
set_option maxRecDepth 4096 in
example : tests check_0d34c929c5ad_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第一条（节选）　为了保护和改善高原生态，巩固合作城区面山区域绿化成果，发挥面山区域绿化成效，建设草原森林城市，美化居民生活环境，根据《中华人民共和国森林法》《中华人民共和国土地管理法》等法律法规，结合合作城区面山区域绿化实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7ff6ed31e8b0_1 : Rule :=
  ⟨["保护和改善高原生态", "巩固合作城区面山区域绿化成果", "发挥面山区域绿化成效", "建设草原森林城市", "美化居民生活环境"], some "根据《中华人民共和国森林法》《中华人民共和国土地管理法》等法律法规", some "结合合作城区面山区域绿化实际"⟩
theorem rule_7ff6ed31e8b0_1 (e : Review) :
    linked check_7ff6ed31e8b0_1 e = true ↔ e.sameVersion = true ∧ check_7ff6ed31e8b0_1.goals ≠ [] ∧
      (∀ g ∈ check_7ff6ed31e8b0_1.goals, e.supported g = true) ∧
      (∀ s, check_7ff6ed31e8b0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7ff6ed31e8b0_1.background = some s → e.identified s = true) :=
  linked_iff check_7ff6ed31e8b0_1 e
set_option maxRecDepth 4096 in
example : tests check_7ff6ed31e8b0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第一条（节选）　为了规范城镇供热用热行为，保障安全稳定供热，维护供热用热双方的合法权益，促进供热事业可持续发展，根据相关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8b75c0677101_1 : Rule :=
  ⟨["规范城镇供热用热行为", "保障安全稳定供热", "维护供热用热双方的合法权益", "促进供热事业可持续发展"], some "根据相关法律法规", some "结合自治州实际"⟩
theorem rule_8b75c0677101_1 (e : Review) :
    linked check_8b75c0677101_1 e = true ↔ e.sameVersion = true ∧ check_8b75c0677101_1.goals ≠ [] ∧
      (∀ g ∈ check_8b75c0677101_1.goals, e.supported g = true) ∧
      (∀ s, check_8b75c0677101_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8b75c0677101_1.background = some s → e.identified s = true) :=
  linked_iff check_8b75c0677101_1 e
set_option maxRecDepth 4096 in
example : tests check_8b75c0677101_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第一条（节选）　为了加强洮河流域生态保护和修复，促进资源合理高效利用，保障生态安全，促进绿色发展，根据《中华人民共和国生态环境法典》《中华人民共和国黄河保护法》等法律、法规，结合自治州洮河流域实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_276f5d20afaa_1 : Rule :=
  ⟨["加强洮河流域生态保护和修复", "促进资源合理高效利用", "保障生态安全", "促进绿色发展"], some "根据《中华人民共和国生态环境法典》《中华人民共和国黄河保护法》等法律、法规", some "结合自治州洮河流域实际"⟩
theorem rule_276f5d20afaa_1 (e : Review) :
    linked check_276f5d20afaa_1 e = true ↔ e.sameVersion = true ∧ check_276f5d20afaa_1.goals ≠ [] ∧
      (∀ g ∈ check_276f5d20afaa_1.goals, e.supported g = true) ∧
      (∀ s, check_276f5d20afaa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_276f5d20afaa_1.background = some s → e.identified s = true) :=
  linked_iff check_276f5d20afaa_1 e
set_option maxRecDepth 4096 in
example : tests check_276f5d20afaa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第一条（节选）　为了保护和合理利用天然草原，维护和改善草原生态环境，促进草原生态系统良性循环和畜牧业可持续发展，根据《中华人民共和国草原法》《中华人民共和国青藏高原生态保护法》等法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5d437548f3d9_1 : Rule :=
  ⟨["保护和合理利用天然草原", "维护和改善草原生态环境", "促进草原生态系统良性循环和畜牧业可持续发展"], some "根据《中华人民共和国草原法》《中华人民共和国青藏高原生态保护法》等法律法规", some "结合自治州实际"⟩
theorem rule_5d437548f3d9_1 (e : Review) :
    linked check_5d437548f3d9_1 e = true ↔ e.sameVersion = true ∧ check_5d437548f3d9_1.goals ≠ [] ∧
      (∀ g ∈ check_5d437548f3d9_1.goals, e.supported g = true) ∧
      (∀ s, check_5d437548f3d9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5d437548f3d9_1.background = some s → e.identified s = true) :=
  linked_iff check_5d437548f3d9_1 e
set_option maxRecDepth 4096 in
example : tests check_5d437548f3d9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
