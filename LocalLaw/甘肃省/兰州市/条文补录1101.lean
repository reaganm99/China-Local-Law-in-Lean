import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第十九条（节选）　学生监护人应当加强对学生的安全教育，落实安全保护措施，做好学生上学、放学途中人身安全保护工作。
并列三项任务
-/
def check_96a78d067c72_19 : Rule := ⟨"学生监护人", "加强对学生的安全教育", "落实安全保护措施", ["做好学生上学、放学途中人身安全保护工作"]⟩
theorem rule_96a78d067c72_19 (x : Record) :
    review check_96a78d067c72_19 x = .missing ↔ gap check_96a78d067c72_19 x :=
  missing_iff check_96a78d067c72_19 x
example : tests check_96a78d067c72_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第二十四条（节选）　市、县人民政府应当制定古梨树利用扶持政策，保护和改善古梨树生长的生态环境；
并列两项任务
-/
def check_452a65d7b3fd_24 : Rule := ⟨"市、县人民政府", "制定古梨树利用扶持政策", "保护和改善古梨树生长的生态环境", []⟩
theorem rule_452a65d7b3fd_24 (x : Record) :
    review check_452a65d7b3fd_24 x = .missing ↔ gap check_452a65d7b3fd_24 x :=
  missing_iff check_452a65d7b3fd_24 x
example : tests check_452a65d7b3fd_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第八条（节选）　市、县（区）人民政府及其相关部门应当鼓励研究、开发、应用和推广供水节水新技术、新工艺、新材料、新设备，提高供水工作的区域化、信息化、智能化水平。
并列两项任务
-/
def check_e6bc8387b3b0_8 : Rule := ⟨"市、县（区）人民政府及其相关部门", "鼓励研究、开发、应用和推广供水节水新技术、新工艺、新材料、新设备", "提高供水工作的区域化、信息化、智能化水平", []⟩
theorem rule_e6bc8387b3b0_8 (x : Record) :
    review check_e6bc8387b3b0_8 x = .missing ↔ gap check_e6bc8387b3b0_8 x :=
  missing_iff check_e6bc8387b3b0_8 x
example : tests check_e6bc8387b3b0_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第三十八条（节选）　市、县（区）供热用热行政主管部门和市供热用热管理机构应当制定更新改造的总体规划和年度计划，督促供热单位做好更新改造工作。
并列两项任务
-/
def check_196f303b1151_38 : Rule := ⟨"市、县（区）供热用热行政主管部门和市供热用热管理机构", "制定更新改造的总体规划和年度计划", "督促供热单位做好更新改造工作", []⟩
theorem rule_196f303b1151_38 (x : Record) :
    review check_196f303b1151_38 x = .missing ↔ gap check_196f303b1151_38 x :=
  missing_iff check_196f303b1151_38 x
example : tests check_196f303b1151_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第七条（节选）　市、县（区）人民政府应当建立完善基本养老服务体系，推动智慧养老服务事业发展。
并列两项任务
-/
def check_e0f019f0edb5_7 : Rule := ⟨"市、县（区）人民政府", "建立完善基本养老服务体系", "推动智慧养老服务事业发展", []⟩
theorem rule_e0f019f0edb5_7 (x : Record) :
    review check_e0f019f0edb5_7 x = .missing ↔ gap check_e0f019f0edb5_7 x :=
  missing_iff check_e0f019f0edb5_7 x
example : tests check_e0f019f0edb5_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第九条（节选）　市、县（区）人民政府相关部门应当加强老年健康促进，推广老年人健康生活理念和方式。
并列两项任务
-/
def check_e0f019f0edb5_9 : Rule := ⟨"市、县（区）人民政府相关部门", "加强老年健康促进", "推广老年人健康生活理念和方式", []⟩
theorem rule_e0f019f0edb5_9 (x : Record) :
    review check_e0f019f0edb5_9 x = .missing ↔ gap check_e0f019f0edb5_9 x :=
  missing_iff check_e0f019f0edb5_9 x
example : tests check_e0f019f0edb5_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第十八条（节选）　市、县（区）人民政府应当推动农村养老服务设施均衡布局，加强农村养老服务和管理人才队伍建设，提高职业化、专业化水平。
并列三项任务
-/
def check_e0f019f0edb5_18 : Rule := ⟨"市、县（区）人民政府", "推动农村养老服务设施均衡布局", "加强农村养老服务和管理人才队伍建设", ["提高职业化、专业化水平"]⟩
theorem rule_e0f019f0edb5_18 (x : Record) :
    review check_e0f019f0edb5_18 x = .missing ↔ gap check_e0f019f0edb5_18 x :=
  missing_iff check_e0f019f0edb5_18 x
example : tests check_e0f019f0edb5_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第三十一条（节选）　民政部门应当督促养老机构实施安置方案，指导其妥善安置老年人。
并列两项任务
-/
def check_e0f019f0edb5_31 : Rule := ⟨"民政部门", "督促养老机构实施安置方案", "指导其妥善安置老年人", []⟩
theorem rule_e0f019f0edb5_31 (x : Record) :
    review check_e0f019f0edb5_31 x = .missing ↔ gap check_e0f019f0edb5_31 x :=
  missing_iff check_e0f019f0edb5_31 x
example : tests check_e0f019f0edb5_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第六十一条（节选）　市、县（区）民政部门应当建立健全养老服务行业信用评价体系，公布养老服务机构信用信息，接受社会查询。
并列三项任务
-/
def check_e0f019f0edb5_61 : Rule := ⟨"市、县（区）民政部门", "建立健全养老服务行业信用评价体系", "公布养老服务机构信用信息", ["接受社会查询"]⟩
theorem rule_e0f019f0edb5_61 (x : Record) :
    review check_e0f019f0edb5_61 x = .missing ↔ gap check_e0f019f0edb5_61 x :=
  missing_iff check_e0f019f0edb5_61 x
example : tests check_e0f019f0edb5_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第三十五条（节选）　市、县（区）人民政府应当建立和完善公共汽车客运票制票价与经营者运营成本、政府补贴的联动机制，完善多层次、差别化的公共汽车客运票价体系。
并列两项任务
-/
def check_22902c37acd9_35 : Rule := ⟨"市、县（区）人民政府", "建立和完善公共汽车客运票制票价与经营者运营成本、政府补贴的联动机制", "完善多层次、差别化的公共汽车客运票价体系", []⟩
theorem rule_22902c37acd9_35 (x : Record) :
    review check_22902c37acd9_35 x = .missing ↔ gap check_22902c37acd9_35 x :=
  missing_iff check_22902c37acd9_35 x
