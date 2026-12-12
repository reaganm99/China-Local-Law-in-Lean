import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第十六条（节选）　鼓励企业、高等院校、科研机构联合创办从事技术创新的企业和机构，或者联合从事技术创新项目的研究开发活动。
政策表述与事项
-/
def check_97021d2cfcef_16 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构联合创办从事技术创新的企业和机构，或者联合从事技术创新项目的研究开发活动"⟩
theorem rule_97021d2cfcef_16 (e : Evidence) (cs : List Claim) :
    review check_97021d2cfcef_16 e cs = .matchesText ↔ applies check_97021d2cfcef_16 e cs :=
  matches_iff check_97021d2cfcef_16 e cs
example : tests check_97021d2cfcef_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第十七条（节选）　鼓励企业、高等院校、科研机构以及其他组织和个人在高新区兴办大学科技园、创业园、创业服务中心以及其他形式的综合孵化器或者各类专业孵化器，为在孵企业提供创业服务。
政策表述与事项
-/
def check_97021d2cfcef_17 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构以及其他组织和个人在高新区兴办大学科技园、创业园、创业服务中心以及其他形式的综合孵化器或者各类专业孵化器，为在孵企业提供创业服务"⟩
theorem rule_97021d2cfcef_17 (e : Evidence) (cs : List Claim) :
    review check_97021d2cfcef_17 e cs = .matchesText ↔ applies check_97021d2cfcef_17 e cs :=
  matches_iff check_97021d2cfcef_17 e cs
example : tests check_97021d2cfcef_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第三十七条（节选）　鼓励高新区内的企业、高等学校、科研机构及其相关人员进行专利申请、商标注册、软件著作权登记，取得自主知识产权，并对自主知识产权采取保护措施。
政策表述与事项
-/
def check_97021d2cfcef_37 : Rule := ⟨"", [.encourage], .none, "高新区内的企业、高等学校、科研机构及其相关人员进行专利申请、商标注册、软件著作权登记，取得自主知识产权，并对自主知识产权采取保护措施"⟩
theorem rule_97021d2cfcef_37 (e : Evidence) (cs : List Claim) :
    review check_97021d2cfcef_37 e cs = .matchesText ↔ applies check_97021d2cfcef_37 e cs :=
  matches_iff check_97021d2cfcef_37 e cs
example : tests check_97021d2cfcef_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第六条（节选）　鼓励、支持开展供水和节约用水科学技术研究，推广应用新技术、新工艺、新设备和新材料，提高供水和节约用水数字化管理水平，保障供水用水安全和质量，促进节约用水。
政策表述与事项
-/
def check_6a34b440c0dd_6 : Rule := ⟨"", [.encourage, .support], .none, "开展供水和节约用水科学技术研究，推广应用新技术、新工艺、新设备和新材料，提高供水和节约用水数字化管理水平，保障供水用水安全和质量，促进节约用水"⟩
theorem rule_6a34b440c0dd_6 (e : Evidence) (cs : List Claim) :
    review check_6a34b440c0dd_6 e cs = .matchesText ↔ applies check_6a34b440c0dd_6 e cs :=
  matches_iff check_6a34b440c0dd_6 e cs
example : tests check_6a34b440c0dd_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第二十条（节选）　鼓励信息化行业协会、社会中介机构以及其他社会组织和个人依法从事信息化人才培训、咨询监理、信息技术推广应用、信息资源开发利用等活动，其合法权益受法律保护。
政策表述与事项
-/
def check_ee8ab006d478_20 : Rule := ⟨"", [.encourage], .none, "信息化行业协会、社会中介机构以及其他社会组织和个人依法从事信息化人才培训、咨询监理、信息技术推广应用、信息资源开发利用等活动，其合法权益受法律保护"⟩
theorem rule_ee8ab006d478_20 (e : Evidence) (cs : List Claim) :
    review check_ee8ab006d478_20 e cs = .matchesText ↔ applies check_ee8ab006d478_20 e cs :=
  matches_iff check_ee8ab006d478_20 e cs
example : tests check_ee8ab006d478_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第七条（节选）　倡导家庭成员相互关爱，形成符合自身和家庭特点的全民健身方式。
政策表述与事项
-/
def check_9278970dc434_7 : Rule := ⟨"", [.advocate], .none, "家庭成员相互关爱，形成符合自身和家庭特点的全民健身方式"⟩
theorem rule_9278970dc434_7 (e : Evidence) (cs : List Claim) :
    review check_9278970dc434_7 e cs = .matchesText ↔ applies check_9278970dc434_7 e cs :=
  matches_iff check_9278970dc434_7 e cs
example : tests check_9278970dc434_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第九条（节选）　鼓励公民、法人和其他组织参与建设和管理全民健身设施，开展全民健身活动，为全民健身活动提供市场化产品和服务，对全民健身事业进行捐赠和赞助。
政策表述与事项
-/
def check_9278970dc434_9 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织参与建设和管理全民健身设施，开展全民健身活动，为全民健身活动提供市场化产品和服务，对全民健身事业进行捐赠和赞助"⟩
theorem rule_9278970dc434_9 (e : Evidence) (cs : List Claim) :
    review check_9278970dc434_9 e cs = .matchesText ↔ applies check_9278970dc434_9 e cs :=
  matches_iff check_9278970dc434_9 e cs
example : tests check_9278970dc434_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第三十四条（节选）　鼓励社会体育指导员、运动员、教练员、裁判员、体育科技工作者、体育教师、体育专业学生、医务工作者等参加基层体育社会组织、健身团队以及向国家机关、企事业单位或者其他组织、公众开展传授健身技能、组织健身活动、宣传科学健身知识等志愿服务活动。
政策表述与事项
-/
def check_9278970dc434_34 : Rule := ⟨"", [.encourage], .none, "社会体育指导员、运动员、教练员、裁判员、体育科技工作者、体育教师、体育专业学生、医务工作者等参加基层体育社会组织、健身团队以及向国家机关、企事业单位或者其他组织、公众开展传授健身技能、组织健身活动、宣传科学健身知识等志愿服务活动"⟩
theorem rule_9278970dc434_34 (e : Evidence) (cs : List Claim) :
    review check_9278970dc434_34 e cs = .matchesText ↔ applies check_9278970dc434_34 e cs :=
  matches_iff check_9278970dc434_34 e cs
