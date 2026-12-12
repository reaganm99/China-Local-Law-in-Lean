import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第八条（节选）　鼓励第三方机构对市、县级市（区）人民政府及其有关部门和单位的优化营商环境工作进行评价。
鼓励事项
-/
def check_b18b82cdcd80_8 : Rule := ⟨.encourage, "", none, "第三方机构对市、县级市（区）人民政府及其有关部门和单位的优化营商环境工作进行评价"⟩
theorem rule_b18b82cdcd80_8 (e : Evidence) (c : Claim) :
    review check_b18b82cdcd80_8 e c = .matchesText ↔ applies check_b18b82cdcd80_8 e c :=
  matches_iff check_b18b82cdcd80_8 e c
example : tests check_b18b82cdcd80_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第十七条（节选）　鼓励在文化、商业、娱乐、旅游等项目开发时配套建设全民健身场地设施。
鼓励事项
-/
def check_213cdfb1590b_17 : Rule := ⟨.encourage, "", none, "在文化、商业、娱乐、旅游等项目开发时配套建设全民健身场地设施"⟩
theorem rule_213cdfb1590b_17 (e : Evidence) (c : Claim) :
    review check_213cdfb1590b_17 e c = .matchesText ↔ applies check_213cdfb1590b_17 e c :=
  matches_iff check_213cdfb1590b_17 e c
example : tests check_213cdfb1590b_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第四十条（节选）　鼓励全民健身活动组织者、健身场所管理者依法投保有关责任保险。
鼓励事项
-/
def check_213cdfb1590b_40 : Rule := ⟨.encourage, "", none, "全民健身活动组织者、健身场所管理者依法投保有关责任保险"⟩
theorem rule_213cdfb1590b_40 (e : Evidence) (c : Claim) :
    review check_213cdfb1590b_40 e c = .matchesText ↔ applies check_213cdfb1590b_40 e c :=
  matches_iff check_213cdfb1590b_40 e c
example : tests check_213cdfb1590b_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第六条（节选）　鼓励和支持成立养老服务行业协会。
鼓励与支持事项
-/
def check_7ba8c41acfe3_6 : Rule := ⟨.both, "", none, "成立养老服务行业协会"⟩
theorem rule_7ba8c41acfe3_6 (e : Evidence) (c : Claim) :
    review check_7ba8c41acfe3_6 e c = .matchesText ↔ applies check_7ba8c41acfe3_6 e c :=
  matches_iff check_7ba8c41acfe3_6 e c
example : tests check_7ba8c41acfe3_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第十一条（节选）　鼓励将闲置的商业、办公、仓储等用房依法改造为养老服务设施。
鼓励事项
-/
def check_7ba8c41acfe3_11 : Rule := ⟨.encourage, "", none, "将闲置的商业、办公、仓储等用房依法改造为养老服务设施"⟩
theorem rule_7ba8c41acfe3_11 (e : Evidence) (c : Claim) :
    review check_7ba8c41acfe3_11 e c = .matchesText ↔ applies check_7ba8c41acfe3_11 e c :=
  matches_iff check_7ba8c41acfe3_11 e c
example : tests check_7ba8c41acfe3_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第十七条（节选）　鼓励从事家政、物业等服务的市场主体为居家老年人提供送餐、上门照护、定期巡访、呼叫应答等服务。
鼓励事项
-/
def check_7ba8c41acfe3_17 : Rule := ⟨.encourage, "", none, "从事家政、物业等服务的市场主体为居家老年人提供送餐、上门照护、定期巡访、呼叫应答等服务"⟩
theorem rule_7ba8c41acfe3_17 (e : Evidence) (c : Claim) :
    review check_7ba8c41acfe3_17 e c = .matchesText ↔ applies check_7ba8c41acfe3_17 e c :=
  matches_iff check_7ba8c41acfe3_17 e c
example : tests check_7ba8c41acfe3_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第十条（节选）　鼓励生态环境保护和农业方面的社会团体依法制定完善农业面源污染防治和农业清洁生产领域的团体标准；
鼓励事项
-/
def check_ffefa8f52340_10 : Rule := ⟨.encourage, "", none, "生态环境保护和农业方面的社会团体依法制定完善农业面源污染防治和农业清洁生产领域的团体标准"⟩
theorem rule_ffefa8f52340_10 (e : Evidence) (c : Claim) :
    review check_ffefa8f52340_10 e c = .matchesText ↔ applies check_ffefa8f52340_10 e c :=
  matches_iff check_ffefa8f52340_10 e c
