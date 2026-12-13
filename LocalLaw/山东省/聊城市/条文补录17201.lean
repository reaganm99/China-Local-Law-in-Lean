import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第三十一条（节选）　医院、公安、应急救援、消防救援、政府救助服务等机构以及车站、机场、码头需要在建（构）筑物（含裙楼）顶部设置招牌的，招牌应当为镂空形式。
明确要求的前件与履行记录
-/
def check_6686af0e959d_31 : Rule :=
  ⟨"医院、公安、应急救援、消防救援、政府救助服务等机构以及车站、机场、码头需要在建（构）筑物（含裙楼）顶部设置招牌的，招牌", .condition, "应当为镂空形式"⟩
theorem rule_6686af0e959d_31 (e : Evidence) :
    review check_6686af0e959d_31 e = .supports ↔ e.scope check_6686af0e959d_31.lead = .yes ∧
      e.subject check_6686af0e959d_31.lead = .yes ∧ frameMatches check_6686af0e959d_31 e = .yes ∧ e.excepted = .no ∧
      found check_6686af0e959d_31 e true = true ∧ found check_6686af0e959d_31 e false = false :=
  support_iff check_6686af0e959d_31 e
example : tests check_6686af0e959d_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
