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

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第二十三条（节选）　工伤职工领取一次性工伤医疗补助金和一次性伤残就业补助金的，社会保险经办机构应当与用人单位办理该职工的工伤保险关系终止手续。
条件义务
-/
def check_7494040a8b7c_23 : Clause := .duty "工伤职工领取一次性工伤医疗补助金和一次性伤残就业补助金的" "社会保险经办机构" "与用人单位办理该职工的工伤保险关系终止手续"
theorem rule_7494040a8b7c_23 (f : Key → Fact) :
    evaluate check_7494040a8b7c_23 f = .opposed ↔ Opposed check_7494040a8b7c_23 f :=
  opposed_iff _ _
example : probes check_7494040a8b7c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第二十一条（节选）　由此给特许经营者造成损失的，应当依法给予补偿。
条件义务
-/
def check_68dfe638cb55_21 : Clause := .duty "由此给特许经营者造成损失的" "" "依法给予补偿"
theorem rule_68dfe638cb55_21 (f : Key → Fact) :
    evaluate check_68dfe638cb55_21 f = .opposed ↔ Opposed check_68dfe638cb55_21 f :=
  opposed_iff _ _
example : probes check_68dfe638cb55_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第八条（节选）　有关执法部门依法作出责令中断建筑活动决定的，应当书面告知发放施工许可证的住房城乡建设主管部门或者交通运输、水利等有关部门。
条件义务
-/
def check_314e16b7b217_8 : Clause := .duty "有关执法部门依法作出责令中断建筑活动决定的" "" "书面告知发放施工许可证的住房城乡建设主管部门或者交通运输、水利等有关部门"
theorem rule_314e16b7b217_8 (f : Key → Fact) :
    evaluate check_314e16b7b217_8 f = .opposed ↔ Opposed check_314e16b7b217_8 f :=
  opposed_iff _ _
example : probes check_314e16b7b217_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第二十条（节选）　项目管理、总承包单位将工程勘察、设计、施工发包或者分包给其他单位的，应当进行招标。
条件义务
-/
def check_314e16b7b217_20 : Clause := .duty "项目管理、总承包单位将工程勘察、设计、施工发包或者分包给其他单位的" "" "进行招标"
theorem rule_314e16b7b217_20 (f : Key → Fact) :
    evaluate check_314e16b7b217_20 f = .opposed ↔ Opposed check_314e16b7b217_20 f :=
  opposed_iff _ _
example : probes check_314e16b7b217_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第二十八条（节选）　有形建筑市场提供公共服务确需收费的，不得以营利为目的。
条件禁止
-/
def check_314e16b7b217_28 : Clause := .ban "有形建筑市场提供公共服务确需收费的" "" "以营利为目的"
theorem rule_314e16b7b217_28 (f : Key → Fact) :
    evaluate check_314e16b7b217_28 f = .opposed ↔ Opposed check_314e16b7b217_28 f :=
  opposed_iff _ _
example : probes check_314e16b7b217_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第四十三条（节选）　施工图设计文件未经审查或者审查不合格的，不得使用。
条件禁止
-/
def check_314e16b7b217_43 : Clause := .ban "施工图设计文件未经审查或者审查不合格的" "" "使用"
theorem rule_314e16b7b217_43 (f : Key → Fact) :
    evaluate check_314e16b7b217_43 f = .opposed ↔ Opposed check_314e16b7b217_43 f :=
  opposed_iff _ _
example : probes check_314e16b7b217_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第十八条（节选）　工业和商业、旅游、娱乐、商品住宅等各类经营性用地以及同一宗地有两个以上意向用地者的，应当以招标、拍卖或者挂牌方式出让。
条件义务
-/
def check_0a3fa4418af9_18 : Clause := .duty "工业和商业、旅游、娱乐、商品住宅等各类经营性用地以及同一宗地有两个以上意向用地者的" "" "以招标、拍卖或者挂牌方式出让"
theorem rule_0a3fa4418af9_18 (f : Key → Fact) :
    evaluate check_0a3fa4418af9_18 f = .opposed ↔ Opposed check_0a3fa4418af9_18 f :=
  opposed_iff _ _
example : probes check_0a3fa4418af9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第二十二条（节选）　公民在服现役期间立功或者获得荣誉称号的，县级以上人民政府应当进行宣传褒扬。
条件义务
-/
def check_26decd41d314_22 : Clause := .duty "公民在服现役期间立功或者获得荣誉称号的" "县级以上人民政府" "进行宣传褒扬"
theorem rule_26decd41d314_22 (f : Key → Fact) :
    evaluate check_26decd41d314_22 f = .opposed ↔ Opposed check_26decd41d314_22 f :=
  opposed_iff _ _
example : probes check_26decd41d314_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第十七条（节选）　捐赠人要求将捐赠款物管理使用情况向社会公开的，慈善组织应当向社会公开。
条件义务
-/
def check_d6c709412b76_17 : Clause := .duty "捐赠人要求将捐赠款物管理使用情况向社会公开的" "慈善组织" "向社会公开"
theorem rule_d6c709412b76_17 (f : Key → Fact) :
    evaluate check_d6c709412b76_17 f = .opposed ↔ Opposed check_d6c709412b76_17 f :=
  opposed_iff _ _
example : probes check_d6c709412b76_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第十八条（节选）　捐赠人通过慈善组织为特定受益人、特定用途、特定领域实施定向捐赠的，应当与慈善组织签订书面捐赠协议。
条件义务
-/
def check_d6c709412b76_18 : Clause := .duty "捐赠人通过慈善组织为特定受益人、特定用途、特定领域实施定向捐赠的" "" "与慈善组织签订书面捐赠协议"
theorem rule_d6c709412b76_18 (f : Key → Fact) :
    evaluate check_d6c709412b76_18 f = .opposed ↔ Opposed check_d6c709412b76_18 f :=
  opposed_iff _ _
example : probes check_d6c709412b76_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第十条（节选）　项目审批、核准部门应当及时将审批、核准确定的招标范围、招标方式、招标组织形式通报有关行政监督部门，并在其门户网站依法向社会公开。
并列义务
-/
def check_f3c80488bb5b_10 : Clause := .both "项目审批、核准部门" "及时将审批、核准确定的招标范围、招标方式、招标组织形式通报有关行政监督部门" "在其门户网站依法向社会公开"
theorem rule_f3c80488bb5b_10 (f : Key → Fact) :
    evaluate check_f3c80488bb5b_10 f = .opposed ↔ Opposed check_f3c80488bb5b_10 f :=
  opposed_iff _ _
example : probes check_f3c80488bb5b_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第二十二条（节选）　招标人设有最高投标限价的，应当在招标文件中明确最高投标限价或者最高投标限价的计算方法。
条件义务
-/
def check_f3c80488bb5b_22 : Clause := .duty "招标人设有最高投标限价的" "" "在招标文件中明确最高投标限价或者最高投标限价的计算方法"
theorem rule_f3c80488bb5b_22 (f : Key → Fact) :
    evaluate check_f3c80488bb5b_22 f = .opposed ↔ Opposed check_f3c80488bb5b_22 f :=
  opposed_iff _ _
example : probes check_f3c80488bb5b_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第十八条（节选）　建设单位应当根据意见书确定保护措施，并根据文物保护单位的级别报相应的文物行政主管部门批准。
并列义务
-/
def check_75e862d2e613_18 : Clause := .both "建设单位" "根据意见书确定保护措施" "根据文物保护单位的级别报相应的文物行政主管部门批准"
theorem rule_75e862d2e613_18 (f : Key → Fact) :
    evaluate check_75e862d2e613_18 f = .opposed ↔ Opposed check_75e862d2e613_18 f :=
  opposed_iff _ _
example : probes check_75e862d2e613_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第二十二条（节选）　依法设立的拍卖企业经营文物拍卖的，应当取得省人民政府文物行政主管部门颁发的文物拍卖许可证。
条件义务
-/
def check_75e862d2e613_22 : Clause := .duty "依法设立的拍卖企业经营文物拍卖的" "" "取得省人民政府文物行政主管部门颁发的文物拍卖许可证"
theorem rule_75e862d2e613_22 (f : Key → Fact) :
    evaluate check_75e862d2e613_22 f = .opposed ↔ Opposed check_75e862d2e613_22 f :=
  opposed_iff _ _
example : probes check_75e862d2e613_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第三十九条（节选）　平台内经营者与旅游者发生旅游纠纷的，平台经营者应当积极协助旅游者维护合法权益。
条件义务
-/
def check_c368abf7ef45_39 : Clause := .duty "平台内经营者与旅游者发生旅游纠纷的" "平台经营者" "积极协助旅游者维护合法权益"
theorem rule_c368abf7ef45_39 (f : Key → Fact) :
    evaluate check_c368abf7ef45_39 f = .opposed ↔ Opposed check_c368abf7ef45_39 f :=
  opposed_iff _ _
example : probes check_c368abf7ef45_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第四十八条（节选）　旅游景区提供讲解服务的，应当加强对讲解人员的培训、管理。
条件义务
-/
def check_c368abf7ef45_48 : Clause := .duty "旅游景区提供讲解服务的" "" "加强对讲解人员的培训、管理"
theorem rule_c368abf7ef45_48 (f : Key → Fact) :
    evaluate check_c368abf7ef45_48 f = .opposed ↔ Opposed check_c368abf7ef45_48 f :=
  opposed_iff _ _
example : probes check_c368abf7ef45_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第五十三条（节选）　景区、住宿经营者将其部分经营项目或者场地交由他人从事住宿、餐饮、购物、游览、娱乐、旅游交通等经营的，应当对实际经营者的经营行为给旅游者造成的损害承担连带责任。
条件义务
-/
def check_c368abf7ef45_53 : Clause := .duty "景区、住宿经营者将其部分经营项目或者场地交由他人从事住宿、餐饮、购物、游览、娱乐、旅游交通等经营的" "" "对实际经营者的经营行为给旅游者造成的损害承担连带责任"
theorem rule_c368abf7ef45_53 (f : Key → Fact) :
    evaluate check_c368abf7ef45_53 f = .opposed ↔ Opposed check_c368abf7ef45_53 f :=
  opposed_iff _ _
