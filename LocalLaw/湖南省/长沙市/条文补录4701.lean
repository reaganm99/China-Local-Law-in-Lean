import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第四条（节选）　市、县（市、区）人民政府及有关部门应当持续优化营商环境，提供规范、便利、高效的政务服务，降低企业制度性交易成本，预防和制止市场经济活动中的不正当竞争行为，为工程机械产业发展营造竞争有序的市场环境。
层级履行核对
-/
def check_7b42d3e9c05b_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "持续优化营商环境，提供规范、便利、高效的政务服务，降低企业制度性交易成本，预防和制止市场经济活动中的不正当竞争行为，为工程机械产业发展营造竞争有序的市场环境"⟩
theorem rule_7b42d3e9c05b_4 (e : Evidence) :
    review check_7b42d3e9c05b_4 e = .differentLevel ↔
    (e check_7b42d3e9c05b_4).area = .yes ∧ ∃ k, (e check_7b42d3e9c05b_4).category = some k ∧
      k ∉ check_7b42d3e9c05b_4.named := other_level_iff check_7b42d3e9c05b_4 e
example : tests check_7b42d3e9c05b_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第四条（节选）　乡（镇）人民政府负责乡道的建设、养护和管理，并协助做好辖区内国道、省道和县道的管理工作。
层级职责核对
-/
def check_6a80de6dc6a8_4 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .assignment, "乡道的建设、养护和管理，并协助做好辖区内国道、省道和县道的管理工作"⟩
theorem rule_6a80de6dc6a8_4 (e : Evidence) :
    review check_6a80de6dc6a8_4 e = .differentLevel ↔
    (e check_6a80de6dc6a8_4).area = .yes ∧ ∃ k, (e check_6a80de6dc6a8_4).category = some k ∧
      k ∉ check_6a80de6dc6a8_4.named := other_level_iff check_6a80de6dc6a8_4 e
example : tests check_6a80de6dc6a8_4 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第十七条（节选）　乡镇人民政府应当支持、指导村民委员会、村集体经济组织将闲置的村集体土地、公共用房等，建设或者改造为农村互助养老服务设施，开展多种形式的居家养老服务。
层级履行核对
-/
def check_74641ee329ee_17 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "支持、指导村民委员会、村集体经济组织将闲置的村集体土地、公共用房等，建设或者改造为农村互助养老服务设施，开展多种形式的居家养老服务"⟩
theorem rule_74641ee329ee_17 (e : Evidence) :
    review check_74641ee329ee_17 e = .differentLevel ↔
    (e check_74641ee329ee_17).area = .yes ∧ ∃ k, (e check_74641ee329ee_17).category = some k ∧
      k ∉ check_74641ee329ee_17.named := other_level_iff check_74641ee329ee_17 e
example : tests check_74641ee329ee_17 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第二十四条（节选）　市、区、县（市）人民政府应当对慈善事业发展作出重大贡献的公民、法人和其他组织予以表彰。
层级履行核对
-/
def check_34afc8529bbb_24 : Rule :=
  ⟨"市、区、县（市）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对慈善事业发展作出重大贡献的公民、法人和其他组织予以表彰"⟩
theorem rule_34afc8529bbb_24 (e : Evidence) :
    review check_34afc8529bbb_24 e = .differentLevel ↔
    (e check_34afc8529bbb_24).area = .yes ∧ ∃ k, (e check_34afc8529bbb_24).category = some k ∧
      k ∉ check_34afc8529bbb_24.named := other_level_iff check_34afc8529bbb_24 e
example : tests check_34afc8529bbb_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当对属于公共财政支出范围的文明行为促进工作，给予经费保障。
层级履行核对
-/
def check_e183ce488332_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对属于公共财政支出范围的文明行为促进工作，给予经费保障"⟩
theorem rule_e183ce488332_23 (e : Evidence) :
    review check_e183ce488332_23 e = .differentLevel ↔
    (e check_e183ce488332_23).area = .yes ∧ ∃ k, (e check_e183ce488332_23).category = some k ∧
      k ∉ check_e183ce488332_23.named := other_level_iff check_e183ce488332_23 e
