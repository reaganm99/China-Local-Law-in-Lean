import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第十四条（节选）　市、县（区）人民政府应当支持企业与研究开发机构、高等院校、行业协会共建产学研用融合的科技创新平台和公共技术服务平台，开展原创性引领性科技攻关、产业关键核心技术攻关和重大创新产品研发；
并列两项任务
-/
def check_d43d648e1cc1_14 : Rule := ⟨"市、县（区）人民政府", "支持企业与研究开发机构、高等院校、行业协会共建产学研用融合的科技创新平台和公共技术服务平台", "开展原创性引领性科技攻关、产业关键核心技术攻关和重大创新产品研发", []⟩
theorem rule_d43d648e1cc1_14 (x : Record) :
    review check_d43d648e1cc1_14 x = .missing ↔ gap check_d43d648e1cc1_14 x :=
  missing_iff check_d43d648e1cc1_14 x
example : tests check_d43d648e1cc1_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第二十一条（节选）　市人民政府应当制定政商交往负面清单并向社会公开发布，构建亲清政商关系。
并列两项任务
-/
def check_d43d648e1cc1_21 : Rule := ⟨"市人民政府", "制定政商交往负面清单并向社会公开发布", "构建亲清政商关系", []⟩
theorem rule_d43d648e1cc1_21 (x : Record) :
    review check_d43d648e1cc1_21 x = .missing ↔ gap check_d43d648e1cc1_21 x :=
  missing_iff check_d43d648e1cc1_21 x
example : tests check_d43d648e1cc1_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第六条（节选）　市、县级人民政府应当支持城乡污水处理科学技术研究，鼓励在城乡污水处理中采用先进适用的新技术、新材料、新工艺、新设备，促进污水的再生利用和污泥的资源化利用，提高城乡污水处理水平和能力。
并列四项任务
-/
def check_fde7b61664bb_6 : Rule := ⟨"市、县级人民政府", "支持城乡污水处理科学技术研究", "鼓励在城乡污水处理中采用先进适用的新技术、新材料、新工艺、新设备", ["促进污水的再生利用和污泥的资源化利用", "提高城乡污水处理水平和能力"]⟩
theorem rule_fde7b61664bb_6 (x : Record) :
    review check_fde7b61664bb_6 x = .missing ↔ gap check_fde7b61664bb_6 x :=
  missing_iff check_fde7b61664bb_6 x
example : tests check_fde7b61664bb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第四条（节选）　市、县级人民政府应当制定并组织实施城市道路交通安全管理规划，加强城市综合交通体系建设，优化城市路网结构，完善快速路、主干路、次干路、支路级配，提高城市路网通达性，保障城市道路交通管理工作与经济社会发展相适应。
并列六项任务
-/
def check_489506208185_4 : Rule := ⟨"市、县级人民政府", "制定并组织实施城市道路交通安全管理规划", "加强城市综合交通体系建设", ["优化城市路网结构", "完善快速路、主干路、次干路、支路级配", "提高城市路网通达性", "保障城市道路交通管理工作与经济社会发展相适应"]⟩
theorem rule_489506208185_4 (x : Record) :
    review check_489506208185_4 x = .missing ↔ gap check_489506208185_4 x :=
  missing_iff check_489506208185_4 x
example : tests check_489506208185_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第八条（节选）　市、县级人民政府应当加强城市街区规划和建设，组织有关部门对城区支路、小街、窄巷等容易引起交通拥堵的路段进行拓宽、改造，完善区域道路微循环交通系统。
并列三项任务
-/
def check_489506208185_8 : Rule := ⟨"市、县级人民政府", "加强城市街区规划和建设", "组织有关部门对城区支路、小街、窄巷等容易引起交通拥堵的路段进行拓宽、改造", ["完善区域道路微循环交通系统"]⟩
theorem rule_489506208185_8 (x : Record) :
    review check_489506208185_8 x = .missing ↔ gap check_489506208185_8 x :=
  missing_iff check_489506208185_8 x