example : tests check_22902c37acd9_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第三十七条（节选）　市、县（区）人民政府应当制定不同年龄段的老年人、残疾人、中小学生等特殊人员乘坐公共汽车客运车辆的优惠政策，明确优惠乘车的条件、范围、标准以及凭证办理程序。
并列两项任务
-/
def check_22902c37acd9_37 : Rule := ⟨"市、县（区）人民政府", "制定不同年龄段的老年人、残疾人、中小学生等特殊人员乘坐公共汽车客运车辆的优惠政策", "明确优惠乘车的条件、范围、标准以及凭证办理程序", []⟩
theorem rule_22902c37acd9_37 (x : Record) :
    review check_22902c37acd9_37 x = .missing ↔ gap check_22902c37acd9_37 x :=
  missing_iff check_22902c37acd9_37 x
example : tests check_22902c37acd9_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第三十九条（节选）　市、县（区）人民政府及其交通运输等相关部门和公共汽车客运经营者应当建立公共汽车客运从业人员工资保障机制和工资正常增长机制，保障其收入与本市经济社会发展水平相适应。
并列两项任务
-/
def check_22902c37acd9_39 : Rule := ⟨"市、县（区）人民政府及其交通运输等相关部门和公共汽车客运经营者", "建立公共汽车客运从业人员工资保障机制和工资正常增长机制", "保障其收入与本市经济社会发展水平相适应", []⟩
theorem rule_22902c37acd9_39 (x : Record) :
    review check_22902c37acd9_39 x = .missing ↔ gap check_22902c37acd9_39 x :=
  missing_iff check_22902c37acd9_39 x
example : tests check_22902c37acd9_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第十三条（节选）　市、县（区）人民政府应当加强安全生产标准化建设，鼓励将安全生产标准等级评定结果作为信用评价和分级分类监管的重要依据。
并列两项任务
-/
def check_8329ec8dcfcf_13 : Rule := ⟨"市、县（区）人民政府", "加强安全生产标准化建设", "鼓励将安全生产标准等级评定结果作为信用评价和分级分类监管的重要依据", []⟩
theorem rule_8329ec8dcfcf_13 (x : Record) :
    review check_8329ec8dcfcf_13 x = .missing ↔ gap check_8329ec8dcfcf_13 x :=
  missing_iff check_8329ec8dcfcf_13 x
example : tests check_8329ec8dcfcf_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当优化消防设施布局，推动县（区）、乡（镇）、街道消防救援站点建设。
并列两项任务
-/
def check_8329ec8dcfcf_18 : Rule := ⟨"市、县（区）人民政府及其有关部门", "优化消防设施布局", "推动县（区）、乡（镇）、街道消防救援站点建设", []⟩
theorem rule_8329ec8dcfcf_18 (x : Record) :
    review check_8329ec8dcfcf_18 x = .missing ↔ gap check_8329ec8dcfcf_18 x :=
  missing_iff check_8329ec8dcfcf_18 x
example : tests check_8329ec8dcfcf_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第二十一条（节选）　负有安全监督管理职责的部门应当编制本行业、领域安全风险辨识评估标准，指导、督促生产经营单位落实安全风险分级管控责任。
并列两项任务
-/
def check_8329ec8dcfcf_21 : Rule := ⟨"负有安全监督管理职责的部门", "编制本行业、领域安全风险辨识评估标准", "指导、督促生产经营单位落实安全风险分级管控责任", []⟩
theorem rule_8329ec8dcfcf_21 (x : Record) :
    review check_8329ec8dcfcf_21 x = .missing ↔ gap check_8329ec8dcfcf_21 x :=
  missing_iff check_8329ec8dcfcf_21 x
example : tests check_8329ec8dcfcf_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第二十二条（节选）　企业事业单位和其他生产经营单位应当编制本单位的安全风险清单，明确管控责任，落实管控措施。
并列三项任务
-/
def check_8329ec8dcfcf_22 : Rule := ⟨"企业事业单位和其他生产经营单位", "编制本单位的安全风险清单", "明确管控责任", ["落实管控措施"]⟩
theorem rule_8329ec8dcfcf_22 (x : Record) :
    review check_8329ec8dcfcf_22 x = .missing ↔ gap check_8329ec8dcfcf_22 x :=
  missing_iff check_8329ec8dcfcf_22 x
example : tests check_8329ec8dcfcf_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第二十六条（节选）　生产经营单位应当建立安全风险分级管控制度，明确管控人员和管控责任，落实相应的安全风险管控措施。
并列三项任务
-/
def check_8329ec8dcfcf_26 : Rule := ⟨"生产经营单位", "建立安全风险分级管控制度", "明确管控人员和管控责任", ["落实相应的安全风险管控措施"]⟩
theorem rule_8329ec8dcfcf_26 (x : Record) :
    review check_8329ec8dcfcf_26 x = .missing ↔ gap check_8329ec8dcfcf_26 x :=
  missing_iff check_8329ec8dcfcf_26 x
example : tests check_8329ec8dcfcf_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第二十七条（节选）　市、县（区）人民政府及其有关部门应当建立健全安全隐患排查治理机制，制定城市安全隐患排查治理规范，建立城市重大安全隐患治理联席会议制度，督促生产经营单位开展安全隐患排查治理工作。
并列四项任务
-/
def check_8329ec8dcfcf_27 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立健全安全隐患排查治理机制", "制定城市安全隐患排查治理规范", ["建立城市重大安全隐患治理联席会议制度", "督促生产经营单位开展安全隐患排查治理工作"]⟩
theorem rule_8329ec8dcfcf_27 (x : Record) :
    review check_8329ec8dcfcf_27 x = .missing ↔ gap check_8329ec8dcfcf_27 x :=
  missing_iff check_8329ec8dcfcf_27 x
example : tests check_8329ec8dcfcf_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第二十九条（节选）　市、县（区）人民政府及其有关部门应当建立健全气象灾害防御联动协调机制，强化气象预警先导作用。
并列两项任务
-/
def check_8329ec8dcfcf_29 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立健全气象灾害防御联动协调机制", "强化气象预警先导作用", []⟩
theorem rule_8329ec8dcfcf_29 (x : Record) :
    review check_8329ec8dcfcf_29 x = .missing ↔ gap check_8329ec8dcfcf_29 x :=
  missing_iff check_8329ec8dcfcf_29 x
