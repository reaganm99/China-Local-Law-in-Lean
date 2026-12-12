import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第十六条（节选）　市和区、县（市）人民政府应当采取措施，鼓励校长、教师支援农村教育。
并列两项任务
-/
def check_2f77d31f0e78_16 : Rule := ⟨"市和区、县（市）人民政府", "采取措施", "鼓励校长、教师支援农村教育", []⟩
theorem rule_2f77d31f0e78_16 (x : Record) :
    review check_2f77d31f0e78_16 x = .missing ↔ gap check_2f77d31f0e78_16 x :=
  missing_iff check_2f77d31f0e78_16 x
example : tests check_2f77d31f0e78_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第三十条（节选）　交通行政部门应当建立校车登记和驾驶人资格审查制度，加强对校车及驾驶人的管理；
并列两项任务
-/
def check_2f77d31f0e78_30 : Rule := ⟨"交通行政部门", "建立校车登记和驾驶人资格审查制度", "加强对校车及驾驶人的管理", []⟩
theorem rule_2f77d31f0e78_30 (x : Record) :
    review check_2f77d31f0e78_30 x = .missing ↔ gap check_2f77d31f0e78_30 x :=
  missing_iff check_2f77d31f0e78_30 x
example : tests check_2f77d31f0e78_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对优化营商环境工作的组织领导，建立健全优化营商环境工作相关机制，协调、解决优化营商环境工作中的重大问题。
并列三项任务
-/
def check_1374f146715e_4 : Rule := ⟨"市和区、县（市）人民政府", "加强对优化营商环境工作的组织领导", "建立健全优化营商环境工作相关机制", ["协调、解决优化营商环境工作中的重大问题"]⟩
theorem rule_1374f146715e_4 (x : Record) :
    review check_1374f146715e_4 x = .missing ↔ gap check_1374f146715e_4 x :=
  missing_iff check_1374f146715e_4 x
example : tests check_1374f146715e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第十五条（节选）　市和区、县（市）人民政府及其有关主管部门应当运用互联网、大数据、人工智能等信息技术，加强知识产权保护，完善知识产权快速维权与维权援助机制。
并列三项任务
-/
def check_1374f146715e_15 : Rule := ⟨"市和区、县（市）人民政府及其有关主管部门", "运用互联网、大数据、人工智能等信息技术", "加强知识产权保护", ["完善知识产权快速维权与维权援助机制"]⟩
theorem rule_1374f146715e_15 (x : Record) :
    review check_1374f146715e_15 x = .missing ↔ gap check_1374f146715e_15 x :=
  missing_iff check_1374f146715e_15 x
example : tests check_1374f146715e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第五十四条（节选）　市和区、县（市）人民政府及其有关主管部门、人民法院应当深化、创新企业破产工作协调机制，建立健全府院联动机制，建立健全破产费用多元化保障机制，统筹推进企业破产过程中的业务协调、信息共享、财产处置、信用修复、职工安置、风险防范和融资支持等工作。
并列四项任务
-/
def check_1374f146715e_54 : Rule := ⟨"市和区、县（市）人民政府及其有关主管部门、人民法院", "深化、创新企业破产工作协调机制", "建立健全府院联动机制", ["建立健全破产费用多元化保障机制", "统筹推进企业破产过程中的业务协调、信息共享、财产处置、信用修复、职工安置、风险防范和融资支持等工作"]⟩
theorem rule_1374f146715e_54 (x : Record) :
    review check_1374f146715e_54 x = .missing ↔ gap check_1374f146715e_54 x :=
  missing_iff check_1374f146715e_54 x
example : tests check_1374f146715e_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第五十五条（节选）　市和区、县（市）有关主管部门应当配合人民法院依法查询市场主体的身份、财产、交易、联系方式等信息，协助人民法院查找被执行人，支持人民法院实施网络查控和处置。
并列三项任务
-/
def check_1374f146715e_55 : Rule := ⟨"市和区、县（市）有关主管部门", "配合人民法院依法查询市场主体的身份、财产、交易、联系方式等信息", "协助人民法院查找被执行人", ["支持人民法院实施网络查控和处置"]⟩
theorem rule_1374f146715e_55 (x : Record) :
    review check_1374f146715e_55 x = .missing ↔ gap check_1374f146715e_55 x :=
  missing_iff check_1374f146715e_55 x
example : tests check_1374f146715e_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第八条（节选）　市和区、县（市）人民政府应当推进中小企业信用体系建设，规范和完善信用评级和失信惩戒制度，引导中小企业提升信用等级。
并列三项任务
-/
def check_47043b4c55d2_8 : Rule := ⟨"市和区、县（市）人民政府", "推进中小企业信用体系建设", "规范和完善信用评级和失信惩戒制度", ["引导中小企业提升信用等级"]⟩
theorem rule_47043b4c55d2_8 (x : Record) :
    review check_47043b4c55d2_8 x = .missing ↔ gap check_47043b4c55d2_8 x :=
  missing_iff check_47043b4c55d2_8 x
example : tests check_47043b4c55d2_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第三十六条（节选）　市和区、县（市）人民政府应当建立维护中小企业合法权益投诉中心，设立公开投诉电话，完善受理举报制度，公开程序和方式，依法查处侵犯中小企业合法权益的违法行为。
并列五项任务
-/
def check_47043b4c55d2_36 : Rule := ⟨"市和区、县（市）人民政府", "建立维护中小企业合法权益投诉中心", "设立公开投诉电话", ["完善受理举报制度", "公开程序和方式", "依法查处侵犯中小企业合法权益的违法行为"]⟩
theorem rule_47043b4c55d2_36 (x : Record) :
    review check_47043b4c55d2_36 x = .missing ↔ gap check_47043b4c55d2_36 x :=
  missing_iff check_47043b4c55d2_36 x
example : tests check_47043b4c55d2_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第二十三条（节选）　市和区、县（市）人民政府应当制定鼓励再生资源利用产业发展的政策措施，完善再生资源利用体系，推动企业在再生资源利用领域进行合作，促进资源高效利用和循环使用。
并列四项任务
-/
def check_66861cdfde92_23 : Rule := ⟨"市和区、县（市）人民政府", "制定鼓励再生资源利用产业发展的政策措施", "完善再生资源利用体系", ["推动企业在再生资源利用领域进行合作", "促进资源高效利用和循环使用"]⟩
theorem rule_66861cdfde92_23 (x : Record) :
    review check_66861cdfde92_23 x = .missing ↔ gap check_66861cdfde92_23 x :=
  missing_iff check_66861cdfde92_23 x
