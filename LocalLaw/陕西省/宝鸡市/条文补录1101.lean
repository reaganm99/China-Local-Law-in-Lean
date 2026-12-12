import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第五条（节选）　市人大常委会应当推进备案审查信息化建设，规范电子备案审查的流程和程序，提高备案审查工作数字化、智能化水平。
并列三项任务
-/
def check_f87f02e04862_5 : Rule := ⟨"市人大常委会", "推进备案审查信息化建设", "规范电子备案审查的流程和程序", ["提高备案审查工作数字化、智能化水平"]⟩
theorem rule_f87f02e04862_5 (x : Record) :
    review check_f87f02e04862_5 x = .missing ↔ gap check_f87f02e04862_5 x :=
  missing_iff check_f87f02e04862_5 x
example : tests check_f87f02e04862_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_b74a5cc24ea3_5 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_b74a5cc24ea3_5 (x : Record) :
    review check_b74a5cc24ea3_5 x = .missing ↔ gap check_b74a5cc24ea3_5 x :=
  missing_iff check_b74a5cc24ea3_5 x
example : tests check_b74a5cc24ea3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第十三条（节选）　市、县（区）人民政府应当实行大气污染防治网格化监管制度，建立和完善市、县（区）、镇（街道办事处）、村（社区居民委员会）四级监管网格。
并列两项任务
-/
def check_0af3265117b0_13 : Rule := ⟨"市、县（区）人民政府", "实行大气污染防治网格化监管制度", "建立和完善市、县（区）、镇（街道办事处）、村（社区居民委员会）四级监管网格", []⟩
theorem rule_0af3265117b0_13 (x : Record) :
    review check_0af3265117b0_13 x = .missing ↔ gap check_0af3265117b0_13 x :=
  missing_iff check_0af3265117b0_13 x
example : tests check_0af3265117b0_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第二十七条（节选）　市、县（区）人民政府应当加强并改善城市交通管理，优化道路设置，保障人行道和非机动车道的连续、畅通。
并列三项任务
-/
def check_0af3265117b0_27 : Rule := ⟨"市、县（区）人民政府", "加强并改善城市交通管理", "优化道路设置", ["保障人行道和非机动车道的连续、畅通"]⟩
theorem rule_0af3265117b0_27 (x : Record) :
    review check_0af3265117b0_27 x = .missing ↔ gap check_0af3265117b0_27 x :=
  missing_iff check_0af3265117b0_27 x
example : tests check_0af3265117b0_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第七条（节选）　市、县（区）人民政府应当健全非物质文化遗产保护多元投入渠道，引导社会资金参与保护工作，鼓励社会力量通过捐赠、设立非物质文化遗产保护基金等方式参与非物质文化遗产保护。
并列三项任务
-/
def check_9ccd462ab41d_7 : Rule := ⟨"市、县（区）人民政府", "健全非物质文化遗产保护多元投入渠道", "引导社会资金参与保护工作", ["鼓励社会力量通过捐赠、设立非物质文化遗产保护基金等方式参与非物质文化遗产保护"]⟩
theorem rule_9ccd462ab41d_7 (x : Record) :
    review check_9ccd462ab41d_7 x = .missing ↔ gap check_9ccd462ab41d_7 x :=
  missing_iff check_9ccd462ab41d_7 x
example : tests check_9ccd462ab41d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第八条（节选）　市、县（区）人民政府应当加大非物质文化遗产保护专业人才培养力度，健全人才培养、使用、评价和激励机制。
并列两项任务
-/
def check_9ccd462ab41d_8 : Rule := ⟨"市、县（区）人民政府", "加大非物质文化遗产保护专业人才培养力度", "健全人才培养、使用、评价和激励机制", []⟩
theorem rule_9ccd462ab41d_8 (x : Record) :
    review check_9ccd462ab41d_8 x = .missing ↔ gap check_9ccd462ab41d_8 x :=
  missing_iff check_9ccd462ab41d_8 x
example : tests check_9ccd462ab41d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第十九条（节选）　市、县（区）人民政府应当鼓励和支持非物质文化遗产行业协会和相关研究机构，开展非物质文化遗产保护以及相关的传播推广、课题研究、学术交流等活动。
并列两项任务
-/
def check_9ccd462ab41d_19 : Rule := ⟨"市、县（区）人民政府", "鼓励和支持非物质文化遗产行业协会和相关研究机构", "开展非物质文化遗产保护以及相关的传播推广、课题研究、学术交流等活动", []⟩
theorem rule_9ccd462ab41d_19 (x : Record) :
    review check_9ccd462ab41d_19 x = .missing ↔ gap check_9ccd462ab41d_19 x :=
  missing_iff check_9ccd462ab41d_19 x
example : tests check_9ccd462ab41d_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第七条（节选）　市、县（区）人民政府及有关部门应当组织开展饮用水水源地保护的宣传教育，普及饮用水水源地保护法律法规和科学知识，提高公众参与饮用水水源地保护的意识和能力。
并列三项任务
-/
def check_5fac70c1f092_7 : Rule := ⟨"市、县（区）人民政府及有关部门", "组织开展饮用水水源地保护的宣传教育", "普及饮用水水源地保护法律法规和科学知识", ["提高公众参与饮用水水源地保护的意识和能力"]⟩
theorem rule_5fac70c1f092_7 (x : Record) :
    review check_5fac70c1f092_7 x = .missing ↔ gap check_5fac70c1f092_7 x :=
  missing_iff check_5fac70c1f092_7 x
example : tests check_5fac70c1f092_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第二十八条（节选）　市、县（区）人民政府应当建立饮用水水源地保护联席会议制度，研究解决饮用水水源地保护有关重大事项。
并列两项任务
-/
def check_5fac70c1f092_28 : Rule := ⟨"市、县（区）人民政府", "建立饮用水水源地保护联席会议制度", "研究解决饮用水水源地保护有关重大事项", []⟩
theorem rule_5fac70c1f092_28 (x : Record) :
    review check_5fac70c1f092_28 x = .missing ↔ gap check_5fac70c1f092_28 x :=
  missing_iff check_5fac70c1f092_28 x
example : tests check_5fac70c1f092_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第三十二条（节选）　市、县（区）人民政府应当建立饮用水安全应急制度，编制突发事件应急预案。
并列两项任务
-/
def check_5fac70c1f092_32 : Rule := ⟨"市、县（区）人民政府", "建立饮用水安全应急制度", "编制突发事件应急预案", []⟩
theorem rule_5fac70c1f092_32 (x : Record) :
    review check_5fac70c1f092_32 x = .missing ↔ gap check_5fac70c1f092_32 x :=
  missing_iff check_5fac70c1f092_32 x
example : tests check_5fac70c1f092_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
