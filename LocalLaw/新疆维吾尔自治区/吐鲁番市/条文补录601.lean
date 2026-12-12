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

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第三十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_6a70113aa015_30 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_6a70113aa015_30 (e) :
    evaluate check_6a70113aa015_30 e = .opposed ↔ Violated check_6a70113aa015_30 e :=
  conflict_iff _ _
example : tests check_6a70113aa015_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第十八条（节选）　防汛抗旱指挥部发布解除旱情应急响应后，应当立即关停已启用的抗旱应急井。
分句条件义务
-/
def check_ae5f29ab3957_18 : Branch := ⟨.d, "防汛抗旱指挥部发布解除旱情应急响应后", "", "立即关停已启用的抗旱应急井", ""⟩
theorem rule_ae5f29ab3957_18 (e) :
    evaluate check_ae5f29ab3957_18 e = .opposed ↔ Violated check_ae5f29ab3957_18 e :=
  conflict_iff _ _
example : tests check_ae5f29ab3957_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第十二条（节选）　收购废旧物品的经营者应当保持收购场所整洁，不得乱堆乱放、焚烧废旧物品。
义务与禁止
-/
def check_e4f296a0cd49_12 : Branch := ⟨.db, "", "收购废旧物品的经营者", "保持收购场所整洁", "乱堆乱放、焚烧废旧物品"⟩
theorem rule_e4f296a0cd49_12 (e) :
    evaluate check_e4f296a0cd49_12 e = .opposed ↔ Violated check_e4f296a0cd49_12 e :=
  conflict_iff _ _
example : tests check_e4f296a0cd49_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第九条（节选）　市、区（县）气象主管机构所属的气象台站发布高级别大风预警信号的，应当同时叫应本级人民政府、有关部门；
分句条件义务
-/
def check_afc1b4cfc2f7_9 : Branch := ⟨.d, "市、区（县）气象主管机构所属的气象台站发布高级别大风预警信号的", "", "同时叫应本级人民政府、有关部门", ""⟩
theorem rule_afc1b4cfc2f7_9 (e) :
    evaluate check_afc1b4cfc2f7_9 e = .opposed ↔ Violated check_afc1b4cfc2f7_9 e :=
  conflict_iff _ _
example : tests check_afc1b4cfc2f7_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第十三条（节选）　大风灾害应急响应启动后，重点区域的公安机关应当采取车辆限行、道路封闭等交通管制措施；
分句条件义务
-/
def check_afc1b4cfc2f7_13 : Branch := ⟨.d, "大风灾害应急响应启动后", "重点区域的公安机关", "采取车辆限行、道路封闭等交通管制措施", ""⟩
theorem rule_afc1b4cfc2f7_13 (e) :
    evaluate check_afc1b4cfc2f7_13 e = .opposed ↔ Violated check_afc1b4cfc2f7_13 e :=
  conflict_iff _ _
example : tests check_afc1b4cfc2f7_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第十九条（节选）　葡萄干网络交易第三方平台提供者发现入网葡萄干经营者有违反食品安全管理法规的，应当及时制止并立即报告所在地区（县）市场监督管理部门；
分句条件义务
-/
def check_c22d4a6dd07b_19 : Branch := ⟨.d, "葡萄干网络交易第三方平台提供者发现入网葡萄干经营者有违反食品安全管理法规的", "", "及时制止并立即报告所在地区（县）市场监督管理部门", ""⟩
theorem rule_c22d4a6dd07b_19 (e) :
    evaluate check_c22d4a6dd07b_19 e = .opposed ↔ Violated check_c22d4a6dd07b_19 e :=
  conflict_iff _ _
example : tests check_c22d4a6dd07b_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
