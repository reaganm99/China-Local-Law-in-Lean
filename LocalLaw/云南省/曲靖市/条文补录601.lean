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

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第十条（节选）　已建成居住小区无养老服务设施或者现有养老服务设施未达到规划要求或者建设标准的，所在地的县（市、区）人民政府应当按照每百户不低于20平方米的标准，通过新建、改建、购置、置换、租赁等方式逐步配置。
分句条件义务
-/
def check_05e5cb713eb2_10 : Branch := ⟨.d, "已建成居住小区无养老服务设施或者现有养老服务设施未达到规划要求或者建设标准的", "所在地的县（市、区）人民政府", "按照每百户不低于20平方米的标准，通过新建、改建、购置、置换、租赁等方式逐步配置", ""⟩
theorem rule_05e5cb713eb2_10 (e) :
    evaluate check_05e5cb713eb2_10 e = .opposed ↔ Violated check_05e5cb713eb2_10 e :=
  conflict_iff _ _
example : tests check_05e5cb713eb2_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第十三条（节选）　任何单位和个人不得擅自改变养老服务设施建设用地的用途或者养老服务设施使用性质，不得侵占、损坏或者拆除养老服务设施。
两项禁止
-/
def check_05e5cb713eb2_13 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变养老服务设施建设用地的用途或者养老服务设施使用性质", "侵占、损坏或者拆除养老服务设施"⟩
theorem rule_05e5cb713eb2_13 (e) :
    evaluate check_05e5cb713eb2_13 e = .opposed ↔ Violated check_05e5cb713eb2_13 e :=
  conflict_iff _ _
example : tests check_05e5cb713eb2_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第二十四条（节选）　当事人拒绝接收或者无法直接送达当事人的，应当依照《中华人民共和国民事诉讼法》的有关规定送达。
分句条件义务
-/
def check_41f9608dc501_24 : Branch := ⟨.d, "当事人拒绝接收或者无法直接送达当事人的", "", "依照《中华人民共和国民事诉讼法》的有关规定送达", ""⟩
theorem rule_41f9608dc501_24 (e) :
    evaluate check_41f9608dc501_24 e = .opposed ↔ Violated check_41f9608dc501_24 e :=
  conflict_iff _ _
example : tests check_41f9608dc501_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第十九条（节选）　发现纠纷有可能激化的，应当及时采取预防措施。
分句条件义务
-/
def check_4a84919ae7a7_19 : Branch := ⟨.d, "发现纠纷有可能激化的", "", "及时采取预防措施", ""⟩
theorem rule_4a84919ae7a7_19 (e) :
    evaluate check_4a84919ae7a7_19 e = .opposed ↔ Violated check_4a84919ae7a7_19 e :=
  conflict_iff _ _
example : tests check_4a84919ae7a7_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第三十五条（节选）　和解协议内容不损害国家利益、社会公共利益或者他人合法权益的，行政复议机关应当准许，并终止行政复议。
条件下的两项义务
-/
def check_4a84919ae7a7_35 : Branch := ⟨.dd, "和解协议内容不损害国家利益、社会公共利益或者他人合法权益的", "行政复议机关", "准许", "终止行政复议"⟩
theorem rule_4a84919ae7a7_35 (e) :
    evaluate check_4a84919ae7a7_35 e = .opposed ↔ Violated check_4a84919ae7a7_35 e :=
  conflict_iff _ _
example : tests check_4a84919ae7a7_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第四十五条（节选）　当事人在纠纷解决过程中符合法律援助条件的，法律援助机构应当依法提供援助；
分句条件义务
-/
def check_4a84919ae7a7_45 : Branch := ⟨.d, "当事人在纠纷解决过程中符合法律援助条件的", "法律援助机构", "依法提供援助", ""⟩
theorem rule_4a84919ae7a7_45 (e) :
    evaluate check_4a84919ae7a7_45 e = .opposed ↔ Violated check_4a84919ae7a7_45 e :=
  conflict_iff _ _
example : tests check_4a84919ae7a7_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第十五条（节选）　属于可移动红色物质资源的，应当登记建档，并在符合保护要求的专门场所、设施内妥善保管。
条件下的两项义务
-/
def check_aa0101900a5b_15 : Branch := ⟨.dd, "属于可移动红色物质资源的", "", "登记建档", "在符合保护要求的专门场所、设施内妥善保管"⟩
theorem rule_aa0101900a5b_15 (e) :
    evaluate check_aa0101900a5b_15 e = .opposed ↔ Violated check_aa0101900a5b_15 e :=
  conflict_iff _ _
example : tests check_aa0101900a5b_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
