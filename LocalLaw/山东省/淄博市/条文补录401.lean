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

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第十七条（节选）　因终止、解除劳动关系或者其他原因离开原单位的，应当将已完成或者尚在进行的与职务发明创造有关的实验材料、试验记录、样品样机以及其他不公开的内部技术资料等归还原单位。
条件义务
-/
def check_c70014a067ec_17 : Clause := .duty "因终止、解除劳动关系或者其他原因离开原单位的" "" "将已完成或者尚在进行的与职务发明创造有关的实验材料、试验记录、样品样机以及其他不公开的内部技术资料等归还原单位"
theorem rule_c70014a067ec_17 (f : Key → Fact) :
    evaluate check_c70014a067ec_17 f = .opposed ↔ Opposed check_c70014a067ec_17 f :=
  opposed_iff _ _
example : probes check_c70014a067ec_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第二十二条（节选）　对外贸易经营者出口产品涉及新技术和发明创造的，应当就所涉及技术领域检索进口方所在国家或者地区的专利文献。
条件义务
-/
def check_c70014a067ec_22 : Clause := .duty "对外贸易经营者出口产品涉及新技术和发明创造的" "" "就所涉及技术领域检索进口方所在国家或者地区的专利文献"
theorem rule_c70014a067ec_22 (f : Key → Fact) :
    evaluate check_c70014a067ec_22 f = .opposed ↔ Opposed check_c70014a067ec_22 f :=
  opposed_iff _ _
example : probes check_c70014a067ec_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第十四条（节选）　确需改变的，应当按照规定的程序报批。
条件义务
-/
def check_be37a6e5850b_14 : Clause := .duty "确需改变的" "" "按照规定的程序报批"
theorem rule_be37a6e5850b_14 (f : Key → Fact) :
    evaluate check_be37a6e5850b_14 f = .opposed ↔ Opposed check_be37a6e5850b_14 f :=
  opposed_iff _ _
example : probes check_be37a6e5850b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第十条（节选）　确需修改或者变更的，应当报原批准机关批准。
条件义务
-/
def check_a29dac7b1305_10 : Clause := .duty "确需修改或者变更的" "" "报原批准机关批准"
theorem rule_a29dac7b1305_10 (f : Key → Fact) :
    evaluate check_a29dac7b1305_10 f = .opposed ↔ Opposed check_a29dac7b1305_10 f :=
  opposed_iff _ _
example : probes check_a29dac7b1305_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第十四条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_a29dac7b1305_14 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_a29dac7b1305_14 (f : Key → Fact) :
    evaluate check_a29dac7b1305_14 f = .opposed ↔ Opposed check_a29dac7b1305_14 f :=
  opposed_iff _ _
example : probes check_a29dac7b1305_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第二十条（节选）　通过公共信息网络发布信息的，应当对信息的真实性和合法性负责。
条件义务
-/
def check_a29dac7b1305_20 : Clause := .duty "通过公共信息网络发布信息的" "" "对信息的真实性和合法性负责"
theorem rule_a29dac7b1305_20 (f : Key → Fact) :
    evaluate check_a29dac7b1305_20 f = .opposed ↔ Opposed check_a29dac7b1305_20 f :=
  opposed_iff _ _
example : probes check_a29dac7b1305_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第五十二条（节选）　受理举报的部门应当依法处理，并将处理结果告知举报人。
并列义务
-/
def check_4e77e667146b_52 : Clause := .both "受理举报的部门" "依法处理" "将处理结果告知举报人"
theorem rule_4e77e667146b_52 (f : Key → Fact) :
    evaluate check_4e77e667146b_52 f = .opposed ↔ Opposed check_4e77e667146b_52 f :=
  opposed_iff _ _
example : probes check_4e77e667146b_52 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第十三条（节选）　未经审验或者审验不合格的，不得投入营运。
条件禁止
-/
def check_84ff438e164a_13 : Clause := .ban "未经审验或者审验不合格的" "" "投入营运"
theorem rule_84ff438e164a_13 (f : Key → Fact) :
    evaluate check_84ff438e164a_13 f = .opposed ↔ Opposed check_84ff438e164a_13 f :=
  opposed_iff _ _