example : tests check_9278970dc434_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第十三条（节选）　鼓励国家机关、企业事业单位和其他社会组织，利用本单位场地和设施设立职工书屋，为职工提供阅读服务。
政策表述与事项
-/
def check_5d7c07634606_13 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位和其他社会组织，利用本单位场地和设施设立职工书屋，为职工提供阅读服务"⟩
theorem rule_5d7c07634606_13 (e : Evidence) (cs : List Claim) :
    review check_5d7c07634606_13 e cs = .matchesText ↔ applies check_5d7c07634606_13 e cs :=
  matches_iff check_5d7c07634606_13 e cs
example : tests check_5d7c07634606_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第十四条（节选）　鼓励和支持高等院校、科研机构和社会组织开展数字阅读、有声阅读、视频阅读等多媒体阅读服务研究，并与公共图书馆、实体书店和其他阅读服务组织合作，开发和推广应用阅读新技术、新载体、新设施，提高阅读服务水平。
政策表述与事项
-/
def check_5d7c07634606_14 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构和社会组织开展数字阅读、有声阅读、视频阅读等多媒体阅读服务研究，并与公共图书馆、实体书店和其他阅读服务组织合作，开发和推广应用阅读新技术、新载体、新设施，提高阅读服务水平"⟩
theorem rule_5d7c07634606_14 (e : Evidence) (cs : List Claim) :
    review check_5d7c07634606_14 e cs = .matchesText ↔ applies check_5d7c07634606_14 e cs :=
  matches_iff check_5d7c07634606_14 e cs
example : tests check_5d7c07634606_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第二十二条（节选）　鼓励家庭之间通过开展阅读经验交流、读书交换共享、阅读才艺展示等途径，提升家庭阅读兴趣，丰富家庭阅读内容和形式。
政策表述与事项
-/
def check_5d7c07634606_22 : Rule := ⟨"", [.encourage], .none, "家庭之间通过开展阅读经验交流、读书交换共享、阅读才艺展示等途径，提升家庭阅读兴趣，丰富家庭阅读内容和形式"⟩
theorem rule_5d7c07634606_22 (e : Evidence) (cs : List Claim) :
    review check_5d7c07634606_22 e cs = .matchesText ↔ applies check_5d7c07634606_22 e cs :=
  matches_iff check_5d7c07634606_22 e cs
example : tests check_5d7c07634606_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第二十七条（节选）　鼓励和支持公民、法人和其他组织开展出版物的交换、捐献和赠与，促进图书循环利用。
政策表述与事项
-/
def check_5d7c07634606_27 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织开展出版物的交换、捐献和赠与，促进图书循环利用"⟩
theorem rule_5d7c07634606_27 (e : Evidence) (cs : List Claim) :
    review check_5d7c07634606_27 e cs = .matchesText ↔ applies check_5d7c07634606_27 e cs :=
  matches_iff check_5d7c07634606_27 e cs
example : tests check_5d7c07634606_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市公筷使用规定》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f31c72731250
原文节选
第三条（节选）　倡导在家庭等其他场所合餐时使用公筷。
政策表述与事项
-/
def check_f59c03f3795c_3 : Rule := ⟨"", [.advocate], .none, "在家庭等其他场所合餐时使用公筷"⟩
theorem rule_f59c03f3795c_3 (e : Evidence) (cs : List Claim) :
    review check_f59c03f3795c_3 e cs = .matchesText ↔ applies check_f59c03f3795c_3 e cs :=
  matches_iff check_f59c03f3795c_3 e cs
example : tests check_f59c03f3795c_3 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第十条（节选）　鼓励公民、法人和合法登记的养犬协会、动物保护组织等社会团体参与文明养犬宣传、监督管理等活动，劝阻、制止不文明养犬行为。
政策表述与事项
-/
def check_7b35da58f37a_10 : Rule := ⟨"", [.encourage], .none, "公民、法人和合法登记的养犬协会、动物保护组织等社会团体参与文明养犬宣传、监督管理等活动，劝阻、制止不文明养犬行为"⟩
theorem rule_7b35da58f37a_10 (e : Evidence) (cs : List Claim) :
    review check_7b35da58f37a_10 e cs = .matchesText ↔ applies check_7b35da58f37a_10 e cs :=
  matches_iff check_7b35da58f37a_10 e cs
example : tests check_7b35da58f37a_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第二十三条（节选）　鼓励通过购买保险等方式，开展古树名木保护。
政策表述与方式
-/
def check_e3bf2e6c2ac3_23 : Rule := ⟨"", [.encourage], .method "通过购买保险等方式", "开展古树名木保护"⟩
theorem rule_e3bf2e6c2ac3_23 (e : Evidence) (cs : List Claim) :
    review check_e3bf2e6c2ac3_23 e cs = .matchesText ↔ applies check_e3bf2e6c2ac3_23 e cs :=
  matches_iff check_e3bf2e6c2ac3_23 e cs
example : tests check_e3bf2e6c2ac3_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第四十四条（节选）　支持在符合消防技术标准、确保房屋结构安全等条件下，对老旧厂房、传统商业设施等存量房屋进行改造，推动既有建筑功能合理转换和混合利用。
政策表述与事项
-/
def check_f29068d5e79f_44 : Rule := ⟨"", [.support], .none, "在符合消防技术标准、确保房屋结构安全等条件下，对老旧厂房、传统商业设施等存量房屋进行改造，推动既有建筑功能合理转换和混合利用"⟩
theorem rule_f29068d5e79f_44 (e : Evidence) (cs : List Claim) :
    review check_f29068d5e79f_44 e cs = .matchesText ↔ applies check_f29068d5e79f_44 e cs :=
  matches_iff check_f29068d5e79f_44 e cs
