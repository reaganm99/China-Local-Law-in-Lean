import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第十六条（节选）　市、县（市、区）人民政府应当发挥公园、广场等场所的旅游服务功能，完善城市绿道、骑行专线、健身步道等休闲设施，支持特色街区、主题商圈、文旅综合体等建设，打造共建共享的公共休闲空间。
层级履行核对
-/
def check_97b272618250_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥公园、广场等场所的旅游服务功能，完善城市绿道、骑行专线、健身步道等休闲设施，支持特色街区、主题商圈、文旅综合体等建设，打造共建共享的公共休闲空间"⟩
theorem rule_97b272618250_16 (e : Evidence) :
    review check_97b272618250_16 e = .differentLevel ↔
    (e check_97b272618250_16).area = .yes ∧ ∃ k, (e check_97b272618250_16).category = some k ∧
      k ∉ check_97b272618250_16.named := other_level_iff check_97b272618250_16 e
example : tests check_97b272618250_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第十二条（节选）　市、县（市、区）人民政府应当在保障安全、合法利用的前提下，结合山地、湖泊等资源，建设森林步道、登山步道、健身步道、骑行道等设施。
层级履行核对
-/
def check_3d0e9796345c_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在保障安全、合法利用的前提下，结合山地、湖泊等资源，建设森林步道、登山步道、健身步道、骑行道等设施"⟩
theorem rule_3d0e9796345c_12 (e : Evidence) :
    review check_3d0e9796345c_12 e = .differentLevel ↔
    (e check_3d0e9796345c_12).area = .yes ∧ ∃ k, (e check_3d0e9796345c_12).category = some k ∧
      k ∉ check_3d0e9796345c_12.named := other_level_iff check_3d0e9796345c_12 e
example : tests check_3d0e9796345c_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第十九条（节选）　市、县（市、区）人民政府应当整合社会体育资源，采取奖励、专项资金补助、彩票公益金补助等措施，鼓励国家机关、社会团体、企事业单位在不影响工作、生产秩序和安全的情况下，将内部体育场地设施向社会开放。
层级履行核对
-/
def check_3d0e9796345c_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "整合社会体育资源，采取奖励、专项资金补助、彩票公益金补助等措施，鼓励国家机关、社会团体、企事业单位在不影响工作、生产秩序和安全的情况下，将内部体育场地设施向社会开放"⟩
theorem rule_3d0e9796345c_19 (e : Evidence) :
    review check_3d0e9796345c_19 e = .differentLevel ↔
    (e check_3d0e9796345c_19).area = .yes ∧ ∃ k, (e check_3d0e9796345c_19).category = some k ∧
      k ∉ check_3d0e9796345c_19.named := other_level_iff check_3d0e9796345c_19 e
example : tests check_3d0e9796345c_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当积极探索邻里互助、亲友相助等互助养老模式。
层级履行核对
-/
def check_63739f6a5d7f_41 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "积极探索邻里互助、亲友相助等互助养老模式"⟩
theorem rule_63739f6a5d7f_41 (e : Evidence) :
    review check_63739f6a5d7f_41 e = .differentLevel ↔
    (e check_63739f6a5d7f_41).area = .yes ∧ ∃ k, (e check_63739f6a5d7f_41).category = some k ∧
      k ∉ check_63739f6a5d7f_41.named := other_level_iff check_63739f6a5d7f_41 e
example : tests check_63739f6a5d7f_41 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当健全完善特困老人救助制度，对当年无生活来源、无法定赡养人或者法定赡养人无力赡养、因病（包括自然灾害）致贫的农村特困老年人进行救助，并根据经济社会发展水平逐步提高救助标准。
层级履行核对
-/
def check_63739f6a5d7f_45 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "健全完善特困老人救助制度，对当年无生活来源、无法定赡养人或者法定赡养人无力赡养、因病（包括自然灾害）致贫的农村特困老年人进行救助，并根据经济社会发展水平逐步提高救助标准"⟩
theorem rule_63739f6a5d7f_45 (e : Evidence) :
    review check_63739f6a5d7f_45 e = .differentLevel ↔
    (e check_63739f6a5d7f_45).area = .yes ∧ ∃ k, (e check_63739f6a5d7f_45).category = some k ∧
      k ∉ check_63739f6a5d7f_45.named := other_level_iff check_63739f6a5d7f_45 e
