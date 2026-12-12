import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第二十八条（节选）　支持单位和个人保护其所有或者持有的水晶珍品、精品、非遗技艺等。
支持事项
-/
def check_8bf48785989b_28 : Rule := ⟨.support, "", none, "单位和个人保护其所有或者持有的水晶珍品、精品、非遗技艺等"⟩
theorem rule_8bf48785989b_28 (e : Evidence) (c : Claim) :
    review check_8bf48785989b_28 e c = .matchesText ↔ applies check_8bf48785989b_28 e c :=
  matches_iff check_8bf48785989b_28 e c
example : tests check_8bf48785989b_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第十条（节选）　鼓励逐步实施农村生活垃圾分类投放、分类收集、分类运输、分类处理。
鼓励事项
-/
def check_93087593f13e_10 : Rule := ⟨.encourage, "", none, "逐步实施农村生活垃圾分类投放、分类收集、分类运输、分类处理"⟩
theorem rule_93087593f13e_10 (e : Evidence) (c : Claim) :
    review check_93087593f13e_10 e c = .matchesText ↔ applies check_93087593f13e_10 e c :=
  matches_iff check_93087593f13e_10 e c
example : tests check_93087593f13e_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第四十四条（节选）　支持境外仲裁以及争议解决机构按照规定在中国（江苏）自由贸易试验区连云港片区就国际商事、海事、投资等领域发生的民商事争议开展仲裁、调解业务。
支持事项
-/
def check_ee3cb8939a94_44 : Rule := ⟨.support, "", none, "境外仲裁以及争议解决机构按照规定在中国（江苏）自由贸易试验区连云港片区就国际商事、海事、投资等领域发生的民商事争议开展仲裁、调解业务"⟩
theorem rule_ee3cb8939a94_44 (e : Evidence) (c : Claim) :
    review check_ee3cb8939a94_44 e c = .matchesText ↔ applies check_ee3cb8939a94_44 e c :=
  matches_iff check_ee3cb8939a94_44 e c
example : tests check_ee3cb8939a94_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第五十四条（节选）　支持和鼓励依法探索创新优化营商环境的改革措施。
鼓励与支持事项
-/
def check_ee3cb8939a94_54 : Rule := ⟨.both, "", none, "依法探索创新优化营商环境的改革措施"⟩
theorem rule_ee3cb8939a94_54 (e : Evidence) (c : Claim) :
    review check_ee3cb8939a94_54 e c = .matchesText ↔ applies check_ee3cb8939a94_54 e c :=
  matches_iff check_ee3cb8939a94_54 e c
example : tests check_ee3cb8939a94_54 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第二十条（节选）　鼓励家庭成员与老年人共同生活或者就近居住。
鼓励事项
-/
def check_fa42ff21b7f9_20 : Rule := ⟨.encourage, "", none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_fa42ff21b7f9_20 (e : Evidence) (c : Claim) :
    review check_fa42ff21b7f9_20 e c = .matchesText ↔ applies check_fa42ff21b7f9_20 e c :=
  matches_iff check_fa42ff21b7f9_20 e c
example : tests check_fa42ff21b7f9_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第二十四条（节选）　鼓励家政、物业、物流、商贸等企业为老年人提供形式多样的居家养老服务。
鼓励事项
-/
def check_fa42ff21b7f9_24 : Rule := ⟨.encourage, "", none, "家政、物业、物流、商贸等企业为老年人提供形式多样的居家养老服务"⟩
theorem rule_fa42ff21b7f9_24 (e : Evidence) (c : Claim) :
    review check_fa42ff21b7f9_24 e c = .matchesText ↔ applies check_fa42ff21b7f9_24 e c :=
  matches_iff check_fa42ff21b7f9_24 e c
