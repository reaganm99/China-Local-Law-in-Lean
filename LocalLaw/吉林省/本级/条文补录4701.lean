import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第十四条（节选）　省人民政府有关主管部门应当在省人民代表大会常务委员会举行会议审查和批准预算调整方案的一个月前，将预算调整初步方案送交省人民代表大会预算委员会进行初步审查，预算委员会形成初步审查意见后，交省人民政府有关主管部门研究处理。
层级履行核对
-/
def check_3f7a809d3a08_14 : Rule :=
  ⟨"省人民政府", [.province], (some "有关主管部门"), false, .duty, "在省人民代表大会常务委员会举行会议审查和批准预算调整方案的一个月前，将预算调整初步方案送交省人民代表大会预算委员会进行初步审查，预算委员会形成初步审查意见后，交省人民政府有关主管部门研究处理"⟩
theorem rule_3f7a809d3a08_14 (e : Evidence) :
    review check_3f7a809d3a08_14 e = .differentLevel ↔
    (e check_3f7a809d3a08_14).area = .yes ∧ ∃ k, (e check_3f7a809d3a08_14).category = some k ∧
      k ∉ check_3f7a809d3a08_14.named := other_level_iff check_3f7a809d3a08_14 e
example : tests check_3f7a809d3a08_14 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第六十五条（节选）　省人民政府及有关部门应当将国家机关、事业单位履约情况纳入营商环境评价内容。
层级履行核对
-/
def check_f3f86511181f_65 : Rule :=
  ⟨"省人民政府", [.province], (some "有关部门"), true, .duty, "将国家机关、事业单位履约情况纳入营商环境评价内容"⟩
theorem rule_f3f86511181f_65 (e : Evidence) :
    review check_f3f86511181f_65 e = .differentLevel ↔
    (e check_f3f86511181f_65).area = .yes ∧ ∃ k, (e check_f3f86511181f_65).category = some k ∧
      k ∉ check_f3f86511181f_65.named := other_level_iff check_f3f86511181f_65 e
example : tests check_f3f86511181f_65 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第四十二条（节选）　县级以上人民政府及其有关部门应当坚持社会化、专业化和市场化原则，推进中小企业公共服务体系建设，采取资助、购买服务、奖励等方式，支持各类服务机构为中小企业提供创业培训与辅导、管理咨询、信息咨询、信用服务、市场营销、投资融资、财会税务、产权交易、技术支持、知识产权保护、人才引进、对外合作、展览展销和法律咨询等服务。
层级履行核对
-/
def check_29f2b5dcb97a_42 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "坚持社会化、专业化和市场化原则，推进中小企业公共服务体系建设，采取资助、购买服务、奖励等方式，支持各类服务机构为中小企业提供创业培训与辅导、管理咨询、信息咨询、信用服务、市场营销、投资融资、财会税务、产权交易、技术支持、知识产权保护、人才引进、对外合作、展览展销和法律咨询等服务"⟩
theorem rule_29f2b5dcb97a_42 (e : Evidence) :
    review check_29f2b5dcb97a_42 e = .differentLevel ↔
    (e check_29f2b5dcb97a_42).area = .yes ∧ ∃ k, (e check_29f2b5dcb97a_42).category = some k ∧
      k ∉ check_29f2b5dcb97a_42.named := other_level_iff check_29f2b5dcb97a_42 e
example : tests check_29f2b5dcb97a_42 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第五十三条（节选）　县级以上人民政府可以通过出让县道、乡道、村道的冠名权、绿化经营权、广告经营权、路边资源开发经营权等方式筹集社会资金，用于县道、乡道、村道的建设、养护。
层级权限核对
-/
def check_7a7bb120f123_53 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "通过出让县道、乡道、村道的冠名权、绿化经营权、广告经营权、路边资源开发经营权等方式筹集社会资金，用于县道、乡道、村道的建设、养护"⟩
theorem rule_7a7bb120f123_53 (e : Evidence) :
    review check_7a7bb120f123_53 e = .differentLevel ↔
    (e check_7a7bb120f123_53).area = .yes ∧ ∃ k, (e check_7a7bb120f123_53).category = some k ∧
      k ∉ check_7a7bb120f123_53.named := other_level_iff check_7a7bb120f123_53 e
