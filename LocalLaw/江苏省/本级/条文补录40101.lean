import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第六十三条（节选）　对于经国家筛选发布的中医治疗优势病种，实施按照病种付费，合理确定付费标准，中医医院、中西医结合医院实行与同级综合医院相同的病种医保支付标准。
公共服务、行业职责与地方适用事项
-/
-- 仅核对国家筛选发布的优势病种医保支付标准的参照医院。第一项取「中医医院」这类主体或条件，第二项取「同级综合医院」这类对应事项。
def listedPair_ce5961234a58_63 (scope item : String) : Bool :=
  (["中医医院", "中西医结合医院"] : List String).contains scope && (["同级综合医院"] : List String).contains item
theorem rule_ce5961234a58_63 (s i : String) :
    listedPair_ce5961234a58_63 s i = true ↔ s ∈ (["中医医院", "中西医结合医院"] : List String) ∧ i ∈ (["同级综合医院"] : List String) := by
  simp only [listedPair_ce5961234a58_63, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ce5961234a58_63 "中医医院" "同级综合医院" = true := by decide
example : listedPair_ce5961234a58_63 "中西医结合医院" "同级综合医院" = true := by decide
example : listedPair_ce5961234a58_63 "中医医院" "未列事项" = false := by decide
example : listedPair_ce5961234a58_63 "未列对象" "同级综合医院" = false := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第三十四条（节选）　国防教育的工作成绩，应当作为创建双拥模范城（县）的考核内容。
公共服务、行业职责与地方适用事项
-/
-- 创建考核应纳入的内容与对应荣誉。第一项取「国防教育的工作成绩」这类主体或条件，第二项取「双拥模范城（县）」这类对应事项。
def listedPair_3954124550da_34 (scope item : String) : Bool :=
  (["国防教育的工作成绩"] : List String).contains scope && (["双拥模范城（县）"] : List String).contains item
theorem rule_3954124550da_34 (s i : String) :
    listedPair_3954124550da_34 s i = true ↔ s ∈ (["国防教育的工作成绩"] : List String) ∧ i ∈ (["双拥模范城（县）"] : List String) := by
  simp only [listedPair_3954124550da_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3954124550da_34 "国防教育的工作成绩" "双拥模范城（县）" = true := by decide
example : listedPair_3954124550da_34 "国防教育的工作成绩" "双拥模范城（县）" = true := by decide
example : listedPair_3954124550da_34 "国防教育的工作成绩" "未列事项" = false := by decide
example : listedPair_3954124550da_34 "未列对象" "双拥模范城（县）" = false := by decide

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第十一条（节选）　围产期保健主要内容包括：优生优育指导、孕前保健、孕期保健、分娩期保健、产褥期保健、产后康复以及影响妇女健康的主要疾病预防与干预。
公共服务、行业职责与地方适用事项
-/
-- 保健主要内容中的指导与阶段。第一项取「围产期保健」这类主体或条件，第二项取「优生优育指导」这类对应事项。
def listedPair_74545fd0383b_11 (scope item : String) : Bool :=
  (["围产期保健"] : List String).contains scope && (["优生优育指导", "孕前保健", "孕期保健", "分娩期保健", "产褥期保健", "产后康复"] : List String).contains item
theorem rule_74545fd0383b_11 (s i : String) :
    listedPair_74545fd0383b_11 s i = true ↔ s ∈ (["围产期保健"] : List String) ∧ i ∈ (["优生优育指导", "孕前保健", "孕期保健", "分娩期保健", "产褥期保健", "产后康复"] : List String) := by
  simp only [listedPair_74545fd0383b_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_74545fd0383b_11 "围产期保健" "优生优育指导" = true := by decide
example : listedPair_74545fd0383b_11 "围产期保健" "产后康复" = true := by decide
example : listedPair_74545fd0383b_11 "围产期保健" "未列事项" = false := by decide
example : listedPair_74545fd0383b_11 "未列对象" "产后康复" = false := by decide

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第三十五条（节选）　支持苏台两地红十字组织在灾难救助、两岸同胞寻亲、造血干细胞捐献等方面开展交流合作。
公共服务、行业职责与地方适用事项
-/
-- 支持交流合作的事项，不涉及待遇。第一项取「苏台两地红十字组织」这类主体或条件，第二项取「灾难救助」这类对应事项。
def listedPair_d012392b9e7c_35 (scope item : String) : Bool :=
  (["苏台两地红十字组织"] : List String).contains scope && (["灾难救助", "两岸同胞寻亲", "造血干细胞捐献"] : List String).contains item
theorem rule_d012392b9e7c_35 (s i : String) :
    listedPair_d012392b9e7c_35 s i = true ↔ s ∈ (["苏台两地红十字组织"] : List String) ∧ i ∈ (["灾难救助", "两岸同胞寻亲", "造血干细胞捐献"] : List String) := by
  simp only [listedPair_d012392b9e7c_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d012392b9e7c_35 "苏台两地红十字组织" "灾难救助" = true := by decide
example : listedPair_d012392b9e7c_35 "苏台两地红十字组织" "造血干细胞捐献" = true := by decide
example : listedPair_d012392b9e7c_35 "苏台两地红十字组织" "未列事项" = false := by decide
example : listedPair_d012392b9e7c_35 "未列对象" "造血干细胞捐献" = false := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第四十一条（节选）　设区的市、县（市）人民政府确定的部门对运输企业、非道路移动机械的使用单位使用不符合有关标准的燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂等行为开展监督检查。
公共服务、行业职责与地方适用事项
-/
-- 地方政府确定的部门监督上述主体使用不达标产品的行为。第一项取「运输企业」这类主体或条件，第二项取「燃料」这类对应事项。
def listedPair_8efdf5b0b9d4_41 (scope item : String) : Bool :=
  (["运输企业", "非道路移动机械的使用单位"] : List String).contains scope && (["燃料", "发动机油", "氮氧化物还原剂", "燃料和润滑油添加剂"] : List String).contains item
theorem rule_8efdf5b0b9d4_41 (s i : String) :
    listedPair_8efdf5b0b9d4_41 s i = true ↔ s ∈ (["运输企业", "非道路移动机械的使用单位"] : List String) ∧ i ∈ (["燃料", "发动机油", "氮氧化物还原剂", "燃料和润滑油添加剂"] : List String) := by
  simp only [listedPair_8efdf5b0b9d4_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8efdf5b0b9d4_41 "运输企业" "燃料" = true := by decide
example : listedPair_8efdf5b0b9d4_41 "非道路移动机械的使用单位" "燃料和润滑油添加剂" = true := by decide
example : listedPair_8efdf5b0b9d4_41 "运输企业" "未列事项" = false := by decide
example : listedPair_8efdf5b0b9d4_41 "未列对象" "燃料和润滑油添加剂" = false := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第七条（节选）　林业经营者、管理者是林业有害生物防治的直接责任人，在政府支持引导下，对其所有或者经营管理的林业植物及其产品做好林业有害生物防治。
公共服务、行业职责与地方适用事项
-/
-- 限其所有或经营管理的对象与防治直接责任人。第一项取「林业经营者」这类主体或条件，第二项取「林业植物」这类对应事项。
def listedPair_e69e766c658f_7 (scope item : String) : Bool :=
  (["林业经营者", "管理者"] : List String).contains scope && (["林业植物", "产品"] : List String).contains item
theorem rule_e69e766c658f_7 (s i : String) :
    listedPair_e69e766c658f_7 s i = true ↔ s ∈ (["林业经营者", "管理者"] : List String) ∧ i ∈ (["林业植物", "产品"] : List String) := by
  simp only [listedPair_e69e766c658f_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e69e766c658f_7 "林业经营者" "林业植物" = true := by decide
example : listedPair_e69e766c658f_7 "管理者" "产品" = true := by decide
example : listedPair_e69e766c658f_7 "林业经营者" "未列事项" = false := by decide
example : listedPair_e69e766c658f_7 "未列对象" "产品" = false := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第五十二条（节选）　鼓励和支持生物防治技术的研发、引进、推广和使用，加大对生物防治的扶持力度。
公共服务、行业职责与地方适用事项
-/
-- 鼓励支持的政策环节。第一项取「生物防治技术」这类主体或条件，第二项取「研发」这类对应事项。
def listedPair_e69e766c658f_52 (scope item : String) : Bool :=
  (["生物防治技术"] : List String).contains scope && (["研发", "引进", "推广", "使用"] : List String).contains item
theorem rule_e69e766c658f_52 (s i : String) :
    listedPair_e69e766c658f_52 s i = true ↔ s ∈ (["生物防治技术"] : List String) ∧ i ∈ (["研发", "引进", "推广", "使用"] : List String) := by
  simp only [listedPair_e69e766c658f_52, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e69e766c658f_52 "生物防治技术" "研发" = true := by decide
example : listedPair_e69e766c658f_52 "生物防治技术" "使用" = true := by decide
example : listedPair_e69e766c658f_52 "生物防治技术" "未列事项" = false := by decide
example : listedPair_e69e766c658f_52 "未列对象" "使用" = false := by decide

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第二十四条（节选）　卫生健康（疾病预防控制）部门对集中式供水单位、二次供水设施管理单位开展卫生监督，应当检查水质净化、水处理设施设备运转、消毒等情况，查阅卫生许可、水质自检、从业人员健康检查和培训等资料，按照规定抽检出厂水、二次供水、末梢水水质状况。
公共服务、行业职责与地方适用事项
-/
-- 卫生监督中须查阅的资料。第一项取「集中式供水单位」这类主体或条件，第二项取「卫生许可」这类对应事项。
def listedPair_9ee561c83228_24 (scope item : String) : Bool :=
  (["集中式供水单位", "二次供水设施管理单位"] : List String).contains scope && (["卫生许可", "水质自检", "从业人员健康检查和培训"] : List String).contains item
theorem rule_9ee561c83228_24 (s i : String) :
    listedPair_9ee561c83228_24 s i = true ↔ s ∈ (["集中式供水单位", "二次供水设施管理单位"] : List String) ∧ i ∈ (["卫生许可", "水质自检", "从业人员健康检查和培训"] : List String) := by
  simp only [listedPair_9ee561c83228_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9ee561c83228_24 "集中式供水单位" "卫生许可" = true := by decide
example : listedPair_9ee561c83228_24 "二次供水设施管理单位" "从业人员健康检查和培训" = true := by decide
example : listedPair_9ee561c83228_24 "集中式供水单位" "未列事项" = false := by decide
example : listedPair_9ee561c83228_24 "未列对象" "从业人员健康检查和培训" = false := by decide

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第三十四条（节选）　本省建立省、市、县三级并向乡镇延伸的职业病防治技术支撑体系，加强基础设施、人才队伍和学科建设，提升职业病监测评估、工程防护、诊断救治和康复等技术支撑能力。
公共服务、行业职责与地方适用事项
-/
-- 体系覆盖的三级，乡镇作为延伸另列。第一项取「省」这类主体或条件，第二项取「职业病防治技术支撑体系」这类对应事项。
def listedPair_c8722aaca1a0_34 (scope item : String) : Bool :=
  (["省", "市", "县"] : List String).contains scope && (["职业病防治技术支撑体系"] : List String).contains item
theorem rule_c8722aaca1a0_34 (s i : String) :
    listedPair_c8722aaca1a0_34 s i = true ↔ s ∈ (["省", "市", "县"] : List String) ∧ i ∈ (["职业病防治技术支撑体系"] : List String) := by
  simp only [listedPair_c8722aaca1a0_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c8722aaca1a0_34 "省" "职业病防治技术支撑体系" = true := by decide
example : listedPair_c8722aaca1a0_34 "县" "职业病防治技术支撑体系" = true := by decide
example : listedPair_c8722aaca1a0_34 "省" "未列事项" = false := by decide
example : listedPair_c8722aaca1a0_34 "未列对象" "职业病防治技术支撑体系" = false := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第四十一条（节选）　本条例第十五条第二款、第二十条第二款第四项、第二十一条、第二十三条、第二十五条、第二十六条第一项至第五项的规定，适用于快递业务。
公共服务、行业职责与地方适用事项
-/
-- 逐项核对适用于快递业务的条款。第一项取「第十五条第二款」这类主体或条件，第二项取「快递业务」这类对应事项。
def listedPair_9bfbcb0f3f29_41 (scope item : String) : Bool :=
  (["第十五条第二款", "第二十条第二款第四项", "第二十一条", "第二十三条", "第二十五条", "第二十六条第一项至第五项"] : List String).contains scope && (["快递业务"] : List String).contains item
theorem rule_9bfbcb0f3f29_41 (s i : String) :
    listedPair_9bfbcb0f3f29_41 s i = true ↔ s ∈ (["第十五条第二款", "第二十条第二款第四项", "第二十一条", "第二十三条", "第二十五条", "第二十六条第一项至第五项"] : List String) ∧ i ∈ (["快递业务"] : List String) := by
  simp only [listedPair_9bfbcb0f3f29_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9bfbcb0f3f29_41 "第十五条第二款" "快递业务" = true := by decide
example : listedPair_9bfbcb0f3f29_41 "第二十六条第一项至第五项" "快递业务" = true := by decide
example : listedPair_9bfbcb0f3f29_41 "第十五条第二款" "未列事项" = false := by decide
example : listedPair_9bfbcb0f3f29_41 "未列对象" "快递业务" = false := by decide

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第三条（节选）　野生动物保护坚持人与自然和谐发展、保持生物多样性和维护自然生态平衡的原则，实行加强资源保护、积极人工繁育、鼓励科学研究和合理开发利用的方针。
公共服务、行业职责与地方适用事项
-/
-- 应坚持的基本原则。第一项取「野生动物保护」这类主体或条件，第二项取「人与自然和谐发展」这类对应事项。
def listedPair_cb938474e9d3_3 (scope item : String) : Bool :=
  (["野生动物保护"] : List String).contains scope && (["人与自然和谐发展", "保持生物多样性", "维护自然生态平衡"] : List String).contains item
theorem rule_cb938474e9d3_3 (s i : String) :
    listedPair_cb938474e9d3_3 s i = true ↔ s ∈ (["野生动物保护"] : List String) ∧ i ∈ (["人与自然和谐发展", "保持生物多样性", "维护自然生态平衡"] : List String) := by
  simp only [listedPair_cb938474e9d3_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb938474e9d3_3 "野生动物保护" "人与自然和谐发展" = true := by decide
example : listedPair_cb938474e9d3_3 "野生动物保护" "维护自然生态平衡" = true := by decide
example : listedPair_cb938474e9d3_3 "野生动物保护" "未列事项" = false := by decide
example : listedPair_cb938474e9d3_3 "未列对象" "维护自然生态平衡" = false := by decide

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第四十一条（节选）　本省依托大数据资源平台建立安全、规范的预防未成年人犯罪信息管理系统，对预防未成年人犯罪相关信息依法实现数据共享、分析、研判与应用。
公共服务、行业职责与地方适用事项
-/
-- 平台依法进行的信息处理事项。第一项取「预防未成年人犯罪相关信息」这类主体或条件，第二项取「共享」这类对应事项。
def listedPair_e484e80ff537_41 (scope item : String) : Bool :=
  (["预防未成年人犯罪相关信息"] : List String).contains scope && (["共享", "分析", "研判", "应用"] : List String).contains item
theorem rule_e484e80ff537_41 (s i : String) :
    listedPair_e484e80ff537_41 s i = true ↔ s ∈ (["预防未成年人犯罪相关信息"] : List String) ∧ i ∈ (["共享", "分析", "研判", "应用"] : List String) := by
  simp only [listedPair_e484e80ff537_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e484e80ff537_41 "预防未成年人犯罪相关信息" "共享" = true := by decide
example : listedPair_e484e80ff537_41 "预防未成年人犯罪相关信息" "应用" = true := by decide
example : listedPair_e484e80ff537_41 "预防未成年人犯罪相关信息" "未列事项" = false := by decide
example : listedPair_e484e80ff537_41 "未列对象" "应用" = false := by decide

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第十二条（节选）　高速公路消防救援队作为消防力量体系的重要组成部分，参加高速公路火灾扑救与应急救援工作，根据需要参与防火巡查、消防安全宣传教育以及应急救援相关的其他工作。
公共服务、行业职责与地方适用事项
-/
-- 仅限参加高速公路相关工作的职责。第一项取「高速公路消防救援队」这类主体或条件，第二项取「火灾扑救」这类对应事项。
def listedPair_aef4f1b806b2_12 (scope item : String) : Bool :=
  (["高速公路消防救援队"] : List String).contains scope && (["火灾扑救", "应急救援"] : List String).contains item
theorem rule_aef4f1b806b2_12 (s i : String) :
    listedPair_aef4f1b806b2_12 s i = true ↔ s ∈ (["高速公路消防救援队"] : List String) ∧ i ∈ (["火灾扑救", "应急救援"] : List String) := by
  simp only [listedPair_aef4f1b806b2_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_aef4f1b806b2_12 "高速公路消防救援队" "火灾扑救" = true := by decide
example : listedPair_aef4f1b806b2_12 "高速公路消防救援队" "应急救援" = true := by decide
example : listedPair_aef4f1b806b2_12 "高速公路消防救援队" "未列事项" = false := by decide
example : listedPair_aef4f1b806b2_12 "未列对象" "应急救援" = false := by decide

end LocalLaw.Supplement
