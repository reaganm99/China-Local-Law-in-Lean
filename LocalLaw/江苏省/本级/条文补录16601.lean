import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第一条（节选）　为了传承和发展中医药，弘扬中医药文化，保障和促进中医药事业及产业发展，保护人民健康，根据《中华人民共和国中医药法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ce5961234a58_1 : Rule :=
  ⟨["传承和发展中医药，弘扬中医药文化，保障和促进中医药事业及产业发展，保护人民健康"], some "根据《中华人民共和国中医药法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_ce5961234a58_1 (e : Review) :
    linked check_ce5961234a58_1 e = true ↔ e.sameVersion = true ∧ check_ce5961234a58_1.goals ≠ [] ∧
      (∀ g ∈ check_ce5961234a58_1.goals, e.supported g = true) ∧
      (∀ s, check_ce5961234a58_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ce5961234a58_1.background = some s → e.identified s = true) :=
  linked_iff check_ce5961234a58_1 e
set_option maxRecDepth 4096 in
example : tests check_ce5961234a58_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第一条（节选）　为了预防和处理中小学生人身伤害事故，保护中小学生的合法权益，维护正常的教育教学秩序，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_14effadbe613_1 : Rule :=
  ⟨["预防和处理中小学生人身伤害事故，保护中小学生的合法权益，维护正常的教育教学秩序"], some "根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_14effadbe613_1 (e : Review) :
    linked check_14effadbe613_1 e = true ↔ e.sameVersion = true ∧ check_14effadbe613_1.goals ≠ [] ∧
      (∀ g ∈ check_14effadbe613_1.goals, e.supported g = true) ∧
      (∀ s, check_14effadbe613_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_14effadbe613_1.background = some s → e.identified s = true) :=
  linked_iff check_14effadbe613_1 e
set_option maxRecDepth 4096 in
example : tests check_14effadbe613_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第一条（节选）　为了规范企业、事业单位（以下简称单位）内部治安保卫工作，加强单位内部安全防范，保护人身、财产安全和公共安全，维护单位的正常工作秩序，根据国务院《企业事业单位内部治安保卫条例》《保安服务管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_dfb792b14ae0_1 : Rule :=
  ⟨["规范企业、事业单位（以下简称单位）内部治安保卫工作，加强单位内部安全防范，保护人身、财产安全和公共安全，维护单位的正常工作秩序"], some "根据国务院《企业事业单位内部治安保卫条例》《保安服务管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_dfb792b14ae0_1 (e : Review) :
    linked check_dfb792b14ae0_1 e = true ↔ e.sameVersion = true ∧ check_dfb792b14ae0_1.goals ≠ [] ∧
      (∀ g ∈ check_dfb792b14ae0_1.goals, e.supported g = true) ∧
      (∀ s, check_dfb792b14ae0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dfb792b14ae0_1.background = some s → e.identified s = true) :=
  linked_iff check_dfb792b14ae0_1 e
set_option maxRecDepth 4096 in
example : tests check_dfb792b14ae0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，弘扬社会主义核心价值观，根据《中华人民共和国反家庭暴力法》等法律，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_dd8c7fba045f_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，弘扬社会主义核心价值观"], some "根据《中华人民共和国反家庭暴力法》等法律", some "结合本省实际"⟩
theorem rule_dd8c7fba045f_1 (e : Review) :
    linked check_dd8c7fba045f_1 e = true ↔ e.sameVersion = true ∧ check_dd8c7fba045f_1.goals ≠ [] ∧
      (∀ g ∈ check_dd8c7fba045f_1.goals, e.supported g = true) ∧
      (∀ s, check_dd8c7fba045f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dd8c7fba045f_1.background = some s → e.identified s = true) :=
  linked_iff check_dd8c7fba045f_1 e
