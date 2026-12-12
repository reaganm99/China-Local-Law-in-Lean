import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第二十三条（节选）　县（市、区）人民政府、乡镇人民政府应当统筹规划，采取有效措施，引导村民集中居住，并建设好集中居住区道路、垃圾污水处理等配套设施和公共服务设施。
并列四项任务
-/
def check_22518f8f11f9_23 : Rule := ⟨"县（市、区）人民政府、乡镇人民政府", "统筹规划", "采取有效措施", ["引导村民集中居住", "并建设好集中居住区道路、垃圾污水处理等配套设施和公共服务设施"]⟩
theorem rule_22518f8f11f9_23 (x : Record) :
    review check_22518f8f11f9_23 x = .missing ↔ gap check_22518f8f11f9_23 x :=
  missing_iff check_22518f8f11f9_23 x
example : tests check_22518f8f11f9_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市家政服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362
原文节选
第三条（节选）　市、县（市、区）人民政府应当支持家政服务行业组织的发展，鼓励家政服务机构加入家政服务行业组织。
并列两项任务
-/
def check_4e949b3e656c_3 : Rule := ⟨"市、县（市、区）人民政府", "支持家政服务行业组织的发展", "鼓励家政服务机构加入家政服务行业组织", []⟩
theorem rule_4e949b3e656c_3 (x : Record) :
    review check_4e949b3e656c_3 x = .missing ↔ gap check_4e949b3e656c_3 x :=
  missing_iff check_4e949b3e656c_3 x
example : tests check_4e949b3e656c_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第五条（节选）　各级人民政府和有关部门、单位应当加强扬尘污染防治法律法规的宣传教育，提高全社会自觉参与防治扬尘污染的意识。
并列两项任务
-/
def check_729396205fcc_5 : Rule := ⟨"各级人民政府和有关部门、单位", "加强扬尘污染防治法律法规的宣传教育", "提高全社会自觉参与防治扬尘污染的意识", []⟩
theorem rule_729396205fcc_5 (x : Record) :
    review check_729396205fcc_5 x = .missing ↔ gap check_729396205fcc_5 x :=
  missing_iff check_729396205fcc_5 x
example : tests check_729396205fcc_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第三十一条（节选）　负有扬尘污染防治监督管理职责的相关部门应当建立联合执法机制，开展联合执法检查，依法查处重大、复杂的扬尘污染违法行为。
并列三项任务
-/
def check_729396205fcc_31 : Rule := ⟨"负有扬尘污染防治监督管理职责的相关部门", "建立联合执法机制", "开展联合执法检查", ["依法查处重大、复杂的扬尘污染违法行为"]⟩
theorem rule_729396205fcc_31 (x : Record) :
    review check_729396205fcc_31 x = .missing ↔ gap check_729396205fcc_31 x :=
  missing_iff check_729396205fcc_31 x
example : tests check_729396205fcc_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第十四条（节选）　市、县（市、区）精神文明建设指导委员会及其办事机构和市、县（市、区）人民政府及有关部门应当完善文明行为促进的相关工作机制和制度，制定有效的工作措施。
并列两项任务
-/
def check_9c19719dea49_14 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会及其办事机构和市、县（市、区）人民政府及有关部门", "完善文明行为促进的相关工作机制和制度", "制定有效的工作措施", []⟩
theorem rule_9c19719dea49_14 (x : Record) :
    review check_9c19719dea49_14 x = .missing ↔ gap check_9c19719dea49_14 x :=
  missing_iff check_9c19719dea49_14 x
example : tests check_9c19719dea49_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第十七条（节选）　市、县（市、区）人民政府应当加强诚信体系建设，完善信用信息公开和共享机制，建立文明行为记录制度，健全守信联合激励机制。
并列四项任务
-/
def check_9c19719dea49_17 : Rule := ⟨"市、县（市、区）人民政府", "加强诚信体系建设", "完善信用信息公开和共享机制", ["建立文明行为记录制度", "健全守信联合激励机制"]⟩
theorem rule_9c19719dea49_17 (x : Record) :
    review check_9c19719dea49_17 x = .missing ↔ gap check_9c19719dea49_17 x :=
  missing_iff check_9c19719dea49_17 x
example : tests check_9c19719dea49_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第六条（节选）　环境卫生、再生资源、物业管理、酒店餐饮、旅游、快递、外卖等相关行业协会应当发挥行业自律作用，引导、督促会员单位遵守生活垃圾分类管理的有关规定。
并列两项任务
-/
def check_6b431ce82e03_6 : Rule := ⟨"环境卫生、再生资源、物业管理、酒店餐饮、旅游、快递、外卖等相关行业协会", "发挥行业自律作用", "引导、督促会员单位遵守生活垃圾分类管理的有关规定", []⟩
theorem rule_6b431ce82e03_6 (x : Record) :
    review check_6b431ce82e03_6 x = .missing ↔ gap check_6b431ce82e03_6 x :=
  missing_iff check_6b431ce82e03_6 x