example : tests check_ffefa8f52340_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第二十一条（节选）　鼓励在垛田保护区内种植油菜、香葱、芋头等适宜农作物。
鼓励事项
-/
def check_3da8cfe813da_21 : Rule := ⟨.encourage, "", none, "在垛田保护区内种植油菜、香葱、芋头等适宜农作物"⟩
theorem rule_3da8cfe813da_21 (e : Evidence) (c : Claim) :
    review check_3da8cfe813da_21 e c = .matchesText ↔ applies check_3da8cfe813da_21 e c :=
  matches_iff check_3da8cfe813da_21 e c
example : tests check_3da8cfe813da_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第六条（节选）　鼓励建立商业保险等多种形式相结合的房屋安全风险化解机制。
鼓励事项
-/
def check_37e02e8eeca7_6 : Rule := ⟨.encourage, "", none, "建立商业保险等多种形式相结合的房屋安全风险化解机制"⟩
theorem rule_37e02e8eeca7_6 (e : Evidence) (c : Claim) :
    review check_37e02e8eeca7_6 e c = .matchesText ↔ applies check_37e02e8eeca7_6 e c :=
  matches_iff check_37e02e8eeca7_6 e c
example : tests check_37e02e8eeca7_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第二十五条（节选）　鼓励国家机关、人民团体、企业事业单位、社会组织对其工作人员的文明行为给予表彰、奖励。
鼓励事项
-/
def check_d81e3b84bb66_25 : Rule := ⟨.encourage, "", none, "国家机关、人民团体、企业事业单位、社会组织对其工作人员的文明行为给予表彰、奖励"⟩
theorem rule_d81e3b84bb66_25 (e : Evidence) (c : Claim) :
    review check_d81e3b84bb66_25 e c = .matchesText ↔ applies check_d81e3b84bb66_25 e c :=
  matches_iff check_d81e3b84bb66_25 e c
example : tests check_d81e3b84bb66_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第二十九条（节选）　鼓励单位和个人开展志愿服务活动。
鼓励事项
-/
def check_d81e3b84bb66_29 : Rule := ⟨.encourage, "", none, "单位和个人开展志愿服务活动"⟩
theorem rule_d81e3b84bb66_29 (e : Evidence) (c : Claim) :
    review check_d81e3b84bb66_29 e c = .matchesText ↔ applies check_d81e3b84bb66_29 e c :=
  matches_iff check_d81e3b84bb66_29 e c
example : tests check_d81e3b84bb66_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第三十条（节选）　鼓励红十字会等在人员密集的公共场所设置自动体外除颤器等急救设备。
鼓励事项
-/
def check_d81e3b84bb66_30 : Rule := ⟨.encourage, "", none, "红十字会等在人员密集的公共场所设置自动体外除颤器等急救设备"⟩
theorem rule_d81e3b84bb66_30 (e : Evidence) (c : Claim) :
    review check_d81e3b84bb66_30 e c = .matchesText ↔ applies check_d81e3b84bb66_30 e c :=
  matches_iff check_d81e3b84bb66_30 e c
example : tests check_d81e3b84bb66_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第三十二条（节选）　鼓励临街宾馆、饭店等经营性场所的厕所向社会免费开放。
鼓励事项
-/
def check_d81e3b84bb66_32 : Rule := ⟨.encourage, "", none, "临街宾馆、饭店等经营性场所的厕所向社会免费开放"⟩
theorem rule_d81e3b84bb66_32 (e : Evidence) (c : Claim) :
    review check_d81e3b84bb66_32 e c = .matchesText ↔ applies check_d81e3b84bb66_32 e c :=
  matches_iff check_d81e3b84bb66_32 e c
