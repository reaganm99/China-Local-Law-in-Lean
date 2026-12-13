import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第二十二条（节选）　因调动、辞职、退职、退休等原因终止、解除劳动关系离开原单位的人员，在离职离岗前，应当向原单位归还已经完成或者尚在进行的与职务发明创造有关的实验材料、试验记录、样品样机以及其他尚未对外公开的技术资料等。
事项发生阶段核对
-/
def check_511dfeb2afa4_22 : Rule :=
  ⟨"因调动、辞职、退职、退休等原因终止、解除劳动关系离开原单位的人员，在离职离岗", .before, "", .duty, "向原单位归还已经完成或者尚在进行的与职务发明创造有关的实验材料、试验记录、样品样机以及其他尚未对外公开的技术资料等"⟩
theorem rule_511dfeb2afa4_22 (e : Evidence) :
    (review check_511dfeb2afa4_22 e = .missing ∨ review check_511dfeb2afa4_22 e = .prohibited) ↔
    conflict check_511dfeb2afa4_22 e := conflict_iff check_511dfeb2afa4_22 e
example : tests check_511dfeb2afa4_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第七十六条（节选）　代表在大会全体会议上发言的，每人可以发言两次。
条件与规范方向核对
-/
def check_d46332588422_76 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次"⟩
theorem rule_d46332588422_76 (e : Evidence) :
    (review check_d46332588422_76 e = .missing ∨ review check_d46332588422_76 e = .prohibited) ↔
    conflict check_d46332588422_76 e := conflict_iff check_d46332588422_76 e
example : tests check_d46332588422_76 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第三十五条（节选）　车辆在运行中出现故障不能继续运营的，驾驶员应当向乘客说明情况，并安排乘客免费转乘同线路后续车辆或者另调派车辆。
条件与规范方向核对
-/
def check_843d252c2bb0_35 : Rule :=
  ⟨"车辆在运行中出现故障不能继续运营", .condition, "驾驶员", .duty, "向乘客说明情况，并安排乘客免费转乘同线路后续车辆或者另调派车辆"⟩
theorem rule_843d252c2bb0_35 (e : Evidence) :
    (review check_843d252c2bb0_35 e = .missing ∨ review check_843d252c2bb0_35 e = .prohibited) ↔
    conflict check_843d252c2bb0_35 e := conflict_iff check_843d252c2bb0_35 e
example : tests check_843d252c2bb0_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第三十二条（节选）　土地（草场、林地）承包期内，农村牧区妇女结婚，在新居住地未取得承包地（草场、林地）的，原集体经济组织不得收回其原承包地（草场、林地）；
条件与规范方向核对
-/
def check_a0e9d924ed5c_32 : Rule :=
  ⟨"土地（草场、林地）承包期内，农村牧区妇女结婚，在新居住地未取得承包地（草场、林地）", .condition, "原集体经济组织", .ban, "收回其原承包地（草场、林地）"⟩
theorem rule_a0e9d924ed5c_32 (e : Evidence) :
    (review check_a0e9d924ed5c_32 e = .missing ∨ review check_a0e9d924ed5c_32 e = .prohibited) ↔
    conflict check_a0e9d924ed5c_32 e := conflict_iff check_a0e9d924ed5c_32 e
example : tests check_a0e9d924ed5c_32 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第三十八条（节选）　双方不能同时到场的，一方须持有另一方的委托书，相关登记机关查证属实的，应当予以办理。
条件与规范方向核对
-/
def check_a0e9d924ed5c_38 : Rule :=
  ⟨"双方不能同时到场的，一方须持有另一方的委托书，相关登记机关查证属实", .condition, "", .duty, "予以办理"⟩
theorem rule_a0e9d924ed5c_38 (e : Evidence) :
    (review check_a0e9d924ed5c_38 e = .missing ∨ review check_a0e9d924ed5c_38 e = .prohibited) ↔
    conflict check_a0e9d924ed5c_38 e := conflict_iff check_a0e9d924ed5c_38 e
example : tests check_a0e9d924ed5c_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第十八条（节选）　有独立生活能力的成年子女要求老年人经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_a54a85d9a01c_18 : Rule :=
  ⟨"有独立生活能力的成年子女要求老年人经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_a54a85d9a01c_18 (e : Evidence) :
    (review check_a54a85d9a01c_18 e = .missing ∨ review check_a54a85d9a01c_18 e = .prohibited) ↔
    conflict check_a54a85d9a01c_18 e := conflict_iff check_a54a85d9a01c_18 e
example : tests check_a54a85d9a01c_18 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第九条（节选）　已有的饮用水水源不符合国家有关水质标准等要求，并且不能保障供水安全的，应当重新确定饮用水水源。
条件与规范方向核对
-/
def check_bf934df222ff_9 : Rule :=
  ⟨"已有的饮用水水源不符合国家有关水质标准等要求，并且不能保障供水安全", .condition, "", .duty, "重新确定饮用水水源"⟩
theorem rule_bf934df222ff_9 (e : Evidence) :
    (review check_bf934df222ff_9 e = .missing ∨ review check_bf934df222ff_9 e = .prohibited) ↔
    conflict check_bf934df222ff_9 e := conflict_iff check_bf934df222ff_9 e
example : tests check_bf934df222ff_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
