import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第三十一条（节选）　市12345热线管理机构应当建立领导干部定期接听热线制度，协调解决热点难点问题。
并列两项任务
-/
def check_59eb8441898c_31 : Rule := ⟨"市12345热线管理机构", "建立领导干部定期接听热线制度", "协调解决热点难点问题", []⟩
theorem rule_59eb8441898c_31 (x : Record) :
    review check_59eb8441898c_31 x = .missing ↔ gap check_59eb8441898c_31 x :=
  missing_iff check_59eb8441898c_31 x
example : tests check_59eb8441898c_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加强中小学劳动教育经费保障，统筹各级财政资金，推动中小学校内劳动教育场所和校外劳动教育实践基地建设。
并列三项任务
-/
def check_5861900f2674_31 : Rule := ⟨"市、县（市、区）人民政府", "加强中小学劳动教育经费保障", "统筹各级财政资金", ["推动中小学校内劳动教育场所和校外劳动教育实践基地建设"]⟩
theorem rule_5861900f2674_31 (x : Record) :
    review check_5861900f2674_31 x = .missing ↔ gap check_5861900f2674_31 x :=
  missing_iff check_5861900f2674_31 x
example : tests check_5861900f2674_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当推动建立政府负责、社会协同、有关部门共同参与的安全管控机制，建立政府、家庭、学校、社会共同参与的中小学劳动教育风险分散机制，建立健全劳动安全保障体系，保障中小学劳动教育正常开展。
并列四项任务
-/
def check_5861900f2674_36 : Rule := ⟨"市、县（市、区）人民政府", "推动建立政府负责、社会协同、有关部门共同参与的安全管控机制", "建立政府、家庭、学校、社会共同参与的中小学劳动教育风险分散机制", ["建立健全劳动安全保障体系", "保障中小学劳动教育正常开展"]⟩
theorem rule_5861900f2674_36 (x : Record) :
    review check_5861900f2674_36 x = .missing ↔ gap check_5861900f2674_36 x :=
  missing_iff check_5861900f2674_36 x
example : tests check_5861900f2674_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强历史文化街区保护专业人才队伍建设，建立健全修缮技艺传承人和工匠的培训、评价机制。
并列两项任务
-/
def check_32044757cabb_28 : Rule := ⟨"市、县（市、区）人民政府", "加强历史文化街区保护专业人才队伍建设", "建立健全修缮技艺传承人和工匠的培训、评价机制", []⟩
theorem rule_32044757cabb_28 (x : Record) :
    review check_32044757cabb_28 x = .missing ↔ gap check_32044757cabb_28 x :=
  missing_iff check_32044757cabb_28 x
example : tests check_32044757cabb_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对反餐饮浪费工作的领导，确定反餐饮浪费目标任务，建立健全反餐饮浪费部门协调联动等工作机制，加强监督管理，统筹推进反餐饮浪费工作。
并列五项任务
-/
def check_c455d5cc0af8_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对反餐饮浪费工作的领导", "确定反餐饮浪费目标任务", ["建立健全反餐饮浪费部门协调联动等工作机制", "加强监督管理", "统筹推进反餐饮浪费工作"]⟩
theorem rule_c455d5cc0af8_4 (x : Record) :
    review check_c455d5cc0af8_4 x = .missing ↔ gap check_c455d5cc0af8_4 x :=
  missing_iff check_c455d5cc0af8_4 x
example : tests check_c455d5cc0af8_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_3ecba978946f_5 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_3ecba978946f_5 (x : Record) :
    review check_3ecba978946f_5 x = .missing ↔ gap check_3ecba978946f_5 x :=
  missing_iff check_3ecba978946f_5 x
example : tests check_3ecba978946f_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第七条（节选）　市、县（市、区）人民政府应当鼓励、推广城市排水与污水处理的新技术、新工艺，支持污泥资源化、减量化、无害化利用。
并列两项任务
-/
def check_9aef9bf942a0_7 : Rule := ⟨"市、县（市、区）人民政府", "鼓励、推广城市排水与污水处理的新技术、新工艺", "支持污泥资源化、减量化、无害化利用", []⟩
theorem rule_9aef9bf942a0_7 (x : Record) :
    review check_9aef9bf942a0_7 x = .missing ↔ gap check_9aef9bf942a0_7 x :=
  missing_iff check_9aef9bf942a0_7 x