example : tests check_7a7bb120f123_53 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第四十三条（节选）　县级以上人民政府农业机械行政主管部门负责农业机械化社会服务体系的建设规划和监督管理，鼓励和引导农业机械化服务组织提供农业机械示范推广、实用技术培训、跨地区或者委托作业、维修、信息、中介等社会化服务。
层级职责核对
-/
def check_5659c0141131_43 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业机械行政主管部门"), false, .assignment, "农业机械化社会服务体系的建设规划和监督管理，鼓励和引导农业机械化服务组织提供农业机械示范推广、实用技术培训、跨地区或者委托作业、维修、信息、中介等社会化服务"⟩
theorem rule_5659c0141131_43 (e : Evidence) :
    review check_5659c0141131_43 e = .differentLevel ↔
    (e check_5659c0141131_43).area = .yes ∧ ∃ k, (e check_5659c0141131_43).category = some k ∧
      k ∉ check_5659c0141131_43.named := other_level_iff check_5659c0141131_43 e
example : tests check_5659c0141131_43 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第四条（节选）　县级人民政府交通运输主管部门负责提出本行政区域内农村公路建设、养护计划建议，农村公路养护资金的安排使用，农村公路建设市场、工程质量与安全生产监管。
层级职责核对
-/
def check_2bc483dbde76_4 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "交通运输主管部门"), false, .assignment, "提出本行政区域内农村公路建设、养护计划建议，农村公路养护资金的安排使用，农村公路建设市场、工程质量与安全生产监管"⟩
theorem rule_2bc483dbde76_4 (e : Evidence) :
    review check_2bc483dbde76_4 e = .differentLevel ↔
    (e check_2bc483dbde76_4).area = .yes ∧ ∃ k, (e check_2bc483dbde76_4).category = some k ∧
      k ∉ check_2bc483dbde76_4.named := other_level_iff check_2bc483dbde76_4 e
example : tests check_2bc483dbde76_4 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第十七条（节选）　县级以上人民政府古树名木主管部门可以结合古树名木资源普查、补充调查情况，确定树龄在八十年以上不满一百年的树木作为古树后备资源，予以保护管理。
层级权限核对
-/
def check_0a1b5ce57a17_17 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "古树名木主管部门"), false, .power, "结合古树名木资源普查、补充调查情况，确定树龄在八十年以上不满一百年的树木作为古树后备资源，予以保护管理"⟩
theorem rule_0a1b5ce57a17_17 (e : Evidence) :
    review check_0a1b5ce57a17_17 e = .differentLevel ↔
    (e check_0a1b5ce57a17_17).area = .yes ∧ ∃ k, (e check_0a1b5ce57a17_17).category = some k ∧
      k ∉ check_0a1b5ce57a17_17.named := other_level_iff check_0a1b5ce57a17_17 e
example : tests check_0a1b5ce57a17_17 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第二十九条（节选）　县级以上人民政府负责本行政区域内土地征收工作，发布征收土地预公告，组织开展拟征收土地现状调查、社会稳定风险评估，确定并公告征地补偿安置方案，发布征收土地公告，作出征地补偿安置决定等。
层级职责核对
-/
def check_818527fe48c0_29 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内土地征收工作，发布征收土地预公告，组织开展拟征收土地现状调查、社会稳定风险评估，确定并公告征地补偿安置方案，发布征收土地公告，作出征地补偿安置决定等"⟩
theorem rule_818527fe48c0_29 (e : Evidence) :
    review check_818527fe48c0_29 e = .differentLevel ↔
    (e check_818527fe48c0_29).area = .yes ∧ ∃ k, (e check_818527fe48c0_29).category = some k ∧
      k ∉ check_818527fe48c0_29.named := other_level_iff check_818527fe48c0_29 e
example : tests check_818527fe48c0_29 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第六条（节选）　县级以上地方人民政府国土资源主管部门负责本行政区域内地质灾害防治的组织、协调、指导和监督工作，其他有关部门按照各自的职责负责有关的地质灾害防治工作。
层级职责核对
-/
def check_2d8205710ad5_6 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "国土资源主管部门"), false, .assignment, "本行政区域内地质灾害防治的组织、协调、指导和监督工作，其他有关部门按照各自的职责负责有关的地质灾害防治工作"⟩
theorem rule_2d8205710ad5_6 (e : Evidence) :
    review check_2d8205710ad5_6 e = .differentLevel ↔
    (e check_2d8205710ad5_6).area = .yes ∧ ∃ k, (e check_2d8205710ad5_6).category = some k ∧
      k ∉ check_2d8205710ad5_6.named := other_level_iff check_2d8205710ad5_6 e