example : tests check_66861cdfde92_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第二十八条（节选）　区、县（市）人民政府应当制定土地、资金、经营环境等优惠政策，建立健全再生资源交易市场体系；
并列两项任务
-/
def check_66861cdfde92_28 : Rule := ⟨"区、县（市）人民政府", "制定土地、资金、经营环境等优惠政策", "建立健全再生资源交易市场体系", []⟩
theorem rule_66861cdfde92_28 (x : Record) :
    review check_66861cdfde92_28 x = .missing ↔ gap check_66861cdfde92_28 x :=
  missing_iff check_66861cdfde92_28 x
example : tests check_66861cdfde92_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第三十三条（节选）　市人民政府应当组织有关部门建立全市统一的停车智能管理信息系统，整合停车数据信息，实行实时动态管理；
并列三项任务
-/
def check_2429ea763ce3_33 : Rule := ⟨"市人民政府", "组织有关部门建立全市统一的停车智能管理信息系统", "整合停车数据信息", ["实行实时动态管理"]⟩
theorem rule_2429ea763ce3_33 (x : Record) :
    review check_2429ea763ce3_33 x = .missing ↔ gap check_2429ea763ce3_33 x :=
  missing_iff check_2429ea763ce3_33 x
example : tests check_2429ea763ce3_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第二十五条（节选）　区、县（市）人民政府应当建立城市社区应急制度体系，强化应急状态下城市社区自身恢复运转能力。
并列两项任务
-/
def check_d4a0d6f40023_25 : Rule := ⟨"区、县（市）人民政府", "建立城市社区应急制度体系", "强化应急状态下城市社区自身恢复运转能力", []⟩
theorem rule_d4a0d6f40023_25 (x : Record) :
    review check_d4a0d6f40023_25 x = .missing ↔ gap check_d4a0d6f40023_25 x :=
  missing_iff check_d4a0d6f40023_25 x
example : tests check_d4a0d6f40023_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第三十一条（节选）　市和区、县（市）人民政府应当组织社会力量参与城市社区服务，推动居民委员会与社会组织、社会工作者、社区志愿者、社会慈善资源联动开展服务。
并列两项任务
-/
def check_d4a0d6f40023_31 : Rule := ⟨"市和区、县（市）人民政府", "组织社会力量参与城市社区服务", "推动居民委员会与社会组织、社会工作者、社区志愿者、社会慈善资源联动开展服务", []⟩
theorem rule_d4a0d6f40023_31 (x : Record) :
    review check_d4a0d6f40023_31 x = .missing ↔ gap check_d4a0d6f40023_31 x :=
  missing_iff check_d4a0d6f40023_31 x
example : tests check_d4a0d6f40023_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第三十二条（节选）　市和区、县（市）人民政府应当建立城市社区志愿服务激励机制，推进城市社区志愿服务制度化、常态化。
并列两项任务
-/
def check_d4a0d6f40023_32 : Rule := ⟨"市和区、县（市）人民政府", "建立城市社区志愿服务激励机制", "推进城市社区志愿服务制度化、常态化", []⟩
theorem rule_d4a0d6f40023_32 (x : Record) :
    review check_d4a0d6f40023_32 x = .missing ↔ gap check_d4a0d6f40023_32 x :=
  missing_iff check_d4a0d6f40023_32 x
example : tests check_d4a0d6f40023_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第三十五条（节选）　市和区、县（市）人民政府应当加强城市社区工作者职业体系建设，建立城市社区工作者队伍管理、薪酬待遇、分级培训、考核评价、晋升辞退、容错纠错等制度，建设高素质、专业化城市社区工作者队伍。
并列三项任务
-/
def check_d4a0d6f40023_35 : Rule := ⟨"市和区、县（市）人民政府", "加强城市社区工作者职业体系建设", "建立城市社区工作者队伍管理、薪酬待遇、分级培训、考核评价、晋升辞退、容错纠错等制度", ["建设高素质、专业化城市社区工作者队伍"]⟩
theorem rule_d4a0d6f40023_35 (x : Record) :
    review check_d4a0d6f40023_35 x = .missing ↔ gap check_d4a0d6f40023_35 x :=
  missing_iff check_d4a0d6f40023_35 x
example : tests check_d4a0d6f40023_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第三十九条（节选）　市城市绿化主管部门应当组织对本市城市古树名木进行调查、鉴定、定级、登记、编号，建立档案，设置标志；
并列三项任务
-/
def check_a1efe5e31b9a_39 : Rule := ⟨"市城市绿化主管部门", "组织对本市城市古树名木进行调查、鉴定、定级、登记、编号", "建立档案", ["设置标志"]⟩
theorem rule_a1efe5e31b9a_39 (x : Record) :
    review check_a1efe5e31b9a_39 x = .missing ↔ gap check_a1efe5e31b9a_39 x :=
  missing_iff check_a1efe5e31b9a_39 x
example : tests check_a1efe5e31b9a_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第二十五条（节选）　市人民政府应当制定民用散煤替代和补贴政策，推广使用太阳能、风能、电能、燃气、沼气、地热能等清洁能源。
并列两项任务
-/
def check_98dd6e7f29af_25 : Rule := ⟨"市人民政府", "制定民用散煤替代和补贴政策", "推广使用太阳能、风能、电能、燃气、沼气、地热能等清洁能源", []⟩
theorem rule_98dd6e7f29af_25 (x : Record) :
    review check_98dd6e7f29af_25 x = .missing ↔ gap check_98dd6e7f29af_25 x :=
  missing_iff check_98dd6e7f29af_25 x
example : tests check_98dd6e7f29af_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第二十七条（节选）　市和区、县（市）人民政府应当组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单，公开并接受社会监督。
并列两项任务
-/
def check_0d54bd2d8dd6_27 : Rule := ⟨"市和区、县（市）人民政府", "组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单", "公开并接受社会监督", []⟩
theorem rule_0d54bd2d8dd6_27 (x : Record) :
    review check_0d54bd2d8dd6_27 x = .missing ↔ gap check_0d54bd2d8dd6_27 x :=
  missing_iff check_0d54bd2d8dd6_27 x
example : tests check_0d54bd2d8dd6_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第四十二条（节选）　市和区、县（市）人民政府应当组织有关部门制定本行政区域内生产安全事故应急救援预案，建立应急救援体系。
并列两项任务
-/
def check_0d54bd2d8dd6_42 : Rule := ⟨"市和区、县（市）人民政府", "组织有关部门制定本行政区域内生产安全事故应急救援预案", "建立应急救援体系", []⟩
theorem rule_0d54bd2d8dd6_42 (x : Record) :
    review check_0d54bd2d8dd6_42 x = .missing ↔ gap check_0d54bd2d8dd6_42 x :=
  missing_iff check_0d54bd2d8dd6_42 x
