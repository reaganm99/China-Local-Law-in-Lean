import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第十一条（节选）　单位申请养犬登记的，应当持有单位主体资格证明、单位法定代表人身份证明、犬只狂犬病免疫证明、犬只照片及数量清单，
条件与行为同案核对
-/
def check_35e55a0b33be_11 : Rule :=
  ⟨"单位申请养犬登记", .condition, .duty, "持有单位主体资格证明、单位法定代表人身份证明、犬只狂犬病免疫证明、犬只照片及数量清单"⟩
theorem rule_35e55a0b33be_11 (e : Evidence) :
    review check_35e55a0b33be_11 e = present check_35e55a0b33be_11.mode ↔ matched check_35e55a0b33be_11 e :=
  present_iff check_35e55a0b33be_11 e
example : tests check_35e55a0b33be_11 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第十二条（节选）　个人申请养犬登记的，应当携带身份证、犬只及照片、犬只狂犬病免疫证明，
条件与行为同案核对
-/
def check_35e55a0b33be_12 : Rule :=
  ⟨"个人申请养犬登记", .condition, .duty, "携带身份证、犬只及照片、犬只狂犬病免疫证明"⟩
theorem rule_35e55a0b33be_12 (e : Evidence) :
    review check_35e55a0b33be_12 e = present check_35e55a0b33be_12.mode ↔ matched check_35e55a0b33be_12 e :=
  present_iff check_35e55a0b33be_12 e
example : tests check_35e55a0b33be_12 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