example : tests check_2d8205710ad5_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第二十九条（节选）　省人民政府各部门负责汇聚本部门、本系统采集或者产生的公共数据，并统筹本领域内公共企事业单位公共数据的汇聚工作；
层级职责核对
-/
def check_d64efb7df639_29 : Rule :=
  ⟨"省人民政府", [.province], (some "各部门"), false, .assignment, "汇聚本部门、本系统采集或者产生的公共数据，并统筹本领域内公共企事业单位公共数据的汇聚工作"⟩
theorem rule_d64efb7df639_29 (e : Evidence) :
    review check_d64efb7df639_29 e = .differentLevel ↔
    (e check_d64efb7df639_29).area = .yes ∧ ∃ k, (e check_d64efb7df639_29).category = some k ∧
      k ∉ check_d64efb7df639_29.named := other_level_iff check_d64efb7df639_29 e
example : tests check_d64efb7df639_29 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第八条（节选）　县级以上人民政府人力资源和社会保障行政部门负责本行政区域内的促进就业和监督检查工作，其所属的就业服务机构具体负责日常的管理和服务工作。
层级职责核对
-/
def check_e90f7417c287_8 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "人力资源和社会保障行政部门"), false, .assignment, "本行政区域内的促进就业和监督检查工作，其所属的就业服务机构具体负责日常的管理和服务工作"⟩
theorem rule_e90f7417c287_8 (e : Evidence) :
    review check_e90f7417c287_8 e = .differentLevel ↔
    (e check_e90f7417c287_8).area = .yes ∧ ∃ k, (e check_e90f7417c287_8).category = some k ∧
      k ∉ check_e90f7417c287_8.named := other_level_iff check_e90f7417c287_8 e
example : tests check_e90f7417c287_8 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第五十条（节选）　县级以上人民政府应当建立健全就业困难人员信息数据库，对就业困难人员的确定、就业状态和退出实行动态管理。
层级履行核对
-/
def check_e90f7417c287_50 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "建立健全就业困难人员信息数据库，对就业困难人员的确定、就业状态和退出实行动态管理"⟩
theorem rule_e90f7417c287_50 (e : Evidence) :
    review check_e90f7417c287_50 e = .differentLevel ↔
    (e check_e90f7417c287_50).area = .yes ∧ ∃ k, (e check_e90f7417c287_50).category = some k ∧
      k ∉ check_e90f7417c287_50.named := other_level_iff check_e90f7417c287_50 e
example : tests check_e90f7417c287_50 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第二十九条（节选）　省人民政府可以根据松花江流域水环境质量改善的要求，明确执行水污染物特别排放限值的具体地域范围和实施时间，应对化冰期、汛期等特别时段的水质超标风险。
层级权限核对
-/
def check_d30df981da4e_29 : Rule :=
  ⟨"省人民政府", [.province], none, false, .power, "根据松花江流域水环境质量改善的要求，明确执行水污染物特别排放限值的具体地域范围和实施时间，应对化冰期、汛期等特别时段的水质超标风险"⟩
theorem rule_d30df981da4e_29 (e : Evidence) :
    review check_d30df981da4e_29 e = .differentLevel ↔
    (e check_d30df981da4e_29).area = .yes ∧ ∃ k, (e check_d30df981da4e_29).category = some k ∧
      k ∉ check_d30df981da4e_29.named := other_level_iff check_d30df981da4e_29 e