example : tests check_fa42ff21b7f9_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第五十一条（节选）　鼓励保险资金投资养老服务领域。
鼓励事项
-/
def check_fa42ff21b7f9_51 : Rule := ⟨.encourage, "", none, "保险资金投资养老服务领域"⟩
theorem rule_fa42ff21b7f9_51 (e : Evidence) (c : Claim) :
    review check_fa42ff21b7f9_51 e c = .matchesText ↔ applies check_fa42ff21b7f9_51 e c :=
  matches_iff check_fa42ff21b7f9_51 e c
example : tests check_fa42ff21b7f9_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第五十四条（节选）　鼓励有线电视、通信、互联网等运行企业加大优惠力度。
鼓励事项
-/
def check_fa42ff21b7f9_54 : Rule := ⟨.encourage, "", none, "有线电视、通信、互联网等运行企业加大优惠力度"⟩
theorem rule_fa42ff21b7f9_54 (e : Evidence) (c : Claim) :
    review check_fa42ff21b7f9_54 e c = .matchesText ↔ applies check_fa42ff21b7f9_54 e c :=
  matches_iff check_fa42ff21b7f9_54 e c
example : tests check_fa42ff21b7f9_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第八条（节选）　鼓励单位和个人参与市容和环境卫生志愿服务、捐赠扶持等公益活动。
鼓励事项
-/
def check_0159163edfa0_8 : Rule := ⟨.encourage, "", none, "单位和个人参与市容和环境卫生志愿服务、捐赠扶持等公益活动"⟩
theorem rule_0159163edfa0_8 (e : Evidence) (c : Claim) :
    review check_0159163edfa0_8 e c = .matchesText ↔ applies check_0159163edfa0_8 e c :=
  matches_iff check_0159163edfa0_8 e c
example : tests check_0159163edfa0_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第十八条（节选）　鼓励开展文明单位、文明校园、文明社区、文明村镇、文明家庭、文明行业、文明服务品牌等群众性精神文明创建活动。
鼓励事项
-/
def check_f27d0c44ca15_18 : Rule := ⟨.encourage, "", none, "开展文明单位、文明校园、文明社区、文明村镇、文明家庭、文明行业、文明服务品牌等群众性精神文明创建活动"⟩
theorem rule_f27d0c44ca15_18 (e : Evidence) (c : Claim) :
    review check_f27d0c44ca15_18 e c = .matchesText ↔ applies check_f27d0c44ca15_18 e c :=
  matches_iff check_f27d0c44ca15_18 e c
example : tests check_f27d0c44ca15_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第十九条（节选）　鼓励企业和其他组织在同等条件下优先招用道德模范、身边好人、文明市民、优秀志愿者等先进人物。
鼓励事项
-/
def check_f27d0c44ca15_19 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用道德模范、身边好人、文明市民、优秀志愿者等先进人物"⟩
theorem rule_f27d0c44ca15_19 (e : Evidence) (c : Claim) :
    review check_f27d0c44ca15_19 e c = .matchesText ↔ applies check_f27d0c44ca15_19 e c :=
  matches_iff check_f27d0c44ca15_19 e c
example : tests check_f27d0c44ca15_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第二十二条（节选）　鼓励单位和个人主动开展扶贫、助残、救孤、济困、赈灾捐赠以及助老、助学、助医等慈善公益活动。
鼓励事项
-/
def check_f27d0c44ca15_22 : Rule := ⟨.encourage, "", none, "单位和个人主动开展扶贫、助残、救孤、济困、赈灾捐赠以及助老、助学、助医等慈善公益活动"⟩
theorem rule_f27d0c44ca15_22 (e : Evidence) (c : Claim) :
    review check_f27d0c44ca15_22 e c = .matchesText ↔ applies check_f27d0c44ca15_22 e c :=
  matches_iff check_f27d0c44ca15_22 e c
example : tests check_f27d0c44ca15_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第六条（节选）　鼓励志愿服务组织为残疾人提供志愿服务。
鼓励事项
-/
def check_7040f54ed273_6 : Rule := ⟨.encourage, "", none, "志愿服务组织为残疾人提供志愿服务"⟩
theorem rule_7040f54ed273_6 (e : Evidence) (c : Claim) :
    review check_7040f54ed273_6 e c = .matchesText ↔ applies check_7040f54ed273_6 e c :=
  matches_iff check_7040f54ed273_6 e c