example : tests check_d81e3b84bb66_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第三十五条（节选）　鼓励各类单位利用本单位场所设施设立公益阅读点、借阅点、漂流书箱。
鼓励事项
-/
def check_d81e3b84bb66_35 : Rule := ⟨.encourage, "", none, "各类单位利用本单位场所设施设立公益阅读点、借阅点、漂流书箱"⟩
theorem rule_d81e3b84bb66_35 (e : Evidence) (c : Claim) :
    review check_d81e3b84bb66_35 e c = .matchesText ↔ applies check_d81e3b84bb66_35 e c :=
  matches_iff check_d81e3b84bb66_35 e c
example : tests check_d81e3b84bb66_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第三十六条（节选）　鼓励公共场所和设施的产权单位或者管理单位开展道德先进人物的纪念和宣传活动。
鼓励事项
-/
def check_d81e3b84bb66_36 : Rule := ⟨.encourage, "", none, "公共场所和设施的产权单位或者管理单位开展道德先进人物的纪念和宣传活动"⟩
theorem rule_d81e3b84bb66_36 (e : Evidence) (c : Claim) :
    review check_d81e3b84bb66_36 e c = .matchesText ↔ applies check_d81e3b84bb66_36 e c :=
  matches_iff check_d81e3b84bb66_36 e c
example : tests check_d81e3b84bb66_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第十四条（节选）　鼓励企业、社会团体制定高于推荐性标准相关技术要求和具有国际先进水平的企业标准、团体标准。
鼓励事项
-/
def check_8b345bf64c37_14 : Rule := ⟨.encourage, "", none, "企业、社会团体制定高于推荐性标准相关技术要求和具有国际先进水平的企业标准、团体标准"⟩
theorem rule_8b345bf64c37_14 (e : Evidence) (c : Claim) :
    review check_8b345bf64c37_14 e c = .matchesText ↔ applies check_8b345bf64c37_14 e c :=
  matches_iff check_8b345bf64c37_14 e c
example : tests check_8b345bf64c37_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第十六条（节选）　支持消费者和中小企业参与团体标准制定。
支持事项
-/
def check_8b345bf64c37_16 : Rule := ⟨.support, "", none, "消费者和中小企业参与团体标准制定"⟩
theorem rule_8b345bf64c37_16 (e : Evidence) (c : Claim) :
    review check_8b345bf64c37_16 e c = .matchesText ↔ applies check_8b345bf64c37_16 e c :=
  matches_iff check_8b345bf64c37_16 e c
example : tests check_8b345bf64c37_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第十七条（节选）　鼓励公开企业标准、团体标准全文或者主要技术内容。
鼓励事项
-/
def check_8b345bf64c37_17 : Rule := ⟨.encourage, "", none, "公开企业标准、团体标准全文或者主要技术内容"⟩
theorem rule_8b345bf64c37_17 (e : Evidence) (c : Claim) :
    review check_8b345bf64c37_17 e c = .matchesText ↔ applies check_8b345bf64c37_17 e c :=
  matches_iff check_8b345bf64c37_17 e c
example : tests check_8b345bf64c37_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第八条（节选）　鼓励国家机关、企业事业单位和社会团体组织本单位适龄公民加入应急预备队。
鼓励事项
-/
def check_75d69d44958f_8 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和社会团体组织本单位适龄公民加入应急预备队"⟩
theorem rule_75d69d44958f_8 (e : Evidence) (c : Claim) :
    review check_75d69d44958f_8 e c = .matchesText ↔ applies check_75d69d44958f_8 e c :=
  matches_iff check_75d69d44958f_8 e c
example : tests check_75d69d44958f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第十四条（节选）　鼓励行业协会、商会选择具有行业特色、纪念意义的时间作为本行业的无偿献血月（周、日）。
鼓励事项
-/
def check_75d69d44958f_14 : Rule := ⟨.encourage, "", none, "行业协会、商会选择具有行业特色、纪念意义的时间作为本行业的无偿献血月（周、日）"⟩
theorem rule_75d69d44958f_14 (e : Evidence) (c : Claim) :
    review check_75d69d44958f_14 e c = .matchesText ↔ applies check_75d69d44958f_14 e c :=
  matches_iff check_75d69d44958f_14 e c
example : tests check_75d69d44958f_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第二十条（节选）　鼓励稀有血型公民在稀有血型血液紧缺时积极献血。
鼓励事项
-/
def check_75d69d44958f_20 : Rule := ⟨.encourage, "", none, "稀有血型公民在稀有血型血液紧缺时积极献血"⟩
theorem rule_75d69d44958f_20 (e : Evidence) (c : Claim) :
    review check_75d69d44958f_20 e c = .matchesText ↔ applies check_75d69d44958f_20 e c :=
  matches_iff check_75d69d44958f_20 e c
