import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第二十二条（节选）　市、区文物主管部门应当加强对文物保护单位和其他不可移动文物的普查、登记、建档及管理，编制文物保护单位的保护规划。
并列两项任务
-/
def check_6327cbbf263b_22 : Rule := ⟨"市、区文物主管部门", "加强对文物保护单位和其他不可移动文物的普查、登记、建档及管理", "编制文物保护单位的保护规划", []⟩
theorem rule_6327cbbf263b_22 (x : Record) :
    review check_6327cbbf263b_22 x = .missing ↔ gap check_6327cbbf263b_22 x :=
  missing_iff check_6327cbbf263b_22 x
example : tests check_6327cbbf263b_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当调整优化实验区内产业结构，发展与保护区保护方向不相冲突的种植业、养殖业、加工业等生产经营活动，推广农业标准化。
并列三项任务
-/
def check_6c24c17b7428_31 : Rule := ⟨"市、县（市、区）人民政府", "调整优化实验区内产业结构", "发展与保护区保护方向不相冲突的种植业、养殖业、加工业等生产经营活动", ["推广农业标准化"]⟩
theorem rule_6c24c17b7428_31 (x : Record) :
    review check_6c24c17b7428_31 x = .missing ↔ gap check_6c24c17b7428_31 x :=
  missing_iff check_6c24c17b7428_31 x
example : tests check_6c24c17b7428_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文节选
第二条（节选）　市、县（市、区）人民政府应当加强对住宅物业监督管理工作的组织和领导，建立物业管理矛盾纠纷调解机制，完善物业管理保障机制。
并列三项任务
-/
def check_a526aa6d5d14_2 : Rule := ⟨"市、县（市、区）人民政府", "加强对住宅物业监督管理工作的组织和领导", "建立物业管理矛盾纠纷调解机制", ["完善物业管理保障机制"]⟩
theorem rule_a526aa6d5d14_2 (x : Record) :
    review check_a526aa6d5d14_2 x = .missing ↔ gap check_a526aa6d5d14_2 x :=
  missing_iff check_a526aa6d5d14_2 x
example : tests check_a526aa6d5d14_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立地下管线安全运行监测系统，加强对重点区域、重点部位地下管线的监测，建立风险监测、分析预警、联动处置机制，组织开展地下管线安全检查和专项整治。
并列四项任务
-/
def check_3e4fb5724ef6_20 : Rule := ⟨"市、县（市、区）人民政府", "建立地下管线安全运行监测系统", "加强对重点区域、重点部位地下管线的监测", ["建立风险监测、分析预警、联动处置机制", "组织开展地下管线安全检查和专项整治"]⟩
theorem rule_3e4fb5724ef6_20 (x : Record) :
    review check_3e4fb5724ef6_20 x = .missing ↔ gap check_3e4fb5724ef6_20 x :=
  missing_iff check_3e4fb5724ef6_20 x
example : tests check_3e4fb5724ef6_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当组织城市管理和综合执法、住房和城乡建设、自然资源和规划等部门建立地下管线综合管理信息系统和地下管线信息共建共享机制，推进地下管线综合管理信息系统与城建档案管理系统、城市生命线监管系统和智慧城市贯通融合。
并列两项任务
-/
def check_3e4fb5724ef6_25 : Rule := ⟨"市、县（市、区）人民政府", "组织城市管理和综合执法、住房和城乡建设、自然资源和规划等部门建立地下管线综合管理信息系统和地下管线信息共建共享机制", "推进地下管线综合管理信息系统与城建档案管理系统、城市生命线监管系统和智慧城市贯通融合", []⟩
theorem rule_3e4fb5724ef6_25 (x : Record) :
    review check_3e4fb5724ef6_25 x = .missing ↔ gap check_3e4fb5724ef6_25 x :=
  missing_iff check_3e4fb5724ef6_25 x
example : tests check_3e4fb5724ef6_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第二十一条（节选）　市、区人民政府应当建立山体水体修复机制，划定市级生态公益林，实行生态补偿，提升保护山体水体的生态功能。
并列四项任务
-/
def check_0a46cba3cfdc_21 : Rule := ⟨"市、区人民政府", "建立山体水体修复机制", "划定市级生态公益林", ["实行生态补偿", "提升保护山体水体的生态功能"]⟩
theorem rule_0a46cba3cfdc_21 (x : Record) :
    review check_0a46cba3cfdc_21 x = .missing ↔ gap check_0a46cba3cfdc_21 x :=
  missing_iff check_0a46cba3cfdc_21 x
