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

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第三十二条（节选）　有关机关、组织应当认真研究办理代表建议、批评和意见，并自交办之日起三个月内答复。
并列义务
-/
def check_7867c84ff0fc_32 : Clause := .both "有关机关、组织" "认真研究办理代表建议、批评和意见" "自交办之日起三个月内答复"
theorem rule_7867c84ff0fc_32 (f : Key → Fact) :
    evaluate check_7867c84ff0fc_32 f = .opposed ↔ Opposed check_7867c84ff0fc_32 f :=
  opposed_iff _ _
example : probes check_7867c84ff0fc_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第五十一条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_7867c84ff0fc_51 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_7867c84ff0fc_51 (f : Key → Fact) :
    evaluate check_7867c84ff0fc_51 f = .opposed ↔ Opposed check_7867c84ff0fc_51 f :=
  opposed_iff _ _
example : probes check_7867c84ff0fc_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第五十四条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_7867c84ff0fc_54 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_7867c84ff0fc_54 (f : Key → Fact) :
    evaluate check_7867c84ff0fc_54 f = .opposed ↔ Opposed check_7867c84ff0fc_54 f :=
  opposed_iff _ _
example : probes check_7867c84ff0fc_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第二十三条（节选）　养犬人领回犬只的，应当承担犬只在收容机构期间产生的费用。
条件义务
-/
def check_04aa9fbc68e8_23 : Clause := .duty "养犬人领回犬只的" "" "承担犬只在收容机构期间产生的费用"
theorem rule_04aa9fbc68e8_23 (f : Key → Fact) :
    evaluate check_04aa9fbc68e8_23 f = .opposed ↔ Opposed check_04aa9fbc68e8_23 f :=
  opposed_iff _ _
example : probes check_04aa9fbc68e8_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第二十条（节选）　不列入议程的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_cfaec50ad22c_20 : Clause := .duty "不列入议程的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_cfaec50ad22c_20 (f : Key → Fact) :
    evaluate check_cfaec50ad22c_20 f = .opposed ↔ Opposed check_cfaec50ad22c_20 f :=
  opposed_iff _ _
example : probes check_cfaec50ad22c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第三十七条（节选）　修改法规的，应当提交修改前后的对照文本。
条件义务
-/
def check_cfaec50ad22c_37 : Clause := .duty "修改法规的" "" "提交修改前后的对照文本"
theorem rule_cfaec50ad22c_37 (f : Key → Fact) :
    evaluate check_cfaec50ad22c_37 f = .opposed ↔ Opposed check_cfaec50ad22c_37 f :=
  opposed_iff _ _
example : probes check_cfaec50ad22c_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第四十四条（节选）　法规案设定行政许可、行政收费、行政处罚、行政强制以及涉及社会公众切身利益等内容的，应当具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况。
条件义务
-/
def check_cfaec50ad22c_44 : Clause := .duty "法规案设定行政许可、行政收费、行政处罚、行政强制以及涉及社会公众切身利益等内容的" "" "具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况"
theorem rule_cfaec50ad22c_44 (f : Key → Fact) :
    evaluate check_cfaec50ad22c_44 f = .opposed ↔ Opposed check_cfaec50ad22c_44 f :=
  opposed_iff _ _
example : probes check_cfaec50ad22c_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第五十一条（节选）　地方性法规施行满二年的，实施法规的主管机关应当向常务委员会书面报告法规的实施情况。
条件义务
-/
def check_cfaec50ad22c_51 : Clause := .duty "地方性法规施行满二年的" "实施法规的主管机关" "向常务委员会书面报告法规的实施情况"
theorem rule_cfaec50ad22c_51 (f : Key → Fact) :
    evaluate check_cfaec50ad22c_51 f = .opposed ↔ Opposed check_cfaec50ad22c_51 f :=
  opposed_iff _ _
example : probes check_cfaec50ad22c_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第六条（节选）　人大街道工委主任、副主任或者委员因工作调整、岗位变动等不能履职的，应当提交辞职申请并由区人大常委会批准。
条件义务
-/
def check_896356ca6346_6 : Clause := .duty "人大街道工委主任、副主任或者委员因工作调整、岗位变动等不能履职的" "" "提交辞职申请并由区人大常委会批准"
theorem rule_896356ca6346_6 (f : Key → Fact) :
    evaluate check_896356ca6346_6 f = .opposed ↔ Opposed check_896356ca6346_6 f :=
  opposed_iff _ _
example : probes check_896356ca6346_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第十六条（节选）　组织编制机关应当向市人民代表大会常务委员会和原审批机关提交评估报告，并附具征求意见的情况。
并列义务
-/
def check_19c1c03c1a7a_16 : Clause := .both "组织编制机关" "向市人民代表大会常务委员会和原审批机关提交评估报告" "附具征求意见的情况"
theorem rule_19c1c03c1a7a_16 (f : Key → Fact) :
    evaluate check_19c1c03c1a7a_16 f = .opposed ↔ Opposed check_19c1c03c1a7a_16 f :=
  opposed_iff _ _