example : tests check_8329ec8dcfcf_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第三十六条（节选）　市、县（区）人民政府住房和城乡建设主管部门应当建设城镇房屋、农村房屋综合管理信息平台，推进信息共享，建立健全全过程监管机制。
并列三项任务
-/
def check_8329ec8dcfcf_36 : Rule := ⟨"市、县（区）人民政府住房和城乡建设主管部门", "建设城镇房屋、农村房屋综合管理信息平台", "推进信息共享", ["建立健全全过程监管机制"]⟩
theorem rule_8329ec8dcfcf_36 (x : Record) :
    review check_8329ec8dcfcf_36 x = .missing ↔ gap check_8329ec8dcfcf_36 x :=
  missing_iff check_8329ec8dcfcf_36 x
example : tests check_8329ec8dcfcf_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第三十八条（节选）　县（区）人民政府应当加强对属地餐饮企业燃气使用安全管理，督促安装可燃气体报警装置。
并列两项任务
-/
def check_8329ec8dcfcf_38 : Rule := ⟨"县（区）人民政府", "加强对属地餐饮企业燃气使用安全管理", "督促安装可燃气体报警装置", []⟩
theorem rule_8329ec8dcfcf_38 (x : Record) :
    review check_8329ec8dcfcf_38 x = .missing ↔ gap check_8329ec8dcfcf_38 x :=
  missing_iff check_8329ec8dcfcf_38 x
example : tests check_8329ec8dcfcf_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第四十八条（节选）　县（区）人民政府应当建立健全网格员制度，确定网格员工作职责、网格边界、人员组成等事宜。
并列两项任务
-/
def check_8329ec8dcfcf_48 : Rule := ⟨"县（区）人民政府", "建立健全网格员制度", "确定网格员工作职责、网格边界、人员组成等事宜", []⟩
theorem rule_8329ec8dcfcf_48 (x : Record) :
    review check_8329ec8dcfcf_48 x = .missing ↔ gap check_8329ec8dcfcf_48 x :=
  missing_iff check_8329ec8dcfcf_48 x
example : tests check_8329ec8dcfcf_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第五十三条（节选）　市、县（区）人民政府应当建立城市安全发展智库，健全辅助决策机制。
并列两项任务
-/
def check_8329ec8dcfcf_53 : Rule := ⟨"市、县（区）人民政府", "建立城市安全发展智库", "健全辅助决策机制", []⟩
theorem rule_8329ec8dcfcf_53 (x : Record) :
    review check_8329ec8dcfcf_53 x = .missing ↔ gap check_8329ec8dcfcf_53 x :=
  missing_iff check_8329ec8dcfcf_53 x
example : tests check_8329ec8dcfcf_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第五十八条（节选）　市、县（区）人民政府及其有关部门应当建立健全统一指挥和多部门协同的城市应急响应处置机制，建立联动互通的应急救援指挥平台和突发事件预警信息发布系统，完善应急信息报告制度。
并列三项任务
-/
def check_8329ec8dcfcf_58 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立健全统一指挥和多部门协同的城市应急响应处置机制", "建立联动互通的应急救援指挥平台和突发事件预警信息发布系统", ["完善应急信息报告制度"]⟩
theorem rule_8329ec8dcfcf_58 (x : Record) :
    review check_8329ec8dcfcf_58 x = .missing ↔ gap check_8329ec8dcfcf_58 x :=
  missing_iff check_8329ec8dcfcf_58 x
example : tests check_8329ec8dcfcf_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第六十条（节选）　市、县（区）人民政府应当整合应急资源，支持和保障综合性应急救援队伍。
并列两项任务
-/
def check_8329ec8dcfcf_60 : Rule := ⟨"市、县（区）人民政府", "整合应急资源", "支持和保障综合性应急救援队伍", []⟩
theorem rule_8329ec8dcfcf_60 (x : Record) :
    review check_8329ec8dcfcf_60 x = .missing ↔ gap check_8329ec8dcfcf_60 x :=
  missing_iff check_8329ec8dcfcf_60 x
example : tests check_8329ec8dcfcf_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第六十四条（节选）　负有安全监督管理职责的部门应当加强对本行业、领域安全工作的指导，督促企业事业单位和其他生产经营单位执行安全标准、管理规范，并督促落实。
并列三项任务
-/
def check_8329ec8dcfcf_64 : Rule := ⟨"负有安全监督管理职责的部门", "加强对本行业、领域安全工作的指导", "督促企业事业单位和其他生产经营单位执行安全标准、管理规范", ["并督促落实"]⟩
theorem rule_8329ec8dcfcf_64 (x : Record) :
    review check_8329ec8dcfcf_64 x = .missing ↔ gap check_8329ec8dcfcf_64 x :=
  missing_iff check_8329ec8dcfcf_64 x
example : tests check_8329ec8dcfcf_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第六十五条（节选）　负有安全监督管理职责的部门应当建立健全重大危险源备案制度，加强对重大危险源的监督管理工作。
并列两项任务
-/
def check_8329ec8dcfcf_65 : Rule := ⟨"负有安全监督管理职责的部门", "建立健全重大危险源备案制度", "加强对重大危险源的监督管理工作", []⟩
theorem rule_8329ec8dcfcf_65 (x : Record) :
    review check_8329ec8dcfcf_65 x = .missing ↔ gap check_8329ec8dcfcf_65 x :=
  missing_iff check_8329ec8dcfcf_65 x
example : tests check_8329ec8dcfcf_65 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第六十八条（节选）　市、县（区）人民政府应当推动应急管理综合行政执法改革，提高城市安全监管执法实效。
并列两项任务
-/
def check_8329ec8dcfcf_68 : Rule := ⟨"市、县（区）人民政府", "推动应急管理综合行政执法改革", "提高城市安全监管执法实效", []⟩
theorem rule_8329ec8dcfcf_68 (x : Record) :
    review check_8329ec8dcfcf_68 x = .missing ↔ gap check_8329ec8dcfcf_68 x :=
  missing_iff check_8329ec8dcfcf_68 x
example : tests check_8329ec8dcfcf_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第七十条（节选）　市、县（区）人民政府应当加快推进安全信用体系建设，强化失信惩戒和守信激励，明确和落实对有关单位及人员的惩戒和激励措施，落实安全管理领域社会信用管理制度。
并列四项任务
-/
def check_8329ec8dcfcf_70 : Rule := ⟨"市、县（区）人民政府", "加快推进安全信用体系建设", "强化失信惩戒和守信激励", ["明确和落实对有关单位及人员的惩戒和激励措施", "落实安全管理领域社会信用管理制度"]⟩
theorem rule_8329ec8dcfcf_70 (x : Record) :
    review check_8329ec8dcfcf_70 x = .missing ↔ gap check_8329ec8dcfcf_70 x :=
  missing_iff check_8329ec8dcfcf_70 x
