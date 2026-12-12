import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第九条（节选）　常务委员会应当加强立法智库建设，发挥专家在立法论证咨询、立法理论研究和立法人才培养等方面的作用。
并列两项任务
-/
def check_f063caa8ad81_9 : Rule := ⟨"常务委员会", "加强立法智库建设", "发挥专家在立法论证咨询、立法理论研究和立法人才培养等方面的作用", []⟩
theorem rule_f063caa8ad81_9 (x : Record) :
    review check_f063caa8ad81_9 x = .missing ↔ gap check_f063caa8ad81_9 x :=
  missing_iff check_f063caa8ad81_9 x
example : tests check_f063caa8ad81_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第七条（节选）　市、县（市、区）人民政府及其相关部门应当加强绿色出行宣传，引导公众优先选择公共交通方式出行。
并列两项任务
-/
def check_80299e21f8eb_7 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", "加强绿色出行宣传", "引导公众优先选择公共交通方式出行", []⟩
theorem rule_80299e21f8eb_7 (x : Record) :
    review check_80299e21f8eb_7 x = .missing ↔ gap check_80299e21f8eb_7 x :=
  missing_iff check_80299e21f8eb_7 x
example : tests check_80299e21f8eb_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第二十九条（节选）　市人民政府应当建立公共交通票价动态评估和调整机制，构建多层次、差别化的票价体系。
并列两项任务
-/
def check_80299e21f8eb_29 : Rule := ⟨"市人民政府", "建立公共交通票价动态评估和调整机制", "构建多层次、差别化的票价体系", []⟩
theorem rule_80299e21f8eb_29 (x : Record) :
    review check_80299e21f8eb_29 x = .missing ↔ gap check_80299e21f8eb_29 x :=
  missing_iff check_80299e21f8eb_29 x
example : tests check_80299e21f8eb_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当统筹推进排水与污水处理工作，逐步完善城镇排水管网与污水处理厂等设施的建设、运营、维护一体化管理模式，提高内涝防治能力、污水收集处理效能和再生水利用水平。
并列三项任务
-/
def check_81ad4ce469b3_21 : Rule := ⟨"市、县（市、区）人民政府", "统筹推进排水与污水处理工作", "逐步完善城镇排水管网与污水处理厂等设施的建设、运营、维护一体化管理模式", ["提高内涝防治能力、污水收集处理效能和再生水利用水平"]⟩
theorem rule_81ad4ce469b3_21 (x : Record) :
    review check_81ad4ce469b3_21 x = .missing ↔ gap check_81ad4ce469b3_21 x :=
  missing_iff check_81ad4ce469b3_21 x
example : tests check_81ad4ce469b3_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第八条（节选）　街道办事处、乡镇人民政府应当做好本辖区市容和环境卫生管理工作，督促落实责任区制度。
并列两项任务
-/
def check_87aa5a181f3a_8 : Rule := ⟨"街道办事处、乡镇人民政府", "做好本辖区市容和环境卫生管理工作", "督促落实责任区制度", []⟩
theorem rule_87aa5a181f3a_8 (x : Record) :
    review check_87aa5a181f3a_8 x = .missing ↔ gap check_87aa5a181f3a_8 x :=
  missing_iff check_87aa5a181f3a_8 x
example : tests check_87aa5a181f3a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第十七条（节选）　学校应当开展市容和环境卫生知识宣传教育，组织学生参与市容和环境卫生实践活动。
并列两项任务
-/
def check_87aa5a181f3a_17 : Rule := ⟨"学校", "开展市容和环境卫生知识宣传教育", "组织学生参与市容和环境卫生实践活动", []⟩
theorem rule_87aa5a181f3a_17 (x : Record) :
    review check_87aa5a181f3a_17 x = .missing ↔ gap check_87aa5a181f3a_17 x :=
  missing_iff check_87aa5a181f3a_17 x
example : tests check_87aa5a181f3a_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第七条（节选）　市、县（市）城乡建设和房地产行政主管部门应当加强对建筑、装饰装修、物业服务等行业协会的业务指导和监督，支持相关行业协会依法开展房屋安全相关工作。
并列两项任务
-/
def check_706422380809_7 : Rule := ⟨"市、县（市）城乡建设和房地产行政主管部门", "加强对建筑、装饰装修、物业服务等行业协会的业务指导和监督", "支持相关行业协会依法开展房屋安全相关工作", []⟩
theorem rule_706422380809_7 (x : Record) :
    review check_706422380809_7 x = .missing ↔ gap check_706422380809_7 x :=
  missing_iff check_706422380809_7 x