example : probes check_84ff438e164a_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第二十八条（节选）　有条件的，应当建设港湾式停靠站点和设施。
条件义务
-/
def check_84ff438e164a_28 : Clause := .duty "有条件的" "" "建设港湾式停靠站点和设施"
theorem rule_84ff438e164a_28 (f : Key → Fact) :
    evaluate check_84ff438e164a_28 f = .opposed ↔ Opposed check_84ff438e164a_28 f :=
  opposed_iff _ _
example : probes check_84ff438e164a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第四条（节选）　市、区县人民政府应当组织有关部门制定农业综合开发项目的管护计划，并督促落实。
并列义务
-/
def check_214e34e24580_4 : Clause := .both "市、区县人民政府" "组织有关部门制定农业综合开发项目的管护计划" "督促落实"
theorem rule_214e34e24580_4 (f : Key → Fact) :
    evaluate check_214e34e24580_4 f = .opposed ↔ Opposed check_214e34e24580_4 f :=
  opposed_iff _ _
example : probes check_214e34e24580_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第十四条（节选）　确需改变项目性质或者转产、转营的，应当报告原批准机关。
条件义务
-/
def check_214e34e24580_14 : Clause := .duty "确需改变项目性质或者转产、转营的" "" "报告原批准机关"
theorem rule_214e34e24580_14 (f : Key → Fact) :
    evaluate check_214e34e24580_14 f = .opposed ↔ Opposed check_214e34e24580_14 f :=
  opposed_iff _ _
example : probes check_214e34e24580_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第五条（节选）　市、区县人民政府应当加强对地下管线管理工作的综合协调，并将地下管线普查、补测补绘以及地下管线信息综合管理系统维护经费纳入同级财政预算。
并列义务
-/
def check_c7fd25d443ef_5 : Clause := .both "市、区县人民政府" "加强对地下管线管理工作的综合协调" "将地下管线普查、补测补绘以及地下管线信息综合管理系统维护经费纳入同级财政预算"
theorem rule_c7fd25d443ef_5 (f : Key → Fact) :
    evaluate check_c7fd25d443ef_5 f = .opposed ↔ Opposed check_c7fd25d443ef_5 f :=
  opposed_iff _ _
example : probes check_c7fd25d443ef_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第十四条（节选）　新建、改建、扩建地下管线工程的，建设单位应当到规划行政管理部门申请办理建设工程规划许可证。
条件义务
-/
def check_c7fd25d443ef_14 : Clause := .duty "新建、改建、扩建地下管线工程的" "建设单位" "到规划行政管理部门申请办理建设工程规划许可证"
theorem rule_c7fd25d443ef_14 (f : Key → Fact) :
    evaluate check_c7fd25d443ef_14 f = .opposed ↔ Opposed check_c7fd25d443ef_14 f :=
  opposed_iff _ _
example : probes check_c7fd25d443ef_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第二十五条（节选）　需要分段竣工验收的，建设单位应当依法组织竣工验收。
条件义务
-/
def check_c7fd25d443ef_25 : Clause := .duty "需要分段竣工验收的" "建设单位" "依法组织竣工验收"
theorem rule_c7fd25d443ef_25 (f : Key → Fact) :
    evaluate check_c7fd25d443ef_25 f = .opposed ↔ Opposed check_c7fd25d443ef_25 f :=
  opposed_iff _ _
example : probes check_c7fd25d443ef_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第二十条（节选）　建设单位注销或者撤销的，建设单位应当于注销或者撤销前向其行业主管部门或者住房城乡建设主管部门移交建设工程档案。
条件义务
-/
def check_acc2d22a4989_20 : Clause := .duty "建设单位注销或者撤销的" "建设单位" "于注销或者撤销前向其行业主管部门或者住房城乡建设主管部门移交建设工程档案"
theorem rule_acc2d22a4989_20 (f : Key → Fact) :
    evaluate check_acc2d22a4989_20 f = .opposed ↔ Opposed check_acc2d22a4989_20 f :=
  opposed_iff _ _
example : probes check_acc2d22a4989_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第九条（节选）　组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况以及理由。
并列义务
-/
def check_06f1855bafa6_9 : Clause := .both "组织编制机关" "充分考虑专家和公众的意见" "在报送审批的材料中附具意见采纳情况以及理由"
theorem rule_06f1855bafa6_9 (f : Key → Fact) :
    evaluate check_06f1855bafa6_9 f = .opposed ↔ Opposed check_06f1855bafa6_9 f :=
  opposed_iff _ _
