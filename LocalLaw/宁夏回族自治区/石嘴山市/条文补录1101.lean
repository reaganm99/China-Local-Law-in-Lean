import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第五条（节选）　市、县（区）人民政府应当加强对停车管理工作的组织领导，建立执法联动和统筹协调机制，研究解决停车管理工作中的重大问题。
并列三项任务
-/
def check_7678dc79ca7b_5 : Rule := ⟨"市、县（区）人民政府", "加强对停车管理工作的组织领导", "建立执法联动和统筹协调机制", ["研究解决停车管理工作中的重大问题"]⟩
theorem rule_7678dc79ca7b_5 (x : Record) :
    review check_7678dc79ca7b_5 x = .missing ↔ gap check_7678dc79ca7b_5 x :=
  missing_iff check_7678dc79ca7b_5 x
example : tests check_7678dc79ca7b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本辖区城市区餐厨垃圾管理工作的统筹协调和领导，建立由政府主导、社会参与、市场运作的餐厨垃圾处理机制。
并列两项任务
-/
def check_abb49b143a3f_4 : Rule := ⟨"市、县（区）人民政府", "加强对本辖区城市区餐厨垃圾管理工作的统筹协调和领导", "建立由政府主导、社会参与、市场运作的餐厨垃圾处理机制", []⟩
theorem rule_abb49b143a3f_4 (x : Record) :
    review check_abb49b143a3f_4 x = .missing ↔ gap check_abb49b143a3f_4 x :=
  missing_iff check_abb49b143a3f_4 x
example : tests check_abb49b143a3f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第十五条（节选）　市、县（区）人民政府应当推广清洁能源的生产和使用，鼓励工业企业技术升级改造，发展循环经济。
并列三项任务
-/
def check_cf4631e12b72_15 : Rule := ⟨"市、县（区）人民政府", "推广清洁能源的生产和使用", "鼓励工业企业技术升级改造", ["发展循环经济"]⟩
theorem rule_cf4631e12b72_15 (x : Record) :
    review check_cf4631e12b72_15 x = .missing ↔ gap check_cf4631e12b72_15 x :=
  missing_iff check_cf4631e12b72_15 x
example : tests check_cf4631e12b72_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第十六条（节选）　市、县（区）人民政府应当制定并组织实施煤炭消费总量控制方案和削减目标，鼓励燃用优质煤炭；
并列两项任务
-/
def check_cf4631e12b72_16 : Rule := ⟨"市、县（区）人民政府", "制定并组织实施煤炭消费总量控制方案和削减目标", "鼓励燃用优质煤炭", []⟩
theorem rule_cf4631e12b72_16 (x : Record) :
    review check_cf4631e12b72_16 x = .missing ↔ gap check_cf4631e12b72_16 x :=
  missing_iff check_cf4631e12b72_16 x
example : tests check_cf4631e12b72_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第八条（节选）　市、县（区）人民政府应当加强工业固体废物污染环境防治工作，推广清洁生产技术、支持发展循环经济，加强宣传教育和科学普及，引导公众积极参与工业固体废物污染环境防治。
并列四项任务
-/
def check_5a84f254ab96_8 : Rule := ⟨"市、县（区）人民政府", "加强工业固体废物污染环境防治工作", "推广清洁生产技术、支持发展循环经济", ["加强宣传教育和科学普及", "引导公众积极参与工业固体废物污染环境防治"]⟩
theorem rule_5a84f254ab96_8 (x : Record) :
    review check_5a84f254ab96_8 x = .missing ↔ gap check_5a84f254ab96_8 x :=
  missing_iff check_5a84f254ab96_8 x