example : tests check_0d54bd2d8dd6_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第二十七条（节选）　市和区、县（市）民政部门应当建立居家养老服务机构的诚信档案，记录其设立与变更、日常监督检查、违法行为查处、综合评估结果等情况，接受社会查询；
并列三项任务
-/
def check_cc39fc899056_27 : Rule := ⟨"市和区、县（市）民政部门", "建立居家养老服务机构的诚信档案", "记录其设立与变更、日常监督检查、违法行为查处、综合评估结果等情况", ["接受社会查询"]⟩
theorem rule_cc39fc899056_27 (x : Record) :
    review check_cc39fc899056_27 x = .missing ↔ gap check_cc39fc899056_27 x :=
  missing_iff check_cc39fc899056_27 x
example : tests check_cc39fc899056_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第五条（节选）　市和区、县（市）建设主管部门应当加强对市政工程质量责任主体的信用管理，完善市政工程质量责任主体以及从业人员信用评价管理制度；
并列两项任务
-/
def check_62c7126ac2c4_5 : Rule := ⟨"市和区、县（市）建设主管部门", "加强对市政工程质量责任主体的信用管理", "完善市政工程质量责任主体以及从业人员信用评价管理制度", []⟩
theorem rule_62c7126ac2c4_5 (x : Record) :
    review check_62c7126ac2c4_5 x = .missing ↔ gap check_62c7126ac2c4_5 x :=
  missing_iff check_62c7126ac2c4_5 x
example : tests check_62c7126ac2c4_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第二十六条（节选）　市和区、县（市）建设主管部门应当加强对建筑工程中介服务机构及其从业人员的监督管理，记录建筑工程中介服务机构和从业人员信用信息。
并列两项任务
-/
def check_8c80b917b285_26 : Rule := ⟨"市和区、县（市）建设主管部门", "加强对建筑工程中介服务机构及其从业人员的监督管理", "记录建筑工程中介服务机构和从业人员信用信息", []⟩
theorem rule_8c80b917b285_26 (x : Record) :
    review check_8c80b917b285_26 x = .missing ↔ gap check_8c80b917b285_26 x :=
  missing_iff check_8c80b917b285_26 x
example : tests check_8c80b917b285_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第十六条（节选）　市人民政府及其有关主管部门应当探索建立区域性数据交易场所和行业性数据交易平台，推动区域性、行业性数据流通使用；
并列两项任务
-/
def check_290cf068bc0e_16 : Rule := ⟨"市人民政府及其有关主管部门", "探索建立区域性数据交易场所和行业性数据交易平台", "推动区域性、行业性数据流通使用", []⟩
theorem rule_290cf068bc0e_16 (x : Record) :
    review check_290cf068bc0e_16 x = .missing ↔ gap check_290cf068bc0e_16 x :=
  missing_iff check_290cf068bc0e_16 x
example : tests check_290cf068bc0e_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第十九条（节选）　市和区、县（市）人民政府应当促进数字产品制造业、数字产品服务业、数字技术应用业、数字要素驱动业等数字经济核心产业发展，培育壮大大数据、人工智能、云计算、物联网、工业互联网、区块链、元宇宙、量子信息、网络安全等新兴数字产业。
并列两项任务
-/
def check_290cf068bc0e_19 : Rule := ⟨"市和区、县（市）人民政府", "促进数字产品制造业、数字产品服务业、数字技术应用业、数字要素驱动业等数字经济核心产业发展", "培育壮大大数据、人工智能、云计算、物联网、工业互联网、区块链、元宇宙、量子信息、网络安全等新兴数字产业", []⟩
theorem rule_290cf068bc0e_19 (x : Record) :
    review check_290cf068bc0e_19 x = .missing ↔ gap check_290cf068bc0e_19 x :=
  missing_iff check_290cf068bc0e_19 x
example : tests check_290cf068bc0e_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第二十三条（节选）　市和区、县（市）人民政府应当引导互联网企业、基础电信企业等开放数据资源和计算平台，支持企业、高等院校、科研机构等创建科技企业孵化器等创新创业载体，培育协同共生的数字产业创新生态。
并列三项任务
-/
def check_290cf068bc0e_23 : Rule := ⟨"市和区、县（市）人民政府", "引导互联网企业、基础电信企业等开放数据资源和计算平台", "支持企业、高等院校、科研机构等创建科技企业孵化器等创新创业载体", ["培育协同共生的数字产业创新生态"]⟩
theorem rule_290cf068bc0e_23 (x : Record) :
    review check_290cf068bc0e_23 x = .missing ↔ gap check_290cf068bc0e_23 x :=
  missing_iff check_290cf068bc0e_23 x
example : tests check_290cf068bc0e_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第二十四条（节选）　市和区、县（市）人民政府应当加快培育新业态、新模式，推动平台经济健康发展；
并列两项任务
-/
def check_290cf068bc0e_24 : Rule := ⟨"市和区、县（市）人民政府", "加快培育新业态、新模式", "推动平台经济健康发展", []⟩
theorem rule_290cf068bc0e_24 (x : Record) :
    review check_290cf068bc0e_24 x = .missing ↔ gap check_290cf068bc0e_24 x :=
  missing_iff check_290cf068bc0e_24 x
example : tests check_290cf068bc0e_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第二十五条（节选）　市和区、县（市）人民政府应当加强数字技术与传统产业深度融合，推进工业、服务业、农业等产业数字化。
并列两项任务
-/
def check_290cf068bc0e_25 : Rule := ⟨"市和区、县（市）人民政府", "加强数字技术与传统产业深度融合", "推进工业、服务业、农业等产业数字化", []⟩
theorem rule_290cf068bc0e_25 (x : Record) :
    review check_290cf068bc0e_25 x = .missing ↔ gap check_290cf068bc0e_25 x :=
  missing_iff check_290cf068bc0e_25 x
example : tests check_290cf068bc0e_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第二十六条（节选）　市和区、县（市）工业和信息化主管部门应当加快新一代信息技术在工业领域的应用部署，促进工业数字化、网络化、智能化转型。
并列两项任务
-/
def check_290cf068bc0e_26 : Rule := ⟨"市和区、县（市）工业和信息化主管部门", "加快新一代信息技术在工业领域的应用部署", "促进工业数字化、网络化、智能化转型", []⟩
theorem rule_290cf068bc0e_26 (x : Record) :
    review check_290cf068bc0e_26 x = .missing ↔ gap check_290cf068bc0e_26 x :=
  missing_iff check_290cf068bc0e_26 x