example : tests check_63739f6a5d7f_45 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第十一条（节选）　市、县（市、区）人民政府城市绿化主管部门应当会同城乡规划等部门，将具有生态功能、服务功能和长期保护价值的城市事实绿地，报本级人民政府批准后，确定为永久保护绿地，并在永久保护绿地的显著位置设立告示牌。
层级履行核对
-/
def check_2d6f0502d85c_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "城市绿化主管部门"), false, .duty, "会同城乡规划等部门，将具有生态功能、服务功能和长期保护价值的城市事实绿地，报本级人民政府批准后，确定为永久保护绿地，并在永久保护绿地的显著位置设立告示牌"⟩
theorem rule_2d6f0502d85c_11 (e : Evidence) :
    review check_2d6f0502d85c_11 e = .differentLevel ↔
    (e check_2d6f0502d85c_11).area = .yes ∧ ∃ k, (e check_2d6f0502d85c_11).category = some k ∧
      k ∉ check_2d6f0502d85c_11.named := other_level_iff check_2d6f0502d85c_11 e
example : tests check_2d6f0502d85c_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第十二条（节选）　市、县（市、区）人民政府应当完善对乡村医生的相关待遇政策，根据经济社会发展水平逐步提高乡村医生的岗位补助，支持乡村医生参加社会保险，按照规定提高社会保险待遇水平。
层级履行核对
-/
def check_e566fd6e885a_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "完善对乡村医生的相关待遇政策，根据经济社会发展水平逐步提高乡村医生的岗位补助，支持乡村医生参加社会保险，按照规定提高社会保险待遇水平"⟩
theorem rule_e566fd6e885a_12 (e : Evidence) :
    review check_e566fd6e885a_12 e = .differentLevel ↔
    (e check_e566fd6e885a_12).area = .yes ∧ ∃ k, (e check_e566fd6e885a_12).category = some k ∧
      k ∉ check_e566fd6e885a_12.named := other_level_iff check_e566fd6e885a_12 e
example : tests check_e566fd6e885a_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第十一条（节选）　市、县（市、区）人民政府应当调整、优化产业结构，推进清洁生产，严格控制新建、改建、扩建钢铁、建材、冶铸、化工、焦化等行业的高排放、高污染项目。
层级履行核对
-/
def check_4a6dbf91c731_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "调整、优化产业结构，推进清洁生产，严格控制新建、改建、扩建钢铁、建材、冶铸、化工、焦化等行业的高排放、高污染项目"⟩
theorem rule_4a6dbf91c731_11 (e : Evidence) :
    review check_4a6dbf91c731_11 e = .differentLevel ↔
    (e check_4a6dbf91c731_11).area = .yes ∧ ∃ k, (e check_4a6dbf91c731_11).category = some k ∧
      k ∉ check_4a6dbf91c731_11.named := other_level_iff check_4a6dbf91c731_11 e
example : tests check_4a6dbf91c731_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第十八条（节选）　市、县（市、区）人民政府可以根据大气环境质量状况，在一定区域或者时间内限制机动车行驶，采取增加公交运力、免费乘坐等措施，方便公众出行。
层级权限核对
-/
def check_4a6dbf91c731_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .power, "根据大气环境质量状况，在一定区域或者时间内限制机动车行驶，采取增加公交运力、免费乘坐等措施，方便公众出行"⟩
theorem rule_4a6dbf91c731_18 (e : Evidence) :
    review check_4a6dbf91c731_18 e = .differentLevel ↔
    (e check_4a6dbf91c731_18).area = .yes ∧ ∃ k, (e check_4a6dbf91c731_18).category = some k ∧
      k ∉ check_4a6dbf91c731_18.named := other_level_iff check_4a6dbf91c731_18 e
example : tests check_4a6dbf91c731_18 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当淘汰不符合规定的燃煤锅炉。
层级履行核对
-/
def check_4a6dbf91c731_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "淘汰不符合规定的燃煤锅炉"⟩
theorem rule_4a6dbf91c731_27 (e : Evidence) :
    review check_4a6dbf91c731_27 e = .differentLevel ↔
    (e check_4a6dbf91c731_27).area = .yes ∧ ∃ k, (e check_4a6dbf91c731_27).category = some k ∧
      k ∉ check_4a6dbf91c731_27.named := other_level_iff check_4a6dbf91c731_27 e
