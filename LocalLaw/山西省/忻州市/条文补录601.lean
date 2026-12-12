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

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第二十四条（节选）　任何单位和个人不得在非指定地点倾倒、焚烧垃圾，不得擅自拆除、停用农村生活垃圾收集、转运、处置设施、场所或者改变用途。
两项禁止
-/
def check_e42f7b6b9aee_24 : Branch := ⟨.bb, "", "任何单位和个人", "在非指定地点倾倒、焚烧垃圾", "擅自拆除、停用农村生活垃圾收集、转运、处置设施、场所或者改变用途"⟩
theorem rule_e42f7b6b9aee_24 (e) :
    evaluate check_e42f7b6b9aee_24 e = .opposed ↔ Violated check_e42f7b6b9aee_24 e :=
  conflict_iff _ _
example : tests check_e42f7b6b9aee_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第三十五条（节选）　任何单位和个人不得乱堆乱放和露天焚烧秸秆，不得随意丢弃农药包装物、化肥包装袋、农膜等生产废弃物。
两项禁止
-/
def check_e42f7b6b9aee_35 : Branch := ⟨.bb, "", "任何单位和个人", "乱堆乱放和露天焚烧秸秆", "随意丢弃农药包装物、化肥包装袋、农膜等生产废弃物"⟩
theorem rule_e42f7b6b9aee_35 (e) :
    evaluate check_e42f7b6b9aee_35 e = .opposed ↔ Violated check_e42f7b6b9aee_35 e :=
  conflict_iff _ _
example : tests check_e42f7b6b9aee_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第八条（节选）　确需修改的，应当按照原审批程序报请批准。
分句条件义务
-/
def check_0862ef7bf1b2_8 : Branch := ⟨.d, "确需修改的", "", "按照原审批程序报请批准", ""⟩
theorem rule_0862ef7bf1b2_8 (e) :
    evaluate check_0862ef7bf1b2_8 e = .opposed ↔ Violated check_0862ef7bf1b2_8 e :=
  conflict_iff _ _
example : tests check_0862ef7bf1b2_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第十八条（节选）　常务委员会组成人员因病或者其他特殊原因不能出席会议的，应当向常务委员会主任请假；
分句条件义务
-/
def check_8c9aadab148a_18 : Branch := ⟨.d, "常务委员会组成人员因病或者其他特殊原因不能出席会议的", "", "向常务委员会主任请假", ""⟩
theorem rule_8c9aadab148a_18 (e) :
    evaluate check_8c9aadab148a_18 e = .opposed ↔ Violated check_8c9aadab148a_18 e :=
  conflict_iff _ _
example : tests check_8c9aadab148a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第四十五条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_8c9aadab148a_45 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_8c9aadab148a_45 (e) :
    evaluate check_8c9aadab148a_45 e = .opposed ↔ Violated check_8c9aadab148a_45 e :=
  conflict_iff _ _
example : tests check_8c9aadab148a_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第六十三条（节选）　代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名；
分句条件义务
-/
def check_7984eee300de_63 : Branch := ⟨.d, "代表要求在大会全体会议上发言的", "", "在会前向大会秘书处报名", ""⟩
theorem rule_7984eee300de_63 (e) :
    evaluate check_7984eee300de_63 e = .opposed ↔ Violated check_7984eee300de_63 e :=
  conflict_iff _ _
example : tests check_7984eee300de_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第七十条（节选）　整改情况的报告在代表大会会议或者常务委员会会议上仍未获得批准的，提出该报告的机关的主要负责人应当辞职。
分句条件义务
-/
def check_7984eee300de_70 : Branch := ⟨.d, "整改情况的报告在代表大会会议或者常务委员会会议上仍未获得批准的", "提出该报告的机关的主要负责人", "辞职", ""⟩
theorem rule_7984eee300de_70 (e) :
    evaluate check_7984eee300de_70 e = .opposed ↔ Violated check_7984eee300de_70 e :=
  conflict_iff _ _
example : tests check_7984eee300de_70 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第三十四条（节选）　不列入会议议程的，应当向提案人说明，并向常务委员会报告。
条件下的两项义务
-/
def check_d7404f1a78c8_34 : Branch := ⟨.dd, "不列入会议议程的", "", "向提案人说明", "向常务委员会报告"⟩
theorem rule_d7404f1a78c8_34 (e) :
    evaluate check_d7404f1a78c8_34 e = .opposed ↔ Violated check_d7404f1a78c8_34 e :=
  conflict_iff _ _