example : tests check_7040f54ed273_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第十二条（节选）　鼓励和支持社会组织和个人创办残疾人康复机构。
鼓励与支持事项
-/
def check_7040f54ed273_12 : Rule := ⟨.both, "", none, "社会组织和个人创办残疾人康复机构"⟩
theorem rule_7040f54ed273_12 (e : Evidence) (c : Claim) :
    review check_7040f54ed273_12 e c = .matchesText ↔ applies check_7040f54ed273_12 e c :=
  matches_iff check_7040f54ed273_12 e c
example : tests check_7040f54ed273_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第二十条（节选）　鼓励和支持特殊教育学校开展职业教育和培训。
鼓励与支持事项
-/
def check_7040f54ed273_20 : Rule := ⟨.both, "", none, "特殊教育学校开展职业教育和培训"⟩
theorem rule_7040f54ed273_20 (e : Evidence) (c : Claim) :
    review check_7040f54ed273_20 e c = .matchesText ↔ applies check_7040f54ed273_20 e c :=
  matches_iff check_7040f54ed273_20 e c
example : tests check_7040f54ed273_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第二十四条（节选）　鼓励用人单位超过规定比例安排残疾人就业。
鼓励事项
-/
def check_7040f54ed273_24 : Rule := ⟨.encourage, "", none, "用人单位超过规定比例安排残疾人就业"⟩
theorem rule_7040f54ed273_24 (e : Evidence) (c : Claim) :
    review check_7040f54ed273_24 e c = .matchesText ↔ applies check_7040f54ed273_24 e c :=
  matches_iff check_7040f54ed273_24 e c
example : tests check_7040f54ed273_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第二十六条（节选）　支持普通职业学校为残疾人提供职业技能培训和就业、创业指导。
支持事项
-/
def check_7040f54ed273_26 : Rule := ⟨.support, "", none, "普通职业学校为残疾人提供职业技能培训和就业、创业指导"⟩
theorem rule_7040f54ed273_26 (e : Evidence) (c : Claim) :
    review check_7040f54ed273_26 e c = .matchesText ↔ applies check_7040f54ed273_26 e c :=
  matches_iff check_7040f54ed273_26 e c
example : tests check_7040f54ed273_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第三十二条（节选）　支持有条件的残疾人参加意外伤害以及补充养老、医疗、重大疾病等商业保险。
支持事项
-/
def check_7040f54ed273_32 : Rule := ⟨.support, "", some "有条件的", "残疾人参加意外伤害以及补充养老、医疗、重大疾病等商业保险"⟩
theorem rule_7040f54ed273_32 (e : Evidence) (c : Claim) :
    review check_7040f54ed273_32 e c = .matchesText ↔ applies check_7040f54ed273_32 e c :=
  matches_iff check_7040f54ed273_32 e c
example : tests check_7040f54ed273_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第四十条（节选）　鼓励邮政、快递企业为行动不便的残疾人提供上门收寄服务。
鼓励事项
-/
def check_7040f54ed273_40 : Rule := ⟨.encourage, "", none, "邮政、快递企业为行动不便的残疾人提供上门收寄服务"⟩
theorem rule_7040f54ed273_40 (e : Evidence) (c : Claim) :
    review check_7040f54ed273_40 e c = .matchesText ↔ applies check_7040f54ed273_40 e c :=
  matches_iff check_7040f54ed273_40 e c
