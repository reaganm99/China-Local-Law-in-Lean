import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第六条（节选）　市、县（市、区）人民政府应当构建完善县（市、区）、部门间人才工作协同机制，加强与其他地区间的平台协作、项目合作、要素流动、生态共建，融入长三角人才一体化发展。
层级履行核对
-/
def check_cfb2d66d102a_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "构建完善县（市、区）、部门间人才工作协同机制，加强与其他地区间的平台协作、项目合作、要素流动、生态共建，融入长三角人才一体化发展"⟩
theorem rule_cfb2d66d102a_6 (e : Evidence) :
    review check_cfb2d66d102a_6 e = .differentLevel ↔
    (e check_cfb2d66d102a_6).area = .yes ∧ ∃ k, (e check_cfb2d66d102a_6).category = some k ∧
      k ∉ check_cfb2d66d102a_6.named := other_level_iff check_cfb2d66d102a_6 e
example : tests check_cfb2d66d102a_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当制定并落实吸引高校毕业生到本市就业创业的激励政策和保障措施，提升高校毕业生就业创业服务水平，培育创业孵化基地、众创空间、留学人员创业园等平台，多渠道促进高校毕业生就业创业。
层级履行核对
-/
def check_cfb2d66d102a_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定并落实吸引高校毕业生到本市就业创业的激励政策和保障措施，提升高校毕业生就业创业服务水平，培育创业孵化基地、众创空间、留学人员创业园等平台，多渠道促进高校毕业生就业创业"⟩
theorem rule_cfb2d66d102a_21 (e : Evidence) :
    review check_cfb2d66d102a_21 e = .differentLevel ↔
    (e check_cfb2d66d102a_21).area = .yes ∧ ∃ k, (e check_cfb2d66d102a_21).category = some k ∧
      k ∉ check_cfb2d66d102a_21.named := other_level_iff check_cfb2d66d102a_21 e
example : tests check_cfb2d66d102a_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第五条（节选）　市、县（市、区）人民政府负责本行政区域内名人文化资源保护利用工作，建立工作协调机制，制定保护利用政策，统筹解决重大问题，将名人文化资源保护利用工作纳入国民经济和社会发展规划纲要。
层级职责核对
-/
def check_2a953d9968cd_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内名人文化资源保护利用工作，建立工作协调机制，制定保护利用政策，统筹解决重大问题，将名人文化资源保护利用工作纳入国民经济和社会发展规划纲要"⟩
theorem rule_2a953d9968cd_5 (e : Evidence) :
    review check_2a953d9968cd_5 e = .differentLevel ↔
    (e check_2a953d9968cd_5).area = .yes ∧ ∃ k, (e check_2a953d9968cd_5).category = some k ∧
      k ∉ check_2a953d9968cd_5.named := other_level_iff check_2a953d9968cd_5 e
example : tests check_2a953d9968cd_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第二十条（节选）　市、县（市、区）人民政府应当发挥本地名人文化资源优势，深化名人文化资源挖掘、研究和传播，推动名人文化资源创造性转化和创新性发展，打造具有影响力和本地特色的名人文化资源品牌。
层级履行核对
-/
def check_2a953d9968cd_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥本地名人文化资源优势，深化名人文化资源挖掘、研究和传播，推动名人文化资源创造性转化和创新性发展，打造具有影响力和本地特色的名人文化资源品牌"⟩
theorem rule_2a953d9968cd_20 (e : Evidence) :
    review check_2a953d9968cd_20 e = .differentLevel ↔
    (e check_2a953d9968cd_20).area = .yes ∧ ∃ k, (e check_2a953d9968cd_20).category = some k ∧
      k ∉ check_2a953d9968cd_20.named := other_level_iff check_2a953d9968cd_20 e
example : tests check_2a953d9968cd_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第二十三条（节选）　市、区人民政府应当构建大运河世界文化遗产综合展示体系，利用博物馆、图书馆、文化馆等公共文化服务设施，以及大运河沿线古镇古村、名人故居、会馆商号、工业遗产等各类场所，因地制宜开展宣传展示活动。
层级履行核对
-/
def check_635aa00eeb3c_23 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "构建大运河世界文化遗产综合展示体系，利用博物馆、图书馆、文化馆等公共文化服务设施，以及大运河沿线古镇古村、名人故居、会馆商号、工业遗产等各类场所，因地制宜开展宣传展示活动"⟩
theorem rule_635aa00eeb3c_23 (e : Evidence) :
    review check_635aa00eeb3c_23 e = .differentLevel ↔
    (e check_635aa00eeb3c_23).area = .yes ∧ ∃ k, (e check_635aa00eeb3c_23).category = some k ∧
      k ∉ check_635aa00eeb3c_23.named := other_level_iff check_635aa00eeb3c_23 e