example : tests check_d7404f1a78c8_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第五十四条（节选）　不提请常务委员会会议审议的，应当向提出修正案的组成人员说明，并向常务委员会会议报告。
条件下的两项义务
-/
def check_d7404f1a78c8_54 : Branch := ⟨.dd, "不提请常务委员会会议审议的", "", "向提出修正案的组成人员说明", "向常务委员会会议报告"⟩
theorem rule_d7404f1a78c8_54 (e) :
    evaluate check_d7404f1a78c8_54 e = .opposed ↔ Violated check_d7404f1a78c8_54 e :=
  conflict_iff _ _
example : tests check_d7404f1a78c8_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第二十条（节选）　确需变更的，应当依照原审批程序重新报批。
分句条件义务
-/
def check_67704c2485db_20 : Branch := ⟨.d, "确需变更的", "", "依照原审批程序重新报批", ""⟩
theorem rule_67704c2485db_20 (e) :
    evaluate check_67704c2485db_20 e = .opposed ↔ Violated check_67704c2485db_20 e :=
  conflict_iff _ _
example : tests check_67704c2485db_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第二十六条（节选）　政府部门征用商业广告设施发布公益广告的，应当依法给予补偿；
分句条件义务
-/
def check_67704c2485db_26 : Branch := ⟨.d, "政府部门征用商业广告设施发布公益广告的", "", "依法给予补偿", ""⟩
theorem rule_67704c2485db_26 (e) :
    evaluate check_67704c2485db_26 e = .opposed ↔ Violated check_67704c2485db_26 e :=
  conflict_iff _ _
example : tests check_67704c2485db_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第三十条（节选）　当店面招牌底边距地面高度净空高度小于2米时，不得设置LED走字屏；
分句条件禁止
-/
def check_67704c2485db_30 : Branch := ⟨.b, "当店面招牌底边距地面高度净空高度小于2米时", "", "设置LED走字屏", ""⟩
theorem rule_67704c2485db_30 (e) :
    evaluate check_67704c2485db_30 e = .opposed ↔ Violated check_67704c2485db_30 e :=
  conflict_iff _ _
example : tests check_67704c2485db_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第十九条（节选）　温泉民宿经营者应当依据生产经营成本和市场供求状况合理定价，不得利用价格手段侵犯消费者和其他经营者的合法权益、扰乱市场价格秩序。
义务与禁止
-/
def check_f3026c79a05e_19 : Branch := ⟨.db, "", "温泉民宿经营者", "依据生产经营成本和市场供求状况合理定价", "利用价格手段侵犯消费者和其他经营者的合法权益、扰乱市场价格秩序"⟩
theorem rule_f3026c79a05e_19 (e) :
    evaluate check_f3026c79a05e_19 e = .opposed ↔ Violated check_f3026c79a05e_19 e :=
  conflict_iff _ _
example : tests check_f3026c79a05e_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第三十五条（节选）　充电设施运营管理单位应当公示充电和服务价格，不得收取任何未经公示的费用。
义务与禁止
-/
def check_b9a31a5a3abc_35 : Branch := ⟨.db, "", "充电设施运营管理单位", "公示充电和服务价格", "收取任何未经公示的费用"⟩
theorem rule_b9a31a5a3abc_35 (e) :
    evaluate check_b9a31a5a3abc_35 e = .opposed ↔ Violated check_b9a31a5a3abc_35 e :=
  conflict_iff _ _
example : tests check_b9a31a5a3abc_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第三十七条（节选）　对不听劝阻、制止的，应当及时向消防救援机构或者公安机关举报。
分句条件义务
-/
def check_b9a31a5a3abc_37 : Branch := ⟨.d, "对不听劝阻、制止的", "", "及时向消防救援机构或者公安机关举报", ""⟩
theorem rule_b9a31a5a3abc_37 (e) :
    evaluate check_b9a31a5a3abc_37 e = .opposed ↔ Violated check_b9a31a5a3abc_37 e :=
  conflict_iff _ _
example : tests check_b9a31a5a3abc_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第十四条（节选）　因气象、地质等自然灾害造成长城出现安全隐患的，长城所在地县（市、区）人民政府应当立即采取保护措施，并及时向市文物主管部门报告。
条件下的两项义务
-/
def check_b2f38f12b7e2_14 : Branch := ⟨.dd, "因气象、地质等自然灾害造成长城出现安全隐患的", "长城所在地县（市、区）人民政府", "立即采取保护措施", "及时向市文物主管部门报告"⟩
theorem rule_b2f38f12b7e2_14 (e) :
    evaluate check_b2f38f12b7e2_14 e = .opposed ↔ Violated check_b2f38f12b7e2_14 e :=
  conflict_iff _ _
example : tests check_b2f38f12b7e2_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