example : probes check_c368abf7ef45_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第二十八条（节选）　学校、幼儿园发现未成年人遭受性侵害、性骚扰的，应当及时采取相关保护措施并向公安机关、教育行政部门报告。
条件义务
-/
def check_89d8fa268aac_28 : Clause := .duty "学校、幼儿园发现未成年人遭受性侵害、性骚扰的" "" "及时采取相关保护措施并向公安机关、教育行政部门报告"
theorem rule_89d8fa268aac_28 (f : Key → Fact) :
    evaluate check_89d8fa268aac_28 f = .opposed ↔ Opposed check_89d8fa268aac_28 f :=
  opposed_iff _ _
example : probes check_89d8fa268aac_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第三十三条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
条件义务
-/
def check_89d8fa268aac_33 : Clause := .duty "通过查询或者其他方式发现其工作人员具有上述行为的" "" "及时解聘"
theorem rule_89d8fa268aac_33 (f : Key → Fact) :
    evaluate check_89d8fa268aac_33 f = .opposed ↔ Opposed check_89d8fa268aac_33 f :=
  opposed_iff _ _
example : probes check_89d8fa268aac_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第五十条（节选）　为未成年人开设用于计算机信息系统扫描、渗透等网络攻击性的课程或者提供技术和服务支持的，应当向县级以上公安机关和教育行政部门报告。
条件义务
-/
def check_89d8fa268aac_50 : Clause := .duty "为未成年人开设用于计算机信息系统扫描、渗透等网络攻击性的课程或者提供技术和服务支持的" "" "向县级以上公安机关和教育行政部门报告"
theorem rule_89d8fa268aac_50 (f : Key → Fact) :
    evaluate check_89d8fa268aac_50 f = .opposed ↔ Opposed check_89d8fa268aac_50 f :=
  opposed_iff _ _
example : probes check_89d8fa268aac_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第六十三条（节选）　前述的个人和民政部门以外的组织未及时向人民法院申请撤销监护人资格的，民政部门应当向人民法院申请。
条件义务
-/
def check_89d8fa268aac_63 : Clause := .duty "前述的个人和民政部门以外的组织未及时向人民法院申请撤销监护人资格的" "民政部门" "向人民法院申请"
theorem rule_89d8fa268aac_63 (f : Key → Fact) :
    evaluate check_89d8fa268aac_63 f = .opposed ↔ Opposed check_89d8fa268aac_63 f :=
  opposed_iff _ _
example : probes check_89d8fa268aac_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第六十六条（节选）　法定代理人无法通知、不能到场或者是共犯的，应当通知未成年人所在学校、住所地村（居）民委员会或者共产主义青年团、妇女联合会、关心下一代工作委员会、询问地未成年人救助保护机构等单位、组织的合适成年人到场。
条件义务
-/
def check_89d8fa268aac_66 : Clause := .duty "法定代理人无法通知、不能到场或者是共犯的" "" "通知未成年人所在学校、住所地村（居）民委员会或者共产主义青年团、妇女联合会、关心下一代工作委员会、询问地未成年人救助保护机构等单位、组织的合适成年人到场"
theorem rule_89d8fa268aac_66 (f : Key → Fact) :
    evaluate check_89d8fa268aac_66 f = .opposed ↔ Opposed check_89d8fa268aac_66 f :=
  opposed_iff _ _
example : probes check_89d8fa268aac_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第六十八条（节选）　公安机关、人民检察院、人民法院和司法行政部门发现有关单位未尽到未成年人教育、管理、救助、看护等保护职责的，应当向该单位提出建议。
条件义务
-/
def check_89d8fa268aac_68 : Clause := .duty "公安机关、人民检察院、人民法院和司法行政部门发现有关单位未尽到未成年人教育、管理、救助、看护等保护职责的" "" "向该单位提出建议"
theorem rule_89d8fa268aac_68 (f : Key → Fact) :
    evaluate check_89d8fa268aac_68 f = .opposed ↔ Opposed check_89d8fa268aac_68 f :=
  opposed_iff _ _
example : probes check_89d8fa268aac_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第七十七条（节选）　未成年人的父母或者其他监护人死亡或者丧失监护能力的，公安、民政等部门应当按照法律规定协调其他具有监护资格的个人或者组织承担监护职责。
条件义务
-/
def check_89d8fa268aac_77 : Clause := .duty "未成年人的父母或者其他监护人死亡或者丧失监护能力的" "公安、民政等部门" "按照法律规定协调其他具有监护资格的个人或者组织承担监护职责"
theorem rule_89d8fa268aac_77 (f : Key → Fact) :
    evaluate check_89d8fa268aac_77 f = .opposed ↔ Opposed check_89d8fa268aac_77 f :=
  opposed_iff _ _
example : probes check_89d8fa268aac_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第七条（节选）　因特殊情况需延期或者提前换届选举的，应当按程序报请批准。
条件义务
-/
def check_62ffca8ef43f_7 : Clause := .duty "因特殊情况需延期或者提前换届选举的" "" "按程序报请批准"
theorem rule_62ffca8ef43f_7 (f : Key → Fact) :
    evaluate check_62ffca8ef43f_7 f = .opposed ↔ Opposed check_62ffca8ef43f_7 f :=
  opposed_iff _ _
example : probes check_62ffca8ef43f_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第十二条（节选）　村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_62ffca8ef43f_12 : Clause := .duty "村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_62ffca8ef43f_12 (f : Key → Fact) :
    evaluate check_62ffca8ef43f_12 f = .opposed ↔ Opposed check_62ffca8ef43f_12 f :=
  opposed_iff _ _
example : probes check_62ffca8ef43f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第十一条（节选）　已经建成公共排污管网的，应当将污水接入排污管网处理排放。
条件义务
-/
def check_11dd5901e280_11 : Clause := .duty "已经建成公共排污管网的" "" "将污水接入排污管网处理排放"
theorem rule_11dd5901e280_11 (f : Key → Fact) :
    evaluate check_11dd5901e280_11 f = .opposed ↔ Opposed check_11dd5901e280_11 f :=
  opposed_iff _ _
example : probes check_11dd5901e280_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第十九条（节选）　国家和省的重点建设工程确需占用林地的，应当依法办理使用林地手续。
条件义务
-/
def check_8c6fef6b2cdb_19 : Clause := .duty "国家和省的重点建设工程确需占用林地的" "" "依法办理使用林地手续"
theorem rule_8c6fef6b2cdb_19 (f : Key → Fact) :
    evaluate check_8c6fef6b2cdb_19 f = .opposed ↔ Opposed check_8c6fef6b2cdb_19 f :=
  opposed_iff _ _
example : probes check_8c6fef6b2cdb_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第十四条（节选）　需要保护的林木种质资源受到威胁的，县级以上人民政府林业主管部门应当组织抢救性收集、保护。
条件义务
-/
def check_bf9b91065aed_14 : Clause := .duty "需要保护的林木种质资源受到威胁的" "县级以上人民政府林业主管部门" "组织抢救性收集、保护"
theorem rule_bf9b91065aed_14 (f : Key → Fact) :
    evaluate check_bf9b91065aed_14 f = .opposed ↔ Opposed check_bf9b91065aed_14 f :=
  opposed_iff _ _
example : probes check_bf9b91065aed_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第二十五条（节选）　林木种苗的生产经营许可证有效期届满需要延续的，生产经营者应当在有效期届满三十日前向原发证机关提出延续的书面申请。
条件义务
-/
def check_bf9b91065aed_25 : Clause := .duty "林木种苗的生产经营许可证有效期届满需要延续的" "生产经营者" "在有效期届满三十日前向原发证机关提出延续的书面申请"
theorem rule_bf9b91065aed_25 (f : Key → Fact) :
    evaluate check_bf9b91065aed_25 f = .opposed ↔ Opposed check_bf9b91065aed_25 f :=
  opposed_iff _ _
example : probes check_bf9b91065aed_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第二十八条（节选）　互联网领域销售林木种苗的，应当在销售网页明显位置显示林木种苗生产经营许可、质量检验证书、检疫证明、标签和使用说明。
条件义务
-/
def check_bf9b91065aed_28 : Clause := .duty "互联网领域销售林木种苗的" "" "在销售网页明显位置显示林木种苗生产经营许可、质量检验证书、检疫证明、标签和使用说明"
theorem rule_bf9b91065aed_28 (f : Key → Fact) :
    evaluate check_bf9b91065aed_28 f = .opposed ↔ Opposed check_bf9b91065aed_28 f :=
  opposed_iff _ _
example : probes check_bf9b91065aed_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第二十九条（节选）　利用档案涉及知识产权、个人信息的，应当遵守有关法律、行政法规的规定。
条件义务
-/
def check_97a7792f7b11_29 : Clause := .duty "利用档案涉及知识产权、个人信息的" "" "遵守有关法律、行政法规的规定"
theorem rule_97a7792f7b11_29 (f : Key → Fact) :
    evaluate check_97a7792f7b11_29 f = .opposed ↔ Opposed check_97a7792f7b11_29 f :=
  opposed_iff _ _
example : probes check_97a7792f7b11_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第三十九条（节选）　已经实现数字化的，应当对档案原件妥善保管。
条件义务
-/
def check_97a7792f7b11_39 : Clause := .duty "已经实现数字化的" "" "对档案原件妥善保管"
theorem rule_97a7792f7b11_39 (f : Key → Fact) :
    evaluate check_97a7792f7b11_39 f = .opposed ↔ Opposed check_97a7792f7b11_39 f :=
  opposed_iff _ _
example : probes check_97a7792f7b11_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第四十五条（节选）　发生档案损毁、信息泄露等情形的，应当及时向档案主管部门报告。
条件义务
-/
def check_97a7792f7b11_45 : Clause := .duty "发生档案损毁、信息泄露等情形的" "" "及时向档案主管部门报告"
theorem rule_97a7792f7b11_45 (f : Key → Fact) :
    evaluate check_97a7792f7b11_45 f = .opposed ↔ Opposed check_97a7792f7b11_45 f :=
  opposed_iff _ _
