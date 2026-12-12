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

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第七条（节选）　规划和自然资源部门组织编制详细规划时，应当根据国土空间总体规划、公共体育场地设施专项规划预留体育场地设施建设用地，明确用地位置、规模和规划控制要求。
分句条件义务
-/
def check_3d0e9796345c_7 : Branch := ⟨.d, "规划和自然资源部门组织编制详细规划时", "", "根据国土空间总体规划、公共体育场地设施专项规划预留体育场地设施建设用地，明确用地位置、规模和规划控制要求", ""⟩
theorem rule_3d0e9796345c_7 (e) :
    evaluate check_3d0e9796345c_7 e = .opposed ↔ Violated check_3d0e9796345c_7 e :=
  conflict_iff _ _
example : tests check_3d0e9796345c_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第十三条（节选）　已建成居民住宅区未达到规定配建标准的，应当结合老旧小区改造统筹建设健身场地设施；
分句条件义务
-/
def check_3d0e9796345c_13 : Branch := ⟨.d, "已建成居民住宅区未达到规定配建标准的", "", "结合老旧小区改造统筹建设健身场地设施", ""⟩
theorem rule_3d0e9796345c_13 (e) :
    evaluate check_3d0e9796345c_13 e = .opposed ↔ Violated check_3d0e9796345c_13 e :=
  conflict_iff _ _
example : tests check_3d0e9796345c_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第十七条（节选）　低于规定标准的，市、县（市、区）人民政府应当采取措施使其达到规定标准。
分句条件义务
-/
def check_3d0e9796345c_17 : Branch := ⟨.d, "低于规定标准的", "市、县（市、区）人民政府", "采取措施使其达到规定标准", ""⟩
theorem rule_3d0e9796345c_17 (e) :
    evaluate check_3d0e9796345c_17 e = .opposed ↔ Violated check_3d0e9796345c_17 e :=
  conflict_iff _ _
example : tests check_3d0e9796345c_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第十二条（节选）　确需变更的，应当报请本级人民政府批准，并向社会公布。
条件下的两项义务
-/
def check_efc1c5e5ae5d_12 : Branch := ⟨.dd, "确需变更的", "", "报请本级人民政府批准", "向社会公布"⟩
theorem rule_efc1c5e5ae5d_12 (e) :
    evaluate check_efc1c5e5ae5d_12 e = .opposed ↔ Violated check_efc1c5e5ae5d_12 e :=
  conflict_iff _ _
example : tests check_efc1c5e5ae5d_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第二十六条（节选）　公共交通经营企业运营服务状况达到特许经营要求的，交通运输主管部门应当在其经营期限届满前三个月按规定重新签订特许经营协议。
分句条件义务
-/
def check_efc1c5e5ae5d_26 : Branch := ⟨.d, "公共交通经营企业运营服务状况达到特许经营要求的", "交通运输主管部门", "在其经营期限届满前三个月按规定重新签订特许经营协议", ""⟩
theorem rule_efc1c5e5ae5d_26 (e) :
    evaluate check_efc1c5e5ae5d_26 e = .opposed ↔ Violated check_efc1c5e5ae5d_26 e :=
  conflict_iff _ _
example : tests check_efc1c5e5ae5d_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第十一条（节选）　已建成城镇住宅项目无养老服务设施或者养老服务设施未达到规划要求和建设标准的，市、县（市、区）人民政府应当按照每百户不少于十五平方米的标准，通过新建、改建、购买、置换、租赁等方式配置。
分句条件义务
-/
def check_63739f6a5d7f_11 : Branch := ⟨.d, "已建成城镇住宅项目无养老服务设施或者养老服务设施未达到规划要求和建设标准的", "市、县（市、区）人民政府", "按照每百户不少于十五平方米的标准，通过新建、改建、购买、置换、租赁等方式配置", ""⟩
theorem rule_63739f6a5d7f_11 (e) :
    evaluate check_63739f6a5d7f_11 e = .opposed ↔ Violated check_63739f6a5d7f_11 e :=
  conflict_iff _ _
