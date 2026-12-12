import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第十条（节选）　市、区县人民政府应当组织旅游主管部门和其他有关部门对旅游资源进行普查、评估、登记，建立旅游资源信息库，协调旅游资源保护和开发利用。
并列三项任务
-/
def check_3511dabcf897_10 : Rule := ⟨"市、区县人民政府", "组织旅游主管部门和其他有关部门对旅游资源进行普查、评估、登记", "建立旅游资源信息库", ["协调旅游资源保护和开发利用"]⟩
theorem rule_3511dabcf897_10 (x : Record) :
    review check_3511dabcf897_10 x = .missing ↔ gap check_3511dabcf897_10 x :=
  missing_iff check_3511dabcf897_10 x
example : tests check_3511dabcf897_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第十八条（节选）　市、区县人民政府应当制定扶持政策，鼓励旅游商品创意研发，培育体现张家界特色的旅游商品品牌，促进旅游商品的保护、研发、生产和销售。
并列四项任务
-/
def check_3511dabcf897_18 : Rule := ⟨"市、区县人民政府", "制定扶持政策", "鼓励旅游商品创意研发", ["培育体现张家界特色的旅游商品品牌", "促进旅游商品的保护、研发、生产和销售"]⟩
theorem rule_3511dabcf897_18 (x : Record) :
    review check_3511dabcf897_18 x = .missing ↔ gap check_3511dabcf897_18 x :=
  missing_iff check_3511dabcf897_18 x
example : tests check_3511dabcf897_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第三十六条（节选）　市、区县人民政府应当统筹休闲度假需求，增加城镇绿地、公园、休闲广场等公共空间供给，建设生态绿道和主题公园，拓展城镇休闲旅游空间。
并列四项任务
-/
def check_3511dabcf897_36 : Rule := ⟨"市、区县人民政府", "统筹休闲度假需求", "增加城镇绿地、公园、休闲广场等公共空间供给", ["建设生态绿道和主题公园", "拓展城镇休闲旅游空间"]⟩
theorem rule_3511dabcf897_36 (x : Record) :
    review check_3511dabcf897_36 x = .missing ↔ gap check_3511dabcf897_36 x :=
  missing_iff check_3511dabcf897_36 x
example : tests check_3511dabcf897_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第四十三条（节选）　旅游主管部门应当制定、推广旅游讲解服务规范，指导景区经营者加强对讲解员的教育培训和规范管理。
并列两项任务
-/
def check_3511dabcf897_43 : Rule := ⟨"旅游主管部门", "制定、推广旅游讲解服务规范", "指导景区经营者加强对讲解员的教育培训和规范管理", []⟩
theorem rule_3511dabcf897_43 (x : Record) :
    review check_3511dabcf897_43 x = .missing ↔ gap check_3511dabcf897_43 x :=
  missing_iff check_3511dabcf897_43 x
example : tests check_3511dabcf897_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第四十五条（节选）　市、区县人民政府应当加强对各类旅游新业态的引导，明确主管部门进行指导和监督管理，保障旅游安全。
并列三项任务
-/
def check_3511dabcf897_45 : Rule := ⟨"市、区县人民政府", "加强对各类旅游新业态的引导", "明确主管部门进行指导和监督管理", ["保障旅游安全"]⟩
theorem rule_3511dabcf897_45 (x : Record) :
    review check_3511dabcf897_45 x = .missing ↔ gap check_3511dabcf897_45 x :=
  missing_iff check_3511dabcf897_45 x
example : tests check_3511dabcf897_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第二十六条（节选）　各级人民政府、街道办事处、村（居）民委员会和有关部门应当组织开展扬尘污染防治的宣传教育，普及扬尘污染防治的法律法规和科学知识，提高公众参与扬尘污染防治的意识。
并列三项任务
-/
def check_9cc4ad6b4b80_26 : Rule := ⟨"各级人民政府、街道办事处、村（居）民委员会和有关部门", "组织开展扬尘污染防治的宣传教育", "普及扬尘污染防治的法律法规和科学知识", ["提高公众参与扬尘污染防治的意识"]⟩
theorem rule_9cc4ad6b4b80_26 (x : Record) :
    review check_9cc4ad6b4b80_26 x = .missing ↔ gap check_9cc4ad6b4b80_26 x :=
  missing_iff check_9cc4ad6b4b80_26 x