example : probes check_97a7792f7b11_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第四条（节选）　县级以上人民政府应当将森林公园建设纳入本级国民经济和社会发展规划，并为森林资源的保护和管理提供必要的条件和经费保障。
并列义务
-/
def check_3449659e2555_4 : Clause := .both "县级以上人民政府" "将森林公园建设纳入本级国民经济和社会发展规划" "为森林资源的保护和管理提供必要的条件和经费保障"
theorem rule_3449659e2555_4 (f : Key → Fact) :
    evaluate check_3449659e2555_4 f = .opposed ↔ Opposed check_3449659e2555_4 f :=
  opposed_iff _ _
example : probes check_3449659e2555_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第十六条（节选）　在森林公园内申请设立自然保护区、风景名胜区、地质公园的，应当征求批准设立森林公园的林业行政主管部门意见。
条件义务
-/
def check_3449659e2555_16 : Clause := .duty "在森林公园内申请设立自然保护区、风景名胜区、地质公园的" "" "征求批准设立森林公园的林业行政主管部门意见"
theorem rule_3449659e2555_16 (f : Key → Fact) :
    evaluate check_3449659e2555_16 f = .opposed ↔ Opposed check_3449659e2555_16 f :=
  opposed_iff _ _
example : probes check_3449659e2555_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第十七条（节选）　因保护、开发和建设确需对森林公园总体规划进行调整的，应当报原批准机关批准。
条件义务
-/
def check_3449659e2555_17 : Clause := .duty "因保护、开发和建设确需对森林公园总体规划进行调整的" "" "报原批准机关批准"
theorem rule_3449659e2555_17 (f : Key → Fact) :
    evaluate check_3449659e2555_17 f = .opposed ↔ Opposed check_3449659e2555_17 f :=
  opposed_iff _ _
example : probes check_3449659e2555_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第十九条（节选）　需要征、占用土地的，应当依法办理建设用地等相关审批手续。
条件义务
-/
def check_3449659e2555_19 : Clause := .duty "需要征、占用土地的" "" "依法办理建设用地等相关审批手续"
theorem rule_3449659e2555_19 (f : Key → Fact) :
    evaluate check_3449659e2555_19 f = .opposed ↔ Opposed check_3449659e2555_19 f :=
  opposed_iff _ _
example : probes check_3449659e2555_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第三条（节选）　需要将已经批准公布的林种改变为其他林种的，应当报原批准公布机关批准。
条件义务
-/
def check_b2061f3dfb25_3 : Clause := .duty "需要将已经批准公布的林种改变为其他林种的" "" "报原批准公布机关批准"
theorem rule_b2061f3dfb25_3 (f : Key → Fact) :
    evaluate check_b2061f3dfb25_3 f = .opposed ↔ Opposed check_b2061f3dfb25_3 f :=
  opposed_iff _ _
example : probes check_b2061f3dfb25_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第十二条（节选）　再次流转的，不得超过上一次流转合同约定的剩余期限。
条件禁止
-/
def check_99079c04de67_12 : Clause := .ban "再次流转的" "" "超过上一次流转合同约定的剩余期限"
theorem rule_99079c04de67_12 (f : Key → Fact) :
    evaluate check_99079c04de67_12 f = .opposed ↔ Opposed check_99079c04de67_12 f :=
  opposed_iff _ _
example : probes check_99079c04de67_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第二十二条（节选）　超过一年后流转的，应当重新进行森林资源资产评估。
条件义务
-/
def check_99079c04de67_22 : Clause := .duty "超过一年后流转的" "" "重新进行森林资源资产评估"
theorem rule_99079c04de67_22 (f : Key → Fact) :
    evaluate check_99079c04de67_22 f = .opposed ↔ Opposed check_99079c04de67_22 f :=
  opposed_iff _ _
example : probes check_99079c04de67_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第二十五条（节选）　流转争议经调解达成协议的，主持调解的部门应当制作争议调解协议书。
条件义务
-/
def check_99079c04de67_25 : Clause := .duty "流转争议经调解达成协议的" "主持调解的部门" "制作争议调解协议书"
theorem rule_99079c04de67_25 (f : Key → Fact) :
    evaluate check_99079c04de67_25 f = .opposed ↔ Opposed check_99079c04de67_25 f :=
  opposed_iff _ _
example : probes check_99079c04de67_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第二十六条（节选）　用人单位安排残疾人就业未达到规定比例的，应当缴纳残疾人就业保障金。
条件义务
-/
def check_0cb752a9e8f6_26 : Clause := .duty "用人单位安排残疾人就业未达到规定比例的" "" "缴纳残疾人就业保障金"
theorem rule_0cb752a9e8f6_26 (f : Key → Fact) :
    evaluate check_0cb752a9e8f6_26 f = .opposed ↔ Opposed check_0cb752a9e8f6_26 f :=
  opposed_iff _ _
example : probes check_0cb752a9e8f6_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第十条（节选）　医疗保健机构对婚前医学检查不能确诊的，应当转至上级人民政府卫生健康主管部门许可的医疗保健机构确诊。
条件义务
-/
def check_2cdefc8ea881_10 : Clause := .duty "医疗保健机构对婚前医学检查不能确诊的" "" "转至上级人民政府卫生健康主管部门许可的医疗保健机构确诊"
theorem rule_2cdefc8ea881_10 (f : Key → Fact) :
    evaluate check_2cdefc8ea881_10 f = .opposed ↔ Opposed check_2cdefc8ea881_10 f :=
  opposed_iff _ _
example : probes check_2cdefc8ea881_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文节选
第九条（节选）　编入预备役部队的预任军官离开本县（市、区）10日以上的，应当按照规定办理请假手续。
条件义务
-/
def check_c1eca703cd1d_9 : Clause := .duty "编入预备役部队的预任军官离开本县（市、区）10日以上的" "" "按照规定办理请假手续"
theorem rule_c1eca703cd1d_9 (f : Key → Fact) :
    evaluate check_c1eca703cd1d_9 f = .opposed ↔ Opposed check_c1eca703cd1d_9 f :=
  opposed_iff _ _
example : probes check_c1eca703cd1d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第十四条（节选）　民办学校应当依法保障教职工的工资、福利待遇和其他合法权益，并为教职工缴纳社会保险费。
并列义务
-/
def check_eaf112ff735c_14 : Clause := .both "民办学校" "依法保障教职工的工资、福利待遇和其他合法权益" "为教职工缴纳社会保险费"
theorem rule_eaf112ff735c_14 (f : Key → Fact) :
    evaluate check_eaf112ff735c_14 f = .opposed ↔ Opposed check_eaf112ff735c_14 f :=
  opposed_iff _ _
example : probes check_eaf112ff735c_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第三十二条（节选）　裸露边坡等对自然生态造成损害的，应当进行生态修复。
条件义务
-/
def check_0149c14be79d_32 : Clause := .duty "裸露边坡等对自然生态造成损害的" "" "进行生态修复"
theorem rule_0149c14be79d_32 (f : Key → Fact) :
    evaluate check_0149c14be79d_32 f = .opposed ↔ Opposed check_0149c14be79d_32 f :=
  opposed_iff _ _
example : probes check_0149c14be79d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第二十一条（节选）　机场运营主体、机场所在地县级以上人民政府应当履行机场地区的消防救援职责，并按照国家有关标准在机场地区配备消防资源。
并列义务
-/
def check_c16980c9bd82_21 : Clause := .both "机场运营主体、机场所在地县级以上人民政府" "履行机场地区的消防救援职责" "按照国家有关标准在机场地区配备消防资源"
theorem rule_c16980c9bd82_21 (f : Key → Fact) :
    evaluate check_c16980c9bd82_21 f = .opposed ↔ Opposed check_c16980c9bd82_21 f :=
  opposed_iff _ _
example : probes check_c16980c9bd82_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第三十九条（节选）　经批准确需在机场地区噪声影响范围内建设噪声敏感建筑物的，建设单位应当采取减轻、避免噪声影响的措施。
条件义务
-/
def check_c16980c9bd82_39 : Clause := .duty "经批准确需在机场地区噪声影响范围内建设噪声敏感建筑物的" "建设单位" "采取减轻、避免噪声影响的措施"
theorem rule_c16980c9bd82_39 (f : Key → Fact) :
    evaluate check_c16980c9bd82_39 f = .opposed ↔ Opposed check_c16980c9bd82_39 f :=
  opposed_iff _ _
example : probes check_c16980c9bd82_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第四十五条（节选）　不能及时消除的，应当报请机场所在地县级以上人民政府采取有效措施予以消除。
条件义务
-/
def check_c16980c9bd82_45 : Clause := .duty "不能及时消除的" "" "报请机场所在地县级以上人民政府采取有效措施予以消除"
theorem rule_c16980c9bd82_45 (f : Key → Fact) :
    evaluate check_c16980c9bd82_45 f = .opposed ↔ Opposed check_c16980c9bd82_45 f :=
  opposed_iff _ _
example : probes check_c16980c9bd82_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第二十二条（节选）　民营经济组织正常生产经营活动产生的现金流量以及提供的担保物价值等条件已符合贷款审批条件的，金融机构不得违法再要求其股东、实际控制人、法定代表人、董事、监事、高级管理人员及其近亲属提供担保。
条件禁止
-/
def check_8717252db81a_22 : Clause := .ban "民营经济组织正常生产经营活动产生的现金流量以及提供的担保物价值等条件已符合贷款审批条件的" "金融机构" "违法再要求其股东、实际控制人、法定代表人、董事、监事、高级管理人员及其近亲属提供担保"
theorem rule_8717252db81a_22 (f : Key → Fact) :
    evaluate check_8717252db81a_22 f = .opposed ↔ Opposed check_8717252db81a_22 f :=
  opposed_iff _ _
example : probes check_8717252db81a_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第五十六条（节选）　办理案件需要异地执法的，应当遵守法定权限、条件和程序。
条件义务
-/
def check_8717252db81a_56 : Clause := .duty "办理案件需要异地执法的" "" "遵守法定权限、条件和程序"
theorem rule_8717252db81a_56 (f : Key → Fact) :
    evaluate check_8717252db81a_56 f = .opposed ↔ Opposed check_8717252db81a_56 f :=
  opposed_iff _ _