example : tests check_0a46cba3cfdc_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第五条（节选）　各级人民政府和有关部门、单位应当加强扬尘污染防治法律、法规的宣传教育，提高公众的环境保护意识和法治观念。
并列两项任务
-/
def check_0aa6eda68f80_5 : Rule := ⟨"各级人民政府和有关部门、单位", "加强扬尘污染防治法律、法规的宣传教育", "提高公众的环境保护意识和法治观念", []⟩
theorem rule_0aa6eda68f80_5 (x : Record) :
    review check_0aa6eda68f80_5 x = .missing ↔ gap check_0aa6eda68f80_5 x :=
  missing_iff check_0aa6eda68f80_5 x
example : tests check_0aa6eda68f80_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第十条（节选）　市、县（市、区）人民政府应当整合扬尘污染防治工作监督管理信息，建立信息共享机制。
并列两项任务
-/
def check_0aa6eda68f80_10 : Rule := ⟨"市、县（市、区）人民政府", "整合扬尘污染防治工作监督管理信息", "建立信息共享机制", []⟩
theorem rule_0aa6eda68f80_10 (x : Record) :
    review check_0aa6eda68f80_10 x = .missing ↔ gap check_0aa6eda68f80_10 x :=
  missing_iff check_0aa6eda68f80_10 x
example : tests check_0aa6eda68f80_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第十九条（节选）　市、县（市、区）人民政府应当安排见义勇为奖励资金，建立健全道德模范、身边好人、优秀志愿者等先进人物的选树、礼遇、帮扶机制，完善相关人员权益保障的政策、措施。
并列三项任务
-/
def check_b11a3c6d4e53_19 : Rule := ⟨"市、县（市、区）人民政府", "安排见义勇为奖励资金", "建立健全道德模范、身边好人、优秀志愿者等先进人物的选树、礼遇、帮扶机制", ["完善相关人员权益保障的政策、措施"]⟩
theorem rule_b11a3c6d4e53_19 (x : Record) :
    review check_b11a3c6d4e53_19 x = .missing ↔ gap check_b11a3c6d4e53_19 x :=
  missing_iff check_b11a3c6d4e53_19 x
example : tests check_b11a3c6d4e53_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《岳阳市樟树港辣椒保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c
原文节选
第六条（节选）　市、湘阴县农业农村部门应当加强樟树港辣椒种质资源的保护，组织开展种质资源普查、收集、整理、鉴定、登记、保存、利用等工作。
并列两项任务
-/
def check_fffe3d2c5382_6 : Rule := ⟨"市、湘阴县农业农村部门", "加强樟树港辣椒种质资源的保护", "组织开展种质资源普查、收集、整理、鉴定、登记、保存、利用等工作", []⟩
theorem rule_fffe3d2c5382_6 (x : Record) :
    review check_fffe3d2c5382_6 x = .missing ↔ gap check_fffe3d2c5382_6 x :=
  missing_iff check_fffe3d2c5382_6 x
example : tests check_fffe3d2c5382_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《岳阳市樟树港辣椒保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c
原文节选
第九条（节选）　农业农村、市场监督管理、公安等部门应当建立执法协作机制，依法查处侵犯注册商标专用权等违法行为，维护樟树港辣椒市场秩序。
并列三项任务
-/
def check_fffe3d2c5382_9 : Rule := ⟨"农业农村、市场监督管理、公安等部门", "建立执法协作机制", "依法查处侵犯注册商标专用权等违法行为", ["维护樟树港辣椒市场秩序"]⟩
theorem rule_fffe3d2c5382_9 (x : Record) :
    review check_fffe3d2c5382_9 x = .missing ↔ gap check_fffe3d2c5382_9 x :=
  missing_iff check_fffe3d2c5382_9 x
example : tests check_fffe3d2c5382_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《岳阳市樟树港辣椒保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c
原文节选
第十一条（节选）　湘阴县人民政府应当加强樟树港辣椒市场和信息服务体系建设，支持建设樟树港辣椒综合交易中心，完善冷链保鲜、仓储物流、质量检测等配套服务功能；
并列三项任务
-/
def check_fffe3d2c5382_11 : Rule := ⟨"湘阴县人民政府", "加强樟树港辣椒市场和信息服务体系建设", "支持建设樟树港辣椒综合交易中心", ["完善冷链保鲜、仓储物流、质量检测等配套服务功能"]⟩
theorem rule_fffe3d2c5382_11 (x : Record) :
    review check_fffe3d2c5382_11 x = .missing ↔ gap check_fffe3d2c5382_11 x :=
  missing_iff check_fffe3d2c5382_11 x
example : tests check_fffe3d2c5382_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
