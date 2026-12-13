import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第四十八条（节选）　经现场查勘后发现确有房屋安全隐患的，应当告知房屋安全责任人委托房屋安全鉴定单位进行房屋安全鉴定；
明确要求的前件与履行记录
-/
def check_60382a2061a4_48 : Rule :=
  ⟨"经现场查勘后发现确有房屋安全隐患的，", .condition, "应当告知房屋安全责任人委托房屋安全鉴定单位进行房屋安全鉴定"⟩
theorem rule_60382a2061a4_48 (e : Evidence) :
    review check_60382a2061a4_48 e = .supports ↔ e.scope check_60382a2061a4_48.lead = .yes ∧
      e.subject check_60382a2061a4_48.lead = .yes ∧ frameMatches check_60382a2061a4_48 e = .yes ∧ e.excepted = .no ∧
      found check_60382a2061a4_48 e true = true ∧ found check_60382a2061a4_48 e false = false :=
  support_iff check_60382a2061a4_48 e
example : tests check_60382a2061a4_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第二十一条（节选）　农业、海洋和渔业等行政管理部门应当鼓励、引导湿地及其周边区域的农业、渔业生产者发展生态农业，指导其科学、合理施用化肥和饲料，使用高效、低毒、低残留的农药，科学处置农用薄膜、农药包装物、捕捞渔具等农业废弃物，防止湿地生态环境污染和生态功能退化。
明确要求的主语或事项与履行记录
-/
def check_0ce9a4b9a5e4_21 : Rule :=
  ⟨"农业、海洋和渔业等行政管理部门", .subject, "应当鼓励、引导湿地及其周边区域的农业、渔业生产者发展生态农业，指导其科学、合理施用化肥和饲料，使用高效、低毒、低残留的农药，科学处置农用薄膜、农药包装物、捕捞渔具等农业废弃物，防止湿地生态环境污染和生态功能退化"⟩
theorem rule_0ce9a4b9a5e4_21 (e : Evidence) :
    review check_0ce9a4b9a5e4_21 e = .supports ↔ e.scope check_0ce9a4b9a5e4_21.lead = .yes ∧
      e.subject check_0ce9a4b9a5e4_21.lead = .yes ∧ frameMatches check_0ce9a4b9a5e4_21 e = .yes ∧ e.excepted = .no ∧
      found check_0ce9a4b9a5e4_21 e true = true ∧ found check_0ce9a4b9a5e4_21 e false = false :=
  support_iff check_0ce9a4b9a5e4_21 e
example : tests check_0ce9a4b9a5e4_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