example : tests check_f29068d5e79f_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第四十九条（节选）　鼓励、支持物业权利人在符合城市更新相关规划条件下，对其依法取得的老旧建筑、设施，自行或者与市场主体合作实施自主更新，改善生产生活环境，推动存量资源提质增效。
政策表述与事项
-/
def check_f29068d5e79f_49 : Rule := ⟨"", [.encourage, .support], .none, "物业权利人在符合城市更新相关规划条件下，对其依法取得的老旧建筑、设施，自行或者与市场主体合作实施自主更新，改善生产生活环境，推动存量资源提质增效"⟩
theorem rule_f29068d5e79f_49 (e : Evidence) (cs : List Claim) :
    review check_f29068d5e79f_49 e cs = .matchesText ↔ applies check_f29068d5e79f_49 e cs :=
  matches_iff check_f29068d5e79f_49 e cs
example : tests check_f29068d5e79f_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第三十九条（节选）　支持村卫生室、社区卫生服务站通过提供常规检验和采取智能辅助技术等措施，提高诊断治疗能力，满足辖区内居民的公共卫生和健康服务需求。
政策表述与事项
-/
def check_13ec7d6d111d_39 : Rule := ⟨"", [.support], .none, "村卫生室、社区卫生服务站通过提供常规检验和采取智能辅助技术等措施，提高诊断治疗能力，满足辖区内居民的公共卫生和健康服务需求"⟩
theorem rule_13ec7d6d111d_39 (e : Evidence) (cs : List Claim) :
    review check_13ec7d6d111d_39 e cs = .matchesText ↔ applies check_13ec7d6d111d_39 e cs :=
  matches_iff check_13ec7d6d111d_39 e cs
example : tests check_13ec7d6d111d_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第四十二条（节选）　鼓励公民、法人和其他组织对基层公共卫生服务工作依法进行监督，对不履行基层公共卫生服务职责的行为，向各级人民政府及其有关部门投诉、举报。
政策表述与事项
-/
def check_13ec7d6d111d_42 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织对基层公共卫生服务工作依法进行监督，对不履行基层公共卫生服务职责的行为，向各级人民政府及其有关部门投诉、举报"⟩
theorem rule_13ec7d6d111d_42 (e : Evidence) (cs : List Claim) :
    review check_13ec7d6d111d_42 e cs = .matchesText ↔ applies check_13ec7d6d111d_42 e cs :=
  matches_iff check_13ec7d6d111d_42 e cs
example : tests check_13ec7d6d111d_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第二十三条（节选）　鼓励学前教育机构与家庭、村（居）民委员会合作，面向公众开展多种形式的保育教育知识宣传、指导等服务。
政策表述与事项
-/
def check_7fec29b3729d_23 : Rule := ⟨"", [.encourage], .none, "学前教育机构与家庭、村（居）民委员会合作，面向公众开展多种形式的保育教育知识宣传、指导等服务"⟩
theorem rule_7fec29b3729d_23 (e : Evidence) (cs : List Claim) :
    review check_7fec29b3729d_23 e cs = .matchesText ↔ applies check_7fec29b3729d_23 e cs :=
  matches_iff check_7fec29b3729d_23 e cs
example : tests check_7fec29b3729d_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第二十一条（节选）　鼓励通过多种方式吸引民间资本建设居家养老服务设施，参与居家养老服务。
政策表述与事项
-/
def check_ee6df81f37b6_21 : Rule := ⟨"", [.encourage], .none, "通过多种方式吸引民间资本建设居家养老服务设施，参与居家养老服务"⟩
theorem rule_ee6df81f37b6_21 (e : Evidence) (cs : List Claim) :
    review check_ee6df81f37b6_21 e cs = .matchesText ↔ applies check_ee6df81f37b6_21 e cs :=
  matches_iff check_ee6df81f37b6_21 e cs
example : tests check_ee6df81f37b6_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第三十条（节选）　鼓励和支持居家养老服务机构投保政策性综合责任保险，市和区县（市）人民政府对投保的居家养老服务机构给予适当保费补贴。
政策表述与事项
-/
def check_ee6df81f37b6_30 : Rule := ⟨"", [.encourage, .support], .none, "居家养老服务机构投保政策性综合责任保险，市和区县（市）人民政府对投保的居家养老服务机构给予适当保费补贴"⟩
theorem rule_ee6df81f37b6_30 (e : Evidence) (cs : List Claim) :
    review check_ee6df81f37b6_30 e cs = .matchesText ↔ applies check_ee6df81f37b6_30 e cs :=
  matches_iff check_ee6df81f37b6_30 e cs
example : tests check_ee6df81f37b6_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第二十条（节选）　鼓励国家机关、人民团体、群众团体、企业事业单位定期开展志愿服务活动，充分发挥国家机关工作人员、教育工作者、医务工作者以及公众人物在志愿服务活动开展中的表率作用；
政策表述与事项
-/
def check_47fe2886eb36_20 : Rule := ⟨"", [.encourage], .none, "国家机关、人民团体、群众团体、企业事业单位定期开展志愿服务活动，充分发挥国家机关工作人员、教育工作者、医务工作者以及公众人物在志愿服务活动开展中的表率作用"⟩
theorem rule_47fe2886eb36_20 (e : Evidence) (cs : List Claim) :
    review check_47fe2886eb36_20 e cs = .matchesText ↔ applies check_47fe2886eb36_20 e cs :=
  matches_iff check_47fe2886eb36_20 e cs
example : tests check_47fe2886eb36_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第二十七条（节选）　鼓励高校、科研院所以及志愿者学院等专业机构，分层分级开展志愿服务人才培养和相关理论研究，挖掘志愿服务文化内涵，增进志愿服务文化认同。
政策表述与事项
-/
def check_47fe2886eb36_27 : Rule := ⟨"", [.encourage], .none, "高校、科研院所以及志愿者学院等专业机构，分层分级开展志愿服务人才培养和相关理论研究，挖掘志愿服务文化内涵，增进志愿服务文化认同"⟩
theorem rule_47fe2886eb36_27 (e : Evidence) (cs : List Claim) :
    review check_47fe2886eb36_27 e cs = .matchesText ↔ applies check_47fe2886eb36_27 e cs :=
  matches_iff check_47fe2886eb36_27 e cs