example : tests check_9aef9bf942a0_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第十三条（节选）　社区老年人日间照料中心、农村互助幸福院等居家养老服务机构应当建立健全运营管理制度，提高使用效率。
并列两项任务
-/
def check_7b9186209e1a_13 : Rule := ⟨"社区老年人日间照料中心、农村互助幸福院等居家养老服务机构", "建立健全运营管理制度", "提高使用效率", []⟩
theorem rule_7b9186209e1a_13 (x : Record) :
    review check_7b9186209e1a_13 x = .missing ↔ gap check_7b9186209e1a_13 x :=
  missing_iff check_7b9186209e1a_13 x
example : tests check_7b9186209e1a_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第二十三条（节选）　市、县（市、区）民政部门应当建立健全高龄、空巢、独居、残疾、失能、计划生育特殊家庭等特殊困难居家老年人探访关爱服务制度，明确探访关爱服务内容，督促和指导镇人民政府、街道办事处做好关爱服务工作。
并列三项任务
-/
def check_7b9186209e1a_23 : Rule := ⟨"市、县（市、区）民政部门", "建立健全高龄、空巢、独居、残疾、失能、计划生育特殊家庭等特殊困难居家老年人探访关爱服务制度", "明确探访关爱服务内容", ["督促和指导镇人民政府、街道办事处做好关爱服务工作"]⟩
theorem rule_7b9186209e1a_23 (x : Record) :
    review check_7b9186209e1a_23 x = .missing ↔ gap check_7b9186209e1a_23 x :=
  missing_iff check_7b9186209e1a_23 x
example : tests check_7b9186209e1a_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当完善居家养老服务政策和基本公共服务，支持企业事业单位、社会组织等为居家老年人提供多样化养老服务。
并列两项任务
-/
def check_7b9186209e1a_27 : Rule := ⟨"市、县（市、区）人民政府", "完善居家养老服务政策和基本公共服务", "支持企业事业单位、社会组织等为居家老年人提供多样化养老服务", []⟩
theorem rule_7b9186209e1a_27 (x : Record) :
    review check_7b9186209e1a_27 x = .missing ↔ gap check_7b9186209e1a_27 x :=
  missing_iff check_7b9186209e1a_27 x
example : tests check_7b9186209e1a_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第三十五条（节选）　居家养老服务机构应当建立健全培训制度，定期组织工作人员进行职业道德教育和技能培训，提高其职业道德素养和服务能力。
并列三项任务
-/
def check_7b9186209e1a_35 : Rule := ⟨"居家养老服务机构", "建立健全培训制度", "定期组织工作人员进行职业道德教育和技能培训", ["提高其职业道德素养和服务能力"]⟩
theorem rule_7b9186209e1a_35 (x : Record) :
    review check_7b9186209e1a_35 x = .missing ↔ gap check_7b9186209e1a_35 x :=
  missing_iff check_7b9186209e1a_35 x
example : tests check_7b9186209e1a_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当完善养老服务综合监督管理制度，加强事中事后监督管理；
并列两项任务
-/
def check_7b9186209e1a_39 : Rule := ⟨"市、县（市、区）人民政府", "完善养老服务综合监督管理制度", "加强事中事后监督管理", []⟩
theorem rule_7b9186209e1a_39 (x : Record) :
    review check_7b9186209e1a_39 x = .missing ↔ gap check_7b9186209e1a_39 x :=
  missing_iff check_7b9186209e1a_39 x
example : tests check_7b9186209e1a_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第四十条（节选）　市、县（市、区）人民政府应当建立健全养老服务领域分级应急管理机制，强化居家养老的安全和应急保障。
并列两项任务
-/
def check_7b9186209e1a_40 : Rule := ⟨"市、县（市、区）人民政府", "建立健全养老服务领域分级应急管理机制", "强化居家养老的安全和应急保障", []⟩
theorem rule_7b9186209e1a_40 (x : Record) :
    review check_7b9186209e1a_40 x = .missing ↔ gap check_7b9186209e1a_40 x :=
  missing_iff check_7b9186209e1a_40 x