set_option maxRecDepth 4096 in
example : tests check_dd8c7fba045f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第一条（节选）　为了加强水域治安管理，维护水域治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益，根据《中华人民共和国治安管理处罚法》、国务院《企业事业单位内部治安保卫条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_0ff3dfd51d73_1 : Rule :=
  ⟨["加强水域治安管理，维护水域治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国治安管理处罚法》、国务院《企业事业单位内部治安保卫条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_0ff3dfd51d73_1 (e : Review) :
    linked check_0ff3dfd51d73_1 e = true ↔ e.sameVersion = true ∧ check_0ff3dfd51d73_1.goals ≠ [] ∧
      (∀ g ∈ check_0ff3dfd51d73_1.goals, e.supported g = true) ∧
      (∀ s, check_0ff3dfd51d73_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0ff3dfd51d73_1.background = some s → e.identified s = true) :=
  linked_iff check_0ff3dfd51d73_1 e
set_option maxRecDepth 4096 in
example : tests check_0ff3dfd51d73_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第一条（节选）　为了加强水库管理与保护，保障人民生命财产安全和水资源有效供给，维护水库生态环境，规范水库的开发利用，发挥水库综合效益，促进经济社会可持续发展，根据《中华人民共和国水法》《中华人民共和国防洪法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d62f180aa3a4_1 : Rule :=
  ⟨["加强水库管理与保护，保障人民生命财产安全和水资源有效供给，维护水库生态环境，规范水库的开发利用，发挥水库综合效益，促进经济社会可持续发展"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_d62f180aa3a4_1 (e : Review) :
    linked check_d62f180aa3a4_1 e = true ↔ e.sameVersion = true ∧ check_d62f180aa3a4_1.goals ≠ [] ∧
      (∀ g ∈ check_d62f180aa3a4_1.goals, e.supported g = true) ∧
      (∀ s, check_d62f180aa3a4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d62f180aa3a4_1.background = some s → e.identified s = true) :=
  linked_iff check_d62f180aa3a4_1 e
set_option maxRecDepth 4096 in
example : tests check_d62f180aa3a4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第一条（节选）　为了加强水文管理，规范水文工作，发展水文事业，为开发、利用、节约、保护水资源和防灾减灾服务，促进经济社会的可持续发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水文条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ea3356327426_1 : Rule :=
  ⟨["加强水文管理，规范水文工作，发展水文事业，为开发、利用、节约、保护水资源和防灾减灾服务，促进经济社会的可持续发展"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水文条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_ea3356327426_1 (e : Review) :
    linked check_ea3356327426_1 e = true ↔ e.sameVersion = true ∧ check_ea3356327426_1.goals ≠ [] ∧
      (∀ g ∈ check_ea3356327426_1.goals, e.supported g = true) ∧
      (∀ s, check_ea3356327426_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ea3356327426_1.background = some s → e.identified s = true) :=
  linked_iff check_ea3356327426_1 e
set_option maxRecDepth 4096 in
example : tests check_ea3356327426_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第一条（节选）　为了加强河道管理和保护，规范开发利用，保障防洪和供水安全，改善水生态环境，发挥河道的综合效益，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8acff79b0580_1 : Rule :=
  ⟨["加强河道管理和保护，规范开发利用，保障防洪和供水安全，改善水生态环境，发挥河道的综合效益"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_8acff79b0580_1 (e : Review) :
    linked check_8acff79b0580_1 e = true ↔ e.sameVersion = true ∧ check_8acff79b0580_1.goals ≠ [] ∧
      (∀ g ∈ check_8acff79b0580_1.goals, e.supported g = true) ∧
      (∀ s, check_8acff79b0580_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8acff79b0580_1.background = some s → e.identified s = true) :=
  linked_iff check_8acff79b0580_1 e
set_option maxRecDepth 4096 in
example : tests check_8acff79b0580_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第一条（节选）　为了加强洪泽湖保护，促进资源科学利用，保障防洪、供水、生态安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5e510dac9013_1 : Rule :=
  ⟨["加强洪泽湖保护，促进资源科学利用，保障防洪、供水、生态安全"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_5e510dac9013_1 (e : Review) :
    linked check_5e510dac9013_1 e = true ↔ e.sameVersion = true ∧ check_5e510dac9013_1.goals ≠ [] ∧
      (∀ g ∈ check_5e510dac9013_1.goals, e.supported g = true) ∧
      (∀ s, check_5e510dac9013_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5e510dac9013_1.background = some s → e.identified s = true) :=
  linked_iff check_5e510dac9013_1 e
set_option maxRecDepth 4096 in
example : tests check_5e510dac9013_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第一条（节选）　为了加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息为经济建设、国防建设、社会发展和生态保护服务，维护地理信息安全，根据《中华人民共和国测绘法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_c6c452e0011e_1 : Rule :=
  ⟨["加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息为经济建设、国防建设、社会发展和生态保护服务，维护地理信息安全"], some "根据《中华人民共和国测绘法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_c6c452e0011e_1 (e : Review) :
    linked check_c6c452e0011e_1 e = true ↔ e.sameVersion = true ∧ check_c6c452e0011e_1.goals ≠ [] ∧
      (∀ g ∈ check_c6c452e0011e_1.goals, e.supported g = true) ∧
      (∀ s, check_c6c452e0011e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c6c452e0011e_1.background = some s → e.identified s = true) :=
  linked_iff check_c6c452e0011e_1 e
set_option maxRecDepth 4096 in
example : tests check_c6c452e0011e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第一条（节选）　为了加强湖泊保护，有效发挥湖泊功能，合理利用湖泊资源，维护湖泊生态环境，防治水害，根据《中华人民共和国水法》、《中华人民共和国防洪法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d6e230d5e98c_1 : Rule :=
  ⟨["加强湖泊保护，有效发挥湖泊功能，合理利用湖泊资源，维护湖泊生态环境，防治水害"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_d6e230d5e98c_1 (e : Review) :
    linked check_d6e230d5e98c_1 e = true ↔ e.sameVersion = true ∧ check_d6e230d5e98c_1.goals ≠ [] ∧
      (∀ g ∈ check_d6e230d5e98c_1.goals, e.supported g = true) ∧
      (∀ s, check_d6e230d5e98c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d6e230d5e98c_1.background = some s → e.identified s = true) :=
  linked_iff check_d6e230d5e98c_1 e
set_option maxRecDepth 4096 in
example : tests check_d6e230d5e98c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，建设人与自然和谐共生的美丽江苏，根据《中华人民共和国湿地保护法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_76bd6ac33b75_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，建设人与自然和谐共生的美丽江苏"], some "根据《中华人民共和国湿地保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_76bd6ac33b75_1 (e : Review) :
    linked check_76bd6ac33b75_1 e = true ↔ e.sameVersion = true ∧ check_76bd6ac33b75_1.goals ≠ [] ∧
      (∀ g ∈ check_76bd6ac33b75_1.goals, e.supported g = true) ∧
      (∀ s, check_76bd6ac33b75_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_76bd6ac33b75_1.background = some s → e.identified s = true) :=
  linked_iff check_76bd6ac33b75_1 e
set_option maxRecDepth 4096 in
example : tests check_76bd6ac33b75_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第一条（节选）　为了保护生物多样性，推进生态文明建设，以高品质生态环境支撑高质量发展，全面推进美丽江苏建设，实现人与自然和谐共生，根据有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_022ee3b00685_1 : Rule :=
  ⟨["保护生物多样性，推进生态文明建设，以高品质生态环境支撑高质量发展，全面推进美丽江苏建设，实现人与自然和谐共生"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_022ee3b00685_1 (e : Review) :
    linked check_022ee3b00685_1 e = true ↔ e.sameVersion = true ∧ check_022ee3b00685_1.goals ≠ [] ∧
      (∀ g ∈ check_022ee3b00685_1.goals, e.supported g = true) ∧
      (∀ s, check_022ee3b00685_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_022ee3b00685_1.background = some s → e.identified s = true) :=
  linked_iff check_022ee3b00685_1 e
set_option maxRecDepth 4096 in
example : tests check_022ee3b00685_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