example : tests check_4a6dbf91c731_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第八条（节选）　市、县（市、区）人民政府应当对保护太行古堡群作出突出贡献的组织和个人给予表彰奖励。
层级履行核对
-/
def check_ac4325271650_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对保护太行古堡群作出突出贡献的组织和个人给予表彰奖励"⟩
theorem rule_ac4325271650_8 (e : Evidence) :
    review check_ac4325271650_8 e = .differentLevel ↔
    (e check_ac4325271650_8).area = .yes ∧ ∃ k, (e check_ac4325271650_8).category = some k ∧
      k ∉ check_ac4325271650_8.named := other_level_iff check_ac4325271650_8 e
example : tests check_ac4325271650_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当在泉域保护范围内合理拦蓄洪水，涵养水源，防治水土流失和水资源污染，推进山水林田湖草沙一体化保护和修复。
层级履行核对
-/
def check_9391715c42a3_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "在泉域保护范围内合理拦蓄洪水，涵养水源，防治水土流失和水资源污染，推进山水林田湖草沙一体化保护和修复"⟩
theorem rule_9391715c42a3_9 (e : Evidence) :
    review check_9391715c42a3_9 e = .differentLevel ↔
    (e check_9391715c42a3_9).area = .yes ∧ ∃ k, (e check_9391715c42a3_9).category = some k ∧
      k ∉ check_9391715c42a3_9.named := other_level_iff check_9391715c42a3_9 e
example : tests check_9391715c42a3_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第七条（节选）　市、县（市、区）人民政府应当将由政府投资和扶持社会资本投资建设的公共停车场项目所需资金纳入本级财政预算。
层级履行核对
-/
def check_75f9b2eea2da_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将由政府投资和扶持社会资本投资建设的公共停车场项目所需资金纳入本级财政预算"⟩
theorem rule_75f9b2eea2da_7 (e : Evidence) :
    review check_75f9b2eea2da_7 e = .differentLevel ↔
    (e check_75f9b2eea2da_7).area = .yes ∧ ∃ k, (e check_75f9b2eea2da_7).category = some k ∧
      k ∉ check_75f9b2eea2da_7.named := other_level_iff check_75f9b2eea2da_7 e
example : tests check_75f9b2eea2da_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第十三条（节选）　市、县（市、区）人民政府应当在用地取得、城建费用减免、资金补助和经营环境优化等方面制定投资建设公共停车场的优惠政策。
层级履行核对
-/
def check_75f9b2eea2da_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在用地取得、城建费用减免、资金补助和经营环境优化等方面制定投资建设公共停车场的优惠政策"⟩
theorem rule_75f9b2eea2da_13 (e : Evidence) :
    review check_75f9b2eea2da_13 e = .differentLevel ↔
    (e check_75f9b2eea2da_13).area = .yes ∧ ∃ k, (e check_75f9b2eea2da_13).category = some k ∧
      k ∉ check_75f9b2eea2da_13.named := other_level_iff check_75f9b2eea2da_13 e
example : tests check_75f9b2eea2da_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第五条（节选）　县（市、区）人民政府应当把村庄规划、土地利用总体规划、主体功能区规划以及乡村振兴战略总体规划有机衔接，统筹城乡基础设施建设，弘扬传统文化，挖掘自然资源禀赋，保护乡村历史风貌，发展特色产业，建设乡风文明、宜居富裕的美丽村庄。
层级履行核对
-/
def check_f1fafba5e8d3_5 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "把村庄规划、土地利用总体规划、主体功能区规划以及乡村振兴战略总体规划有机衔接，统筹城乡基础设施建设，弘扬传统文化，挖掘自然资源禀赋，保护乡村历史风貌，发展特色产业，建设乡风文明、宜居富裕的美丽村庄"⟩
theorem rule_f1fafba5e8d3_5 (e : Evidence) :
    review check_f1fafba5e8d3_5 e = .differentLevel ↔
    (e check_f1fafba5e8d3_5).area = .yes ∧ ∃ k, (e check_f1fafba5e8d3_5).category = some k ∧
      k ∉ check_f1fafba5e8d3_5.named := other_level_iff check_f1fafba5e8d3_5 e