example : tests check_706422380809_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强房屋安全知识宣传教育，提高社会公众的房屋安全意识。
并列两项任务
-/
def check_706422380809_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强房屋安全知识宣传教育", "提高社会公众的房屋安全意识", []⟩
theorem rule_706422380809_8 (x : Record) :
    review check_706422380809_8 x = .missing ↔ gap check_706422380809_8 x :=
  missing_iff check_706422380809_8 x
example : tests check_706422380809_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第三十八条（节选）　县（市、区）人民政府应当建立房屋安全巡查制度，组织相关部门定期核查房屋安全情况，督促房屋安全责任人及时消除房屋安全隐患。
并列三项任务
-/
def check_706422380809_38 : Rule := ⟨"县（市、区）人民政府", "建立房屋安全巡查制度", "组织相关部门定期核查房屋安全情况", ["督促房屋安全责任人及时消除房屋安全隐患"]⟩
theorem rule_706422380809_38 (x : Record) :
    review check_706422380809_38 x = .missing ↔ gap check_706422380809_38 x :=
  missing_iff check_706422380809_38 x
example : tests check_706422380809_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立文明行为促进激励保障机制，加强不文明行为综合整治和查处协调联动力度。
并列两项任务
-/
def check_c5c7a528b6c9_25 : Rule := ⟨"市、县（市、区）人民政府", "建立文明行为促进激励保障机制", "加强不文明行为综合整治和查处协调联动力度", []⟩
theorem rule_c5c7a528b6c9_25 (x : Record) :
    review check_c5c7a528b6c9_25 x = .missing ↔ gap check_c5c7a528b6c9_25 x :=
  missing_iff check_c5c7a528b6c9_25 x
example : tests check_c5c7a528b6c9_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第十四条（节选）　司法行政部门应当引导人民调解组织、基层法律服务所、律师事务所等，参与既有住宅加装电梯的纠纷化解工作。
并列两项任务
-/
def check_5f2d3d3fe0f5_14 : Rule := ⟨"司法行政部门", "引导人民调解组织、基层法律服务所、律师事务所等", "参与既有住宅加装电梯的纠纷化解工作", []⟩
theorem rule_5f2d3d3fe0f5_14 (x : Record) :
    review check_5f2d3d3fe0f5_14 x = .missing ↔ gap check_5f2d3d3fe0f5_14 x :=
  missing_iff check_5f2d3d3fe0f5_14 x
example : tests check_5f2d3d3fe0f5_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第十九条（节选）　电力、燃气、给排水、通信等管线单位应当加强协商沟通，配合既有住宅加装电梯的管线迁改。
并列两项任务
-/
def check_5f2d3d3fe0f5_19 : Rule := ⟨"电力、燃气、给排水、通信等管线单位", "加强协商沟通", "配合既有住宅加装电梯的管线迁改", []⟩
theorem rule_5f2d3d3fe0f5_19 (x : Record) :
    review check_5f2d3d3fe0f5_19 x = .missing ↔ gap check_5f2d3d3fe0f5_19 x :=
  missing_iff check_5f2d3d3fe0f5_19 x
example : tests check_5f2d3d3fe0f5_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立健全既有住宅加装电梯评价考核机制，定期组织监督检查和评价考核。
并列两项任务
-/
def check_5f2d3d3fe0f5_29 : Rule := ⟨"市、县（市、区）人民政府", "建立健全既有住宅加装电梯评价考核机制", "定期组织监督检查和评价考核", []⟩
theorem rule_5f2d3d3fe0f5_29 (x : Record) :
    review check_5f2d3d3fe0f5_29 x = .missing ↔ gap check_5f2d3d3fe0f5_29 x :=
  missing_iff check_5f2d3d3fe0f5_29 x
example : tests check_5f2d3d3fe0f5_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第三十条（节选）　县（市、区）人民政府应当建立投诉举报制度，收集既有住宅加装电梯工作的意见，督促相关单位及时处理。
并列三项任务
-/
def check_5f2d3d3fe0f5_30 : Rule := ⟨"县（市、区）人民政府", "建立投诉举报制度", "收集既有住宅加装电梯工作的意见", ["督促相关单位及时处理"]⟩
theorem rule_5f2d3d3fe0f5_30 (x : Record) :
    review check_5f2d3d3fe0f5_30 x = .missing ↔ gap check_5f2d3d3fe0f5_30 x :=
  missing_iff check_5f2d3d3fe0f5_30 x
