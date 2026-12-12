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

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第四十九条（节选）　建设单位无法通知施工单位或者施工单位未按照约定进行保修的，建设单位应当另行委托其他单位保修，并书面告知物业服务企业。
条件下的两项义务
-/
def check_dab41733de86_49 : Branch := ⟨.dd, "建设单位无法通知施工单位或者施工单位未按照约定进行保修的", "建设单位", "另行委托其他单位保修", "书面告知物业服务企业"⟩
theorem rule_dab41733de86_49 (e) :
    evaluate check_dab41733de86_49 e = .opposed ↔ Violated check_dab41733de86_49 e :=
  conflict_iff _ _
example : tests check_dab41733de86_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第三十五条（节选）　停车泊位不足的，应当及时改建或者扩建；
分句条件义务
-/
def check_48202f8019e7_35 : Branch := ⟨.d, "停车泊位不足的", "", "及时改建或者扩建", ""⟩
theorem rule_48202f8019e7_35 (e) :
    evaluate check_48202f8019e7_35 e = .opposed ↔ Violated check_48202f8019e7_35 e :=
  conflict_iff _ _
example : tests check_48202f8019e7_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第九条（节选）　确需修改的，应当依法报请原审批机关批准或者备案。
分句条件义务
-/
def check_44669932dc69_9 : Branch := ⟨.d, "确需修改的", "", "依法报请原审批机关批准或者备案", ""⟩
theorem rule_44669932dc69_9 (e) :
    evaluate check_44669932dc69_9 e = .opposed ↔ Violated check_44669932dc69_9 e :=
  conflict_iff _ _
example : tests check_44669932dc69_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第十三条（节选）　施工结束后，应当及时清理场地，并恢复环境原貌。
条件下的两项义务
-/
def check_44669932dc69_13 : Branch := ⟨.dd, "施工结束后", "", "及时清理场地", "恢复环境原貌"⟩
theorem rule_44669932dc69_13 (e) :
    evaluate check_44669932dc69_13 e = .opposed ↔ Violated check_44669932dc69_13 e :=
  conflict_iff _ _
example : tests check_44669932dc69_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第二十八条（节选）　机动货车、工程车等重型车辆因建设需要进入风景区的，应当达到密闭化运输要求。
分句条件义务
-/
def check_44669932dc69_28 : Branch := ⟨.d, "机动货车、工程车等重型车辆因建设需要进入风景区的", "", "达到密闭化运输要求", ""⟩
theorem rule_44669932dc69_28 (e) :
    evaluate check_44669932dc69_28 e = .opposed ↔ Violated check_44669932dc69_28 e :=
  conflict_iff _ _
example : tests check_44669932dc69_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第九条（节选）　涉及灌区内县（区）管理的水利工程的，应当征求县级水行政主管部门的意见。
分句条件义务
-/
def check_0ce4f9a2b610_9 : Branch := ⟨.d, "涉及灌区内县（区）管理的水利工程的", "", "征求县级水行政主管部门的意见", ""⟩
theorem rule_0ce4f9a2b610_9 (e) :
    evaluate check_0ce4f9a2b610_9 e = .opposed ↔ Violated check_0ce4f9a2b610_9 e :=
  conflict_iff _ _
example : tests check_0ce4f9a2b610_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第二十四条（节选）　灌区内不同行政区域之间发生水事纠纷的，应当协商处理；
分句条件义务
-/
def check_0ce4f9a2b610_24 : Branch := ⟨.d, "灌区内不同行政区域之间发生水事纠纷的", "", "协商处理", ""⟩
theorem rule_0ce4f9a2b610_24 (e) :
    evaluate check_0ce4f9a2b610_24 e = .opposed ↔ Violated check_0ce4f9a2b610_24 e :=
  conflict_iff _ _
example : tests check_0ce4f9a2b610_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