example : tests check_8329ec8dcfcf_70 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第七条（节选）　市、县（区）人民政府应当推进生态治理，加强防护林带和城市园林绿化建设，提高绿化水平，扩大水域面积，改善大气环境质量。
并列五项任务
-/
def check_50618bb65177_7 : Rule := ⟨"市、县（区）人民政府", "推进生态治理", "加强防护林带和城市园林绿化建设", ["提高绿化水平", "扩大水域面积", "改善大气环境质量"]⟩
theorem rule_50618bb65177_7 (x : Record) :
    review check_50618bb65177_7 x = .missing ↔ gap check_50618bb65177_7 x :=
  missing_iff check_50618bb65177_7 x
example : tests check_50618bb65177_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第九条（节选）　党政机关、群团组织、企业事业单位和社会组织应当建立健全本单位文明城市建设促进工作机制，推进文明单位创建工作，落实文明城市建设促进工作任务。
并列三项任务
-/
def check_24ab4220355f_9 : Rule := ⟨"党政机关、群团组织、企业事业单位和社会组织", "建立健全本单位文明城市建设促进工作机制", "推进文明单位创建工作", ["落实文明城市建设促进工作任务"]⟩
theorem rule_24ab4220355f_9 (x : Record) :
    review check_24ab4220355f_9 x = .missing ↔ gap check_24ab4220355f_9 x :=
  missing_iff check_24ab4220355f_9 x
example : tests check_24ab4220355f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门应当实施城市更新行动，推进城市功能品质持续提升。
并列两项任务
-/
def check_24ab4220355f_10 : Rule := ⟨"市、县（区）人民政府及其有关部门", "实施城市更新行动", "推进城市功能品质持续提升", []⟩
theorem rule_24ab4220355f_10 (x : Record) :
    review check_24ab4220355f_10 x = .missing ↔ gap check_24ab4220355f_10 x :=
  missing_iff check_24ab4220355f_10 x
example : tests check_24ab4220355f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第十三条（节选）　市、县（区）人民政府及其有关部门应当加强对大气环境、水环境、土壤环境、声环境质量建设管理和固体废物污染环境防治的监督管理，加强绿色环保宣传教育，引导全社会树立生态文明意识，倡导简约适度、绿色低碳的生活方式。
并列四项任务
-/
def check_24ab4220355f_13 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强对大气环境、水环境、土壤环境、声环境质量建设管理和固体废物污染环境防治的监督管理", "加强绿色环保宣传教育", ["引导全社会树立生态文明意识", "倡导简约适度、绿色低碳的生活方式"]⟩
theorem rule_24ab4220355f_13 (x : Record) :
    review check_24ab4220355f_13 x = .missing ↔ gap check_24ab4220355f_13 x :=
  missing_iff check_24ab4220355f_13 x
example : tests check_24ab4220355f_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门应当加强城市绿化建设，健全绿化管理制度，提升南北两山生态品质，推进城市公园、湿地和生态廊道建设，强化附属绿地管理，提升城区绿化覆盖率。
并列六项任务
-/
def check_24ab4220355f_15 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强城市绿化建设", "健全绿化管理制度", ["提升南北两山生态品质", "推进城市公园、湿地和生态廊道建设", "强化附属绿地管理", "提升城区绿化覆盖率"]⟩
theorem rule_24ab4220355f_15 (x : Record) :
    review check_24ab4220355f_15 x = .missing ↔ gap check_24ab4220355f_15 x :=
  missing_iff check_24ab4220355f_15 x
example : tests check_24ab4220355f_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第十六条（节选）　市、县（区）人民政府及其有关部门应当整合资源，发挥整体功能，加强黄河风情线大景区生态环境保护与修复，保障黄河生态安全。
并列四项任务
-/
def check_24ab4220355f_16 : Rule := ⟨"市、县（区）人民政府及其有关部门", "整合资源", "发挥整体功能", ["加强黄河风情线大景区生态环境保护与修复", "保障黄河生态安全"]⟩
theorem rule_24ab4220355f_16 (x : Record) :
    review check_24ab4220355f_16 x = .missing ↔ gap check_24ab4220355f_16 x :=
  missing_iff check_24ab4220355f_16 x
example : tests check_24ab4220355f_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当加强食品、药品安全监督管理工作，建立健全食品、药品生产、流通、消费全过程的监督检查制度、隐患排查治理机制和信息共享机制。
并列两项任务
-/
def check_24ab4220355f_18 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强食品、药品安全监督管理工作", "建立健全食品、药品生产、流通、消费全过程的监督检查制度、隐患排查治理机制和信息共享机制", []⟩
theorem rule_24ab4220355f_18 (x : Record) :
    review check_24ab4220355f_18 x = .missing ↔ gap check_24ab4220355f_18 x :=
  missing_iff check_24ab4220355f_18 x
example : tests check_24ab4220355f_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第二十条（节选）　市、县（区）人民政府及其有关部门应当加强就业促进工作，完善公共就业服务体系。
并列两项任务
-/
def check_24ab4220355f_20 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强就业促进工作", "完善公共就业服务体系", []⟩
theorem rule_24ab4220355f_20 (x : Record) :
    review check_24ab4220355f_20 x = .missing ↔ gap check_24ab4220355f_20 x :=
  missing_iff check_24ab4220355f_20 x
example : tests check_24ab4220355f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第二十一条（节选）　市、县（区）人民政府及其有关部门应当推进城乡公共文化服务体系一体建设，加强文化服务和文化设施供给，完善公共文化设施免费开放的保障机制。
并列三项任务
-/
def check_24ab4220355f_21 : Rule := ⟨"市、县（区）人民政府及其有关部门", "推进城乡公共文化服务体系一体建设", "加强文化服务和文化设施供给", ["完善公共文化设施免费开放的保障机制"]⟩
theorem rule_24ab4220355f_21 (x : Record) :
    review check_24ab4220355f_21 x = .missing ↔ gap check_24ab4220355f_21 x :=
  missing_iff check_24ab4220355f_21 x
example : tests check_24ab4220355f_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第二十八条（节选）　市、县（区）人民政府及其有关部门应当加强法治宣传教育，开展群众性法治文化活动，提高法治宣传教育的普及率和全民法治意识。
并列三项任务
-/
def check_24ab4220355f_28 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强法治宣传教育", "开展群众性法治文化活动", ["提高法治宣传教育的普及率和全民法治意识"]⟩
theorem rule_24ab4220355f_28 (x : Record) :
    review check_24ab4220355f_28 x = .missing ↔ gap check_24ab4220355f_28 x :=
  missing_iff check_24ab4220355f_28 x