example : tests check_63739f6a5d7f_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第十五条（节选）　任何单位和个人不得擅自改变养老服务设施用地用途或者养老服务设施用途，不得侵占、损害或者擅自拆除养老服务设施。
两项禁止
-/
def check_63739f6a5d7f_15 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变养老服务设施用地用途或者养老服务设施用途", "侵占、损害或者擅自拆除养老服务设施"⟩
theorem rule_63739f6a5d7f_15 (e) :
    evaluate check_63739f6a5d7f_15 e = .opposed ↔ Violated check_63739f6a5d7f_15 e :=
  conflict_iff _ _
example : tests check_63739f6a5d7f_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第十二条（节选）　未编制村庄规划的，应当符合县（市、区）、乡（镇）国土空间规划。
分句条件义务
-/
def check_f22978287496_12 : Branch := ⟨.d, "未编制村庄规划的", "", "符合县（市、区）、乡（镇）国土空间规划", ""⟩
theorem rule_f22978287496_12 (e) :
    evaluate check_f22978287496_12 e = .opposed ↔ Violated check_f22978287496_12 e :=
  conflict_iff _ _
example : tests check_f22978287496_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第十五条（节选）　没有设立农村集体经济组织的，应当向所在的村民小组或者村民委员会提出申请。
分句条件义务
-/
def check_f22978287496_15 : Branch := ⟨.d, "没有设立农村集体经济组织的", "", "向所在的村民小组或者村民委员会提出申请", ""⟩
theorem rule_f22978287496_15 (e) :
    evaluate check_f22978287496_15 e = .opposed ↔ Violated check_f22978287496_15 e :=
  conflict_iff _ _
example : tests check_f22978287496_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第十六条（节选）　对符合条件的，应当自收到申请之日起，十个工作日内审核批准；
分句条件义务
-/
def check_f22978287496_16 : Branch := ⟨.d, "对符合条件的", "", "自收到申请之日起，十个工作日内审核批准", ""⟩
theorem rule_f22978287496_16 (e) :
    evaluate check_f22978287496_16 e = .opposed ↔ Violated check_f22978287496_16 e :=
  conflict_iff _ _
example : tests check_f22978287496_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第三十五条（节选）　有关个人和单位应当支持、配合依法进行的监督检查，不得拒绝或者阻碍。
义务与禁止
-/
def check_f22978287496_35 : Branch := ⟨.db, "", "有关个人和单位", "支持、配合依法进行的监督检查", "拒绝或者阻碍"⟩
theorem rule_f22978287496_35 (e) :
    evaluate check_f22978287496_35 e = .opposed ↔ Violated check_f22978287496_35 e :=
  conflict_iff _ _
example : tests check_f22978287496_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第二十二条（节选）　不能如期完成起草任务的，应当向主任会议提出书面报告。
分句条件义务
-/
def check_a4984693d1e8_22 : Branch := ⟨.d, "不能如期完成起草任务的", "", "向主任会议提出书面报告", ""⟩
theorem rule_a4984693d1e8_22 (e) :
    evaluate check_a4984693d1e8_22 e = .opposed ↔ Violated check_a4984693d1e8_22 e :=
  conflict_iff _ _
example : tests check_a4984693d1e8_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第六十条（节选）　不提请常务委员会会议审议的，应当向提出修正案的组成人员说明，并向常务委员会会议报告。
条件下的两项义务
-/
def check_a4984693d1e8_60 : Branch := ⟨.dd, "不提请常务委员会会议审议的", "", "向提出修正案的组成人员说明", "向常务委员会会议报告"⟩
theorem rule_a4984693d1e8_60 (e) :
    evaluate check_a4984693d1e8_60 e = .opposed ↔ Violated check_a4984693d1e8_60 e :=
  conflict_iff _ _
