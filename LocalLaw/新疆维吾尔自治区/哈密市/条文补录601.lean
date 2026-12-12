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

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第三十三条（节选）　从事犬只经营、诊疗活动的，应当依法办理登记手续，并取得相关许可。
条件下的两项义务
-/
def check_057c25c95265_33 : Branch := ⟨.dd, "从事犬只经营、诊疗活动的", "", "依法办理登记手续", "取得相关许可"⟩
theorem rule_057c25c95265_33 (e) :
    evaluate check_057c25c95265_33 e = .opposed ↔ Violated check_057c25c95265_33 e :=
  conflict_iff _ _
example : tests check_057c25c95265_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第三十四条（节选）　从事犬只养殖、销售、诊疗、美容、训练、展览、表演等经营活动的，应当遵守有关法律法规规定，并接受相关部门的监督管理。
条件下的两项义务
-/
def check_057c25c95265_34 : Branch := ⟨.dd, "从事犬只养殖、销售、诊疗、美容、训练、展览、表演等经营活动的", "", "遵守有关法律法规规定", "接受相关部门的监督管理"⟩
theorem rule_057c25c95265_34 (e) :
    evaluate check_057c25c95265_34 e = .opposed ↔ Violated check_057c25c95265_34 e :=
  conflict_iff _ _
example : tests check_057c25c95265_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第四十条（节选）　养犬人领回犬只的，应当依法承担犬只收容期间发生的饲养等相应费用；
分句条件义务
-/
def check_057c25c95265_40 : Branch := ⟨.d, "养犬人领回犬只的", "", "依法承担犬只收容期间发生的饲养等相应费用", ""⟩
theorem rule_057c25c95265_40 (e) :
    evaluate check_057c25c95265_40 e = .opposed ↔ Violated check_057c25c95265_40 e :=
  conflict_iff _ _
example : tests check_057c25c95265_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第三十二条（节选）　不列入会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_0e16491dc8bb_32 : Branch := ⟨.d, "不列入会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_0e16491dc8bb_32 (e) :
    evaluate check_0e16491dc8bb_32 e = .opposed ↔ Violated check_0e16491dc8bb_32 e :=
  conflict_iff _ _
example : tests check_0e16491dc8bb_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第十九条（节选）　发现共用供热设施存在隐患的，应当及时消除；
分句条件义务
-/
def check_6b3f4aedbbce_19 : Branch := ⟨.d, "发现共用供热设施存在隐患的", "", "及时消除", ""⟩
theorem rule_6b3f4aedbbce_19 (e) :
    evaluate check_6b3f4aedbbce_19 e = .opposed ↔ Violated check_6b3f4aedbbce_19 e :=
  conflict_iff _ _
example : tests check_6b3f4aedbbce_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第二十五条（节选）　委托金融机构或者其他单位代收热费的，应当告知热用户。
分句条件义务
-/
def check_6b3f4aedbbce_25 : Branch := ⟨.d, "委托金融机构或者其他单位代收热费的", "", "告知热用户", ""⟩
theorem rule_6b3f4aedbbce_25 (e) :
    evaluate check_6b3f4aedbbce_25 e = .opposed ↔ Violated check_6b3f4aedbbce_25 e :=
  conflict_iff _ _
example : tests check_6b3f4aedbbce_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第二十七条（节选）　供热单位应当办理相应手续，不得设置限制条件拒绝办理停热或者恢复用热手续。
义务与禁止
-/
def check_6b3f4aedbbce_27 : Branch := ⟨.db, "", "供热单位", "办理相应手续", "设置限制条件拒绝办理停热或者恢复用热手续"⟩
theorem rule_6b3f4aedbbce_27 (e) :
    evaluate check_6b3f4aedbbce_27 e = .opposed ↔ Violated check_6b3f4aedbbce_27 e :=
  conflict_iff _ _
example : tests check_6b3f4aedbbce_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第十八条（节选）　公民应当文明使用网络，不得编造、发布和传播虚假信息、低俗淫秽信息以及危害国家安全、公共秩序和他人合法权益的其他信息。
义务与禁止
-/
def check_6dfdd79723ff_18 : Branch := ⟨.db, "", "公民", "文明使用网络", "编造、发布和传播虚假信息、低俗淫秽信息以及危害国家安全、公共秩序和他人合法权益的其他信息"⟩
theorem rule_6dfdd79723ff_18 (e) :
    evaluate check_6dfdd79723ff_18 e = .opposed ↔ Violated check_6dfdd79723ff_18 e :=
  conflict_iff _ _
example : tests check_6dfdd79723ff_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第十六条（节选）　严重超采区内启用应急机电井的，应当由市水行政部门批准。
分句条件义务
-/
def check_e74a124d20f1_16 : Branch := ⟨.d, "严重超采区内启用应急机电井的", "", "由市水行政部门批准", ""⟩
theorem rule_e74a124d20f1_16 (e) :
    evaluate check_e74a124d20f1_16 e = .opposed ↔ Violated check_e74a124d20f1_16 e :=
  conflict_iff _ _
example : tests check_e74a124d20f1_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第三十八条（节选）　条件不具备的，应当采用节水灌溉，并安装分级计量设施。
条件下的两项义务
-/
def check_e74a124d20f1_38 : Branch := ⟨.dd, "条件不具备的", "", "采用节水灌溉", "安装分级计量设施"⟩
theorem rule_e74a124d20f1_38 (e) :
    evaluate check_e74a124d20f1_38 e = .opposed ↔ Violated check_e74a124d20f1_38 e :=
  conflict_iff _ _
example : tests check_e74a124d20f1_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第十四条（节选）　政务服务部门不得要求经营主体提交办事服务指南之外的其他材料，不得要求申请人重复提供同一份材料。
两项禁止
-/
def check_b0f68332bc60_14 : Branch := ⟨.bb, "", "政务服务部门", "要求经营主体提交办事服务指南之外的其他材料", "要求申请人重复提供同一份材料"⟩
theorem rule_b0f68332bc60_14 (e) :
    evaluate check_b0f68332bc60_14 e = .opposed ↔ Violated check_b0f68332bc60_14 e :=
  conflict_iff _ _
example : tests check_b0f68332bc60_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
