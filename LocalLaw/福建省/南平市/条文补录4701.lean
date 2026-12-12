import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第十条（节选）　市、县（市、区）人民政府科技特派员工作主管部门应当建立科技特派员需求库，常态化开展科技需求采集，掌握农村基层对科技特派员的需求。
层级履行核对
-/
def check_1337f75b0e61_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "科技特派员工作主管部门"), false, .duty, "建立科技特派员需求库，常态化开展科技需求采集，掌握农村基层对科技特派员的需求"⟩
theorem rule_1337f75b0e61_10 (e : Evidence) :
    review check_1337f75b0e61_10 e = .differentLevel ↔
    (e check_1337f75b0e61_10).area = .yes ∧ ∃ k, (e check_1337f75b0e61_10).category = some k ∧
      k ∉ check_1337f75b0e61_10.named := other_level_iff check_1337f75b0e61_10 e
example : tests check_1337f75b0e61_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第十八条（节选）　市、县（市、区）人民政府应当通过项目补助、购买保险、搭建平台等方式，为科技特派员开展创新创业活动提供支持。
层级履行核对
-/
def check_1337f75b0e61_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "通过项目补助、购买保险、搭建平台等方式，为科技特派员开展创新创业活动提供支持"⟩
theorem rule_1337f75b0e61_18 (e : Evidence) :
    review check_1337f75b0e61_18 e = .differentLevel ↔
    (e check_1337f75b0e61_18).area = .yes ∧ ∃ k, (e check_1337f75b0e61_18).category = some k ∧
      k ∉ check_1337f75b0e61_18.named := other_level_iff check_1337f75b0e61_18 e
example : tests check_1337f75b0e61_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当把科技特派员工作列入重点人才项目予以推进。
层级履行核对
-/
def check_1337f75b0e61_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "把科技特派员工作列入重点人才项目予以推进"⟩
theorem rule_1337f75b0e61_25 (e : Evidence) :
    review check_1337f75b0e61_25 e = .differentLevel ↔
    (e check_1337f75b0e61_25).area = .yes ∧ ∃ k, (e check_1337f75b0e61_25).category = some k ∧
      k ∉ check_1337f75b0e61_25.named := other_level_iff check_1337f75b0e61_25 e
example : tests check_1337f75b0e61_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当坚持立足全局、洪涝统筹，建立健全城区水系、排水管网与周边河湖、水库等联排联调运行管理模式；
层级履行核对
-/
def check_1d6a08926a99_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持立足全局、洪涝统筹，建立健全城区水系、排水管网与周边河湖、水库等联排联调运行管理模式"⟩
theorem rule_1d6a08926a99_28 (e : Evidence) :
    review check_1d6a08926a99_28 e = .differentLevel ↔
    (e check_1d6a08926a99_28).area = .yes ∧ ∃ k, (e check_1d6a08926a99_28).category = some k ∧
      k ∉ check_1d6a08926a99_28.named := other_level_iff check_1d6a08926a99_28 e
example : tests check_1d6a08926a99_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第十条（节选）　县（市、区）人民政府应当自保护名录公布之日起六个月内，对纳入保护名录的廊桥及其附属物设置保护标志。
层级履行核对
-/
def check_9abaa1212eef_10 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "自保护名录公布之日起六个月内，对纳入保护名录的廊桥及其附属物设置保护标志"⟩
theorem rule_9abaa1212eef_10 (e : Evidence) :
    review check_9abaa1212eef_10 e = .differentLevel ↔
    (e check_9abaa1212eef_10).area = .yes ∧ ∃ k, (e check_9abaa1212eef_10).category = some k ∧
      k ∉ check_9abaa1212eef_10.named := other_level_iff check_9abaa1212eef_10 e
example : tests check_9abaa1212eef_10 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第三十四条（节选）　市、县（市、区）人民政府及其有关部门应当建立不文明行为举报、投诉、查处制度，公布举报投诉电话、信箱等，及时受理、查处不文明行为，将受理、查处情况反馈实名举报人、投诉人。
层级履行核对
-/
def check_f5323bec3bc2_34 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "建立不文明行为举报、投诉、查处制度，公布举报投诉电话、信箱等，及时受理、查处不文明行为，将受理、查处情况反馈实名举报人、投诉人"⟩
theorem rule_f5323bec3bc2_34 (e : Evidence) :
    review check_f5323bec3bc2_34 e = .differentLevel ↔
    (e check_f5323bec3bc2_34).area = .yes ∧ ∃ k, (e check_f5323bec3bc2_34).category = some k ∧
      k ∉ check_f5323bec3bc2_34.named := other_level_iff check_f5323bec3bc2_34 e