example : tests check_6b431ce82e03_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第八条（节选）　市、县（市、区）人民政府应当制定相应政策，支持与生活垃圾分类相关的科技创新，推动生活垃圾源头减量、分类投放、再生资源利用以及无害化处理等新技术、新工艺的引进、研发与应用。
并列三项任务
-/
def check_6b431ce82e03_8 : Rule := ⟨"市、县（市、区）人民政府", "制定相应政策", "支持与生活垃圾分类相关的科技创新", ["推动生活垃圾源头减量、分类投放、再生资源利用以及无害化处理等新技术、新工艺的引进、研发与应用"]⟩
theorem rule_6b431ce82e03_8 (x : Record) :
    review check_6b431ce82e03_8 x = .missing ↔ gap check_6b431ce82e03_8 x :=
  missing_iff check_6b431ce82e03_8 x
example : tests check_6b431ce82e03_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立畜禽、水产养殖污染防治联席会议制度，统筹协调畜禽、水产养殖污染防治重大问题，研究部署联合执法、应急预警、善后处理等工作。
并列三项任务
-/
def check_dde632f7bb66_29 : Rule := ⟨"市、县（市、区）人民政府", "建立畜禽、水产养殖污染防治联席会议制度", "统筹协调畜禽、水产养殖污染防治重大问题", ["研究部署联合执法、应急预警、善后处理等工作"]⟩
theorem rule_dde632f7bb66_29 (x : Record) :
    review check_dde632f7bb66_29 x = .missing ↔ gap check_dde632f7bb66_29 x :=
  missing_iff check_dde632f7bb66_29 x
example : tests check_dde632f7bb66_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第七条（节选）　市、资江流域县（区）人民政府及其有关部门应当组织、引导、支持企业事业单位、社会组织、志愿者等社会力量，参与资江流域生态环境保护和修复、资源合理利用、促进绿色发展等活动。
并列两项任务
-/
def check_3903067399c5_7 : Rule := ⟨"市、资江流域县（区）人民政府及其有关部门", "组织、引导、支持企业事业单位、社会组织、志愿者等社会力量", "参与资江流域生态环境保护和修复、资源合理利用、促进绿色发展等活动", []⟩
theorem rule_3903067399c5_7 (x : Record) :
    review check_3903067399c5_7 x = .missing ↔ gap check_3903067399c5_7 x :=
  missing_iff check_3903067399c5_7 x
example : tests check_3903067399c5_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第十二条（节选）　市、资江流域县（区）人民政府应当组织对资江流域排污口开展排查整治，明确责任主体，实施分类管理。
并列三项任务
-/
def check_3903067399c5_12 : Rule := ⟨"市、资江流域县（区）人民政府", "组织对资江流域排污口开展排查整治", "明确责任主体", ["实施分类管理"]⟩
theorem rule_3903067399c5_12 (x : Record) :
    review check_3903067399c5_12 x = .missing ↔ gap check_3903067399c5_12 x :=
  missing_iff check_3903067399c5_12 x
example : tests check_3903067399c5_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第三十一条（节选）　资江流域县（区）人民政府应当加强资江流域禁捕执法工作，查处电鱼、毒鱼、炸鱼等破坏渔业资源和生态环境的捕捞行为。
并列两项任务
-/
def check_3903067399c5_31 : Rule := ⟨"资江流域县（区）人民政府", "加强资江流域禁捕执法工作", "查处电鱼、毒鱼、炸鱼等破坏渔业资源和生态环境的捕捞行为", []⟩
theorem rule_3903067399c5_31 (x : Record) :
    review check_3903067399c5_31 x = .missing ↔ gap check_3903067399c5_31 x :=
  missing_iff check_3903067399c5_31 x
example : tests check_3903067399c5_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《益阳市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc
原文节选
第二条（节选）　市、县（市、区）人民政府应当加强对餐饮业油烟污染防治工作的组织领导，加大餐饮业油烟污染防治财政投入，建立健全部门协作联动工作机制，统筹推进餐饮业油烟污染防治工作。
并列四项任务
-/
def check_adc1c9c70277_2 : Rule := ⟨"市、县（市、区）人民政府", "加强对餐饮业油烟污染防治工作的组织领导", "加大餐饮业油烟污染防治财政投入", ["建立健全部门协作联动工作机制", "统筹推进餐饮业油烟污染防治工作"]⟩
theorem rule_adc1c9c70277_2 (x : Record) :
    review check_adc1c9c70277_2 x = .missing ↔ gap check_adc1c9c70277_2 x :=
  missing_iff check_adc1c9c70277_2 x
example : tests check_adc1c9c70277_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