example : tests check_290cf068bc0e_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第二十七条（节选）　市和区、县（市）人民政府应当推动生产性服务业、生活性服务业数字化发展，创新服务内容和模式，提升服务效率和质量。
并列三项任务
-/
def check_290cf068bc0e_27 : Rule := ⟨"市和区、县（市）人民政府", "推动生产性服务业、生活性服务业数字化发展", "创新服务内容和模式", ["提升服务效率和质量"]⟩
theorem rule_290cf068bc0e_27 (x : Record) :
    review check_290cf068bc0e_27 x = .missing ↔ gap check_290cf068bc0e_27 x :=
  missing_iff check_290cf068bc0e_27 x
example : tests check_290cf068bc0e_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第二十八条（节选）　市和区、县（市）农业农村主管部门应当提升农业数字化水平，加快实现农业现代化。
并列两项任务
-/
def check_290cf068bc0e_28 : Rule := ⟨"市和区、县（市）农业农村主管部门", "提升农业数字化水平", "加快实现农业现代化", []⟩
theorem rule_290cf068bc0e_28 (x : Record) :
    review check_290cf068bc0e_28 x = .missing ↔ gap check_290cf068bc0e_28 x :=
  missing_iff check_290cf068bc0e_28 x
example : tests check_290cf068bc0e_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第三十二条（节选）　市和区、县（市）科技、工业和信息化等有关主管部门应当支持数字经济领域龙头企业牵头组建创新联合体，提高数字产业市场竞争力。
并列两项任务
-/
def check_290cf068bc0e_32 : Rule := ⟨"市和区、县（市）科技、工业和信息化等有关主管部门", "支持数字经济领域龙头企业牵头组建创新联合体", "提高数字产业市场竞争力", []⟩
theorem rule_290cf068bc0e_32 (x : Record) :
    review check_290cf068bc0e_32 x = .missing ↔ gap check_290cf068bc0e_32 x :=
  missing_iff check_290cf068bc0e_32 x
example : tests check_290cf068bc0e_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第三十五条（节选）　市和区、县（市）人民政府应当鼓励金融机构加大对数字经济发展的支持，完善投融资服务体系，拓宽数字经济市场主体融资渠道，发挥市级政策性基金作用，支持数字经济领域重大项目建设。
并列五项任务
-/
def check_290cf068bc0e_35 : Rule := ⟨"市和区、县（市）人民政府", "鼓励金融机构加大对数字经济发展的支持", "完善投融资服务体系", ["拓宽数字经济市场主体融资渠道", "发挥市级政策性基金作用", "支持数字经济领域重大项目建设"]⟩
theorem rule_290cf068bc0e_35 (x : Record) :
    review check_290cf068bc0e_35 x = .missing ↔ gap check_290cf068bc0e_35 x :=
  missing_iff check_290cf068bc0e_35 x
example : tests check_290cf068bc0e_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第二十七条（节选）　市和区、县（市）人民政府应当加大对促进文明行为活动建设需要的基础设施的投入，加强其规划、建设和管理。
并列两项任务
-/
def check_4d4d502c67ce_27 : Rule := ⟨"市和区、县（市）人民政府", "加大对促进文明行为活动建设需要的基础设施的投入", "加强其规划、建设和管理", []⟩
theorem rule_4d4d502c67ce_27 (x : Record) :
    review check_4d4d502c67ce_27 x = .missing ↔ gap check_4d4d502c67ce_27 x :=
  missing_iff check_4d4d502c67ce_27 x
example : tests check_4d4d502c67ce_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第五条（节选）　市和区、县（市）人民政府应当完善林地保护执法机制，加强林地执法队伍建设。
并列两项任务
-/
def check_ea5a2d1917e1_5 : Rule := ⟨"市和区、县（市）人民政府", "完善林地保护执法机制", "加强林地执法队伍建设", []⟩
theorem rule_ea5a2d1917e1_5 (x : Record) :
    review check_ea5a2d1917e1_5 x = .missing ↔ gap check_ea5a2d1917e1_5 x :=
  missing_iff check_ea5a2d1917e1_5 x
example : tests check_ea5a2d1917e1_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第七条（节选）　市和区、县（市）人民政府应当建立森林生态效益补偿制度，加大对公益林的保护支持力度。
并列两项任务
-/
def check_ea5a2d1917e1_7 : Rule := ⟨"市和区、县（市）人民政府", "建立森林生态效益补偿制度", "加大对公益林的保护支持力度", []⟩
theorem rule_ea5a2d1917e1_7 (x : Record) :
    review check_ea5a2d1917e1_7 x = .missing ↔ gap check_ea5a2d1917e1_7 x :=
  missing_iff check_ea5a2d1917e1_7 x
example : tests check_ea5a2d1917e1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第十五条（节选）　市和区、县（市）、乡（镇）人民政府应当加强退化林地的改造和生态修复工作，提高林地建设质量。
并列两项任务
-/
def check_ea5a2d1917e1_15 : Rule := ⟨"市和区、县（市）、乡（镇）人民政府", "加强退化林地的改造和生态修复工作", "提高林地建设质量", []⟩
theorem rule_ea5a2d1917e1_15 (x : Record) :
    review check_ea5a2d1917e1_15 x = .missing ↔ gap check_ea5a2d1917e1_15 x :=
  missing_iff check_ea5a2d1917e1_15 x
example : tests check_ea5a2d1917e1_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第九条（节选）　乡镇、街道卫生院和社区卫生服务机构应当配备康复基本设施和专业人员，开展康复工作。
并列两项任务
-/
def check_b8507bae058c_9 : Rule := ⟨"乡镇、街道卫生院和社区卫生服务机构", "配备康复基本设施和专业人员", "开展康复工作", []⟩
theorem rule_b8507bae058c_9 (x : Record) :
    review check_b8507bae058c_9 x = .missing ↔ gap check_b8507bae058c_9 x :=
  missing_iff check_b8507bae058c_9 x
example : tests check_b8507bae058c_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第七条（节选）　市和区、县（市）人民政府应当建立健全水环境生态保护补偿机制，实行跨区河流断面水质超标补偿制度。
并列两项任务
-/
def check_f52b376657da_7 : Rule := ⟨"市和区、县（市）人民政府", "建立健全水环境生态保护补偿机制", "实行跨区河流断面水质超标补偿制度", []⟩
theorem rule_f52b376657da_7 (x : Record) :
    review check_f52b376657da_7 x = .missing ↔ gap check_f52b376657da_7 x :=
  missing_iff check_f52b376657da_7 x
example : tests check_f52b376657da_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第三十一条（节选）　市和区、县（市）人民政府应当制定再生水利用规划、计划，扩大再生水输配管网覆盖范围；
并列两项任务
-/
def check_f52b376657da_31 : Rule := ⟨"市和区、县（市）人民政府", "制定再生水利用规划、计划", "扩大再生水输配管网覆盖范围", []⟩
theorem rule_f52b376657da_31 (x : Record) :
    review check_f52b376657da_31 x = .missing ↔ gap check_f52b376657da_31 x :=
  missing_iff check_f52b376657da_31 x