example : tests check_9cc4ad6b4b80_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第三十二条（节选）　市、县（区）人民政府应当建立健全道德模范、身边好人、优秀志愿者等先进人物的奖励制度，完善相关人员权益保障的政策、措施和条件。
并列两项任务
-/
def check_6ec67b33b8f9_32 : Rule := ⟨"市、县（区）人民政府", "建立健全道德模范、身边好人、优秀志愿者等先进人物的奖励制度", "完善相关人员权益保障的政策、措施和条件", []⟩
theorem rule_6ec67b33b8f9_32 (x : Record) :
    review check_6ec67b33b8f9_32 x = .missing ↔ gap check_6ec67b33b8f9_32 x :=
  missing_iff check_6ec67b33b8f9_32 x
example : tests check_6ec67b33b8f9_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第三十六条（节选）　市、县（区）人民政府应当建立不文明行为举报、投诉、查处制度，设立投诉举报平台。
并列两项任务
-/
def check_6ec67b33b8f9_36 : Rule := ⟨"市、县（区）人民政府", "建立不文明行为举报、投诉、查处制度", "设立投诉举报平台", []⟩
theorem rule_6ec67b33b8f9_36 (x : Record) :
    review check_6ec67b33b8f9_36 x = .missing ↔ gap check_6ec67b33b8f9_36 x :=
  missing_iff check_6ec67b33b8f9_36 x
example : tests check_6ec67b33b8f9_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文节选
第二条（节选）　市、县（区）人民政府应当建立健全由文化旅游、市场监管、发展改革、公安、交通运输、税务、网信、通信管理等行业主管部门组成的旅游市场秩序综合监管体系，加强对旅游新业态和在线旅游经营活动的监测监管。
并列两项任务
-/
def check_a99f6600d799_2 : Rule := ⟨"市、县（区）人民政府", "建立健全由文化旅游、市场监管、发展改革、公安、交通运输、税务、网信、通信管理等行业主管部门组成的旅游市场秩序综合监管体系", "加强对旅游新业态和在线旅游经营活动的监测监管", []⟩
theorem rule_a99f6600d799_2 (x : Record) :
    review check_a99f6600d799_2 x = .missing ↔ gap check_a99f6600d799_2 x :=
  missing_iff check_a99f6600d799_2 x
example : tests check_a99f6600d799_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第四条（节选）　市、县（区）人民政府应当建立景区无障碍环境建设联席会议制度，统筹协调、指导、督促有关部门和单位做好景区无障碍环境建设工作。
并列两项任务
-/
def check_50eba88030dc_4 : Rule := ⟨"市、县（区）人民政府", "建立景区无障碍环境建设联席会议制度", "统筹协调、指导、督促有关部门和单位做好景区无障碍环境建设工作", []⟩
theorem rule_50eba88030dc_4 (x : Record) :
    review check_50eba88030dc_4 x = .missing ↔ gap check_50eba88030dc_4 x :=
  missing_iff check_50eba88030dc_4 x
example : tests check_50eba88030dc_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第十三条（节选）　市、县（区）人民政府应当制定和实施健康促进与教育规划,加强健康促进与教育的机构和人才队伍建设，建立健全健康促进与教育工作网络。
并列两项任务
-/
def check_ee65727510aa_13 : Rule := ⟨"市、县（区）人民政府", "制定和实施健康促进与教育规划,加强健康促进与教育的机构和人才队伍建设", "建立健全健康促进与教育工作网络", []⟩
theorem rule_ee65727510aa_13 (x : Record) :
    review check_ee65727510aa_13 x = .missing ↔ gap check_ee65727510aa_13 x :=
  missing_iff check_ee65727510aa_13 x