example : probes check_8717252db81a_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第十一条（节选）　企业事业单位在建设和生产过程中损坏水土保持设施的，应当给予补偿。
条件义务
-/
def check_3fbbf88a4ed3_11 : Clause := .duty "企业事业单位在建设和生产过程中损坏水土保持设施的" "" "给予补偿"
theorem rule_3fbbf88a4ed3_11 (f : Key → Fact) :
    evaluate check_3fbbf88a4ed3_11 f = .opposed ↔ Opposed check_3fbbf88a4ed3_11 f :=
  opposed_iff _ _
example : probes check_3fbbf88a4ed3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第十八条（节选）　水土保持方案未经水行政主管部门批准的，生产建设单位不得开展场地平整以及通水、通电、通路等施工准备工作。
条件禁止
-/
def check_3fbbf88a4ed3_18 : Clause := .ban "水土保持方案未经水行政主管部门批准的" "生产建设单位" "开展场地平整以及通水、通电、通路等施工准备工作"
theorem rule_3fbbf88a4ed3_18 (f : Key → Fact) :
    evaluate check_3fbbf88a4ed3_18 f = .opposed ↔ Opposed check_3fbbf88a4ed3_18 f :=
  opposed_iff _ _
example : probes check_3fbbf88a4ed3_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第二十二条（节选）　污染防治设施实施第三方运营的，排污单位应当对污染防治设施的正常运行进行监督检查。
条件义务
-/
def check_065fd24002b8_22 : Clause := .duty "污染防治设施实施第三方运营的" "排污单位" "对污染防治设施的正常运行进行监督检查"
theorem rule_065fd24002b8_22 (f : Key → Fact) :
    evaluate check_065fd24002b8_22 f = .opposed ↔ Opposed check_065fd24002b8_22 f :=
  opposed_iff _ _
example : probes check_065fd24002b8_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第三十八条（节选）　排污单位对污水进行预处理后向污水集中处理设施排放的，应当符合集中处理设施的接纳标准。
条件义务
-/
def check_065fd24002b8_38 : Clause := .duty "排污单位对污水进行预处理后向污水集中处理设施排放的" "" "符合集中处理设施的接纳标准"
theorem rule_065fd24002b8_38 (f : Key → Fact) :
    evaluate check_065fd24002b8_38 f = .opposed ↔ Opposed check_065fd24002b8_38 f :=
  opposed_iff _ _
example : probes check_065fd24002b8_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第四十七条（节选）　污水处理单位将产生的污泥委托其他单位处置的，应当与被委托单位约定双方的污染防治责任。
条件义务
-/
def check_065fd24002b8_47 : Clause := .duty "污水处理单位将产生的污泥委托其他单位处置的" "" "与被委托单位约定双方的污染防治责任"
theorem rule_065fd24002b8_47 (f : Key → Fact) :
    evaluate check_065fd24002b8_47 f = .opposed ↔ Opposed check_065fd24002b8_47 f :=
  opposed_iff _ _
example : probes check_065fd24002b8_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第五十四条（节选）　对因清理畜禽养殖、实施退田还湖、退渔还湖以及生态移民等导致转产转业的，县级以上人民政府应当采取资金支持、技能培训、转移就业、社会保障等方式予以扶持。
条件义务
-/
def check_065fd24002b8_54 : Clause := .duty "对因清理畜禽养殖、实施退田还湖、退渔还湖以及生态移民等导致转产转业的" "县级以上人民政府" "采取资金支持、技能培训、转移就业、社会保障等方式予以扶持"
theorem rule_065fd24002b8_54 (f : Key → Fact) :
    evaluate check_065fd24002b8_54 f = .opposed ↔ Opposed check_065fd24002b8_54 f :=
  opposed_iff _ _
example : probes check_065fd24002b8_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第七十二条（节选）　可能危及下游地区饮用水供水安全的，应当及时通报。
条件义务
-/
def check_065fd24002b8_72 : Clause := .duty "可能危及下游地区饮用水供水安全的" "" "及时通报"
theorem rule_065fd24002b8_72 (f : Key → Fact) :
    evaluate check_065fd24002b8_72 f = .opposed ↔ Opposed check_065fd24002b8_72 f :=
  opposed_iff _ _
example : probes check_065fd24002b8_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第十条（节选）　确需调整的，应当按照编制程序报原批准机关批准。
条件义务
-/
def check_1f2bc661ef49_10 : Clause := .duty "确需调整的" "" "按照编制程序报原批准机关批准"
theorem rule_1f2bc661ef49_10 (f : Key → Fact) :
    evaluate check_1f2bc661ef49_10 f = .opposed ↔ Opposed check_1f2bc661ef49_10 f :=
  opposed_iff _ _
example : probes check_1f2bc661ef49_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第十八条（节选）　在江河、湖泊新建、改建或者扩大排污口的，应当经过有管辖权的县级以上人民政府生态环境主管部门同意。
条件义务
-/
def check_1f2bc661ef49_18 : Clause := .duty "在江河、湖泊新建、改建或者扩大排污口的" "" "经过有管辖权的县级以上人民政府生态环境主管部门同意"
theorem rule_1f2bc661ef49_18 (f : Key → Fact) :
    evaluate check_1f2bc661ef49_18 f = .opposed ↔ Opposed check_1f2bc661ef49_18 f :=
  opposed_iff _ _
example : probes check_1f2bc661ef49_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第七条（节选）　省人民政府交通运输主管部门编制航道规划涉及与毗邻省、自治区、直辖市航道连通的，应当征求毗邻省、自治区、直辖市人民政府交通运输主管部门的意见。
条件义务
-/
def check_0b4121f8d584_7 : Clause := .duty "省人民政府交通运输主管部门编制航道规划涉及与毗邻省、自治区、直辖市航道连通的" "" "征求毗邻省、自治区、直辖市人民政府交通运输主管部门的意见"
theorem rule_0b4121f8d584_7 (f : Key → Fact) :
    evaluate check_0b4121f8d584_7 f = .opposed ↔ Opposed check_0b4121f8d584_7 f :=
  opposed_iff _ _
example : probes check_0b4121f8d584_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第八条（节选）　需要使用土地的，应当依法办理有关手续。
条件义务
-/
def check_0b4121f8d584_8 : Clause := .duty "需要使用土地的" "" "依法办理有关手续"
theorem rule_0b4121f8d584_8 (f : Key → Fact) :
    evaluate check_0b4121f8d584_8 f = .opposed ↔ Opposed check_0b4121f8d584_8 f :=
  opposed_iff _ _
example : probes check_0b4121f8d584_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第二十一条（节选）　编制航道养护计划涉及与毗邻地区航道连通的，县级以上人民政府交通运输主管部门应当在航道养护周期、养护标准等方面与毗邻地区同级交通运输主管部门进行协商。
条件义务
-/
def check_0b4121f8d584_21 : Clause := .duty "编制航道养护计划涉及与毗邻地区航道连通的" "县级以上人民政府交通运输主管部门" "在航道养护周期、养护标准等方面与毗邻地区同级交通运输主管部门进行协商"
theorem rule_0b4121f8d584_21 (f : Key → Fact) :
    evaluate check_0b4121f8d584_21 f = .opposed ↔ Opposed check_0b4121f8d584_21 f :=
  opposed_iff _ _
example : probes check_0b4121f8d584_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第三十九条（节选）　法律、法规未明确规定安全监督管理部门的，县级以上人民政府应当按照业务相近的原则确定安全监督管理部门。
条件义务
-/
def check_0b4121f8d584_39 : Clause := .duty "法律、法规未明确规定安全监督管理部门的" "县级以上人民政府" "按照业务相近的原则确定安全监督管理部门"
theorem rule_0b4121f8d584_39 (f : Key → Fact) :
    evaluate check_0b4121f8d584_39 f = .opposed ↔ Opposed check_0b4121f8d584_39 f :=
  opposed_iff _ _
example : probes check_0b4121f8d584_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第十四条（节选）　未经审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_e26f067e61cc_14 : Clause := .ban "未经审查同意的" "建设单位" "开工建设"
theorem rule_e26f067e61cc_14 (f : Key → Fact) :
    evaluate check_e26f067e61cc_14 f = .opposed ↔ Opposed check_e26f067e61cc_14 f :=
  opposed_iff _ _
example : probes check_e26f067e61cc_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第十五条（节选）　因工程建设对河道工程及配套设施造成损害的，建设单位应当及时组织修复。
条件义务
-/
def check_e26f067e61cc_15 : Clause := .duty "因工程建设对河道工程及配套设施造成损害的" "建设单位" "及时组织修复"
theorem rule_e26f067e61cc_15 (f : Key → Fact) :
    evaluate check_e26f067e61cc_15 f = .opposed ↔ Opposed check_e26f067e61cc_15 f :=
  opposed_iff _ _
example : probes check_e26f067e61cc_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第三十二条（节选）　无法建设等效替代工程等补救措施的，应当进行补偿。
条件义务
-/
def check_e26f067e61cc_32 : Clause := .duty "无法建设等效替代工程等补救措施的" "" "进行补偿"
theorem rule_e26f067e61cc_32 (f : Key → Fact) :
    evaluate check_e26f067e61cc_32 f = .opposed ↔ Opposed check_e26f067e61cc_32 f :=
  opposed_iff _ _
example : probes check_e26f067e61cc_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第十四条（节选）　人民法院、人民检察院、公安机关应当为值班律师开展工作提供必要工作场所和办公设施，并依法为值班律师了解案件有关情况、阅卷、会见等提供便利。
并列义务
-/
def check_be512f61fbd4_14 : Clause := .both "人民法院、人民检察院、公安机关" "为值班律师开展工作提供必要工作场所和办公设施" "依法为值班律师了解案件有关情况、阅卷、会见等提供便利"
theorem rule_be512f61fbd4_14 (f : Key → Fact) :
    evaluate check_be512f61fbd4_14 f = .opposed ↔ Opposed check_be512f61fbd4_14 f :=
  opposed_iff _ _
example : probes check_be512f61fbd4_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第十七条（节选）　案件双方当事人同为受援人的，法律援助机构不得指派或者安排给同一承办人员。
条件禁止
-/
def check_be512f61fbd4_17 : Clause := .ban "案件双方当事人同为受援人的" "法律援助机构" "指派或者安排给同一承办人员"
theorem rule_be512f61fbd4_17 (f : Key → Fact) :
    evaluate check_be512f61fbd4_17 f = .opposed ↔ Opposed check_be512f61fbd4_17 f :=
  opposed_iff _ _
