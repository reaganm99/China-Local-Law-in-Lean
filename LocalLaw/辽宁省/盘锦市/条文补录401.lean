import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第十四条（节选）　市、县（区）生态环境主管部门应当将排污企业的环境信用信息纳入环境信用评价管理，并依法向社会公布。
并列义务
-/
def check_cd7a6bbd4b11_14 : Clause := .both "市、县（区）生态环境主管部门" "将排污企业的环境信用信息纳入环境信用评价管理" "依法向社会公布"
theorem rule_cd7a6bbd4b11_14 (f : Key → Fact) :
    evaluate check_cd7a6bbd4b11_14 f = .opposed ↔ Opposed check_cd7a6bbd4b11_14 f :=
  opposed_iff _ _
example : probes check_cd7a6bbd4b11_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第四十三条（节选）　有关企业事业单位应当根据重污染天气应急预案的要求编制重污染天气应急响应操作方案，并按照规定执行相应的应急措施。
并列义务
-/
def check_cd7a6bbd4b11_43 : Clause := .both "有关企业事业单位" "根据重污染天气应急预案的要求编制重污染天气应急响应操作方案" "按照规定执行相应的应急措施"
theorem rule_cd7a6bbd4b11_43 (f : Key → Fact) :
    evaluate check_cd7a6bbd4b11_43 f = .opposed ↔ Opposed check_cd7a6bbd4b11_43 f :=
  opposed_iff _ _
example : probes check_cd7a6bbd4b11_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第十条（节选）　发现涉及结构安全重大质量问题的，监理单位应当要求施工单位立即停工整改。
条件义务
-/
def check_8dc7d9afe504_10 : Clause := .duty "发现涉及结构安全重大质量问题的" "监理单位" "要求施工单位立即停工整改"
theorem rule_8dc7d9afe504_10 (f : Key → Fact) :
    evaluate check_8dc7d9afe504_10 f = .opposed ↔ Opposed check_8dc7d9afe504_10 f :=
  opposed_iff _ _
example : probes check_8dc7d9afe504_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第二十三条（节选）　志愿者和志愿服务组织依照规定在公共场所开展志愿服务活动的，相关单位应当提供便利。
条件义务
-/
def check_94ed7415319b_23 : Clause := .duty "志愿者和志愿服务组织依照规定在公共场所开展志愿服务活动的" "相关单位" "提供便利"
theorem rule_94ed7415319b_23 (f : Key → Fact) :
    evaluate check_94ed7415319b_23 f = .opposed ↔ Opposed check_94ed7415319b_23 f :=
  opposed_iff _ _
example : probes check_94ed7415319b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第三十五条（节选）　行政执法部门对不文明行为人作出处罚的，应当按照有关规定将处罚情况录入文明行为信用信息系统。
条件义务
-/
def check_94ed7415319b_35 : Clause := .duty "行政执法部门对不文明行为人作出处罚的" "" "按照有关规定将处罚情况录入文明行为信用信息系统"
theorem rule_94ed7415319b_35 (f : Key → Fact) :
    evaluate check_94ed7415319b_35 f = .opposed ↔ Opposed check_94ed7415319b_35 f :=
  opposed_iff _ _
example : probes check_94ed7415319b_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第三十一条（节选）　办理丧事需要举行宗教仪式的，应当遵守国家有关宗教事务管理的规定。
条件义务
-/
def check_dad7e0fe9aa0_31 : Clause := .duty "办理丧事需要举行宗教仪式的" "" "遵守国家有关宗教事务管理的规定"
theorem rule_dad7e0fe9aa0_31 (f : Key → Fact) :
    evaluate check_dad7e0fe9aa0_31 f = .opposed ↔ Opposed check_dad7e0fe9aa0_31 f :=
  opposed_iff _ _
example : probes check_dad7e0fe9aa0_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第九条（节选）　市、县（区）人民政府应当组织气象主管机构和有关部门编制本行政区域的气象灾害应急预案，并依法按照有关规定报送备案。
并列义务
-/
def check_5f91d40d7d95_9 : Clause := .both "市、县（区）人民政府" "组织气象主管机构和有关部门编制本行政区域的气象灾害应急预案" "依法按照有关规定报送备案"
theorem rule_5f91d40d7d95_9 (f : Key → Fact) :
    evaluate check_5f91d40d7d95_9 f = .opposed ↔ Opposed check_5f91d40d7d95_9 f :=
  opposed_iff _ _
example : probes check_5f91d40d7d95_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19
原文节选
第二条（节选）　市、县（区）人民政府应当加强对烟花爆竹燃放管理工作的组织领导和统筹协调，并将烟花爆竹燃放管理经费列入本级财政预算。
并列义务
-/
def check_6a568b347129_2 : Clause := .both "市、县（区）人民政府" "加强对烟花爆竹燃放管理工作的组织领导和统筹协调" "将烟花爆竹燃放管理经费列入本级财政预算"
theorem rule_6a568b347129_2 (f : Key → Fact) :
    evaluate check_6a568b347129_2 f = .opposed ↔ Opposed check_6a568b347129_2 f :=
  opposed_iff _ _
example : probes check_6a568b347129_2 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19
原文节选
第十四条（节选）　违反本规定受到行政处罚的，应当依法将相关信息纳入公共信用信息平台。
条件义务
-/
def check_6a568b347129_14 : Clause := .duty "违反本规定受到行政处罚的" "" "依法将相关信息纳入公共信用信息平台"
theorem rule_6a568b347129_14 (f : Key → Fact) :
    evaluate check_6a568b347129_14 f = .opposed ↔ Opposed check_6a568b347129_14 f :=
  opposed_iff _ _
example : probes check_6a568b347129_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第二十一条（节选）　市、县价格行政主管部门应当会同住房和城乡建设行政主管部门制定物业服务收费政府指导价，并向社会公布。
并列义务
-/
def check_7ec2117abf3f_21 : Clause := .both "市、县价格行政主管部门" "会同住房和城乡建设行政主管部门制定物业服务收费政府指导价" "向社会公布"
theorem rule_7ec2117abf3f_21 (f : Key → Fact) :
    evaluate check_7ec2117abf3f_21 f = .opposed ↔ Opposed check_7ec2117abf3f_21 f :=
  opposed_iff _ _
example : probes check_7ec2117abf3f_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第二十七条（节选）　业主对车辆有保管要求的，应当与物业服务企业另行约定。
条件义务
-/
def check_7ec2117abf3f_27 : Clause := .duty "业主对车辆有保管要求的" "" "与物业服务企业另行约定"
theorem rule_7ec2117abf3f_27 (f : Key → Fact) :
    evaluate check_7ec2117abf3f_27 f = .opposed ↔ Opposed check_7ec2117abf3f_27 f :=
  opposed_iff _ _
example : probes check_7ec2117abf3f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第十八条（节选）　生活垃圾分类管理责任人发现收集运输单位违反分类收集运输规定的，应当向相关行政执法部门报告。
条件义务
-/
def check_89320eefb500_18 : Clause := .duty "生活垃圾分类管理责任人发现收集运输单位违反分类收集运输规定的" "" "向相关行政执法部门报告"
theorem rule_89320eefb500_18 (f : Key → Fact) :
    evaluate check_89320eefb500_18 f = .opposed ↔ Opposed check_89320eefb500_18 f :=
  opposed_iff _ _
example : probes check_89320eefb500_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