example : tests check_f52b376657da_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第七条（节选）　市和区、县（市）人民政府应当加强对海绵城市建设的宣传，提高社会公众对海绵城市的认知和认同，引导、鼓励单位和个人参与海绵城市建设活动。
并列三项任务
-/
def check_a94f6905ce35_7 : Rule := ⟨"市和区、县（市）人民政府", "加强对海绵城市建设的宣传", "提高社会公众对海绵城市的认知和认同", ["引导、鼓励单位和个人参与海绵城市建设活动"]⟩
theorem rule_a94f6905ce35_7 (x : Record) :
    review check_a94f6905ce35_7 x = .missing ↔ gap check_a94f6905ce35_7 x :=
  missing_iff check_a94f6905ce35_7 x
example : tests check_a94f6905ce35_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第八条（节选）　市和区、县（市）人民政府应当鼓励、支持海绵城市建设的科学研究和技术创新，推广应用海绵城市新技术、新工艺、新材料和新设备，发挥科学技术在海绵城市建设和管理中的支撑作用。
并列三项任务
-/
def check_a94f6905ce35_8 : Rule := ⟨"市和区、县（市）人民政府", "鼓励、支持海绵城市建设的科学研究和技术创新", "推广应用海绵城市新技术、新工艺、新材料和新设备", ["发挥科学技术在海绵城市建设和管理中的支撑作用"]⟩
theorem rule_a94f6905ce35_8 (x : Record) :
    review check_a94f6905ce35_8 x = .missing ↔ gap check_a94f6905ce35_8 x :=
  missing_iff check_a94f6905ce35_8 x
example : tests check_a94f6905ce35_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第六条（节选）　市和区、县（市）人民政府应当建立湿地保护联席会议制度，加强部门间信息共享和执法协作，研究涉及湿地保护的重大事项，协调解决湿地保护的问题。
并列四项任务
-/
def check_72b2a6ac4a80_6 : Rule := ⟨"市和区、县（市）人民政府", "建立湿地保护联席会议制度", "加强部门间信息共享和执法协作", ["研究涉及湿地保护的重大事项", "协调解决湿地保护的问题"]⟩
theorem rule_72b2a6ac4a80_6 (x : Record) :
    review check_72b2a6ac4a80_6 x = .missing ↔ gap check_72b2a6ac4a80_6 x :=
  missing_iff check_72b2a6ac4a80_6 x
example : tests check_72b2a6ac4a80_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第二十九条（节选）　市和区、县（市）人民政府应当建立湿地生态补水协调机制，保障湿地生态用水。
并列两项任务
-/
def check_72b2a6ac4a80_29 : Rule := ⟨"市和区、县（市）人民政府", "建立湿地生态补水协调机制", "保障湿地生态用水", []⟩
theorem rule_72b2a6ac4a80_29 (x : Record) :
    review check_72b2a6ac4a80_29 x = .missing ↔ gap check_72b2a6ac4a80_29 x :=
  missing_iff check_72b2a6ac4a80_29 x
example : tests check_72b2a6ac4a80_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第七条（节选）　市和区、县（市）城乡建设主管部门以及其他有关主管部门应当建立、健全燃气安全监督管理制度，完善燃气安全治理体系，组织开展燃气法律、法规和安全知识宣传活动。
并列三项任务
-/
def check_0c4013472330_7 : Rule := ⟨"市和区、县（市）城乡建设主管部门以及其他有关主管部门", "建立、健全燃气安全监督管理制度", "完善燃气安全治理体系", ["组织开展燃气法律、法规和安全知识宣传活动"]⟩
theorem rule_0c4013472330_7 (x : Record) :
    review check_0c4013472330_7 x = .missing ↔ gap check_0c4013472330_7 x :=
  missing_iff check_0c4013472330_7 x
example : tests check_0c4013472330_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第二十四条（节选）　市和区、县（市）人民政府应当建立、健全燃气应急储备制度，组织编制燃气应急预案。
并列两项任务
-/
def check_0c4013472330_24 : Rule := ⟨"市和区、县（市）人民政府", "建立、健全燃气应急储备制度", "组织编制燃气应急预案", []⟩
theorem rule_0c4013472330_24 (x : Record) :
    review check_0c4013472330_24 x = .missing ↔ gap check_0c4013472330_24 x :=
  missing_iff check_0c4013472330_24 x
example : tests check_0c4013472330_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第二十五条（节选）　市和区、县（市）人民政府应当推进燃气储配站等应急设施建设，提高燃气应急保障能力；
并列两项任务
-/
def check_0c4013472330_25 : Rule := ⟨"市和区、县（市）人民政府", "推进燃气储配站等应急设施建设", "提高燃气应急保障能力", []⟩
theorem rule_0c4013472330_25 (x : Record) :
    review check_0c4013472330_25 x = .missing ↔ gap check_0c4013472330_25 x :=
  missing_iff check_0c4013472330_25 x
example : tests check_0c4013472330_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第三条（节选）　市和区、县（市）人民政府应当建立健全物业管理服务综合协调机制和目标责任制，督促有关部门依法履行监督管理职责，研究解决物业管理工作中的重大问题，促进物业服务发展与和谐社区建设。
并列四项任务
-/
def check_81d0ef21968e_3 : Rule := ⟨"市和区、县（市）人民政府", "建立健全物业管理服务综合协调机制和目标责任制", "督促有关部门依法履行监督管理职责", ["研究解决物业管理工作中的重大问题", "促进物业服务发展与和谐社区建设"]⟩
theorem rule_81d0ef21968e_3 (x : Record) :
    review check_81d0ef21968e_3 x = .missing ↔ gap check_81d0ef21968e_3 x :=
  missing_iff check_81d0ef21968e_3 x
example : tests check_81d0ef21968e_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第二十七条（节选）　电梯检验、检测机构应当建立电梯智能检验系统，实行电梯检验、检测工作全程电子化。
并列两项任务
-/
def check_14b30ad9922a_27 : Rule := ⟨"电梯检验、检测机构", "建立电梯智能检验系统", "实行电梯检验、检测工作全程电子化", []⟩
theorem rule_14b30ad9922a_27 (x : Record) :
    review check_14b30ad9922a_27 x = .missing ↔ gap check_14b30ad9922a_27 x :=
  missing_iff check_14b30ad9922a_27 x