example : probes check_be512f61fbd4_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第二十条（节选）　测绘项目实行招投标、政府采购的，应当按照招标投标和政府采购相关法律、法规的规定执行。
条件义务
-/
def check_67148e06e594_20 : Clause := .duty "测绘项目实行招投标、政府采购的" "" "按照招标投标和政府采购相关法律、法规的规定执行"
theorem rule_67148e06e594_20 (f : Key → Fact) :
    evaluate check_67148e06e594_20 f = .opposed ↔ Opposed check_67148e06e594_20 f :=
  opposed_iff _ _
example : probes check_67148e06e594_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第二十二条（节选）　省人民政府自然资源主管部门应当及时编制全省测绘成果目录，并向社会公布。
并列义务
-/
def check_67148e06e594_22 : Clause := .both "省人民政府自然资源主管部门" "及时编制全省测绘成果目录" "向社会公布"
theorem rule_67148e06e594_22 (f : Key → Fact) :
    evaluate check_67148e06e594_22 f = .opposed ↔ Opposed check_67148e06e594_22 f :=
  opposed_iff _ _
example : probes check_67148e06e594_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第二十六条（节选）　县级以上人民政府自然资源主管部门应当向社会公布本行政区域的公益性地图，并定期更新。
并列义务
-/
def check_67148e06e594_26 : Clause := .both "县级以上人民政府自然资源主管部门" "向社会公布本行政区域的公益性地图" "定期更新"
theorem rule_67148e06e594_26 (f : Key → Fact) :
    evaluate check_67148e06e594_26 f = .opposed ↔ Opposed check_67148e06e594_26 f :=
  opposed_iff _ _
example : probes check_67148e06e594_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第十六条（节选）　经营者通过网络、电视、电话、邮购等方式提供商品或者服务的，应当在其首页、视频画面、语音、商品目录等处以显著方式标明或者说明其真实名称和标记。
条件义务
-/
def check_e89378e5bdcf_16 : Clause := .duty "经营者通过网络、电视、电话、邮购等方式提供商品或者服务的" "" "在其首页、视频画面、语音、商品目录等处以显著方式标明或者说明其真实名称和标记"
theorem rule_e89378e5bdcf_16 (f : Key → Fact) :
    evaluate check_e89378e5bdcf_16 f = .opposed ↔ Opposed check_e89378e5bdcf_16 f :=
  opposed_iff _ _
example : probes check_e89378e5bdcf_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第十七条（节选）　经营者通过搭配、组合等方式提供商品或者服务的，应当以显著方式提请消费者注意。
条件义务
-/
def check_e89378e5bdcf_17 : Clause := .duty "经营者通过搭配、组合等方式提供商品或者服务的" "" "以显著方式提请消费者注意"
theorem rule_e89378e5bdcf_17 (f : Key → Fact) :
    evaluate check_e89378e5bdcf_17 f = .opposed ↔ Opposed check_e89378e5bdcf_17 f :=
  opposed_iff _ _
example : probes check_e89378e5bdcf_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第十九条（节选）　经营者销售商品同时有偿提供配送、搬运、安装、调试等附带服务的，应当对附带服务进行明码标价。
条件义务
-/
def check_e89378e5bdcf_19 : Clause := .duty "经营者销售商品同时有偿提供配送、搬运、安装、调试等附带服务的" "" "对附带服务进行明码标价"
theorem rule_e89378e5bdcf_19 (f : Key → Fact) :
    evaluate check_e89378e5bdcf_19 f = .opposed ↔ Opposed check_e89378e5bdcf_19 f :=
  opposed_iff _ _
example : probes check_e89378e5bdcf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第三十六条（节选）　影像、数据资料不符合质量要求的，应当根据消费者的要求退还费用或者免费重拍、重印。
条件义务
-/
def check_e89378e5bdcf_36 : Clause := .duty "影像、数据资料不符合质量要求的" "" "根据消费者的要求退还费用或者免费重拍、重印"
theorem rule_e89378e5bdcf_36 (f : Key → Fact) :
    evaluate check_e89378e5bdcf_36 f = .opposed ↔ Opposed check_e89378e5bdcf_36 f :=
  opposed_iff _ _
example : probes check_e89378e5bdcf_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第五条（节选）　应急管理部门及消防救援机构应当加强消防法律、法规的宣传，并督促、指导、协助有关单位做好消防宣传教育工作。
并列义务
-/
def check_662daf1c56b6_5 : Clause := .both "应急管理部门及消防救援机构" "加强消防法律、法规的宣传" "督促、指导、协助有关单位做好消防宣传教育工作"
theorem rule_662daf1c56b6_5 (f : Key → Fact) :
    evaluate check_662daf1c56b6_5 f = .opposed ↔ Opposed check_662daf1c56b6_5 f :=
  opposed_iff _ _
example : probes check_662daf1c56b6_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第四十三条（节选）　公共交通工具的司乘人员应当掌握灭火、疏散器材的使用方法，并在火灾发生时组织、引导乘客及时疏散。
并列义务
-/
def check_662daf1c56b6_43 : Clause := .both "公共交通工具的司乘人员" "掌握灭火、疏散器材的使用方法" "在火灾发生时组织、引导乘客及时疏散"
theorem rule_662daf1c56b6_43 (f : Key → Fact) :
    evaluate check_662daf1c56b6_43 f = .opposed ↔ Opposed check_662daf1c56b6_43 f :=
  opposed_iff _ _
example : probes check_662daf1c56b6_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第六十一条（节选）　消防救援机构在消防监督检查中发现本地区存在影响公共安全的重大火灾隐患的，应当由应急部门报告本级人民政府。
条件义务
-/
def check_662daf1c56b6_61 : Clause := .duty "消防救援机构在消防监督检查中发现本地区存在影响公共安全的重大火灾隐患的" "" "由应急部门报告本级人民政府"
theorem rule_662daf1c56b6_61 (f : Key → Fact) :
    evaluate check_662daf1c56b6_61 f = .opposed ↔ Opposed check_662daf1c56b6_61 f :=
  opposed_iff _ _
example : probes check_662daf1c56b6_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第八条（节选）　确需变更的，应当按照原批准程序办理。
条件义务
-/
def check_e9596a42e5c3_8 : Clause := .duty "确需变更的" "" "按照原批准程序办理"
theorem rule_e9596a42e5c3_8 (f : Key → Fact) :
    evaluate check_e9596a42e5c3_8 f = .opposed ↔ Opposed check_e9596a42e5c3_8 f :=
  opposed_iff _ _
example : probes check_e9596a42e5c3_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第二十条（节选）　湿地公园丧失湿地生态功能的，批准命名的部门应当撤销其湿地公园的命名。
条件义务
-/
def check_e9596a42e5c3_20 : Clause := .duty "湿地公园丧失湿地生态功能的" "批准命名的部门" "撤销其湿地公园的命名"
theorem rule_e9596a42e5c3_20 (f : Key → Fact) :
    evaluate check_e9596a42e5c3_20 f = .opposed ↔ Opposed check_e9596a42e5c3_20 f :=
  opposed_iff _ _
example : probes check_e9596a42e5c3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第四十一条（节选）　因物业管理区域调整等原因导致业主大会解散的，原业主委员会应当在街道办事处或者乡镇人民政府、居（村）民委员会的指导下进行财产清算。
条件义务
-/
def check_6294190bf7d2_41 : Clause := .duty "因物业管理区域调整等原因导致业主大会解散的" "原业主委员会" "在街道办事处或者乡镇人民政府、居（村）民委员会的指导下进行财产清算"
theorem rule_6294190bf7d2_41 (f : Key → Fact) :
    evaluate check_6294190bf7d2_41 f = .opposed ↔ Opposed check_6294190bf7d2_41 f :=
  opposed_iff _ _
example : probes check_6294190bf7d2_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第六十五条（节选）　建设单位出售车位（库）的，应当首先出售给物业管理区域内的业主。
条件义务
-/
def check_6294190bf7d2_65 : Clause := .duty "建设单位出售车位（库）的" "" "首先出售给物业管理区域内的业主"
theorem rule_6294190bf7d2_65 (f : Key → Fact) :
    evaluate check_6294190bf7d2_65 f = .opposed ↔ Opposed check_6294190bf7d2_65 f :=
  opposed_iff _ _
example : probes check_6294190bf7d2_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第七十三条（节选）　业主分户账面维修资金余额不足首期交存额百分之三十的，业主应当按照相关规定及时续交。
条件义务
-/
def check_6294190bf7d2_73 : Clause := .duty "业主分户账面维修资金余额不足首期交存额百分之三十的" "业主" "按照相关规定及时续交"
theorem rule_6294190bf7d2_73 (f : Key → Fact) :
    evaluate check_6294190bf7d2_73 f = .opposed ↔ Opposed check_6294190bf7d2_73 f :=
  opposed_iff _ _
example : probes check_6294190bf7d2_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第二十五条（节选）　电梯无改造、修理价值的，应当及时报废并更新。
条件义务
-/
def check_66b9ba44518c_25 : Clause := .duty "电梯无改造、修理价值的" "" "及时报废并更新"
theorem rule_66b9ba44518c_25 (f : Key → Fact) :
    evaluate check_66b9ba44518c_25 f = .opposed ↔ Opposed check_66b9ba44518c_25 f :=
  opposed_iff _ _
example : probes check_66b9ba44518c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第二十九条（节选）　电梯使用单位应当在规定期限内对电梯定期检验中发现的不合格项目进行整改，并将整改结果书面反馈电梯检验检测机构。
并列义务
-/
def check_66b9ba44518c_29 : Clause := .both "电梯使用单位" "在规定期限内对电梯定期检验中发现的不合格项目进行整改" "将整改结果书面反馈电梯检验检测机构"
theorem rule_66b9ba44518c_29 (f : Key → Fact) :
    evaluate check_66b9ba44518c_29 f = .opposed ↔ Opposed check_66b9ba44518c_29 f :=
  opposed_iff _ _