example : tests check_e183ce488332_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第二十四条（节选）　市、县（市、区）人民政府及有关部门应当科学规划，合理布局，建设和完善盲道、无障碍通道、过街天桥、非机动车停放区等便民利民的市政公用设施、公共文化设施、公益广告宣传设施。
层级履行核对
-/
def check_e183ce488332_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "科学规划，合理布局，建设和完善盲道、无障碍通道、过街天桥、非机动车停放区等便民利民的市政公用设施、公共文化设施、公益广告宣传设施"⟩
theorem rule_e183ce488332_24 (e : Evidence) :
    review check_e183ce488332_24 e = .differentLevel ↔
    (e check_e183ce488332_24).area = .yes ∧ ∃ k, (e check_e183ce488332_24).category = some k ∧
      k ∉ check_e183ce488332_24.named := other_level_iff check_e183ce488332_24 e
example : tests check_e183ce488332_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第二十五条（节选）　市、区、县（市）人民政府应当采取措施，逐步推进城乡集中供水，保障城乡居民的饮用水，并利用价格杠杆等手段鼓励和促进节约用水。
层级履行核对
-/
def check_93c037c72ffe_25 : Rule :=
  ⟨"市、区、县（市）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取措施，逐步推进城乡集中供水，保障城乡居民的饮用水，并利用价格杠杆等手段鼓励和促进节约用水"⟩
theorem rule_93c037c72ffe_25 (e : Evidence) :
    review check_93c037c72ffe_25 e = .differentLevel ↔
    (e check_93c037c72ffe_25).area = .yes ∧ ∃ k, (e check_93c037c72ffe_25).category = some k ∧
      k ∉ check_93c037c72ffe_25.named := other_level_iff check_93c037c72ffe_25 e
example : tests check_93c037c72ffe_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第五十二条（节选）　市人民政府可以协同株洲市、湘潭市人民政府设立生活垃圾科普教育基地，开展生活垃圾减量和分类知识的宣传教育，或者作为三市中小学生研学实践教育活动场所，引导和培养中小学生形成良好的生活垃圾减量与分类意识和行为习惯。
层级权限核对
-/
def check_9a13eacbc090_52 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "协同株洲市、湘潭市人民政府设立生活垃圾科普教育基地，开展生活垃圾减量和分类知识的宣传教育，或者作为三市中小学生研学实践教育活动场所，引导和培养中小学生形成良好的生活垃圾减量与分类意识和行为习惯"⟩
theorem rule_9a13eacbc090_52 (e : Evidence) :
    review check_9a13eacbc090_52 e = .differentLevel ↔
    (e check_9a13eacbc090_52).area = .yes ∧ ∃ k, (e check_9a13eacbc090_52).category = some k ∧
      k ∉ check_9a13eacbc090_52.named := other_level_iff check_9a13eacbc090_52 e
example : tests check_9a13eacbc090_52 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第十九条（节选）　市、区、县（市）人民政府应当在涉及农业发展的专项资金中扶持蔬菜基地建设，引导、鼓励蔬菜生产经营者增加对蔬菜基地的投入。
层级履行核对
-/
def check_3da03c6a3dc5_19 : Rule :=
  ⟨"市、区、县（市）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在涉及农业发展的专项资金中扶持蔬菜基地建设，引导、鼓励蔬菜生产经营者增加对蔬菜基地的投入"⟩
theorem rule_3da03c6a3dc5_19 (e : Evidence) :
    review check_3da03c6a3dc5_19 e = .differentLevel ↔
    (e check_3da03c6a3dc5_19).area = .yes ∧ ∃ k, (e check_3da03c6a3dc5_19).category = some k ∧
      k ∉ check_3da03c6a3dc5_19.named := other_level_iff check_3da03c6a3dc5_19 e
example : tests check_3da03c6a3dc5_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域的行政执法监督工作，其法制工作机构办理本级人民政府行政执法监督的具体工作。
层级职责核对
-/
def check_ad31adc68c0c_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域的行政执法监督工作，其法制工作机构办理本级人民政府行政执法监督的具体工作"⟩
theorem rule_ad31adc68c0c_4 (e : Evidence) :
    review check_ad31adc68c0c_4 e = .differentLevel ↔
    (e check_ad31adc68c0c_4).area = .yes ∧ ∃ k, (e check_ad31adc68c0c_4).category = some k ∧
      k ∉ check_ad31adc68c0c_4.named := other_level_iff check_ad31adc68c0c_4 e
example : tests check_ad31adc68c0c_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