example : probes check_06f1855bafa6_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第六条（节选）　市、区人民政府应当把城市绿化纳入国民经济和社会发展计划，并按照国家和省有关规定在城市建设维护资金中安排城市绿化建设和管理养护资金。
并列义务
-/
def check_367c357a3d58_6 : Clause := .both "市、区人民政府" "把城市绿化纳入国民经济和社会发展计划" "按照国家和省有关规定在城市建设维护资金中安排城市绿化建设和管理养护资金"
theorem rule_367c357a3d58_6 (f : Key → Fact) :
    evaluate check_367c357a3d58_6 f = .opposed ↔ Opposed check_367c357a3d58_6 f :=
  opposed_iff _ _
example : probes check_367c357a3d58_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第十七条（节选）　确因季节原因不能完成的，应当在建设工程竣工后的下一年度4月底前完成。
条件义务
-/
def check_367c357a3d58_17 : Clause := .duty "确因季节原因不能完成的" "" "在建设工程竣工后的下一年度4月底前完成"
theorem rule_367c357a3d58_17 (f : Key → Fact) :
    evaluate check_367c357a3d58_17 f = .opposed ↔ Opposed check_367c357a3d58_17 f :=
  opposed_iff _ _
example : probes check_367c357a3d58_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第二十一条（节选）　从事居家养老服务的组织无偿或者低偿使用社区养老服务设施的，应当以普惠为导向确定服务价格。
条件义务
-/
def check_027ede070cb1_21 : Clause := .duty "从事居家养老服务的组织无偿或者低偿使用社区养老服务设施的" "" "以普惠为导向确定服务价格"
theorem rule_027ede070cb1_21 (f : Key → Fact) :
    evaluate check_027ede070cb1_21 f = .opposed ↔ Opposed check_027ede070cb1_21 f :=
  opposed_iff _ _
example : probes check_027ede070cb1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第三十一条（节选）　市、区县人民政府应当设立养老服务专项资金，并根据经济发展水平和老年人服务需求逐步增加对养老服务的投入。
并列义务
-/
def check_027ede070cb1_31 : Clause := .both "市、区县人民政府" "设立养老服务专项资金" "根据经济发展水平和老年人服务需求逐步增加对养老服务的投入"
theorem rule_027ede070cb1_31 (f : Key → Fact) :
    evaluate check_027ede070cb1_31 f = .opposed ↔ Opposed check_027ede070cb1_31 f :=
  opposed_iff _ _
example : probes check_027ede070cb1_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第八条（节选）　收到举报的部门应当依法处理，并将处理结果告知举报人。
并列义务
-/
def check_a706f4520460_8 : Clause := .both "收到举报的部门" "依法处理" "将处理结果告知举报人"
theorem rule_a706f4520460_8 (f : Key → Fact) :
    evaluate check_a706f4520460_8 f = .opposed ↔ Opposed check_a706f4520460_8 f :=
  opposed_iff _ _
example : probes check_a706f4520460_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第十六条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_a706f4520460_16 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_a706f4520460_16 (f : Key → Fact) :
    evaluate check_a706f4520460_16 f = .opposed ↔ Opposed check_a706f4520460_16 f :=
  opposed_iff _ _
example : probes check_a706f4520460_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第二十一条（节选）　因特殊情况需要占用或者挖掘城市道路的，应当依法办理审批手续。
条件义务
-/
def check_a706f4520460_21 : Clause := .duty "因特殊情况需要占用或者挖掘城市道路的" "" "依法办理审批手续"
theorem rule_a706f4520460_21 (f : Key → Fact) :
    evaluate check_a706f4520460_21 f = .opposed ↔ Opposed check_a706f4520460_21 f :=
  opposed_iff _ _
example : probes check_a706f4520460_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第三十八条（节选）　因树木自然生长影响城市道路照明设施安全、照明效果或者妨碍安全通行的，城市管理部门应当及时组织修剪。
条件义务
-/
def check_a706f4520460_38 : Clause := .duty "因树木自然生长影响城市道路照明设施安全、照明效果或者妨碍安全通行的" "城市管理部门" "及时组织修剪"
theorem rule_a706f4520460_38 (f : Key → Fact) :
    evaluate check_a706f4520460_38 f = .opposed ↔ Opposed check_a706f4520460_38 f :=
  opposed_iff _ _