example : tests check_14b30ad9922a_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第二十九条（节选）　市和区、县（市）市场监督管理部门应当运用大数据、物联网等信息技术，建立电梯安全公共信息服务平台和电梯质量安全评价体系，提高电梯安全管理水平。
并列三项任务
-/
def check_14b30ad9922a_29 : Rule := ⟨"市和区、县（市）市场监督管理部门", "运用大数据、物联网等信息技术", "建立电梯安全公共信息服务平台和电梯质量安全评价体系", ["提高电梯安全管理水平"]⟩
theorem rule_14b30ad9922a_29 (x : Record) :
    review check_14b30ad9922a_29 x = .missing ↔ gap check_14b30ad9922a_29 x :=
  missing_iff check_14b30ad9922a_29 x
example : tests check_14b30ad9922a_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第三十五条（节选）　市电梯应急救援主管部门应当建立健全电梯安全应急处置机制，督促应急处置机构联合行政救助力量、社会救援力量履行应急处置与救援职责；
并列两项任务
-/
def check_14b30ad9922a_35 : Rule := ⟨"市电梯应急救援主管部门", "建立健全电梯安全应急处置机制", "督促应急处置机构联合行政救助力量、社会救援力量履行应急处置与救援职责", []⟩
theorem rule_14b30ad9922a_35 (x : Record) :
    review check_14b30ad9922a_35 x = .missing ↔ gap check_14b30ad9922a_35 x :=
  missing_iff check_14b30ad9922a_35 x
example : tests check_14b30ad9922a_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第十二条（节选）　市和区、县（市）知识产权主管部门和知识产权管理部门应当引导自然人、法人和非法人组织通过著作权登记、专利申请、商标注册、地理标志申请、植物新品种申请、集成电路布图设计登记等方式，维护自身合法权益。
并列两项任务
-/
def check_e39de1ad2ede_12 : Rule := ⟨"市和区、县（市）知识产权主管部门和知识产权管理部门", "引导自然人、法人和非法人组织通过著作权登记、专利申请、商标注册、地理标志申请、植物新品种申请、集成电路布图设计登记等方式", "维护自身合法权益", []⟩
theorem rule_e39de1ad2ede_12 (x : Record) :
    review check_e39de1ad2ede_12 x = .missing ↔ gap check_e39de1ad2ede_12 x :=
  missing_iff check_e39de1ad2ede_12 x
example : tests check_e39de1ad2ede_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第十三条（节选）　市和区、县（市）知识产权主管部门应当加强对商业秘密保护组织、协调、指导和监管执法，推动建立健全商业秘密保护工作机制，引导商业秘密权利人建立完善商业秘密管理制度。
并列三项任务
-/
def check_e39de1ad2ede_13 : Rule := ⟨"市和区、县（市）知识产权主管部门", "加强对商业秘密保护组织、协调、指导和监管执法", "推动建立健全商业秘密保护工作机制", ["引导商业秘密权利人建立完善商业秘密管理制度"]⟩
theorem rule_e39de1ad2ede_13 (x : Record) :
    review check_e39de1ad2ede_13 x = .missing ↔ gap check_e39de1ad2ede_13 x :=
  missing_iff check_e39de1ad2ede_13 x
example : tests check_e39de1ad2ede_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第二十三条（节选）　市和区、县（市）人民政府应当推动建立市场主导、政府引导、社会参与、产学研相结合的创新体系，促进知识产权创造和运用。
并列两项任务
-/
def check_e39de1ad2ede_23 : Rule := ⟨"市和区、县（市）人民政府", "推动建立市场主导、政府引导、社会参与、产学研相结合的创新体系", "促进知识产权创造和运用", []⟩
theorem rule_e39de1ad2ede_23 (x : Record) :
    review check_e39de1ad2ede_23 x = .missing ↔ gap check_e39de1ad2ede_23 x :=
  missing_iff check_e39de1ad2ede_23 x
example : tests check_e39de1ad2ede_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第二十四条（节选）　市和区、县（市）知识产权主管部门应当引导企业、高等院校、科研机构建设产业知识产权运营中心、高价值专利培育中心，推动专利成果转化和产业化。
并列两项任务
-/
def check_e39de1ad2ede_24 : Rule := ⟨"市和区、县（市）知识产权主管部门", "引导企业、高等院校、科研机构建设产业知识产权运营中心、高价值专利培育中心", "推动专利成果转化和产业化", []⟩
theorem rule_e39de1ad2ede_24 (x : Record) :
    review check_e39de1ad2ede_24 x = .missing ↔ gap check_e39de1ad2ede_24 x :=
  missing_iff check_e39de1ad2ede_24 x
example : tests check_e39de1ad2ede_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第二十八条（节选）　市和区、县（市）知识产权主管部门和有关部门应当鼓励和支持企业、高等院校、科研机构以及相关服务机构，探索高端装备制造、生物医药、具身智能等新兴领域的知识产权保护模式，推动新业态创新发展。
并列三项任务
-/
def check_e39de1ad2ede_28 : Rule := ⟨"市和区、县（市）知识产权主管部门和有关部门", "鼓励和支持企业、高等院校、科研机构以及相关服务机构", "探索高端装备制造、生物医药、具身智能等新兴领域的知识产权保护模式", ["推动新业态创新发展"]⟩
theorem rule_e39de1ad2ede_28 (x : Record) :
    review check_e39de1ad2ede_28 x = .missing ↔ gap check_e39de1ad2ede_28 x :=
  missing_iff check_e39de1ad2ede_28 x
example : tests check_e39de1ad2ede_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第三十三条（节选）　市和区、县（市）人民政府应当建立健全知识产权公共服务体系，支持建设知识产权公共服务平台。
并列两项任务
-/
def check_e39de1ad2ede_33 : Rule := ⟨"市和区、县（市）人民政府", "建立健全知识产权公共服务体系", "支持建设知识产权公共服务平台", []⟩
theorem rule_e39de1ad2ede_33 (x : Record) :
    review check_e39de1ad2ede_33 x = .missing ↔ gap check_e39de1ad2ede_33 x :=
  missing_iff check_e39de1ad2ede_33 x
example : tests check_e39de1ad2ede_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第三十七条（节选）　市和区、县（市）知识产权主管部门和知识产权管理部门应当加强对知识产权服务机构的培育、引导和监管，推动知识产权服务机构健康规范发展。
并列两项任务
-/
def check_e39de1ad2ede_37 : Rule := ⟨"市和区、县（市）知识产权主管部门和知识产权管理部门", "加强对知识产权服务机构的培育、引导和监管", "推动知识产权服务机构健康规范发展", []⟩
theorem rule_e39de1ad2ede_37 (x : Record) :
    review check_e39de1ad2ede_37 x = .missing ↔ gap check_e39de1ad2ede_37 x :=
  missing_iff check_e39de1ad2ede_37 x
