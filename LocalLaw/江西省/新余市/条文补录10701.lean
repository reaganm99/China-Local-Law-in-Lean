import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第七条（节选）　乡（镇）国土空间规划、村庄规划应当从农村实际出发，尊重农村村民意愿，体现农村特色，保护和传承地方传统文化。
主语或事项与履行记录
-/
def check_62e80ebdc2cd_7 : Rule :=
  ⟨"乡（镇）国土空间规划、村庄规划", .subject, "应当从农村实际出发，尊重农村村民意愿，体现农村特色，保护和传承地方传统文化"⟩
theorem rule_62e80ebdc2cd_7 (e : Evidence) :
    review check_62e80ebdc2cd_7 e = .supports ↔ e.scope check_62e80ebdc2cd_7.lead = .yes ∧
      e.subject check_62e80ebdc2cd_7.lead = .yes ∧ frameMatches check_62e80ebdc2cd_7 e = .yes ∧ e.excepted = .no ∧
      found check_62e80ebdc2cd_7 e true = true ∧ found check_62e80ebdc2cd_7 e false = false :=
  support_iff check_62e80ebdc2cd_7 e
example : tests check_62e80ebdc2cd_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
