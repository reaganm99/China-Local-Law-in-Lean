import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第十一条（节选）　材料不齐全的，应当指导养老机构补正。
分句条件义务
-/
def check_33cafc872240_11 : Branch := ⟨.d, "材料不齐全的", "", "指导养老机构补正", ""⟩
theorem rule_33cafc872240_11 (e) :
    evaluate check_33cafc872240_11 e = .opposed ↔ Violated check_33cafc872240_11 e :=
  conflict_iff _ _
example : tests check_33cafc872240_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第二十六条（节选）　养老机构从供餐单位订餐的，应当从取得食品生产经营许可的供餐单位订购，并按照要求对订购的食品进行查验。
条件下的两项义务
-/
def check_33cafc872240_26 : Branch := ⟨.dd, "养老机构从供餐单位订餐的", "", "从取得食品生产经营许可的供餐单位订购", "按照要求对订购的食品进行查验"⟩
theorem rule_33cafc872240_26 (e) :
    evaluate check_33cafc872240_26 e = .opposed ↔ Violated check_33cafc872240_26 e :=
  conflict_iff _ _
example : tests check_33cafc872240_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第四十条（节选）　民政部门发现个人或者组织未经登记以养老机构名义开展活动的，应当书面通报相关登记管理机关，并配合做好查处工作。
条件下的两项义务
-/
def check_33cafc872240_40 : Branch := ⟨.dd, "民政部门发现个人或者组织未经登记以养老机构名义开展活动的", "", "书面通报相关登记管理机关", "配合做好查处工作"⟩
theorem rule_33cafc872240_40 (e) :
    evaluate check_33cafc872240_40 e = .opposed ↔ Violated check_33cafc872240_40 e :=
  conflict_iff _ _
example : tests check_33cafc872240_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第十一条（节选）　符合法定招标条件的，应当依法进行招标。
分句条件义务
-/
def check_3fee6be7c462_11 : Branch := ⟨.d, "符合法定招标条件的", "", "依法进行招标", ""⟩
theorem rule_3fee6be7c462_11 (e) :
    evaluate check_3fee6be7c462_11 e = .opposed ↔ Violated check_3fee6be7c462_11 e :=
  conflict_iff _ _
example : tests check_3fee6be7c462_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第十四条（节选）　自动监测设备故障消除前，应当报送人工监测数据。
分句条件义务
-/
def check_e3cf3aa6b199_14 : Branch := ⟨.d, "自动监测设备故障消除前", "", "报送人工监测数据", ""⟩
theorem rule_e3cf3aa6b199_14 (e) :
    evaluate check_e3cf3aa6b199_14 e = .opposed ↔ Violated check_e3cf3aa6b199_14 e :=
  conflict_iff _ _
example : tests check_e3cf3aa6b199_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第二十一条（节选）　现有管线布设不符合城市容貌标准的，管线产权单位应当按照各级人民政府的规划进行改造。
分句条件义务
-/
def check_7b42560fa6aa_21 : Branch := ⟨.d, "现有管线布设不符合城市容貌标准的", "管线产权单位", "按照各级人民政府的规划进行改造", ""⟩
theorem rule_7b42560fa6aa_21 (e) :
    evaluate check_7b42560fa6aa_21 e = .opposed ↔ Violated check_7b42560fa6aa_21 e :=
  conflict_iff _ _
example : tests check_7b42560fa6aa_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第三十一条（节选）　任何单位和个人不得占用、损毁或者擅自拆除、迁移、改建、停用环境卫生设施，不得擅自改变环境卫生设施的用途。
两项禁止
-/
def check_7b42560fa6aa_31 : Branch := ⟨.bb, "", "任何单位和个人", "占用、损毁或者擅自拆除、迁移、改建、停用环境卫生设施", "擅自改变环境卫生设施的用途"⟩
theorem rule_7b42560fa6aa_31 (e) :
    evaluate check_7b42560fa6aa_31 e = .opposed ↔ Violated check_7b42560fa6aa_31 e :=
  conflict_iff _ _
example : tests check_7b42560fa6aa_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第十七条（节选）　志愿服务组织招募志愿者时，应当通过志愿服务信息系统或者其他适当方式，公告志愿服务项目和志愿者的条件、数量、服务内容、保障和风险等信息。
分句条件义务
-/
def check_17ad3fe628fc_17 : Branch := ⟨.d, "志愿服务组织招募志愿者时", "", "通过志愿服务信息系统或者其他适当方式，公告志愿服务项目和志愿者的条件、数量、服务内容、保障和风险等信息", ""⟩
theorem rule_17ad3fe628fc_17 (e) :
    evaluate check_17ad3fe628fc_17 e = .opposed ↔ Violated check_17ad3fe628fc_17 e :=
  conflict_iff _ _
