import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第七条（节选）　民宿在建筑设计、空间布局、装修装饰、景观营造等方面，应当体现地域特色文化，保持房屋建筑与当地风貌、历史格局、景观环境相协调。
主语或事项与履行记录
-/
def check_49f3d306932f_7 : Rule :=
  ⟨"民宿在建筑设计、空间布局、装修装饰、景观营造等方面，", .subject, "应当体现地域特色文化，保持房屋建筑与当地风貌、历史格局、景观环境相协调"⟩
theorem rule_49f3d306932f_7 (e : Evidence) :
    review check_49f3d306932f_7 e = .supports ↔ e.scope check_49f3d306932f_7.lead = .yes ∧
      e.subject check_49f3d306932f_7.lead = .yes ∧ frameMatches check_49f3d306932f_7 e = .yes ∧ e.excepted = .no ∧
      found check_49f3d306932f_7 e true = true ∧ found check_49f3d306932f_7 e false = false :=
  support_iff check_49f3d306932f_7 e
example : tests check_49f3d306932f_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
