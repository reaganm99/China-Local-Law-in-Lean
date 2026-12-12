import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第五条（节选）　市、县级人民政府及其营商环境建设等部门应当开展常态化营商环境宣传活动，加强优化营商环境的法律、法规、规章和政策措施的宣传，支持新闻媒体客观、公正地对营商环境进行舆论监督，建立舆情收集和回应机制。
并列四项任务
-/
def check_0d0b2a2cfba9_5 : Rule := ⟨"市、县级人民政府及其营商环境建设等部门", "开展常态化营商环境宣传活动", "加强优化营商环境的法律、法规、规章和政策措施的宣传", ["支持新闻媒体客观、公正地对营商环境进行舆论监督", "建立舆情收集和回应机制"]⟩
theorem rule_0d0b2a2cfba9_5 (x : Record) :
    review check_0d0b2a2cfba9_5 x = .missing ↔ gap check_0d0b2a2cfba9_5 x :=
  missing_iff check_0d0b2a2cfba9_5 x
example : tests check_0d0b2a2cfba9_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第十六条（节选）　市、县级人民政府及其有关部门应当制定招商目录，优化配套政策，加大对先进制造业、现代服务业等产业的支持力度，促进新质生产力发展。
并列四项任务
-/
def check_0d0b2a2cfba9_16 : Rule := ⟨"市、县级人民政府及其有关部门", "制定招商目录", "优化配套政策", ["加大对先进制造业、现代服务业等产业的支持力度", "促进新质生产力发展"]⟩
theorem rule_0d0b2a2cfba9_16 (x : Record) :
    review check_0d0b2a2cfba9_16 x = .missing ↔ gap check_0d0b2a2cfba9_16 x :=
  missing_iff check_0d0b2a2cfba9_16 x
example : tests check_0d0b2a2cfba9_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第二十三条（节选）　市、县级人民政府及其有关部门应当支持企业自主研发和自主创新，建立健全知识产权快速协同保护机制，支持知识产权协会等社会力量参与知识产权服务工作。
并列三项任务
-/
def check_0d0b2a2cfba9_23 : Rule := ⟨"市、县级人民政府及其有关部门", "支持企业自主研发和自主创新", "建立健全知识产权快速协同保护机制", ["支持知识产权协会等社会力量参与知识产权服务工作"]⟩
theorem rule_0d0b2a2cfba9_23 (x : Record) :
    review check_0d0b2a2cfba9_23 x = .missing ↔ gap check_0d0b2a2cfba9_23 x :=
  missing_iff check_0d0b2a2cfba9_23 x
example : tests check_0d0b2a2cfba9_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立完善优化要素配置促进创新创业工作协调机制，明确牵头部门，推动要素跨部门、跨区域联动配置，提高资源利用质效。
并列四项任务
-/
def check_ca920355f6b8_4 : Rule := ⟨"市、县（市、区）人民政府", "建立完善优化要素配置促进创新创业工作协调机制", "明确牵头部门", ["推动要素跨部门、跨区域联动配置", "提高资源利用质效"]⟩
theorem rule_ca920355f6b8_4 (x : Record) :
    review check_ca920355f6b8_4 x = .missing ↔ gap check_ca920355f6b8_4 x :=
  missing_iff check_ca920355f6b8_4 x
example : tests check_ca920355f6b8_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第六条（节选）　市、县（市、区）人民政府应当支持高等院校、职业学校（含技工学校）、科研机构、企业事业单位和社会组织之间加强创新创业交流合作，鼓励举办学术会议、论坛等交流活动。
并列两项任务
-/
def check_ca920355f6b8_6 : Rule := ⟨"市、县（市、区）人民政府", "支持高等院校、职业学校（含技工学校）、科研机构、企业事业单位和社会组织之间加强创新创业交流合作", "鼓励举办学术会议、论坛等交流活动", []⟩
theorem rule_ca920355f6b8_6 (x : Record) :
    review check_ca920355f6b8_6 x = .missing ↔ gap check_ca920355f6b8_6 x :=
  missing_iff check_ca920355f6b8_6 x
