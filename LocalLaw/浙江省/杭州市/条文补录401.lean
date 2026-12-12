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

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第十六条（节选）　建设、勘察、设计、施工、工程监理等相关从业单位应当委托具有相应资质等级的试验检测单位实施试验检测，并保证送检试样的真实性。
并列义务
-/
def check_80fadcb6927e_16 : Clause := .both "建设、勘察、设计、施工、工程监理等相关从业单位" "委托具有相应资质等级的试验检测单位实施试验检测" "保证送检试样的真实性"
theorem rule_80fadcb6927e_16 (f : Key → Fact) :
    evaluate check_80fadcb6927e_16 f = .opposed ↔ Opposed check_80fadcb6927e_16 f :=
  opposed_iff _ _
example : probes check_80fadcb6927e_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第二十七条（节选）　重大、较大工程设计变更的，应当依法履行初步设计、施工图设计等审批手续。
条件义务
-/
def check_80fadcb6927e_27 : Clause := .duty "重大、较大工程设计变更的" "" "依法履行初步设计、施工图设计等审批手续"
theorem rule_80fadcb6927e_27 (f : Key → Fact) :
    evaluate check_80fadcb6927e_27 f = .opposed ↔ Opposed check_80fadcb6927e_27 f :=
  opposed_iff _ _
example : probes check_80fadcb6927e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第二十九条（节选）　纠纷当事人对人民调解员提出回避要求的，人民调解委员会应当予以调换。
条件义务
-/
def check_dffff1f9936f_29 : Clause := .duty "纠纷当事人对人民调解员提出回避要求的" "人民调解委员会" "予以调换"
theorem rule_dffff1f9936f_29 (f : Key → Fact) :
    evaluate check_dffff1f9936f_29 f = .opposed ↔ Opposed check_dffff1f9936f_29 f :=
  opposed_iff _ _
example : probes check_dffff1f9936f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第二十五条（节选）　参展项目、产品标示具有知识产权的，参展单位应当携带相关的证明参展。
条件义务
-/
def check_4334ea68a10f_25 : Clause := .duty "参展项目、产品标示具有知识产权的" "参展单位" "携带相关的证明参展"
theorem rule_4334ea68a10f_25 (f : Key → Fact) :
    evaluate check_4334ea68a10f_25 f = .opposed ↔ Opposed check_4334ea68a10f_25 f :=
  opposed_iff _ _
example : probes check_4334ea68a10f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第三十七条（节选）　市和区、县（市）人民政府应当按照有关规定做好中小学校体育场地设施免费向公众开放工作，并对开放学校予以补助。
并列义务
-/
def check_f7979d994ea1_37 : Clause := .both "市和区、县（市）人民政府" "按照有关规定做好中小学校体育场地设施免费向公众开放工作" "对开放学校予以补助"
theorem rule_f7979d994ea1_37 (f : Key → Fact) :
    evaluate check_f7979d994ea1_37 f = .opposed ↔ Opposed check_f7979d994ea1_37 f :=
  opposed_iff _ _
example : probes check_f7979d994ea1_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第四十三条（节选）　有关部门未履行健康影响评估职责的，本级人民政府应当对其主要负责人进行约谈。
条件义务
-/
def check_f7979d994ea1_43 : Clause := .duty "有关部门未履行健康影响评估职责的" "本级人民政府" "对其主要负责人进行约谈"
theorem rule_f7979d994ea1_43 (f : Key → Fact) :
    evaluate check_f7979d994ea1_43 f = .opposed ↔ Opposed check_f7979d994ea1_43 f :=
  opposed_iff _ _
example : probes check_f7979d994ea1_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第十七条（节选）　市和区、县（市）人民政府应当采取措施鼓励、支持社会资金参与公共汽车客运服务设施建设，并给予合理的投资回报。
并列义务
-/
def check_817154cf3755_17 : Clause := .both "市和区、县（市）人民政府" "采取措施鼓励、支持社会资金参与公共汽车客运服务设施建设" "给予合理的投资回报"
theorem rule_817154cf3755_17 (f : Key → Fact) :
    evaluate check_817154cf3755_17 f = .opposed ↔ Opposed check_817154cf3755_17 f :=
  opposed_iff _ _
example : probes check_817154cf3755_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第九条（节选）　经招聘录用为警务辅助人员的，公安机关应当与其签订劳动合同。
条件义务
-/
def check_b9024af08017_9 : Clause := .duty "经招聘录用为警务辅助人员的" "公安机关" "与其签订劳动合同"
theorem rule_b9024af08017_9 (f : Key → Fact) :
    evaluate check_b9024af08017_9 f = .opposed ↔ Opposed check_b9024af08017_9 f :=
  opposed_iff _ _
example : probes check_b9024af08017_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第二十三条（节选）　警务辅助人员履行职责有显著成绩或者特殊贡献的，应当按照国家、省和市有关规定给予表彰奖励。
条件义务
-/
def check_b9024af08017_23 : Clause := .duty "警务辅助人员履行职责有显著成绩或者特殊贡献的" "" "按照国家、省和市有关规定给予表彰奖励"
theorem rule_b9024af08017_23 (f : Key → Fact) :
    evaluate check_b9024af08017_23 f = .opposed ↔ Opposed check_b9024af08017_23 f :=
  opposed_iff _ _
example : probes check_b9024af08017_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第十九条（节选）　公路养护作业单位或者收费公路经营企业发现公路桥梁、隧道存在安全隐患的，应当及时报告公路管理机构。
条件义务
-/
def check_a731c7e7d414_19 : Clause := .duty "公路养护作业单位或者收费公路经营企业发现公路桥梁、隧道存在安全隐患的" "" "及时报告公路管理机构"
theorem rule_a731c7e7d414_19 (f : Key → Fact) :
    evaluate check_a731c7e7d414_19 f = .opposed ↔ Opposed check_a731c7e7d414_19 f :=
  opposed_iff _ _
example : probes check_a731c7e7d414_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第二十条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_70255d153d62_20 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_70255d153d62_20 (f : Key → Fact) :
    evaluate check_70255d153d62_20 f = .opposed ↔ Opposed check_70255d153d62_20 f :=
  opposed_iff _ _
example : probes check_70255d153d62_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第二十六条（节选）　在村道的出入口设置限高、限宽设施的，应当征求村民委员会的意见。
条件义务
-/
def check_70255d153d62_26 : Clause := .duty "在村道的出入口设置限高、限宽设施的" "" "征求村民委员会的意见"
theorem rule_70255d153d62_26 (f : Key → Fact) :
    evaluate check_70255d153d62_26 f = .opposed ↔ Opposed check_70255d153d62_26 f :=
  opposed_iff _ _
example : probes check_70255d153d62_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第三十一条（节选）　市和区、县（市）交通运输主管部门应当将农村公路技术状况检测和评定结果作为农村公路养护质量考核的重要指标，并建立相应的奖惩机制。
并列义务
-/
def check_70255d153d62_31 : Clause := .both "市和区、县（市）交通运输主管部门" "将农村公路技术状况检测和评定结果作为农村公路养护质量考核的重要指标" "建立相应的奖惩机制"
theorem rule_70255d153d62_31 (f : Key → Fact) :
    evaluate check_70255d153d62_31 f = .opposed ↔ Opposed check_70255d153d62_31 f :=
  opposed_iff _ _
example : probes check_70255d153d62_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第十一条（节选）　县（市）人民政府申报国家和省历史文化名城、街区、名镇、名村的，应当事先征求市名城保护主管部门的意见。
条件义务
-/
def check_f480ea87c881_11 : Clause := .duty "县（市）人民政府申报国家和省历史文化名城、街区、名镇、名村的" "" "事先征求市名城保护主管部门的意见"
theorem rule_f480ea87c881_11 (f : Key → Fact) :
    evaluate check_f480ea87c881_11 f = .opposed ↔ Opposed check_f480ea87c881_11 f :=
  opposed_iff _ _
example : probes check_f480ea87c881_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第四条（节选）　房屋征收部门应当监督房屋征收实施单位在委托范围内开展房屋征收与补偿工作，并对其行为后果承担法律责任。
并列义务
-/
def check_054605e2efb7_4 : Clause := .both "房屋征收部门" "监督房屋征收实施单位在委托范围内开展房屋征收与补偿工作" "对其行为后果承担法律责任"
theorem rule_054605e2efb7_4 (f : Key → Fact) :
    evaluate check_054605e2efb7_4 f = .opposed ↔ Opposed check_054605e2efb7_4 f :=
  opposed_iff _ _
example : probes check_054605e2efb7_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第二十八条（节选）　被征收人选择房屋产权调换的，作出房屋征收决定的市或者区、县（市）人民政府应当与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价。
条件义务
-/
def check_054605e2efb7_28 : Clause := .duty "被征收人选择房屋产权调换的" "作出房屋征收决定的市或者区、县（市）人民政府" "与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价"
theorem rule_054605e2efb7_28 (f : Key → Fact) :
    evaluate check_054605e2efb7_28 f = .opposed ↔ Opposed check_054605e2efb7_28 f :=
  opposed_iff _ _
example : probes check_054605e2efb7_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第十七条（节选）　集体所有土地或农用地需要储备的，应当依法办理土地征用及农用地转用审批手续。
条件义务
-/
def check_05bb26118c4f_17 : Clause := .duty "集体所有土地或农用地需要储备的" "" "依法办理土地征用及农用地转用审批手续"
theorem rule_05bb26118c4f_17 (f : Key → Fact) :
    evaluate check_05bb26118c4f_17 f = .opposed ↔ Opposed check_05bb26118c4f_17 f :=
  opposed_iff _ _
example : probes check_05bb26118c4f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第二十七条（节选）　国有土地使用权出让、转让的，应当依法进行地价评估。
条件义务
-/
def check_05bb26118c4f_27 : Clause := .duty "国有土地使用权出让、转让的" "" "依法进行地价评估"
theorem rule_05bb26118c4f_27 (f : Key → Fact) :
    evaluate check_05bb26118c4f_27 f = .opposed ↔ Opposed check_05bb26118c4f_27 f :=
  opposed_iff _ _