example : tests check_635aa00eeb3c_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第二十二条（节选）　县（市、区）人民政府应当对家庭养老床位及其所服务的老年人给予适当补贴。
层级履行核对
-/
def check_289913d1a614_22 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "对家庭养老床位及其所服务的老年人给予适当补贴"⟩
theorem rule_289913d1a614_22 (e : Evidence) :
    review check_289913d1a614_22 e = .differentLevel ↔
    (e check_289913d1a614_22).area = .yes ∧ ∃ k, (e check_289913d1a614_22).category = some k ∧
      k ∉ check_289913d1a614_22.named := other_level_iff check_289913d1a614_22 e
example : tests check_289913d1a614_22 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第三十三条（节选）　市和县（市、区）人民政府应当加快推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集和共享，对列入严重失信名单的居家养老服务中心、养老机构和其他养老服务组织以及从业人员采取相应的惩戒措施。
层级履行核对
-/
def check_289913d1a614_33 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加快推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集和共享，对列入严重失信名单的居家养老服务中心、养老机构和其他养老服务组织以及从业人员采取相应的惩戒措施"⟩
theorem rule_289913d1a614_33 (e : Evidence) :
    review check_289913d1a614_33 e = .differentLevel ↔
    (e check_289913d1a614_33).area = .yes ∧ ∃ k, (e check_289913d1a614_33).category = some k ∧
      k ∉ check_289913d1a614_33.named := other_level_iff check_289913d1a614_33 e
example : tests check_289913d1a614_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文节选
第三条（节选）　镇人民政府负责本辖区内市容和环境卫生管理工作，街道办事处负责本辖区内区、县（市）人民政府确定的市容和环境卫生管理工作。
层级职责核对
-/
def check_a1d6f6b3aecc_3 : Rule :=
  ⟨"镇人民政府", [.town], none, false, .assignment, "本辖区内市容和环境卫生管理工作，街道办事处负责本辖区内区、县（市）人民政府确定的市容和环境卫生管理工作"⟩
theorem rule_a1d6f6b3aecc_3 (e : Evidence) :
    review check_a1d6f6b3aecc_3 e = .differentLevel ↔
    (e check_a1d6f6b3aecc_3).area = .yes ∧ ∃ k, (e check_a1d6f6b3aecc_3).category = some k ∧
      k ∉ check_a1d6f6b3aecc_3.named := other_level_iff check_a1d6f6b3aecc_3 e
example : tests check_a1d6f6b3aecc_3 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当出台补助等政策鼓励建房村民采用装配式方式建造农村住房，推广使用建筑墙体保温、太阳能光热、光伏等绿色建筑技术。
层级履行核对
-/
def check_bdb1d17e94fa_36 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "出台补助等政策鼓励建房村民采用装配式方式建造农村住房，推广使用建筑墙体保温、太阳能光热、光伏等绿色建筑技术"⟩
theorem rule_bdb1d17e94fa_36 (e : Evidence) :
    review check_bdb1d17e94fa_36 e = .differentLevel ↔
    (e check_bdb1d17e94fa_36).area = .yes ∧ ∃ k, (e check_bdb1d17e94fa_36).category = some k ∧
      k ∉ check_bdb1d17e94fa_36.named := other_level_iff check_bdb1d17e94fa_36 e
example : tests check_bdb1d17e94fa_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第十七条（节选）　市和县（市、区）人民政府可以在本行政区域内划定禁止网箱养殖、围栏养殖、河蚌育珠的水域，并向社会公告。
层级权限核对
-/
def check_28af1bb4ab61_17 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .power, "在本行政区域内划定禁止网箱养殖、围栏养殖、河蚌育珠的水域，并向社会公告"⟩
theorem rule_28af1bb4ab61_17 (e : Evidence) :
    review check_28af1bb4ab61_17 e = .differentLevel ↔
    (e check_28af1bb4ab61_17).area = .yes ∧ ∃ k, (e check_28af1bb4ab61_17).category = some k ∧
      k ∉ check_28af1bb4ab61_17.named := other_level_iff check_28af1bb4ab61_17 e
example : tests check_28af1bb4ab61_17 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第四条（节选）　市、县（市、区）人民政府应当将越剧保护传承发展工作纳入国民经济和社会发展规划纲要，建立统筹协调机制，研究解决越剧保护传承发展中的体制机制、人才培养、重大题材创作等重大问题，制定、实施支持政策和措施，并将相关经费列入同级财政预算。
层级履行核对
-/
def check_da67583dbcee_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将越剧保护传承发展工作纳入国民经济和社会发展规划纲要，建立统筹协调机制，研究解决越剧保护传承发展中的体制机制、人才培养、重大题材创作等重大问题，制定、实施支持政策和措施，并将相关经费列入同级财政预算"⟩
theorem rule_da67583dbcee_4 (e : Evidence) :
    review check_da67583dbcee_4 e = .differentLevel ↔
    (e check_da67583dbcee_4).area = .yes ∧ ∃ k, (e check_da67583dbcee_4).category = some k ∧
      k ∉ check_da67583dbcee_4.named := other_level_iff check_da67583dbcee_4 e
example : tests check_da67583dbcee_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