example : tests check_f1fafba5e8d3_5 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第三十一条（节选）　县（市、区）人民政府应当大力推进农林文旅康产业融合发展，创建地域特色农业产业，建立健全农村一二三产业发展体系，促进乡村振兴。
层级履行核对
-/
def check_f1fafba5e8d3_31 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "大力推进农林文旅康产业融合发展，创建地域特色农业产业，建立健全农村一二三产业发展体系，促进乡村振兴"⟩
theorem rule_f1fafba5e8d3_31 (e : Evidence) :
    review check_f1fafba5e8d3_31 e = .differentLevel ↔
    (e check_f1fafba5e8d3_31).area = .yes ∧ ∃ k, (e check_f1fafba5e8d3_31).category = some k ∧
      k ∉ check_f1fafba5e8d3_31.named := other_level_iff check_f1fafba5e8d3_31 e
example : tests check_f1fafba5e8d3_31 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当在沁河流域范围内实施国家节水行动方案，统筹兼顾生产、生活和生态用水，严格水资源消耗总量和强度控制管理，全面提升用水效率，建设节水型社会。
层级履行核对
-/
def check_597826c4111f_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在沁河流域范围内实施国家节水行动方案，统筹兼顾生产、生活和生态用水，严格水资源消耗总量和强度控制管理，全面提升用水效率，建设节水型社会"⟩
theorem rule_597826c4111f_25 (e : Evidence) :
    review check_597826c4111f_25 e = .differentLevel ↔
    (e check_597826c4111f_25).area = .yes ∧ ∃ k, (e check_597826c4111f_25).category = some k ∧
      k ∉ check_597826c4111f_25.named := other_level_iff check_597826c4111f_25 e
example : tests check_597826c4111f_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当坚持保护优先、自然恢复为主的原则，推进山水林田湖草沙系统治理，修复生态系统结构和功能，提高流域生态环境承载能力，维护流域生态系统健康。
层级履行核对
-/
def check_597826c4111f_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持保护优先、自然恢复为主的原则，推进山水林田湖草沙系统治理，修复生态系统结构和功能，提高流域生态环境承载能力，维护流域生态系统健康"⟩
theorem rule_597826c4111f_33 (e : Evidence) :
    review check_597826c4111f_33 e = .differentLevel ↔
    (e check_597826c4111f_33).area = .yes ∧ ∃ k, (e check_597826c4111f_33).category = some k ∧
      k ∉ check_597826c4111f_33.named := other_level_iff check_597826c4111f_33 e
example : tests check_597826c4111f_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当在煤矿采空区、矸石山区、煤层气集中开采区等区域，划定重点生态修复治理区，实施区域性生态修复。
层级履行核对
-/
def check_597826c4111f_43 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在煤矿采空区、矸石山区、煤层气集中开采区等区域，划定重点生态修复治理区，实施区域性生态修复"⟩
theorem rule_597826c4111f_43 (e : Evidence) :
    review check_597826c4111f_43 e = .differentLevel ↔
    (e check_597826c4111f_43).area = .yes ∧ ∃ k, (e check_597826c4111f_43).category = some k ∧
      k ∉ check_597826c4111f_43.named := other_level_iff check_597826c4111f_43 e
example : tests check_597826c4111f_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第十七条（节选）　市、县（市、区）人民政府应当坚持自然恢复为主、自然恢复与人工修复相结合的原则，加强湿地修复工作，恢复湿地面积，提高湿地生态系统质量。
层级履行核对
-/
def check_2b42f313ba9f_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持自然恢复为主、自然恢复与人工修复相结合的原则，加强湿地修复工作，恢复湿地面积，提高湿地生态系统质量"⟩
theorem rule_2b42f313ba9f_17 (e : Evidence) :
    review check_2b42f313ba9f_17 e = .differentLevel ↔
    (e check_2b42f313ba9f_17).area = .yes ∧ ∃ k, (e check_2b42f313ba9f_17).category = some k ∧
      k ∉ check_2b42f313ba9f_17.named := other_level_iff check_2b42f313ba9f_17 e
example : tests check_2b42f313ba9f_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