example : tests check_ca920355f6b8_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第十条（节选）　市、县级人民政府农业农村、商务、市场监督管理等有关部门应当加强对果蔬生产基地、农贸市场等场所的管理，组织净菜上市、洁净农副产品进城。
并列两项任务
-/
def check_cf4c0f4f1741_10 : Rule := ⟨"市、县级人民政府农业农村、商务、市场监督管理等有关部门", "加强对果蔬生产基地、农贸市场等场所的管理", "组织净菜上市、洁净农副产品进城", []⟩
theorem rule_cf4c0f4f1741_10 (x : Record) :
    review check_cf4c0f4f1741_10 x = .missing ↔ gap check_cf4c0f4f1741_10 x :=
  missing_iff check_cf4c0f4f1741_10 x
example : tests check_cf4c0f4f1741_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第二十七条（节选）　市、县级人民政府应当鼓励、支持农村生活垃圾管理和污染防治的科学技术研究，建立相应的科技推广服务体系，研究户用堆肥设施、小型焚烧设施、新型运输工具、垃圾焚烧发电等技术，提高资源化利用的科技水平。
并列四项任务
-/
def check_cf4c0f4f1741_27 : Rule := ⟨"市、县级人民政府", "鼓励、支持农村生活垃圾管理和污染防治的科学技术研究", "建立相应的科技推广服务体系", ["研究户用堆肥设施、小型焚烧设施、新型运输工具、垃圾焚烧发电等技术", "提高资源化利用的科技水平"]⟩
theorem rule_cf4c0f4f1741_27 (x : Record) :
    review check_cf4c0f4f1741_27 x = .missing ↔ gap check_cf4c0f4f1741_27 x :=
  missing_iff check_cf4c0f4f1741_27 x
example : tests check_cf4c0f4f1741_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第八条（节选）　暴雨灾害防御重点单位应当编制符合本单位实际的专项预案，配备应急救援设施设备，并定期组织演练。
并列三项任务
-/
def check_4ea2c4fcaf04_8 : Rule := ⟨"暴雨灾害防御重点单位", "编制符合本单位实际的专项预案", "配备应急救援设施设备", ["并定期组织演练"]⟩
theorem rule_4ea2c4fcaf04_8 (x : Record) :
    review check_4ea2c4fcaf04_8 x = .missing ↔ gap check_4ea2c4fcaf04_8 x :=
  missing_iff check_4ea2c4fcaf04_8 x
example : tests check_4ea2c4fcaf04_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第三十条（节选）　电力、供水部门应当建立用电、用水重点保障单位名录，保障应急抢险、通信、医院等单位的用电、用水需求。
并列两项任务
-/
def check_4ea2c4fcaf04_30 : Rule := ⟨"电力、供水部门", "建立用电、用水重点保障单位名录", "保障应急抢险、通信、医院等单位的用电、用水需求", []⟩
theorem rule_4ea2c4fcaf04_30 (x : Record) :
    review check_4ea2c4fcaf04_30 x = .missing ↔ gap check_4ea2c4fcaf04_30 x :=
  missing_iff check_4ea2c4fcaf04_30 x
example : tests check_4ea2c4fcaf04_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第四条（节选）　市、县级人民政府水行政、公安、自然资源、生态环境、交通运输、农业农村等部门和海事管理机构应当建立采砂、运砂管理的执法协作机制，查处河道采砂违法违规行为。
并列两项任务
-/
def check_bb723ed03acb_4 : Rule := ⟨"市、县级人民政府水行政、公安、自然资源、生态环境、交通运输、农业农村等部门和海事管理机构", "建立采砂、运砂管理的执法协作机制", "查处河道采砂违法违规行为", []⟩
theorem rule_bb723ed03acb_4 (x : Record) :
    review check_bb723ed03acb_4 x = .missing ↔ gap check_bb723ed03acb_4 x :=
  missing_iff check_bb723ed03acb_4 x