example : tests check_24ab4220355f_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第四条（节选）　市、县(区)人民政府应当组织相关管理部门，制定无公害蔬菜质量安全年度监督管理计划，并组织开展工作。
并列三项任务
-/
def check_903d833d992e_4 : Rule := ⟨"市、县(区)人民政府", "组织相关管理部门", "制定无公害蔬菜质量安全年度监督管理计划", ["并组织开展工作"]⟩
theorem rule_903d833d992e_4 (x : Record) :
    review check_903d833d992e_4 x = .missing ↔ gap check_903d833d992e_4 x :=
  missing_iff check_903d833d992e_4 x
example : tests check_903d833d992e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第五条（节选）　市、县（区）人民政府应当支持无公害蔬菜的科学技术研究,推行科学的质量安全管理方法，推广标准化生产技术。
并列两项任务
-/
def check_903d833d992e_5 : Rule := ⟨"市、县（区）人民政府", "支持无公害蔬菜的科学技术研究,推行科学的质量安全管理方法", "推广标准化生产技术", []⟩
theorem rule_903d833d992e_5 (x : Record) :
    review check_903d833d992e_5 x = .missing ↔ gap check_903d833d992e_5 x :=
  missing_iff check_903d833d992e_5 x
example : tests check_903d833d992e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第六条（节选）　市、县（区）人民政府及有关部门应当加强无公害蔬菜质量安全知识宣传，提高公众的质量安全意识，保障消费安全。
并列三项任务
-/
def check_903d833d992e_6 : Rule := ⟨"市、县（区）人民政府及有关部门", "加强无公害蔬菜质量安全知识宣传", "提高公众的质量安全意识", ["保障消费安全"]⟩
theorem rule_903d833d992e_6 (x : Record) :
    review check_903d833d992e_6 x = .missing ↔ gap check_903d833d992e_6 x :=
  missing_iff check_903d833d992e_6 x
example : tests check_903d833d992e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第十六条（节选）　市、县（区）农业行政主管部门应当建立健全农业投入品的安全使用制度，指导、监督无公害蔬菜生产者按照规定使用农药、肥料、植物生长调节剂等农业投入品。
并列两项任务
-/
def check_903d833d992e_16 : Rule := ⟨"市、县（区）农业行政主管部门", "建立健全农业投入品的安全使用制度", "指导、监督无公害蔬菜生产者按照规定使用农药、肥料、植物生长调节剂等农业投入品", []⟩
theorem rule_903d833d992e_16 (x : Record) :
    review check_903d833d992e_16 x = .missing ↔ gap check_903d833d992e_16 x :=
  missing_iff check_903d833d992e_16 x
example : tests check_903d833d992e_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第四条（节选）　市、县（区）人民政府应当建立机动车排气污染防治工作协调机制，协调处理污染防治工作中的重大问题。
并列两项任务
-/
def check_cb1297de6897_4 : Rule := ⟨"市、县（区）人民政府", "建立机动车排气污染防治工作协调机制", "协调处理污染防治工作中的重大问题", []⟩
theorem rule_cb1297de6897_4 (x : Record) :
    review check_cb1297de6897_4 x = .missing ↔ gap check_cb1297de6897_4 x :=
  missing_iff check_cb1297de6897_4 x
example : tests check_cb1297de6897_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当加强机动车排气污染防治法律、法规宣传教育，倡导文明交通、绿色出行。
并列两项任务
-/
def check_cb1297de6897_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强机动车排气污染防治法律、法规宣传教育", "倡导文明交通、绿色出行", []⟩
theorem rule_cb1297de6897_6 (x : Record) :
    review check_cb1297de6897_6 x = .missing ↔ gap check_cb1297de6897_6 x :=
  missing_iff check_cb1297de6897_6 x
example : tests check_cb1297de6897_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第十一条（节选）　市、县（区）人民政府应当建立气象灾害信息共享制度，加强对气象灾害信息资源的综合开发利用。
并列两项任务
-/
def check_dd3e8bf2a08b_11 : Rule := ⟨"市、县（区）人民政府", "建立气象灾害信息共享制度", "加强对气象灾害信息资源的综合开发利用", []⟩
theorem rule_dd3e8bf2a08b_11 (x : Record) :
    review check_dd3e8bf2a08b_11 x = .missing ↔ gap check_dd3e8bf2a08b_11 x :=
  missing_iff check_dd3e8bf2a08b_11 x
example : tests check_dd3e8bf2a08b_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第十九条（节选）　市、县（区）气象主管机构和气象灾害防御重点单位主管部门应当加强对气象灾害防御重点单位的气象防灾减灾救灾监督检查，指导其制定气象灾害应急预案，开展气象灾害防御培训，督促进行气象灾害隐患排查整治和应急演练等活动。
并列四项任务
-/
def check_dd3e8bf2a08b_19 : Rule := ⟨"市、县（区）气象主管机构和气象灾害防御重点单位主管部门", "加强对气象灾害防御重点单位的气象防灾减灾救灾监督检查", "指导其制定气象灾害应急预案", ["开展气象灾害防御培训", "督促进行气象灾害隐患排查整治和应急演练等活动"]⟩
theorem rule_dd3e8bf2a08b_19 (x : Record) :
    review check_dd3e8bf2a08b_19 x = .missing ↔ gap check_dd3e8bf2a08b_19 x :=
  missing_iff check_dd3e8bf2a08b_19 x
example : tests check_dd3e8bf2a08b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第六条（节选）　市、县（区）人民政府应当鼓励和支持燃气行业开展科学技术研究，推广应用先进技术；
并列两项任务
-/
def check_5e104a6dae02_6 : Rule := ⟨"市、县（区）人民政府", "鼓励和支持燃气行业开展科学技术研究", "推广应用先进技术", []⟩
theorem rule_5e104a6dae02_6 (x : Record) :
    review check_5e104a6dae02_6 x = .missing ↔ gap check_5e104a6dae02_6 x :=
  missing_iff check_5e104a6dae02_6 x