example : tests check_5a84f254ab96_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第十一条（节选）　市、县（区）人民政府应当建立健全工业固体废物污染环境防治协调机制，研究、协调解决工业固体废物污染环境防治中的重大问题，组织开展跨部门联合执法。
并列三项任务
-/
def check_5a84f254ab96_11 : Rule := ⟨"市、县（区）人民政府", "建立健全工业固体废物污染环境防治协调机制", "研究、协调解决工业固体废物污染环境防治中的重大问题", ["组织开展跨部门联合执法"]⟩
theorem rule_5a84f254ab96_11 (x : Record) :
    review check_5a84f254ab96_11 x = .missing ↔ gap check_5a84f254ab96_11 x :=
  missing_iff check_5a84f254ab96_11 x
example : tests check_5a84f254ab96_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石嘴山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本辖区文明祭祀工作的领导，研究解决重大问题，统筹保障所需工作经费。
并列三项任务
-/
def check_c60ebdb02dd1_4 : Rule := ⟨"市、县（区）人民政府", "加强对本辖区文明祭祀工作的领导", "研究解决重大问题", ["统筹保障所需工作经费"]⟩
theorem rule_c60ebdb02dd1_4 (x : Record) :
    review check_c60ebdb02dd1_4 x = .missing ↔ gap check_c60ebdb02dd1_4 x :=
  missing_iff check_c60ebdb02dd1_4 x
example : tests check_c60ebdb02dd1_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文节选
第十一条（节选）　市、县（区）人民政府自然资源主管部门应当加强一般湿地动态监测，开展评估和预警工作。
并列两项任务
-/
def check_01a1ca8ec1fb_11 : Rule := ⟨"市、县（区）人民政府自然资源主管部门", "加强一般湿地动态监测", "开展评估和预警工作", []⟩
theorem rule_01a1ca8ec1fb_11 (x : Record) :
    review check_01a1ca8ec1fb_11 x = .missing ↔ gap check_01a1ca8ec1fb_11 x :=
  missing_iff check_01a1ca8ec1fb_11 x
example : tests check_01a1ca8ec1fb_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第四条（节选）　市、县（区）人民政府应当加强饮用水水源的保护，配备安全防护设施和检测设备，保障饮用水水源的安全。
并列三项任务
-/
def check_ee218804171f_4 : Rule := ⟨"市、县（区）人民政府", "加强饮用水水源的保护", "配备安全防护设施和检测设备", ["保障饮用水水源的安全"]⟩
theorem rule_ee218804171f_4 (x : Record) :
    review check_ee218804171f_4 x = .missing ↔ gap check_ee218804171f_4 x :=
  missing_iff check_ee218804171f_4 x
example : tests check_ee218804171f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第二十条（节选）　市、县（区）人民政府应当建立饮用水水源保护工作责任机制，落实饮用水水源安全监管、检查巡查制度，建立水质监测预警预报和应急处置机制，建立饮用水水量、水质信息管理系统。
并列四项任务
-/
def check_ee218804171f_20 : Rule := ⟨"市、县（区）人民政府", "建立饮用水水源保护工作责任机制", "落实饮用水水源安全监管、检查巡查制度", ["建立水质监测预警预报和应急处置机制", "建立饮用水水量、水质信息管理系统"]⟩
theorem rule_ee218804171f_20 (x : Record) :
    review check_ee218804171f_20 x = .missing ↔ gap check_ee218804171f_20 x :=
  missing_iff check_ee218804171f_20 x
example : tests check_ee218804171f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第二十六条（节选）　市、县（区）人民政府交通运输主管部门应当协助有关部门设立饮用水水源保护区内省道、国道、高速公路交通警示标志牌，协助设立水源保护区内市辖公路交通警示标志牌，防范敏感点事故。
并列三项任务
-/
def check_ee218804171f_26 : Rule := ⟨"市、县（区）人民政府交通运输主管部门", "协助有关部门设立饮用水水源保护区内省道、国道、高速公路交通警示标志牌", "协助设立水源保护区内市辖公路交通警示标志牌", ["防范敏感点事故"]⟩
theorem rule_ee218804171f_26 (x : Record) :
    review check_ee218804171f_26 x = .missing ↔ gap check_ee218804171f_26 x :=
  missing_iff check_ee218804171f_26 x
example : tests check_ee218804171f_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