example : tests check_bb723ed03acb_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第二十五条（节选）　市、县级人民政府应当鼓励、支持海绵城市建设的科技研究和创新，推广先进技术、工艺、设备和材料，发展海绵城市建设相关产业。
并列三项任务
-/
def check_28e0f18d3994_25 : Rule := ⟨"市、县级人民政府", "鼓励、支持海绵城市建设的科技研究和创新", "推广先进技术、工艺、设备和材料", ["发展海绵城市建设相关产业"]⟩
theorem rule_28e0f18d3994_25 (x : Record) :
    review check_28e0f18d3994_25 x = .missing ↔ gap check_28e0f18d3994_25 x :=
  missing_iff check_28e0f18d3994_25 x
example : tests check_28e0f18d3994_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第十七条（节选）　市、县级人民政府应当加强红色资源保护资金保障，统筹利用好上级专项补助资金、本级财政预算安排资金、社会捐赠资金和其他依法筹集的资金。
并列两项任务
-/
def check_dc5c40e35aa3_17 : Rule := ⟨"市、县级人民政府", "加强红色资源保护资金保障", "统筹利用好上级专项补助资金、本级财政预算安排资金、社会捐赠资金和其他依法筹集的资金", []⟩
theorem rule_dc5c40e35aa3_17 (x : Record) :
    review check_dc5c40e35aa3_17 x = .missing ↔ gap check_dc5c40e35aa3_17 x :=
  missing_iff check_dc5c40e35aa3_17 x
example : tests check_dc5c40e35aa3_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第六条（节选）　教育行政部门应当加强政策保障力度，指导学校按照规定统筹公用经费、专项经费的使用，保障校园足球经费。
并列三项任务
-/
def check_3a98f472df22_6 : Rule := ⟨"教育行政部门", "加强政策保障力度", "指导学校按照规定统筹公用经费、专项经费的使用", ["保障校园足球经费"]⟩
theorem rule_3a98f472df22_6 (x : Record) :
    review check_3a98f472df22_6 x = .missing ↔ gap check_3a98f472df22_6 x :=
  missing_iff check_3a98f472df22_6 x
example : tests check_3a98f472df22_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第二十七条（节选）　市人民政府体育、教育行政部门应当建立统一规范的青少年足球赛事注册平台，制定注册办法，明确参赛资格、年龄组别和竞赛办法。
并列三项任务
-/
def check_3a98f472df22_27 : Rule := ⟨"市人民政府体育、教育行政部门", "建立统一规范的青少年足球赛事注册平台", "制定注册办法", ["明确参赛资格、年龄组别和竞赛办法"]⟩
theorem rule_3a98f472df22_27 (x : Record) :
    review check_3a98f472df22_27 x = .missing ↔ gap check_3a98f472df22_27 x :=
  missing_iff check_3a98f472df22_27 x
example : tests check_3a98f472df22_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第三十三条（节选）　住房城乡建设、体育行政部门应当加强与发展改革、生态环境、自然资源、文化广电旅游、水务、城市管理等部门的沟通协调，探索创新足球场地建设项目审批工作机制，优化审批流程。
并列三项任务
-/
def check_3a98f472df22_33 : Rule := ⟨"住房城乡建设、体育行政部门", "加强与发展改革、生态环境、自然资源、文化广电旅游、水务、城市管理等部门的沟通协调", "探索创新足球场地建设项目审批工作机制", ["优化审批流程"]⟩
theorem rule_3a98f472df22_33 (x : Record) :
    review check_3a98f472df22_33 x = .missing ↔ gap check_3a98f472df22_33 x :=
  missing_iff check_3a98f472df22_33 x
example : tests check_3a98f472df22_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第三十九条（节选）　各级人民政府以及相关行政部门、足球协会应当开展青少年足球赛事的招商推广，吸引企业、社会组织以及社会各界人士开展青少年足球赛事赞助、广告投放、直播带货等商务合作。
并列两项任务
-/
def check_3a98f472df22_39 : Rule := ⟨"各级人民政府以及相关行政部门、足球协会", "开展青少年足球赛事的招商推广", "吸引企业、社会组织以及社会各界人士开展青少年足球赛事赞助、广告投放、直播带货等商务合作", []⟩
theorem rule_3a98f472df22_39 (x : Record) :
    review check_3a98f472df22_39 x = .missing ↔ gap check_3a98f472df22_39 x :=
  missing_iff check_3a98f472df22_39 x
example : tests check_3a98f472df22_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