example : tests check_5e104a6dae02_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第十四条（节选）　国家机关、企业事业单位和其他组织应当确定责任人负责本单位的爱国卫生工作，建立卫生管理制度，组织本单位人员参加爱国卫生活动，做好爱国卫生工作，并接受所在地县（区）爱卫会的监督检查。
并列五项任务
-/
def check_8633607682b5_14 : Rule := ⟨"国家机关、企业事业单位和其他组织", "确定责任人负责本单位的爱国卫生工作", "建立卫生管理制度", ["组织本单位人员参加爱国卫生活动", "做好爱国卫生工作", "并接受所在地县（区）爱卫会的监督检查"]⟩
theorem rule_8633607682b5_14 (x : Record) :
    review check_8633607682b5_14 x = .missing ↔ gap check_8633607682b5_14 x :=
  missing_iff check_8633607682b5_14 x
example : tests check_8633607682b5_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第三十条（节选）　市、县（区）人民政府应当制定和实施健康教育与健康促进规划，加强健康教育专业机构人才队伍建设，健全健康教育与健康促进工作网络。
并列三项任务
-/
def check_8633607682b5_30 : Rule := ⟨"市、县（区）人民政府", "制定和实施健康教育与健康促进规划", "加强健康教育专业机构人才队伍建设", ["健全健康教育与健康促进工作网络"]⟩
theorem rule_8633607682b5_30 (x : Record) :
    review check_8633607682b5_30 x = .missing ↔ gap check_8633607682b5_30 x :=
  missing_iff check_8633607682b5_30 x
example : tests check_8633607682b5_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第二十一条（节选）　市、县（区）人民政府应当加强乡镇人民政府（街道办事处）行政执法能力建设，完善执法条件，配备执法人员和执法设备，保障乡镇人民政府（街道办事处）在基层治理中依法行使行政执法权。
并列四项任务
-/
def check_a6cc13ee45bf_21 : Rule := ⟨"市、县（区）人民政府", "加强乡镇人民政府（街道办事处）行政执法能力建设", "完善执法条件", ["配备执法人员和执法设备", "保障乡镇人民政府（街道办事处）在基层治理中依法行使行政执法权"]⟩
theorem rule_a6cc13ee45bf_21 (x : Record) :
    review check_a6cc13ee45bf_21 x = .missing ↔ gap check_a6cc13ee45bf_21 x :=
  missing_iff check_a6cc13ee45bf_21 x
example : tests check_a6cc13ee45bf_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第三十条（节选）　工会、共青团、妇联、残联、红十字会、慈善协会等群团组织、行业组织应当发挥各自优势，做好相应的志愿服务工作。
并列两项任务
-/
def check_a6cc13ee45bf_30 : Rule := ⟨"工会、共青团、妇联、残联、红十字会、慈善协会等群团组织、行业组织", "发挥各自优势", "做好相应的志愿服务工作", []⟩
theorem rule_a6cc13ee45bf_30 (x : Record) :
    review check_a6cc13ee45bf_30 x = .missing ↔ gap check_a6cc13ee45bf_30 x :=
  missing_iff check_a6cc13ee45bf_30 x
example : tests check_a6cc13ee45bf_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第三十三条（节选）　市、县（区）人民政府应当建立基层治理经费保障机制，统筹安排使用各级各部门投入基层治理的资金，提升财政资金使用效益。
并列三项任务
-/
def check_a6cc13ee45bf_33 : Rule := ⟨"市、县（区）人民政府", "建立基层治理经费保障机制", "统筹安排使用各级各部门投入基层治理的资金", ["提升财政资金使用效益"]⟩
theorem rule_a6cc13ee45bf_33 (x : Record) :
    review check_a6cc13ee45bf_33 x = .missing ↔ gap check_a6cc13ee45bf_33 x :=
  missing_iff check_a6cc13ee45bf_33 x
example : tests check_a6cc13ee45bf_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第三十四条（节选）　市、县（区）人民政府应当加强社区工作者职业体系建设，建立社区工作者培训培养、考核评价、晋升辞退等制度，建设高素质社区工作者队伍。
并列三项任务
-/
def check_a6cc13ee45bf_34 : Rule := ⟨"市、县（区）人民政府", "加强社区工作者职业体系建设", "建立社区工作者培训培养、考核评价、晋升辞退等制度", ["建设高素质社区工作者队伍"]⟩
theorem rule_a6cc13ee45bf_34 (x : Record) :
    review check_a6cc13ee45bf_34 x = .missing ↔ gap check_a6cc13ee45bf_34 x :=
  missing_iff check_a6cc13ee45bf_34 x
example : tests check_a6cc13ee45bf_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第七条（节选）　市、县（区）人民政府应当加强科学技术普及工作，采取多种形式开展群众性科学技术普及和宣传活动。
并列两项任务
-/
def check_7e245bdd920b_7 : Rule := ⟨"市、县（区）人民政府", "加强科学技术普及工作", "采取多种形式开展群众性科学技术普及和宣传活动", []⟩
theorem rule_7e245bdd920b_7 (x : Record) :
    review check_7e245bdd920b_7 x = .missing ↔ gap check_7e245bdd920b_7 x :=
  missing_iff check_7e245bdd920b_7 x
example : tests check_7e245bdd920b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第十条（节选）　市、县(区)人民政府应当做好各类科技园区建设，深化科技体制改革，加快实施创新驱动发展战略。
并列三项任务
-/
def check_7e245bdd920b_10 : Rule := ⟨"市、县(区)人民政府", "做好各类科技园区建设", "深化科技体制改革", ["加快实施创新驱动发展战略"]⟩
theorem rule_7e245bdd920b_10 (x : Record) :
    review check_7e245bdd920b_10 x = .missing ↔ gap check_7e245bdd920b_10 x :=
  missing_iff check_7e245bdd920b_10 x
example : tests check_7e245bdd920b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第十四条（节选）　市、县（区）人民政府应当鼓励和支持科学技术创新创业活动，做好开拓新领域、发展新产业、研发新产品、应用新技术以及科学技术信息化等方面的工作。
并列两项任务
-/
def check_7e245bdd920b_14 : Rule := ⟨"市、县（区）人民政府", "鼓励和支持科学技术创新创业活动", "做好开拓新领域、发展新产业、研发新产品、应用新技术以及科学技术信息化等方面的工作", []⟩
theorem rule_7e245bdd920b_14 (x : Record) :
    review check_7e245bdd920b_14 x = .missing ↔ gap check_7e245bdd920b_14 x :=
  missing_iff check_7e245bdd920b_14 x