example : tests check_7040f54ed273_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第十七条（节选）　鼓励自然人、法人或者其他组织依法从事经营性海洋牧场的投资开发和经营活动。
鼓励事项
-/
def check_a6b684cc7f61_17 : Rule := ⟨.encourage, "", none, "自然人、法人或者其他组织依法从事经营性海洋牧场的投资开发和经营活动"⟩
theorem rule_a6b684cc7f61_17 (e : Evidence) (c : Claim) :
    review check_a6b684cc7f61_17 e c = .matchesText ↔ applies check_a6b684cc7f61_17 e c :=
  matches_iff check_a6b684cc7f61_17 e c
example : tests check_a6b684cc7f61_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第十五条（节选）　鼓励行业协会、商会等选择有行业特色、纪念意义的时间作为本行业的无偿献血月（周、日）。
鼓励事项
-/
def check_2a7c3c549887_15 : Rule := ⟨.encourage, "", none, "行业协会、商会等选择有行业特色、纪念意义的时间作为本行业的无偿献血月（周、日）"⟩
theorem rule_2a7c3c549887_15 (e : Evidence) (c : Claim) :
    review check_2a7c3c549887_15 e c = .matchesText ↔ applies check_2a7c3c549887_15 e c :=
  matches_iff check_2a7c3c549887_15 e c
example : tests check_2a7c3c549887_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第十六条（节选）　鼓励单位和个人对献血事业进行捐赠。
鼓励事项
-/
def check_2a7c3c549887_16 : Rule := ⟨.encourage, "", none, "单位和个人对献血事业进行捐赠"⟩
theorem rule_2a7c3c549887_16 (e : Evidence) (c : Claim) :
    review check_2a7c3c549887_16 e c = .matchesText ↔ applies check_2a7c3c549887_16 e c :=
  matches_iff check_2a7c3c549887_16 e c
example : tests check_2a7c3c549887_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第二十五条（节选）　支持特殊血型公民在特殊血型血液紧缺时积极献血。
支持事项
-/
def check_2a7c3c549887_25 : Rule := ⟨.support, "", none, "特殊血型公民在特殊血型血液紧缺时积极献血"⟩
theorem rule_2a7c3c549887_25 (e : Evidence) (c : Claim) :
    review check_2a7c3c549887_25 e c = .matchesText ↔ applies check_2a7c3c549887_25 e c :=
  matches_iff check_2a7c3c549887_25 e c
example : tests check_2a7c3c549887_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第八条（节选）　鼓励志愿服务组织和志愿者开展生活垃圾源头减量和分类投放的宣传、示范等活动。
鼓励事项
-/
def check_27144837d422_8 : Rule := ⟨.encourage, "", none, "志愿服务组织和志愿者开展生活垃圾源头减量和分类投放的宣传、示范等活动"⟩
theorem rule_27144837d422_8 (e : Evidence) (c : Claim) :
    review check_27144837d422_8 e c = .matchesText ↔ applies check_27144837d422_8 e c :=
  matches_iff check_27144837d422_8 e c
example : tests check_27144837d422_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第六条（节选）　鼓励和支持企业、高等学校、科研院所、知识产权服务机构、社会组织等依法开展知识产权国际交流与合作。
鼓励与支持事项
-/
def check_6a915530506b_6 : Rule := ⟨.both, "", none, "企业、高等学校、科研院所、知识产权服务机构、社会组织等依法开展知识产权国际交流与合作"⟩
theorem rule_6a915530506b_6 (e : Evidence) (c : Claim) :
    review check_6a915530506b_6 e c = .matchesText ↔ applies check_6a915530506b_6 e c :=
  matches_iff check_6a915530506b_6 e c
example : tests check_6a915530506b_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第七条（节选）　鼓励新闻媒体和社会各界通过多种形式开展知识产权公益宣传和社会监督。
鼓励事项
-/
def check_6a915530506b_7 : Rule := ⟨.encourage, "", none, "新闻媒体和社会各界通过多种形式开展知识产权公益宣传和社会监督"⟩
theorem rule_6a915530506b_7 (e : Evidence) (c : Claim) :
    review check_6a915530506b_7 e c = .matchesText ↔ applies check_6a915530506b_7 e c :=
  matches_iff check_6a915530506b_7 e c