example : tests check_47fe2886eb36_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第二十条（节选）　鼓励和支持慈善组织、其他组织以及个人基于慈善目的，向社会或者他人提供志愿无偿服务或者其他非营利服务。
政策表述与事项
-/
def check_f432637d663b_20 : Rule := ⟨"", [.encourage, .support], .none, "慈善组织、其他组织以及个人基于慈善目的，向社会或者他人提供志愿无偿服务或者其他非营利服务"⟩
theorem rule_f432637d663b_20 (e : Evidence) (cs : List Claim) :
    review check_f432637d663b_20 e cs = .matchesText ↔ applies check_f432637d663b_20 e cs :=
  matches_iff check_f432637d663b_20 e cs
example : tests check_f432637d663b_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第二十一条（节选）　鼓励企业建立健全数据资源管理机制，推进数据治理，构建数据驱动的企业管理新模式，依法开发形成数据资源或者产品，采取共享开放、交换交易、资源置换等多种方式应用数据。
政策表述与事项
-/
def check_17a0f069791d_21 : Rule := ⟨"", [.encourage], .none, "企业建立健全数据资源管理机制，推进数据治理，构建数据驱动的企业管理新模式，依法开发形成数据资源或者产品，采取共享开放、交换交易、资源置换等多种方式应用数据"⟩
theorem rule_17a0f069791d_21 (e : Evidence) (cs : List Claim) :
    review check_17a0f069791d_21 e cs = .matchesText ↔ applies check_17a0f069791d_21 e cs :=
  matches_iff check_17a0f069791d_21 e cs
example : tests check_17a0f069791d_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第二十二条（节选）　鼓励企业、高等学校、科研机构等依法运营、共享、开放其自有数据，扩大数据要素供给。
政策表述与事项
-/
def check_17a0f069791d_22 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研机构等依法运营、共享、开放其自有数据，扩大数据要素供给"⟩
theorem rule_17a0f069791d_22 (e : Evidence) (cs : List Claim) :
    review check_17a0f069791d_22 e cs = .matchesText ↔ applies check_17a0f069791d_22 e cs :=
  matches_iff check_17a0f069791d_22 e cs
example : tests check_17a0f069791d_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第二十六条（节选）　鼓励评估行业协会、评估机构等，建立数据资产评估制度，科学评估反映数据资产价值，稳妥有序推进数据资产评估。
政策表述与事项
-/
def check_17a0f069791d_26 : Rule := ⟨"", [.encourage], .none, "评估行业协会、评估机构等，建立数据资产评估制度，科学评估反映数据资产价值，稳妥有序推进数据资产评估"⟩
theorem rule_17a0f069791d_26 (e : Evidence) (cs : List Claim) :
    review check_17a0f069791d_26 e cs = .matchesText ↔ applies check_17a0f069791d_26 e cs :=
  matches_iff check_17a0f069791d_26 e cs
example : tests check_17a0f069791d_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第二十八条（节选）　鼓励数据交易场所、行业数据流通平台、登记机构和企业等，在数据产品开发、发布、承销、合规审查、质量评价、资产评估、授权存证等领域开展合作，促进数据合规高效应用。
政策表述与事项
-/
def check_17a0f069791d_28 : Rule := ⟨"", [.encourage], .none, "数据交易场所、行业数据流通平台、登记机构和企业等，在数据产品开发、发布、承销、合规审查、质量评价、资产评估、授权存证等领域开展合作，促进数据合规高效应用"⟩
theorem rule_17a0f069791d_28 (e : Evidence) (cs : List Claim) :
    review check_17a0f069791d_28 e cs = .matchesText ↔ applies check_17a0f069791d_28 e cs :=
  matches_iff check_17a0f069791d_28 e cs
example : tests check_17a0f069791d_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第四十五条（节选）　鼓励企业按照数据分类分级保护要求，采取不同的安全技术开展数据应用。
政策表述与事项
-/
def check_17a0f069791d_45 : Rule := ⟨"", [.encourage], .none, "企业按照数据分类分级保护要求，采取不同的安全技术开展数据应用"⟩
theorem rule_17a0f069791d_45 (e : Evidence) (cs : List Claim) :
    review check_17a0f069791d_45 e cs = .matchesText ↔ applies check_17a0f069791d_45 e cs :=
  matches_iff check_17a0f069791d_45 e cs
example : tests check_17a0f069791d_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第十五条（节选）　鼓励和支持公民采取合法、适当的方式实施见义勇为行为。
政策表述与事项
-/
def check_c76c2ac3b521_15 : Rule := ⟨"", [.encourage, .support], .none, "公民采取合法、适当的方式实施见义勇为行为"⟩
theorem rule_c76c2ac3b521_15 (e : Evidence) (cs : List Claim) :
    review check_c76c2ac3b521_15 e cs = .matchesText ↔ applies check_c76c2ac3b521_15 e cs :=
  matches_iff check_c76c2ac3b521_15 e cs
example : tests check_c76c2ac3b521_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第二十六条（节选）　倡导旅游景区在特定日期对特定群体实行门票减免。
政策表述与事项
-/
def check_3973bc4a6843_26 : Rule := ⟨"", [.advocate], .none, "旅游景区在特定日期对特定群体实行门票减免"⟩
theorem rule_3973bc4a6843_26 (e : Evidence) (cs : List Claim) :
    review check_3973bc4a6843_26 e cs = .matchesText ↔ applies check_3973bc4a6843_26 e cs :=
  matches_iff check_3973bc4a6843_26 e cs