example : tests check_7b9186209e1a_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第五条（节选）　村（居）民委员会、居民住宅小区业主委员会应当做好文明行为的宣传、教育、引导工作，协助相关部门做好文明行为促进工作。
并列两项任务
-/
def check_a08ed858e78d_5 : Rule := ⟨"村（居）民委员会、居民住宅小区业主委员会", "做好文明行为的宣传、教育、引导工作", "协助相关部门做好文明行为促进工作", []⟩
theorem rule_a08ed858e78d_5 (x : Record) :
    review check_a08ed858e78d_5 x = .missing ↔ gap check_a08ed858e78d_5 x :=
  missing_iff check_a08ed858e78d_5 x
example : tests check_a08ed858e78d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第十八条（节选）　市、县（市、区）精神文明建设工作机构应当建立健全文明行为促进与保障工作机制，组织开展文明培育、文明创建和文明实践活动，加强对文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建活动的规划指导、协调督促，推动新时代文明实践中心（所、站）建设，促进全社会文明行为习惯养成。
并列五项任务
-/
def check_a08ed858e78d_18 : Rule := ⟨"市、县（市、区）精神文明建设工作机构", "建立健全文明行为促进与保障工作机制", "组织开展文明培育、文明创建和文明实践活动", ["加强对文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建活动的规划指导、协调督促", "推动新时代文明实践中心（所、站）建设", "促进全社会文明行为习惯养成"]⟩
theorem rule_a08ed858e78d_18 (x : Record) :
    review check_a08ed858e78d_18 x = .missing ↔ gap check_a08ed858e78d_18 x :=
  missing_iff check_a08ed858e78d_18 x
example : tests check_a08ed858e78d_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第二十五条（节选）　公安、交通运输行政主管部门应当做好交通管理、文明出行宣传和公路交通出行信息服务工作，规范交通工具牌照管理，加强对公共交通工具运营单位的监督管理，开展交通不文明行为治理。
并列四项任务
-/
def check_a08ed858e78d_25 : Rule := ⟨"公安、交通运输行政主管部门", "做好交通管理、文明出行宣传和公路交通出行信息服务工作", "规范交通工具牌照管理", ["加强对公共交通工具运营单位的监督管理", "开展交通不文明行为治理"]⟩
theorem rule_a08ed858e78d_25 (x : Record) :
    review check_a08ed858e78d_25 x = .missing ↔ gap check_a08ed858e78d_25 x :=
  missing_iff check_a08ed858e78d_25 x
example : tests check_a08ed858e78d_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第三十五条（节选）　市、县（市、区）精神文明建设工作机构应当建立健全道德模范、新时代好少年、优秀志愿者等先进典型的推荐评选、表彰奖励、学习宣传、帮扶礼遇等激励机制，鼓励和支持崇德向善、奉献社会的文明行为。
并列两项任务
-/
def check_a08ed858e78d_35 : Rule := ⟨"市、县（市、区）精神文明建设工作机构", "建立健全道德模范、新时代好少年、优秀志愿者等先进典型的推荐评选、表彰奖励、学习宣传、帮扶礼遇等激励机制", "鼓励和支持崇德向善、奉献社会的文明行为", []⟩
theorem rule_a08ed858e78d_35 (x : Record) :
    review check_a08ed858e78d_35 x = .missing ↔ gap check_a08ed858e78d_35 x :=
  missing_iff check_a08ed858e78d_35 x
example : tests check_a08ed858e78d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对机动车停车管理工作的领导，统筹制定政策，保障停车场用地、资金投入及其合理使用，推动公共停车服务智慧化建设运行，协调解决停车管理工作中的重大问题。
并列五项任务
-/
def check_70263bde4585_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对机动车停车管理工作的领导", "统筹制定政策", ["保障停车场用地、资金投入及其合理使用", "推动公共停车服务智慧化建设运行", "协调解决停车管理工作中的重大问题"]⟩
theorem rule_70263bde4585_4 (x : Record) :
    review check_70263bde4585_4 x = .missing ↔ gap check_70263bde4585_4 x :=
  missing_iff check_70263bde4585_4 x