example : probes check_a706f4520460_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第十八条（节选）　发现安全隐患的，应当及时排除。
条件义务
-/
def check_1c37f3c31ecf_18 : Clause := .duty "发现安全隐患的" "" "及时排除"
theorem rule_1c37f3c31ecf_18 (f : Key → Fact) :
    evaluate check_1c37f3c31ecf_18 f = .opposed ↔ Opposed check_1c37f3c31ecf_18 f :=
  opposed_iff _ _
example : probes check_1c37f3c31ecf_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第二十四条（节选）　牌匾污渍明显、残缺破损的，应当及时更换、修复。
条件义务
-/
def check_1c37f3c31ecf_24 : Clause := .duty "牌匾污渍明显、残缺破损的" "" "及时更换、修复"
theorem rule_1c37f3c31ecf_24 (f : Key → Fact) :
    evaluate check_1c37f3c31ecf_24 f = .opposed ↔ Opposed check_1c37f3c31ecf_24 f :=
  opposed_iff _ _
example : probes check_1c37f3c31ecf_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第二十七条（节选）　对建筑物的外立面进行粉饰、修缮的，应当保持原色调、造型和设计风格。
条件义务
-/
def check_1c37f3c31ecf_27 : Clause := .duty "对建筑物的外立面进行粉饰、修缮的" "" "保持原色调、造型和设计风格"
theorem rule_1c37f3c31ecf_27 (f : Key → Fact) :
    evaluate check_1c37f3c31ecf_27 f = .opposed ↔ Opposed check_1c37f3c31ecf_27 f :=
  opposed_iff _ _
example : probes check_1c37f3c31ecf_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第二十九条（节选）　建筑物外立面残损、脱落或者有明显污迹的，应当及时修补、清洗、粉刷。
条件义务
-/
def check_1c37f3c31ecf_29 : Clause := .duty "建筑物外立面残损、脱落或者有明显污迹的" "" "及时修补、清洗、粉刷"
theorem rule_1c37f3c31ecf_29 (f : Key → Fact) :
    evaluate check_1c37f3c31ecf_29 f = .opposed ↔ Opposed check_1c37f3c31ecf_29 f :=
  opposed_iff _ _
example : probes check_1c37f3c31ecf_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第十三条（节选）　招标人不具备自行组织招标能力的，应当委托招标代理机构办理招标事宜。
条件义务
-/
def check_c4f65ec0abb4_13 : Clause := .duty "招标人不具备自行组织招标能力的" "" "委托招标代理机构办理招标事宜"
theorem rule_c4f65ec0abb4_13 (f : Key → Fact) :
    evaluate check_c4f65ec0abb4_13 f = .opposed ↔ Opposed check_c4f65ec0abb4_13 f :=
  opposed_iff _ _
example : probes check_c4f65ec0abb4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第十六条（节选）　招标人采用资格预审办法对潜在投标人进行资格审查的，应当发布资格预审公告、编制资格预审文件。
条件义务
-/
def check_c4f65ec0abb4_16 : Clause := .duty "招标人采用资格预审办法对潜在投标人进行资格审查的" "" "发布资格预审公告、编制资格预审文件"
theorem rule_c4f65ec0abb4_16 (f : Key → Fact) :
    evaluate check_c4f65ec0abb4_16 f = .opposed ↔ Opposed check_c4f65ec0abb4_16 f :=
  opposed_iff _ _
example : probes check_c4f65ec0abb4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第十八条（节选）　招标人采用邀请招标方式的，应当向三个以上具备承担招标项目能力、资信良好的特定法人或者组织发出投标邀请书。
条件义务
-/
def check_c4f65ec0abb4_18 : Clause := .duty "招标人采用邀请招标方式的" "" "向三个以上具备承担招标项目能力、资信良好的特定法人或者组织发出投标邀请书"
theorem rule_c4f65ec0abb4_18 (f : Key → Fact) :
    evaluate check_c4f65ec0abb4_18 f = .opposed ↔ Opposed check_c4f65ec0abb4_18 f :=
  opposed_iff _ _