example : tests check_3973bc4a6843_26 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第三十一条（节选）　鼓励民办学校为教职工办理补充养老保险，提高民办学校教职工的退休待遇。
政策表述与事项
-/
def check_3ee3c60b51c1_31 : Rule := ⟨"", [.encourage], .none, "民办学校为教职工办理补充养老保险，提高民办学校教职工的退休待遇"⟩
theorem rule_3ee3c60b51c1_31 (e : Evidence) (cs : List Claim) :
    review check_3ee3c60b51c1_31 e cs = .matchesText ↔ applies check_3ee3c60b51c1_31 e cs :=
  matches_iff check_3ee3c60b51c1_31 e cs
example : tests check_3ee3c60b51c1_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第十一条（节选）　鼓励在统一规划下多渠道投资开发利用水资源，兴建引水、蓄水等供水水源工程。
政策表述与事项
-/
def check_684860845023_11 : Rule := ⟨"", [.encourage], .none, "在统一规划下多渠道投资开发利用水资源，兴建引水、蓄水等供水水源工程"⟩
theorem rule_684860845023_11 (e : Evidence) (cs : List Claim) :
    review check_684860845023_11 e cs = .matchesText ↔ applies check_684860845023_11 e cs :=
  matches_iff check_684860845023_11 e cs
example : tests check_684860845023_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第六条（节选）　本市鼓励科技创新，加快推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品。
政策表述与事项
-/
def check_96e9ff15fea7_6 : Rule := ⟨"本市", [.encourage], .none, "科技创新，加快推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品"⟩
theorem rule_96e9ff15fea7_6 (e : Evidence) (cs : List Claim) :
    review check_96e9ff15fea7_6 e cs = .matchesText ↔ applies check_96e9ff15fea7_6 e cs :=
  matches_iff check_96e9ff15fea7_6 e cs
example : tests check_96e9ff15fea7_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第二十六条（节选）　鼓励和支持行业协会参与制定行业安全生产标准，依据行业规程发挥行业自律作用，为生产经营单位提供安全生产信息、培训、咨询等服务，指导本行业安全生产工作。
政策表述与事项
-/
def check_5502998de470_26 : Rule := ⟨"", [.encourage, .support], .none, "行业协会参与制定行业安全生产标准，依据行业规程发挥行业自律作用，为生产经营单位提供安全生产信息、培训、咨询等服务，指导本行业安全生产工作"⟩
theorem rule_5502998de470_26 (e : Evidence) (cs : List Claim) :
    review check_5502998de470_26 e cs = .matchesText ↔ applies check_5502998de470_26 e cs :=
  matches_iff check_5502998de470_26 e cs
example : tests check_5502998de470_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第十九条（节选）　鼓励有条件的管理责任区，采取上门收集、集中投放等措施，减少或者撤销垃圾收集点及收集容器。
政策表述与资格
-/
def check_1532cc55f251_19 : Rule := ⟨"", [.encourage], .qualification "有条件的", "管理责任区，采取上门收集、集中投放等措施，减少或者撤销垃圾收集点及收集容器"⟩
theorem rule_1532cc55f251_19 (e : Evidence) (cs : List Claim) :
    review check_1532cc55f251_19 e cs = .matchesText ↔ applies check_1532cc55f251_19 e cs :=
  matches_iff check_1532cc55f251_19 e cs
example : tests check_1532cc55f251_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第三十条（节选）　鼓励再生资源回收经营者在居住小区、商场、超市、便利店设置便民回收网点或者回收设施，建立预约回收平台，公开交易目录及价格，通过定点回收和上门回收等服务方式，提高可回收物的回收率。
政策表述与事项
-/
def check_1532cc55f251_30 : Rule := ⟨"", [.encourage], .none, "再生资源回收经营者在居住小区、商场、超市、便利店设置便民回收网点或者回收设施，建立预约回收平台，公开交易目录及价格，通过定点回收和上门回收等服务方式，提高可回收物的回收率"⟩
theorem rule_1532cc55f251_30 (e : Evidence) (cs : List Claim) :
    review check_1532cc55f251_30 e cs = .matchesText ↔ applies check_1532cc55f251_30 e cs :=
  matches_iff check_1532cc55f251_30 e cs
example : tests check_1532cc55f251_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第四十一条（节选）　鼓励市场主体建立再生资源回收利用信息平台，促进再生资源回收经营者与再利用企业之间的信息交流，推动线上线下回收、利用融合发展。
政策表述与事项
-/
def check_1532cc55f251_41 : Rule := ⟨"", [.encourage], .none, "市场主体建立再生资源回收利用信息平台，促进再生资源回收经营者与再利用企业之间的信息交流，推动线上线下回收、利用融合发展"⟩
theorem rule_1532cc55f251_41 (e : Evidence) (cs : List Claim) :
    review check_1532cc55f251_41 e cs = .matchesText ↔ applies check_1532cc55f251_41 e cs :=
  matches_iff check_1532cc55f251_41 e cs
example : tests check_1532cc55f251_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第十条（节选）　鼓励既有电梯使用单位在电梯机房内采取环境温度控制措施，保障电梯正常运行。
政策表述与事项
-/
def check_9d4dc449bf19_10 : Rule := ⟨"", [.encourage], .none, "既有电梯使用单位在电梯机房内采取环境温度控制措施，保障电梯正常运行"⟩
theorem rule_9d4dc449bf19_10 (e : Evidence) (cs : List Claim) :
    review check_9d4dc449bf19_10 e cs = .matchesText ↔ applies check_9d4dc449bf19_10 e cs :=
  matches_iff check_9d4dc449bf19_10 e cs
example : tests check_9d4dc449bf19_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第十八条（节选）　鼓励行业协会、商会、企事业单位和其他社会组织等设立行业性、专业性调解组织，共同做好矛盾纠纷多元化解工作。
政策表述与事项
-/
def check_0e4e72e7324c_18 : Rule := ⟨"", [.encourage], .none, "行业协会、商会、企事业单位和其他社会组织等设立行业性、专业性调解组织，共同做好矛盾纠纷多元化解工作"⟩
theorem rule_0e4e72e7324c_18 (e : Evidence) (cs : List Claim) :
    review check_0e4e72e7324c_18 e cs = .matchesText ↔ applies check_0e4e72e7324c_18 e cs :=
  matches_iff check_0e4e72e7324c_18 e cs