example : tests check_e39de1ad2ede_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第三十八条（节选）　市和区、县（市）知识产权主管部门和知识产权管理部门应当促进企业、高等院校、科研机构等单位的知识产权人才合作与交流，推动高层次人才与产业、企业精准对接。
并列两项任务
-/
def check_e39de1ad2ede_38 : Rule := ⟨"市和区、县（市）知识产权主管部门和知识产权管理部门", "促进企业、高等院校、科研机构等单位的知识产权人才合作与交流", "推动高层次人才与产业、企业精准对接", []⟩
theorem rule_e39de1ad2ede_38 (x : Record) :
    review check_e39de1ad2ede_38 x = .missing ↔ gap check_e39de1ad2ede_38 x :=
  missing_iff check_e39de1ad2ede_38 x
example : tests check_e39de1ad2ede_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第四条（节选）　各级人民政府应当发挥在社会信用体系建设中的表率作用，依法履行法定职责，建设诚信政府，加快政府守信践诺机制建设，建立完善政务诚信评价体系，加强公务员诚信管理和教育。
并列六项任务
-/
def check_7964b1f8de6f_4 : Rule := ⟨"各级人民政府", "发挥在社会信用体系建设中的表率作用", "依法履行法定职责", ["建设诚信政府", "加快政府守信践诺机制建设", "建立完善政务诚信评价体系", "加强公务员诚信管理和教育"]⟩
theorem rule_7964b1f8de6f_4 (x : Record) :
    review check_7964b1f8de6f_4 x = .missing ↔ gap check_7964b1f8de6f_4 x :=
  missing_iff check_7964b1f8de6f_4 x
example : tests check_7964b1f8de6f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第十七条（节选）　公共信用信息工作机构应当建立完善公共信用信息的查询登记管理制度，明确信息查询权限和程序，保存信息查询记录。
并列三项任务
-/
def check_7964b1f8de6f_17 : Rule := ⟨"公共信用信息工作机构", "建立完善公共信用信息的查询登记管理制度", "明确信息查询权限和程序", ["保存信息查询记录"]⟩
theorem rule_7964b1f8de6f_17 (x : Record) :
    review check_7964b1f8de6f_17 x = .missing ↔ gap check_7964b1f8de6f_17 x :=
  missing_iff check_7964b1f8de6f_17 x
example : tests check_7964b1f8de6f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第四十一条（节选）　市和区、县（市）人民政府应当制定促进社会信用服务业发展的政策和措施，推动社会信用业态和社会信用产品创新，鼓励社会资本进入社会信用服务市场，支持和规范社会信用服务行业发展。
并列四项任务
-/
def check_7964b1f8de6f_41 : Rule := ⟨"市和区、县（市）人民政府", "制定促进社会信用服务业发展的政策和措施", "推动社会信用业态和社会信用产品创新", ["鼓励社会资本进入社会信用服务市场", "支持和规范社会信用服务行业发展"]⟩
theorem rule_7964b1f8de6f_41 (x : Record) :
    review check_7964b1f8de6f_41 x = .missing ↔ gap check_7964b1f8de6f_41 x :=
  missing_iff check_7964b1f8de6f_41 x
example : tests check_7964b1f8de6f_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第十六条（节选）　市和区、县（市）人民政府应当完善科技成果转化机制，健全科技成果转化体系，加快科技成果转化为现实生产力。
并列三项任务
-/
def check_c66ead70a2b7_16 : Rule := ⟨"市和区、县（市）人民政府", "完善科技成果转化机制", "健全科技成果转化体系", ["加快科技成果转化为现实生产力"]⟩
theorem rule_c66ead70a2b7_16 (x : Record) :
    review check_c66ead70a2b7_16 x = .missing ↔ gap check_c66ead70a2b7_16 x :=
  missing_iff check_c66ead70a2b7_16 x
example : tests check_c66ead70a2b7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第十八条（节选）　市和区、县（市）人民政府应当加大科技成果转化应用场景建设和开放力度，支持在公共安全、公共交通、卫生健康、文化教育、生态环境、综合能源利用等领域应用新技术、新产品、新服务、新模式。
并列两项任务
-/
def check_c66ead70a2b7_18 : Rule := ⟨"市和区、县（市）人民政府", "加大科技成果转化应用场景建设和开放力度", "支持在公共安全、公共交通、卫生健康、文化教育、生态环境、综合能源利用等领域应用新技术、新产品、新服务、新模式", []⟩
theorem rule_c66ead70a2b7_18 (x : Record) :
    review check_c66ead70a2b7_18 x = .missing ↔ gap check_c66ead70a2b7_18 x :=
  missing_iff check_c66ead70a2b7_18 x
example : tests check_c66ead70a2b7_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第三十二条（节选）　市和区、县（市）人民政府应当制定并实施科学技术人才发展规划，完善人才培养、引进、使用、激励、保障等各项制度。
并列两项任务
-/
def check_c66ead70a2b7_32 : Rule := ⟨"市和区、县（市）人民政府", "制定并实施科学技术人才发展规划", "完善人才培养、引进、使用、激励、保障等各项制度", []⟩
theorem rule_c66ead70a2b7_32 (x : Record) :
    review check_c66ead70a2b7_32 x = .missing ↔ gap check_c66ead70a2b7_32 x :=
  missing_iff check_c66ead70a2b7_32 x
example : tests check_c66ead70a2b7_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第三十三条（节选）　市和区、县（市）人民政府、企业事业单位和社会组织应当采取措施，完善体现知识、技术等创新要素价值的收益分配机制，优化收入结构，建立工资稳定增长机制，提高科学技术人员的工资水平；
并列五项任务
-/
def check_c66ead70a2b7_33 : Rule := ⟨"市和区、县（市）人民政府、企业事业单位和社会组织", "采取措施", "完善体现知识、技术等创新要素价值的收益分配机制", ["优化收入结构", "建立工资稳定增长机制", "提高科学技术人员的工资水平"]⟩
theorem rule_c66ead70a2b7_33 (x : Record) :
    review check_c66ead70a2b7_33 x = .missing ↔ gap check_c66ead70a2b7_33 x :=
  missing_iff check_c66ead70a2b7_33 x
example : tests check_c66ead70a2b7_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第四十三条（节选）　市和区、县（市）人民政府应当制定科技金融支持政策，优化科技金融服务机制，加强科技企业投融资平台建设，支持设立科技金融服务机构，鼓励金融机构创新科技金融产品和服务，建立覆盖科技创新全生命周期的投融资体系。
并列六项任务
-/
def check_c66ead70a2b7_43 : Rule := ⟨"市和区、县（市）人民政府", "制定科技金融支持政策", "优化科技金融服务机制", ["加强科技企业投融资平台建设", "支持设立科技金融服务机构", "鼓励金融机构创新科技金融产品和服务", "建立覆盖科技创新全生命周期的投融资体系"]⟩
theorem rule_c66ead70a2b7_43 (x : Record) :
    review check_c66ead70a2b7_43 x = .missing ↔ gap check_c66ead70a2b7_43 x :=
  missing_iff check_c66ead70a2b7_43 x