example : probes check_c4f65ec0abb4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第二十条（节选）　通过资格预审的申请人少于三个的，应当重新招标。
条件义务
-/
def check_c4f65ec0abb4_20 : Clause := .duty "通过资格预审的申请人少于三个的" "" "重新招标"
theorem rule_c4f65ec0abb4_20 (f : Key → Fact) :
    evaluate check_c4f65ec0abb4_20 f = .opposed ↔ Opposed check_c4f65ec0abb4_20 f :=
  opposed_iff _ _
example : probes check_c4f65ec0abb4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第二十一条（节选）　招标人采用资格后审办法对投标人进行资格审查的，应当在开标后由评标委员会按照招标文件规定的标准和方法对投标人的资格进行审查。
条件义务
-/
def check_c4f65ec0abb4_21 : Clause := .duty "招标人采用资格后审办法对投标人进行资格审查的" "" "在开标后由评标委员会按照招标文件规定的标准和方法对投标人的资格进行审查"
theorem rule_c4f65ec0abb4_21 (f : Key → Fact) :
    evaluate check_c4f65ec0abb4_21 f = .opposed ↔ Opposed check_c4f65ec0abb4_21 f :=
  opposed_iff _ _
example : probes check_c4f65ec0abb4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第二十七条（节选）　招标项目设有标底的，招标人应当在开标时公布。
条件义务
-/
def check_c4f65ec0abb4_27 : Clause := .duty "招标项目设有标底的" "招标人" "在开标时公布"
theorem rule_c4f65ec0abb4_27 (f : Key → Fact) :
    evaluate check_c4f65ec0abb4_27 f = .opposed ↔ Opposed check_c4f65ec0abb4_27 f :=
  opposed_iff _ _
example : probes check_c4f65ec0abb4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第十三条（节选）　需要进入城区禁行、禁停路段的，应当事先到公安机关交通管理部门办理有关通行手续。
条件义务
-/
def check_a452a06586d9_13 : Clause := .duty "需要进入城区禁行、禁停路段的" "" "事先到公安机关交通管理部门办理有关通行手续"
theorem rule_a452a06586d9_13 (f : Key → Fact) :
    evaluate check_a452a06586d9_13 f = .opposed ↔ Opposed check_a452a06586d9_13 f :=
  opposed_iff _ _
example : probes check_a452a06586d9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第十六条（节选）　市级以上文物保护单位作其他用途的，应当按照有关规定报批。
条件义务
-/
def check_da961abc1585_16 : Clause := .duty "市级以上文物保护单位作其他用途的" "" "按照有关规定报批"
theorem rule_da961abc1585_16 (f : Key → Fact) :
    evaluate check_da961abc1585_16 f = .opposed ↔ Opposed check_da961abc1585_16 f :=
  opposed_iff _ _
example : probes check_da961abc1585_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第十四条（节选）　设计方案不符合建筑节能强制性标准的，不得颁发建设工程规划许可证和乡村建设规划许可证。
条件禁止
-/
def check_9dc7230bb69a_14 : Clause := .ban "设计方案不符合建筑节能强制性标准的" "" "颁发建设工程规划许可证和乡村建设规划许可证"
theorem rule_9dc7230bb69a_14 (f : Key → Fact) :
    evaluate check_9dc7230bb69a_14 f = .opposed ↔ Opposed check_9dc7230bb69a_14 f :=
  opposed_iff _ _
example : probes check_9dc7230bb69a_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第二十三条（节选）　新建民用建筑利用太阳能、地热能等可再生能源系统的，建设单位应当将可再生能源利用系统与建筑同步设计、同步施工、同步验收。
条件义务
-/
def check_9dc7230bb69a_23 : Clause := .duty "新建民用建筑利用太阳能、地热能等可再生能源系统的" "建设单位" "将可再生能源利用系统与建筑同步设计、同步施工、同步验收"
theorem rule_9dc7230bb69a_23 (f : Key → Fact) :
    evaluate check_9dc7230bb69a_23 f = .opposed ↔ Opposed check_9dc7230bb69a_23 f :=
  opposed_iff _ _