example : probes check_05bb26118c4f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第二十一条（节选）　涉及历史文化街区、历史建筑以及自然景观敏感区域的，应当符合相关法律法规的保护要求。
条件义务
-/
def check_6e1d1f706004_21 : Clause := .duty "涉及历史文化街区、历史建筑以及自然景观敏感区域的" "" "符合相关法律法规的保护要求"
theorem rule_6e1d1f706004_21 (f : Key → Fact) :
    evaluate check_6e1d1f706004_21 f = .opposed ↔ Opposed check_6e1d1f706004_21 f :=
  opposed_iff _ _
example : probes check_6e1d1f706004_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第二十八条（节选）　在城市、镇规划区内城镇建设用地范围内使用集体所有土地进行建设的，建设单位或者个人应当持村民委员会签署的书面同意意见向市、县（市）人民政府城乡规划主管部门申请核发建设用地规划许可证。
条件义务
-/
def check_6e1d1f706004_28 : Clause := .duty "在城市、镇规划区内城镇建设用地范围内使用集体所有土地进行建设的" "建设单位或者个人" "持村民委员会签署的书面同意意见向市、县（市）人民政府城乡规划主管部门申请核发建设用地规划许可证"
theorem rule_6e1d1f706004_28 (f : Key → Fact) :
    evaluate check_6e1d1f706004_28 f = .opposed ↔ Opposed check_6e1d1f706004_28 f :=
  opposed_iff _ _
example : probes check_6e1d1f706004_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第三十五条（节选）　涉及土地出让合同变更的，应当按规定办理相关手续。
条件义务
-/
def check_6e1d1f706004_35 : Clause := .duty "涉及土地出让合同变更的" "" "按规定办理相关手续"
theorem rule_6e1d1f706004_35 (f : Key → Fact) :
    evaluate check_6e1d1f706004_35 f = .opposed ↔ Opposed check_6e1d1f706004_35 f :=
  opposed_iff _ _
example : probes check_6e1d1f706004_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第三十八条（节选）　未取得建设工程规划核实确认书的，建设单位或者个人不得组织竣工验收。
条件禁止
-/
def check_6e1d1f706004_38 : Clause := .ban "未取得建设工程规划核实确认书的" "建设单位或者个人" "组织竣工验收"
theorem rule_6e1d1f706004_38 (f : Key → Fact) :
    evaluate check_6e1d1f706004_38 f = .opposed ↔ Opposed check_6e1d1f706004_38 f :=
  opposed_iff _ _
example : probes check_6e1d1f706004_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第四十条（节选）　用户逾期不缴纳水费的，应当按照约定支付违约金。
条件义务
-/
def check_0d59ff57251f_40 : Clause := .duty "用户逾期不缴纳水费的" "" "按照约定支付违约金"
theorem rule_0d59ff57251f_40 (f : Key → Fact) :
    evaluate check_0d59ff57251f_40 f = .opposed ↔ Opposed check_0d59ff57251f_40 f :=
  opposed_iff _ _
example : probes check_0d59ff57251f_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第三十一条（节选）　需要设置双语或者多语标识的，应当符合国家、行业标准的有关规定。
条件义务
-/
def check_b7fbb9fe4361_31 : Clause := .duty "需要设置双语或者多语标识的" "" "符合国家、行业标准的有关规定"
theorem rule_b7fbb9fe4361_31 (f : Key → Fact) :
    evaluate check_b7fbb9fe4361_31 f = .opposed ↔ Opposed check_b7fbb9fe4361_31 f :=
  opposed_iff _ _
example : probes check_b7fbb9fe4361_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第十四条（节选）　城市地下管线工程需要开挖施工的，管线建设单位应当在施工前按照规划要求组织实施建设工程坐标放线。
条件义务
-/
def check_1173fc86e5ae_14 : Clause := .duty "城市地下管线工程需要开挖施工的" "管线建设单位" "在施工前按照规划要求组织实施建设工程坐标放线"
theorem rule_1173fc86e5ae_14 (f : Key → Fact) :
    evaluate check_1173fc86e5ae_14 f = .opposed ↔ Opposed check_1173fc86e5ae_14 f :=
  opposed_iff _ _
example : probes check_1173fc86e5ae_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第十六条（节选）　未经竣工规划核实或者经竣工规划核实不符合规划条件的，管线建设单位不得组织竣工验收。
条件禁止
-/
def check_1173fc86e5ae_16 : Clause := .ban "未经竣工规划核实或者经竣工规划核实不符合规划条件的" "管线建设单位" "组织竣工验收"
theorem rule_1173fc86e5ae_16 (f : Key → Fact) :
    evaluate check_1173fc86e5ae_16 f = .opposed ↔ Opposed check_1173fc86e5ae_16 f :=
  opposed_iff _ _
example : probes check_1173fc86e5ae_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第二十六条（节选）　城市地下管线迁移或者改建的，管线产权单位应当重新组织测量。
条件义务
-/
def check_1173fc86e5ae_26 : Clause := .duty "城市地下管线迁移或者改建的" "管线产权单位" "重新组织测量"
theorem rule_1173fc86e5ae_26 (f : Key → Fact) :
    evaluate check_1173fc86e5ae_26 f = .opposed ↔ Opposed check_1173fc86e5ae_26 f :=
  opposed_iff _ _
example : probes check_1173fc86e5ae_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第三十二条（节选）　建设工程施工可能造成城市地下管线损害的，建设单位应当在施工前组织施工单位与管线产权单位制定城市地下管线保护方案。
条件义务
-/
def check_1173fc86e5ae_32 : Clause := .duty "建设工程施工可能造成城市地下管线损害的" "建设单位" "在施工前组织施工单位与管线产权单位制定城市地下管线保护方案"
theorem rule_1173fc86e5ae_32 (f : Key → Fact) :
    evaluate check_1173fc86e5ae_32 f = .opposed ↔ Opposed check_1173fc86e5ae_32 f :=
  opposed_iff _ _
example : probes check_1173fc86e5ae_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第十三条（节选）　绿化工程依法实施招标的，应当按照国家、省、市有关规定进行。
条件义务
-/
def check_1b4dd39acc1e_13 : Clause := .duty "绿化工程依法实施招标的" "" "按照国家、省、市有关规定进行"
theorem rule_1b4dd39acc1e_13 (f : Key → Fact) :
    evaluate check_1b4dd39acc1e_13 f = .opposed ↔ Opposed check_1b4dd39acc1e_13 f :=
  opposed_iff _ _
example : probes check_1b4dd39acc1e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第十七条（节选）　市城市绿化行政主管部门应当制定绿地养护技术规范，并报市人民政府批准公布后施行。
并列义务
-/
def check_1b4dd39acc1e_17 : Clause := .both "市城市绿化行政主管部门" "制定绿地养护技术规范" "报市人民政府批准公布后施行"
theorem rule_1b4dd39acc1e_17 (f : Key → Fact) :
    evaluate check_1b4dd39acc1e_17 f = .opposed ↔ Opposed check_1b4dd39acc1e_17 f :=
  opposed_iff _ _
example : probes check_1b4dd39acc1e_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第二十七条（节选）　城市绿化行政主管部门应当定期检查，并给予技术指导。
并列义务
-/
def check_1b4dd39acc1e_27 : Clause := .both "城市绿化行政主管部门" "定期检查" "给予技术指导"
theorem rule_1b4dd39acc1e_27 (f : Key → Fact) :
    evaluate check_1b4dd39acc1e_27 f = .opposed ↔ Opposed check_1b4dd39acc1e_27 f :=
  opposed_iff _ _
example : probes check_1b4dd39acc1e_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第三条（节选）　主办者直接承办大型群众性活动的，应当依法履行承办者的安全责任。
条件义务
-/
def check_0c25d030c634_3 : Clause := .duty "主办者直接承办大型群众性活动的" "" "依法履行承办者的安全责任"
theorem rule_0c25d030c634_3 (f : Key → Fact) :
    evaluate check_0c25d030c634_3 f = .opposed ↔ Opposed check_0c25d030c634_3 f :=
  opposed_iff _ _
example : probes check_0c25d030c634_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第十七条（节选）　临时设施未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_0c25d030c634_17 : Clause := .ban "临时设施未经验收或者验收不合格的" "" "投入使用"
theorem rule_0c25d030c634_17 (f : Key → Fact) :
    evaluate check_0c25d030c634_17 f = .opposed ↔ Opposed check_0c25d030c634_17 f :=
  opposed_iff _ _
example : probes check_0c25d030c634_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第十八条（节选）　场所、设施存在安全隐患尚未消除的，不得用于举办大型群众性活动。
条件禁止
-/
def check_0c25d030c634_18 : Clause := .ban "场所、设施存在安全隐患尚未消除的" "" "用于举办大型群众性活动"
theorem rule_0c25d030c634_18 (f : Key → Fact) :
    evaluate check_0c25d030c634_18 f = .opposed ↔ Opposed check_0c25d030c634_18 f :=
  opposed_iff _ _
example : probes check_0c25d030c634_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第十四条（节选）　在大运河遗产区、缓冲区内进行工程建设的，应当符合市大运河遗产保护规划要求。
条件义务
-/
def check_51c721a75d5f_14 : Clause := .duty "在大运河遗产区、缓冲区内进行工程建设的" "" "符合市大运河遗产保护规划要求"
theorem rule_51c721a75d5f_14 (f : Key → Fact) :
    evaluate check_51c721a75d5f_14 f = .opposed ↔ Opposed check_51c721a75d5f_14 f :=
  opposed_iff _ _
example : probes check_51c721a75d5f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第十六条（节选）　学前教育机构的法定代表人、名称、场所、办学形式、办学规模、经费来源等发生变更的，学前教育机构应当在变更之前到原许可、登记机关办理变更手续。
条件义务
-/
def check_6414920be96c_16 : Clause := .duty "学前教育机构的法定代表人、名称、场所、办学形式、办学规模、经费来源等发生变更的" "学前教育机构" "在变更之前到原许可、登记机关办理变更手续"
theorem rule_6414920be96c_16 (f : Key → Fact) :
    evaluate check_6414920be96c_16 f = .opposed ↔ Opposed check_6414920be96c_16 f :=
  opposed_iff _ _