example : tests check_a4984693d1e8_60 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第六十五条（节选）　法规草案表决前，应当送省人民代表大会常务委员会组成人员征求意见，并反馈采纳情况。
条件下的两项义务
-/
def check_a4984693d1e8_65 : Branch := ⟨.dd, "法规草案表决前", "", "送省人民代表大会常务委员会组成人员征求意见", "反馈采纳情况"⟩
theorem rule_a4984693d1e8_65 (e) :
    evaluate check_a4984693d1e8_65 e = .opposed ↔ Violated check_a4984693d1e8_65 e :=
  conflict_iff _ _
example : tests check_a4984693d1e8_65 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第二十三条（节选）　用户新装、改装、迁移用水计量器具以及增容、转户、销户、改变用水性质的，应当向公共供水单位提出申请，并办理相关手续。
条件下的两项义务
-/
def check_5800c291cb21_23 : Branch := ⟨.dd, "用户新装、改装、迁移用水计量器具以及增容、转户、销户、改变用水性质的", "", "向公共供水单位提出申请", "办理相关手续"⟩
theorem rule_5800c291cb21_23 (e) :
    evaluate check_5800c291cb21_23 e = .opposed ↔ Violated check_5800c291cb21_23 e :=
  conflict_iff _ _
example : tests check_5800c291cb21_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第十八条（节选）　用地界线不明的，规划和自然资源部门应当进行用地界限认定。
分句条件义务
-/
def check_75f9b2eea2da_18 : Branch := ⟨.d, "用地界线不明的", "规划和自然资源部门", "进行用地界限认定", ""⟩
theorem rule_75f9b2eea2da_18 (e) :
    evaluate check_75f9b2eea2da_18 e = .opposed ↔ Violated check_75f9b2eea2da_18 e :=
  conflict_iff _ _
example : tests check_75f9b2eea2da_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第二十六条（节选）　专用停车场向社会提供经营服务的，应当依法办理市场主体登记等相关手续，并纳入公共停车场管理。
条件下的两项义务
-/
def check_75f9b2eea2da_26 : Branch := ⟨.dd, "专用停车场向社会提供经营服务的", "", "依法办理市场主体登记等相关手续", "纳入公共停车场管理"⟩
theorem rule_75f9b2eea2da_26 (e) :
    evaluate check_75f9b2eea2da_26 e = .opposed ↔ Violated check_75f9b2eea2da_26 e :=
  conflict_iff _ _
example : tests check_75f9b2eea2da_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第三十二条（节选）　用于出售或者出租的，应当优先出售或者出租给业主，不得只售不租；
条件下的义务与禁止
-/
def check_75f9b2eea2da_32 : Branch := ⟨.db, "用于出售或者出租的", "", "优先出售或者出租给业主", "只售不租"⟩
theorem rule_75f9b2eea2da_32 (e) :
    evaluate check_75f9b2eea2da_32 e = .opposed ↔ Violated check_75f9b2eea2da_32 e :=
  conflict_iff _ _
example : tests check_75f9b2eea2da_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第十七条（节选）　对不符合条件的，应当自收到申请之日起，十个工作日内书面告知并说明理由。
分句条件义务
-/
def check_f1fafba5e8d3_17 : Branch := ⟨.d, "对不符合条件的", "", "自收到申请之日起，十个工作日内书面告知并说明理由", ""⟩
theorem rule_f1fafba5e8d3_17 (e) :
    evaluate check_f1fafba5e8d3_17 e = .opposed ↔ Violated check_f1fafba5e8d3_17 e :=
  conflict_iff _ _
example : tests check_f1fafba5e8d3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第二十条（节选）　装修或者改建既有建筑用作民宿的，不得破坏建筑主体和承重结构，不得利用建筑物的地下室、半地下室以及违法违章建筑开办民宿。
条件下的两项禁止
-/
def check_2f93ba61a67d_20 : Branch := ⟨.bb, "装修或者改建既有建筑用作民宿的", "", "破坏建筑主体和承重结构", "利用建筑物的地下室、半地下室以及违法违章建筑开办民宿"⟩
theorem rule_2f93ba61a67d_20 (e) :
    evaluate check_2f93ba61a67d_20 e = .opposed ↔ Violated check_2f93ba61a67d_20 e :=
  conflict_iff _ _