example : probes check_9dc7230bb69a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第九条（节选）　市、区县人民政府应当制定水资源保护与开发利用规划，并将规划纳入同级政府的国民经济和社会发展规划。
并列义务
-/
def check_dc53312064fc_9 : Clause := .both "市、区县人民政府" "制定水资源保护与开发利用规划" "将规划纳入同级政府的国民经济和社会发展规划"
theorem rule_dc53312064fc_9 (f : Key → Fact) :
    evaluate check_dc53312064fc_9 f = .opposed ↔ Opposed check_dc53312064fc_9 f :=
  opposed_iff _ _
example : probes check_dc53312064fc_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第十四条（节选）　新建、改建、扩建建设项目需要申请取水的，应当进行建设项目水资源论证。
条件义务
-/
def check_dc53312064fc_14 : Clause := .duty "新建、改建、扩建建设项目需要申请取水的" "" "进行建设项目水资源论证"
theorem rule_dc53312064fc_14 (f : Key → Fact) :
    evaluate check_dc53312064fc_14 f = .opposed ↔ Opposed check_dc53312064fc_14 f :=
  opposed_iff _ _
example : probes check_dc53312064fc_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第十八条（节选）　取水单位或者个人需要变更取水许可内容的，应当报原审批机关批准。
条件义务
-/
def check_dc53312064fc_18 : Clause := .duty "取水单位或者个人需要变更取水许可内容的" "" "报原审批机关批准"
theorem rule_dc53312064fc_18 (f : Key → Fact) :
    evaluate check_dc53312064fc_18 f = .opposed ↔ Opposed check_dc53312064fc_18 f :=
  opposed_iff _ _
example : probes check_dc53312064fc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第三十八条（节选）　用水单位和个人应当安装符合国家标准的计量设施，并保证其正常运行。
并列义务
-/
def check_dc53312064fc_38 : Clause := .both "用水单位和个人" "安装符合国家标准的计量设施" "保证其正常运行"
theorem rule_dc53312064fc_38 (f : Key → Fact) :
    evaluate check_dc53312064fc_38 f = .opposed ↔ Opposed check_dc53312064fc_38 f :=
  opposed_iff _ _
example : probes check_dc53312064fc_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第十条（节选）　油气企业在勘探、开采和生产中给相关单位及个人造成经济损失的，应当按照国家和省有关规定给予经济补偿。
条件义务
-/
def check_cf3ea7570375_10 : Clause := .duty "油气企业在勘探、开采和生产中给相关单位及个人造成经济损失的" "" "按照国家和省有关规定给予经济补偿"
theorem rule_cf3ea7570375_10 (f : Key → Fact) :
    evaluate check_cf3ea7570375_10 f = .opposed ↔ Opposed check_cf3ea7570375_10 f :=
  opposed_iff _ _
example : probes check_cf3ea7570375_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第二十一条（节选）　公共消防设施需要拆除、迁移的，应当经公安机关消防机构同意。
条件义务
-/
def check_7e20130375a1_21 : Clause := .duty "公共消防设施需要拆除、迁移的" "" "经公安机关消防机构同意"
theorem rule_7e20130375a1_21 (f : Key → Fact) :
    evaluate check_7e20130375a1_21 f = .opposed ↔ Opposed check_7e20130375a1_21 f :=
  opposed_iff _ _
example : probes check_7e20130375a1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第二十六条（节选）　公众聚集场所未经消防安全检查或者经检查不符合消防安全要求的，不得投入使用、营业。
条件禁止
-/
def check_7e20130375a1_26 : Clause := .ban "公众聚集场所未经消防安全检查或者经检查不符合消防安全要求的" "" "投入使用、营业"
theorem rule_7e20130375a1_26 (f : Key → Fact) :
    evaluate check_7e20130375a1_26 f = .opposed ↔ Opposed check_7e20130375a1_26 f :=
  opposed_iff _ _
example : probes check_7e20130375a1_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第三条（节选）　市、区县人民政府应当加强对燃气工作的领导，并将燃气工作纳入国民经济和社会发展规划。
并列义务
-/
def check_01e3bef050d1_3 : Clause := .both "市、区县人民政府" "加强对燃气工作的领导" "将燃气工作纳入国民经济和社会发展规划"
theorem rule_01e3bef050d1_3 (f : Key → Fact) :
    evaluate check_01e3bef050d1_3 f = .opposed ↔ Opposed check_01e3bef050d1_3 f :=
  opposed_iff _ _
