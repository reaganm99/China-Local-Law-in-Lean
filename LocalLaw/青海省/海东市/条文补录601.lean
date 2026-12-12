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

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第二十六条（节选）　乡村旅游经营者经营索道、玻璃栈道、滑雪、滑草、水上、高空、登山等项目的，应当事先向旅游者做出安全说明和明确警示，并采取相应的安全保障措施。
条件下的两项义务
-/
def check_63da0db82e1a_26 : Branch := ⟨.dd, "乡村旅游经营者经营索道、玻璃栈道、滑雪、滑草、水上、高空、登山等项目的", "", "事先向旅游者做出安全说明和明确警示", "采取相应的安全保障措施"⟩
theorem rule_63da0db82e1a_26 (e) :
    evaluate check_63da0db82e1a_26 e = .opposed ↔ Violated check_63da0db82e1a_26 e :=
  conflict_iff _ _
example : tests check_63da0db82e1a_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第二十五条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_64a97f9c26ef_25 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_64a97f9c26ef_25 (e) :
    evaluate check_64a97f9c26ef_25 e = .opposed ↔ Violated check_64a97f9c26ef_25 e :=
  conflict_iff _ _
example : tests check_64a97f9c26ef_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第二十六条（节选）　任何单位和个人不得在城市绿地内擅自搭建房屋，不得侵占、损坏树木、花草、雕塑和其他景观设施。
两项禁止
-/
def check_acc75c4018f7_26 : Branch := ⟨.bb, "", "任何单位和个人", "在城市绿地内擅自搭建房屋", "侵占、损坏树木、花草、雕塑和其他景观设施"⟩
theorem rule_acc75c4018f7_26 (e) :
    evaluate check_acc75c4018f7_26 e = .opposed ↔ Violated check_acc75c4018f7_26 e :=
  conflict_iff _ _
example : tests check_acc75c4018f7_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第三十一条（节选）　确需夜间作业的，应当有住房和城乡建设主管部门的证明，并公告附近居民。
条件下的两项义务
-/
def check_acc75c4018f7_31 : Branch := ⟨.dd, "确需夜间作业的", "", "有住房和城乡建设主管部门的证明", "公告附近居民"⟩
theorem rule_acc75c4018f7_31 (e) :
    evaluate check_acc75c4018f7_31 e = .opposed ↔ Violated check_acc75c4018f7_31 e :=
  conflict_iff _ _
example : tests check_acc75c4018f7_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第四十四条（节选）　村（居）民自宰自食畜禽的，应当对宰杀形成的废弃物进行科学处置，防止污染环境。
分句条件义务
-/
def check_acc75c4018f7_44 : Branch := ⟨.d, "村（居）民自宰自食畜禽的", "", "对宰杀形成的废弃物进行科学处置，防止污染环境", ""⟩
theorem rule_acc75c4018f7_44 (e) :
    evaluate check_acc75c4018f7_44 e = .opposed ↔ Violated check_acc75c4018f7_44 e :=
  conflict_iff _ _
example : tests check_acc75c4018f7_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第二十一条（节选）　在经营活动中发现金融消费者可能涉及非法金融活动的，应当依法履行风险提示义务。
分句条件义务
-/
def check_f044ec505346_21 : Branch := ⟨.d, "在经营活动中发现金融消费者可能涉及非法金融活动的", "", "依法履行风险提示义务", ""⟩
theorem rule_f044ec505346_21 (e) :
    evaluate check_f044ec505346_21 e = .opposed ↔ Violated check_f044ec505346_21 e :=
  conflict_iff _ _
example : tests check_f044ec505346_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第二十条（节选）　确需变更的，应当由主管部门依照法定程序进行。
分句条件义务
-/
def check_1d37096abfea_20 : Branch := ⟨.d, "确需变更的", "", "由主管部门依照法定程序进行", ""⟩
theorem rule_1d37096abfea_20 (e) :
    evaluate check_1d37096abfea_20 e = .opposed ↔ Violated check_1d37096abfea_20 e :=
  conflict_iff _ _
example : tests check_1d37096abfea_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第三十二条（节选）　监测结果影响公众健康和环境安全的，应当依法公布预警信息，并及时进行整治。
条件下的两项义务
-/
def check_bb8826a2bb84_32 : Branch := ⟨.dd, "监测结果影响公众健康和环境安全的", "", "依法公布预警信息", "及时进行整治"⟩
theorem rule_bb8826a2bb84_32 (e) :
    evaluate check_bb8826a2bb84_32 e = .opposed ↔ Violated check_bb8826a2bb84_32 e :=
  conflict_iff _ _
example : tests check_bb8826a2bb84_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