example : tests check_7e245bdd920b_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第十五条（节选）　市、县（区）人民政府农业和科学技术行政主管部门应当建立农业科技特派员制度，支持建立多种形式的农村群众性科学技术组织，鼓励各类农业技术推广组织和个人依法开展农业技术推广应用。
并列三项任务
-/
def check_7e245bdd920b_15 : Rule := ⟨"市、县（区）人民政府农业和科学技术行政主管部门", "建立农业科技特派员制度", "支持建立多种形式的农村群众性科学技术组织", ["鼓励各类农业技术推广组织和个人依法开展农业技术推广应用"]⟩
theorem rule_7e245bdd920b_15 (x : Record) :
    review check_7e245bdd920b_15 x = .missing ↔ gap check_7e245bdd920b_15 x :=
  missing_iff check_7e245bdd920b_15 x
example : tests check_7e245bdd920b_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第十六条（节选）　市、县（区）人民政府应当支持循环经济、环境保护、公共安全、人口健康等民生科技方面的技术研究开发和推广应用，促进经济社会和人口资源环境的全面、协调和可持续发展。
并列两项任务
-/
def check_7e245bdd920b_16 : Rule := ⟨"市、县（区）人民政府", "支持循环经济、环境保护、公共安全、人口健康等民生科技方面的技术研究开发和推广应用", "促进经济社会和人口资源环境的全面、协调和可持续发展", []⟩
theorem rule_7e245bdd920b_16 (x : Record) :
    review check_7e245bdd920b_16 x = .missing ↔ gap check_7e245bdd920b_16 x :=
  missing_iff check_7e245bdd920b_16 x
example : tests check_7e245bdd920b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第三十条（节选）　市、县（区）人民政府应当制定科技人才培养、引进、使用的相关政策，建立健全引进国内外高层次科技人才的工作机制，加大培养、引进科技人才的财政投入。
并列三项任务
-/
def check_7e245bdd920b_30 : Rule := ⟨"市、县（区）人民政府", "制定科技人才培养、引进、使用的相关政策", "建立健全引进国内外高层次科技人才的工作机制", ["加大培养、引进科技人才的财政投入"]⟩
theorem rule_7e245bdd920b_30 (x : Record) :
    review check_7e245bdd920b_30 x = .missing ↔ gap check_7e245bdd920b_30 x :=
  missing_iff check_7e245bdd920b_30 x
example : tests check_7e245bdd920b_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第五条（节选）　药品和医疗器械行业学会、协会应当加强行业自律，规范行业行为，组织开展技能培训、信息服务等工作。
并列三项任务
-/
def check_42fd2c4c8f83_5 : Rule := ⟨"药品和医疗器械行业学会、协会", "加强行业自律", "规范行业行为", ["组织开展技能培训、信息服务等工作"]⟩
theorem rule_42fd2c4c8f83_5 (x : Record) :
    review check_42fd2c4c8f83_5 x = .missing ↔ gap check_42fd2c4c8f83_5 x :=
  missing_iff check_42fd2c4c8f83_5 x
example : tests check_42fd2c4c8f83_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第十六条（节选）　市、县（区）人民政府地名行政主管部门应当建立本地区行政区划和地名文物名录，推动行政区划历史文化和地名文化遗产保护传承的实体化、科学化。
并列两项任务
-/
def check_e5b7f3e671d2_16 : Rule := ⟨"市、县（区）人民政府地名行政主管部门", "建立本地区行政区划和地名文物名录", "推动行政区划历史文化和地名文化遗产保护传承的实体化、科学化", []⟩
theorem rule_e5b7f3e671d2_16 (x : Record) :
    review check_e5b7f3e671d2_16 x = .missing ↔ gap check_e5b7f3e671d2_16 x :=
  missing_iff check_e5b7f3e671d2_16 x
example : tests check_e5b7f3e671d2_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第三十二条（节选）　市、县（区）人民政府应当组织开展历史文化遗产数字复原，加强黄河文化数字化、信息化、智能化保护，发展数字文创、智慧旅游、沉浸式体验等新型业态，推动文化装备制造、传播服务等全链条数字化转型，提升公共文化服务数字化水平，促进黄河文化数字化发展。
并列六项任务
-/
def check_e5b7f3e671d2_32 : Rule := ⟨"市、县（区）人民政府", "组织开展历史文化遗产数字复原", "加强黄河文化数字化、信息化、智能化保护", ["发展数字文创、智慧旅游、沉浸式体验等新型业态", "推动文化装备制造、传播服务等全链条数字化转型", "提升公共文化服务数字化水平", "促进黄河文化数字化发展"]⟩
theorem rule_e5b7f3e671d2_32 (x : Record) :
    review check_e5b7f3e671d2_32 x = .missing ↔ gap check_e5b7f3e671d2_32 x :=
  missing_iff check_e5b7f3e671d2_32 x
example : tests check_e5b7f3e671d2_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第三十三条（节选）　市、县（区）人民政府应当加强黄河文化国际传播能力建设，支持文化机构、学术团体、企业等开展国际文化合作。
并列两项任务
-/
def check_e5b7f3e671d2_33 : Rule := ⟨"市、县（区）人民政府", "加强黄河文化国际传播能力建设", "支持文化机构、学术团体、企业等开展国际文化合作", []⟩
theorem rule_e5b7f3e671d2_33 (x : Record) :
    review check_e5b7f3e671d2_33 x = .missing ↔ gap check_e5b7f3e671d2_33 x :=
  missing_iff check_e5b7f3e671d2_33 x
example : tests check_e5b7f3e671d2_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第十四条（节选）　市、县（区）人民政府农业农村部门应当加强对兰州牛肉拉面原材料种植养殖过程中农业投入品使用的指导和管理，推广使用生物有机肥和绿色综合防控技术，鼓励、支持生产绿色优质农产品，保障兰州牛肉拉面原材料质量安全。
并列四项任务
-/
def check_738d7c8bed5c_14 : Rule := ⟨"市、县（区）人民政府农业农村部门", "加强对兰州牛肉拉面原材料种植养殖过程中农业投入品使用的指导和管理", "推广使用生物有机肥和绿色综合防控技术", ["鼓励、支持生产绿色优质农产品", "保障兰州牛肉拉面原材料质量安全"]⟩
theorem rule_738d7c8bed5c_14 (x : Record) :
    review check_738d7c8bed5c_14 x = .missing ↔ gap check_738d7c8bed5c_14 x :=
  missing_iff check_738d7c8bed5c_14 x