example : probes check_01e3bef050d1_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第八条（节选）　需要变更燃气发展规划的，应当按照原审批程序重新报批。
条件义务
-/
def check_01e3bef050d1_8 : Clause := .duty "需要变更燃气发展规划的" "" "按照原审批程序重新报批"
theorem rule_01e3bef050d1_8 (f : Key → Fact) :
    evaluate check_01e3bef050d1_8 f = .opposed ↔ Opposed check_01e3bef050d1_8 f :=
  opposed_iff _ _
example : probes check_01e3bef050d1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第十五条（节选）　未经年检或者年检不合格的，不得继续从事燃气经营活动。
条件禁止
-/
def check_01e3bef050d1_15 : Clause := .ban "未经年检或者年检不合格的" "" "继续从事燃气经营活动"
theorem rule_01e3bef050d1_15 (f : Key → Fact) :
    evaluate check_01e3bef050d1_15 f = .opposed ↔ Opposed check_01e3bef050d1_15 f :=
  opposed_iff _ _
example : probes check_01e3bef050d1_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第二十三条（节选）　管道燃气用户需要扩大用气范围、改变燃气用途或者安装、改装、拆除固定的燃气设施的，应当到燃气经营企业办理相关手续。
条件义务
-/
def check_01e3bef050d1_23 : Clause := .duty "管道燃气用户需要扩大用气范围、改变燃气用途或者安装、改装、拆除固定的燃气设施的" "" "到燃气经营企业办理相关手续"
theorem rule_01e3bef050d1_23 (f : Key → Fact) :
    evaluate check_01e3bef050d1_23 f = .opposed ↔ Opposed check_01e3bef050d1_23 f :=
  opposed_iff _ _
example : probes check_01e3bef050d1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第四十六条（节选）　业主对公示内容提出异议的，物业服务人应当予以答复。
条件义务
-/
def check_a19fcb1ab656_46 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "予以答复"
theorem rule_a19fcb1ab656_46 (f : Key → Fact) :
    evaluate check_a19fcb1ab656_46 f = .opposed ↔ Opposed check_a19fcb1ab656_46 f :=
  opposed_iff _ _
example : probes check_a19fcb1ab656_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第七十八条（节选）　违法事项涉及多个行政执法部门的，街道办事处、镇人民政府应当协调相关部门联合执法。
条件义务
-/
def check_a19fcb1ab656_78 : Clause := .duty "违法事项涉及多个行政执法部门的" "街道办事处、镇人民政府" "协调相关部门联合执法"
theorem rule_a19fcb1ab656_78 (f : Key → Fact) :
    evaluate check_a19fcb1ab656_78 f = .opposed ↔ Opposed check_a19fcb1ab656_78 f :=
  opposed_iff _ _
example : probes check_a19fcb1ab656_78 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第八条（节选）　对于农村集体经济薄弱、无力委托检验的，区县人民政府应当给予扶持。
条件义务
-/
def check_7b057df54041_8 : Clause := .duty "对于农村集体经济薄弱、无力委托检验的" "区县人民政府" "给予扶持"
theorem rule_7b057df54041_8 (f : Key → Fact) :
    evaluate check_7b057df54041_8 f = .opposed ↔ Opposed check_7b057df54041_8 f :=
  opposed_iff _ _
example : probes check_7b057df54041_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第二十一条（节选）　集中式供水单位、二次供水单位和现制现售饮用水经营者应当制定生活饮用水污染事件应急预案，并定期组织演练。
并列义务
-/
def check_7b057df54041_21 : Clause := .both "集中式供水单位、二次供水单位和现制现售饮用水经营者" "制定生活饮用水污染事件应急预案" "定期组织演练"
theorem rule_7b057df54041_21 (f : Key → Fact) :
    evaluate check_7b057df54041_21 f = .opposed ↔ Opposed check_7b057df54041_21 f :=
  opposed_iff _ _
example : probes check_7b057df54041_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第十六条（节选）　电梯轿厢装修重量超出制造单位明示预留装修重量的，应当在电梯制造单位指导下进行。
条件义务
-/
def check_67190466cbb5_16 : Clause := .duty "电梯轿厢装修重量超出制造单位明示预留装修重量的" "" "在电梯制造单位指导下进行"
theorem rule_67190466cbb5_16 (f : Key → Fact) :
    evaluate check_67190466cbb5_16 f = .opposed ↔ Opposed check_67190466cbb5_16 f :=
  opposed_iff _ _