example : tests check_17ad3fe628fc_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第十七条（节选）　未经许可，任何单位和个人不得经营快递业务。
分句条件禁止
-/
def check_f974640b952f_17 : Branch := ⟨.b, "未经许可", "任何单位和个人", "经营快递业务", ""⟩
theorem rule_f974640b952f_17 (e) :
    evaluate check_f974640b952f_17 e = .opposed ↔ Violated check_f974640b952f_17 e :=
  conflict_iff _ _
example : tests check_f974640b952f_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第三十五条（节选）　经营快递业务的企业被用户投诉、申诉或者提起民事诉讼时，应当对相关从业人员是否存在过错进行调查，不得以克扣工资的形式要求从业人员承担赔偿责任。
条件下的义务与禁止
-/
def check_f974640b952f_35 : Branch := ⟨.db, "经营快递业务的企业被用户投诉、申诉或者提起民事诉讼时", "", "对相关从业人员是否存在过错进行调查", "以克扣工资的形式要求从业人员承担赔偿责任"⟩
theorem rule_f974640b952f_35 (e) :
    evaluate check_f974640b952f_35 e = .opposed ↔ Violated check_f974640b952f_35 e :=
  conflict_iff _ _
example : tests check_f974640b952f_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第六条（节选）　自然资源和规划主管部门组织编制或者修改国土空间详细规划涉及预留、调整教育设施规划用地的，应当征求同级教育行政部门的意见，并在规划报批时说明相关意见采纳情况。
条件下的两项义务
-/
def check_e347f538f52d_6 : Branch := ⟨.dd, "自然资源和规划主管部门组织编制或者修改国土空间详细规划涉及预留、调整教育设施规划用地的", "", "征求同级教育行政部门的意见", "在规划报批时说明相关意见采纳情况"⟩
theorem rule_e347f538f52d_6 (e) :
    evaluate check_e347f538f52d_6 e = .opposed ↔ Violated check_e347f538f52d_6 e :=
  conflict_iff _ _
example : tests check_e347f538f52d_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第三十条（节选）　举报、投诉内容明确具体的，受理举报的行政主管部门应当依法及时处理以及告知举报、投诉人处理结果，并对举报、投诉人身份信息等予以保密。
条件下的两项义务
-/
def check_f0b9aacd1562_30 : Branch := ⟨.dd, "举报、投诉内容明确具体的", "受理举报的行政主管部门", "依法及时处理以及告知举报、投诉人处理结果", "对举报、投诉人身份信息等予以保密"⟩
theorem rule_f0b9aacd1562_30 (e) :
    evaluate check_f0b9aacd1562_30 e = .opposed ↔ Violated check_f0b9aacd1562_30 e :=
  conflict_iff _ _
example : tests check_f0b9aacd1562_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第二十二条（节选）　急救中心、急救站（点）、急救网络医院因故停业、中断提供院前医疗急救服务的，应当至少于停业、中断服务两个月前向当地卫生健康行政主管部门报告；
分句条件义务
-/
def check_47fff0524dc5_22 : Branch := ⟨.d, "急救中心、急救站（点）、急救网络医院因故停业、中断提供院前医疗急救服务的", "", "至少于停业、中断服务两个月前向当地卫生健康行政主管部门报告", ""⟩
theorem rule_47fff0524dc5_22 (e) :
    evaluate check_47fff0524dc5_22 e = .opposed ↔ Violated check_47fff0524dc5_22 e :=
  conflict_iff _ _
example : tests check_47fff0524dc5_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第三十一条（节选）　接诊医疗机构应当立即接诊收治，不得占用车载急救设施、设备等。
义务与禁止
-/
def check_47fff0524dc5_31 : Branch := ⟨.db, "", "接诊医疗机构", "立即接诊收治", "占用车载急救设施、设备等"⟩
theorem rule_47fff0524dc5_31 (e) :
    evaluate check_47fff0524dc5_31 e = .opposed ↔ Violated check_47fff0524dc5_31 e :=
  conflict_iff _ _
example : tests check_47fff0524dc5_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文节选
第十六条（节选）　有关单位和个人应当协助调查或者检查并提供工作方便，不得拒绝或者阻挠监督检查人员依法执行公务。
义务与禁止
-/
def check_c3fdeebea18a_16 : Branch := ⟨.db, "", "有关单位和个人", "协助调查或者检查并提供工作方便", "拒绝或者阻挠监督检查人员依法执行公务"⟩
theorem rule_c3fdeebea18a_16 (e) :
    evaluate check_c3fdeebea18a_16 e = .opposed ↔ Violated check_c3fdeebea18a_16 e :=
  conflict_iff _ _
example : tests check_c3fdeebea18a_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
