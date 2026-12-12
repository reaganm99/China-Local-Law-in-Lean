import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《“漳州110”发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4
原文节选
第九条（节选）　市、县（区）人民政府有关部门、公共企事业单位应当建立健全相关应急联动机制，加强与公安机关的应急联动，提升应急处置能力。
并列三项任务
-/
def check_9710be20c4a0_9 : Rule := ⟨"市、县（区）人民政府有关部门、公共企事业单位", "建立健全相关应急联动机制", "加强与公安机关的应急联动", ["提升应急处置能力"]⟩
theorem rule_9710be20c4a0_9 (x : Record) :
    review check_9710be20c4a0_9 x = .missing ↔ gap check_9710be20c4a0_9 x :=
  missing_iff check_9710be20c4a0_9 x
example : tests check_9710be20c4a0_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第十二条（节选）　市、区人民政府应当加强对具有重要历史文化价值的市区内河的保护，明确保护范围和要求，建立相关档案。
并列三项任务
-/
def check_f69eb893d04a_12 : Rule := ⟨"市、区人民政府", "加强对具有重要历史文化价值的市区内河的保护", "明确保护范围和要求", ["建立相关档案"]⟩
theorem rule_f69eb893d04a_12 (x : Record) :
    review check_f69eb893d04a_12 x = .missing ↔ gap check_f69eb893d04a_12 x :=
  missing_iff check_f69eb893d04a_12 x
example : tests check_f69eb893d04a_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第四条（节选）　市、县级人民政府应当加强领导，确定并落实建筑垃圾管理目标，统筹建筑垃圾处置设施规划布局和建设，保障建筑垃圾管理的资金投入。
并列四项任务
-/
def check_06ea1a0f2454_4 : Rule := ⟨"市、县级人民政府", "加强领导", "确定并落实建筑垃圾管理目标", ["统筹建筑垃圾处置设施规划布局和建设", "保障建筑垃圾管理的资金投入"]⟩
theorem rule_06ea1a0f2454_4 (x : Record) :
    review check_06ea1a0f2454_4 x = .missing ↔ gap check_06ea1a0f2454_4 x :=
  missing_iff check_06ea1a0f2454_4 x
example : tests check_06ea1a0f2454_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第六条（节选）　市、沿海县级人民政府应当建立海域养殖污染防治联席会议制度，统筹协调海域养殖污染防治重大问题，研究部署联合执法、应急预警、善后处理等工作。
并列三项任务
-/
def check_d9b4be4ef8e4_6 : Rule := ⟨"市、沿海县级人民政府", "建立海域养殖污染防治联席会议制度", "统筹协调海域养殖污染防治重大问题", ["研究部署联合执法、应急预警、善后处理等工作"]⟩
theorem rule_d9b4be4ef8e4_6 (x : Record) :
    review check_d9b4be4ef8e4_6 x = .missing ↔ gap check_d9b4be4ef8e4_6 x :=
  missing_iff check_d9b4be4ef8e4_6 x
example : tests check_d9b4be4ef8e4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第七条（节选）　市、县（区）人民政府应当开展海绵城市建设管理的公益宣传，引导全社会积极参与海绵城市建设。
并列两项任务
-/
def check_643663e2c9d1_7 : Rule := ⟨"市、县（区）人民政府", "开展海绵城市建设管理的公益宣传", "引导全社会积极参与海绵城市建设", []⟩
theorem rule_643663e2c9d1_7 (x : Record) :
    review check_643663e2c9d1_7 x = .missing ↔ gap check_643663e2c9d1_7 x :=
  missing_iff check_643663e2c9d1_7 x
example : tests check_643663e2c9d1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第十九条（节选）　住房和城乡建设、水利、应急管理、城市管理、气象等相关部门应当完善城市防洪、排涝工作协同机制，提升城市雨水行泄通道、排涝闸站、调蓄水体以及湿塘、雨水湿地等设施的智慧化调度水平，构建联排联调体系。
并列三项任务
-/
def check_643663e2c9d1_19 : Rule := ⟨"住房和城乡建设、水利、应急管理、城市管理、气象等相关部门", "完善城市防洪、排涝工作协同机制", "提升城市雨水行泄通道、排涝闸站、调蓄水体以及湿塘、雨水湿地等设施的智慧化调度水平", ["构建联排联调体系"]⟩
theorem rule_643663e2c9d1_19 (x : Record) :
    review check_643663e2c9d1_19 x = .missing ↔ gap check_643663e2c9d1_19 x :=
  missing_iff check_643663e2c9d1_19 x
example : tests check_643663e2c9d1_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第四条（节选）　市、县级人民政府应当加强领导，确定并落实生活垃圾管理目标，统筹生活垃圾处置设施规划布局和建设，保障生活垃圾管理的资金投入，建立健全生活垃圾分类投放、分类收集、分类运输、分类处置的全程分类处理体系。
并列五项任务
-/
def check_cbaa54626751_4 : Rule := ⟨"市、县级人民政府", "加强领导", "确定并落实生活垃圾管理目标", ["统筹生活垃圾处置设施规划布局和建设", "保障生活垃圾管理的资金投入", "建立健全生活垃圾分类投放、分类收集、分类运输、分类处置的全程分类处理体系"]⟩
theorem rule_cbaa54626751_4 (x : Record) :
    review check_cbaa54626751_4 x = .missing ↔ gap check_cbaa54626751_4 x :=
  missing_iff check_cbaa54626751_4 x
example : tests check_cbaa54626751_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第六条（节选）　教育主管部门应当督促各级各类学校把生活垃圾源头减量、分类投放、回收利用和无害化处置等知识列入教育内容，组织开展生活垃圾分类教育和实践等活动。
并列两项任务
-/
def check_cbaa54626751_6 : Rule := ⟨"教育主管部门", "督促各级各类学校把生活垃圾源头减量、分类投放、回收利用和无害化处置等知识列入教育内容", "组织开展生活垃圾分类教育和实践等活动", []⟩
theorem rule_cbaa54626751_6 (x : Record) :
    review check_cbaa54626751_6 x = .missing ↔ gap check_cbaa54626751_6 x :=
  missing_iff check_cbaa54626751_6 x
example : tests check_cbaa54626751_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