example : tests check_70263bde4585_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第八条（节选）　市、县（市、区）人民政府有关部门应当加强机动车停车相关法律法规宣传教育，倡导文明规范停车。
并列两项任务
-/
def check_70263bde4585_8 : Rule := ⟨"市、县（市、区）人民政府有关部门", "加强机动车停车相关法律法规宣传教育", "倡导文明规范停车", []⟩
theorem rule_70263bde4585_8 (x : Record) :
    review check_70263bde4585_8 x = .missing ↔ gap check_70263bde4585_8 x :=
  missing_iff check_70263bde4585_8 x
example : tests check_70263bde4585_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当组织对本辖区内各类入河排污口开展排查整治，明确责任主体，实施分类监督管理。
并列三项任务
-/
def check_cd8b0bce80e4_35 : Rule := ⟨"市、县（市、区）人民政府", "组织对本辖区内各类入河排污口开展排查整治", "明确责任主体", ["实施分类监督管理"]⟩
theorem rule_cd8b0bce80e4_35 (x : Record) :
    review check_cd8b0bce80e4_35 x = .missing ↔ gap check_cd8b0bce80e4_35 x :=
  missing_iff check_cd8b0bce80e4_35 x
example : tests check_cd8b0bce80e4_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当建立汉江流域水质保护的风险防范体系，依法制定汉江流域水污染事故应急预案，落实责任主体，并做好突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作，加强对沿江河工业企业、矿产资源开发企业及尾矿库和工业聚集区环境风险的监督管理。
并列五项任务
-/
def check_cd8b0bce80e4_36 : Rule := ⟨"市、县（市、区）人民政府", "建立汉江流域水质保护的风险防范体系", "依法制定汉江流域水污染事故应急预案", ["落实责任主体", "并做好突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作", "加强对沿江河工业企业、矿产资源开发企业及尾矿库和工业聚集区环境风险的监督管理"]⟩
theorem rule_cd8b0bce80e4_36 (x : Record) :
    review check_cd8b0bce80e4_36 x = .missing ↔ gap check_cd8b0bce80e4_36 x :=
  missing_iff check_cd8b0bce80e4_36 x
example : tests check_cd8b0bce80e4_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第九条（节选）　市、县（市、区）人民政府及其文化主管部门应当加强汉调二黄艺术人才扶持工作，完善人才培养、引进、管理、使用体制机制。
并列两项任务
-/
def check_5b9ac36e4944_9 : Rule := ⟨"市、县（市、区）人民政府及其文化主管部门", "加强汉调二黄艺术人才扶持工作", "完善人才培养、引进、管理、使用体制机制", []⟩
theorem rule_5b9ac36e4944_9 (x : Record) :
    review check_5b9ac36e4944_9 x = .missing ↔ gap check_5b9ac36e4944_9 x :=
  missing_iff check_5b9ac36e4944_9 x
example : tests check_5b9ac36e4944_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第六条（节选）　市、县（市、区）、镇人民政府、街道办事处、村（居）民委员会应当加强河道管理和保护的宣传教育，普及河道管理和保护知识，引导公众自觉遵守河道管理和保护相关法律法规。
并列三项任务
-/
def check_37668a2b39dc_6 : Rule := ⟨"市、县（市、区）、镇人民政府、街道办事处、村（居）民委员会", "加强河道管理和保护的宣传教育", "普及河道管理和保护知识", ["引导公众自觉遵守河道管理和保护相关法律法规"]⟩
theorem rule_37668a2b39dc_6 (x : Record) :
    review check_37668a2b39dc_6 x = .missing ↔ gap check_37668a2b39dc_6 x :=
  missing_iff check_37668a2b39dc_6 x
example : tests check_37668a2b39dc_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第十五条（节选）　市、县（市、区）水行政主管部门应当做好本行政区域内河道水系、水域状况、开发利用等基础情况调查评价，加强河湖管理信息化建设。
并列两项任务
-/
def check_37668a2b39dc_15 : Rule := ⟨"市、县（市、区）水行政主管部门", "做好本行政区域内河道水系、水域状况、开发利用等基础情况调查评价", "加强河湖管理信息化建设", []⟩
theorem rule_37668a2b39dc_15 (x : Record) :
    review check_37668a2b39dc_15 x = .missing ↔ gap check_37668a2b39dc_15 x :=
  missing_iff check_37668a2b39dc_15 x
