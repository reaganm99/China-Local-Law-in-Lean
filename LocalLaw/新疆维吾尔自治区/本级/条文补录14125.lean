import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第七条（节选）　任何单位和个人都有保护邮政、快递服务设施，维护邮政通信安全和畅通的义务，并有权制止、举报破坏邮政、快递服务设施和危害邮政通信安全的行为。
单位及个人监督权核对
-/
def check_2a37d639f7de_7 : Rule := ⟨.unit, "任何单位和个人都有保护邮政、快递服务设施，维护邮政通信安全和畅通的义务，并", "制止、举报破坏邮政、快递服务设施和危害邮政通信安全的行为",
    .stop, [.report], none⟩
theorem rule_2a37d639f7de_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_2a37d639f7de_7 e h a = .listed ↔ covered check_2a37d639f7de_7 e h a :=
  covered_iff check_2a37d639f7de_7 e h a
example : tests check_2a37d639f7de_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