example : probes check_6414920be96c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第四十三条（节选）　市和区、县（市）人民政府应当建立学前教育督导制度，并将学前教育事业发展情况列入对各区、县（市）和乡（镇）人民政府及街道办事处的工作考核。
并列义务
-/
def check_6414920be96c_43 : Clause := .both "市和区、县（市）人民政府" "建立学前教育督导制度" "将学前教育事业发展情况列入对各区、县（市）和乡（镇）人民政府及街道办事处的工作考核"
theorem rule_6414920be96c_43 (f : Key → Fact) :
    evaluate check_6414920be96c_43 f = .opposed ↔ Opposed check_6414920be96c_43 f :=
  opposed_iff _ _
example : probes check_6414920be96c_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第三十九条（节选）　生产安全事故导致人员伤亡的，生产经营单位应当先行垫付医疗救治费用。
条件义务
-/
def check_818fff0eb814_39 : Clause := .duty "生产安全事故导致人员伤亡的" "生产经营单位" "先行垫付医疗救治费用"
theorem rule_818fff0eb814_39 (f : Key → Fact) :
    evaluate check_818fff0eb814_39 f = .opposed ↔ Opposed check_818fff0eb814_39 f :=
  opposed_iff _ _
example : probes check_818fff0eb814_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第十六条（节选）　在古城墙环境控制区内进行建设的，应当符合古城墙保护规划的要求。
条件义务
-/
def check_310a62bb0129_16 : Clause := .duty "在古城墙环境控制区内进行建设的" "" "符合古城墙保护规划的要求"
theorem rule_310a62bb0129_16 (f : Key → Fact) :
    evaluate check_310a62bb0129_16 f = .opposed ↔ Opposed check_310a62bb0129_16 f :=
  opposed_iff _ _
example : probes check_310a62bb0129_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第二十六条（节选）　文物行政部门应当在接到报告后二十四小时内赶赴现场，并且通知保护管理机构。
并列义务
-/
def check_310a62bb0129_26 : Clause := .both "文物行政部门" "在接到报告后二十四小时内赶赴现场" "通知保护管理机构"
theorem rule_310a62bb0129_26 (f : Key → Fact) :
    evaluate check_310a62bb0129_26 f = .opposed ↔ Opposed check_310a62bb0129_26 f :=
  opposed_iff _ _
example : probes check_310a62bb0129_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第五条（节选）　住宅建设项目分期开发的，建设行政主管部门应当根据项目建设进度明确其配套设施的建设内容、建设期限。
条件义务
-/
def check_19a52761a995_5 : Clause := .duty "住宅建设项目分期开发的" "建设行政主管部门" "根据项目建设进度明确其配套设施的建设内容、建设期限"
theorem rule_19a52761a995_5 (f : Key → Fact) :
    evaluate check_19a52761a995_5 f = .opposed ↔ Opposed check_19a52761a995_5 f :=
  opposed_iff _ _
example : probes check_19a52761a995_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第十五条（节选）　开发建设单位按照配套设施建设合同约定完成配套设施建设义务的，应当向建设行政主管部门报告。
条件义务
-/
def check_19a52761a995_15 : Clause := .duty "开发建设单位按照配套设施建设合同约定完成配套设施建设义务的" "" "向建设行政主管部门报告"
theorem rule_19a52761a995_15 (f : Key → Fact) :
    evaluate check_19a52761a995_15 f = .opposed ↔ Opposed check_19a52761a995_15 f :=
  opposed_iff _ _
example : probes check_19a52761a995_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第二十六条（节选）　申请新举办医养结合机构的，应当按照规定向卫生健康、民政或者市场监督管理部门提交申请。
条件义务
-/
def check_c8036594617d_26 : Clause := .duty "申请新举办医养结合机构的" "" "按照规定向卫生健康、民政或者市场监督管理部门提交申请"
theorem rule_c8036594617d_26 (f : Key → Fact) :
    evaluate check_c8036594617d_26 f = .opposed ↔ Opposed check_c8036594617d_26 f :=
  opposed_iff _ _
example : probes check_c8036594617d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第三十四条（节选）　由此给特许经营者造成直接损失的，应当依法给予合理补偿。
条件义务
-/
def check_e7856c8760e3_34 : Clause := .duty "由此给特许经营者造成直接损失的" "" "依法给予合理补偿"
theorem rule_e7856c8760e3_34 (f : Key → Fact) :
    evaluate check_e7856c8760e3_34 f = .opposed ↔ Opposed check_e7856c8760e3_34 f :=
  opposed_iff _ _
example : probes check_e7856c8760e3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第三十九条（节选）　特许经营者要求举行听证的，应当组织听证。
条件义务
-/
def check_e7856c8760e3_39 : Clause := .duty "特许经营者要求举行听证的" "" "组织听证"
theorem rule_e7856c8760e3_39 (f : Key → Fact) :
    evaluate check_e7856c8760e3_39 f = .opposed ↔ Opposed check_e7856c8760e3_39 f :=
  opposed_iff _ _
example : probes check_e7856c8760e3_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第六条（节选）　确需封闭城市道路、桥涵进行养护维修的，应当由市政设施主管部门会同公安机关交通管理部门或者交通运输主管部门联合向社会发布封路、封桥、封航信息。
条件义务
-/
def check_8afb9d0ad596_6 : Clause := .duty "确需封闭城市道路、桥涵进行养护维修的" "" "由市政设施主管部门会同公安机关交通管理部门或者交通运输主管部门联合向社会发布封路、封桥、封航信息"
theorem rule_8afb9d0ad596_6 (f : Key → Fact) :
    evaluate check_8afb9d0ad596_6 f = .opposed ↔ Opposed check_8afb9d0ad596_6 f :=
  opposed_iff _ _
example : probes check_8afb9d0ad596_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第十六条（节选）　地下管线发生爆裂、渗漏等情况损坏道路或者可能损坏道路的，产权单位应当及时修复。
条件义务
-/
def check_8afb9d0ad596_16 : Clause := .duty "地下管线发生爆裂、渗漏等情况损坏道路或者可能损坏道路的" "产权单位" "及时修复"
theorem rule_8afb9d0ad596_16 (f : Key → Fact) :
    evaluate check_8afb9d0ad596_16 f = .opposed ↔ Opposed check_8afb9d0ad596_16 f :=
  opposed_iff _ _
example : probes check_8afb9d0ad596_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第十九条（节选）　需要临时占用、挖掘城市道路的，应当经市政设施主管部门和公安机关交通管理部门批准。
条件义务
-/
def check_8afb9d0ad596_19 : Clause := .duty "需要临时占用、挖掘城市道路的" "" "经市政设施主管部门和公安机关交通管理部门批准"
theorem rule_8afb9d0ad596_19 (f : Key → Fact) :
    evaluate check_8afb9d0ad596_19 f = .opposed ↔ Opposed check_8afb9d0ad596_19 f :=
  opposed_iff _ _
example : probes check_8afb9d0ad596_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第二十三条（节选）　因特殊情况需要挖掘的，应当按照有关规定经市或者区人民政府批准。
条件义务
-/
def check_8afb9d0ad596_23 : Clause := .duty "因特殊情况需要挖掘的" "" "按照有关规定经市或者区人民政府批准"
theorem rule_8afb9d0ad596_23 (f : Key → Fact) :
    evaluate check_8afb9d0ad596_23 f = .opposed ↔ Opposed check_8afb9d0ad596_23 f :=
  opposed_iff _ _
example : probes check_8afb9d0ad596_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第二十四条（节选）　履带车、铁轮车或者超重、超高、超长车辆需要通过城市道路的，应当经市政设施主管部门批准。
条件义务
-/
def check_8afb9d0ad596_24 : Clause := .duty "履带车、铁轮车或者超重、超高、超长车辆需要通过城市道路的" "" "经市政设施主管部门批准"
theorem rule_8afb9d0ad596_24 (f : Key → Fact) :
    evaluate check_8afb9d0ad596_24 f = .opposed ↔ Opposed check_8afb9d0ad596_24 f :=
  opposed_iff _ _
example : probes check_8afb9d0ad596_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第三十二条（节选）　需要依附桥涵设置各种设施的，应当经市政设施主管部门批准。
条件义务
-/
def check_8afb9d0ad596_32 : Clause := .duty "需要依附桥涵设置各种设施的" "" "经市政设施主管部门批准"
theorem rule_8afb9d0ad596_32 (f : Key → Fact) :
    evaluate check_8afb9d0ad596_32 f = .opposed ↔ Opposed check_8afb9d0ad596_32 f :=
  opposed_iff _ _
example : probes check_8afb9d0ad596_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第三十三条（节选）　需要临时占用桥涵设施及其净空施工作业、堆放物品、停放车辆和停泊船只的，应当经市政设施主管部门审查批准。
条件义务
-/
def check_8afb9d0ad596_33 : Clause := .duty "需要临时占用桥涵设施及其净空施工作业、堆放物品、停放车辆和停泊船只的" "" "经市政设施主管部门审查批准"
theorem rule_8afb9d0ad596_33 (f : Key → Fact) :
    evaluate check_8afb9d0ad596_33 f = .opposed ↔ Opposed check_8afb9d0ad596_33 f :=
  opposed_iff _ _
example : probes check_8afb9d0ad596_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第三十八条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向城镇排水设施排放污水的，应当向市政设施主管部门申请领取污水排入排水管网许可证。
条件义务
-/
def check_8afb9d0ad596_38 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向城镇排水设施排放污水的" "" "向市政设施主管部门申请领取污水排入排水管网许可证"
theorem rule_8afb9d0ad596_38 (f : Key → Fact) :
    evaluate check_8afb9d0ad596_38 f = .opposed ↔ Opposed check_8afb9d0ad596_38 f :=
  opposed_iff _ _