example : tests check_0e4e72e7324c_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第三十一条（节选）　支持外籍人士相对集中的居住区域和单位等设立涉外调解工作室，邀请外籍人士或者精通外语的专业人员提供调解服务，化解跨国婚姻、家庭、劳务等涉外矛盾纠纷。
政策表述与事项
-/
def check_0e4e72e7324c_31 : Rule := ⟨"", [.support], .none, "外籍人士相对集中的居住区域和单位等设立涉外调解工作室，邀请外籍人士或者精通外语的专业人员提供调解服务，化解跨国婚姻、家庭、劳务等涉外矛盾纠纷"⟩
theorem rule_0e4e72e7324c_31 (e : Evidence) (cs : List Claim) :
    review check_0e4e72e7324c_31 e cs = .matchesText ↔ applies check_0e4e72e7324c_31 e cs :=
  matches_iff check_0e4e72e7324c_31 e cs
example : tests check_0e4e72e7324c_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第三十三条（节选）　鼓励依法设立调解公益基金，接受自然人、法人和非法人组织的捐赠。
政策表述与事项
-/
def check_0e4e72e7324c_33 : Rule := ⟨"", [.encourage], .none, "依法设立调解公益基金，接受自然人、法人和非法人组织的捐赠"⟩
theorem rule_0e4e72e7324c_33 (e : Evidence) (cs : List Claim) :
    review check_0e4e72e7324c_33 e cs = .matchesText ↔ applies check_0e4e72e7324c_33 e cs :=
  matches_iff check_0e4e72e7324c_33 e cs
example : tests check_0e4e72e7324c_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第三十六条（节选）　鼓励和支持本市高等院校等教育机构加强信用服务相关专业学科建设和学术研究，引进高层次信用服务师资力量，加强信用服务基础人才培养，为信用服务行业提供专业人才支撑。
政策表述与事项
-/
def check_ad1ef6f1b9bd_36 : Rule := ⟨"", [.encourage, .support], .none, "本市高等院校等教育机构加强信用服务相关专业学科建设和学术研究，引进高层次信用服务师资力量，加强信用服务基础人才培养，为信用服务行业提供专业人才支撑"⟩
theorem rule_ad1ef6f1b9bd_36 (e : Evidence) (cs : List Claim) :
    review check_ad1ef6f1b9bd_36 e cs = .matchesText ↔ applies check_ad1ef6f1b9bd_36 e cs :=
  matches_iff check_ad1ef6f1b9bd_36 e cs
example : tests check_ad1ef6f1b9bd_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第三十条（节选）　鼓励图书馆、文化馆、博物馆、青少年宫等公共文化单位和学会、协会、研究会等社会组织根据科普工作规划和年度工作计划，利用自身工作条件和宣传教育资源，通过创作科普作品、撰写科普读物以及举办讲座、论坛、咨询、展览、演示等方式，开展公益性科普活动。
政策表述与事项
-/
def check_60c958db5407_30 : Rule := ⟨"", [.encourage], .none, "图书馆、文化馆、博物馆、青少年宫等公共文化单位和学会、协会、研究会等社会组织根据科普工作规划和年度工作计划，利用自身工作条件和宣传教育资源，通过创作科普作品、撰写科普读物以及举办讲座、论坛、咨询、展览、演示等方式，开展公益性科普活动"⟩
theorem rule_60c958db5407_30 (e : Evidence) (cs : List Claim) :
    review check_60c958db5407_30 e cs = .matchesText ↔ applies check_60c958db5407_30 e cs :=
  matches_iff check_60c958db5407_30 e cs
example : tests check_60c958db5407_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第二十八条（节选）　鼓励高等学校、科研机构、企业等建立技术转移机构或者设立技术转移专业岗位，开展技术咨询培训、信息分析、测试评估、经纪推广等技术转移工作。
政策表述与事项
-/
def check_934c12544aa9_28 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构、企业等建立技术转移机构或者设立技术转移专业岗位，开展技术咨询培训、信息分析、测试评估、经纪推广等技术转移工作"⟩
theorem rule_934c12544aa9_28 (e : Evidence) (cs : List Claim) :
    review check_934c12544aa9_28 e cs = .matchesText ↔ applies check_934c12544aa9_28 e cs :=
  matches_iff check_934c12544aa9_28 e cs
example : tests check_934c12544aa9_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第三十条（节选）　鼓励高等学校、科研机构、企业等建设概念验证中心、工业性试验、工程化开发、中试验证等机构，为科技成果转化提供实验阶段技术验证、概念验证、小试场景应用、商业化开发、投产前试验或者试生产等服务。
政策表述与事项
-/
def check_934c12544aa9_30 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构、企业等建设概念验证中心、工业性试验、工程化开发、中试验证等机构，为科技成果转化提供实验阶段技术验证、概念验证、小试场景应用、商业化开发、投产前试验或者试生产等服务"⟩
theorem rule_934c12544aa9_30 (e : Evidence) (cs : List Claim) :
    review check_934c12544aa9_30 e cs = .matchesText ↔ applies check_934c12544aa9_30 e cs :=
  matches_iff check_934c12544aa9_30 e cs
example : tests check_934c12544aa9_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第四十四条（节选）　支持各类科技园区与国内外重点创新区域建立合作机制，协同推动重大科研技术攻关、成果转化等科技创新工作。
政策表述与事项
-/
def check_934c12544aa9_44 : Rule := ⟨"", [.support], .none, "各类科技园区与国内外重点创新区域建立合作机制，协同推动重大科研技术攻关、成果转化等科技创新工作"⟩
theorem rule_934c12544aa9_44 (e : Evidence) (cs : List Claim) :
    review check_934c12544aa9_44 e cs = .matchesText ↔ applies check_934c12544aa9_44 e cs :=
  matches_iff check_934c12544aa9_44 e cs
