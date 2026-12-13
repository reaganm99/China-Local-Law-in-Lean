import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第一条（节选）　为了规范畜牧业生产经营行为，保障畜禽产品供给和质量安全，保护和合理利用畜禽遗传资源，培育和推广畜禽优良品种，振兴畜禽种业，维护畜牧业生产经营者的合法权益，防范公共卫生风险，促进畜牧业高质量发展，根据《中华人民共和国畜牧法》等法律、行政法规，结合自治区实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_ba9b2324490a_1 : Rule :=
  ⟨["规范畜牧业生产经营行为，保障畜禽产品供给和质量安全，保护和合理利用畜禽遗传资源，培育和推广畜禽优良品种，振兴畜禽种业，维护畜牧业生产经营者的合法权益，防范公共卫生风险，促进畜牧业高质量发展"], some "根据《中华人民共和国畜牧法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_ba9b2324490a_1 (e : Review) :
    linked check_ba9b2324490a_1 e = true ↔ e.sameVersion = true ∧ check_ba9b2324490a_1.goals ≠ [] ∧
      (∀ g ∈ check_ba9b2324490a_1.goals, e.supported g = true) ∧
      (∀ s, check_ba9b2324490a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ba9b2324490a_1.background = some s → e.identified s = true) :=
  linked_iff check_ba9b2324490a_1 e
set_option maxRecDepth 4096 in
example : tests check_ba9b2324490a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第一条（节选）　为了加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，维护地理信息安全，根据《中华人民共和国测绘法》、《基础测绘条例》等法律、行政法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_b60c080c7ac0_1 : Rule :=
  ⟨["加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，维护地理信息安全"], some "根据《中华人民共和国测绘法》、《基础测绘条例》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_b60c080c7ac0_1 (e : Review) :
    linked check_b60c080c7ac0_1 e = true ↔ e.sameVersion = true ∧ check_b60c080c7ac0_1.goals ≠ [] ∧
      (∀ g ∈ check_b60c080c7ac0_1.goals, e.supported g = true) ∧
      (∀ s, check_b60c080c7ac0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b60c080c7ac0_1.background = some s → e.identified s = true) :=
  linked_iff check_b60c080c7ac0_1 e
set_option maxRecDepth 4096 in
example : tests check_b60c080c7ac0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，筑牢国家生态安全屏障，建设国家生态文明高地，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》《中华人民共和国青藏高原生态保护法》等法律、行政法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_78fb7a790ec8_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，筑牢国家生态安全屏障，建设国家生态文明高地，实现人与自然和谐共生"], some "根据《中华人民共和国湿地保护法》《中华人民共和国青藏高原生态保护法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_78fb7a790ec8_1 (e : Review) :
    linked check_78fb7a790ec8_1 e = true ↔ e.sameVersion = true ∧ check_78fb7a790ec8_1.goals ≠ [] ∧
      (∀ g ∈ check_78fb7a790ec8_1.goals, e.supported g = true) ∧
      (∀ s, check_78fb7a790ec8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_78fb7a790ec8_1.background = some s → e.identified s = true) :=
  linked_iff check_78fb7a790ec8_1 e
set_option maxRecDepth 4096 in
example : tests check_78fb7a790ec8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第一条（节选）　为了维护国家安全和社会公共利益，反对分裂，促进民族团结进步，保障网络信息安全，保护公民、法人和其他组织的合法权益，根据《中华人民共和国网络安全法》《中华人民共和国国家安全法》等有关法律、行政法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_40f5add89353_1 : Rule :=
  ⟨["维护国家安全和社会公共利益，反对分裂，促进民族团结进步，保障网络信息安全，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国网络安全法》《中华人民共和国国家安全法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_40f5add89353_1 (e : Review) :
    linked check_40f5add89353_1 e = true ↔ e.sameVersion = true ∧ check_40f5add89353_1.goals ≠ [] ∧
      (∀ g ∈ check_40f5add89353_1.goals, e.supported g = true) ∧
      (∀ s, check_40f5add89353_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_40f5add89353_1.background = some s → e.identified s = true) :=
  linked_iff check_40f5add89353_1 e
set_option maxRecDepth 4096 in
example : tests check_40f5add89353_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第一条（节选）　为了加强药品管理，保证药品质量，保障公众用药安全和合法权益，保护和促进公众健康，根据《中华人民共和国药品管理法》和《中华人民共和国药品管理法实施条例》等有关法律法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_bcd8c72adc58_1 : Rule :=
  ⟨["加强药品管理，保证药品质量，保障公众用药安全和合法权益，保护和促进公众健康"], some "根据《中华人民共和国药品管理法》和《中华人民共和国药品管理法实施条例》等有关法律法规", some "结合自治区实际"⟩
theorem rule_bcd8c72adc58_1 (e : Review) :
    linked check_bcd8c72adc58_1 e = true ↔ e.sameVersion = true ∧ check_bcd8c72adc58_1.goals ≠ [] ∧
      (∀ g ∈ check_bcd8c72adc58_1.goals, e.supported g = true) ∧
      (∀ s, check_bcd8c72adc58_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bcd8c72adc58_1.background = some s → e.identified s = true) :=
  linked_iff check_bcd8c72adc58_1 e
set_option maxRecDepth 4096 in
example : tests check_bcd8c72adc58_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