example : tests check_f5323bec3bc2_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第二十五条（节选）　县级人民政府负责本行政区域内朱子文化遗存的公共安全防护设施建设，定期组织有关部门对朱子文化遗存设施、场所的水、电、气、火以及防盗等管理情况开展检查。
层级职责核对
-/
def check_e2baa7a7ae66_25 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .assignment, "本行政区域内朱子文化遗存的公共安全防护设施建设，定期组织有关部门对朱子文化遗存设施、场所的水、电、气、火以及防盗等管理情况开展检查"⟩
theorem rule_e2baa7a7ae66_25 (e : Evidence) :
    review check_e2baa7a7ae66_25 e = .differentLevel ↔
    (e check_e2baa7a7ae66_25).area = .yes ∧ ∃ k, (e check_e2baa7a7ae66_25).category = some k ∧
      k ∉ check_e2baa7a7ae66_25.named := other_level_iff check_e2baa7a7ae66_25 e
example : tests check_e2baa7a7ae66_25 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第三十一条（节选）　市、县两级人民政府应当立足朱子文化遗存资源，打造朱子文化品牌，做好朱子文化遗存知识产权保护工作，开展同省内外、港澳台地区以及国际间的交流与合作，推动朱子文化的传播、传承与发展。
层级履行核对
-/
def check_e2baa7a7ae66_31 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "立足朱子文化遗存资源，打造朱子文化品牌，做好朱子文化遗存知识产权保护工作，开展同省内外、港澳台地区以及国际间的交流与合作，推动朱子文化的传播、传承与发展"⟩
theorem rule_e2baa7a7ae66_31 (e : Evidence) :
    review check_e2baa7a7ae66_31 e = .differentLevel ↔
    (e check_e2baa7a7ae66_31).area = .yes ∧ ∃ k, (e check_e2baa7a7ae66_31).category = some k ∧
      k ∉ check_e2baa7a7ae66_31.named := other_level_iff check_e2baa7a7ae66_31 e
example : tests check_e2baa7a7ae66_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第十二条（节选）　市人民政府应当根据气候地质条件、建设项目特点等因素，依法制定有关海绵城市建设豁免的具体办法，并向社会公布实施。
层级履行核对
-/
def check_fe51e9f285c0_12 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "根据气候地质条件、建设项目特点等因素，依法制定有关海绵城市建设豁免的具体办法，并向社会公布实施"⟩
theorem rule_fe51e9f285c0_12 (e : Evidence) :
    review check_fe51e9f285c0_12 e = .differentLevel ↔
    (e check_fe51e9f285c0_12).area = .yes ∧ ∃ k, (e check_fe51e9f285c0_12).category = some k ∧
      k ∉ check_fe51e9f285c0_12.named := other_level_iff check_fe51e9f285c0_12 e
example : tests check_fe51e9f285c0_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第十二条（节选）　市、县级人民政府应当根据革命旧址的历史、艺术、科学价值，依法认定或者申报相应级别的文物保护单位。
层级履行核对
-/
def check_d39b0398f916_12 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据革命旧址的历史、艺术、科学价值，依法认定或者申报相应级别的文物保护单位"⟩
theorem rule_d39b0398f916_12 (e : Evidence) :
    review check_d39b0398f916_12 e = .differentLevel ↔
    (e check_d39b0398f916_12).area = .yes ∧ ∃ k, (e check_d39b0398f916_12).category = some k ∧
      k ∉ check_d39b0398f916_12.named := other_level_iff check_d39b0398f916_12 e
example : tests check_d39b0398f916_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第二十三条（节选）　市、县级人民政府应当在项目、资金、基础设施建设、人才培养等方面促进革命旧址合理利用，整合有条件的革命旧址资源，与教育培训、扶贫开发、乡村振兴、文化建设、旅游发展等相结合，纳入相应发展规划。
层级履行核对
-/
def check_d39b0398f916_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在项目、资金、基础设施建设、人才培养等方面促进革命旧址合理利用，整合有条件的革命旧址资源，与教育培训、扶贫开发、乡村振兴、文化建设、旅游发展等相结合，纳入相应发展规划"⟩
theorem rule_d39b0398f916_23 (e : Evidence) :
    review check_d39b0398f916_23 e = .differentLevel ↔
    (e check_d39b0398f916_23).area = .yes ∧ ∃ k, (e check_d39b0398f916_23).category = some k ∧
      k ∉ check_d39b0398f916_23.named := other_level_iff check_d39b0398f916_23 e
example : tests check_d39b0398f916_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第十五条（节选）　市、县级人民政府应当做好水污染防治和生态环境保护工作，确保饮用水水源的水质达到规定标准。
层级履行核对
-/
def check_a11bec652210_15 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "做好水污染防治和生态环境保护工作，确保饮用水水源的水质达到规定标准"⟩
theorem rule_a11bec652210_15 (e : Evidence) :
    review check_a11bec652210_15 e = .differentLevel ↔
    (e check_a11bec652210_15).area = .yes ∧ ∃ k, (e check_a11bec652210_15).category = some k ∧
      k ∉ check_a11bec652210_15.named := other_level_iff check_a11bec652210_15 e
example : tests check_a11bec652210_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
