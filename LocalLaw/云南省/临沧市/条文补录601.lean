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

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第十九条（节选）　未纳入公益林但符合公益林区划界定条件的，应当有计划逐步纳入公益林区划，并给予补偿。
条件下的两项义务
-/
def check_48c4a5102875_19 : Branch := ⟨.dd, "未纳入公益林但符合公益林区划界定条件的", "", "有计划逐步纳入公益林区划", "给予补偿"⟩
theorem rule_48c4a5102875_19 (e) :
    evaluate check_48c4a5102875_19 e = .opposed ↔ Violated check_48c4a5102875_19 e :=
  conflict_iff _ _
example : tests check_48c4a5102875_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第三十二条（节选）　单位和个人经许可从南汀河流域河道取用水的，应当按照规定同步设计、建设、使用生态流量下泄设施，保证下泄流量不低于多年平均流量的10%。
分句条件义务
-/
def check_48c4a5102875_32 : Branch := ⟨.d, "单位和个人经许可从南汀河流域河道取用水的", "", "按照规定同步设计、建设、使用生态流量下泄设施，保证下泄流量不低于多年平均流量的10%", ""⟩
theorem rule_48c4a5102875_32 (e) :
    evaluate check_48c4a5102875_32 e = .opposed ↔ Violated check_48c4a5102875_32 e :=
  conflict_iff _ _
example : tests check_48c4a5102875_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第二十五条（节选）　化粪池发生阻塞、外溢的，责任人应当及时清理、疏通；
分句条件义务
-/
def check_8ddda9670c42_25 : Branch := ⟨.d, "化粪池发生阻塞、外溢的", "责任人", "及时清理、疏通", ""⟩
theorem rule_8ddda9670c42_25 (e) :
    evaluate check_8ddda9670c42_25 e = .opposed ↔ Violated check_8ddda9670c42_25 e :=
  conflict_iff _ _
example : tests check_8ddda9670c42_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第九条（节选）　市、县（区）人民政府及其有关行政主管部门应当严格依照城市绿地系统规划保护绿化成果，不得随意更换绿化乔木及调整绿化区域和减少绿地面积。
义务与禁止
-/
def check_977cd93c1be2_9 : Branch := ⟨.db, "", "市、县（区）人民政府及其有关行政主管部门", "严格依照城市绿地系统规划保护绿化成果", "随意更换绿化乔木及调整绿化区域和减少绿地面积"⟩
theorem rule_977cd93c1be2_9 (e) :
    evaluate check_977cd93c1be2_9 e = .opposed ↔ Violated check_977cd93c1be2_9 e :=
  conflict_iff _ _
example : tests check_977cd93c1be2_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第十九条（节选）　养护管理主体发生变更的，应当办理变更移交手续；
分句条件义务
-/
def check_977cd93c1be2_19 : Branch := ⟨.d, "养护管理主体发生变更的", "", "办理变更移交手续", ""⟩
theorem rule_977cd93c1be2_19 (e) :
    evaluate check_977cd93c1be2_19 e = .opposed ↔ Violated check_977cd93c1be2_19 e :=
  conflict_iff _ _
example : tests check_977cd93c1be2_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文节选
第九条（节选）　在烹饪、制作食品时，应当规范穿戴清洁的工作衣、帽和佩戴清洁口罩；
分句条件义务
-/
def check_15836e2851bd_9 : Branch := ⟨.d, "在烹饪、制作食品时", "", "规范穿戴清洁的工作衣、帽和佩戴清洁口罩", ""⟩
theorem rule_15836e2851bd_9 (e) :
    evaluate check_15836e2851bd_9 e = .opposed ↔ Violated check_15836e2851bd_9 e :=
  conflict_iff _ _
example : tests check_15836e2851bd_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第十二条（节选）　确因公共利益、自然环境发生变化等需要调整的，应当对调整的必要性和可行性组织论证，并按照有关规定报批。
条件下的两项义务
-/
def check_4911e91e39dc_12 : Branch := ⟨.dd, "确因公共利益、自然环境发生变化等需要调整的", "", "对调整的必要性和可行性组织论证", "按照有关规定报批"⟩
theorem rule_4911e91e39dc_12 (e) :
    evaluate check_4911e91e39dc_12 e = .opposed ↔ Violated check_4911e91e39dc_12 e :=
  conflict_iff _ _
example : tests check_4911e91e39dc_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第十五条（节选）　已种植的，应当逐步退出。
分句条件义务
-/
def check_4911e91e39dc_15 : Branch := ⟨.d, "已种植的", "", "逐步退出", ""⟩
theorem rule_4911e91e39dc_15 (e) :
    evaluate check_4911e91e39dc_15 e = .opposed ↔ Violated check_4911e91e39dc_15 e :=
  conflict_iff _ _
example : tests check_4911e91e39dc_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