example : tests check_d30df981da4e_29 =
    [.empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第十条（节选）　县级以上人民政府应当推广使用民用建筑节能与新型墙体材料的新技术、新工艺、新材料和新设备，限制使用或者禁止使用能源消耗高的技术、工艺、材料和设备。
层级履行核对
-/
def check_c31abd5f85ef_10 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "推广使用民用建筑节能与新型墙体材料的新技术、新工艺、新材料和新设备，限制使用或者禁止使用能源消耗高的技术、工艺、材料和设备"⟩
theorem rule_c31abd5f85ef_10 (e : Evidence) :
    review check_c31abd5f85ef_10 e = .differentLevel ↔
    (e check_c31abd5f85ef_10).area = .yes ∧ ∃ k, (e check_c31abd5f85ef_10).category = some k ∧
      k ∉ check_c31abd5f85ef_10.named := other_level_iff check_c31abd5f85ef_10 e
example : tests check_c31abd5f85ef_10 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当结合实际健全政府性融资担保体系，通过资本金补充、风险补偿等方式，对政府性融资担保机构给予支持，引导政府性融资担保机构扩大业务覆盖范围、合理厘定担保费率，为民营经济组织融资提供增信服务。
层级履行核对
-/
def check_18a634f3a76b_24 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "结合实际健全政府性融资担保体系，通过资本金补充、风险补偿等方式，对政府性融资担保机构给予支持，引导政府性融资担保机构扩大业务覆盖范围、合理厘定担保费率，为民营经济组织融资提供增信服务"⟩
theorem rule_18a634f3a76b_24 (e : Evidence) :
    review check_18a634f3a76b_24 e = .differentLevel ↔
    (e check_18a634f3a76b_24).area = .yes ∧ ∃ k, (e check_18a634f3a76b_24).category = some k ∧
      k ∉ check_18a634f3a76b_24.named := other_level_iff check_18a634f3a76b_24 e
example : tests check_18a634f3a76b_24 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第五十九条（节选）　县级以上人民政府工业和信息化部门应当会同国有资产监管部门、商务部门，组织大型企业和中小民营经济组织开展合资合作、产品协作、技术对接、场景开放等活动，鼓励大型企业通过专业分工、服务外包、订单共享等形式带动中小民营经济组织协同发展，促进中小民营经济组织的产品和服务进入大型企业的供应链体系，推动创新链、产业链、资金链、人才链融合发展。
层级履行核对
-/
def check_18a634f3a76b_59 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "工业和信息化部门"), false, .duty, "会同国有资产监管部门、商务部门，组织大型企业和中小民营经济组织开展合资合作、产品协作、技术对接、场景开放等活动，鼓励大型企业通过专业分工、服务外包、订单共享等形式带动中小民营经济组织协同发展，促进中小民营经济组织的产品和服务进入大型企业的供应链体系，推动创新链、产业链、资金链、人才链融合发展"⟩
theorem rule_18a634f3a76b_59 (e : Evidence) :
    review check_18a634f3a76b_59 e = .differentLevel ↔
    (e check_18a634f3a76b_59).area = .yes ∧ ∃ k, (e check_18a634f3a76b_59).category = some k ∧
      k ∉ check_18a634f3a76b_59.named := other_level_iff check_18a634f3a76b_59 e
example : tests check_18a634f3a76b_59 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第五条（节选）　省人民政府水行政主管部门负责本省行政区域内河道管理的监督、指导，组织协调跨地区边界河道的管理工作；
层级职责核对
-/
def check_01dab53e3469_5 : Rule :=
  ⟨"省人民政府", [.province], (some "水行政主管部门"), false, .assignment, "本省行政区域内河道管理的监督、指导，组织协调跨地区边界河道的管理工作"⟩
theorem rule_01dab53e3469_5 (e : Evidence) :
    review check_01dab53e3469_5 e = .differentLevel ↔
    (e check_01dab53e3469_5).area = .yes ∧ ∃ k, (e check_01dab53e3469_5).category = some k ∧
      k ∉ check_01dab53e3469_5.named := other_level_iff check_01dab53e3469_5 e
example : tests check_01dab53e3469_5 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第十六条（节选）　省人民政府渔业行政主管部门负责组织渔业资源的调查和评估，确定全省捕捞限额总量，报经省人民政府批准后，逐级分解下达。
层级职责核对
-/
def check_cd30c5ab4628_16 : Rule :=
  ⟨"省人民政府", [.province], (some "渔业行政主管部门"), false, .assignment, "组织渔业资源的调查和评估，确定全省捕捞限额总量，报经省人民政府批准后，逐级分解下达"⟩
theorem rule_cd30c5ab4628_16 (e : Evidence) :
    review check_cd30c5ab4628_16 e = .differentLevel ↔
    (e check_cd30c5ab4628_16).area = .yes ∧ ∃ k, (e check_cd30c5ab4628_16).category = some k ∧
      k ∉ check_cd30c5ab4628_16.named := other_level_iff check_cd30c5ab4628_16 e