example : tests check_37668a2b39dc_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文节选
第六条（节选）　本市各级人民政府及其派出机构、居民委员会、村民委员会和机关、社会团体、企业事业单位以及其他组织应当开展烟花爆竹安全燃放的宣传活动，教育公民依法、文明燃放烟花爆竹。
并列两项任务
-/
def check_47d8b8d954ee_6 : Rule := ⟨"本市各级人民政府及其派出机构、居民委员会、村民委员会和机关、社会团体、企业事业单位以及其他组织", "开展烟花爆竹安全燃放的宣传活动", "教育公民依法、文明燃放烟花爆竹", []⟩
theorem rule_47d8b8d954ee_6 (x : Record) :
    review check_47d8b8d954ee_6 x = .missing ↔ gap check_47d8b8d954ee_6 x :=
  missing_iff check_47d8b8d954ee_6 x
example : tests check_47d8b8d954ee_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立健全生态文明建设公众参与制度，保障公众知情权、参与权、表达权和监督权。
并列两项任务
-/
def check_5d7e0c0b3893_6 : Rule := ⟨"市、县（市、区）人民政府", "建立健全生态文明建设公众参与制度", "保障公众知情权、参与权、表达权和监督权", []⟩
theorem rule_5d7e0c0b3893_6 (x : Record) :
    review check_5d7e0c0b3893_6 x = .missing ↔ gap check_5d7e0c0b3893_6 x :=
  missing_iff check_5d7e0c0b3893_6 x
example : tests check_5d7e0c0b3893_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第十七条（节选）　市、县（市、区）人民政府应当组织开展生态资源调查与认定，加强对山峰、森林、草甸、湿地、瀑布、峡谷、溶洞、梯田、古树名木等生态景观和自然遗迹的保护。
并列两项任务
-/
def check_5d7e0c0b3893_17 : Rule := ⟨"市、县（市、区）人民政府", "组织开展生态资源调查与认定", "加强对山峰、森林、草甸、湿地、瀑布、峡谷、溶洞、梯田、古树名木等生态景观和自然遗迹的保护", []⟩
theorem rule_5d7e0c0b3893_17 (x : Record) :
    review check_5d7e0c0b3893_17 x = .missing ↔ gap check_5d7e0c0b3893_17 x :=
  missing_iff check_5d7e0c0b3893_17 x
example : tests check_5d7e0c0b3893_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当加强对本区域生物多样性的调查和监测，加强国家重点保护和珍稀濒危野生动植物及其栖息地保护修复，采取拯救繁育、野化放归、增殖放流、外来物种管控等措施，保护生物多样性。
并列四项任务
-/
def check_5d7e0c0b3893_23 : Rule := ⟨"市、县（市、区）人民政府", "加强对本区域生物多样性的调查和监测", "加强国家重点保护和珍稀濒危野生动植物及其栖息地保护修复", ["采取拯救繁育、野化放归、增殖放流、外来物种管控等措施", "保护生物多样性"]⟩
theorem rule_5d7e0c0b3893_23 (x : Record) :
    review check_5d7e0c0b3893_23 x = .missing ↔ gap check_5d7e0c0b3893_23 x :=
  missing_iff check_5d7e0c0b3893_23 x
example : tests check_5d7e0c0b3893_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加强湿地保护与建设，改善湿地生态质量，维护湿地生态系统的完整性和稳定性，提升湿地生态系统功能。
并列四项任务
-/
def check_5d7e0c0b3893_25 : Rule := ⟨"市、县（市、区）人民政府", "加强湿地保护与建设", "改善湿地生态质量", ["维护湿地生态系统的完整性和稳定性", "提升湿地生态系统功能"]⟩
theorem rule_5d7e0c0b3893_25 (x : Record) :
    review check_5d7e0c0b3893_25 x = .missing ↔ gap check_5d7e0c0b3893_25 x :=
  missing_iff check_5d7e0c0b3893_25 x