example : probes check_8afb9d0ad596_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第六条（节选）　确需跨区、县（市）处置的，市环境卫生主管部门应当加强统筹协调。
条件义务
-/
def check_e93747391600_6 : Clause := .duty "确需跨区、县（市）处置的" "市环境卫生主管部门" "加强统筹协调"
theorem rule_e93747391600_6 (f : Key → Fact) :
    evaluate check_e93747391600_6 f = .opposed ↔ Opposed check_e93747391600_6 f :=
  opposed_iff _ _
example : probes check_e93747391600_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第二十三条（节选）　处置装修垃圾的，应当委托取得处置核准的建筑垃圾运输单位清运。
条件义务
-/
def check_e93747391600_23 : Clause := .duty "处置装修垃圾的" "" "委托取得处置核准的建筑垃圾运输单位清运"
theorem rule_e93747391600_23 (f : Key → Fact) :
    evaluate check_e93747391600_23 f = .opposed ↔ Opposed check_e93747391600_23 f :=
  opposed_iff _ _
example : probes check_e93747391600_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第二十九条（节选）　原核准部门应当在核实后注销建筑垃圾处置核准，并予以公示。
并列义务
-/
def check_e93747391600_29 : Clause := .both "原核准部门" "在核实后注销建筑垃圾处置核准" "予以公示"
theorem rule_e93747391600_29 (f : Key → Fact) :
    evaluate check_e93747391600_29 f = .opposed ↔ Opposed check_e93747391600_29 f :=
  opposed_iff _ _
example : probes check_e93747391600_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第三十五条（节选）　市和区、县（市）人民政府应当组织环境卫生、公安、交通运输、生态环境、综合行政执法等部门建立健全建筑垃圾处理联合执法机制，并加强与长三角区域相关城市的信息互通和执法联动。
并列义务
-/
def check_e93747391600_35 : Clause := .both "市和区、县（市）人民政府" "组织环境卫生、公安、交通运输、生态环境、综合行政执法等部门建立健全建筑垃圾处理联合执法机制" "加强与长三角区域相关城市的信息互通和执法联动"
theorem rule_e93747391600_35 (f : Key → Fact) :
    evaluate check_e93747391600_35 f = .opposed ↔ Opposed check_e93747391600_35 f :=
  opposed_iff _ _
example : probes check_e93747391600_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第六条（节选）　建设行政主管部门应当受理检举和投诉，并依法及时作出处理。
并列义务
-/
def check_9068ab1e158f_6 : Clause := .both "建设行政主管部门" "受理检举和投诉" "依法及时作出处理"
theorem rule_9068ab1e158f_6 (f : Key → Fact) :
    evaluate check_9068ab1e158f_6 f = .opposed ↔ Opposed check_9068ab1e158f_6 f :=
  opposed_iff _ _
example : probes check_9068ab1e158f_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第十六条（节选）　施工单位变更施工现场专职安全生产管理人员应当告知建设单位和监理单位，并到建设工程安全监督机构办理变更手续。
并列义务
-/
def check_9068ab1e158f_16 : Clause := .both "施工单位变更施工现场专职安全生产管理人员" "告知建设单位和监理单位" "到建设工程安全监督机构办理变更手续"
theorem rule_9068ab1e158f_16 (f : Key → Fact) :
    evaluate check_9068ab1e158f_16 f = .opposed ↔ Opposed check_9068ab1e158f_16 f :=
  opposed_iff _ _
example : probes check_9068ab1e158f_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第十九条（节选）　建设工程施工可能对相邻建筑物、构筑物和地下管线等设施造成损害的，施工单位应当采取专项防护措施并指派专人监护。
条件义务
-/
def check_9068ab1e158f_19 : Clause := .duty "建设工程施工可能对相邻建筑物、构筑物和地下管线等设施造成损害的" "施工单位" "采取专项防护措施并指派专人监护"
theorem rule_9068ab1e158f_19 (f : Key → Fact) :
    evaluate check_9068ab1e158f_19 f = .opposed ↔ Opposed check_9068ab1e158f_19 f :=
  opposed_iff _ _
example : probes check_9068ab1e158f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第二十五条（节选）　检测评估不合格的，不得使用。
条件禁止
-/
def check_9068ab1e158f_25 : Clause := .ban "检测评估不合格的" "" "使用"
theorem rule_9068ab1e158f_25 (f : Key → Fact) :
    evaluate check_9068ab1e158f_25 f = .opposed ↔ Opposed check_9068ab1e158f_25 f :=
  opposed_iff _ _
example : probes check_9068ab1e158f_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第三十四条（节选）　检测单位应当按照工程建设标准和国家有关规定进行检测，并对检测报告的真实性和准确性负责。
并列义务
-/
def check_9068ab1e158f_34 : Clause := .both "检测单位" "按照工程建设标准和国家有关规定进行检测" "对检测报告的真实性和准确性负责"
theorem rule_9068ab1e158f_34 (f : Key → Fact) :
    evaluate check_9068ab1e158f_34 f = .opposed ↔ Opposed check_9068ab1e158f_34 f :=
  opposed_iff _ _
example : probes check_9068ab1e158f_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第十条（节选）　确需停止使用的，建筑物所有人或者使用人应当及时向公安机关消防机构或者公安派出所报告。
条件义务
-/
def check_6c3ca6275f7b_10 : Clause := .duty "确需停止使用的" "建筑物所有人或者使用人" "及时向公安机关消防机构或者公安派出所报告"
theorem rule_6c3ca6275f7b_10 (f : Key → Fact) :
    evaluate check_6c3ca6275f7b_10 f = .opposed ↔ Opposed check_6c3ca6275f7b_10 f :=
  opposed_iff _ _
example : probes check_6c3ca6275f7b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第十四条（节选）　补偿前市国土资源管理部门应当会同有关部门组织补偿人对需拆除房屋作勘察记录，并向公证机关办理证据保全手续。
并列义务
-/
def check_ba0a3112b7a6_14 : Clause := .both "补偿前市国土资源管理部门" "会同有关部门组织补偿人对需拆除房屋作勘察记录" "向公证机关办理证据保全手续"
theorem rule_ba0a3112b7a6_14 (f : Key → Fact) :
    evaluate check_ba0a3112b7a6_14 f = .opposed ↔ Opposed check_ba0a3112b7a6_14 f :=
  opposed_iff _ _
example : probes check_ba0a3112b7a6_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第十八条（节选）　被补偿人在同一实施范围内有多处住房的，应当合并计算其原住宅用房面积。
条件义务
-/
def check_ba0a3112b7a6_18 : Clause := .duty "被补偿人在同一实施范围内有多处住房的" "" "合并计算其原住宅用房面积"
theorem rule_ba0a3112b7a6_18 (f : Key → Fact) :
    evaluate check_ba0a3112b7a6_18 f = .opposed ↔ Opposed check_ba0a3112b7a6_18 f :=
  opposed_iff _ _
example : probes check_ba0a3112b7a6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第四条（节选）　慈善组织有业务主管单位的，业务主管单位应当对慈善组织进行指导、监督。
条件义务
-/
def check_c8125479719f_4 : Clause := .duty "慈善组织有业务主管单位的" "业务主管单位" "对慈善组织进行指导、监督"
theorem rule_c8125479719f_4 (f : Key → Fact) :
    evaluate check_c8125479719f_4 f = .opposed ↔ Opposed check_c8125479719f_4 f :=
  opposed_iff _ _
example : probes check_c8125479719f_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第十三条（节选）　设置其他户外广告设施和招牌、指示牌的，应当报市容环卫主管部门备案。
条件义务
-/
def check_614877fca674_13 : Clause := .duty "设置其他户外广告设施和招牌、指示牌的" "" "报市容环卫主管部门备案"
theorem rule_614877fca674_13 (f : Key → Fact) :
    evaluate check_614877fca674_13 f = .opposed ↔ Opposed check_614877fca674_13 f :=
  opposed_iff _ _
example : probes check_614877fca674_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第十四条（节选）　转让危险房屋或者以危险房屋设定抵押的，房屋使用安全责任人、房地产经纪机构应当依法如实告知危险房屋情况。
条件义务
-/
def check_f55caa1537d5_14 : Clause := .duty "转让危险房屋或者以危险房屋设定抵押的" "房屋使用安全责任人、房地产经纪机构" "依法如实告知危险房屋情况"
theorem rule_f55caa1537d5_14 (f : Key → Fact) :
    evaluate check_f55caa1537d5_14 f = .opposed ↔ Opposed check_f55caa1537d5_14 f :=
  opposed_iff _ _
example : probes check_f55caa1537d5_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第十九条（节选）　工程建设活动可能对周边房屋使用安全造成影响的，市城乡建设主管部门和区、县（市）住房城乡建设主管部门应当督促建设单位、施工单位采取有效措施保障周边房屋使用安全。
条件义务
-/
def check_f55caa1537d5_19 : Clause := .duty "工程建设活动可能对周边房屋使用安全造成影响的" "市城乡建设主管部门和区、县（市）住房城乡建设主管部门" "督促建设单位、施工单位采取有效措施保障周边房屋使用安全"
theorem rule_f55caa1537d5_19 (f : Key → Fact) :
    evaluate check_f55caa1537d5_19 f = .opposed ↔ Opposed check_f55caa1537d5_19 f :=
  opposed_iff _ _
example : probes check_f55caa1537d5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第二十二条（节选）　房屋使用安全责任人依照《浙江省房屋使用安全管理条例》规定委托房屋安全鉴定机构进行房屋安全鉴定的，应当与房屋安全鉴定机构签订房屋安全鉴定委托书或者合同。
条件义务
-/
def check_f55caa1537d5_22 : Clause := .duty "房屋使用安全责任人依照《浙江省房屋使用安全管理条例》规定委托房屋安全鉴定机构进行房屋安全鉴定的" "" "与房屋安全鉴定机构签订房屋安全鉴定委托书或者合同"
theorem rule_f55caa1537d5_22 (f : Key → Fact) :
    evaluate check_f55caa1537d5_22 f = .opposed ↔ Opposed check_f55caa1537d5_22 f :=
  opposed_iff _ _
