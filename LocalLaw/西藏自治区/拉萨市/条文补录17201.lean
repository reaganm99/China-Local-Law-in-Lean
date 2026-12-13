import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第十九条（节选）　盲人、肢体重残人士等申请办理饲养导盲犬等扶助犬登记的，还应当提供公安机关要求提供的其他材料。
明确要求的前件与履行记录
-/
def check_d62ee5de5ed7_19 : Rule :=
  ⟨"盲人、肢体重残人士等申请办理饲养导盲犬等扶助犬登记的，还", .condition, "应当提供公安机关要求提供的其他材料"⟩
theorem rule_d62ee5de5ed7_19 (e : Evidence) :
    review check_d62ee5de5ed7_19 e = .supports ↔ e.scope check_d62ee5de5ed7_19.lead = .yes ∧
      e.subject check_d62ee5de5ed7_19.lead = .yes ∧ frameMatches check_d62ee5de5ed7_19 e = .yes ∧ e.excepted = .no ∧
      found check_d62ee5de5ed7_19 e true = true ∧ found check_d62ee5de5ed7_19 e false = false :=
  support_iff check_d62ee5de5ed7_19 e
example : tests check_d62ee5de5ed7_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第十条（节选）　市人民代表大会专门委员会、市人民代表大会常务委员会工作机构、市人民政府各部门提出立法规划建议项目的，应当同时提交制定地方性法规建议书，其内容主要包括制定或者修改地方性法规的名称、立法必要性，需要解决的主要问题和拟采取的对策及其可行性；
明确要求的前件与履行记录
-/
def check_44fe35306cd6_10 : Rule :=
  ⟨"市人民代表大会专门委员会、市人民代表大会常务委员会工作机构、市人民政府各部门提出立法规划建议项目的，", .condition, "应当同时提交制定地方性法规建议书，其内容主要包括制定或者修改地方性法规的名称、立法必要性，需要解决的主要问题和拟采取的对策及其可行性"⟩
theorem rule_44fe35306cd6_10 (e : Evidence) :
    review check_44fe35306cd6_10 e = .supports ↔ e.scope check_44fe35306cd6_10.lead = .yes ∧
      e.subject check_44fe35306cd6_10.lead = .yes ∧ frameMatches check_44fe35306cd6_10 e = .yes ∧ e.excepted = .no ∧
      found check_44fe35306cd6_10 e true = true ∧ found check_44fe35306cd6_10 e false = false :=
  support_iff check_44fe35306cd6_10 e
example : tests check_44fe35306cd6_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