example : tests check_cd30c5ab4628_16 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第二十六条（节选）　县级以上人民政府应当按照统一领导、分级负责、属地管理为主的粮食应急管理体制要求，加强粮食应急体系建设，制定本行政区域粮食应急预案，健全布局合理、运转高效协调的粮食应急储存、运输、加工、供应网络，必要时建立粮食紧急疏运机制，确保具备与应急需求相适应的粮食应急能力，定期开展应急演练和培训。
层级履行核对
-/
def check_48e77c1b2f4f_26 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "按照统一领导、分级负责、属地管理为主的粮食应急管理体制要求，加强粮食应急体系建设，制定本行政区域粮食应急预案，健全布局合理、运转高效协调的粮食应急储存、运输、加工、供应网络，必要时建立粮食紧急疏运机制，确保具备与应急需求相适应的粮食应急能力，定期开展应急演练和培训"⟩
theorem rule_48e77c1b2f4f_26 (e : Evidence) :
    review check_48e77c1b2f4f_26 e = .differentLevel ↔
    (e check_48e77c1b2f4f_26).area = .yes ∧ ∃ k, (e check_48e77c1b2f4f_26).category = some k ∧
      k ∉ check_48e77c1b2f4f_26.named := other_level_iff check_48e77c1b2f4f_26 e
example : tests check_48e77c1b2f4f_26 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第七条（节选）　县级以上人民政府负责本行政区域内红色资源保护传承工作，将红色资源保护传承纳入本级国民经济和社会发展规划。
层级职责核对
-/
def check_72d025b3457e_7 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内红色资源保护传承工作，将红色资源保护传承纳入本级国民经济和社会发展规划"⟩
theorem rule_72d025b3457e_7 (e : Evidence) :
    review check_72d025b3457e_7 e = .differentLevel ↔
    (e check_72d025b3457e_7).area = .yes ∧ ∃ k, (e check_72d025b3457e_7).category = some k ∧
      k ∉ check_72d025b3457e_7.named := other_level_iff check_72d025b3457e_7 e
example : tests check_72d025b3457e_7 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第七条（节选）　县级以上人民政府教育主管部门负责校企合作工作的综合协调和宏观管理，会同有关部门做好相关工作。
层级职责核对
-/
def check_0cf2fb8e93ea_7 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "教育主管部门"), false, .assignment, "校企合作工作的综合协调和宏观管理，会同有关部门做好相关工作"⟩
theorem rule_0cf2fb8e93ea_7 (e : Evidence) :
    review check_0cf2fb8e93ea_7 e = .differentLevel ↔
    (e check_0cf2fb8e93ea_7).area = .yes ∧ ∃ k, (e check_0cf2fb8e93ea_7).category = some k ∧
      k ∉ check_0cf2fb8e93ea_7.named := other_level_iff check_0cf2fb8e93ea_7 e
example : tests check_0cf2fb8e93ea_7 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第六条（节选）　县级以上人民政府草原主管部门设立的草原监督管理机构负责本行政区域内草原监督管理具体工作。
层级职责核对
-/
def check_85509be71e2d_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "草原主管部门设立的草原监督管理机构"), false, .assignment, "本行政区域内草原监督管理具体工作"⟩
theorem rule_85509be71e2d_6 (e : Evidence) :
    review check_85509be71e2d_6 e = .differentLevel ↔
    (e check_85509be71e2d_6).area = .yes ∧ ∃ k, (e check_85509be71e2d_6).category = some k ∧
      k ∉ check_85509be71e2d_6.named := other_level_iff check_85509be71e2d_6 e
example : tests check_85509be71e2d_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第十八条（节选）　省人民政府应当落实不同主体功能区的产业项目差别化市场准入政策，明确禁止开发区域、限制开发区域准入事项，明确优化开发区域、重点开发区域禁止和限制发展的产业，按照相关技术规范制定环境准入负面清单。
层级履行核对
-/
def check_219ff7648ca9_18 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "落实不同主体功能区的产业项目差别化市场准入政策，明确禁止开发区域、限制开发区域准入事项，明确优化开发区域、重点开发区域禁止和限制发展的产业，按照相关技术规范制定环境准入负面清单"⟩
theorem rule_219ff7648ca9_18 (e : Evidence) :
    review check_219ff7648ca9_18 e = .differentLevel ↔
    (e check_219ff7648ca9_18).area = .yes ∧ ∃ k, (e check_219ff7648ca9_18).category = some k ∧
      k ∉ check_219ff7648ca9_18.named := other_level_iff check_219ff7648ca9_18 e