example : probes check_67190466cbb5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第二十七条（节选）　人民调解组织在调解过程中发现基层治理问题或者矛盾纠纷风险隐患的，应当及时向镇人民政府（街道办事处）或者村（居）民委员会提出意见建议。
条件义务
-/
def check_20d9fd2edc59_27 : Clause := .duty "人民调解组织在调解过程中发现基层治理问题或者矛盾纠纷风险隐患的" "" "及时向镇人民政府（街道办事处）或者村（居）民委员会提出意见建议"
theorem rule_20d9fd2edc59_27 (f : Key → Fact) :
    evaluate check_20d9fd2edc59_27 f = .opposed ↔ Opposed check_20d9fd2edc59_27 f :=
  opposed_iff _ _
example : probes check_20d9fd2edc59_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第三十一条（节选）　商事调解组织应当按照公平、合理的原则制定商事调解费用标准，并向社会公开。
并列义务
-/
def check_20d9fd2edc59_31 : Clause := .both "商事调解组织" "按照公平、合理的原则制定商事调解费用标准" "向社会公开"
theorem rule_20d9fd2edc59_31 (f : Key → Fact) :
    evaluate check_20d9fd2edc59_31 f = .opposed ↔ Opposed check_20d9fd2edc59_31 f :=
  opposed_iff _ _
example : probes check_20d9fd2edc59_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文节选
第十五条（节选）　其他有关部门在监督管理工作中发现违法燃放、销售烟花爆竹的，应当及时告知公安机关、应急管理部门或者市场监管部门查处。
条件义务
-/
def check_61b347cb2aa0_15 : Clause := .duty "其他有关部门在监督管理工作中发现违法燃放、销售烟花爆竹的" "" "及时告知公安机关、应急管理部门或者市场监管部门查处"
theorem rule_61b347cb2aa0_15 (f : Key → Fact) :
    evaluate check_61b347cb2aa0_15 f = .opposed ↔ Opposed check_61b347cb2aa0_15 f :=
  opposed_iff _ _
example : probes check_61b347cb2aa0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第十二条（节选）　市人民政府应当向区县人民政府、市有关部门下达年度节能目标，并对年度节能目标完成情况和节能措施落实情况进行责任考核。
并列义务
-/
def check_95c5e029e881_12 : Clause := .both "市人民政府" "向区县人民政府、市有关部门下达年度节能目标" "对年度节能目标完成情况和节能措施落实情况进行责任考核"
theorem rule_95c5e029e881_12 (f : Key → Fact) :
    evaluate check_95c5e029e881_12 f = .opposed ↔ Opposed check_95c5e029e881_12 f :=
  opposed_iff _ _
example : probes check_95c5e029e881_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第十三条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
条件禁止
-/
def check_95c5e029e881_13 : Clause := .ban "政府投资项目不符合强制性节能标准的" "依法负责项目审批的机关" "批准建设"
theorem rule_95c5e029e881_13 (f : Key → Fact) :
    evaluate check_95c5e029e881_13 f = .opposed ↔ Opposed check_95c5e029e881_13 f :=
  opposed_iff _ _
example : probes check_95c5e029e881_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第四十条（节选）　市、区县人民政府应当设立院前医疗急救经费，并纳入本级财政预算。
并列义务
-/
def check_a3808cc90842_40 : Clause := .both "市、区县人民政府" "设立院前医疗急救经费" "纳入本级财政预算"
theorem rule_a3808cc90842_40 (f : Key → Fact) :
    evaluate check_a3808cc90842_40 f = .opposed ↔ Opposed check_a3808cc90842_40 f :=
  opposed_iff _ _
example : probes check_a3808cc90842_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第八条（节选）　黄河供水区区县水行政主管部门和供水单位应当准确统计用水量，并建立台账。
并列义务
-/
def check_1dbdd09f77f2_8 : Clause := .both "黄河供水区区县水行政主管部门和供水单位" "准确统计用水量" "建立台账"
theorem rule_1dbdd09f77f2_8 (f : Key → Fact) :
    evaluate check_1dbdd09f77f2_8 f = .opposed ↔ Opposed check_1dbdd09f77f2_8 f :=
  opposed_iff _ _
example : probes check_1dbdd09f77f2_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