example : tests check_738d7c8bed5c_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当加强对兰州牛肉拉面预包装生产经营者的指导和服务，支持兰州牛肉拉面预包装生产经营者进行技术改造、设备更新和工艺提升，推进标准化、清洁化、智能化生产。
并列三项任务
-/
def check_738d7c8bed5c_18 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强对兰州牛肉拉面预包装生产经营者的指导和服务", "支持兰州牛肉拉面预包装生产经营者进行技术改造、设备更新和工艺提升", ["推进标准化、清洁化、智能化生产"]⟩
theorem rule_738d7c8bed5c_18 (x : Record) :
    review check_738d7c8bed5c_18 x = .missing ↔ gap check_738d7c8bed5c_18 x :=
  missing_iff check_738d7c8bed5c_18 x
example : tests check_738d7c8bed5c_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第二十五条（节选）　市、县（区）人民政府及其有关部门应当鼓励、支持兰州牛肉拉面生产经营者申请质量管理体系认证、食品安全管理体系认证以及无公害农产品、绿色食品、有机农产品等认证，提升兰州牛肉拉面质量安全管理水平。
并列两项任务
-/
def check_738d7c8bed5c_25 : Rule := ⟨"市、县（区）人民政府及其有关部门", "鼓励、支持兰州牛肉拉面生产经营者申请质量管理体系认证、食品安全管理体系认证以及无公害农产品、绿色食品、有机农产品等认证", "提升兰州牛肉拉面质量安全管理水平", []⟩
theorem rule_738d7c8bed5c_25 (x : Record) :
    review check_738d7c8bed5c_25 x = .missing ↔ gap check_738d7c8bed5c_25 x :=
  missing_iff check_738d7c8bed5c_25 x
example : tests check_738d7c8bed5c_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第二十七条（节选）　市、县（区）人民政府市场监管部门应当加强对兰州牛肉拉面注册商标的保护，规范商标的使用行为，保护消费者和经营者的合法权益。
并列三项任务
-/
def check_738d7c8bed5c_27 : Rule := ⟨"市、县（区）人民政府市场监管部门", "加强对兰州牛肉拉面注册商标的保护", "规范商标的使用行为", ["保护消费者和经营者的合法权益"]⟩
theorem rule_738d7c8bed5c_27 (x : Record) :
    review check_738d7c8bed5c_27 x = .missing ↔ gap check_738d7c8bed5c_27 x :=
  missing_iff check_738d7c8bed5c_27 x
example : tests check_738d7c8bed5c_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第二十八条（节选）　市、县（区）人民政府商务主管部门应当鼓励、支持兰州牛肉拉面老字号企业传承核心技艺、独特配方，保护传统建筑风格和商业文化生态。
并列两项任务
-/
def check_738d7c8bed5c_28 : Rule := ⟨"市、县（区）人民政府商务主管部门", "鼓励、支持兰州牛肉拉面老字号企业传承核心技艺、独特配方", "保护传统建筑风格和商业文化生态", []⟩
theorem rule_738d7c8bed5c_28 (x : Record) :
    review check_738d7c8bed5c_28 x = .missing ↔ gap check_738d7c8bed5c_28 x :=
  missing_iff check_738d7c8bed5c_28 x
example : tests check_738d7c8bed5c_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第二十九条（节选）　市、县（区）人民政府及其有关部门应当加强对兰州牛肉拉面制作以及产业相关劳务品牌的培育、运用和保护，建立相对稳定且具有岗位对接、技能培训、输转服务、权益保障等功能的规模化劳务平台，提升劳务市场竞争力。
并列三项任务
-/
def check_738d7c8bed5c_29 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强对兰州牛肉拉面制作以及产业相关劳务品牌的培育、运用和保护", "建立相对稳定且具有岗位对接、技能培训、输转服务、权益保障等功能的规模化劳务平台", ["提升劳务市场竞争力"]⟩
theorem rule_738d7c8bed5c_29 (x : Record) :
    review check_738d7c8bed5c_29 x = .missing ↔ gap check_738d7c8bed5c_29 x :=
  missing_iff check_738d7c8bed5c_29 x
example : tests check_738d7c8bed5c_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第三十条（节选）　市、县（区）人民政府市场监管部门应当加强对兰州牛肉拉面品牌的保护，依法查处侵犯专利权、注册商标专用权和制售假冒伪劣产品等损害兰州牛肉拉面品牌的行为，开展跨区域执法协作，保护兰州牛肉拉面品牌权益。
并列四项任务
-/
def check_738d7c8bed5c_30 : Rule := ⟨"市、县（区）人民政府市场监管部门", "加强对兰州牛肉拉面品牌的保护", "依法查处侵犯专利权、注册商标专用权和制售假冒伪劣产品等损害兰州牛肉拉面品牌的行为", ["开展跨区域执法协作", "保护兰州牛肉拉面品牌权益"]⟩
theorem rule_738d7c8bed5c_30 (x : Record) :
    review check_738d7c8bed5c_30 x = .missing ↔ gap check_738d7c8bed5c_30 x :=
  missing_iff check_738d7c8bed5c_30 x
example : tests check_738d7c8bed5c_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第三十一条（节选）　市、县（区）人民政府应当完善兰州牛肉拉面产业促进的政策措施，加大资源统筹力度，支持和保障兰州牛肉拉面产业促进工作。
并列三项任务
-/
def check_738d7c8bed5c_31 : Rule := ⟨"市、县（区）人民政府", "完善兰州牛肉拉面产业促进的政策措施", "加大资源统筹力度", ["支持和保障兰州牛肉拉面产业促进工作"]⟩
theorem rule_738d7c8bed5c_31 (x : Record) :
    review check_738d7c8bed5c_31 x = .missing ↔ gap check_738d7c8bed5c_31 x :=
  missing_iff check_738d7c8bed5c_31 x
example : tests check_738d7c8bed5c_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第三十九条（节选）　市、县（区）人民政府及其有关部门应当鼓励、支持突出兰州牛肉拉面文化的特色街区、小镇、文化景区、观光产业园等项目建设，推动兰州牛肉拉面产业与特色旅游、休闲度假、观光体验、民俗风情、历史文化、健康养生等产业融合发展。
并列两项任务
-/
def check_738d7c8bed5c_39 : Rule := ⟨"市、县（区）人民政府及其有关部门", "鼓励、支持突出兰州牛肉拉面文化的特色街区、小镇、文化景区、观光产业园等项目建设", "推动兰州牛肉拉面产业与特色旅游、休闲度假、观光体验、民俗风情、历史文化、健康养生等产业融合发展", []⟩
theorem rule_738d7c8bed5c_39 (x : Record) :
    review check_738d7c8bed5c_39 x = .missing ↔ gap check_738d7c8bed5c_39 x :=
  missing_iff check_738d7c8bed5c_39 x
example : tests check_738d7c8bed5c_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
