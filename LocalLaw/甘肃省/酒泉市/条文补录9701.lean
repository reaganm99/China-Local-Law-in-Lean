import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第二十九条（节选）　常务委员会会议审议法规案时，应当邀请有关的全国、省、市人民代表大会代表、市人民代表大会常务委员会立法顾问、立法联系点负责人列席会议。
应为事项正反记录核对
-/
def check_c3732a083d8c_29 : Rule :=
  ⟨"常务委员会会议审议法规案时，", .duty, "邀请有关的全国、省、市人民代表大会代表、市人民代表大会常务委员会立法顾问、立法联系点负责人列席会议"⟩
theorem rule_c3732a083d8c_29 (e : Evidence) :
    (review check_c3732a083d8c_29 e = present check_c3732a083d8c_29.mode ↔ eligible check_c3732a083d8c_29 e ∧
      e.confirms check_c3732a083d8c_29.conduct = .yes ∧ e.refutes check_c3732a083d8c_29.conduct = .no) ∧
    (review check_c3732a083d8c_29 e = absent check_c3732a083d8c_29.mode ↔ eligible check_c3732a083d8c_29 e ∧
      e.confirms check_c3732a083d8c_29.conduct = .no ∧ e.refutes check_c3732a083d8c_29.conduct = .yes) ∧
    (review check_c3732a083d8c_29 e = .conflict ↔ eligible check_c3732a083d8c_29 e ∧
      e.confirms check_c3732a083d8c_29.conduct = .yes ∧ e.refutes check_c3732a083d8c_29.conduct = .yes) :=
  outcomes check_c3732a083d8c_29 e
example : tests check_c3732a083d8c_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第十五条（节选）　医务工作者应当遵守职业准则，关心、爱护患者，尊重患者的知情同意权，保护患者隐私，维护患者合法权益。
应为事项正反记录核对
-/
def check_59343dd7948c_15 : Rule :=
  ⟨"医务工作者", .duty, "遵守职业准则，关心、爱护患者，尊重患者的知情同意权，保护患者隐私，维护患者合法权益"⟩
theorem rule_59343dd7948c_15 (e : Evidence) :
    (review check_59343dd7948c_15 e = present check_59343dd7948c_15.mode ↔ eligible check_59343dd7948c_15 e ∧
      e.confirms check_59343dd7948c_15.conduct = .yes ∧ e.refutes check_59343dd7948c_15.conduct = .no) ∧
    (review check_59343dd7948c_15 e = absent check_59343dd7948c_15.mode ↔ eligible check_59343dd7948c_15 e ∧
      e.confirms check_59343dd7948c_15.conduct = .no ∧ e.refutes check_59343dd7948c_15.conduct = .yes) ∧
    (review check_59343dd7948c_15 e = .conflict ↔ eligible check_59343dd7948c_15 e ∧
      e.confirms check_59343dd7948c_15.conduct = .yes ∧ e.refutes check_59343dd7948c_15.conduct = .yes) :=
  outcomes check_59343dd7948c_15 e
example : tests check_59343dd7948c_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