example : probes check_f55caa1537d5_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第二十五条（节选）　成片房屋的外墙面存在危及公共安全隐患的，区、县（市）住房城乡建设主管部门应当及时向本级人民政府报告。
条件义务
-/
def check_f55caa1537d5_25 : Clause := .duty "成片房屋的外墙面存在危及公共安全隐患的" "区、县（市）住房城乡建设主管部门" "及时向本级人民政府报告"
theorem rule_f55caa1537d5_25 (f : Key → Fact) :
    evaluate check_f55caa1537d5_25 f = .opposed ↔ Opposed check_f55caa1537d5_25 f :=
  opposed_iff _ _
example : probes check_f55caa1537d5_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第二十七条（节选）　政府依法对成片危险房屋实施改造的，房屋使用安全责任人应当予以配合。
条件义务
-/
def check_f55caa1537d5_27 : Clause := .duty "政府依法对成片危险房屋实施改造的" "房屋使用安全责任人" "予以配合"
theorem rule_f55caa1537d5_27 (f : Key → Fact) :
    evaluate check_f55caa1537d5_27 f = .opposed ↔ Opposed check_f55caa1537d5_27 f :=
  opposed_iff _ _
example : probes check_f55caa1537d5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第二十八条（节选）　危险房屋危及相邻建筑和影响他人安全的，房屋使用安全责任人应当采取消减可能落物、架设临时支撑、对周边进行相应防护等必要安全措施。
条件义务
-/
def check_f55caa1537d5_28 : Clause := .duty "危险房屋危及相邻建筑和影响他人安全的" "房屋使用安全责任人" "采取消减可能落物、架设临时支撑、对周边进行相应防护等必要安全措施"
theorem rule_f55caa1537d5_28 (f : Key → Fact) :
    evaluate check_f55caa1537d5_28 f = .opposed ↔ Opposed check_f55caa1537d5_28 f :=
  opposed_iff _ _
example : probes check_f55caa1537d5_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第三十五条（节选）　区、县（市）住房城乡建设主管部门、其他相关部门和乡镇人民政府、街道办事处在排查和日常管理中发现存在安全隐患的房屋可能属于违法建筑的，应当书面告知违法建筑处置部门。
条件义务
-/
def check_f55caa1537d5_35 : Clause := .duty "区、县（市）住房城乡建设主管部门、其他相关部门和乡镇人民政府、街道办事处在排查和日常管理中发现存在安全隐患的房屋可能属于违法建筑的" "" "书面告知违法建筑处置部门"
theorem rule_f55caa1537d5_35 (f : Key → Fact) :
    evaluate check_f55caa1537d5_35 f = .opposed ↔ Opposed check_f55caa1537d5_35 f :=
  opposed_iff _ _
example : probes check_f55caa1537d5_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第二十六条（节选）　变更建设地点或者对建设规模、建设内容等作较大变更的，项目单位应当按照规定程序报原审批机关批准。
条件义务
-/
def check_97a4c46834ed_26 : Clause := .duty "变更建设地点或者对建设规模、建设内容等作较大变更的" "项目单位" "按照规定程序报原审批机关批准"
theorem rule_97a4c46834ed_26 (f : Key → Fact) :
    evaluate check_97a4c46834ed_26 f = .opposed ↔ Opposed check_97a4c46834ed_26 f :=
  opposed_iff _ _
example : probes check_97a4c46834ed_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第三十六条（节选）　获得市和区、县（市）道德模范等荣誉称号的，应当记入个人人事档案。
条件义务
-/
def check_6f77528500ac_36 : Clause := .duty "获得市和区、县（市）道德模范等荣誉称号的" "" "记入个人人事档案"
theorem rule_6f77528500ac_36 (f : Key → Fact) :
    evaluate check_6f77528500ac_36 f = .opposed ↔ Opposed check_6f77528500ac_36 f :=
  opposed_iff _ _
example : probes check_6f77528500ac_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第十四条（节选）　凡符合国家规定收藏标准的，必须提供给指定的文物收藏单位征购。
条件义务
-/
def check_a32a112b6f94_14 : Clause := .duty "凡符合国家规定收藏标准的" "" "提供给指定的文物收藏单位征购"
theorem rule_a32a112b6f94_14 (f : Key → Fact) :
    evaluate check_a32a112b6f94_14 f = .opposed ↔ Opposed check_a32a112b6f94_14 f :=
  opposed_iff _ _
example : probes check_a32a112b6f94_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第四十二条（节选）　涉水旅游项目属于高危险性体育项目的，应当依法经体育主管部门批准。
条件义务
-/
def check_03816d55ea45_42 : Clause := .duty "涉水旅游项目属于高危险性体育项目的" "" "依法经体育主管部门批准"
theorem rule_03816d55ea45_42 (f : Key → Fact) :
    evaluate check_03816d55ea45_42 f = .opposed ↔ Opposed check_03816d55ea45_42 f :=
  opposed_iff _ _
example : probes check_03816d55ea45_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第十二条（节选）　确需调整的，应当按照原审批程序报批。
条件义务
-/
def check_f7d7a0ce10e0_12 : Clause := .duty "确需调整的" "" "按照原审批程序报批"
theorem rule_f7d7a0ce10e0_12 (f : Key → Fact) :
    evaluate check_f7d7a0ce10e0_12 f = .opposed ↔ Opposed check_f7d7a0ce10e0_12 f :=
  opposed_iff _ _
example : probes check_f7d7a0ce10e0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第八条（节选）　车路协同基础设施建设纳入新建、改建、扩建道路建设工程的，应当与道路主体工程同时设计、同时施工、同步验收、同时投入使用。
条件义务
-/
def check_c16ee67cd9bd_8 : Clause := .duty "车路协同基础设施建设纳入新建、改建、扩建道路建设工程的" "" "与道路主体工程同时设计、同时施工、同步验收、同时投入使用"
theorem rule_c16ee67cd9bd_8 (f : Key → Fact) :
    evaluate check_c16ee67cd9bd_8 f = .opposed ↔ Opposed check_c16ee67cd9bd_8 f :=
  opposed_iff _ _
example : probes check_c16ee67cd9bd_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第二十条（节选）　予以确认的，市经济和信息化主管部门应当及时告知道路测试、创新应用区域所在地的区、县（市）人民政府。
条件义务
-/
def check_c16ee67cd9bd_20 : Clause := .duty "予以确认的" "市经济和信息化主管部门" "及时告知道路测试、创新应用区域所在地的区、县（市）人民政府"
theorem rule_c16ee67cd9bd_20 (f : Key → Fact) :
    evaluate check_c16ee67cd9bd_20 f = .opposed ↔ Opposed check_c16ee67cd9bd_20 f :=
  opposed_iff _ _
example : probes check_c16ee67cd9bd_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第十二条（节选）　培训机构应当建立学时预约制度，并向社会公布联系电话和预约方式。
并列义务
-/
def check_fd259e612740_12 : Clause := .both "培训机构" "建立学时预约制度" "向社会公布联系电话和预约方式"
theorem rule_fd259e612740_12 (f : Key → Fact) :
    evaluate check_fd259e612740_12 f = .opposed ↔ Opposed check_fd259e612740_12 f :=
  opposed_iff _ _
example : probes check_fd259e612740_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第二十八条（节选）　执法人员应当如实记录检查情况和处理结果，并按照规定归档。
并列义务
-/
def check_fd259e612740_28 : Clause := .both "执法人员" "如实记录检查情况和处理结果" "按照规定归档"
theorem rule_fd259e612740_28 (f : Key → Fact) :
    evaluate check_fd259e612740_28 f = .opposed ↔ Opposed check_fd259e612740_28 f :=
  opposed_iff _ _
example : probes check_fd259e612740_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第十二条（节选）　未经档案验收或验收不合格的，应当责令其限期补办验收手续或限期改正。
条件义务
-/
def check_36b6f5904303_12 : Clause := .duty "未经档案验收或验收不合格的" "" "责令其限期补办验收手续或限期改正"
theorem rule_36b6f5904303_12 (f : Key → Fact) :
    evaluate check_36b6f5904303_12 f = .opposed ↔ Opposed check_36b6f5904303_12 f :=
  opposed_iff _ _
example : probes check_36b6f5904303_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第八条（节选）　市、区、县（市）人民政府应当组织开展既有民用建筑的建设年代、结构形式、用能系统、能耗指标和寿命周期等调查统计，并将统计信息纳入国家、省、市建筑节能信息管理系统。
并列义务
-/
def check_847d4b1e5572_8 : Clause := .both "市、区、县（市）人民政府" "组织开展既有民用建筑的建设年代、结构形式、用能系统、能耗指标和寿命周期等调查统计" "将统计信息纳入国家、省、市建筑节能信息管理系统"
theorem rule_847d4b1e5572_8 (f : Key → Fact) :
    evaluate check_847d4b1e5572_8 f = .opposed ↔ Opposed check_847d4b1e5572_8 f :=
  opposed_iff _ _
example : probes check_847d4b1e5572_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第二十六条（节选）　市、区、县（市）人民政府机关事务管理机构应当会同财政、建设、住房保障等行政主管部门制定本级公共机构既有建筑节能改造计划，并组织实施。
并列义务
-/
def check_847d4b1e5572_26 : Clause := .both "市、区、县（市）人民政府机关事务管理机构" "会同财政、建设、住房保障等行政主管部门制定本级公共机构既有建筑节能改造计划" "组织实施"
theorem rule_847d4b1e5572_26 (f : Key → Fact) :
    evaluate check_847d4b1e5572_26 f = .opposed ↔ Opposed check_847d4b1e5572_26 f :=
  opposed_iff _ _
example : probes check_847d4b1e5572_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第三十二条（节选）　发现建筑节能设施被损坏达不到节能标准的，应当及时予以修复或者更换。
条件义务
-/
def check_847d4b1e5572_32 : Clause := .duty "发现建筑节能设施被损坏达不到节能标准的" "" "及时予以修复或者更换"
theorem rule_847d4b1e5572_32 (f : Key → Fact) :
    evaluate check_847d4b1e5572_32 f = .opposed ↔ Opposed check_847d4b1e5572_32 f :=
  opposed_iff _ _
