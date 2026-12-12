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

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第七条（节选）　专业经营单位不得强制物业服务人代收有关费用，不得因物业服务人或者其他管理人拒绝代收而停止提供服务。
两项禁止
-/
def check_a5538cdc7801_7 : Branch := ⟨.bb, "", "专业经营单位", "强制物业服务人代收有关费用", "因物业服务人或者其他管理人拒绝代收而停止提供服务"⟩
theorem rule_a5538cdc7801_7 (e) :
    evaluate check_a5538cdc7801_7 e = .opposed ↔ Violated check_a5538cdc7801_7 e :=
  conflict_iff _ _
example : tests check_a5538cdc7801_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第十五条（节选）　给业主造成经济损失的，建设单位应当依法承担赔偿责任。
分句条件义务
-/
def check_a5538cdc7801_15 : Branch := ⟨.d, "给业主造成经济损失的", "建设单位", "依法承担赔偿责任", ""⟩
theorem rule_a5538cdc7801_15 (e) :
    evaluate check_a5538cdc7801_15 e = .opposed ↔ Violated check_a5538cdc7801_15 e :=
  conflict_iff _ _
example : tests check_a5538cdc7801_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第三十二条（节选）　发现安全隐患无法处理的，应当及时告知相关专业部门，并发出警示；
条件下的两项义务
-/
def check_a5538cdc7801_32 : Branch := ⟨.dd, "发现安全隐患无法处理的", "", "及时告知相关专业部门", "发出警示"⟩
theorem rule_a5538cdc7801_32 (e) :
    evaluate check_a5538cdc7801_32 e = .opposed ↔ Violated check_a5538cdc7801_32 e :=
  conflict_iff _ _
example : tests check_a5538cdc7801_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第三十六条（节选）　人民防空工程平时用作停车位的，应当向全体业主开放，不得将停车位出售、附赠。
条件下的义务与禁止
-/
def check_a5538cdc7801_36 : Branch := ⟨.db, "人民防空工程平时用作停车位的", "", "向全体业主开放", "将停车位出售、附赠"⟩
theorem rule_a5538cdc7801_36 (e) :
    evaluate check_a5538cdc7801_36 e = .opposed ↔ Violated check_a5538cdc7801_36 e :=
  conflict_iff _ _
example : tests check_a5538cdc7801_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