example : tests check_489506208185_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第三十五条（节选）　市、县级人民政府应当组织公安机关、交通运输、城市管理行政执法、市场监督管理等部门建立联合执法机制，依法查处违法从事道路运输经营、违法占用道路、违法停放车辆、违法销售电动车等行为，整治城市道路交通秩序相关突出问题。
并列三项任务
-/
def check_489506208185_35 : Rule := ⟨"市、县级人民政府", "组织公安机关、交通运输、城市管理行政执法、市场监督管理等部门建立联合执法机制", "依法查处违法从事道路运输经营、违法占用道路、违法停放车辆、违法销售电动车等行为", ["整治城市道路交通秩序相关突出问题"]⟩
theorem rule_489506208185_35 (x : Record) :
    review check_489506208185_35 x = .missing ↔ gap check_489506208185_35 x :=
  missing_iff check_489506208185_35 x
example : tests check_489506208185_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第四条（节选）　市、县级人民政府应当加强对扬尘污染防治工作的领导，制定扬尘污染防治年度实施计划，建立健全扬尘污染防治统筹协调、信息共享、长效管理和资金投入保障机制，组织开展重污染天气应对工作，协调跨区域扬尘污染防治工作。
并列五项任务
-/
def check_8e7a61b3b04c_4 : Rule := ⟨"市、县级人民政府", "加强对扬尘污染防治工作的领导", "制定扬尘污染防治年度实施计划", ["建立健全扬尘污染防治统筹协调、信息共享、长效管理和资金投入保障机制", "组织开展重污染天气应对工作", "协调跨区域扬尘污染防治工作"]⟩
theorem rule_8e7a61b3b04c_4 (x : Record) :
    review check_8e7a61b3b04c_4 x = .missing ↔ gap check_8e7a61b3b04c_4 x :=
  missing_iff check_8e7a61b3b04c_4 x
example : tests check_8e7a61b3b04c_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第二十五条（节选）　卫生健康主管部门、医疗卫生机构应当加强医务人员职业道德建设，宣传引导文明行医、文明就医，维护公平有序、方便快捷的就医环境。
并列三项任务
-/
def check_fcefaa2f431f_25 : Rule := ⟨"卫生健康主管部门、医疗卫生机构", "加强医务人员职业道德建设", "宣传引导文明行医、文明就医", ["维护公平有序、方便快捷的就医环境"]⟩
theorem rule_fcefaa2f431f_25 (x : Record) :
    review check_fcefaa2f431f_25 x = .missing ↔ gap check_fcefaa2f431f_25 x :=
  missing_iff check_fcefaa2f431f_25 x
example : tests check_fcefaa2f431f_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文节选
第十一条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当开展保护环境、安全燃放烟花爆竹的宣传教育，协助做好烟花爆竹燃放管理工作。
并列两项任务
-/
def check_7226f18ca2a7_11 : Rule := ⟨"国家机关、人民团体、企业事业单位以及其他组织", "开展保护环境、安全燃放烟花爆竹的宣传教育", "协助做好烟花爆竹燃放管理工作", []⟩
theorem rule_7226f18ca2a7_11 (x : Record) :
    review check_7226f18ca2a7_11 x = .missing ↔ gap check_7226f18ca2a7_11 x :=
  missing_iff check_7226f18ca2a7_11 x
example : tests check_7226f18ca2a7_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第二十五条（节选）　市、县级人民政府应当统筹本行政区域内石窟资源的综合利用，推动石窟博物馆、石窟数据库以及数字化展示系统建设，支持石窟文化的挖掘、研究、宣传，促进石窟文化走进大众文化生活，发挥石窟的社会经济效益。
并列五项任务
-/
def check_8a715ae5fc2c_25 : Rule := ⟨"市、县级人民政府", "统筹本行政区域内石窟资源的综合利用", "推动石窟博物馆、石窟数据库以及数字化展示系统建设", ["支持石窟文化的挖掘、研究、宣传", "促进石窟文化走进大众文化生活", "发挥石窟的社会经济效益"]⟩
theorem rule_8a715ae5fc2c_25 (x : Record) :
    review check_8a715ae5fc2c_25 x = .missing ↔ gap check_8a715ae5fc2c_25 x :=
  missing_iff check_8a715ae5fc2c_25 x
example : tests check_8a715ae5fc2c_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
