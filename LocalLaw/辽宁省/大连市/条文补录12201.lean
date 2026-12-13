import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第一条（节选）　为了促进大连保税区的发展，创新体制机制，加强国际经济合作，扩大对外开放，充分发挥保税区的引领、示范和带动作用，推动经济可持续、高质量发展，根据法律、法规及有关规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4b01f9299330_1 : Rule :=
  ⟨["促进大连保税区的发展", "创新体制机制", "加强国际经济合作", "扩大对外开放", "充分发挥保税区的引领、示范和带动作用", "推动经济可持续、高质量发展"], some "根据法律、法规及有关规定", some "结合本市实际"⟩
theorem rule_4b01f9299330_1 (e : Review) :
    linked check_4b01f9299330_1 e = true ↔ e.sameVersion = true ∧ check_4b01f9299330_1.goals ≠ [] ∧
      (∀ g ∈ check_4b01f9299330_1.goals, e.supported g = true) ∧
      (∀ s, check_4b01f9299330_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4b01f9299330_1.background = some s → e.identified s = true) :=
  linked_iff check_4b01f9299330_1 e
set_option maxRecDepth 4096 in
example : tests check_4b01f9299330_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第一条（节选）　为了保证市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》等法律、法规，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_99d4e1d7223e_1 : Rule :=
  ⟨["保证市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权"], some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》等法律、法规", some "结合本市实际"⟩
theorem rule_99d4e1d7223e_1 (e : Review) :
    linked check_99d4e1d7223e_1 e = true ↔ e.sameVersion = true ∧ check_99d4e1d7223e_1.goals ≠ [] ∧
      (∀ g ∈ check_99d4e1d7223e_1.goals, e.supported g = true) ∧
      (∀ s, check_99d4e1d7223e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_99d4e1d7223e_1.background = some s → e.identified s = true) :=
  linked_iff check_99d4e1d7223e_1 e
set_option maxRecDepth 4096 in
example : tests check_99d4e1d7223e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第一条（节选）　为了发展供水事业，规范供水用水行为，维护用户和供水企业的合法权益，保障生活、生产及其他用水，根据国务院《城市供水条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_eebe28fada6e_1 : Rule :=
  ⟨["发展供水事业", "规范供水用水行为", "维护用户和供水企业的合法权益", "保障生活、生产及其他用水"], some "根据国务院《城市供水条例》和有关法律、法规", some "结合本市实际"⟩
theorem rule_eebe28fada6e_1 (e : Review) :
    linked check_eebe28fada6e_1 e = true ↔ e.sameVersion = true ∧ check_eebe28fada6e_1.goals ≠ [] ∧
      (∀ g ∈ check_eebe28fada6e_1.goals, e.supported g = true) ∧
      (∀ s, check_eebe28fada6e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eebe28fada6e_1.background = some s → e.identified s = true) :=
  linked_iff check_eebe28fada6e_1 e
set_option maxRecDepth 4096 in
example : tests check_eebe28fada6e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第一条（节选）　为加强城市市政设施管理，发挥城市市政设施功能，保障城市建设和人民生活的需要，根据国务院《城市道路管理条例》和《辽宁省市政公用设施保护条例》,制定本条例。
制定目的与明列依据核对
-/
def check_ab2ca66d99b5_1 : Rule :=
  ⟨["加强城市市政设施管理", "发挥城市市政设施功能", "保障城市建设和人民生活的需要"], some "根据国务院《城市道路管理条例》和《辽宁省市政公用设施保护条例》", none⟩
theorem rule_ab2ca66d99b5_1 (e : Review) :
    linked check_ab2ca66d99b5_1 e = true ↔ e.sameVersion = true ∧ check_ab2ca66d99b5_1.goals ≠ [] ∧
      (∀ g ∈ check_ab2ca66d99b5_1.goals, e.supported g = true) ∧
      (∀ s, check_ab2ca66d99b5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ab2ca66d99b5_1.background = some s → e.identified s = true) :=
  linked_iff check_ab2ca66d99b5_1 e
set_option maxRecDepth 4096 in
example : tests check_ab2ca66d99b5_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第一条（节选）　为促进城市绿化事业的发展，改善城市生态环境，美化生活环境，增进人民身心健康，加强城市绿地规划、建设和管理，依据国家有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_a3e1d093d421_1 : Rule :=
  ⟨["促进城市绿化事业的发展", "改善城市生态环境", "美化生活环境", "增进人民身心健康", "加强城市绿地规划、建设和管理"], some "依据国家有关法律、法规", none⟩
theorem rule_a3e1d093d421_1 (e : Review) :
    linked check_a3e1d093d421_1 e = true ↔ e.sameVersion = true ∧ check_a3e1d093d421_1.goals ≠ [] ∧
      (∀ g ∈ check_a3e1d093d421_1.goals, e.supported g = true) ∧
      (∀ s, check_a3e1d093d421_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a3e1d093d421_1.background = some s → e.identified s = true) :=
  linked_iff check_a3e1d093d421_1 e
set_option maxRecDepth 4096 in
example : tests check_a3e1d093d421_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第一条（节选）　为了贯彻实施建设大连东北亚国际航运中心的国家战略，对接“丝绸之路经济带”和“21世纪海上丝绸之路”（以下简称“一带一路”）建设，形成与中国（辽宁）自由贸易试验区大连片区建设的联动机制，营造具有国际竞争力的航运发展环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_701ef0267459_1 : Rule :=
  ⟨["贯彻实施建设大连东北亚国际航运中心的国家战略", "对接“丝绸之路经济带”和“21世纪海上丝绸之路”（以下简称“一带一路”）建设", "形成与中国（辽宁）自由贸易试验区大连片区建设的联动机制", "营造具有国际竞争力的航运发展环境"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_701ef0267459_1 (e : Review) :
    linked check_701ef0267459_1 e = true ↔ e.sameVersion = true ∧ check_701ef0267459_1.goals ≠ [] ∧
      (∀ g ∈ check_701ef0267459_1.goals, e.supported g = true) ∧
      (∀ s, check_701ef0267459_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_701ef0267459_1.background = some s → e.identified s = true) :=
  linked_iff check_701ef0267459_1 e
set_option maxRecDepth 4096 in
example : tests check_701ef0267459_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第一条（节选）　为加强种子管理，保证种子质量，禁止生产、经营假冒伪劣种子，维护种子生产者、经营者和使用者的合法权益，促进农业、林业的发展，根据国家有关法律、法规，结合我市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_11720c215635_1 : Rule :=
  ⟨["加强种子管理", "保证种子质量", "禁止生产、经营假冒伪劣种子", "维护种子生产者、经营者和使用者的合法权益", "促进农业、林业的发展"], some "根据国家有关法律、法规", some "结合我市实际情况"⟩
theorem rule_11720c215635_1 (e : Review) :
    linked check_11720c215635_1 e = true ↔ e.sameVersion = true ∧ check_11720c215635_1.goals ≠ [] ∧
      (∀ g ∈ check_11720c215635_1.goals, e.supported g = true) ∧
      (∀ s, check_11720c215635_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_11720c215635_1.background = some s → e.identified s = true) :=
  linked_iff check_11720c215635_1 e
set_option maxRecDepth 4096 in
example : tests check_11720c215635_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