example : probes check_66b9ba44518c_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第六十二条（节选）　县级以上人民政府应当支持既有住宅加装电梯，并给予资金补助。
并列义务
-/
def check_66b9ba44518c_62 : Clause := .both "县级以上人民政府" "支持既有住宅加装电梯" "给予资金补助"
theorem rule_66b9ba44518c_62 (f : Key → Fact) :
    evaluate check_66b9ba44518c_62 f = .opposed ↔ Opposed check_66b9ba44518c_62 f :=
  opposed_iff _ _
example : probes check_66b9ba44518c_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第十二条（节选）　市州人民政府应当将其确定的畜禽定点屠宰场（点）名单及时向社会公布，并报省人民政府备案。
并列义务
-/
def check_a05095de9da9_12 : Clause := .both "市州人民政府" "将其确定的畜禽定点屠宰场（点）名单及时向社会公布" "报省人民政府备案"
theorem rule_a05095de9da9_12 (f : Key → Fact) :
    evaluate check_a05095de9da9_12 f = .opposed ↔ Opposed check_a05095de9da9_12 f :=
  opposed_iff _ _
example : probes check_a05095de9da9_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第十四条（节选）　因突发事件停产的，应当立即向县级人民政府农业农村主管部门报告。
条件义务
-/
def check_a05095de9da9_14 : Clause := .duty "因突发事件停产的" "" "立即向县级人民政府农业农村主管部门报告"
theorem rule_a05095de9da9_14 (f : Key → Fact) :
    evaluate check_a05095de9da9_14 f = .opposed ↔ Opposed check_a05095de9da9_14 f :=
  opposed_iff _ _
example : probes check_a05095de9da9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第二十六条（节选）　经调解达成协议的，行政复议机关应当制作行政复议调解书。
条件义务
-/
def check_5c30ecbae853_26 : Clause := .duty "经调解达成协议的" "行政复议机关" "制作行政复议调解书"
theorem rule_5c30ecbae853_26 (f : Key → Fact) :
    evaluate check_5c30ecbae853_26 f = .opposed ↔ Opposed check_5c30ecbae853_26 f :=
  opposed_iff _ _
example : probes check_5c30ecbae853_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第十五条（节选）　管道建设涉及临时用地的，应当给予相关权益人补偿。
条件义务
-/
def check_6e85c9b5517a_15 : Clause := .duty "管道建设涉及临时用地的" "" "给予相关权益人补偿"
theorem rule_6e85c9b5517a_15 (f : Key → Fact) :
    evaluate check_6e85c9b5517a_15 f = .opposed ↔ Opposed check_6e85c9b5517a_15 f :=
  opposed_iff _ _
example : probes check_6e85c9b5517a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第七条（节选）　矿产资源规划确需调整的，应当按照程序报原审批机关批准。
条件义务
-/
def check_7d8b127ab40a_7 : Clause := .duty "矿产资源规划确需调整的" "" "按照程序报原审批机关批准"
theorem rule_7d8b127ab40a_7 (f : Key → Fact) :
    evaluate check_7d8b127ab40a_7 f = .opposed ↔ Opposed check_7d8b127ab40a_7 f :=
  opposed_iff _ _
example : probes check_7d8b127ab40a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第十六条（节选）　出让矿业权的，矿业权出让部门应当与依法确定的受让人以书面形式签订矿业权出让合同。
条件义务
-/
def check_7d8b127ab40a_16 : Clause := .duty "出让矿业权的" "矿业权出让部门" "与依法确定的受让人以书面形式签订矿业权出让合同"
theorem rule_7d8b127ab40a_16 (f : Key → Fact) :
    evaluate check_7d8b127ab40a_16 f = .opposed ↔ Opposed check_7d8b127ab40a_16 f :=
  opposed_iff _ _
example : probes check_7d8b127ab40a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第十七条（节选）　设立矿业权的，应当向矿业权出让部门申请矿业权登记。
条件义务
-/
def check_7d8b127ab40a_17 : Clause := .duty "设立矿业权的" "" "向矿业权出让部门申请矿业权登记"
theorem rule_7d8b127ab40a_17 (f : Key → Fact) :
    evaluate check_7d8b127ab40a_17 f = .opposed ↔ Opposed check_7d8b127ab40a_17 f :=
  opposed_iff _ _
example : probes check_7d8b127ab40a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第三十三条（节选）　勘查、开采矿产资源时发现重要地质遗迹、古生物化石和文物的，应当加以保护并及时报告林业、自然资源、文物行政等有关主管部门。
条件义务
-/
def check_7d8b127ab40a_33 : Clause := .duty "勘查、开采矿产资源时发现重要地质遗迹、古生物化石和文物的" "" "加以保护并及时报告林业、自然资源、文物行政等有关主管部门"
theorem rule_7d8b127ab40a_33 (f : Key → Fact) :
    evaluate check_7d8b127ab40a_33 f = .opposed ↔ Opposed check_7d8b127ab40a_33 f :=
  opposed_iff _ _
example : probes check_7d8b127ab40a_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第三十五条（节选）　涉及矿区污染治理的，应当遵守相关法律法规和技术标准等要求。
条件义务
-/
def check_7d8b127ab40a_35 : Clause := .duty "涉及矿区污染治理的" "" "遵守相关法律法规和技术标准等要求"
theorem rule_7d8b127ab40a_35 (f : Key → Fact) :
    evaluate check_7d8b127ab40a_35 f = .opposed ↔ Opposed check_7d8b127ab40a_35 f :=
  opposed_iff _ _
example : probes check_7d8b127ab40a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第四十一条（节选）　矿区生态修复分区、分期进行的，应当分区、分期验收。
条件义务
-/
def check_7d8b127ab40a_41 : Clause := .duty "矿区生态修复分区、分期进行的" "" "分区、分期验收"
theorem rule_7d8b127ab40a_41 (f : Key → Fact) :
    evaluate check_7d8b127ab40a_41 f = .opposed ↔ Opposed check_7d8b127ab40a_41 f :=
  opposed_iff _ _
example : probes check_7d8b127ab40a_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第五十条（节选）　矿业权人查明可供开采的矿产资源或者发现矿产资源储量发生重大变化的，应当按照规定编制矿产资源储量报告并报送县级以上人民政府自然资源主管部门。
条件义务
-/
def check_7d8b127ab40a_50 : Clause := .duty "矿业权人查明可供开采的矿产资源或者发现矿产资源储量发生重大变化的" "" "按照规定编制矿产资源储量报告并报送县级以上人民政府自然资源主管部门"
theorem rule_7d8b127ab40a_50 (f : Key → Fact) :
    evaluate check_7d8b127ab40a_50 f = .opposed ↔ Opposed check_7d8b127ab40a_50 f :=
  opposed_iff _ _
example : probes check_7d8b127ab40a_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第十六条（节选）　属于依申请公开的，公共信用信息提供单位应当依法通过安排查阅相关资料、提供查询信息复制件等方式公开。
条件义务
-/
def check_12718b360098_16 : Clause := .duty "属于依申请公开的" "公共信用信息提供单位" "依法通过安排查阅相关资料、提供查询信息复制件等方式公开"
theorem rule_12718b360098_16 (f : Key → Fact) :
    evaluate check_12718b360098_16 f = .opposed ↔ Opposed check_12718b360098_16 f :=
  opposed_iff _ _
example : probes check_12718b360098_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第二十八条（节选）　社区戒毒、社区康复人员在戒毒康复场所参加生产劳动的，应当参照国家劳动用工制度的规定支付劳动报酬。
条件义务
-/
def check_e776f1680922_28 : Clause := .duty "社区戒毒、社区康复人员在戒毒康复场所参加生产劳动的" "" "参照国家劳动用工制度的规定支付劳动报酬"
theorem rule_e776f1680922_28 (f : Key → Fact) :
    evaluate check_e776f1680922_28 f = .opposed ↔ Opposed check_e776f1680922_28 f :=
  opposed_iff _ _
example : probes check_e776f1680922_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第二十二条（节选）　县级以上人民政府投资建设的科普场馆、科普设施依法交由科协管理的，应当按照国家有关规定向公众免费开放。
条件义务
-/
def check_bd5939e331e1_22 : Clause := .duty "县级以上人民政府投资建设的科普场馆、科普设施依法交由科协管理的" "" "按照国家有关规定向公众免费开放"
theorem rule_bd5939e331e1_22 (f : Key → Fact) :
    evaluate check_bd5939e331e1_22 f = .opposed ↔ Opposed check_bd5939e331e1_22 f :=
  opposed_iff _ _
example : probes check_bd5939e331e1_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第二十四条（节选）　科协基层组织所在的企业、事业等单位应当确定人员负责相关工作，并为其提供必要的工作条件。
并列义务
-/
def check_bd5939e331e1_24 : Clause := .both "科协基层组织所在的企业、事业等单位" "确定人员负责相关工作" "为其提供必要的工作条件"
theorem rule_bd5939e331e1_24 (f : Key → Fact) :
    evaluate check_bd5939e331e1_24 f = .opposed ↔ Opposed check_bd5939e331e1_24 f :=
  opposed_iff _ _
example : probes check_bd5939e331e1_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第三十六条（节选）　粮食经营者因承担粮食应急任务遭受损失的，下达粮食应急任务的人民政府应当依法给予补偿。
条件义务
-/
def check_4955515a8833_36 : Clause := .duty "粮食经营者因承担粮食应急任务遭受损失的" "下达粮食应急任务的人民政府" "依法给予补偿"
theorem rule_4955515a8833_36 (f : Key → Fact) :
    evaluate check_4955515a8833_36 f = .opposed ↔ Opposed check_4955515a8833_36 f :=
  opposed_iff _ _
example : probes check_4955515a8833_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第十九条（节选）　两湖流域的城乡居民聚居区散养、放养畜禽达到畜禽养殖场规模的，应当建设污染物处置设施。
条件义务
-/
def check_cc8208665eda_19 : Clause := .duty "两湖流域的城乡居民聚居区散养、放养畜禽达到畜禽养殖场规模的" "" "建设污染物处置设施"
theorem rule_cc8208665eda_19 (f : Key → Fact) :
    evaluate check_cc8208665eda_19 f = .opposed ↔ Opposed check_cc8208665eda_19 f :=
  opposed_iff _ _