example : tests check_5f2d3d3fe0f5_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第三十一条（节选）　住房和城乡建设、市场监督管理等部门应当建立诚信激励和失信惩戒机制，强化对相关单位和从业人员的监督管理，规范既有住宅加装电梯市场环境。
并列三项任务
-/
def check_5f2d3d3fe0f5_31 : Rule := ⟨"住房和城乡建设、市场监督管理等部门", "建立诚信激励和失信惩戒机制", "强化对相关单位和从业人员的监督管理", ["规范既有住宅加装电梯市场环境"]⟩
theorem rule_5f2d3d3fe0f5_31 (x : Record) :
    review check_5f2d3d3fe0f5_31 x = .missing ↔ gap check_5f2d3d3fe0f5_31 x :=
  missing_iff check_5f2d3d3fe0f5_31 x
example : tests check_5f2d3d3fe0f5_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立海绵城市建设和运营维护多元投融资机制，鼓励社会资本参与海绵城市建设和运营维护。
并列两项任务
-/
def check_1dc2b558c1ff_29 : Rule := ⟨"市、县（市、区）人民政府", "建立海绵城市建设和运营维护多元投融资机制", "鼓励社会资本参与海绵城市建设和运营维护", []⟩
theorem rule_1dc2b558c1ff_29 (x : Record) :
    review check_1dc2b558c1ff_29 x = .missing ↔ gap check_1dc2b558c1ff_29 x :=
  missing_iff check_1dc2b558c1ff_29 x
example : tests check_1dc2b558c1ff_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当建立健全海绵城市建设管理工作考核机制，定期组织监督检查和评估。
并列两项任务
-/
def check_1dc2b558c1ff_31 : Rule := ⟨"市、县（市、区）人民政府", "建立健全海绵城市建设管理工作考核机制", "定期组织监督检查和评估", []⟩
theorem rule_1dc2b558c1ff_31 (x : Record) :
    review check_1dc2b558c1ff_31 x = .missing ↔ gap check_1dc2b558c1ff_31 x :=
  missing_iff check_1dc2b558c1ff_31 x
example : tests check_1dc2b558c1ff_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当制定相关政策，加强经费保障，推进矿山生态修复。
并列三项任务
-/
def check_8b5312fe23c7_22 : Rule := ⟨"市、县（市、区）人民政府", "制定相关政策", "加强经费保障", ["推进矿山生态修复"]⟩
theorem rule_8b5312fe23c7_22 (x : Record) :
    review check_8b5312fe23c7_22 x = .missing ↔ gap check_8b5312fe23c7_22 x :=
  missing_iff check_8b5312fe23c7_22 x
example : tests check_8b5312fe23c7_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织开展饮用水水源地保护的科学技术研究，推广使用先进的饮用水水源地保护实用技术。
并列两项任务
-/
def check_915e26d67ffc_8 : Rule := ⟨"市、县（市、区）人民政府", "组织开展饮用水水源地保护的科学技术研究", "推广使用先进的饮用水水源地保护实用技术", []⟩
theorem rule_915e26d67ffc_8 (x : Record) :
    review check_915e26d67ffc_8 x = .missing ↔ gap check_915e26d67ffc_8 x :=
  missing_iff check_915e26d67ffc_8 x
example : tests check_915e26d67ffc_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强饮用水水源地环境综合整治，完善垃圾处理设施，推进垃圾集中处理。
并列三项任务
-/
def check_915e26d67ffc_20 : Rule := ⟨"市、县（市、区）人民政府", "加强饮用水水源地环境综合整治", "完善垃圾处理设施", ["推进垃圾集中处理"]⟩
theorem rule_915e26d67ffc_20 (x : Record) :
    review check_915e26d67ffc_20 x = .missing ↔ gap check_915e26d67ffc_20 x :=
  missing_iff check_915e26d67ffc_20 x
example : tests check_915e26d67ffc_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第二十八条（节选）　生态环境主管部门应当加强对跨行政区域饮用水水源的水质监测，建立重点流域跨界断面饮用水水质保护机制。
并列两项任务
-/
def check_915e26d67ffc_28 : Rule := ⟨"生态环境主管部门", "加强对跨行政区域饮用水水源的水质监测", "建立重点流域跨界断面饮用水水质保护机制", []⟩
theorem rule_915e26d67ffc_28 (x : Record) :
    review check_915e26d67ffc_28 x = .missing ↔ gap check_915e26d67ffc_28 x :=
  missing_iff check_915e26d67ffc_28 x
example : tests check_915e26d67ffc_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