example : probes check_847d4b1e5572_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第二十条（节选）　河湖管理范围内建设项目需要同步建设等效替代工程或者功能补救工程的，水行政主管部门应当在主体工程完工（交工）验收时同步验收等效替代工程或者功能补救工程。
条件义务
-/
def check_71edcb100373_20 : Clause := .duty "河湖管理范围内建设项目需要同步建设等效替代工程或者功能补救工程的" "水行政主管部门" "在主体工程完工（交工）验收时同步验收等效替代工程或者功能补救工程"
theorem rule_71edcb100373_20 (f : Key → Fact) :
    evaluate check_71edcb100373_20 f = .opposed ↔ Opposed check_71edcb100373_20 f :=
  opposed_iff _ _
example : probes check_71edcb100373_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第三十二条（节选）　同一案件的双方当事人均为受援人的，法律援助机构应当指派不同的法律服务机构承办。
条件义务
-/
def check_d8f27f9cc890_32 : Clause := .duty "同一案件的双方当事人均为受援人的" "法律援助机构" "指派不同的法律服务机构承办"
theorem rule_d8f27f9cc890_32 (f : Key → Fact) :
    evaluate check_d8f27f9cc890_32 f = .opposed ↔ Opposed check_d8f27f9cc890_32 f :=
  opposed_iff _ _
example : probes check_d8f27f9cc890_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第三十三条（节选）　犯罪嫌疑人、被告人未另行委托辩护人的，公安机关、人民检察院、人民法院应当及时通知法律援助机构另行指派律师为其提供辩护。
条件义务
-/
def check_d8f27f9cc890_33 : Clause := .duty "犯罪嫌疑人、被告人未另行委托辩护人的" "公安机关、人民检察院、人民法院" "及时通知法律援助机构另行指派律师为其提供辩护"
theorem rule_d8f27f9cc890_33 (f : Key → Fact) :
    evaluate check_d8f27f9cc890_33 f = .opposed ↔ Opposed check_d8f27f9cc890_33 f :=
  opposed_iff _ _
example : probes check_d8f27f9cc890_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第十一条（节选）　流动人口居住地址、服务处所等发生变更的，应当按照规定办理变更登记。
条件义务
-/
def check_d2bfdacd0b66_11 : Clause := .duty "流动人口居住地址、服务处所等发生变更的" "" "按照规定办理变更登记"
theorem rule_d2bfdacd0b66_11 (f : Key → Fact) :
    evaluate check_d2bfdacd0b66_11 f = .opposed ↔ Opposed check_d2bfdacd0b66_11 f :=
  opposed_iff _ _
example : probes check_d2bfdacd0b66_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第三十二条（节选）　市人民政府、淳安县人民政府应当根据职责将淳安特别生态功能区保护与发展所需经费列入市、县年度财政预算，并加大对城乡融合、生态环境保护、产业培育、公共服务和社会保障等政策资金的统筹力度。
并列义务
-/
def check_a1529ebaba4b_32 : Clause := .both "市人民政府、淳安县人民政府" "根据职责将淳安特别生态功能区保护与发展所需经费列入市、县年度财政预算" "加大对城乡融合、生态环境保护、产业培育、公共服务和社会保障等政策资金的统筹力度"
theorem rule_a1529ebaba4b_32 (f : Key → Fact) :
    evaluate check_a1529ebaba4b_32 f = .opposed ↔ Opposed check_a1529ebaba4b_32 f :=
  opposed_iff _ _
example : probes check_a1529ebaba4b_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第十九条（节选）　在湿地范围内依法新建、改建建筑物、构筑物的，应当符合有关规划要求。
条件义务
-/
def check_c2bb5514f5c1_19 : Clause := .duty "在湿地范围内依法新建、改建建筑物、构筑物的" "" "符合有关规划要求"
theorem rule_c2bb5514f5c1_19 (f : Key → Fact) :
    evaluate check_c2bb5514f5c1_19 f = .opposed ↔ Opposed check_c2bb5514f5c1_19 f :=
  opposed_iff _ _
example : probes check_c2bb5514f5c1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第七条（节选）　各级人民政府应当受理举报，并为举报者保密。
并列义务
-/
def check_e7f66d2f8b24_7 : Clause := .both "各级人民政府" "受理举报" "为举报者保密"
theorem rule_e7f66d2f8b24_7 (f : Key → Fact) :
    evaluate check_e7f66d2f8b24_7 f = .opposed ↔ Opposed check_e7f66d2f8b24_7 f :=
  opposed_iff _ _
example : probes check_e7f66d2f8b24_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第二十二条（节选）　物业管理委员会应当拟定管理规约草案和业主大会议事规则草案、制定业主委员会成员候选人产生办法和业主委员会选举办法、确定业主委员会成员候选人名单，并在首次业主大会会议召开十五日前向全体业主公示。
并列义务
-/
def check_2b7f3803d975_22 : Clause := .both "物业管理委员会" "拟定管理规约草案和业主大会议事规则草案、制定业主委员会成员候选人产生办法和业主委员会选举办法、确定业主委员会成员候选人名单" "在首次业主大会会议召开十五日前向全体业主公示"
theorem rule_2b7f3803d975_22 (f : Key → Fact) :
    evaluate check_2b7f3803d975_22 f = .opposed ↔ Opposed check_2b7f3803d975_22 f :=
  opposed_iff _ _
example : probes check_2b7f3803d975_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第五十四条（节选）　业主对分摊情况提出异议的，物业服务人应当及时答复。
条件义务
-/
def check_2b7f3803d975_54 : Clause := .duty "业主对分摊情况提出异议的" "物业服务人" "及时答复"
theorem rule_2b7f3803d975_54 (f : Key → Fact) :
    evaluate check_2b7f3803d975_54 f = .opposed ↔ Opposed check_2b7f3803d975_54 f :=
  opposed_iff _ _
example : probes check_2b7f3803d975_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第五十九条（节选）　物业服务人接受专业单位委托代收费用的，不得向业主收取手续费、周转金、保证金等费用。
条件禁止
-/
def check_2b7f3803d975_59 : Clause := .ban "物业服务人接受专业单位委托代收费用的" "" "向业主收取手续费、周转金、保证金等费用"
theorem rule_2b7f3803d975_59 (f : Key → Fact) :
    evaluate check_2b7f3803d975_59 f = .opposed ↔ Opposed check_2b7f3803d975_59 f :=
  opposed_iff _ _
example : probes check_2b7f3803d975_59 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第六十条（节选）　业主委员会应当定期委托专业机构对共有收入的收支情况进行审计，并将审计结果向全体业主公布。
并列义务
-/
def check_2b7f3803d975_60 : Clause := .both "业主委员会" "定期委托专业机构对共有收入的收支情况进行审计" "将审计结果向全体业主公布"
theorem rule_2b7f3803d975_60 (f : Key → Fact) :
    evaluate check_2b7f3803d975_60 f = .opposed ↔ Opposed check_2b7f3803d975_60 f :=
  opposed_iff _ _
example : probes check_2b7f3803d975_60 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第六十五条（节选）　专业单位委托物业服务人负责专业设施设备日常维修养护的，应当明确维修养护的主要事项和费用支付的标准与方式。
条件义务
-/
def check_2b7f3803d975_65 : Clause := .duty "专业单位委托物业服务人负责专业设施设备日常维修养护的" "" "明确维修养护的主要事项和费用支付的标准与方式"
theorem rule_2b7f3803d975_65 (f : Key → Fact) :
    evaluate check_2b7f3803d975_65 f = .opposed ↔ Opposed check_2b7f3803d975_65 f :=
  opposed_iff _ _
example : probes check_2b7f3803d975_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第十条（节选）　市和区、县（市）人民政府应当合理划定建筑物与交通干线的防噪声距离，并提出相应的规划设计要求。
并列义务
-/
def check_3c3f403e91cb_10 : Clause := .both "市和区、县（市）人民政府" "合理划定建筑物与交通干线的防噪声距离" "提出相应的规划设计要求"
theorem rule_3c3f403e91cb_10 (f : Key → Fact) :
    evaluate check_3c3f403e91cb_10 f = .opposed ↔ Opposed check_3c3f403e91cb_10 f :=
  opposed_iff _ _
example : probes check_3c3f403e91cb_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第十四条（节选）　在已有的交通干线两侧新建住宅的，建设单位应当在主体工程建设的同时采取减轻或者避免交通噪声影响的措施。
条件义务
-/
def check_3c3f403e91cb_14 : Clause := .duty "在已有的交通干线两侧新建住宅的" "建设单位" "在主体工程建设的同时采取减轻或者避免交通噪声影响的措施"
theorem rule_3c3f403e91cb_14 (f : Key → Fact) :
    evaluate check_3c3f403e91cb_14 f = .opposed ↔ Opposed check_3c3f403e91cb_14 f :=
  opposed_iff _ _
example : probes check_3c3f403e91cb_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第二十条（节选）　向周围生活环境排放工业噪声和建筑施工噪声的，应当符合国家工业企业厂界噪声排放标准和建筑施工噪声排放标准。
条件义务
-/
def check_3c3f403e91cb_20 : Clause := .duty "向周围生活环境排放工业噪声和建筑施工噪声的" "" "符合国家工业企业厂界噪声排放标准和建筑施工噪声排放标准"
theorem rule_3c3f403e91cb_20 (f : Key → Fact) :
    evaluate check_3c3f403e91cb_20 f = .opposed ↔ Opposed check_3c3f403e91cb_20 f :=
  opposed_iff _ _
example : probes check_3c3f403e91cb_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第二十九条（节选）　业主或者使用人装修房屋的，应当至少提前三日告知物业服务人。
条件义务
-/
def check_3c3f403e91cb_29 : Clause := .duty "业主或者使用人装修房屋的" "" "至少提前三日告知物业服务人"
theorem rule_3c3f403e91cb_29 (f : Key → Fact) :
    evaluate check_3c3f403e91cb_29 f = .opposed ↔ Opposed check_3c3f403e91cb_29 f :=
  opposed_iff _ _