example : tests check_5d7e0c0b3893_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强固体废物污染防治工作，加强固体废物分类收集、综合利用和无害化处理体系建设。
并列两项任务
-/
def check_5d7e0c0b3893_28 : Rule := ⟨"市、县（市、区）人民政府", "加强固体废物污染防治工作", "加强固体废物分类收集、综合利用和无害化处理体系建设", []⟩
theorem rule_5d7e0c0b3893_28 (x : Record) :
    review check_5d7e0c0b3893_28 x = .missing ↔ gap check_5d7e0c0b3893_28 x :=
  missing_iff check_5d7e0c0b3893_28 x
example : tests check_5d7e0c0b3893_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第三十条（节选）　市、县（市、区）人民政府应当建立健全生态环境应急处置机制，完善突发环境事件应急预案，建立健全跨部门、跨区域生态环境应急协调联动机制，提高生态环境事件防范和应急处置能力。
并列四项任务
-/
def check_5d7e0c0b3893_30 : Rule := ⟨"市、县（市、区）人民政府", "建立健全生态环境应急处置机制", "完善突发环境事件应急预案", ["建立健全跨部门、跨区域生态环境应急协调联动机制", "提高生态环境事件防范和应急处置能力"]⟩
theorem rule_5d7e0c0b3893_30 (x : Record) :
    review check_5d7e0c0b3893_30 x = .missing ↔ gap check_5d7e0c0b3893_30 x :=
  missing_iff check_5d7e0c0b3893_30 x
example : tests check_5d7e0c0b3893_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当探索利用市场化机制推进生态文明建设，培育发展环境治理和生态保护市场主体，探索建立第三方治理机制，创新污染治理新模式；
并列四项任务
-/
def check_5d7e0c0b3893_33 : Rule := ⟨"市、县（市、区）人民政府", "探索利用市场化机制推进生态文明建设", "培育发展环境治理和生态保护市场主体", ["探索建立第三方治理机制", "创新污染治理新模式"]⟩
theorem rule_5d7e0c0b3893_33 (x : Record) :
    review check_5d7e0c0b3893_33 x = .missing ↔ gap check_5d7e0c0b3893_33 x :=
  missing_iff check_5d7e0c0b3893_33 x
example : tests check_5d7e0c0b3893_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当优化交通运输结构，构建绿色高效交通运输体系，建设绿色交通基础设施，推广绿色交通运输工具，推动交通动力低碳替代。
并列五项任务
-/
def check_5d7e0c0b3893_39 : Rule := ⟨"市、县（市、区）人民政府", "优化交通运输结构", "构建绿色高效交通运输体系", ["建设绿色交通基础设施", "推广绿色交通运输工具", "推动交通动力低碳替代"]⟩
theorem rule_5d7e0c0b3893_39 (x : Record) :
    review check_5d7e0c0b3893_39 x = .missing ↔ gap check_5d7e0c0b3893_39 x :=
  missing_iff check_5d7e0c0b3893_39 x
example : tests check_5d7e0c0b3893_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第四十条（节选）　市、县（市、区）人民政府应当推动建筑节能和绿色建筑发展，推进既有建筑节能改造，推广绿色建材、可再生能源建筑利用，鼓励发展装配式建筑。
并列四项任务
-/
def check_5d7e0c0b3893_40 : Rule := ⟨"市、县（市、区）人民政府", "推动建筑节能和绿色建筑发展", "推进既有建筑节能改造", ["推广绿色建材、可再生能源建筑利用", "鼓励发展装配式建筑"]⟩
theorem rule_5d7e0c0b3893_40 (x : Record) :
    review check_5d7e0c0b3893_40 x = .missing ↔ gap check_5d7e0c0b3893_40 x :=
  missing_iff check_5d7e0c0b3893_40 x
example : tests check_5d7e0c0b3893_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当推进生态文明信息化建设，促进生态文明建设与数字经济融合发展。
并列两项任务
-/
def check_5d7e0c0b3893_42 : Rule := ⟨"市、县（市、区）人民政府", "推进生态文明信息化建设", "促进生态文明建设与数字经济融合发展", []⟩
theorem rule_5d7e0c0b3893_42 (x : Record) :
    review check_5d7e0c0b3893_42 x = .missing ↔ gap check_5d7e0c0b3893_42 x :=
  missing_iff check_5d7e0c0b3893_42 x