example : tests check_219ff7648ca9_18 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第五条（节选）　县级人民政府可以依托县级交通运输部门或者由上级邮政管理部门设置派出机构履行监管职责，具体形式由上级邮政管理部门与有关人民政府协商确定。
层级权限核对
-/
def check_efd5e265efff_5 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .power, "依托县级交通运输部门或者由上级邮政管理部门设置派出机构履行监管职责，具体形式由上级邮政管理部门与有关人民政府协商确定"⟩
theorem rule_efd5e265efff_5 (e : Evidence) :
    review check_efd5e265efff_5 e = .differentLevel ↔
    (e check_efd5e265efff_5).area = .yes ∧ ∃ k, (e check_efd5e265efff_5).category = some k ∧
      k ∉ check_efd5e265efff_5.named := other_level_iff check_efd5e265efff_5 e
example : tests check_efd5e265efff_5 =
    [.differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第十七条（节选）　县级以上人民政府文化主管部门负责认定本级代表性项目的代表性传承人（以下简称传承人），建立本级传承人名单以及信息资料库。
层级职责核对
-/
def check_fbe185460fad_17 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "文化主管部门"), false, .assignment, "认定本级代表性项目的代表性传承人（以下简称传承人），建立本级传承人名单以及信息资料库"⟩
theorem rule_fbe185460fad_17 (e : Evidence) :
    review check_fbe185460fad_17 e = .differentLevel ↔
    (e check_fbe185460fad_17).area = .yes ∧ ∃ k, (e check_fbe185460fad_17).category = some k ∧
      k ∉ check_fbe185460fad_17.named := other_level_iff check_fbe185460fad_17 e
example : tests check_fbe185460fad_17 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第二十一条（节选）　县级以上人民政府农业农村主管部门应当会同有关部门推广科学的耕作制度，针对耕作层变薄、有机质含量降低、土壤板结等问题，推进梨树模式等黑土地保护模式的创新示范和应用，因地制宜实行轮作等用地养地相结合的种植制度，按照国家有关规定推广适度休耕；
层级履行核对
-/
def check_39b7b0810824_21 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业农村主管部门"), false, .duty, "会同有关部门推广科学的耕作制度，针对耕作层变薄、有机质含量降低、土壤板结等问题，推进梨树模式等黑土地保护模式的创新示范和应用，因地制宜实行轮作等用地养地相结合的种植制度，按照国家有关规定推广适度休耕"⟩
theorem rule_39b7b0810824_21 (e : Evidence) :
    review check_39b7b0810824_21 e = .differentLevel ↔
    (e check_39b7b0810824_21).area = .yes ∧ ∃ k, (e check_39b7b0810824_21).category = some k ∧
      k ∉ check_39b7b0810824_21.named := other_level_iff check_39b7b0810824_21 e
example : tests check_39b7b0810824_21 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第二十九条（节选）　县级以上人民政府应当对田、水、路、林、村进行统筹建设，加强田块整治，合理划分适宜耕作田块，科学规划修建机耕路、生产路，加强退化黑土地改良治理，整治闲散地和废弃地，对因生产建设活动和自然灾害损毁的黑土地进行修复，对已建成的基础设施加强管护，落实建后管护主体责任，对村屯周围及闲散土地、通道进行造林绿化等保护性利用。
层级履行核对
-/
def check_39b7b0810824_29 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "对田、水、路、林、村进行统筹建设，加强田块整治，合理划分适宜耕作田块，科学规划修建机耕路、生产路，加强退化黑土地改良治理，整治闲散地和废弃地，对因生产建设活动和自然灾害损毁的黑土地进行修复，对已建成的基础设施加强管护，落实建后管护主体责任，对村屯周围及闲散土地、通道进行造林绿化等保护性利用"⟩
theorem rule_39b7b0810824_29 (e : Evidence) :
    review check_39b7b0810824_29 e = .differentLevel ↔
    (e check_39b7b0810824_29).area = .yes ∧ ∃ k, (e check_39b7b0810824_29).category = some k ∧
      k ∉ check_39b7b0810824_29.named := other_level_iff check_39b7b0810824_29 e
example : tests check_39b7b0810824_29 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第五十一条（节选）　县级以上人民政府应当指定督察机构，对下级人民政府黑土地保护职责履行情况定期进行监督检查。
层级履行核对
-/
def check_39b7b0810824_51 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "指定督察机构，对下级人民政府黑土地保护职责履行情况定期进行监督检查"⟩
theorem rule_39b7b0810824_51 (e : Evidence) :
    review check_39b7b0810824_51 e = .differentLevel ↔
    (e check_39b7b0810824_51).area = .yes ∧ ∃ k, (e check_39b7b0810824_51).category = some k ∧
      k ∉ check_39b7b0810824_51.named := other_level_iff check_39b7b0810824_51 e
example : tests check_39b7b0810824_51 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