example : tests check_934c12544aa9_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第五十二条（节选）　支持保险机构依法开展科技保险服务，开发推广创业责任保险、研发费用损失保险、科技成果转化费用损失保险、知识产权保险、信息系统安全责任保险等险种，提供覆盖企业研发、生产、应用等各环节的保险保障。
政策表述与事项
-/
def check_934c12544aa9_52 : Rule := ⟨"", [.support], .none, "保险机构依法开展科技保险服务，开发推广创业责任保险、研发费用损失保险、科技成果转化费用损失保险、知识产权保险、信息系统安全责任保险等险种，提供覆盖企业研发、生产、应用等各环节的保险保障"⟩
theorem rule_934c12544aa9_52 (e : Evidence) (cs : List Claim) :
    review check_934c12544aa9_52 e cs = .matchesText ↔ applies check_934c12544aa9_52 e cs :=
  matches_iff check_934c12544aa9_52 e cs
example : tests check_934c12544aa9_52 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第九条（节选）　鼓励有学习和接受教育能力的市民积极参加终身教育，树立终身学习理念，提高自身素质，促进全面发展。
政策表述与事项
-/
def check_c6d7483ef278_9 : Rule := ⟨"", [.encourage], .none, "有学习和接受教育能力的市民积极参加终身教育，树立终身学习理念，提高自身素质，促进全面发展"⟩
theorem rule_c6d7483ef278_9 (e : Evidence) (cs : List Claim) :
    review check_c6d7483ef278_9 e cs = .matchesText ↔ applies check_c6d7483ef278_9 e cs :=
  matches_iff check_c6d7483ef278_9 e cs
example : tests check_c6d7483ef278_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第十六条（节选）　鼓励行业协（学）会开展行业从业人员的终身教育活动，并对成员单位终身教育活动的开展进行指导和评估。
政策表述与事项
-/
def check_c6d7483ef278_16 : Rule := ⟨"", [.encourage], .none, "行业协（学）会开展行业从业人员的终身教育活动，并对成员单位终身教育活动的开展进行指导和评估"⟩
theorem rule_c6d7483ef278_16 (e : Evidence) (cs : List Claim) :
    review check_c6d7483ef278_16 e cs = .matchesText ↔ applies check_c6d7483ef278_16 e cs :=
  matches_iff check_c6d7483ef278_16 e cs
example : tests check_c6d7483ef278_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第二十五条（节选）　鼓励全日制学校在不影响正常教育教学的情况下，发挥师资、场地和教学设备等方面的优势，为开展终身教育提供服务。
政策表述与事项
-/
def check_c6d7483ef278_25 : Rule := ⟨"", [.encourage], .none, "全日制学校在不影响正常教育教学的情况下，发挥师资、场地和教学设备等方面的优势，为开展终身教育提供服务"⟩
theorem rule_c6d7483ef278_25 (e : Evidence) (cs : List Claim) :
    review check_c6d7483ef278_25 e cs = .matchesText ↔ applies check_c6d7483ef278_25 e cs :=
  matches_iff check_c6d7483ef278_25 e cs
example : tests check_c6d7483ef278_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第二十七条（节选）　鼓励各类学校和教育培训机构利用通信网络、广播电视网络和计算机网络等开放教育课程，提供教育资源，促进终身教育发展。
政策表述与事项
-/
def check_c6d7483ef278_27 : Rule := ⟨"", [.encourage], .none, "各类学校和教育培训机构利用通信网络、广播电视网络和计算机网络等开放教育课程，提供教育资源，促进终身教育发展"⟩
theorem rule_c6d7483ef278_27 (e : Evidence) (cs : List Claim) :
    review check_c6d7483ef278_27 e cs = .matchesText ↔ applies check_c6d7483ef278_27 e cs :=
  matches_iff check_c6d7483ef278_27 e cs
example : tests check_c6d7483ef278_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第十五条（节选）　鼓励行业组织定期收集并发布行业技能人才岗位需求和培训需求信息，加强与行业主管部门信息共享、工作联动。
政策表述与事项
-/
def check_f6abd23a9fe9_15 : Rule := ⟨"", [.encourage], .none, "行业组织定期收集并发布行业技能人才岗位需求和培训需求信息，加强与行业主管部门信息共享、工作联动"⟩
theorem rule_f6abd23a9fe9_15 (e : Evidence) (cs : List Claim) :
    review check_f6abd23a9fe9_15 e cs = .matchesText ↔ applies check_f6abd23a9fe9_15 e cs :=
  matches_iff check_f6abd23a9fe9_15 e cs
example : tests check_f6abd23a9fe9_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第二十五条（节选）　支持企业与职业学校、职业技能培训机构合作，实行双师带徒、工学结合的培养模式，对新招用职工、在岗职工、转岗职工开展学徒制培训。
政策表述与事项
-/
def check_f6abd23a9fe9_25 : Rule := ⟨"", [.support], .none, "企业与职业学校、职业技能培训机构合作，实行双师带徒、工学结合的培养模式，对新招用职工、在岗职工、转岗职工开展学徒制培训"⟩
theorem rule_f6abd23a9fe9_25 (e : Evidence) (cs : List Claim) :
    review check_f6abd23a9fe9_25 e cs = .matchesText ↔ applies check_f6abd23a9fe9_25 e cs :=
  matches_iff check_f6abd23a9fe9_25 e cs
example : tests check_f6abd23a9fe9_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第二十七条（节选）　鼓励企业、职业学校、职业技能培训机构、行业组织等按照现代产业发展和国家职业分类动态调整情况，开展国家职业标准和评价规范的开发研究。
政策表述与事项
-/
def check_f6abd23a9fe9_27 : Rule := ⟨"", [.encourage], .none, "企业、职业学校、职业技能培训机构、行业组织等按照现代产业发展和国家职业分类动态调整情况，开展国家职业标准和评价规范的开发研究"⟩
theorem rule_f6abd23a9fe9_27 (e : Evidence) (cs : List Claim) :
    review check_f6abd23a9fe9_27 e cs = .matchesText ↔ applies check_f6abd23a9fe9_27 e cs :=
  matches_iff check_f6abd23a9fe9_27 e cs