example : tests check_6a915530506b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第二十九条（节选）　支持企业、高等学校、科研院所、知识产权服务机构等共建高价值专利培育平台；
支持事项
-/
def check_6a915530506b_29 : Rule := ⟨.support, "", none, "企业、高等学校、科研院所、知识产权服务机构等共建高价值专利培育平台"⟩
theorem rule_6a915530506b_29 (e : Evidence) (c : Claim) :
    review check_6a915530506b_29 e c = .matchesText ↔ applies check_6a915530506b_29 e c :=
  matches_iff check_6a915530506b_29 e c
example : tests check_6a915530506b_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第四十三条（节选）　鼓励和支持法律规定的机关和有关组织通过环境公益诉讼对集中式饮用水水源保护工作实施监督。
鼓励与支持事项
-/
def check_52b7c05a78a8_43 : Rule := ⟨.both, "", none, "法律规定的机关和有关组织通过环境公益诉讼对集中式饮用水水源保护工作实施监督"⟩
theorem rule_52b7c05a78a8_43 (e : Evidence) (c : Claim) :
    review check_52b7c05a78a8_43 e c = .matchesText ↔ applies check_52b7c05a78a8_43 e c :=
  matches_iff check_52b7c05a78a8_43 e c
example : tests check_52b7c05a78a8_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第十三条（节选）　支持保险业金融机构开展环境污染责任险、安全生产责任险等促进环境保护与安全生产的保险业务。
支持事项
-/
def check_b1fcfe8310a3_13 : Rule := ⟨.support, "", none, "保险业金融机构开展环境污染责任险、安全生产责任险等促进环境保护与安全生产的保险业务"⟩
theorem rule_b1fcfe8310a3_13 (e : Evidence) (c : Claim) :
    review check_b1fcfe8310a3_13 e c = .matchesText ↔ applies check_b1fcfe8310a3_13 e c :=
  matches_iff check_b1fcfe8310a3_13 e c
example : tests check_b1fcfe8310a3_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第十六条（节选）　鼓励和支持企业参与国际国内标准化活动或者参与制定国际标准、国家标准、地方标准和行业标准。
鼓励与支持事项
-/
def check_b1fcfe8310a3_16 : Rule := ⟨.both, "", none, "企业参与国际国内标准化活动或者参与制定国际标准、国家标准、地方标准和行业标准"⟩
theorem rule_b1fcfe8310a3_16 (e : Evidence) (c : Claim) :
    review check_b1fcfe8310a3_16 e c = .matchesText ↔ applies check_b1fcfe8310a3_16 e c :=
  matches_iff check_b1fcfe8310a3_16 e c
example : tests check_b1fcfe8310a3_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第二十三条（节选）　支持石化产业基地按照国家相关要求推进城市地下综合管廊建设。
支持事项
-/
def check_b1fcfe8310a3_23 : Rule := ⟨.support, "", none, "石化产业基地按照国家相关要求推进城市地下综合管廊建设"⟩
theorem rule_b1fcfe8310a3_23 (e : Evidence) (c : Claim) :
    review check_b1fcfe8310a3_23 e c = .matchesText ↔ applies check_b1fcfe8310a3_23 e c :=
  matches_iff check_b1fcfe8310a3_23 e c
example : tests check_b1fcfe8310a3_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第三十二条（节选）　支持企业开展排污权、用能权、水权和碳排放权交易。
支持事项
-/
def check_b1fcfe8310a3_32 : Rule := ⟨.support, "", none, "企业开展排污权、用能权、水权和碳排放权交易"⟩
theorem rule_b1fcfe8310a3_32 (e : Evidence) (c : Claim) :
    review check_b1fcfe8310a3_32 e c = .matchesText ↔ applies check_b1fcfe8310a3_32 e c :=
  matches_iff check_b1fcfe8310a3_32 e c
example : tests check_b1fcfe8310a3_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