example : tests check_2f93ba61a67d_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第二十四条（节选）　接待未成年人入住或者接待未成年人和成年人共同入住时，应当询问其父母或者其他监护人的联系方式、入住人员的身份关系等有关情况；
分句条件义务
-/
def check_2f93ba61a67d_24 : Branch := ⟨.d, "接待未成年人入住或者接待未成年人和成年人共同入住时", "", "询问其父母或者其他监护人的联系方式、入住人员的身份关系等有关情况", ""⟩
theorem rule_2f93ba61a67d_24 (e) :
    evaluate check_2f93ba61a67d_24 e = .opposed ↔ Violated check_2f93ba61a67d_24 e :=
  conflict_iff _ _
example : tests check_2f93ba61a67d_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第四十六条（节选）　发现违法行为的，应当及时采取措施并向有关主管部门报告。
分句条件义务
-/
def check_597826c4111f_46 : Branch := ⟨.d, "发现违法行为的", "", "及时采取措施并向有关主管部门报告", ""⟩
theorem rule_597826c4111f_46 (e) :
    evaluate check_597826c4111f_46 e = .opposed ↔ Violated check_597826c4111f_46 e :=
  conflict_iff _ _
example : tests check_597826c4111f_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第十三条（节选）　市、县（市、区）人民政府规划和自然资源主管部门供应建设用地时，应当明确海绵城市建设内容和指标要求，并纳入规划用地条件。
条件下的两项义务
-/
def check_018d9e7c0ba6_13 : Branch := ⟨.dd, "市、县（市、区）人民政府规划和自然资源主管部门供应建设用地时", "", "明确海绵城市建设内容和指标要求", "纳入规划用地条件"⟩
theorem rule_018d9e7c0ba6_13 (e) :
    evaluate check_018d9e7c0ba6_13 e = .opposed ↔ Violated check_018d9e7c0ba6_13 e :=
  conflict_iff _ _
example : tests check_018d9e7c0ba6_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第十五条（节选）　市、县（市、区）人民政府行政审批部门在审查建设项目时，应当将海绵城市建设管控指标纳入审查范围，确保建设项目符合海绵城市建设专项规划的相关要求。
分句条件义务
-/
def check_018d9e7c0ba6_15 : Branch := ⟨.d, "市、县（市、区）人民政府行政审批部门在审查建设项目时", "", "将海绵城市建设管控指标纳入审查范围，确保建设项目符合海绵城市建设专项规划的相关要求", ""⟩
theorem rule_018d9e7c0ba6_15 (e) :
    evaluate check_018d9e7c0ba6_15 e = .opposed ↔ Violated check_018d9e7c0ba6_15 e :=
  conflict_iff _ _
example : tests check_018d9e7c0ba6_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第七条（节选）　发生突发事件时，街道办事处、乡（镇）人民政府应当按照响应等级组织落实市、县（市、区）人民政府的应急措施，指导、督促物业服务人配合居（村）民委员会开展工作。
分句条件义务
-/
def check_c1de956f4ed7_7 : Branch := ⟨.d, "发生突发事件时", "街道办事处、乡（镇）人民政府", "按照响应等级组织落实市、县（市、区）人民政府的应急措施，指导、督促物业服务人配合居（村）民委员会开展工作", ""⟩
theorem rule_c1de956f4ed7_7 (e) :
    evaluate check_c1de956f4ed7_7 e = .opposed ↔ Violated check_c1de956f4ed7_7 e :=
  conflict_iff _ _
example : tests check_c1de956f4ed7_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第十五条（节选）　采用互联网方式表决的，应当通过市住房和城乡建设主管部门建立的电子投票系统进行。
分句条件义务
-/
def check_c1de956f4ed7_15 : Branch := ⟨.d, "采用互联网方式表决的", "", "通过市住房和城乡建设主管部门建立的电子投票系统进行", ""⟩
theorem rule_c1de956f4ed7_15 (e) :
    evaluate check_c1de956f4ed7_15 e = .opposed ↔ Violated check_c1de956f4ed7_15 e :=
  conflict_iff _ _