example : tests check_f6abd23a9fe9_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第十八条（节选）　鼓励和支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证、培训、推广等服务，承担有关节能方面的服务外包。
政策表述与事项
-/
def check_1787aa1f89ec_18 : Rule := ⟨"", [.encourage, .support], .none, "节能服务机构开展节能咨询、设计、评估、检测、审计、认证、培训、推广等服务，承担有关节能方面的服务外包"⟩
theorem rule_1787aa1f89ec_18 (e : Evidence) (cs : List Claim) :
    review check_1787aa1f89ec_18 e cs = .matchesText ↔ applies check_1787aa1f89ec_18 e cs :=
  matches_iff check_1787aa1f89ec_18 e cs
example : tests check_1787aa1f89ec_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第二十二条（节选）　鼓励工业企业采用高效、节能的电动机、锅炉、窑炉、风机、泵类等设备，采用热电联产、余热余压利用、凝结水利用以及先进的用能监测和控制等技术。
政策表述与事项
-/
def check_1787aa1f89ec_22 : Rule := ⟨"", [.encourage], .none, "工业企业采用高效、节能的电动机、锅炉、窑炉、风机、泵类等设备，采用热电联产、余热余压利用、凝结水利用以及先进的用能监测和控制等技术"⟩
theorem rule_1787aa1f89ec_22 (e : Evidence) (cs : List Claim) :
    review check_1787aa1f89ec_22 e cs = .matchesText ↔ applies check_1787aa1f89ec_22 e cs :=
  matches_iff check_1787aa1f89ec_22 e cs
example : tests check_1787aa1f89ec_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第三十六条（节选）　鼓励金融机构加大对节能领域的信贷投入，拓展节能服务机构、企业节能项目的筹资渠道，降低筹资成本。
政策表述与事项
-/
def check_1787aa1f89ec_36 : Rule := ⟨"", [.encourage], .none, "金融机构加大对节能领域的信贷投入，拓展节能服务机构、企业节能项目的筹资渠道，降低筹资成本"⟩
theorem rule_1787aa1f89ec_36 (e : Evidence) (cs : List Claim) :
    review check_1787aa1f89ec_36 e cs = .matchesText ↔ applies check_1787aa1f89ec_36 e cs :=
  matches_iff check_1787aa1f89ec_36 e cs
example : tests check_1787aa1f89ec_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第三十八条（节选）　鼓励电力企业与用户运用协议避峰等措施限制高峰期电荷，合理调整用电负荷。
政策表述与事项
-/
def check_1787aa1f89ec_38 : Rule := ⟨"", [.encourage], .none, "电力企业与用户运用协议避峰等措施限制高峰期电荷，合理调整用电负荷"⟩
theorem rule_1787aa1f89ec_38 (e : Evidence) (cs : List Claim) :
    review check_1787aa1f89ec_38 e cs = .matchesText ↔ applies check_1787aa1f89ec_38 e cs :=
  matches_iff check_1787aa1f89ec_38 e cs
example : tests check_1787aa1f89ec_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第七条（节选）　支持创作生产和宣传推广以急救为题材的文学艺术作品、广播电影电视节目、公益广告、动漫游戏、短视频等，促进急救知识的传播。
政策表述与事项
-/
def check_459dbc8a5f25_7 : Rule := ⟨"", [.support], .none, "创作生产和宣传推广以急救为题材的文学艺术作品、广播电影电视节目、公益广告、动漫游戏、短视频等，促进急救知识的传播"⟩
theorem rule_459dbc8a5f25_7 (e : Evidence) (cs : List Claim) :
    review check_459dbc8a5f25_7 e cs = .matchesText ↔ applies check_459dbc8a5f25_7 e cs :=
  matches_iff check_459dbc8a5f25_7 e cs
example : tests check_459dbc8a5f25_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第二十七条（节选）　鼓励公民为需要急救的人员拨打急救呼叫号码，并提供必要的帮助。
政策表述与事项
-/
def check_459dbc8a5f25_27 : Rule := ⟨"", [.encourage], .none, "公民为需要急救的人员拨打急救呼叫号码，并提供必要的帮助"⟩
theorem rule_459dbc8a5f25_27 (e : Evidence) (cs : List Claim) :
    review check_459dbc8a5f25_27 e cs = .matchesText ↔ applies check_459dbc8a5f25_27 e cs :=
  matches_iff check_459dbc8a5f25_27 e cs
example : tests check_459dbc8a5f25_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第十四条（节选）　鼓励市和区县（市）人民政府将保护较好的文化生态保护区，按照规定申报国家级、省级文化生态保护区。
政策表述与事项
-/
def check_518174251823_14 : Rule := ⟨"", [.encourage], .none, "市和区县（市）人民政府将保护较好的文化生态保护区，按照规定申报国家级、省级文化生态保护区"⟩
theorem rule_518174251823_14 (e : Evidence) (cs : List Claim) :
    review check_518174251823_14 e cs = .matchesText ↔ applies check_518174251823_14 e cs :=
  matches_iff check_518174251823_14 e cs
example : tests check_518174251823_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第二十二条（节选）　鼓励和支持本市行政区域外的非物质文化遗产代表性项目在本市传承、传播，并与本土文化融合发展。
政策表述与事项
-/
def check_518174251823_22 : Rule := ⟨"", [.encourage, .support], .none, "本市行政区域外的非物质文化遗产代表性项目在本市传承、传播，并与本土文化融合发展"⟩
theorem rule_518174251823_22 (e : Evidence) (cs : List Claim) :
    review check_518174251823_22 e cs = .matchesText ↔ applies check_518174251823_22 e cs :=
  matches_iff check_518174251823_22 e cs
example : tests check_518174251823_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