example : tests check_ee65727510aa_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第十九条（节选）　市、县（区）人民政府应当加强环境卫生综合整治和相关基础设施建设，建立健全环境卫生管理制度，组织开展环境卫生治理活动，提高城乡环境卫生整体水平。
并列四项任务
-/
def check_ee65727510aa_19 : Rule := ⟨"市、县（区）人民政府", "加强环境卫生综合整治和相关基础设施建设", "建立健全环境卫生管理制度", ["组织开展环境卫生治理活动", "提高城乡环境卫生整体水平"]⟩
theorem rule_ee65727510aa_19 (x : Record) :
    review check_ee65727510aa_19 x = .missing ↔ gap check_ee65727510aa_19 x :=
  missing_iff check_ee65727510aa_19 x
example : tests check_ee65727510aa_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第二十一条（节选）　生态环境、住房城乡建设等部门应当加强城乡生活污水处理设施建设，推进农村因地制宜建立污水处理系统，提高污水处理能力。
并列三项任务
-/
def check_ee65727510aa_21 : Rule := ⟨"生态环境、住房城乡建设等部门", "加强城乡生活污水处理设施建设", "推进农村因地制宜建立污水处理系统", ["提高污水处理能力"]⟩
theorem rule_ee65727510aa_21 (x : Record) :
    review check_ee65727510aa_21 x = .missing ↔ gap check_ee65727510aa_21 x :=
  missing_iff check_ee65727510aa_21 x
example : tests check_ee65727510aa_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第二十三条（节选）　市、县（区）人民政府应当制定和实施农村厕所改造规划和年度工作计划，明确相关部门职责，推进农村卫生厕所建设和改造。
并列三项任务
-/
def check_ee65727510aa_23 : Rule := ⟨"市、县（区）人民政府", "制定和实施农村厕所改造规划和年度工作计划", "明确相关部门职责", ["推进农村卫生厕所建设和改造"]⟩
theorem rule_ee65727510aa_23 (x : Record) :
    review check_ee65727510aa_23 x = .missing ↔ gap check_ee65727510aa_23 x :=
  missing_iff check_ee65727510aa_23 x
example : tests check_ee65727510aa_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第二十四条（节选）　生态环境、农业农村等部门应当加强土壤和农业面源污染防治的监督管理，指导农业生产经营者规范施用肥料、农药；
并列两项任务
-/
def check_ee65727510aa_24 : Rule := ⟨"生态环境、农业农村等部门", "加强土壤和农业面源污染防治的监督管理", "指导农业生产经营者规范施用肥料、农药", []⟩
theorem rule_ee65727510aa_24 (x : Record) :
    review check_ee65727510aa_24 x = .missing ↔ gap check_ee65727510aa_24 x :=
  missing_iff check_ee65727510aa_24 x
example : tests check_ee65727510aa_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第三十七条（节选）　市、县（区）人民政府应当制定卫生创建规划，组织开展卫生城市、卫生镇街、卫生村居等创建工作。
并列两项任务
-/
def check_ee65727510aa_37 : Rule := ⟨"市、县（区）人民政府", "制定卫生创建规划", "组织开展卫生城市、卫生镇街、卫生村居等创建工作", []⟩
theorem rule_ee65727510aa_37 (x : Record) :
    review check_ee65727510aa_37 x = .missing ↔ gap check_ee65727510aa_37 x :=
  missing_iff check_ee65727510aa_37 x
example : tests check_ee65727510aa_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文节选
第六条（节选）　机关、团体、企事业单位和其他组织应当采取有效措施，加强对生活垃圾源头减量和分类管理的宣传。
并列两项任务
-/
def check_c0c05191171b_6 : Rule := ⟨"机关、团体、企事业单位和其他组织", "采取有效措施", "加强对生活垃圾源头减量和分类管理的宣传", []⟩
theorem rule_c0c05191171b_6 (x : Record) :
    review check_c0c05191171b_6 x = .missing ↔ gap check_c0c05191171b_6 x :=
  missing_iff check_c0c05191171b_6 x
example : tests check_c0c05191171b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