example : tests check_5d7e0c0b3893_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当鼓励开发新型能源，推广应用储能新材料、新技术、新装备，鼓励单位和个人使用新型能源。
并列三项任务
-/
def check_5d7e0c0b3893_43 : Rule := ⟨"市、县（市、区）人民政府", "鼓励开发新型能源", "推广应用储能新材料、新技术、新装备", ["鼓励单位和个人使用新型能源"]⟩
theorem rule_5d7e0c0b3893_43 (x : Record) :
    review check_5d7e0c0b3893_43 x = .missing ↔ gap check_5d7e0c0b3893_43 x :=
  missing_iff check_5d7e0c0b3893_43 x
example : tests check_5d7e0c0b3893_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当加强塑料污染治理，引导规范生产、使用塑料制品和回收处置塑料废弃物，支持可循环、易回收、可降解替代材料和产品的研发、生产和推广使用。
并列三项任务
-/
def check_5d7e0c0b3893_45 : Rule := ⟨"市、县（市、区）人民政府", "加强塑料污染治理", "引导规范生产、使用塑料制品和回收处置塑料废弃物", ["支持可循环、易回收、可降解替代材料和产品的研发、生产和推广使用"]⟩
theorem rule_5d7e0c0b3893_45 (x : Record) :
    review check_5d7e0c0b3893_45 x = .missing ↔ gap check_5d7e0c0b3893_45 x :=
  missing_iff check_5d7e0c0b3893_45 x
example : tests check_5d7e0c0b3893_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当加大财政资金投入、引导社会资金参与，统筹资金对资源节约和循环利用、新能源和可再生能源开发利用、环境基础设施建设、生态修复与建设、先进技术研发等给予支持，保障生态文明建设。
并列三项任务
-/
def check_5d7e0c0b3893_48 : Rule := ⟨"市、县（市、区）人民政府", "加大财政资金投入、引导社会资金参与", "统筹资金对资源节约和循环利用、新能源和可再生能源开发利用、环境基础设施建设、生态修复与建设、先进技术研发等给予支持", ["保障生态文明建设"]⟩
theorem rule_5d7e0c0b3893_48 (x : Record) :
    review check_5d7e0c0b3893_48 x = .missing ↔ gap check_5d7e0c0b3893_48 x :=
  missing_iff check_5d7e0c0b3893_48 x
example : tests check_5d7e0c0b3893_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第五十条（节选）　市、县（市、区）人民政府应当鼓励、支持和引导生态文明建设领域技术创新与成果应用，构建市场导向的绿色技术创新应用体系。
并列两项任务
-/
def check_5d7e0c0b3893_50 : Rule := ⟨"市、县（市、区）人民政府", "鼓励、支持和引导生态文明建设领域技术创新与成果应用", "构建市场导向的绿色技术创新应用体系", []⟩
theorem rule_5d7e0c0b3893_50 (x : Record) :
    review check_5d7e0c0b3893_50 x = .missing ↔ gap check_5d7e0c0b3893_50 x :=
  missing_iff check_5d7e0c0b3893_50 x
example : tests check_5d7e0c0b3893_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强传统村落保护利用，鼓励和支持合理利用农业生产、农民生活、农村风貌以及人文遗迹、民俗风情等旅游资源，培育共享生态农庄、特色民宿、休闲采摘、农事体验等业态，促进生态旅游与乡村振兴融合发展。
并列四项任务
-/
def check_4bfbf97d6eb8_16 : Rule := ⟨"市、县（市、区）人民政府", "加强传统村落保护利用", "鼓励和支持合理利用农业生产、农民生活、农村风貌以及人文遗迹、民俗风情等旅游资源", ["培育共享生态农庄、特色民宿、休闲采摘、农事体验等业态", "促进生态旅游与乡村振兴融合发展"]⟩
theorem rule_4bfbf97d6eb8_16 (x : Record) :
    review check_4bfbf97d6eb8_16 x = .missing ↔ gap check_4bfbf97d6eb8_16 x :=
  missing_iff check_4bfbf97d6eb8_16 x