example : tests check_c66ead70a2b7_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第五十二条（节选）　财政、审计、科技等部门应当加强财会监督、审计监督与日常监督的贯通协调，实行监督检查的信息共享。
并列两项任务
-/
def check_c66ead70a2b7_52 : Rule := ⟨"财政、审计、科技等部门", "加强财会监督、审计监督与日常监督的贯通协调", "实行监督检查的信息共享", []⟩
theorem rule_c66ead70a2b7_52 (x : Record) :
    review check_c66ead70a2b7_52 x = .missing ↔ gap check_c66ead70a2b7_52 x :=
  missing_iff check_c66ead70a2b7_52 x
example : tests check_c66ead70a2b7_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第五十五条（节选）　市和区、县（市）人民政府及相关行业主管部门应当完善科研诚信管理工作机制和责任体系，强化科技创新活动全流程诚信管理，建立科技监督联合调查和惩戒机制，实施科研诚信绩效评估评价。
并列四项任务
-/
def check_c66ead70a2b7_55 : Rule := ⟨"市和区、县（市）人民政府及相关行业主管部门", "完善科研诚信管理工作机制和责任体系", "强化科技创新活动全流程诚信管理", ["建立科技监督联合调查和惩戒机制", "实施科研诚信绩效评估评价"]⟩
theorem rule_c66ead70a2b7_55 (x : Record) :
    review check_c66ead70a2b7_55 x = .missing ↔ gap check_c66ead70a2b7_55 x :=
  missing_iff check_c66ead70a2b7_55 x
example : tests check_c66ead70a2b7_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第七条（节选）　市和区、县（市）人民政府及其相关主管部门应当制定政策，引导和鼓励耕地使用者加强耕地质量保护。
并列两项任务
-/
def check_cc8bf1ee6755_7 : Rule := ⟨"市和区、县（市）人民政府及其相关主管部门", "制定政策", "引导和鼓励耕地使用者加强耕地质量保护", []⟩
theorem rule_cc8bf1ee6755_7 (x : Record) :
    review check_cc8bf1ee6755_7 x = .missing ↔ gap check_cc8bf1ee6755_7 x :=
  missing_iff check_cc8bf1ee6755_7 x
example : tests check_cc8bf1ee6755_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第十三条（节选）　市和区、县（市）人民政府应当组织相关部门加强对耕地质量保护技术的推广和应用，鼓励引进先进的耕地质量保护技术，推进耕地质量科技成果的产业化，推广使用新型农机具，加强对耕地使用者的指导和培训。
并列五项任务
-/
def check_cc8bf1ee6755_13 : Rule := ⟨"市和区、县（市）人民政府", "组织相关部门加强对耕地质量保护技术的推广和应用", "鼓励引进先进的耕地质量保护技术", ["推进耕地质量科技成果的产业化", "推广使用新型农机具", "加强对耕地使用者的指导和培训"]⟩
theorem rule_cc8bf1ee6755_13 (x : Record) :
    review check_cc8bf1ee6755_13 x = .missing ↔ gap check_cc8bf1ee6755_13 x :=
  missing_iff check_cc8bf1ee6755_13 x
example : tests check_cc8bf1ee6755_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第二十二条（节选）　市和区、县（市）农业农村主管部门应当开展耕地质量监测与评价工作，完善耕地质量监测网络，调查耕地质量状况；
并列三项任务
-/
def check_cc8bf1ee6755_22 : Rule := ⟨"市和区、县（市）农业农村主管部门", "开展耕地质量监测与评价工作", "完善耕地质量监测网络", ["调查耕地质量状况"]⟩
theorem rule_cc8bf1ee6755_22 (x : Record) :
    review check_cc8bf1ee6755_22 x = .missing ↔ gap check_cc8bf1ee6755_22 x :=
  missing_iff check_cc8bf1ee6755_22 x
example : tests check_cc8bf1ee6755_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第三十五条（节选）　市和区、县（市）安全生产监督管理部门应当设立职业卫生专家库，参与建设项目职业卫生评审、职业卫生技术服务机构资质评审、职业病危害事故调查等工作。
并列两项任务
-/
def check_2510e7210ace_35 : Rule := ⟨"市和区、县（市）安全生产监督管理部门", "设立职业卫生专家库", "参与建设项目职业卫生评审、职业卫生技术服务机构资质评审、职业病危害事故调查等工作", []⟩
theorem rule_2510e7210ace_35 (x : Record) :
    review check_2510e7210ace_35 x = .missing ↔ gap check_2510e7210ace_35 x :=
  missing_iff check_2510e7210ace_35 x
example : tests check_2510e7210ace_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第十六条（节选）　邮政企业、快递企业应当建立突发事件应急工作机制，制定邮路安全应急预案。
并列两项任务
-/
def check_b4208d65eeef_16 : Rule := ⟨"邮政企业、快递企业", "建立突发事件应急工作机制", "制定邮路安全应急预案", []⟩
theorem rule_b4208d65eeef_16 (x : Record) :
    review check_b4208d65eeef_16 x = .missing ↔ gap check_b4208d65eeef_16 x :=
  missing_iff check_b4208d65eeef_16 x
example : tests check_b4208d65eeef_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第四条（节选）　市人民政府应当加强对院前医疗急救工作的领导，明确市和区、县（市）人民政府及其有关主管部门各自的职责，建立和完善院前医疗急救工作考核评价制度。
并列三项任务
-/
def check_12142d42b192_4 : Rule := ⟨"市人民政府", "加强对院前医疗急救工作的领导", "明确市和区、县（市）人民政府及其有关主管部门各自的职责", ["建立和完善院前医疗急救工作考核评价制度"]⟩
theorem rule_12142d42b192_4 (x : Record) :
    review check_12142d42b192_4 x = .missing ↔ gap check_12142d42b192_4 x :=
  missing_iff check_12142d42b192_4 x
example : tests check_12142d42b192_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第十二条（节选）　市和区、县（市）卫生健康主管部门应当加强院前医疗急救网络与院内急诊实时信息交互平台建设，完善院前院内一体化急危重症救治体系。
并列两项任务
-/
def check_12142d42b192_12 : Rule := ⟨"市和区、县（市）卫生健康主管部门", "加强院前医疗急救网络与院内急诊实时信息交互平台建设", "完善院前院内一体化急危重症救治体系", []⟩
theorem rule_12142d42b192_12 (x : Record) :
    review check_12142d42b192_12 x = .missing ↔ gap check_12142d42b192_12 x :=
  missing_iff check_12142d42b192_12 x
example : tests check_12142d42b192_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