example : probes check_cc8208665eda_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第二十七条（节选）　养老机构变更或者终止的，应当妥善安置收住的老年人。
条件义务
-/
def check_cf0eaed83d48_27 : Clause := .duty "养老机构变更或者终止的" "" "妥善安置收住的老年人"
theorem rule_cf0eaed83d48_27 (f : Key → Fact) :
    evaluate check_cf0eaed83d48_27 f = .opposed ↔ Opposed check_cf0eaed83d48_27 f :=
  opposed_iff _ _
example : probes check_cf0eaed83d48_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第二十三条（节选）　老年教育机构依法终止办学的，应当根据实际教学情况进行学费结算、清退。
条件义务
-/
def check_ea27cbe79a97_23 : Clause := .duty "老年教育机构依法终止办学的" "" "根据实际教学情况进行学费结算、清退"
theorem rule_ea27cbe79a97_23 (f : Key → Fact) :
    evaluate check_ea27cbe79a97_23 f = .opposed ↔ Opposed check_ea27cbe79a97_23 f :=
  opposed_iff _ _
example : probes check_ea27cbe79a97_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第四十五条（节选）　职业学校应当按照规定编制年度质量报告，并及时向社会公开。
并列义务
-/
def check_9955a6bf07c3_45 : Clause := .both "职业学校" "按照规定编制年度质量报告" "及时向社会公开"
theorem rule_9955a6bf07c3_45 (f : Key → Fact) :
    evaluate check_9955a6bf07c3_45 f = .opposed ↔ Opposed check_9955a6bf07c3_45 f :=
  opposed_iff _ _
example : probes check_9955a6bf07c3_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第十五条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
条件禁止
-/
def check_ff441e9bcb99_15 : Clause := .ban "政府投资项目不符合强制性节能标准的" "依法负责项目审批的机关" "批准建设"
theorem rule_ff441e9bcb99_15 (f : Key → Fact) :
    evaluate check_ff441e9bcb99_15 f = .opposed ↔ Opposed check_ff441e9bcb99_15 f :=
  opposed_iff _ _
example : probes check_ff441e9bcb99_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第三十三条（节选）　见义勇为人员及其近亲属要求保密或者因其他原因需要保密的，有关单位和个人应当予以保密。
条件义务
-/
def check_fd11b7e61055_33 : Clause := .duty "见义勇为人员及其近亲属要求保密或者因其他原因需要保密的" "有关单位和个人" "予以保密"
theorem rule_fd11b7e61055_33 (f : Key → Fact) :
    evaluate check_fd11b7e61055_33 f = .opposed ↔ Opposed check_fd11b7e61055_33 f :=
  opposed_iff _ _
example : probes check_fd11b7e61055_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第三十二条（节选）　被检查单位必须按照要求提供样品，并予以配合。
并列义务
-/
def check_ecb8dece76b6_32 : Clause := .both "被检查单位" "按照要求提供样品" "予以配合"
theorem rule_ecb8dece76b6_32 (f : Key → Fact) :
    evaluate check_ecb8dece76b6_32 f = .opposed ↔ Opposed check_ecb8dece76b6_32 f :=
  opposed_iff _ _
example : probes check_ecb8dece76b6_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第十八条（节选）　确需改变的，应当报原批准机关批准。
条件义务
-/
def check_346715be7abf_18 : Clause := .duty "确需改变的" "" "报原批准机关批准"
theorem rule_346715be7abf_18 (f : Key → Fact) :
    evaluate check_346715be7abf_18 f = .opposed ↔ Opposed check_346715be7abf_18 f :=
  opposed_iff _ _
example : probes check_346715be7abf_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第三十八条（节选）　单位、个人缴纳的污水、垃圾处理费不能维持污水、垃圾处理设施正常运营的，县级人民政府应当给予适当补贴。
条件义务
-/
def check_346715be7abf_38 : Clause := .duty "单位、个人缴纳的污水、垃圾处理费不能维持污水、垃圾处理设施正常运营的" "县级人民政府" "给予适当补贴"
theorem rule_346715be7abf_38 (f : Key → Fact) :
    evaluate check_346715be7abf_38 f = .opposed ↔ Opposed check_346715be7abf_38 f :=
  opposed_iff _ _
example : probes check_346715be7abf_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第二十八条（节选）　在道路设定限速的，公安机关交通管理部门应当征求道路主管部门和社会公众意见。
条件义务
-/
def check_38af5d638033_28 : Clause := .duty "在道路设定限速的" "公安机关交通管理部门" "征求道路主管部门和社会公众意见"
theorem rule_38af5d638033_28 (f : Key → Fact) :
    evaluate check_38af5d638033_28 f = .opposed ↔ Opposed check_38af5d638033_28 f :=
  opposed_iff _ _
example : probes check_38af5d638033_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第九条（节选）　班车客运途经城镇配客的，应当到当地道路运输管理机构指定的客运站（点）配客。
条件义务
-/
def check_af7c70afe5e8_9 : Clause := .duty "班车客运途经城镇配客的" "" "到当地道路运输管理机构指定的客运站（点）配客"
theorem rule_af7c70afe5e8_9 (f : Key → Fact) :
    evaluate check_af7c70afe5e8_9 f = .opposed ↔ Opposed check_af7c70afe5e8_9 f :=
  opposed_iff _ _
example : probes check_af7c70afe5e8_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第十五条（节选）　客运经营者聘用驾驶人的，应当签订聘用合同并建立驾驶人聘用档案。
条件义务
-/
def check_af7c70afe5e8_15 : Clause := .duty "客运经营者聘用驾驶人的" "" "签订聘用合同并建立驾驶人聘用档案"
theorem rule_af7c70afe5e8_15 (f : Key → Fact) :
    evaluate check_af7c70afe5e8_15 f = .opposed ↔ Opposed check_af7c70afe5e8_15 f :=
  opposed_iff _ _
example : probes check_af7c70afe5e8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第二十一条（节选）　道路运输车辆驾驶人应当随车携带道路运输证、从业资格证等证件，并在规定位置放置客运标志牌。
并列义务
-/
def check_af7c70afe5e8_21 : Clause := .both "道路运输车辆驾驶人" "随车携带道路运输证、从业资格证等证件" "在规定位置放置客运标志牌"
theorem rule_af7c70afe5e8_21 (f : Key → Fact) :
    evaluate check_af7c70afe5e8_21 f = .opposed ↔ Opposed check_af7c70afe5e8_21 f :=
  opposed_iff _ _
example : probes check_af7c70afe5e8_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第四十三条（节选）　车辆、设备在被扣期间因保管不善造成损坏或者灭失的，道路运输管理机构应当依法赔偿。
条件义务
-/
def check_af7c70afe5e8_43 : Clause := .duty "车辆、设备在被扣期间因保管不善造成损坏或者灭失的" "道路运输管理机构" "依法赔偿"
theorem rule_af7c70afe5e8_43 (f : Key → Fact) :
    evaluate check_af7c70afe5e8_43 f = .opposed ↔ Opposed check_af7c70afe5e8_43 f :=
  opposed_iff _ _
example : probes check_af7c70afe5e8_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第十四条（节选）　地名地址发生变更的，地名管理机构应当及时通知邮政企业。
条件义务
-/
def check_9f258ebe6e1e_14 : Clause := .duty "地名地址发生变更的" "地名管理机构" "及时通知邮政企业"
theorem rule_9f258ebe6e1e_14 (f : Key → Fact) :
    evaluate check_9f258ebe6e1e_14 f = .opposed ↔ Opposed check_9f258ebe6e1e_14 f :=
  opposed_iff _ _
example : probes check_9f258ebe6e1e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第二十七条（节选）　人工繁育有重要生态、科学、社会价值的陆生野生动物的，应当向所在地县级人民政府野生动物保护主管部门备案。
条件义务
-/
def check_e5c89c2fbe26_27 : Clause := .duty "人工繁育有重要生态、科学、社会价值的陆生野生动物的" "" "向所在地县级人民政府野生动物保护主管部门备案"
theorem rule_e5c89c2fbe26_27 (f : Key → Fact) :
    evaluate check_e5c89c2fbe26_27 f = .opposed ↔ Opposed check_e5c89c2fbe26_27 f :=
  opposed_iff _ _
example : probes check_e5c89c2fbe26_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第二十八条（节选）　出售、利用有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物及其制品的，应当提供狩猎、人工繁育、进出口等合法来源证明。
条件义务
-/
def check_e5c89c2fbe26_28 : Clause := .duty "出售、利用有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物及其制品的" "" "提供狩猎、人工繁育、进出口等合法来源证明"
theorem rule_e5c89c2fbe26_28 (f : Key → Fact) :
    evaluate check_e5c89c2fbe26_28 f = .opposed ↔ Opposed check_e5c89c2fbe26_28 f :=
  opposed_iff _ _
example : probes check_e5c89c2fbe26_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第三十条（节选）　展示展演野生动物的，应当符合国家有关规定。
条件义务
-/
def check_e5c89c2fbe26_30 : Clause := .duty "展示展演野生动物的" "" "符合国家有关规定"
theorem rule_e5c89c2fbe26_30 (f : Key → Fact) :
    evaluate check_e5c89c2fbe26_30 f = .opposed ↔ Opposed check_e5c89c2fbe26_30 f :=
  opposed_iff _ _
example : probes check_e5c89c2fbe26_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第三十五条（节选）　法律规定的机关和有关组织依法对破坏野生动物资源、生态环境的行为提起公益诉讼的，县级以上人民政府及其有关部门应当依法为公益诉讼提起人提供查阅、复制相关资料等便利。
条件义务
-/
def check_e5c89c2fbe26_35 : Clause := .duty "法律规定的机关和有关组织依法对破坏野生动物资源、生态环境的行为提起公益诉讼的" "县级以上人民政府及其有关部门" "依法为公益诉讼提起人提供查阅、复制相关资料等便利"
theorem rule_e5c89c2fbe26_35 (f : Key → Fact) :
    evaluate check_e5c89c2fbe26_35 f = .opposed ↔ Opposed check_e5c89c2fbe26_35 f :=
  opposed_iff _ _
