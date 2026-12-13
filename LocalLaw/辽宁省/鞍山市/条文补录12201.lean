import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第一条（节选）　为了科学制定城乡规划，加强城乡规划的统一管理，协调城乡空间布局，改善人居环境，促进城乡经济社会的全面协调可持续发展，根据《中华人民共和国城乡规划法》（以下简称《城乡规划法》）、《辽宁省实施〈中华人民共和国城乡规划法〉办法》（以下简称《省实施办法》）和其他有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_57c46b0142f8_1 : Rule :=
  ⟨["科学制定城乡规划", "加强城乡规划的统一管理", "协调城乡空间布局", "改善人居环境", "促进城乡经济社会的全面协调可持续发展"], some "根据《中华人民共和国城乡规划法》（以下简称《城乡规划法》）、《辽宁省实施〈中华人民共和国城乡规划法〉办法》（以下简称《省实施办法》）和其他有关法律、法规", some "结合本市实际"⟩
theorem rule_57c46b0142f8_1 (e : Review) :
    linked check_57c46b0142f8_1 e = true ↔ e.sameVersion = true ∧ check_57c46b0142f8_1.goals ≠ [] ∧
      (∀ g ∈ check_57c46b0142f8_1.goals, e.supported g = true) ∧
      (∀ s, check_57c46b0142f8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_57c46b0142f8_1.background = some s → e.identified s = true) :=
  linked_iff check_57c46b0142f8_1 e
set_option maxRecDepth 4096 in
example : tests check_57c46b0142f8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第一条（节选）　为了加强城市供热管理，规范供热用热行为，维护热用户（以下简称用户）、供热单位和热源单位的合法权益，促进城市供热高质量发展，根据国家有关法律、行政法规和《辽宁省城市供热条例》，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_320040013689_1 : Rule :=
  ⟨["加强城市供热管理", "规范供热用热行为", "维护热用户（以下简称用户）、供热单位和热源单位的合法权益", "促进城市供热高质量发展"], some "根据国家有关法律、行政法规和《辽宁省城市供热条例》", some "结合本市实际"⟩
theorem rule_320040013689_1 (e : Review) :
    linked check_320040013689_1 e = true ↔ e.sameVersion = true ∧ check_320040013689_1.goals ≠ [] ∧
      (∀ g ∈ check_320040013689_1.goals, e.supported g = true) ∧
      (∀ s, check_320040013689_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_320040013689_1.background = some s → e.identified s = true) :=
  linked_iff check_320040013689_1 e
set_option maxRecDepth 4096 in
example : tests check_320040013689_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第一条（节选）　为了加强城市道路管理，规范城市道路挖掘行为，保障城市道路安全和畅通，根据国务院《城市道路管理条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b94fc1686d07_1 : Rule :=
  ⟨["加强城市道路管理", "规范城市道路挖掘行为", "保障城市道路安全和畅通"], some "根据国务院《城市道路管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_b94fc1686d07_1 (e : Review) :
    linked check_b94fc1686d07_1 e = true ↔ e.sameVersion = true ∧ check_b94fc1686d07_1.goals ≠ [] ∧
      (∀ g ∈ check_b94fc1686d07_1.goals, e.supported g = true) ∧
      (∀ s, check_b94fc1686d07_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b94fc1686d07_1.background = some s → e.identified s = true) :=
  linked_iff check_b94fc1686d07_1 e
set_option maxRecDepth 4096 in
example : tests check_b94fc1686d07_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第一条（节选）　为了促进城镇绿化事业的发展，保护和改善生态环境，建设美丽鞍山，增进人民身心健康，满足人民群众日益增长的优美生态环境需要，根据国务院《城市绿化条例》和《辽宁省城镇绿化条例》及有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b6151985deb4_1 : Rule :=
  ⟨["促进城镇绿化事业的发展", "保护和改善生态环境", "建设美丽鞍山", "增进人民身心健康", "满足人民群众日益增长的优美生态环境需要"], some "根据国务院《城市绿化条例》和《辽宁省城镇绿化条例》及有关法律、法规", some "结合本市实际"⟩
theorem rule_b6151985deb4_1 (e : Review) :
    linked check_b6151985deb4_1 e = true ↔ e.sameVersion = true ∧ check_b6151985deb4_1.goals ≠ [] ∧
      (∀ g ∈ check_b6151985deb4_1.goals, e.supported g = true) ∧
      (∀ s, check_b6151985deb4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b6151985deb4_1.background = some s → e.identified s = true) :=
  linked_iff check_b6151985deb4_1 e
set_option maxRecDepth 4096 in
example : tests check_b6151985deb4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，树立社会文明风尚，提升公民文明素质与社会文明程度，根据宪法和有关法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b1296230f444_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "引导和促进文明行为", "树立社会文明风尚", "提升公民文明素质与社会文明程度"], some "根据宪法和有关法律法规", some "结合本市实际"⟩
theorem rule_b1296230f444_1 (e : Review) :
    linked check_b1296230f444_1 e = true ↔ e.sameVersion = true ∧ check_b1296230f444_1.goals ≠ [] ∧
      (∀ g ∈ check_b1296230f444_1.goals, e.supported g = true) ∧
      (∀ s, check_b1296230f444_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b1296230f444_1.background = some s → e.identified s = true) :=
  linked_iff check_b1296230f444_1 e
set_option maxRecDepth 4096 in
example : tests check_b1296230f444_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