example : tests check_c1de956f4ed7_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第三十一条（节选）　建设单位将未达到法定交付条件的物业交付给业主的，应当承担相应的责任，并承担达到交付条件前的前期物业费。
条件下的两项义务
-/
def check_c1de956f4ed7_31 : Branch := ⟨.dd, "建设单位将未达到法定交付条件的物业交付给业主的", "", "承担相应的责任", "承担达到交付条件前的前期物业费"⟩
theorem rule_c1de956f4ed7_31 (e) :
    evaluate check_c1de956f4ed7_31 e = .opposed ↔ Violated check_c1de956f4ed7_31 e :=
  conflict_iff _ _
example : tests check_c1de956f4ed7_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第三十六条（节选）　需要调整物业服务收费的，物业服务人应当与业主委员会协商，并经业主大会同意。
条件下的两项义务
-/
def check_c1de956f4ed7_36 : Branch := ⟨.dd, "需要调整物业服务收费的", "物业服务人", "与业主委员会协商", "经业主大会同意"⟩
theorem rule_c1de956f4ed7_36 (e) :
    evaluate check_c1de956f4ed7_36 e = .opposed ↔ Violated check_c1de956f4ed7_36 e :=
  conflict_iff _ _
example : tests check_c1de956f4ed7_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第九条（节选）　同步建设充电基础设施的，应当具备智能有序充电功能；
分句条件义务
-/
def check_9fda3f706ca9_9 : Branch := ⟨.d, "同步建设充电基础设施的", "", "具备智能有序充电功能", ""⟩
theorem rule_9fda3f706ca9_9 (e) :
    evaluate check_9fda3f706ca9_9 e = .opposed ↔ Violated check_9fda3f706ca9_9 e :=
  conflict_iff _ _
example : tests check_9fda3f706ca9_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第十三条（节选）　充电基础设施建成后，建设单位应当组织竣工验收，并形成验收报告。
条件下的两项义务
-/
def check_9fda3f706ca9_13 : Branch := ⟨.dd, "充电基础设施建成后", "建设单位", "组织竣工验收", "形成验收报告"⟩
theorem rule_9fda3f706ca9_13 (e) :
    evaluate check_9fda3f706ca9_13 e = .opposed ↔ Violated check_9fda3f706ca9_13 e :=
  conflict_iff _ _
example : tests check_9fda3f706ca9_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第九条（节选）　销售时，应当向消费者提供产品质量合格证和发票，并告知所售电动车的安全驾驶知识和注意事项。
条件下的两项义务
-/
def check_148d9875ddd9_9 : Branch := ⟨.dd, "销售时", "", "向消费者提供产品质量合格证和发票", "告知所售电动车的安全驾驶知识和注意事项"⟩
theorem rule_148d9875ddd9_9 (e) :
    evaluate check_148d9875ddd9_9 e = .opposed ↔ Violated check_148d9875ddd9_9 e :=
  conflict_iff _ _
example : tests check_148d9875ddd9_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第十五条（节选）　对申请材料不齐全的，应当一次性告知需要补充的材料；
分句条件义务
-/
def check_148d9875ddd9_15 : Branch := ⟨.d, "对申请材料不齐全的", "", "一次性告知需要补充的材料", ""⟩
theorem rule_148d9875ddd9_15 (e) :
    evaluate check_148d9875ddd9_15 e = .opposed ↔ Violated check_148d9875ddd9_15 e :=
  conflict_iff _ _
example : tests check_148d9875ddd9_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第三十一条（节选）　任何单位和个人不得擅自改变电动车停放场地使用性质，不得擅自撤除电动车停放场地。
两项禁止
-/
def check_148d9875ddd9_31 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变电动车停放场地使用性质", "擅自撤除电动车停放场地"⟩
theorem rule_148d9875ddd9_31 (e) :
    evaluate check_148d9875ddd9_31 e = .opposed ↔ Violated check_148d9875ddd9_31 e :=
  conflict_iff _ _
example : tests check_148d9875ddd9_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