example : probes check_e5c89c2fbe26_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第二十五条（节选）　泄洪造成损失的，应当依照国家规定予以补偿。
条件义务
-/
def check_a817a50ad380_25 : Clause := .duty "泄洪造成损失的" "" "依照国家规定予以补偿"
theorem rule_a817a50ad380_25 (f : Key → Fact) :
    evaluate check_a817a50ad380_25 f = .opposed ↔ Opposed check_a817a50ad380_25 f :=
  opposed_iff _ _
example : probes check_a817a50ad380_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第四十五条（节选）　在特定区域利用非物质文化遗产项目从事整体开发经营活动的，应当与该区域相关组织及村（居）民代表约定利益分配方式。
条件义务
-/
def check_7fb59c48724e_45 : Clause := .duty "在特定区域利用非物质文化遗产项目从事整体开发经营活动的" "" "与该区域相关组织及村（居）民代表约定利益分配方式"
theorem rule_7fb59c48724e_45 (f : Key → Fact) :
    evaluate check_7fb59c48724e_45 f = .opposed ↔ Opposed check_7fb59c48724e_45 f :=
  opposed_iff _ _
example : probes check_7fb59c48724e_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第十四条（节选）　确需调整或者修改的，应当按照国家规定执行。
条件义务
-/
def check_5398ec2875e1_14 : Clause := .duty "确需调整或者修改的" "" "按照国家规定执行"
theorem rule_5398ec2875e1_14 (f : Key → Fact) :
    evaluate check_5398ec2875e1_14 f = .opposed ↔ Opposed check_5398ec2875e1_14 f :=
  opposed_iff _ _
example : probes check_5398ec2875e1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第四十六条（节选）　风景名胜区管理机构应当及时接管，并在接管后履行维持特许经营业务正常运行的义务。
并列义务
-/
def check_5398ec2875e1_46 : Clause := .both "风景名胜区管理机构" "及时接管" "在接管后履行维持特许经营业务正常运行的义务"
theorem rule_5398ec2875e1_46 (f : Key → Fact) :
    evaluate check_5398ec2875e1_46 f = .opposed ↔ Opposed check_5398ec2875e1_46 f :=
  opposed_iff _ _
example : probes check_5398ec2875e1_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第十条（节选）　省人民政府市场监督管理、农业农村等部门应当对食品安全标准执行中存在的问题进行收集、汇总，并及时向省人民政府卫生健康主管部门通报。
并列义务
-/
def check_fe71c29d6ed8_10 : Clause := .both "省人民政府市场监督管理、农业农村等部门" "对食品安全标准执行中存在的问题进行收集、汇总" "及时向省人民政府卫生健康主管部门通报"
theorem rule_fe71c29d6ed8_10 (f : Key → Fact) :
    evaluate check_fe71c29d6ed8_10 f = .opposed ↔ Opposed check_fe71c29d6ed8_10 f :=
  opposed_iff _ _
example : probes check_fe71c29d6ed8_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第十九条（节选）　利用自动设备从事食品经营的，应当在自动设备的显著位置展示食品经营者的联系方式、食品经营许可证复印件或者电子证书、备案编号。
条件义务
-/
def check_fe71c29d6ed8_19 : Clause := .duty "利用自动设备从事食品经营的" "" "在自动设备的显著位置展示食品经营者的联系方式、食品经营许可证复印件或者电子证书、备案编号"
theorem rule_fe71c29d6ed8_19 (f : Key → Fact) :
    evaluate check_fe71c29d6ed8_19 f = .opposed ↔ Opposed check_fe71c29d6ed8_19 f :=
  opposed_iff _ _
example : probes check_fe71c29d6ed8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第三十四条（节选）　有效期到期需要延续的，应当在有效期届满三十日前提出申请。
条件义务
-/
def check_fe71c29d6ed8_34 : Clause := .duty "有效期到期需要延续的" "" "在有效期届满三十日前提出申请"
theorem rule_fe71c29d6ed8_34 (f : Key → Fact) :
    evaluate check_fe71c29d6ed8_34 f = .opposed ↔ Opposed check_fe71c29d6ed8_34 f :=
  opposed_iff _ _
example : probes check_fe71c29d6ed8_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第四十二条（节选）　食品生产加工小作坊实行季节性或者临时性生产加工的，应当在歇业、重新开业前二十个工作日内书面向所在地市场监督管理部门办理备案。
条件义务
-/
def check_fe71c29d6ed8_42 : Clause := .duty "食品生产加工小作坊实行季节性或者临时性生产加工的" "" "在歇业、重新开业前二十个工作日内书面向所在地市场监督管理部门办理备案"
theorem rule_fe71c29d6ed8_42 (f : Key → Fact) :
    evaluate check_fe71c29d6ed8_42 f = .opposed ↔ Opposed check_fe71c29d6ed8_42 f :=
  opposed_iff _ _
example : probes check_fe71c29d6ed8_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第五十一条（节选）　餐饮具集中消毒单位应当依法办理市场主体登记，并在开业前向所在地县级人民政府卫生健康主管部门备案。
并列义务
-/
def check_fe71c29d6ed8_51 : Clause := .both "餐饮具集中消毒单位" "依法办理市场主体登记" "在开业前向所在地县级人民政府卫生健康主管部门备案"
theorem rule_fe71c29d6ed8_51 (f : Key → Fact) :
    evaluate check_fe71c29d6ed8_51 f = .opposed ↔ Opposed check_fe71c29d6ed8_51 f :=
  opposed_iff _ _
example : probes check_fe71c29d6ed8_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第十二条（节选）　因疾病等情况不宜食用加碘食盐的，应当在医师指导下选择未加碘食盐。
条件义务
-/
def check_573fc46674df_12 : Clause := .duty "因疾病等情况不宜食用加碘食盐的" "" "在医师指导下选择未加碘食盐"
theorem rule_573fc46674df_12 (f : Key → Fact) :
    evaluate check_573fc46674df_12 f = .opposed ↔ Opposed check_573fc46674df_12 f :=
  opposed_iff _ _
example : probes check_573fc46674df_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第十七条（节选）　领取的通行凭证损坏、遗失的，应当按照省人民政府价格主管部门核定的通行凭证工本费标准予以赔偿。
条件义务
-/
def check_286b61528f3a_17 : Clause := .duty "领取的通行凭证损坏、遗失的" "" "按照省人民政府价格主管部门核定的通行凭证工本费标准予以赔偿"
theorem rule_286b61528f3a_17 (f : Key → Fact) :
    evaluate check_286b61528f3a_17 f = .opposed ↔ Opposed check_286b61528f3a_17 f :=
  opposed_iff _ _
example : probes check_286b61528f3a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第二十三条（节选）　省高速公路管理机构应当组织制定全省统一的高速公路服务区服务规范及考评标准，并依法做好监督管理工作。
并列义务
-/
def check_286b61528f3a_23 : Clause := .both "省高速公路管理机构" "组织制定全省统一的高速公路服务区服务规范及考评标准" "依法做好监督管理工作"
theorem rule_286b61528f3a_23 (f : Key → Fact) :
    evaluate check_286b61528f3a_23 f = .opposed ↔ Opposed check_286b61528f3a_23 f :=
  opposed_iff _ _
example : probes check_286b61528f3a_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第三十七条（节选）　经批准占（利）用高速公路路产或者损坏、污染高速公路路产的，应当按照省人民政府价格主管部门、财政主管部门会同省人民政府交通运输主管部门制定的收费项目和收费标准缴纳赔（补）偿费。
条件义务
-/
def check_286b61528f3a_37 : Clause := .duty "经批准占（利）用高速公路路产或者损坏、污染高速公路路产的" "" "按照省人民政府价格主管部门、财政主管部门会同省人民政府交通运输主管部门制定的收费项目和收费标准缴纳赔（补）偿费"
theorem rule_286b61528f3a_37 (f : Key → Fact) :
    evaluate check_286b61528f3a_37 f = .opposed ↔ Opposed check_286b61528f3a_37 f :=
  opposed_iff _ _
example : probes check_286b61528f3a_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第四十六条（节选）　其他人员发现高速公路上有影响交通安全的障碍物的，应当及时报告高速公路管理机构或者公安机关交通管理部门。
条件义务
-/
def check_286b61528f3a_46 : Clause := .duty "其他人员发现高速公路上有影响交通安全的障碍物的" "" "及时报告高速公路管理机构或者公安机关交通管理部门"
theorem rule_286b61528f3a_46 (f : Key → Fact) :
    evaluate check_286b61528f3a_46 f = .opposed ↔ Opposed check_286b61528f3a_46 f :=
  opposed_iff _ _
example : probes check_286b61528f3a_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第五十条（节选）　因自然灾害、恶劣气象条件、交通事故等突发事件影响高速公路通行的，高速公路经营者应当及时修复或者排除危险。
条件义务
-/
def check_286b61528f3a_50 : Clause := .duty "因自然灾害、恶劣气象条件、交通事故等突发事件影响高速公路通行的" "高速公路经营者" "及时修复或者排除危险"
theorem rule_286b61528f3a_50 (f : Key → Fact) :
    evaluate check_286b61528f3a_50 f = .opposed ↔ Opposed check_286b61528f3a_50 f :=
  opposed_iff _ _
example : probes check_286b61528f3a_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第十八条（节选）　黔中水利建管机构因工程抢险需要使用相邻土地或者相关设施进行应急作业的，有关单位和个人应当配合。
条件义务
-/
def check_707974229dac_18 : Clause := .duty "黔中水利建管机构因工程抢险需要使用相邻土地或者相关设施进行应急作业的" "有关单位和个人" "配合"
theorem rule_707974229dac_18 (f : Key → Fact) :
    evaluate check_707974229dac_18 f = .opposed ↔ Opposed check_707974229dac_18 f :=
  opposed_iff _ _
example : probes check_707974229dac_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第二十五条（节选）　用水单位和个人确需超供水协议用水的，应当签订供水补充协议。
条件义务
-/
def check_707974229dac_25 : Clause := .duty "用水单位和个人确需超供水协议用水的" "" "签订供水补充协议"
theorem rule_707974229dac_25 (f : Key → Fact) :
    evaluate check_707974229dac_25 f = .opposed ↔ Opposed check_707974229dac_25 f :=
  opposed_iff _ _
example : probes check_707974229dac_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