example : probes check_3c3f403e91cb_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第二十三条（节选）　餐饮经营者应当提示、指导消费者理性、适量点餐，并在明显位置设置提示牌。
并列义务
-/
def check_29d522835563_23 : Clause := .both "餐饮经营者" "提示、指导消费者理性、适量点餐" "在明显位置设置提示牌"
theorem rule_29d522835563_23 (f : Key → Fact) :
    evaluate check_29d522835563_23 f = .opposed ↔ Opposed check_29d522835563_23 f :=
  opposed_iff _ _
example : probes check_29d522835563_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第四十一条（节选）　生活垃圾收集、运输单位应当根据区域生活垃圾的产生量确定收集频率、运输线路，并报市容环卫主管部门备案。
并列义务
-/
def check_29d522835563_41 : Clause := .both "生活垃圾收集、运输单位" "根据区域生活垃圾的产生量确定收集频率、运输线路" "报市容环卫主管部门备案"
theorem rule_29d522835563_41 (f : Key → Fact) :
    evaluate check_29d522835563_41 f = .opposed ↔ Opposed check_29d522835563_41 f :=
  opposed_iff _ _
example : probes check_29d522835563_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第四十三条（节选）　生活垃圾收集、运输单位应当制定突发事件及生活垃圾污染防范应急预案，并报市和区、县（市）市容环卫主管部门备案。
并列义务
-/
def check_29d522835563_43 : Clause := .both "生活垃圾收集、运输单位" "制定突发事件及生活垃圾污染防范应急预案" "报市和区、县（市）市容环卫主管部门备案"
theorem rule_29d522835563_43 (f : Key → Fact) :
    evaluate check_29d522835563_43 f = .opposed ↔ Opposed check_29d522835563_43 f :=
  opposed_iff _ _
example : probes check_29d522835563_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第十一条（节选）　电梯存在制造、安装质量问题的，电梯经营单位应当协助电梯使用单位与制造单位协商解决。
条件义务
-/
def check_def53be66664_11 : Clause := .duty "电梯存在制造、安装质量问题的" "电梯经营单位" "协助电梯使用单位与制造单位协商解决"
theorem rule_def53be66664_11 (f : Key → Fact) :
    evaluate check_def53be66664_11 f = .opposed ↔ Opposed check_def53be66664_11 f :=
  opposed_iff _ _
example : probes check_def53be66664_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第十二条（节选）　使用财政性资金的建设项目设置电梯的，应当将电梯故障率和电梯制造单位、经营单位的售后服务、信用状况等纳入采购或者招标评定内容。
条件义务
-/
def check_def53be66664_12 : Clause := .duty "使用财政性资金的建设项目设置电梯的" "" "将电梯故障率和电梯制造单位、经营单位的售后服务、信用状况等纳入采购或者招标评定内容"
theorem rule_def53be66664_12 (f : Key → Fact) :
    evaluate check_def53be66664_12 f = .opposed ↔ Opposed check_def53be66664_12 f :=
  opposed_iff _ _
example : probes check_def53be66664_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第十九条（节选）　经督促仍不能明确的，市场监督管理部门应当依法停止电梯使用。
条件义务
-/
def check_def53be66664_19 : Clause := .duty "经督促仍不能明确的" "市场监督管理部门" "依法停止电梯使用"
theorem rule_def53be66664_19 (f : Key → Fact) :
    evaluate check_def53be66664_19 f = .opposed ↔ Opposed check_def53be66664_19 f :=
  opposed_iff _ _
example : probes check_def53be66664_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第二十二条（节选）　人民调解组织在调解过程中发现基层治理问题或者矛盾纠纷隐患的，应当及时向乡镇人民政府、街道办事处或者村民委员会、居民委员会提出意见、建议。
条件义务
-/
def check_903ecd00d8eb_22 : Clause := .duty "人民调解组织在调解过程中发现基层治理问题或者矛盾纠纷隐患的" "" "及时向乡镇人民政府、街道办事处或者村民委员会、居民委员会提出意见、建议"
theorem rule_903ecd00d8eb_22 (f : Key → Fact) :
    evaluate check_903ecd00d8eb_22 f = .opposed ↔ Opposed check_903ecd00d8eb_22 f :=
  opposed_iff _ _
example : probes check_903ecd00d8eb_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第二十九条（节选）　自然人、法人和非法人组织参加政府投资和政府采购项目、申请财政资金补助、参评政府表彰奖励等涉及知识产权的，应当向有关主管部门提交未侵犯他人知识产权的书面承诺。
条件义务
-/
def check_4b9eec68d12d_29 : Clause := .duty "自然人、法人和非法人组织参加政府投资和政府采购项目、申请财政资金补助、参评政府表彰奖励等涉及知识产权的" "" "向有关主管部门提交未侵犯他人知识产权的书面承诺"
theorem rule_4b9eec68d12d_29 (f : Key → Fact) :
    evaluate check_4b9eec68d12d_29 f = .opposed ↔ Opposed check_4b9eec68d12d_29 f :=
  opposed_iff _ _
example : probes check_4b9eec68d12d_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第十七条（节选）　信用服务机构、行业协会商会以及有市场信用信息采集需求的其他企业事业单位等依法申请批量查询公共信用信息的，市公共信用信息工作机构应当依法提供便利。
条件义务
-/
def check_0c87d3256e78_17 : Clause := .duty "信用服务机构、行业协会商会以及有市场信用信息采集需求的其他企业事业单位等依法申请批量查询公共信用信息的" "市公共信用信息工作机构" "依法提供便利"
theorem rule_0c87d3256e78_17 (f : Key → Fact) :
    evaluate check_0c87d3256e78_17 f = .opposed ↔ Opposed check_0c87d3256e78_17 f :=
  opposed_iff _ _
example : probes check_0c87d3256e78_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第二十条（节选）　当事人信用状况良好、部分申报材料不齐备但书面承诺在规定期限内提供的，应当先行受理。
条件义务
-/
def check_0c87d3256e78_20 : Clause := .duty "当事人信用状况良好、部分申报材料不齐备但书面承诺在规定期限内提供的" "" "先行受理"
theorem rule_0c87d3256e78_20 (f : Key → Fact) :
    evaluate check_0c87d3256e78_20 f = .opposed ↔ Opposed check_0c87d3256e78_20 f :=
  opposed_iff _ _
example : probes check_0c87d3256e78_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第三十六条（节选）　对科学技术人员完成职务技术成果或者履行技术开发、技术转让、技术咨询、技术服务合同的，企业事业单位应当按照规定从所获得的技术性纯收入中提取一定比例予以奖励。
条件义务
-/
def check_36a13ff6c870_36 : Clause := .duty "对科学技术人员完成职务技术成果或者履行技术开发、技术转让、技术咨询、技术服务合同的" "企业事业单位" "按照规定从所获得的技术性纯收入中提取一定比例予以奖励"
theorem rule_36a13ff6c870_36 (f : Key → Fact) :
    evaluate check_36a13ff6c870_36 f = .opposed ↔ Opposed check_36a13ff6c870_36 f :=
  opposed_iff _ _
example : probes check_36a13ff6c870_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第四条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_5a09125f22fb_4 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_5a09125f22fb_4 (f : Key → Fact) :
    evaluate check_5a09125f22fb_4 f = .opposed ↔ Opposed check_5a09125f22fb_4 f :=
  opposed_iff _ _
example : probes check_5a09125f22fb_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第九条（节选）　市有关部门和单位申报列入常务委员会年度立法计划的立法项目的，应当按照规定提出制定该地方性法规的可行性报告、法规草案建议稿和相关材料。
条件义务
-/
def check_5a09125f22fb_9 : Clause := .duty "市有关部门和单位申报列入常务委员会年度立法计划的立法项目的" "" "按照规定提出制定该地方性法规的可行性报告、法规草案建议稿和相关材料"
theorem rule_5a09125f22fb_9 (f : Key → Fact) :
    evaluate check_5a09125f22fb_9 f = .opposed ↔ Opposed check_5a09125f22fb_9 f :=
  opposed_iff _ _
example : probes check_5a09125f22fb_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第十四条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_5a09125f22fb_14 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_5a09125f22fb_14 (f : Key → Fact) :
    evaluate check_5a09125f22fb_14 f = .opposed ↔ Opposed check_5a09125f22fb_14 f :=
  opposed_iff _ _
example : probes check_5a09125f22fb_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第二十九条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_5a09125f22fb_29 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_5a09125f22fb_29 (f : Key → Fact) :
    evaluate check_5a09125f22fb_29 f = .opposed ↔ Opposed check_5a09125f22fb_29 f :=
  opposed_iff _ _
example : probes check_5a09125f22fb_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第四十条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_5a09125f22fb_40 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_5a09125f22fb_40 (f : Key → Fact) :
    evaluate check_5a09125f22fb_40 f = .opposed ↔ Opposed check_5a09125f22fb_40 f :=
  opposed_iff _ _
example : probes check_5a09125f22fb_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第五十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_5a09125f22fb_53 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_5a09125f22fb_53 (f : Key → Fact) :
    evaluate check_5a09125f22fb_53 f = .opposed ↔ Opposed check_5a09125f22fb_53 f :=
  opposed_iff _ _
example : probes check_5a09125f22fb_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第二十六条（节选）　千岛湖配水工程建设管理单位应当编制本单位的应急预案，并定期组织进行应急演练。
并列义务
-/
def check_85b8c9d86de7_26 : Clause := .both "千岛湖配水工程建设管理单位" "编制本单位的应急预案" "定期组织进行应急演练"
theorem rule_85b8c9d86de7_26 (f : Key → Fact) :
    evaluate check_85b8c9d86de7_26 f = .opposed ↔ Opposed check_85b8c9d86de7_26 f :=
  opposed_iff _ _
example : probes check_85b8c9d86de7_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第三十八条（节选）　精神障碍患者的监护人遗弃患者或者有不履行监护职责的其他情形的，应当依法承担责任。
条件义务
-/
def check_75bf4d77c42c_38 : Clause := .duty "精神障碍患者的监护人遗弃患者或者有不履行监护职责的其他情形的" "" "依法承担责任"
theorem rule_75bf4d77c42c_38 (f : Key → Fact) :
    evaluate check_75bf4d77c42c_38 f = .opposed ↔ Opposed check_75bf4d77c42c_38 f :=
  opposed_iff _ _