example : probes check_19c1c03c1a7a_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第二十九条（节选）　市、区人民政府应当向本级人民代表大会常务委员会报告城乡规划的实施情况，并接受监督。
并列义务
-/
def check_19c1c03c1a7a_29 : Clause := .both "市、区人民政府" "向本级人民代表大会常务委员会报告城乡规划的实施情况" "接受监督"
theorem rule_19c1c03c1a7a_29 (f : Key → Fact) :
    evaluate check_19c1c03c1a7a_29 f = .opposed ↔ Opposed check_19c1c03c1a7a_29 f :=
  opposed_iff _ _
example : probes check_19c1c03c1a7a_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第三十四条（节选）　整改后符合规划要求需要补办相关手续的，建设单位或者个人应当自收到市自然资源主管部门通知之日起三个月内补办。
条件义务
-/
def check_19c1c03c1a7a_34 : Clause := .duty "整改后符合规划要求需要补办相关手续的" "建设单位或者个人" "自收到市自然资源主管部门通知之日起三个月内补办"
theorem rule_19c1c03c1a7a_34 (f : Key → Fact) :
    evaluate check_19c1c03c1a7a_34 f = .opposed ↔ Opposed check_19c1c03c1a7a_34 f :=
  opposed_iff _ _
example : probes check_19c1c03c1a7a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第十三条（节选）　公园广场内建（构）筑物等用于经营的，应当符合国有资产管理的有关规定。
条件义务
-/
def check_1ef173631a3d_13 : Clause := .duty "公园广场内建（构）筑物等用于经营的" "" "符合国有资产管理的有关规定"
theorem rule_1ef173631a3d_13 (f : Key → Fact) :
    evaluate check_1ef173631a3d_13 f = .opposed ↔ Opposed check_1ef173631a3d_13 f :=
  opposed_iff _ _
example : probes check_1ef173631a3d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第十七条（节选）　发生地震等重大灾害或者其他突发事件需要进入公园广场避灾避险的，公园广场管理机构应当及时、有序地引导避险人员到指定的应急避险区域。
条件义务
-/
def check_1ef173631a3d_17 : Clause := .duty "发生地震等重大灾害或者其他突发事件需要进入公园广场避灾避险的" "公园广场管理机构" "及时、有序地引导避险人员到指定的应急避险区域"
theorem rule_1ef173631a3d_17 (f : Key → Fact) :
    evaluate check_1ef173631a3d_17 f = .opposed ↔ Opposed check_1ef173631a3d_17 f :=
  opposed_iff _ _
example : probes check_1ef173631a3d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第十条（节选）　因调整减少规划绿地的，应当补足相同面积的规划绿地。
条件义务
-/
def check_bf6d1108ee5d_10 : Clause := .duty "因调整减少规划绿地的" "" "补足相同面积的规划绿地"
theorem rule_bf6d1108ee5d_10 (f : Key → Fact) :
    evaluate check_bf6d1108ee5d_10 f = .opposed ↔ Opposed check_bf6d1108ee5d_10 f :=
  opposed_iff _ _
example : probes check_bf6d1108ee5d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第十一条（节选）　建设项目不能按照规定的标准建设的，应当在区城市绿化主管部门指定的区域承担相应面积的绿化建设任务。
条件义务
-/
def check_bf6d1108ee5d_11 : Clause := .duty "建设项目不能按照规定的标准建设的" "" "在区城市绿化主管部门指定的区域承担相应面积的绿化建设任务"
theorem rule_bf6d1108ee5d_11 (f : Key → Fact) :
    evaluate check_bf6d1108ee5d_11 f = .opposed ↔ Opposed check_bf6d1108ee5d_11 f :=
  opposed_iff _ _
example : probes check_bf6d1108ee5d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第二十五条（节选）　树木生长影响管线、交通等公共设施安全的，相关设施管理单位或者部门应当按照兼顾设施安全使用和树木正常生长的原则组织修剪。
条件义务
-/
def check_bf6d1108ee5d_25 : Clause := .duty "树木生长影响管线、交通等公共设施安全的" "相关设施管理单位或者部门" "按照兼顾设施安全使用和树木正常生长的原则组织修剪"
theorem rule_bf6d1108ee5d_25 (f : Key → Fact) :
    evaluate check_bf6d1108ee5d_25 f = .opposed ↔ Opposed check_bf6d1108ee5d_25 f :=
  opposed_iff _ _
example : probes check_bf6d1108ee5d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第十五条（节选）　地方性法规规定严重失信主体名单制度的，应当同时规定名单认定标准。
条件义务
-/
def check_7d8aeb5944ad_15 : Clause := .duty "地方性法规规定严重失信主体名单制度的" "" "同时规定名单认定标准"
theorem rule_7d8aeb5944ad_15 (f : Key → Fact) :
    evaluate check_7d8aeb5944ad_15 f = .opposed ↔ Opposed check_7d8aeb5944ad_15 f :=
  opposed_iff _ _
example : probes check_7d8aeb5944ad_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
