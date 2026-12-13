import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第一条（节选）　为了保障和促进中国—马来西亚钦州产业园区开发建设，发挥其在服务“一带一路”建设、推进中国—东盟合作中的示范引导作用，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d28d182bb973_1 : Rule :=
  ⟨["保障和促进中国—马来西亚钦州产业园区开发建设", "发挥其在服务“一带一路”建设、推进中国—东盟合作中的示范引导作用"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_d28d182bb973_1 (e : Review) :
    linked check_d28d182bb973_1 e = true ↔ e.sameVersion = true ∧ check_d28d182bb973_1.goals ≠ [] ∧
      (∀ g ∈ check_d28d182bb973_1.goals, e.supported g = true) ∧
      (∀ s, check_d28d182bb973_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d28d182bb973_1.background = some s → e.identified s = true) :=
  linked_iff check_d28d182bb973_1 e
set_option maxRecDepth 4096 in
example : tests check_d28d182bb973_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第一条（节选）　为了加快广西北部湾经济区建设，保障和促进广西北部湾经济区高水平开放高质量发展，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2448ebc1a6ee_1 : Rule :=
  ⟨["加快广西北部湾经济区建设", "保障和促进广西北部湾经济区高水平开放高质量发展"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_2448ebc1a6ee_1 (e : Review) :
    linked check_2448ebc1a6ee_1 e = true ↔ e.sameVersion = true ∧ check_2448ebc1a6ee_1.goals ≠ [] ∧
      (∀ g ∈ check_2448ebc1a6ee_1.goals, e.supported g = true) ∧
      (∀ s, check_2448ebc1a6ee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2448ebc1a6ee_1.background = some s → e.identified s = true) :=
  linked_iff check_2448ebc1a6ee_1 e
set_option maxRecDepth 4096 in
example : tests check_2448ebc1a6ee_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第一条（节选）　为了加强专利保护和管理，激励发明创造，推动创新成果的应用，促进科学技术进步和经济社会发展，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_eff5ff5e8164_1 : Rule :=
  ⟨["加强专利保护和管理", "激励发明创造", "推动创新成果的应用", "促进科学技术进步和经济社会发展"], some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_eff5ff5e8164_1 (e : Review) :
    linked check_eff5ff5e8164_1 e = true ↔ e.sameVersion = true ∧ check_eff5ff5e8164_1.goals ≠ [] ∧
      (∀ g ∈ check_eff5ff5e8164_1.goals, e.supported g = true) ∧
      (∀ s, check_eff5ff5e8164_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eff5ff5e8164_1.background = some s → e.identified s = true) :=
  linked_iff check_eff5ff5e8164_1 e
set_option maxRecDepth 4096 in
example : tests check_eff5ff5e8164_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第一条（节选）　为保护个体工商户的合法权益，规范个体工商户管理，促进个体经济发展，根据有关法律、行政法规规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7dfbe8463b86_1 : Rule :=
  ⟨["保护个体工商户的合法权益", "规范个体工商户管理", "促进个体经济发展"], some "根据有关法律、行政法规规定", some "结合本自治区实际"⟩
theorem rule_7dfbe8463b86_1 (e : Review) :
    linked check_7dfbe8463b86_1 e = true ↔ e.sameVersion = true ∧ check_7dfbe8463b86_1.goals ≠ [] ∧
      (∀ g ∈ check_7dfbe8463b86_1.goals, e.supported g = true) ∧
      (∀ s, check_7dfbe8463b86_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7dfbe8463b86_1.background = some s → e.identified s = true) :=
  linked_iff check_7dfbe8463b86_1 e
set_option maxRecDepth 4096 in
example : tests check_7dfbe8463b86_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第一条（节选）　为了优化中小企业发展环境，维护中小企业合法权益，支持中小企业创业创新、因地制宜发展新质生产力，促进中小企业健康发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1d5c2d7c2c8b_1 : Rule :=
  ⟨["优化中小企业发展环境", "维护中小企业合法权益", "支持中小企业创业创新、因地制宜发展新质生产力", "促进中小企业健康发展", "扩大城乡就业", "发挥中小企业在国民经济和社会发展中的重要作用"], some "根据《中华人民共和国中小企业促进法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_1d5c2d7c2c8b_1 (e : Review) :
    linked check_1d5c2d7c2c8b_1 e = true ↔ e.sameVersion = true ∧ check_1d5c2d7c2c8b_1.goals ≠ [] ∧
      (∀ g ∈ check_1d5c2d7c2c8b_1.goals, e.supported g = true) ∧
      (∀ s, check_1d5c2d7c2c8b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1d5c2d7c2c8b_1.background = some s → e.identified s = true) :=
  linked_iff check_1d5c2d7c2c8b_1 e
set_option maxRecDepth 4096 in
example : tests check_1d5c2d7c2c8b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第一条（节选）　为了加强乡、民族乡、镇人民代表大会的工作，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d4a1151fe19d_1 : Rule :=
  ⟨["加强乡、民族乡、镇人民代表大会的工作"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定", some "结合本自治区实际"⟩
theorem rule_d4a1151fe19d_1 (e : Review) :
    linked check_d4a1151fe19d_1 e = true ↔ e.sameVersion = true ∧ check_d4a1151fe19d_1.goals ≠ [] ∧
      (∀ g ∈ check_d4a1151fe19d_1.goals, e.supported g = true) ∧
      (∀ s, check_d4a1151fe19d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4a1151fe19d_1.background = some s → e.identified s = true) :=
  linked_iff check_d4a1151fe19d_1 e
set_option maxRecDepth 4096 in
example : tests check_d4a1151fe19d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快实现农业农村现代化，根据《中华人民共和国乡村振兴促进法》和其他有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0abd633ae6c7_1 : Rule :=
  ⟨["全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", "加快实现农业农村现代化"], some "根据《中华人民共和国乡村振兴促进法》和其他有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_0abd633ae6c7_1 (e : Review) :
    linked check_0abd633ae6c7_1 e = true ↔ e.sameVersion = true ∧ check_0abd633ae6c7_1.goals ≠ [] ∧
      (∀ g ∈ check_0abd633ae6c7_1.goals, e.supported g = true) ∧
      (∀ s, check_0abd633ae6c7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0abd633ae6c7_1.background = some s → e.identified s = true) :=
  linked_iff check_0abd633ae6c7_1 e
set_option maxRecDepth 4096 in
example : tests check_0abd633ae6c7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第一条（节选）　为了加强乡村规划建设管理，改善乡村人居环境，促进乡村振兴，推动城乡融合发展，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《中华人民共和国土地管理法》等法律，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0506156c8070_1 : Rule :=
  ⟨["加强乡村规划建设管理", "改善乡村人居环境", "促进乡村振兴", "推动城乡融合发展"], some "根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《中华人民共和国土地管理法》等法律", some "结合本自治区实际"⟩
theorem rule_0506156c8070_1 (e : Review) :
    linked check_0506156c8070_1 e = true ↔ e.sameVersion = true ∧ check_0506156c8070_1.goals ≠ [] ∧
      (∀ g ∈ check_0506156c8070_1.goals, e.supported g = true) ∧
      (∀ s, check_0506156c8070_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0506156c8070_1.background = some s → e.identified s = true) :=
  linked_iff check_0506156c8070_1 e
set_option maxRecDepth 4096 in
example : tests check_0506156c8070_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第一条（节选）　为了加强对产品质量的监督管理，提高产品质量水平，明确产品质量责任，保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》等有关法律、行政法规的规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b689571f0aea_1 : Rule :=
  ⟨["加强对产品质量的监督管理", "提高产品质量水平", "明确产品质量责任", "保护消费者的合法权益", "维护社会经济秩序"], some "根据《中华人民共和国产品质量法》等有关法律、行政法规的规定", some "结合本自治区实际"⟩
theorem rule_b689571f0aea_1 (e : Review) :
    linked check_b689571f0aea_1 e = true ↔ e.sameVersion = true ∧ check_b689571f0aea_1.goals ≠ [] ∧
      (∀ g ∈ check_b689571f0aea_1.goals, e.supported g = true) ∧
      (∀ s, check_b689571f0aea_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b689571f0aea_1.background = some s → e.identified s = true) :=
  linked_iff check_b689571f0aea_1 e
set_option maxRecDepth 4096 in
example : tests check_b689571f0aea_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第一条（节选）　为了培育和发展人力资源市场，规范人力资源市场活动，促进人力资源合理流动和优化配置，促进就业创业，推动人力资源服务业高质量发展，根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9384ca51bc0b_1 : Rule :=
  ⟨["培育和发展人力资源市场", "规范人力资源市场活动", "促进人力资源合理流动和优化配置", "促进就业创业", "推动人力资源服务业高质量发展"], some "根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_9384ca51bc0b_1 (e : Review) :
    linked check_9384ca51bc0b_1 e = true ↔ e.sameVersion = true ∧ check_9384ca51bc0b_1.goals ≠ [] ∧
      (∀ g ∈ check_9384ca51bc0b_1.goals, e.supported g = true) ∧
      (∀ s, check_9384ca51bc0b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9384ca51bc0b_1.background = some s → e.identified s = true) :=
  linked_iff check_9384ca51bc0b_1 e
set_option maxRecDepth 4096 in
example : tests check_9384ca51bc0b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第一条（节选）　为了保障自治区人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，提高代表建议、批评和意见办理工作质量，更好发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律和有关规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0dc394c97bb9_1 : Rule :=
  ⟨["保障自治区人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "提高代表建议、批评和意见办理工作质量", "更好发挥代表作用"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律和有关规定", some "结合本自治区实际"⟩
theorem rule_0dc394c97bb9_1 (e : Review) :
    linked check_0dc394c97bb9_1 e = true ↔ e.sameVersion = true ∧ check_0dc394c97bb9_1.goals ≠ [] ∧
      (∀ g ∈ check_0dc394c97bb9_1.goals, e.supported g = true) ∧
      (∀ s, check_0dc394c97bb9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0dc394c97bb9_1.background = some s → e.identified s = true) :=
  linked_iff check_0dc394c97bb9_1 e
set_option maxRecDepth 4096 in
example : tests check_0dc394c97bb9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第一条（节选）　为了坚持和发展全过程人民民主，保证自治区人民代表大会代表（以下简称代表）依法进行视察活动，提高视察的质量，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律、法规，结合本自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_617d30719cef_1 : Rule :=
  ⟨["坚持和发展全过程人民民主", "保证自治区人民代表大会代表（以下简称代表）依法进行视察活动", "提高视察的质量"], some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律、法规", some "结合本自治区实际"⟩
theorem rule_617d30719cef_1 (e : Review) :
    linked check_617d30719cef_1 e = true ↔ e.sameVersion = true ∧ check_617d30719cef_1.goals ≠ [] ∧
      (∀ g ∈ check_617d30719cef_1.goals, e.supported g = true) ∧
      (∀ s, check_617d30719cef_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_617d30719cef_1.background = some s → e.identified s = true) :=
  linked_iff check_617d30719cef_1 e
set_option maxRecDepth 4096 in
example : tests check_617d30719cef_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第一条（节选）　为了保障自治区人民代表大会代表（以下简称代表）依法行使提出议案的职权，做好代表议案工作,发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律的有关规定，结合本自治区实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_e269e9779c04_1 : Rule :=
  ⟨["保障自治区人民代表大会代表（以下简称代表）依法行使提出议案的职权", "做好代表议案工作", "发挥代表作用"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律的有关规定", some "结合本自治区实际"⟩
theorem rule_e269e9779c04_1 (e : Review) :
    linked check_e269e9779c04_1 e = true ↔ e.sameVersion = true ∧ check_e269e9779c04_1.goals ≠ [] ∧
      (∀ g ∈ check_e269e9779c04_1.goals, e.supported g = true) ∧
      (∀ s, check_e269e9779c04_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e269e9779c04_1.background = some s → e.identified s = true) :=
  linked_iff check_e269e9779c04_1 e
set_option maxRecDepth 4096 in
example : tests check_e269e9779c04_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第一条（节选）　为了规范自治区人民代表大会常务委员会（以下简称常委会）人事任免工作，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定，结合工作实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_5b669e38535e_1 : Rule :=
  ⟨["规范自治区人民代表大会常务委员会（以下简称常委会）人事任免工作"], some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定", some "结合工作实际"⟩
theorem rule_5b669e38535e_1 (e : Review) :
    linked check_5b669e38535e_1 e = true ↔ e.sameVersion = true ∧ check_5b669e38535e_1.goals ≠ [] ∧
      (∀ g ∈ check_5b669e38535e_1.goals, e.supported g = true) ∧
      (∀ s, check_5b669e38535e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5b669e38535e_1.background = some s → e.identified s = true) :=
  linked_iff check_5b669e38535e_1 e
set_option maxRecDepth 4096 in
example : tests check_5b669e38535e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第一条（节选）　为了加强自治区人民代表大会常务委员会（以下简称常委会）同自治区人民代表大会代表（以下简称代表）的联系，支持和保障代表依法行使职权，发挥代表在发展全过程人民民主中的作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关规定，结合工作实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_254c8ffc1a27_1 : Rule :=
  ⟨["加强自治区人民代表大会常务委员会（以下简称常委会）同自治区人民代表大会代表（以下简称代表）的联系", "支持和保障代表依法行使职权", "发挥代表在发展全过程人民民主中的作用"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关规定", some "结合工作实际"⟩
theorem rule_254c8ffc1a27_1 (e : Review) :
    linked check_254c8ffc1a27_1 e = true ↔ e.sameVersion = true ∧ check_254c8ffc1a27_1.goals ≠ [] ∧
      (∀ g ∈ check_254c8ffc1a27_1.goals, e.supported g = true) ∧
      (∀ s, check_254c8ffc1a27_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_254c8ffc1a27_1.background = some s → e.identified s = true) :=
  linked_iff check_254c8ffc1a27_1 e
set_option maxRecDepth 4096 in
example : tests check_254c8ffc1a27_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第一条（节选）　为了健全自治区人民代表大会常务委员会（以下简称常委会）的议事程序，保障和规范其行使职权，根据宪法和法律的有关规定，结合工作实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_20a0ab9dc7a3_1 : Rule :=
  ⟨["健全自治区人民代表大会常务委员会（以下简称常委会）的议事程序", "保障和规范其行使职权"], some "根据宪法和法律的有关规定", some "结合工作实际"⟩
theorem rule_20a0ab9dc7a3_1 (e : Review) :
    linked check_20a0ab9dc7a3_1 e = true ↔ e.sameVersion = true ∧ check_20a0ab9dc7a3_1.goals ≠ [] ∧
      (∀ g ∈ check_20a0ab9dc7a3_1.goals, e.supported g = true) ∧
      (∀ s, check_20a0ab9dc7a3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_20a0ab9dc7a3_1.background = some s → e.identified s = true) :=
  linked_iff check_20a0ab9dc7a3_1 e
set_option maxRecDepth 4096 in
example : tests check_20a0ab9dc7a3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第一条（节选）　为了推动和规范企业工资集体协商，维护职工和企业的合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_666f3d3ea3ae_1 : Rule :=
  ⟨["推动和规范企业工资集体协商", "维护职工和企业的合法权益", "促进劳动关系和谐稳定"], some "根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_666f3d3ea3ae_1 (e : Review) :
    linked check_666f3d3ea3ae_1 e = true ↔ e.sameVersion = true ∧ check_666f3d3ea3ae_1.goals ≠ [] ∧
      (∀ g ∈ check_666f3d3ea3ae_1.goals, e.supported g = true) ∧
      (∀ s, check_666f3d3ea3ae_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_666f3d3ea3ae_1.background = some s → e.identified s = true) :=
  linked_iff check_666f3d3ea3ae_1 e
set_option maxRecDepth 4096 in
example : tests check_666f3d3ea3ae_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第一条（节选）　为了推进企业投资项目承诺制的实施，深化投资审批制度改革，落实企业投资主体地位，提升投资和建设便利度，优化营商环境，激发社会投资活力，根据有关法律、行政法规，结合本自治区实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_971ee6c30b3c_1 : Rule :=
  ⟨["推进企业投资项目承诺制的实施", "深化投资审批制度改革", "落实企业投资主体地位", "提升投资和建设便利度", "优化营商环境", "激发社会投资活力"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_971ee6c30b3c_1 (e : Review) :
    linked check_971ee6c30b3c_1 e = true ↔ e.sameVersion = true ∧ check_971ee6c30b3c_1.goals ≠ [] ∧
      (∀ g ∈ check_971ee6c30b3c_1.goals, e.supported g = true) ∧
      (∀ s, check_971ee6c30b3c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_971ee6c30b3c_1.background = some s → e.identified s = true) :=
  linked_iff check_971ee6c30b3c_1 e
set_option maxRecDepth 4096 in
example : tests check_971ee6c30b3c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第一条（节选）　为了保障企业职工依法行使民主管理权利，维护职工合法权益，建立和谐的劳动关系，促进企业发展，依据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b25e711425e5_1 : Rule :=
  ⟨["保障企业职工依法行使民主管理权利", "维护职工合法权益", "建立和谐的劳动关系", "促进企业发展"], some "依据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_b25e711425e5_1 (e : Review) :
    linked check_b25e711425e5_1 e = true ↔ e.sameVersion = true ∧ check_b25e711425e5_1.goals ≠ [] ∧
      (∀ g ∈ check_b25e711425e5_1.goals, e.supported g = true) ∧
      (∀ s, check_b25e711425e5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b25e711425e5_1.background = some s → e.identified s = true) :=
  linked_iff check_b25e711425e5_1 e
set_option maxRecDepth 4096 in
example : tests check_b25e711425e5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，推动经济社会高质量发展，根据国务院《优化营商环境条例》，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_07de1756cc35_1 : Rule :=
  ⟨["持续优化营商环境", "激发市场主体活力", "推动经济社会高质量发展"], some "根据国务院《优化营商环境条例》", some "结合本自治区实际"⟩
theorem rule_07de1756cc35_1 (e : Review) :
    linked check_07de1756cc35_1 e = true ↔ e.sameVersion = true ∧ check_07de1756cc35_1.goals ≠ [] ∧
      (∀ g ∈ check_07de1756cc35_1.goals, e.supported g = true) ∧
      (∀ s, check_07de1756cc35_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_07de1756cc35_1.background = some s → e.identified s = true) :=
  linked_iff check_07de1756cc35_1 e
set_option maxRecDepth 4096 in
example : tests check_07de1756cc35_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第一条（节选）　为了加强体育场地的建设和管理，发展体育事业，增强人民体质，促进社会主义精神文明和物质文明建设，根据国家有关规定，结合本自治区实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ad8573023733_1 : Rule :=
  ⟨["加强体育场地的建设和管理", "发展体育事业", "增强人民体质", "促进社会主义精神文明和物质文明建设"], some "根据国家有关规定", some "结合本自治区实际情况"⟩
theorem rule_ad8573023733_1 (e : Review) :
    linked check_ad8573023733_1 e = true ↔ e.sameVersion = true ∧ check_ad8573023733_1.goals ≠ [] ∧
      (∀ g ∈ check_ad8573023733_1.goals, e.supported g = true) ∧
      (∀ s, check_ad8573023733_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ad8573023733_1.background = some s → e.identified s = true) :=
  linked_iff check_ad8573023733_1 e
set_option maxRecDepth 4096 in
example : tests check_ad8573023733_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第一条（节选）　为了规范体育经营活动，维护体育经营者和消费者的合法权益，促进体育产业的发展，根据《中华人民共和国体育法》等有关法律、法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_97341722720b_1 : Rule :=
  ⟨["规范体育经营活动", "维护体育经营者和消费者的合法权益", "促进体育产业的发展"], some "根据《中华人民共和国体育法》等有关法律、法规", some "结合本自治区实际"⟩
theorem rule_97341722720b_1 (e : Review) :
    linked check_97341722720b_1 e = true ↔ e.sameVersion = true ∧ check_97341722720b_1.goals ≠ [] ∧
      (∀ g ∈ check_97341722720b_1.goals, e.supported g = true) ∧
      (∀ s, check_97341722720b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_97341722720b_1.background = some s → e.identified s = true) :=
  linked_iff check_97341722720b_1 e
set_option maxRecDepth 4096 in
example : tests check_97341722720b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第一条（节选）　为促进散装水泥、预拌混凝土、预拌砂浆的发展和应用，提高建设工程质量，节约资源，减少污染，保护和改善环境，根据《中华人民共和国循环经济促进法》、《中华人民共和国清洁生产促进法》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bb61ac1fccbc_1 : Rule :=
  ⟨["促进散装水泥、预拌混凝土、预拌砂浆的发展和应用", "提高建设工程质量", "节约资源", "减少污染", "保护和改善环境"], some "根据《中华人民共和国循环经济促进法》、《中华人民共和国清洁生产促进法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_bb61ac1fccbc_1 (e : Review) :
    linked check_bb61ac1fccbc_1 e = true ↔ e.sameVersion = true ∧ check_bb61ac1fccbc_1.goals ≠ [] ∧
      (∀ g ∈ check_bb61ac1fccbc_1.goals, e.supported g = true) ∧
      (∀ s, check_bb61ac1fccbc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bb61ac1fccbc_1.background = some s → e.identified s = true) :=
  linked_iff check_bb61ac1fccbc_1 e
set_option maxRecDepth 4096 in
example : tests check_bb61ac1fccbc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第一条（节选）　为保障公民举报国家机关和国家工作人员的违纪、违法行为的权利，根据《中华人民共和国宪法》第四十一条和法律的有关规定，结合本自治区实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_971a5fdc17ba_1 : Rule :=
  ⟨["保障公民举报国家机关和国家工作人员的违纪、违法行为的权利"], some "根据《中华人民共和国宪法》第四十一条和法律的有关规定", some "结合本自治区实际情况"⟩
theorem rule_971a5fdc17ba_1 (e : Review) :
    linked check_971a5fdc17ba_1 e = true ↔ e.sameVersion = true ∧ check_971a5fdc17ba_1.goals ≠ [] ∧
      (∀ g ∈ check_971a5fdc17ba_1.goals, e.supported g = true) ∧
      (∀ s, check_971a5fdc17ba_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_971a5fdc17ba_1.background = some s → e.identified s = true) :=
  linked_iff check_971a5fdc17ba_1 e
set_option maxRecDepth 4096 in
example : tests check_971a5fdc17ba_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第一条（节选）　为了规范六堡茶生产，提升六堡茶品质，促进六堡茶产业高质量发展，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8100787380ef_1 : Rule :=
  ⟨["规范六堡茶生产", "提升六堡茶品质", "促进六堡茶产业高质量发展"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_8100787380ef_1 (e : Review) :
    linked check_8100787380ef_1 e = true ↔ e.sameVersion = true ∧ check_8100787380ef_1.goals ≠ [] ∧
      (∀ g ∈ check_8100787380ef_1.goals, e.supported g = true) ∧
      (∀ s, check_8100787380ef_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8100787380ef_1.background = some s → e.identified s = true) :=
  linked_iff check_8100787380ef_1 e
set_option maxRecDepth 4096 in
example : tests check_8100787380ef_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第一条（节选）　为了积极应对人口老龄化，规范养老服务工作，健全养老服务体系，优化养老服务有效供给，满足老年人多样化、多层次养老服务需求，促进养老服务高质量发展，根据《中华人民共和国老年人权益保障法》等法律和有关行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9d2660b36a4d_1 : Rule :=
  ⟨["积极应对人口老龄化", "规范养老服务工作", "健全养老服务体系", "优化养老服务有效供给", "满足老年人多样化、多层次养老服务需求", "促进养老服务高质量发展"], some "根据《中华人民共和国老年人权益保障法》等法律和有关行政法规", some "结合本自治区实际"⟩
theorem rule_9d2660b36a4d_1 (e : Review) :
    linked check_9d2660b36a4d_1 e = true ↔ e.sameVersion = true ∧ check_9d2660b36a4d_1.goals ≠ [] ∧
      (∀ g ∈ check_9d2660b36a4d_1.goals, e.supported g = true) ∧
      (∀ s, check_9d2660b36a4d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9d2660b36a4d_1.background = some s → e.identified s = true) :=
  linked_iff check_9d2660b36a4d_1 e
set_option maxRecDepth 4096 in
example : tests check_9d2660b36a4d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第一条（节选）　为了鼓励、扶持农民以及其他从事农业生产经营的组织和个人使用先进适用的农业机械，提高农业生产技术水平，推进农业现代化，根据《中华人民共和国农业机械化促进法》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b059cde410f3_1 : Rule :=
  ⟨["鼓励、扶持农民以及其他从事农业生产经营的组织和个人使用先进适用的农业机械", "提高农业生产技术水平", "推进农业现代化"], some "根据《中华人民共和国农业机械化促进法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_b059cde410f3_1 (e : Review) :
    linked check_b059cde410f3_1 e = true ↔ e.sameVersion = true ∧ check_b059cde410f3_1.goals ≠ [] ∧
      (∀ g ∈ check_b059cde410f3_1.goals, e.supported g = true) ∧
      (∀ s, check_b059cde410f3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b059cde410f3_1.background = some s → e.identified s = true) :=
  linked_iff check_b059cde410f3_1 e
set_option maxRecDepth 4096 in
example : tests check_b059cde410f3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第一条（节选）　为保护和改善农业环境，防治农业环境污染和生态破坏，合理开发和利用农业自然资源，根据《中华人民共和国农业法》、《中华人民共和国环境保护法》和《基本农田保护条例》等有关法律、法规的规定，结合本自治区的实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_38c2bb4ab0e1_1 : Rule :=
  ⟨["保护和改善农业环境", "防治农业环境污染和生态破坏", "合理开发和利用农业自然资源"], some "根据《中华人民共和国农业法》、《中华人民共和国环境保护法》和《基本农田保护条例》等有关法律、法规的规定", some "结合本自治区的实际"⟩
theorem rule_38c2bb4ab0e1_1 (e : Review) :
    linked check_38c2bb4ab0e1_1 e = true ↔ e.sameVersion = true ∧ check_38c2bb4ab0e1_1.goals ≠ [] ∧
      (∀ g ∈ check_38c2bb4ab0e1_1.goals, e.supported g = true) ∧
      (∀ s, check_38c2bb4ab0e1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_38c2bb4ab0e1_1.background = some s → e.identified s = true) :=
  linked_iff check_38c2bb4ab0e1_1 e
set_option maxRecDepth 4096 in
example : tests check_38c2bb4ab0e1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第一条（节选）　为了规范农村供水用水活动,维护供水用水双方的合法权益,改善农村饮用水条件,保障农村饮用水安全,全面推进乡村振兴,根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、行政法规,结合本自治区实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_a762b80d8c52_1 : Rule :=
  ⟨["规范农村供水用水活动", "维护供水用水双方的合法权益", "改善农村饮用水条件", "保障农村饮用水安全", "全面推进乡村振兴"], some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_a762b80d8c52_1 (e : Review) :
    linked check_a762b80d8c52_1 e = true ↔ e.sameVersion = true ∧ check_a762b80d8c52_1.goals ≠ [] ∧
      (∀ g ∈ check_a762b80d8c52_1.goals, e.supported g = true) ∧
      (∀ s, check_a762b80d8c52_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a762b80d8c52_1.background = some s → e.identified s = true) :=
  linked_iff check_a762b80d8c52_1 e
set_option maxRecDepth 4096 in
example : tests check_a762b80d8c52_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第一条（节选）　为了建好、管好、护好、运营好农村公路，促进农村公路事业发展，全面推进乡村振兴，根据《中华人民共和国公路法》《中华人民共和国道路运输条例》《公路安全保护条例》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b794883fe0ab_1 : Rule :=
  ⟨["建好、管好、护好、运营好农村公路", "促进农村公路事业发展", "全面推进乡村振兴"], some "根据《中华人民共和国公路法》《中华人民共和国道路运输条例》《公路安全保护条例》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_b794883fe0ab_1 (e : Review) :
    linked check_b794883fe0ab_1 e = true ↔ e.sameVersion = true ∧ check_b794883fe0ab_1.goals ≠ [] ∧
      (∀ g ∈ check_b794883fe0ab_1.goals, e.supported g = true) ∧
      (∀ s, check_b794883fe0ab_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b794883fe0ab_1.background = some s → e.identified s = true) :=
  linked_iff check_b794883fe0ab_1 e
set_option maxRecDepth 4096 in
example : tests check_b794883fe0ab_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第一条（节选）　为了加强农村能源建设与管理，合理开发、利用、节约农村能源，保护和改善生态环境，促进我区农业和农村经济的可持续发展，根据国家有关法律、法规的规定，结合我区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_81c1f7a66fad_1 : Rule :=
  ⟨["加强农村能源建设与管理", "合理开发、利用、节约农村能源", "保护和改善生态环境", "促进我区农业和农村经济的可持续发展"], some "根据国家有关法律、法规的规定", some "结合我区实际"⟩
theorem rule_81c1f7a66fad_1 (e : Review) :
    linked check_81c1f7a66fad_1 e = true ↔ e.sameVersion = true ∧ check_81c1f7a66fad_1.goals ≠ [] ∧
      (∀ g ∈ check_81c1f7a66fad_1.goals, e.supported g = true) ∧
      (∀ s, check_81c1f7a66fad_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_81c1f7a66fad_1.background = some s → e.identified s = true) :=
  linked_iff check_81c1f7a66fad_1 e
set_option maxRecDepth 4096 in
example : tests check_81c1f7a66fad_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第一条（节选）　为了稳定以家庭承包经营为基础、统分结合的双层经营体制，加强对农村集体经济承包合同的管理，维护承包合同当事人的合法权益，促进农村经济的发展，根据有关法律、法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3b4bc875ad85_1 : Rule :=
  ⟨["稳定以家庭承包经营为基础、统分结合的双层经营体制", "加强对农村集体经济承包合同的管理", "维护承包合同当事人的合法权益", "促进农村经济的发展"], some "根据有关法律、法规", some "结合本自治区实际"⟩
theorem rule_3b4bc875ad85_1 (e : Review) :
    linked check_3b4bc875ad85_1 e = true ↔ e.sameVersion = true ∧ check_3b4bc875ad85_1.goals ≠ [] ∧
      (∀ g ∈ check_3b4bc875ad85_1.goals, e.supported g = true) ∧
      (∀ s, check_3b4bc875ad85_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3b4bc875ad85_1.background = some s → e.identified s = true) :=
  linked_iff check_3b4bc875ad85_1 e
set_option maxRecDepth 4096 in
example : tests check_3b4bc875ad85_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第一条（节选）　为了加强农村集体资产的管理，保证集体资产的安全，保护集体资产所有者、经营者的合法权益，促进农村集体经济的发展，根据国家有关法律、法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7fdd8cbc6f7a_1 : Rule :=
  ⟨["加强农村集体资产的管理", "保证集体资产的安全", "保护集体资产所有者、经营者的合法权益", "促进农村集体经济的发展"], some "根据国家有关法律、法规", some "结合本自治区实际"⟩
theorem rule_7fdd8cbc6f7a_1 (e : Review) :
    linked check_7fdd8cbc6f7a_1 e = true ↔ e.sameVersion = true ∧ check_7fdd8cbc6f7a_1.goals ≠ [] ∧
      (∀ g ∈ check_7fdd8cbc6f7a_1.goals, e.supported g = true) ∧
      (∀ s, check_7fdd8cbc6f7a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7fdd8cbc6f7a_1.background = some s → e.identified s = true) :=
  linked_iff check_7fdd8cbc6f7a_1 e
set_option maxRecDepth 4096 in
example : tests check_7fdd8cbc6f7a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第一条（节选）　为了保护北海银滩生态环境，规范北海银滩资源开发利用和管理，促进人与自然和谐相处，根据有关法律、行政法规，制定本条例。
制定目的与明列依据核对
-/
def check_a758dd9a3a8e_1 : Rule :=
  ⟨["保护北海银滩生态环境", "规范北海银滩资源开发利用和管理", "促进人与自然和谐相处"], some "根据有关法律、行政法规", none⟩
theorem rule_a758dd9a3a8e_1 (e : Review) :
    linked check_a758dd9a3a8e_1 e = true ↔ e.sameVersion = true ∧ check_a758dd9a3a8e_1.goals ≠ [] ∧
      (∀ g ∈ check_a758dd9a3a8e_1.goals, e.supported g = true) ∧
      (∀ s, check_a758dd9a3a8e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a758dd9a3a8e_1.background = some s → e.identified s = true) :=
  linked_iff check_a758dd9a3a8e_1 e
set_option maxRecDepth 4096 in
example : tests check_a758dd9a3a8e_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第一条（节选）　为了保障社会主义市场经济健康发展，维护市场秩序，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益，根据《中华人民共和国反不正当竞争法》和有关法律、法规的规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1249672d3bd7_1 : Rule :=
  ⟨["保障社会主义市场经济健康发展", "维护市场秩序", "鼓励和保护公平竞争", "制止不正当竞争行为", "保护经营者和消费者的合法权益"], some "根据《中华人民共和国反不正当竞争法》和有关法律、法规的规定", some "结合本自治区实际"⟩
theorem rule_1249672d3bd7_1 (e : Review) :
    linked check_1249672d3bd7_1 e = true ↔ e.sameVersion = true ∧ check_1249672d3bd7_1.goals ≠ [] ∧
      (∀ g ∈ check_1249672d3bd7_1.goals, e.supported g = true) ∧
      (∀ s, check_1249672d3bd7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1249672d3bd7_1.background = some s → e.identified s = true) :=
  linked_iff check_1249672d3bd7_1 e
set_option maxRecDepth 4096 in
example : tests check_1249672d3bd7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第一条（节选）　为了加强对古树名木的保护，推进生态文明建设，传承中华优秀传统文化，根据《中华人民共和国森林法》和国务院《古树名木保护条例》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_84cb87b14cc1_1 : Rule :=
  ⟨["加强对古树名木的保护", "推进生态文明建设", "传承中华优秀传统文化"], some "根据《中华人民共和国森林法》和国务院《古树名木保护条例》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_84cb87b14cc1_1 (e : Review) :
    linked check_84cb87b14cc1_1 e = true ↔ e.sameVersion = true ∧ check_84cb87b14cc1_1.goals ≠ [] ∧
      (∀ g ∈ check_84cb87b14cc1_1.goals, e.supported g = true) ∧
      (∀ s, check_84cb87b14cc1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_84cb87b14cc1_1.background = some s → e.identified s = true) :=
  linked_iff check_84cb87b14cc1_1 e
set_option maxRecDepth 4096 in
example : tests check_84cb87b14cc1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第一条（节选）　为了规范司法鉴定活动，加强对司法鉴定机构和司法鉴定人的管理，促进司法公正，保障当事人的合法权益，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_31a6894971ec_1 : Rule :=
  ⟨["规范司法鉴定活动", "加强对司法鉴定机构和司法鉴定人的管理", "促进司法公正", "保障当事人的合法权益"], some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_31a6894971ec_1 (e : Review) :
    linked check_31a6894971ec_1 e = true ↔ e.sameVersion = true ∧ check_31a6894971ec_1.goals ≠ [] ∧
      (∀ g ∈ check_31a6894971ec_1.goals, e.supported g = true) ∧
      (∀ s, check_31a6894971ec_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_31a6894971ec_1.background = some s → e.identified s = true) :=
  linked_iff check_31a6894971ec_1 e
set_option maxRecDepth 4096 in
example : tests check_31a6894971ec_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第一条（节选）　为实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法），结合本自治区实际，制定本条例。
制定目的与本地前提核对
-/
def check_4bcaa70420bf_1 : Rule :=
  ⟨["实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）"], none, some "结合本自治区实际"⟩
theorem rule_4bcaa70420bf_1 (e : Review) :
    linked check_4bcaa70420bf_1 e = true ↔ e.sameVersion = true ∧ check_4bcaa70420bf_1.goals ≠ [] ∧
      (∀ g ∈ check_4bcaa70420bf_1.goals, e.supported g = true) ∧
      (∀ s, check_4bcaa70420bf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4bcaa70420bf_1.background = some s → e.identified s = true) :=
  linked_iff check_4bcaa70420bf_1 e
set_option maxRecDepth 4096 in
example : tests check_4bcaa70420bf_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第一条（节选）　为了实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法），结合本自治区实际，制定本条例。
制定目的与本地前提核对
-/
def check_8472b5f24357_1 : Rule :=
  ⟨["实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）"], none, some "结合本自治区实际"⟩
theorem rule_8472b5f24357_1 (e : Review) :
    linked check_8472b5f24357_1 e = true ↔ e.sameVersion = true ∧ check_8472b5f24357_1.goals ≠ [] ∧
      (∀ g ∈ check_8472b5f24357_1.goals, e.supported g = true) ∧
      (∀ s, check_8472b5f24357_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8472b5f24357_1.background = some s → e.identified s = true) :=
  linked_iff check_8472b5f24357_1 e
set_option maxRecDepth 4096 in
example : tests check_8472b5f24357_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第一条（节选）　为了规范本自治区规范性文件备案审查工作，加强对规范性文件的监督，提高规范性文件质量，维护宪法、法律权威，根据宪法和《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律以及《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e2d3e0481cbb_1 : Rule :=
  ⟨["规范本自治区规范性文件备案审查工作", "加强对规范性文件的监督", "提高规范性文件质量", "维护宪法、法律权威"], some "根据宪法和《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律以及《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》", some "结合本自治区实际"⟩
theorem rule_e2d3e0481cbb_1 (e : Review) :
    linked check_e2d3e0481cbb_1 e = true ↔ e.sameVersion = true ∧ check_e2d3e0481cbb_1.goals ≠ [] ∧
      (∀ g ∈ check_e2d3e0481cbb_1.goals, e.supported g = true) ∧
      (∀ s, check_e2d3e0481cbb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e2d3e0481cbb_1.background = some s → e.identified s = true) :=
  linked_iff check_e2d3e0481cbb_1 e
set_option maxRecDepth 4096 in
example : tests check_e2d3e0481cbb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第一条（节选）　为了保障和规范本自治区各级人民代表大会常务委员会依法行使讨论、决定本行政区域内重大事项的职权，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国民族区域自治法》等有关法律，结合本自治区实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_d16c39584e59_1 : Rule :=
  ⟨["保障和规范本自治区各级人民代表大会常务委员会依法行使讨论、决定本行政区域内重大事项的职权"], some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国民族区域自治法》等有关法律", some "结合本自治区实际"⟩
theorem rule_d16c39584e59_1 (e : Review) :
    linked check_d16c39584e59_1 e = true ↔ e.sameVersion = true ∧ check_d16c39584e59_1.goals ≠ [] ∧
      (∀ g ∈ check_d16c39584e59_1.goals, e.supported g = true) ∧
      (∀ s, check_d16c39584e59_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d16c39584e59_1.background = some s → e.identified s = true) :=
  linked_iff check_d16c39584e59_1 e
set_option maxRecDepth 4096 in
example : tests check_d16c39584e59_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第一条（节选）　为了加强对合同格式条款的监督管理，防止利用合同格式条款损害国家利益、社会公共利益、公民、法人或者其他组织合法权益，维护公平公正的市场经济秩序，根据《中华人民共和国合同法》和《中华人民共和国消费者权益保护法》等法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_27510068e21b_1 : Rule :=
  ⟨["加强对合同格式条款的监督管理", "防止利用合同格式条款损害国家利益、社会公共利益、公民、法人或者其他组织合法权益", "维护公平公正的市场经济秩序"], some "根据《中华人民共和国合同法》和《中华人民共和国消费者权益保护法》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_27510068e21b_1 (e : Review) :
    linked check_27510068e21b_1 e = true ↔ e.sameVersion = true ∧ check_27510068e21b_1.goals ≠ [] ∧
      (∀ g ∈ check_27510068e21b_1.goals, e.supported g = true) ∧
      (∀ s, check_27510068e21b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_27510068e21b_1.background = some s → e.identified s = true) :=
  linked_iff check_27510068e21b_1 e
set_option maxRecDepth 4096 in
example : tests check_27510068e21b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第一条（节选）　为了防治固体废物污染环境，节约和合理利用资源，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国固体废物污染环境防治法》等法律和有关行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1bb91f5e4999_1 : Rule :=
  ⟨["防治固体废物污染环境", "节约和合理利用资源", "保障公众健康", "维护生态安全", "推进生态文明建设", "促进经济社会高质量发展"], some "根据《中华人民共和国固体废物污染环境防治法》等法律和有关行政法规", some "结合本自治区实际"⟩
theorem rule_1bb91f5e4999_1 (e : Review) :
    linked check_1bb91f5e4999_1 e = true ↔ e.sameVersion = true ∧ check_1bb91f5e4999_1.goals ≠ [] ∧
      (∀ g ∈ check_1bb91f5e4999_1.goals, e.supported g = true) ∧
      (∀ s, check_1bb91f5e4999_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1bb91f5e4999_1.background = some s → e.identified s = true) :=
  linked_iff check_1bb91f5e4999_1 e
set_option maxRecDepth 4096 in
example : tests check_1bb91f5e4999_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第一条（节选）　为了加强土地管理，保护、开发土地资源，合理利用土地，切实保护耕地，促进社会经济可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0cca74435909_1 : Rule :=
  ⟨["加强土地管理", "保护、开发土地资源", "合理利用土地", "切实保护耕地", "促进社会经济可持续发展"], some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_0cca74435909_1 (e : Review) :
    linked check_0cca74435909_1 e = true ↔ e.sameVersion = true ∧ check_0cca74435909_1.goals ≠ [] ∧
      (∀ g ∈ check_0cca74435909_1.goals, e.supported g = true) ∧
      (∀ s, check_0cca74435909_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0cca74435909_1.background = some s → e.identified s = true) :=
  linked_iff check_0cca74435909_1 e
set_option maxRecDepth 4096 in
example : tests check_0cca74435909_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，保障公众健康，推动土壤资源永续利用，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国土壤污染防治法》和其他有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_47c7ed41ecfb_1 : Rule :=
  ⟨["保护和改善生态环境", "防治土壤污染", "保障公众健康", "推动土壤资源永续利用", "推进生态文明建设", "促进经济社会可持续发展"], some "根据《中华人民共和国土壤污染防治法》和其他有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_47c7ed41ecfb_1 (e : Review) :
    linked check_47c7ed41ecfb_1 e = true ↔ e.sameVersion = true ∧ check_47c7ed41ecfb_1.goals ≠ [] ∧
      (∀ g ∈ check_47c7ed41ecfb_1.goals, e.supported g = true) ∧
      (∀ s, check_47c7ed41ecfb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_47c7ed41ecfb_1.background = some s → e.identified s = true) :=
  linked_iff check_47c7ed41ecfb_1 e
set_option maxRecDepth 4096 in
example : tests check_47c7ed41ecfb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第一条（节选）　为了加强地方金融监督管理，规范地方金融组织的经营行为，保护金融消费者和投资者合法权益，防范和化解金融风险，促进地方金融健康发展，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5d3eb1b531dd_1 : Rule :=
  ⟨["加强地方金融监督管理", "规范地方金融组织的经营行为", "保护金融消费者和投资者合法权益", "防范和化解金融风险", "促进地方金融健康发展"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_5d3eb1b531dd_1 (e : Review) :
    linked check_5d3eb1b531dd_1 e = true ↔ e.sameVersion = true ∧ check_5d3eb1b531dd_1.goals ≠ [] ∧
      (∀ g ∈ check_5d3eb1b531dd_1.goals, e.supported g = true) ∧
      (∀ s, check_5d3eb1b531dd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5d3eb1b531dd_1.background = some s → e.identified s = true) :=
  linked_iff check_5d3eb1b531dd_1 e
set_option maxRecDepth 4096 in
example : tests check_5d3eb1b531dd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第一条（节选）　为加强城市房地产开发经营管理，规范房地产开发经营行为，保障城市建设和城市规划的顺利实施，维护国家利益和法人、公民的合法权益，促进房地产业的发展，根据《中华人民共和国城市房地产管理法》和其他有关法律、法规的规定，结合本自治区的实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9dd09d1d19e5_1 : Rule :=
  ⟨["加强城市房地产开发经营管理", "规范房地产开发经营行为", "保障城市建设和城市规划的顺利实施", "维护国家利益和法人、公民的合法权益", "促进房地产业的发展"], some "根据《中华人民共和国城市房地产管理法》和其他有关法律、法规的规定", some "结合本自治区的实际"⟩
theorem rule_9dd09d1d19e5_1 (e : Review) :
    linked check_9dd09d1d19e5_1 e = true ↔ e.sameVersion = true ∧ check_9dd09d1d19e5_1.goals ≠ [] ∧
      (∀ g ∈ check_9dd09d1d19e5_1.goals, e.supported g = true) ∧
      (∀ s, check_9dd09d1d19e5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9dd09d1d19e5_1.background = some s → e.identified s = true) :=
  linked_iff check_9dd09d1d19e5_1 e
set_option maxRecDepth 4096 in
example : tests check_9dd09d1d19e5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第一条（节选）　为明确本自治区行政区域内外商投资企业工会的权利和义务，发挥工会的作用，保障职工的合法权益，促进外商投资企业的发展，根据《中华人民共和国工会法》和国家有关法律、法规的规定，结合本自治区实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_56290dbb403d_1 : Rule :=
  ⟨["明确本自治区行政区域内外商投资企业工会的权利和义务", "发挥工会的作用", "保障职工的合法权益", "促进外商投资企业的发展"], some "根据《中华人民共和国工会法》和国家有关法律、法规的规定", some "结合本自治区实际情况"⟩
theorem rule_56290dbb403d_1 (e : Review) :
    linked check_56290dbb403d_1 e = true ↔ e.sameVersion = true ∧ check_56290dbb403d_1.goals ≠ [] ∧
      (∀ g ∈ check_56290dbb403d_1.goals, e.supported g = true) ∧
      (∀ s, check_56290dbb403d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_56290dbb403d_1.background = some s → e.identified s = true) :=
  linked_iff check_56290dbb403d_1 e
set_option maxRecDepth 4096 in
example : tests check_56290dbb403d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第一条（节选）　为了促进和规范多元化解矛盾纠纷工作，保障人民群众合法权益，维护社会和谐稳定，提高社会治理能力，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e482dc81a3c5_1 : Rule :=
  ⟨["促进和规范多元化解矛盾纠纷工作", "保障人民群众合法权益", "维护社会和谐稳定", "提高社会治理能力"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_e482dc81a3c5_1 (e : Review) :
    linked check_e482dc81a3c5_1 e = true ↔ e.sameVersion = true ∧ check_e482dc81a3c5_1.goals ≠ [] ∧
      (∀ g ∈ check_e482dc81a3c5_1.goals, e.supported g = true) ∧
      (∀ s, check_e482dc81a3c5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e482dc81a3c5_1.background = some s → e.identified s = true) :=
  linked_iff check_e482dc81a3c5_1 e
set_option maxRecDepth 4096 in
example : tests check_e482dc81a3c5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第一条（节选）　为了全面实施国家大数据战略，规范数据市场，保障数据安全，发挥数据要素作用，推动大数据发展应用，促进数字经济和实体经济深度融合，提升治理能力和水平，加快数字广西建设，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_78b8edc354ce_1 : Rule :=
  ⟨["全面实施国家大数据战略", "规范数据市场", "保障数据安全", "发挥数据要素作用", "推动大数据发展应用", "促进数字经济和实体经济深度融合", "提升治理能力和水平", "加快数字广西建设"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_78b8edc354ce_1 (e : Review) :
    linked check_78b8edc354ce_1 e = true ↔ e.sameVersion = true ∧ check_78b8edc354ce_1.goals ≠ [] ∧
      (∀ g ∈ check_78b8edc354ce_1.goals, e.supported g = true) ∧
      (∀ s, check_78b8edc354ce_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_78b8edc354ce_1.background = some s → e.identified s = true) :=
  linked_iff check_78b8edc354ce_1 e
set_option maxRecDepth 4096 in
example : tests check_78b8edc354ce_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第一条（节选）　为实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法），保证自治区各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用，结合本自治区实际，制定本办法。
制定目的与本地前提核对
-/
def check_ffa403c61c12_1 : Rule :=
  ⟨["实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）", "保证自治区各级人民代表大会代表依法行使代表职权", "履行代表义务", "发挥代表作用"], none, some "结合本自治区实际"⟩
theorem rule_ffa403c61c12_1 (e : Review) :
    linked check_ffa403c61c12_1 e = true ↔ e.sameVersion = true ∧ check_ffa403c61c12_1.goals ≠ [] ∧
      (∀ g ∈ check_ffa403c61c12_1.goals, e.supported g = true) ∧
      (∀ s, check_ffa403c61c12_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ffa403c61c12_1.background = some s → e.identified s = true) :=
  linked_iff check_ffa403c61c12_1 e
set_option maxRecDepth 4096 in
example : tests check_ffa403c61c12_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第一条（节选）　为加强农业技术推广工作，加速农业科研成果和实用技术在农业上的推广应用，维护推广者和应用者的合法权益，保障和促进农业生产的发展，根据《中华人民共和国农业技术推广法》，结合本自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_6397d64f1279_1 : Rule :=
  ⟨["加强农业技术推广工作", "加速农业科研成果和实用技术在农业上的推广应用", "维护推广者和应用者的合法权益", "保障和促进农业生产的发展"], some "根据《中华人民共和国农业技术推广法》", some "结合本自治区实际"⟩
theorem rule_6397d64f1279_1 (e : Review) :
    linked check_6397d64f1279_1 e = true ↔ e.sameVersion = true ∧ check_6397d64f1279_1.goals ≠ [] ∧
      (∀ g ∈ check_6397d64f1279_1.goals, e.supported g = true) ∧
      (∀ s, check_6397d64f1279_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6397d64f1279_1.background = some s → e.identified s = true) :=
  linked_iff check_6397d64f1279_1 e
set_option maxRecDepth 4096 in
example : tests check_6397d64f1279_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第一条（节选）　为了保护和鼓励台湾同胞在本自治区投资，依据《中华人民共和国台湾同胞投资保护法》，结合本自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_60290c8d1d1c_1 : Rule :=
  ⟨["保护和鼓励台湾同胞在本自治区投资"], some "依据《中华人民共和国台湾同胞投资保护法》", some "结合本自治区实际"⟩
theorem rule_60290c8d1d1c_1 (e : Review) :
    linked check_60290c8d1d1c_1 e = true ↔ e.sameVersion = true ∧ check_60290c8d1d1c_1.goals ≠ [] ∧
      (∀ g ∈ check_60290c8d1d1c_1.goals, e.supported g = true) ∧
      (∀ s, check_60290c8d1d1c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_60290c8d1d1c_1.background = some s → e.identified s = true) :=
  linked_iff check_60290c8d1d1c_1 e
set_option maxRecDepth 4096 in
example : tests check_60290c8d1d1c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第一条（节选）　为实施《中华人民共和国国家通用语言文字法》，结合本自治区实际，制定本办法。
制定目的与本地前提核对
-/
def check_598f5d1b749b_1 : Rule :=
  ⟨["实施《中华人民共和国国家通用语言文字法》"], none, some "结合本自治区实际"⟩
theorem rule_598f5d1b749b_1 (e : Review) :
    linked check_598f5d1b749b_1 e = true ↔ e.sameVersion = true ∧ check_598f5d1b749b_1.goals ≠ [] ∧
      (∀ g ∈ check_598f5d1b749b_1.goals, e.supported g = true) ∧
      (∀ s, check_598f5d1b749b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_598f5d1b749b_1.background = some s → e.identified s = true) :=
  linked_iff check_598f5d1b749b_1 e
set_option maxRecDepth 4096 in
example : tests check_598f5d1b749b_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国城乡规划法》，结合本自治区实际，制定本办法。
制定目的与本地前提核对
-/
def check_eb01f3285929_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国城乡规划法》"], none, some "结合本自治区实际"⟩
theorem rule_eb01f3285929_1 (e : Review) :
    linked check_eb01f3285929_1 e = true ↔ e.sameVersion = true ∧ check_eb01f3285929_1.goals ≠ [] ∧
      (∀ g ∈ check_eb01f3285929_1.goals, e.supported g = true) ∧
      (∀ s, check_eb01f3285929_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eb01f3285929_1.background = some s → e.identified s = true) :=
  linked_iff check_eb01f3285929_1 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第一条（节选）　为贯彻实施《中华人民共和国工会法》，结合本自治区的实际，制定本办法。
制定目的与本地前提核对
-/
def check_2b85398524fc_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国工会法》"], none, some "结合本自治区的实际"⟩
theorem rule_2b85398524fc_1 (e : Review) :
    linked check_2b85398524fc_1 e = true ↔ e.sameVersion = true ∧ check_2b85398524fc_1.goals ≠ [] ∧
      (∀ g ∈ check_2b85398524fc_1.goals, e.supported g = true) ∧
      (∀ s, check_2b85398524fc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b85398524fc_1.background = some s → e.identified s = true) :=
  linked_iff check_2b85398524fc_1 e
set_option maxRecDepth 4096 in
example : tests check_2b85398524fc_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第一条（节选）　为了规范招标投标活动，根据《中华人民共和国招标投标法》和《中华人民共和国招标投标法实施条例》，结合本自治区实际,制定本办法。
制定目的与依据及本地背景核对
-/
def check_a840c81e489b_1 : Rule :=
  ⟨["规范招标投标活动"], some "根据《中华人民共和国招标投标法》和《中华人民共和国招标投标法实施条例》", some "结合本自治区实际"⟩
theorem rule_a840c81e489b_1 (e : Review) :
    linked check_a840c81e489b_1 e = true ↔ e.sameVersion = true ∧ check_a840c81e489b_1.goals ≠ [] ∧
      (∀ g ∈ check_a840c81e489b_1.goals, e.supported g = true) ∧
      (∀ s, check_a840c81e489b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a840c81e489b_1.background = some s → e.identified s = true) :=
  linked_iff check_a840c81e489b_1 e
set_option maxRecDepth 4096 in
example : tests check_a840c81e489b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第一条（节选）　为保证《中华人民共和国教师法》在本自治区贯彻执行，根据有关法律法规的规定，结合本自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_dc5ccb12a94a_1 : Rule :=
  ⟨["保证《中华人民共和国教师法》在本自治区贯彻执行"], some "根据有关法律法规的规定", some "结合本自治区实际"⟩
theorem rule_dc5ccb12a94a_1 (e : Review) :
    linked check_dc5ccb12a94a_1 e = true ↔ e.sameVersion = true ∧ check_dc5ccb12a94a_1.goals ≠ [] ∧
      (∀ g ∈ check_dc5ccb12a94a_1.goals, e.supported g = true) ∧
      (∀ s, check_dc5ccb12a94a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dc5ccb12a94a_1.background = some s → e.identified s = true) :=
  linked_iff check_dc5ccb12a94a_1 e
set_option maxRecDepth 4096 in
example : tests check_dc5ccb12a94a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第一条（节选）　为了保护未成年人的身心健康和人身安全，保障未成年人的合法权益，促进未成年人全面发展，根据《中华人民共和国未成年人保护法》等法律的规定，结合本自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_8874921c0d76_1 : Rule :=
  ⟨["保护未成年人的身心健康和人身安全", "保障未成年人的合法权益", "促进未成年人全面发展"], some "根据《中华人民共和国未成年人保护法》等法律的规定", some "结合本自治区实际"⟩
theorem rule_8874921c0d76_1 (e : Review) :
    linked check_8874921c0d76_1 e = true ↔ e.sameVersion = true ∧ check_8874921c0d76_1.goals ≠ [] ∧
      (∀ g ∈ check_8874921c0d76_1.goals, e.supported g = true) ∧
      (∀ s, check_8874921c0d76_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8874921c0d76_1.background = some s → e.identified s = true) :=
  linked_iff check_8874921c0d76_1 e
set_option maxRecDepth 4096 in
example : tests check_8874921c0d76_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第一条（节选）　为贯彻实施《中华人民共和国水法》（以下简称水法），结合本自治区的实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_1082d7ebd9a5_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国水法》（以下简称水法）"], none, some "结合本自治区的实际情况"⟩
theorem rule_1082d7ebd9a5_1 (e : Review) :
    linked check_1082d7ebd9a5_1 e = true ↔ e.sameVersion = true ∧ check_1082d7ebd9a5_1.goals ≠ [] ∧
      (∀ g ∈ check_1082d7ebd9a5_1.goals, e.supported g = true) ∧
      (∀ s, check_1082d7ebd9a5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1082d7ebd9a5_1.background = some s → e.identified s = true) :=
  linked_iff check_1082d7ebd9a5_1 e
set_option maxRecDepth 4096 in
example : tests check_1082d7ebd9a5_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，培育和践行社会主义核心价值观，弘扬人道、博爱、奉献精神，保障和规范红十字会依法履行职责，促进红十字事业高质量发展，根据《中华人民共和国红十字会法》等有关法律、行政法规，结合本自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_bedbd3cbe742_1 : Rule :=
  ⟨["保护人的生命和健康", "维护人的尊严", "培育和践行社会主义核心价值观", "弘扬人道、博爱、奉献精神", "保障和规范红十字会依法履行职责", "促进红十字事业高质量发展"], some "根据《中华人民共和国红十字会法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_bedbd3cbe742_1 (e : Review) :
    linked check_bedbd3cbe742_1 e = true ↔ e.sameVersion = true ∧ check_bedbd3cbe742_1.goals ≠ [] ∧
      (∀ g ∈ check_bedbd3cbe742_1.goals, e.supported g = true) ∧
      (∀ s, check_bedbd3cbe742_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bedbd3cbe742_1.background = some s → e.identified s = true) :=
  linked_iff check_bedbd3cbe742_1 e
set_option maxRecDepth 4096 in
example : tests check_bedbd3cbe742_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第一条（节选）　为了保障老年人合法权益，促进老龄事业发展，弘扬中华民族敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规的规定，结合本自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_d3d3cafba063_1 : Rule :=
  ⟨["保障老年人合法权益", "促进老龄事业发展", "弘扬中华民族敬老、养老、助老的美德"], some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规的规定", some "结合本自治区实际"⟩
theorem rule_d3d3cafba063_1 (e : Review) :
    linked check_d3d3cafba063_1 e = true ↔ e.sameVersion = true ∧ check_d3d3cafba063_1.goals ≠ [] ∧
      (∀ g ∈ check_d3d3cafba063_1.goals, e.supported g = true) ∧
      (∀ s, check_d3d3cafba063_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d3d3cafba063_1.background = some s → e.identified s = true) :=
  linked_iff check_d3d3cafba063_1 e
set_option maxRecDepth 4096 in
example : tests check_d3d3cafba063_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f
原文节选
第一条（节选）　为了彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，履行宪法使命，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》等有关法律，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_4bc314b5ed1b_1 : Rule :=
  ⟨["彰显宪法权威", "激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法", "加强宪法实施", "履行宪法使命"], some "根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》等有关法律", some "结合自治区实际"⟩
theorem rule_4bc314b5ed1b_1 (e : Review) :
    linked check_4bc314b5ed1b_1 e = true ↔ e.sameVersion = true ∧ check_4bc314b5ed1b_1.goals ≠ [] ∧
      (∀ g ∈ check_4bc314b5ed1b_1.goals, e.supported g = true) ∧
      (∀ s, check_4bc314b5ed1b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4bc314b5ed1b_1.background = some s → e.identified s = true) :=
  linked_iff check_4bc314b5ed1b_1 e
set_option maxRecDepth 4096 in
example : tests check_4bc314b5ed1b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第一条（节选）　为了保护巴马盘阳河流域生态环境，实现人与自然和谐相处，促进巴马盘阳河流域长寿养生业、旅游业等产业的可持续发展，根据有关法律、行政法规，制定本条例。
制定目的与明列依据核对
-/
def check_43f787d9297f_1 : Rule :=
  ⟨["保护巴马盘阳河流域生态环境", "实现人与自然和谐相处", "促进巴马盘阳河流域长寿养生业、旅游业等产业的可持续发展"], some "根据有关法律、行政法规", none⟩
theorem rule_43f787d9297f_1 (e : Review) :
    linked check_43f787d9297f_1 e = true ↔ e.sameVersion = true ∧ check_43f787d9297f_1.goals ≠ [] ∧
      (∀ g ∈ check_43f787d9297f_1.goals, e.supported g = true) ∧
      (∀ s, check_43f787d9297f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_43f787d9297f_1.background = some s → e.identified s = true) :=
  linked_iff check_43f787d9297f_1 e
set_option maxRecDepth 4096 in
example : tests check_43f787d9297f_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第一条（节选）　为了加强广播电视管理，发展和繁荣广播电视事业，规范广播电视运营服务，维护和保障广播电视用户的合法权益，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8980488282e3_1 : Rule :=
  ⟨["加强广播电视管理", "发展和繁荣广播电视事业", "规范广播电视运营服务", "维护和保障广播电视用户的合法权益"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_8980488282e3_1 (e : Review) :
    linked check_8980488282e3_1 e = true ↔ e.sameVersion = true ∧ check_8980488282e3_1.goals ≠ [] ∧
      (∀ g ∈ check_8980488282e3_1.goals, e.supported g = true) ∧
      (∀ s, check_8980488282e3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8980488282e3_1.background = some s → e.identified s = true) :=
  linked_iff check_8980488282e3_1 e
set_option maxRecDepth 4096 in
example : tests check_8980488282e3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第一条（节选）　为加强建筑市场管理，维护建筑市场秩序，保护建设工程经营活动当事人的合法权益，根据国家有关法律、法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6dcfe50c32d3_1 : Rule :=
  ⟨["加强建筑市场管理", "维护建筑市场秩序", "保护建设工程经营活动当事人的合法权益"], some "根据国家有关法律、法规", some "结合本自治区实际"⟩
theorem rule_6dcfe50c32d3_1 (e : Review) :
    linked check_6dcfe50c32d3_1 e = true ↔ e.sameVersion = true ∧ check_6dcfe50c32d3_1.goals ≠ [] ∧
      (∀ g ∈ check_6dcfe50c32d3_1.goals, e.supported g = true) ∧
      (∀ s, check_6dcfe50c32d3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6dcfe50c32d3_1.background = some s → e.identified s = true) :=
  linked_iff check_6dcfe50c32d3_1 e
set_option maxRecDepth 4096 in
example : tests check_6dcfe50c32d3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第一条（节选）　为规范建设工程勘察设计活动，加强对建设工程勘察设计的管理，保证建设工程质量，保障公民生命财产安全，维护社会公共利益，保护建设工程勘察设计活动当事人的合法权益，根据法律、法规的有关规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_992dd5d68951_1 : Rule :=
  ⟨["规范建设工程勘察设计活动", "加强对建设工程勘察设计的管理", "保证建设工程质量", "保障公民生命财产安全", "维护社会公共利益", "保护建设工程勘察设计活动当事人的合法权益"], some "根据法律、法规的有关规定", some "结合本自治区实际"⟩
theorem rule_992dd5d68951_1 (e : Review) :
    linked check_992dd5d68951_1 e = true ↔ e.sameVersion = true ∧ check_992dd5d68951_1.goals ≠ [] ∧
      (∀ g ∈ check_992dd5d68951_1.goals, e.supported g = true) ∧
      (∀ s, check_992dd5d68951_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_992dd5d68951_1.background = some s → e.identified s = true) :=
  linked_iff check_992dd5d68951_1 e
set_option maxRecDepth 4096 in
example : tests check_992dd5d68951_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第一条（节选）　为了加强对建设工程质量的管理，保证建设工程质量，保护人民生命和财产安全，根据国家有关法律、法规，结合自治区实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e8d6f1c2289c_1 : Rule :=
  ⟨["加强对建设工程质量的管理", "保证建设工程质量", "保护人民生命和财产安全"], some "根据国家有关法律、法规", some "结合自治区实际情况"⟩
theorem rule_e8d6f1c2289c_1 (e : Review) :
    linked check_e8d6f1c2289c_1 e = true ↔ e.sameVersion = true ∧ check_e8d6f1c2289c_1.goals ≠ [] ∧
      (∀ g ∈ check_e8d6f1c2289c_1.goals, e.supported g = true) ∧
      (∀ s, check_e8d6f1c2289c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e8d6f1c2289c_1.background = some s → e.identified s = true) :=
  linked_iff check_e8d6f1c2289c_1 e
set_option maxRecDepth 4096 in
example : tests check_e8d6f1c2289c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第一条（节选）　为了规范开发区管理和服务，促进开发区建设和发展，发挥开发区的引领、示范和带动作用，推动经济社会高质量发展，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_be749c895b3d_1 : Rule :=
  ⟨["规范开发区管理和服务", "促进开发区建设和发展", "发挥开发区的引领、示范和带动作用", "推动经济社会高质量发展"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_be749c895b3d_1 (e : Review) :
    linked check_be749c895b3d_1 e = true ↔ e.sameVersion = true ∧ check_be749c895b3d_1.goals ≠ [] ∧
      (∀ g ∈ check_be749c895b3d_1.goals, e.supported g = true) ∧
      (∀ s, check_be749c895b3d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_be749c895b3d_1.background = some s → e.identified s = true) :=
  linked_iff check_be749c895b3d_1 e
set_option maxRecDepth 4096 in
example : tests check_be749c895b3d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织和志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，弘扬奉献、友爱、互助、进步的志愿精神，培育和践行社会主义核心价值观，促进社会文明进步，根据有关法律和国务院《志愿服务条例》等行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_36cb7aec25a5_1 : Rule :=
  ⟨["保障志愿者、志愿服务组织和志愿服务对象的合法权益", "鼓励和规范志愿服务", "发展志愿服务事业", "弘扬奉献、友爱、互助、进步的志愿精神", "培育和践行社会主义核心价值观", "促进社会文明进步"], some "根据有关法律和国务院《志愿服务条例》等行政法规", some "结合本自治区实际"⟩
theorem rule_36cb7aec25a5_1 (e : Review) :
    linked check_36cb7aec25a5_1 e = true ↔ e.sameVersion = true ∧ check_36cb7aec25a5_1.goals ≠ [] ∧
      (∀ g ∈ check_36cb7aec25a5_1.goals, e.supported g = true) ∧
      (∀ s, check_36cb7aec25a5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_36cb7aec25a5_1.background = some s → e.identified s = true) :=
  linked_iff check_36cb7aec25a5_1 e
set_option maxRecDepth 4096 in
example : tests check_36cb7aec25a5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第一条（节选）　为了加强扶贫开发和脱贫攻坚工作，促进精准扶贫和有效脱贫，推动贫困人口脱贫致富，加快贫困地区经济社会发展，实现与全国同步全面建成小康社会目标，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_cc06983fe49c_1 : Rule :=
  ⟨["加强扶贫开发和脱贫攻坚工作", "促进精准扶贫和有效脱贫", "推动贫困人口脱贫致富", "加快贫困地区经济社会发展", "实现与全国同步全面建成小康社会目标"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_cc06983fe49c_1 (e : Review) :
    linked check_cc06983fe49c_1 e = true ↔ e.sameVersion = true ∧ check_cc06983fe49c_1.goals ≠ [] ∧
      (∀ g ∈ check_cc06983fe49c_1.goals, e.supported g = true) ∧
      (∀ s, check_cc06983fe49c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cc06983fe49c_1.background = some s → e.identified s = true) :=
  linked_iff check_cc06983fe49c_1 e
set_option maxRecDepth 4096 in
example : tests check_cc06983fe49c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第一条（节选）　为加强技术市场管理，规范技术市场秩序，保障技术贸易当事人的合法权益，促进科技成果转化为生产力，发挥科学技术在振兴经济中的作用，根据国家有关法律、法规，结合本自治区实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c787f8783220_1 : Rule :=
  ⟨["加强技术市场管理", "规范技术市场秩序", "保障技术贸易当事人的合法权益", "促进科技成果转化为生产力", "发挥科学技术在振兴经济中的作用"], some "根据国家有关法律、法规", some "结合本自治区实际情况"⟩
theorem rule_c787f8783220_1 (e : Review) :
    linked check_c787f8783220_1 e = true ↔ e.sameVersion = true ∧ check_c787f8783220_1.goals ≠ [] ∧
      (∀ g ∈ check_c787f8783220_1.goals, e.supported g = true) ∧
      (∀ s, check_c787f8783220_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c787f8783220_1.background = some s → e.identified s = true) :=
  linked_iff check_c787f8783220_1 e
set_option maxRecDepth 4096 in
example : tests check_c787f8783220_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第一条（节选）　为了促进投资，强化投资服务，保障投资者合法权益，积极融入新发展格局，推动经济社会高质量发展，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_589507efeda6_1 : Rule :=
  ⟨["促进投资", "强化投资服务", "保障投资者合法权益", "积极融入新发展格局", "推动经济社会高质量发展"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_589507efeda6_1 (e : Review) :
    linked check_589507efeda6_1 e = true ↔ e.sameVersion = true ∧ check_589507efeda6_1.goals ≠ [] ∧
      (∀ g ∈ check_589507efeda6_1.goals, e.supported g = true) ∧
      (∀ s, check_589507efeda6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_589507efeda6_1.background = some s → e.identified s = true) :=
  linked_iff check_589507efeda6_1 e
set_option maxRecDepth 4096 in
example : tests check_589507efeda6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第一条（节选）　为加强对收据的管理，保障合法收费，维护国家利益，保障企业、事业单位和公民的合法利益，根据国家有关规定，结合本自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_a4b86dedb239_1 : Rule :=
  ⟨["加强对收据的管理", "保障合法收费", "维护国家利益", "保障企业、事业单位和公民的合法利益"], some "根据国家有关规定", some "结合本自治区实际"⟩
theorem rule_a4b86dedb239_1 (e : Review) :
    linked check_a4b86dedb239_1 e = true ↔ e.sameVersion = true ∧ check_a4b86dedb239_1.goals ≠ [] ∧
      (∀ g ∈ check_a4b86dedb239_1.goals, e.supported g = true) ∧
      (∀ s, check_a4b86dedb239_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a4b86dedb239_1.background = some s → e.identified s = true) :=
  linked_iff check_a4b86dedb239_1 e
set_option maxRecDepth 4096 in
example : tests check_a4b86dedb239_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第一条（节选）　为加强政府非税收入管理，规范政府收入分配秩序，根据《中华人民共和国预算法》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_875437753adb_1 : Rule :=
  ⟨["加强政府非税收入管理", "规范政府收入分配秩序"], some "根据《中华人民共和国预算法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_875437753adb_1 (e : Review) :
    linked check_875437753adb_1 e = true ↔ e.sameVersion = true ∧ check_875437753adb_1.goals ≠ [] ∧
      (∀ g ∈ check_875437753adb_1.goals, e.supported g = true) ∧
      (∀ s, check_875437753adb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_875437753adb_1.background = some s → e.identified s = true) :=
  linked_iff check_875437753adb_1 e
set_option maxRecDepth 4096 in
example : tests check_875437753adb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，倡导文明行为，树立新时代文明风尚，提升公民文明素养和社会文明程度，推进社会文明进步，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_641e3d33b94c_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "倡导文明行为", "树立新时代文明风尚", "提升公民文明素养和社会文明程度", "推进社会文明进步"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_641e3d33b94c_1 (e : Review) :
    linked check_641e3d33b94c_1 e = true ↔ e.sameVersion = true ∧ check_641e3d33b94c_1.goals ≠ [] ∧
      (∀ g ∈ check_641e3d33b94c_1.goals, e.supported g = true) ∧
      (∀ s, check_641e3d33b94c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_641e3d33b94c_1.background = some s → e.identified s = true) :=
  linked_iff check_641e3d33b94c_1 e
set_option maxRecDepth 4096 in
example : tests check_641e3d33b94c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第一条（节选）　为了加强对文物的保护，继承中华民族优秀的历史文化遗产，根据《中华人民共和国文物保护法》以及有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9a7551d8aa07_1 : Rule :=
  ⟨["加强对文物的保护", "继承中华民族优秀的历史文化遗产"], some "根据《中华人民共和国文物保护法》以及有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_9a7551d8aa07_1 (e : Review) :
    linked check_9a7551d8aa07_1 e = true ↔ e.sameVersion = true ∧ check_9a7551d8aa07_1.goals ≠ [] ∧
      (∀ g ∈ check_9a7551d8aa07_1.goals, e.supported g = true) ∧
      (∀ s, check_9a7551d8aa07_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9a7551d8aa07_1.background = some s → e.identified s = true) :=
  linked_iff check_9a7551d8aa07_1 e
set_option maxRecDepth 4096 in
example : tests check_9a7551d8aa07_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第一条（节选）　为促进新型墙体材料发展，节约能源，保护土地资源和生态环境，根据有关法律、行政法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e11178799758_1 : Rule :=
  ⟨["促进新型墙体材料发展", "节约能源", "保护土地资源和生态环境"], some "根据有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_e11178799758_1 (e : Review) :
    linked check_e11178799758_1 e = true ↔ e.sameVersion = true ∧ check_e11178799758_1.goals ≠ [] ∧
      (∀ g ∈ check_e11178799758_1.goals, e.supported g = true) ∧
      (∀ s, check_e11178799758_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e11178799758_1.background = some s → e.identified s = true) :=
  linked_iff check_e11178799758_1 e
set_option maxRecDepth 4096 in
example : tests check_e11178799758_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，保护与合理开发旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》和其他有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_568236a136d9_1 : Rule :=
  ⟨["保障旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", "保护与合理开发旅游资源", "促进旅游业持续健康发展"], some "根据《中华人民共和国旅游法》和其他有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_568236a136d9_1 (e : Review) :
    linked check_568236a136d9_1 e = true ↔ e.sameVersion = true ∧ check_568236a136d9_1.goals ≠ [] ∧
      (∀ g ∈ check_568236a136d9_1.goals, e.supported g = true) ∧
      (∀ s, check_568236a136d9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_568236a136d9_1.background = some s → e.identified s = true) :=
  linked_iff check_568236a136d9_1 e
set_option maxRecDepth 4096 in
example : tests check_568236a136d9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第一条（节选）　为了加强无居民海岛及其周边海域生态系统的保护，规范无居民海岛的使用管理，促进经济社会可持续发展，根据《中华人民共和国海岛保护法》等法律，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_33235bf33820_1 : Rule :=
  ⟨["加强无居民海岛及其周边海域生态系统的保护", "规范无居民海岛的使用管理", "促进经济社会可持续发展"], some "根据《中华人民共和国海岛保护法》等法律", some "结合本自治区实际"⟩
theorem rule_33235bf33820_1 (e : Review) :
    linked check_33235bf33820_1 e = true ↔ e.sameVersion = true ∧ check_33235bf33820_1.goals ≠ [] ∧
      (∀ g ∈ check_33235bf33820_1.goals, e.supported g = true) ∧
      (∀ s, check_33235bf33820_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_33235bf33820_1.background = some s → e.identified s = true) :=
  linked_iff check_33235bf33820_1 e
set_option maxRecDepth 4096 in
example : tests check_33235bf33820_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第一条（节选）　为规范村民委员会选举工作，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》，结合本自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_94fa0fd9c1e6_1 : Rule :=
  ⟨["规范村民委员会选举工作", "保障村民依法行使民主权利"], some "根据《中华人民共和国村民委员会组织法》", some "结合本自治区实际"⟩
theorem rule_94fa0fd9c1e6_1 (e : Review) :
    linked check_94fa0fd9c1e6_1 e = true ↔ e.sameVersion = true ∧ check_94fa0fd9c1e6_1.goals ≠ [] ∧
      (∀ g ∈ check_94fa0fd9c1e6_1.goals, e.supported g = true) ∧
      (∀ s, check_94fa0fd9c1e6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_94fa0fd9c1e6_1.background = some s → e.identified s = true) :=
  linked_iff check_94fa0fd9c1e6_1 e
set_option maxRecDepth 4096 in
example : tests check_94fa0fd9c1e6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第一条（节选）　为了加强档案管理，有效保护和利用档案，发挥档案工作存史资政育人作用，服务经济社会高质量发展，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_067042761f6a_1 : Rule :=
  ⟨["加强档案管理", "有效保护和利用档案", "发挥档案工作存史资政育人作用", "服务经济社会高质量发展"], some "根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_067042761f6a_1 (e : Review) :
    linked check_067042761f6a_1 e = true ↔ e.sameVersion = true ∧ check_067042761f6a_1.goals ≠ [] ∧
      (∀ g ∈ check_067042761f6a_1.goals, e.supported g = true) ∧
      (∀ s, check_067042761f6a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_067042761f6a_1.background = some s → e.identified s = true) :=
  linked_iff check_067042761f6a_1 e
set_option maxRecDepth 4096 in
example : tests check_067042761f6a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第一条（节选）　为了加强梧州骑楼文化街区（以下简称骑楼街区）的保护、管理与利用，传承骑楼建筑风格和促进骑楼文化的发展，根据有关法律、行政法规的规定，制定本条例。
制定目的与明列依据核对
-/
def check_224adb9e9170_1 : Rule :=
  ⟨["加强梧州骑楼文化街区（以下简称骑楼街区）的保护、管理与利用", "传承骑楼建筑风格和促进骑楼文化的发展"], some "根据有关法律、行政法规的规定", none⟩
theorem rule_224adb9e9170_1 (e : Review) :
    linked check_224adb9e9170_1 e = true ↔ e.sameVersion = true ∧ check_224adb9e9170_1.goals ≠ [] ∧
      (∀ g ∈ check_224adb9e9170_1.goals, e.supported g = true) ∧
      (∀ s, check_224adb9e9170_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_224adb9e9170_1.background = some s → e.identified s = true) :=
  linked_iff check_224adb9e9170_1 e
set_option maxRecDepth 4096 in
example : tests check_224adb9e9170_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，促进社会主义精神文明建设，根据国务院《殡葬管理条例》，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_357a4e09601b_1 : Rule :=
  ⟨["加强殡葬管理", "推进殡葬改革", "促进社会主义精神文明建设"], some "根据国务院《殡葬管理条例》", some "结合本自治区实际"⟩
theorem rule_357a4e09601b_1 (e : Review) :
    linked check_357a4e09601b_1 e = true ↔ e.sameVersion = true ∧ check_357a4e09601b_1.goals ≠ [] ∧
      (∀ g ∈ check_357a4e09601b_1.goals, e.supported g = true) ∧
      (∀ s, check_357a4e09601b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_357a4e09601b_1.background = some s → e.identified s = true) :=
  linked_iff check_357a4e09601b_1 e
set_option maxRecDepth 4096 in
example : tests check_357a4e09601b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第一条（节选）　为了加强民用建筑节能管理，降低民用建筑能源消耗，提高能源利用效率，改善人居环境质量，推进生态文明建设，根据《中华人民共和国节约能源法》《中华人民共和国可再生能源法》和国务院《民用建筑节能条例》等法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bc71b5b9cbe7_1 : Rule :=
  ⟨["加强民用建筑节能管理", "降低民用建筑能源消耗", "提高能源利用效率", "改善人居环境质量", "推进生态文明建设"], some "根据《中华人民共和国节约能源法》《中华人民共和国可再生能源法》和国务院《民用建筑节能条例》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_bc71b5b9cbe7_1 (e : Review) :
    linked check_bc71b5b9cbe7_1 e = true ↔ e.sameVersion = true ∧ check_bc71b5b9cbe7_1.goals ≠ [] ∧
      (∀ g ∈ check_bc71b5b9cbe7_1.goals, e.supported g = true) ∧
      (∀ s, check_bc71b5b9cbe7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bc71b5b9cbe7_1.background = some s → e.identified s = true) :=
  linked_iff check_bc71b5b9cbe7_1 e
set_option maxRecDepth 4096 in
example : tests check_bc71b5b9cbe7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第一条（节选）　为了加强水利工程的管理，保障水利工程的安全与正常运行，发挥水利工程效益，根据《中华人民共和国水法》和有关法律、法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2a70b631d5a6_1 : Rule :=
  ⟨["加强水利工程的管理", "保障水利工程的安全与正常运行", "发挥水利工程效益"], some "根据《中华人民共和国水法》和有关法律、法规", some "结合本自治区实际"⟩
theorem rule_2a70b631d5a6_1 (e : Review) :
    linked check_2a70b631d5a6_1 e = true ↔ e.sameVersion = true ∧ check_2a70b631d5a6_1.goals ≠ [] ∧
      (∀ g ∈ check_2a70b631d5a6_1.goals, e.supported g = true) ∧
      (∀ s, check_2a70b631d5a6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2a70b631d5a6_1.background = some s → e.identified s = true) :=
  linked_iff check_2a70b631d5a6_1 e
set_option maxRecDepth 4096 in
example : tests check_2a70b631d5a6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第一条（节选）　为了规范水能资源开发利用管理，实现水能资源可持续利用，根据《中华人民共和国水法》、《中华人民共和国可再生能源法》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_dcc5af0d7460_1 : Rule :=
  ⟨["规范水能资源开发利用管理", "实现水能资源可持续利用"], some "根据《中华人民共和国水法》、《中华人民共和国可再生能源法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_dcc5af0d7460_1 (e : Review) :
    linked check_dcc5af0d7460_1 e = true ↔ e.sameVersion = true ∧ check_dcc5af0d7460_1.goals ≠ [] ∧
      (∀ g ∈ check_dcc5af0d7460_1.goals, e.supported g = true) ∧
      (∀ s, check_dcc5af0d7460_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dcc5af0d7460_1.background = some s → e.identified s = true) :=
  linked_iff check_dcc5af0d7460_1 e
set_option maxRecDepth 4096 in
example : tests check_dcc5af0d7460_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第一条（节选）　为了规范水路运输经营行为，维护水路运输市场秩序，保障水路运输安全，促进水路运输业健康发展，根据国务院《国内水路运输管理条例》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_df6a4cf76645_1 : Rule :=
  ⟨["规范水路运输经营行为", "维护水路运输市场秩序", "保障水路运输安全", "促进水路运输业健康发展"], some "根据国务院《国内水路运输管理条例》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_df6a4cf76645_1 (e : Review) :
    linked check_df6a4cf76645_1 e = true ↔ e.sameVersion = true ∧ check_df6a4cf76645_1.goals ≠ [] ∧
      (∀ g ∈ check_df6a4cf76645_1.goals, e.supported g = true) ∧
      (∀ s, check_df6a4cf76645_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_df6a4cf76645_1.background = some s → e.identified s = true) :=
  linked_iff check_df6a4cf76645_1 e
set_option maxRecDepth 4096 in
example : tests check_df6a4cf76645_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第一条（节选）　为了加强河道采砂管理，维护河势稳定，保障防洪、通航和涉河工程安全，根据《中华人民共和国水法》《中华人民共和国河道管理条例》等法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ef0837f3a3ad_1 : Rule :=
  ⟨["加强河道采砂管理", "维护河势稳定", "保障防洪、通航和涉河工程安全"], some "根据《中华人民共和国水法》《中华人民共和国河道管理条例》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_ef0837f3a3ad_1 (e : Review) :
    linked check_ef0837f3a3ad_1 e = true ↔ e.sameVersion = true ∧ check_ef0837f3a3ad_1.goals ≠ [] ∧
      (∀ g ∈ check_ef0837f3a3ad_1.goals, e.supported g = true) ∧
      (∀ s, check_ef0837f3a3ad_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ef0837f3a3ad_1.background = some s → e.identified s = true) :=
  linked_iff check_ef0837f3a3ad_1 e
set_option maxRecDepth 4096 in
example : tests check_ef0837f3a3ad_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0418f6275e43_1 : Rule :=
  ⟨["规范和促进法律援助工作", "保障公民和有关当事人的合法权益", "保障法律正确实施", "维护社会公平正义"], some "根据《中华人民共和国法律援助法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_0418f6275e43_1 (e : Review) :
    linked check_0418f6275e43_1 e = true ↔ e.sameVersion = true ∧ check_0418f6275e43_1.goals ≠ [] ∧
      (∀ g ∈ check_0418f6275e43_1.goals, e.supported g = true) ∧
      (∀ s, check_0418f6275e43_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0418f6275e43_1.background = some s → e.identified s = true) :=
  linked_iff check_0418f6275e43_1 e
set_option maxRecDepth 4096 in
example : tests check_0418f6275e43_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第一条（节选）　为了贯彻落实习近平法治思想，推进全面依法治国，加强法治宣传教育，推动全社会增强法治观念，建设社会主义法治文化，提高社会治理法治化水平，推进法治广西建设，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_577d70d66d58_1 : Rule :=
  ⟨["贯彻落实习近平法治思想", "推进全面依法治国", "加强法治宣传教育", "推动全社会增强法治观念", "建设社会主义法治文化", "提高社会治理法治化水平", "推进法治广西建设"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_577d70d66d58_1 (e : Review) :
    linked check_577d70d66d58_1 e = true ↔ e.sameVersion = true ∧ check_577d70d66d58_1.goals ≠ [] ∧
      (∀ g ∈ check_577d70d66d58_1.goals, e.supported g = true) ∧
      (∀ s, check_577d70d66d58_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_577d70d66d58_1.background = some s → e.identified s = true) :=
  linked_iff check_577d70d66d58_1 e
set_option maxRecDepth 4096 in
example : tests check_577d70d66d58_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第一条（节选）　为了加强海域使用管理，促进海域的合理开发和可持续利用，维护国家海域所有权和海域使用权人的合法权益，根据《中华人民共和国海域使用管理法》等有关法律、行政法规的规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ed6d36e39005_1 : Rule :=
  ⟨["加强海域使用管理", "促进海域的合理开发和可持续利用", "维护国家海域所有权和海域使用权人的合法权益"], some "根据《中华人民共和国海域使用管理法》等有关法律、行政法规的规定", some "结合本自治区实际"⟩
theorem rule_ed6d36e39005_1 (e : Review) :
    linked check_ed6d36e39005_1 e = true ↔ e.sameVersion = true ∧ check_ed6d36e39005_1.goals ≠ [] ∧
      (∀ g ∈ check_ed6d36e39005_1.goals, e.supported g = true) ∧
      (∀ s, check_ed6d36e39005_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ed6d36e39005_1.background = some s → e.identified s = true) :=
  linked_iff check_ed6d36e39005_1 e
set_option maxRecDepth 4096 in
example : tests check_ed6d36e39005_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第一条（节选）　为了保护和改善海洋环境，防治污染损害，合理开发利用海洋资源，维护生态平衡，促进经济和社会可持续发展，根据《中华人民共和国海洋环境保护法》以及有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_14f0bb271a82_1 : Rule :=
  ⟨["保护和改善海洋环境", "防治污染损害", "合理开发利用海洋资源", "维护生态平衡", "促进经济和社会可持续发展"], some "根据《中华人民共和国海洋环境保护法》以及有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_14f0bb271a82_1 (e : Review) :
    linked check_14f0bb271a82_1 e = true ↔ e.sameVersion = true ∧ check_14f0bb271a82_1.goals ≠ [] ∧
      (∀ g ∈ check_14f0bb271a82_1.goals, e.supported g = true) ∧
      (∀ s, check_14f0bb271a82_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_14f0bb271a82_1.background = some s → e.identified s = true) :=
  linked_iff check_14f0bb271a82_1 e
set_option maxRecDepth 4096 in
example : tests check_14f0bb271a82_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第一条（节选）　为保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济的健康发展，根据《中华人民共和国消费者权益保护法》和其他有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_806d2f66e240_1 : Rule :=
  ⟨["保护消费者的合法权益", "维护社会经济秩序", "促进社会主义市场经济的健康发展"], some "根据《中华人民共和国消费者权益保护法》和其他有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_806d2f66e240_1 (e : Review) :
    linked check_806d2f66e240_1 e = true ↔ e.sameVersion = true ∧ check_806d2f66e240_1.goals ≠ [] ∧
      (∀ g ∈ check_806d2f66e240_1.goals, e.supported g = true) ∧
      (∀ s, check_806d2f66e240_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_806d2f66e240_1.background = some s → e.identified s = true) :=
  linked_iff check_806d2f66e240_1 e
set_option maxRecDepth 4096 in
example : tests check_806d2f66e240_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第一条（节选）　为加强渔港渔业船舶监督管理，保护渔业资源，维护渔业生产秩序，保障渔港设施、渔业船舶和渔民生命财产安全，促进渔业生产发展，根据《中华人民共和国渔业法》、《中华人民共和国渔港水域交通安全管理条例》等有关法律、法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ea0fab5e7bb2_1 : Rule :=
  ⟨["加强渔港渔业船舶监督管理", "保护渔业资源", "维护渔业生产秩序", "保障渔港设施、渔业船舶和渔民生命财产安全", "促进渔业生产发展"], some "根据《中华人民共和国渔业法》、《中华人民共和国渔港水域交通安全管理条例》等有关法律、法规", some "结合本自治区实际"⟩
theorem rule_ea0fab5e7bb2_1 (e : Review) :
    linked check_ea0fab5e7bb2_1 e = true ↔ e.sameVersion = true ∧ check_ea0fab5e7bb2_1.goals ≠ [] ∧
      (∀ g ∈ check_ea0fab5e7bb2_1.goals, e.supported g = true) ∧
      (∀ s, check_ea0fab5e7bb2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ea0fab5e7bb2_1.background = some s → e.identified s = true) :=
  linked_iff check_ea0fab5e7bb2_1 e
set_option maxRecDepth 4096 in
example : tests check_ea0fab5e7bb2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第一条（节选）　为了加强港口管理，保护和合理开发利用港口资源，维护港口的安全与经营秩序，保障当事人的合法权益，促进港口发展，根据《中华人民共和国港口法》和有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e68db408a5d3_1 : Rule :=
  ⟨["加强港口管理", "保护和合理开发利用港口资源", "维护港口的安全与经营秩序", "保障当事人的合法权益", "促进港口发展"], some "根据《中华人民共和国港口法》和有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_e68db408a5d3_1 (e : Review) :
    linked check_e68db408a5d3_1 e = true ↔ e.sameVersion = true ∧ check_e68db408a5d3_1.goals ≠ [] ∧
      (∀ g ∈ check_e68db408a5d3_1.goals, e.supported g = true) ∧
      (∀ s, check_e68db408a5d3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e68db408a5d3_1.background = some s → e.identified s = true) :=
  linked_iff check_e68db408a5d3_1 e
set_option maxRecDepth 4096 in
example : tests check_e68db408a5d3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第一条（节选）　为了保护漓江流域生态环境，规范漓江流域资源开发利用和管理，促进人与自然和谐相处，根据有关法律、行政法规，制定本条例。
制定目的与明列依据核对
-/
def check_7f50d9566151_1 : Rule :=
  ⟨["保护漓江流域生态环境", "规范漓江流域资源开发利用和管理", "促进人与自然和谐相处"], some "根据有关法律、行政法规", none⟩
theorem rule_7f50d9566151_1 (e : Review) :
    linked check_7f50d9566151_1 e = true ↔ e.sameVersion = true ∧ check_7f50d9566151_1.goals ≠ [] ∧
      (∀ g ∈ check_7f50d9566151_1.goals, e.supported g = true) ∧
      (∀ s, check_7f50d9566151_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7f50d9566151_1.background = some s → e.identified s = true) :=
  linked_iff check_7f50d9566151_1 e
set_option maxRecDepth 4096 in
example : tests check_7f50d9566151_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第一条（节选）　为加强烟草专卖管理，有计划地组织烟草专卖品的生产和经营，提高烟草制品质量，维护生产者、经营者和消费者的合法权益，根据《中华人民共和国烟草专卖法》、《中华人民共和国烟草专卖法实施条例》等法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4d61dcf6cbba_1 : Rule :=
  ⟨["加强烟草专卖管理", "有计划地组织烟草专卖品的生产和经营", "提高烟草制品质量", "维护生产者、经营者和消费者的合法权益"], some "根据《中华人民共和国烟草专卖法》、《中华人民共和国烟草专卖法实施条例》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_4d61dcf6cbba_1 (e : Review) :
    linked check_4d61dcf6cbba_1 e = true ↔ e.sameVersion = true ∧ check_4d61dcf6cbba_1.goals ≠ [] ∧
      (∀ g ∈ check_4d61dcf6cbba_1.goals, e.supported g = true) ∧
      (∀ s, check_4d61dcf6cbba_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4d61dcf6cbba_1.background = some s → e.identified s = true) :=
  linked_iff check_4d61dcf6cbba_1 e
set_option maxRecDepth 4096 in
example : tests check_4d61dcf6cbba_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人以及物业管理各方的合法权益，保障物业的依法、安全、合理使用，促进社会和谐，根据《中华人民共和国民法典》和国务院《物业管理条例》等法律、行政法规的规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d2c63f5fc350_1 : Rule :=
  ⟨["规范物业管理活动", "维护业主、物业服务人以及物业管理各方的合法权益", "保障物业的依法、安全、合理使用", "促进社会和谐"], some "根据《中华人民共和国民法典》和国务院《物业管理条例》等法律、行政法规的规定", some "结合本自治区实际"⟩
theorem rule_d2c63f5fc350_1 (e : Review) :
    linked check_d2c63f5fc350_1 e = true ↔ e.sameVersion = true ∧ check_d2c63f5fc350_1.goals ≠ [] ∧
      (∀ g ∈ check_d2c63f5fc350_1.goals, e.supported g = true) ∧
      (∀ s, check_d2c63f5fc350_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d2c63f5fc350_1.background = some s → e.identified s = true) :=
  linked_iff check_d2c63f5fc350_1 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第一条（节选）　为保护和改善环境，防治污染和其他公害，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》及其他有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bb557d6e4999_1 : Rule :=
  ⟨["保护和改善环境", "防治污染和其他公害", "保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], some "根据《中华人民共和国环境保护法》及其他有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_bb557d6e4999_1 (e : Review) :
    linked check_bb557d6e4999_1 e = true ↔ e.sameVersion = true ∧ check_bb557d6e4999_1.goals ≠ [] ∧
      (∀ g ∈ check_bb557d6e4999_1.goals, e.supported g = true) ∧
      (∀ s, check_bb557d6e4999_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bb557d6e4999_1.background = some s → e.identified s = true) :=
  linked_iff check_bb557d6e4999_1 e
set_option maxRecDepth 4096 in
example : tests check_bb557d6e4999_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