example : probes check_75bf4d77c42c_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第十五条（节选）　需要调整的内容涉及政府全体会议、政府常务会议审议确定的重点工作目标的，有关单位应当将调整内容报市人民政府或者区、县（市）人民政府批准。
条件义务
-/
def check_1fa10459c64f_15 : Clause := .duty "需要调整的内容涉及政府全体会议、政府常务会议审议确定的重点工作目标的" "有关单位" "将调整内容报市人民政府或者区、县（市）人民政府批准"
theorem rule_1fa10459c64f_15 (f : Key → Fact) :
    evaluate check_1fa10459c64f_15 f = .opposed ↔ Opposed check_1fa10459c64f_15 f :=
  opposed_iff _ _
example : probes check_1fa10459c64f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第十四条（节选）　湘湖度假区内新建、改建、扩建项目不符合环境保护要求的，不得开工建设或者投入使用。
条件禁止
-/
def check_88206e577cde_14 : Clause := .ban "湘湖度假区内新建、改建、扩建项目不符合环境保护要求的" "" "开工建设或者投入使用"
theorem rule_88206e577cde_14 (f : Key → Fact) :
    evaluate check_88206e577cde_14 f = .opposed ↔ Opposed check_88206e577cde_14 f :=
  opposed_iff _ _
example : probes check_88206e577cde_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第十条（节选）　决定增补的，应当依照第七条规定的程序在三十日内确定增补的街道居民议事会成员。
条件义务
-/
def check_5cd558f4c739_10 : Clause := .duty "决定增补的" "" "依照第七条规定的程序在三十日内确定增补的街道居民议事会成员"
theorem rule_5cd558f4c739_10 (f : Key → Fact) :
    evaluate check_5cd558f4c739_10 f = .opposed ↔ Opposed check_5cd558f4c739_10 f :=
  opposed_iff _ _
example : probes check_5cd558f4c739_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第十条（节选）　因西湖风景建设确需利用西湖水面的，必须报经市人民政府批准。
条件义务
-/
def check_e397102dc86f_10 : Clause := .duty "因西湖风景建设确需利用西湖水面的" "" "报经市人民政府批准"
theorem rule_e397102dc86f_10 (f : Key → Fact) :
    evaluate check_e397102dc86f_10 f = .opposed ↔ Opposed check_e397102dc86f_10 f :=
  opposed_iff _ _
example : probes check_e397102dc86f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第二十条（节选）　非经营性船舶因特殊需要载运危险物品的，必须经当地公安机关批准。
条件义务
-/
def check_e397102dc86f_20 : Clause := .duty "非经营性船舶因特殊需要载运危险物品的" "" "经当地公安机关批准"
theorem rule_e397102dc86f_20 (f : Key → Fact) :
    evaluate check_e397102dc86f_20 f = .opposed ↔ Opposed check_e397102dc86f_20 f :=
  opposed_iff _ _
example : probes check_e397102dc86f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第十一条（节选）　因施工损坏其正常功能发挥的，建设单位必须限期修复。
条件义务
-/
def check_175d35d3724c_11 : Clause := .duty "因施工损坏其正常功能发挥的" "建设单位" "限期修复"
theorem rule_175d35d3724c_11 (f : Key → Fact) :
    evaluate check_175d35d3724c_11 f = .opposed ↔ Opposed check_175d35d3724c_11 f :=
  opposed_iff _ _
example : probes check_175d35d3724c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第十五条（节选）　在西湖龙井茶基地和西湖龙井茶后备基地使用肥料和作为肥料的城市垃圾、污泥的，应当符合国家有关标准。
条件义务
-/
def check_175d35d3724c_15 : Clause := .duty "在西湖龙井茶基地和西湖龙井茶后备基地使用肥料和作为肥料的城市垃圾、污泥的" "" "符合国家有关标准"
theorem rule_175d35d3724c_15 (f : Key → Fact) :
    evaluate check_175d35d3724c_15 f = .opposed ↔ Opposed check_175d35d3724c_15 f :=
  opposed_iff _ _
example : probes check_175d35d3724c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第十四条（节选）　确需调整的，应当按照原审批程序报批。
条件义务
-/
def check_1397956036ca_14 : Clause := .duty "确需调整的" "" "按照原审批程序报批"
theorem rule_1397956036ca_14 (f : Key → Fact) :
    evaluate check_1397956036ca_14 f = .opposed ↔ Opposed check_1397956036ca_14 f :=
  opposed_iff _ _
example : probes check_1397956036ca_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第二十一条（节选）　公安机关交通管理部门决定改变公共交通专用车道用途的，应当征求交通运输主管部门意见。
条件义务
-/
def check_77762c64847f_21 : Clause := .duty "公安机关交通管理部门决定改变公共交通专用车道用途的" "" "征求交通运输主管部门意见"
theorem rule_77762c64847f_21 (f : Key → Fact) :
    evaluate check_77762c64847f_21 f = .opposed ↔ Opposed check_77762c64847f_21 f :=
  opposed_iff _ _
example : probes check_77762c64847f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第二十四条（节选）　道路作业单位在城市快速道路、隧道进行维修、养护、清扫、绿化等作业的，应当按照公安机关交通管理部门同意的作业方案实施。
条件义务
-/
def check_77762c64847f_24 : Clause := .duty "道路作业单位在城市快速道路、隧道进行维修、养护、清扫、绿化等作业的" "" "按照公安机关交通管理部门同意的作业方案实施"
theorem rule_77762c64847f_24 (f : Key → Fact) :
    evaluate check_77762c64847f_24 f = .opposed ↔ Opposed check_77762c64847f_24 f :=
  opposed_iff _ _
example : probes check_77762c64847f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第三十八条（节选）　暂时不能进入站点的，应当在最右侧车道单排依次等候进站。
条件义务
-/
def check_77762c64847f_38 : Clause := .duty "暂时不能进入站点的" "" "在最右侧车道单排依次等候进站"
theorem rule_77762c64847f_38 (f : Key → Fact) :
    evaluate check_77762c64847f_38 f = .opposed ↔ Opposed check_77762c64847f_38 f :=
  opposed_iff _ _
example : probes check_77762c64847f_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第五十一条（节选）　道路交通安全协管员、城市管理协管员经考核不合格的，不得上岗执行职务。
条件禁止
-/
def check_77762c64847f_51 : Clause := .ban "道路交通安全协管员、城市管理协管员经考核不合格的" "" "上岗执行职务"
theorem rule_77762c64847f_51 (f : Key → Fact) :
    evaluate check_77762c64847f_51 f = .opposed ↔ Opposed check_77762c64847f_51 f :=
  opposed_iff _ _
example : probes check_77762c64847f_51 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第七十条（节选）　公安机关交通管理部门在执法过程中发现机动车或者非机动车从事非法营运的，应当及时移交给道路运输管理机构依法处理。
条件义务
-/
def check_77762c64847f_70 : Clause := .duty "公安机关交通管理部门在执法过程中发现机动车或者非机动车从事非法营运的" "" "及时移交给道路运输管理机构依法处理"
theorem rule_77762c64847f_70 (f : Key → Fact) :
    evaluate check_77762c64847f_70 f = .opposed ↔ Opposed check_77762c64847f_70 f :=
  opposed_iff _ _
example : probes check_77762c64847f_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第八条（节选）　从境外携带犬只进入本市的，必须符合《中华人民共和国进出境动植物检疫法》的规定。
条件义务
-/
def check_f08faaa45063_8 : Clause := .duty "从境外携带犬只进入本市的" "" "符合《中华人民共和国进出境动植物检疫法》的规定"
theorem rule_f08faaa45063_8 (f : Key → Fact) :
    evaluate check_f08faaa45063_8 f = .opposed ↔ Opposed check_f08faaa45063_8 f :=
  opposed_iff _ _
example : probes check_f08faaa45063_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第八条（节选）　社会力量参与院前医疗急救的，应当服从卫生健康主管部门的统一组织、管理。
条件义务
-/
def check_599f0ad5879f_8 : Clause := .duty "社会力量参与院前医疗急救的" "" "服从卫生健康主管部门的统一组织、管理"
theorem rule_599f0ad5879f_8 (f : Key → Fact) :
    evaluate check_599f0ad5879f_8 f = .opposed ↔ Opposed check_599f0ad5879f_8 f :=
  opposed_iff _ _
example : probes check_599f0ad5879f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第十二条（节选）　承包单位应当对进入作业现场的非道路移动机械编码登记信息和大气污染物排放信息进行核验，并在非道路移动机械排气管理信息系统上报送核验情况。
并列义务
-/
def check_3e7d1a287ad5_12 : Clause := .both "承包单位" "对进入作业现场的非道路移动机械编码登记信息和大气污染物排放信息进行核验" "在非道路移动机械排气管理信息系统上报送核验情况"
theorem rule_3e7d1a287ad5_12 (f : Key → Fact) :
    evaluate check_3e7d1a287ad5_12 f = .opposed ↔ Opposed check_3e7d1a287ad5_12 f :=
  opposed_iff _ _
example : probes check_3e7d1a287ad5_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第三十三条（节选）　当事人提出的事实、理由或者证据成立的，市商务主管部门和相关部门应当采纳。
条件义务
-/
def check_c161619ed6b6_33 : Clause := .duty "当事人提出的事实、理由或者证据成立的" "市商务主管部门和相关部门" "采纳"
theorem rule_c161619ed6b6_33 (f : Key → Fact) :
    evaluate check_c161619ed6b6_33 f = .opposed ↔ Opposed check_c161619ed6b6_33 f :=
  opposed_iff _ _
example : probes check_c161619ed6b6_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第十条（节选）　确需变更的，应当按原审批程序报批。
条件义务
-/
def check_e0a9b96423fb_10 : Clause := .duty "确需变更的" "" "按原审批程序报批"
theorem rule_e0a9b96423fb_10 (f : Key → Fact) :
    evaluate check_e0a9b96423fb_10 f = .opposed ↔ Opposed check_e0a9b96423fb_10 f :=
  opposed_iff _ _
example : probes check_e0a9b96423fb_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