example : tests check_4bfbf97d6eb8_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当制定政策措施，建立健全生态旅游人才培养、引进和奖励机制，促进生态旅游人才队伍建设。
并列三项任务
-/
def check_4bfbf97d6eb8_21 : Rule := ⟨"市、县（市、区）人民政府", "制定政策措施", "建立健全生态旅游人才培养、引进和奖励机制", ["促进生态旅游人才队伍建设"]⟩
theorem rule_4bfbf97d6eb8_21 (x : Record) :
    review check_4bfbf97d6eb8_21 x = .missing ↔ gap check_4bfbf97d6eb8_21 x :=
  missing_iff check_4bfbf97d6eb8_21 x
example : tests check_4bfbf97d6eb8_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第三十条（节选）　市、县（市、区）旅游主管部门应当推动生态旅游标准体系建设，鼓励和支持行业协会、企业依法制定生态旅游标准，运用标准化、规范化方式促进生态旅游发展。
并列三项任务
-/
def check_4bfbf97d6eb8_30 : Rule := ⟨"市、县（市、区）旅游主管部门", "推动生态旅游标准体系建设", "鼓励和支持行业协会、企业依法制定生态旅游标准", ["运用标准化、规范化方式促进生态旅游发展"]⟩
theorem rule_4bfbf97d6eb8_30 (x : Record) :
    review check_4bfbf97d6eb8_30 x = .missing ↔ gap check_4bfbf97d6eb8_30 x :=
  missing_iff check_4bfbf97d6eb8_30 x
example : tests check_4bfbf97d6eb8_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第七条（节选）　市、县（市、区）人民政府及有关部门应当加强硒科普工作，支持企业、事业单位、社会团体、村（居）民委员会、新闻媒体及其他组织开展硒知识的宣传与普及。
并列两项任务
-/
def check_cb192b0190a6_7 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强硒科普工作", "支持企业、事业单位、社会团体、村（居）民委员会、新闻媒体及其他组织开展硒知识的宣传与普及", []⟩
theorem rule_cb192b0190a6_7 (x : Record) :
    review check_cb192b0190a6_7 x = .missing ↔ gap check_cb192b0190a6_7 x :=
  missing_iff check_cb192b0190a6_7 x
example : tests check_cb192b0190a6_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第二十一条（节选）　市、县（市、区）市场监督管理等相关部门应当依法保护硒产品商标、品牌和专利，查处假冒伪劣等违法行为。
并列两项任务
-/
def check_cb192b0190a6_21 : Rule := ⟨"市、县（市、区）市场监督管理等相关部门", "依法保护硒产品商标、品牌和专利", "查处假冒伪劣等违法行为", []⟩
theorem rule_cb192b0190a6_21 (x : Record) :
    review check_cb192b0190a6_21 x = .missing ↔ gap check_cb192b0190a6_21 x :=
  missing_iff check_cb192b0190a6_21 x
example : tests check_cb192b0190a6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第二十二条（节选）　博物馆、纪念馆、档案馆等保护、研究、收藏机构应当建立健全收藏、保管制度，完善收藏、保管条件。
并列两项任务
-/
def check_279066df337a_22 : Rule := ⟨"博物馆、纪念馆、档案馆等保护、研究、收藏机构", "建立健全收藏、保管制度", "完善收藏、保管条件", []⟩
theorem rule_279066df337a_22 (x : Record) :
    review check_279066df337a_22 x = .missing ↔ gap check_279066df337a_22 x :=
  missing_iff check_279066df337a_22 x
example : tests check_279066df337a_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第十二条（节选）　市、县（市、区）人民政府应当加强对陕南民歌演出团体的支持、规范和引导，扶持其健康发展。
并列两项任务
-/
def check_335dc8225a58_12 : Rule := ⟨"市、县（市、区）人民政府", "加强对陕南民歌演出团体的支持、规范和引导", "扶持其健康发展", []⟩
theorem rule_335dc8225a58_12 (x : Record) :
    review check_335dc8225a58_12 x = .missing ↔ gap check_335dc8225a58_12 x :=
  missing_iff check_335dc8225a58_12 x
example : tests check_335dc8225a58_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