example : tests check_75d69d44958f_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第九条（节选）　鼓励在既有电梯机房内采取加装温度调节器等环境温度控制措施。
鼓励事项
-/
def check_1fbe2c8d7213_9 : Rule := ⟨.encourage, "", none, "在既有电梯机房内采取加装温度调节器等环境温度控制措施"⟩
theorem rule_1fbe2c8d7213_9 (e : Evidence) (c : Claim) :
    review check_1fbe2c8d7213_9 e c = .matchesText ↔ applies check_1fbe2c8d7213_9 e c :=
  matches_iff check_1fbe2c8d7213_9 e c
example : tests check_1fbe2c8d7213_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第十条（节选）　鼓励为既有载人电梯增设电梯运行监测装置、视频监控设施。
鼓励事项
-/
def check_1fbe2c8d7213_10 : Rule := ⟨.encourage, "", none, "为既有载人电梯增设电梯运行监测装置、视频监控设施"⟩
theorem rule_1fbe2c8d7213_10 (e : Evidence) (c : Claim) :
    review check_1fbe2c8d7213_10 e c = .matchesText ↔ applies check_1fbe2c8d7213_10 e c :=
  matches_iff check_1fbe2c8d7213_10 e c
example : tests check_1fbe2c8d7213_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第二十条（节选）　支持有条件的县级市（区）根据自身特色产业申请设立国家级知识产权快速维权中心。
支持事项
-/
def check_d96ca45a26fa_20 : Rule := ⟨.support, "", some "有条件的", "县级市（区）根据自身特色产业申请设立国家级知识产权快速维权中心"⟩
theorem rule_d96ca45a26fa_20 (e : Evidence) (c : Claim) :
    review check_d96ca45a26fa_20 e c = .matchesText ↔ applies check_d96ca45a26fa_20 e c :=
  matches_iff check_d96ca45a26fa_20 e c
example : tests check_d96ca45a26fa_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第三十三条（节选）　鼓励和支持高等学校与企业、科研机构、知识产权服务机构联合培养知识产权实务人才。
鼓励与支持事项
-/
def check_d96ca45a26fa_33 : Rule := ⟨.both, "", none, "高等学校与企业、科研机构、知识产权服务机构联合培养知识产权实务人才"⟩
theorem rule_d96ca45a26fa_33 (e : Evidence) (c : Claim) :
    review check_d96ca45a26fa_33 e c = .matchesText ↔ applies check_d96ca45a26fa_33 e c :=
  matches_iff check_d96ca45a26fa_33 e c
example : tests check_d96ca45a26fa_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第十六条（节选）　鼓励建设单位对围栏、建筑物、构筑物实施立体绿化、开放式绿化。
鼓励事项
-/
def check_737f61e9ffd7_16 : Rule := ⟨.encourage, "", none, "建设单位对围栏、建筑物、构筑物实施立体绿化、开放式绿化"⟩
theorem rule_737f61e9ffd7_16 (e : Evidence) (c : Claim) :
    review check_737f61e9ffd7_16 e c = .matchesText ↔ applies check_737f61e9ffd7_16 e c :=
  matches_iff check_737f61e9ffd7_16 e c
example : tests check_737f61e9ffd7_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第二十二条（节选）　鼓励、支持单位和个人通过植树造林、认建认养树木或者绿地、捐赠树木、参与绿化宣传等多种形式参与绿化建设和保护工作。
鼓励与支持事项
-/
def check_737f61e9ffd7_22 : Rule := ⟨.both, "", none, "单位和个人通过植树造林、认建认养树木或者绿地、捐赠树木、参与绿化宣传等多种形式参与绿化建设和保护工作"⟩
theorem rule_737f61e9ffd7_22 (e : Evidence) (c : Claim) :
    review check_737f61e9ffd7_22 e c = .matchesText ↔ applies check_737f61e9ffd7_22 e c :=
  matches_iff check_737f61e9ffd7_22 e c
example : tests check_737f61e9ffd7_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
