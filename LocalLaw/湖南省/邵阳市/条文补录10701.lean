import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《邵阳市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
原文节选
第八条（节选）　传统建筑的维护修缮，应当遵循修旧如旧的原则。
主语或事项与履行记录
-/
def check_01c33a4a831a_8 : Rule :=
  ⟨"传统建筑的维护修缮，", .subject, "应当遵循修旧如旧的原则"⟩
theorem rule_01c33a4a831a_8 (e : Evidence) :
    review check_01c33a4a831a_8 e = .supports ↔ e.scope check_01c33a4a831a_8.lead = .yes ∧
      e.subject check_01c33a4a831a_8.lead = .yes ∧ frameMatches check_01c33a4a831a_8 e = .yes ∧ e.excepted = .no ∧
      found check_01c33a4a831a_8 e true = true ∧ found check_01c33a4a831a_8 e false = false :=
  support_iff check_01c33a4a831a_8 e
example : tests check_01c33a4a831a_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第十二条（节选）　村庄规划编制，应当注重对文物古迹、历史建筑、古树名木及具有地域文化特色的建（构）筑物等的规划保护，推行使用乡土化、生态化、民族化的建筑材料和建筑工艺，保持建筑风格、色彩与乡村地域风貌相协调，体现村庄特色。
主语或事项与履行记录
-/
def check_d61771679628_12 : Rule :=
  ⟨"村庄规划编制，", .subject, "应当注重对文物古迹、历史建筑、古树名木及具有地域文化特色的建（构）筑物等的规划保护，推行使用乡土化、生态化、民族化的建筑材料和建筑工艺，保持建筑风格、色彩与乡村地域风貌相协调，体现村庄特色"⟩
theorem rule_d61771679628_12 (e : Evidence) :
    review check_d61771679628_12 e = .supports ↔ e.scope check_d61771679628_12.lead = .yes ∧
      e.subject check_d61771679628_12.lead = .yes ∧ frameMatches check_d61771679628_12 e = .yes ∧ e.excepted = .no ∧
      found check_d61771679628_12 e true = true ∧ found check_d61771679628_12 e false = false :=
  support_iff check_d61771679628_12 e
example : tests check_d61771679628_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当依法处理堤防、护堤等河道管理范围内的房屋以及其他建筑物、构筑物。
主语或事项与履行记录
-/
def check_35b2af2797c6_22 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当依法处理堤防、护堤等河道管理范围内的房屋以及其他建筑物、构筑物"⟩
theorem rule_35b2af2797c6_22 (e : Evidence) :
    review check_35b2af2797c6_22 e = .supports ↔ e.scope check_35b2af2797c6_22.lead = .yes ∧
      e.subject check_35b2af2797c6_22.lead = .yes ∧ frameMatches check_35b2af2797c6_22 e = .yes ∧ e.excepted = .no ∧
      found check_35b2af2797c6_22 e true = true ∧ found check_35b2af2797c6_22 e false = false :=
  support_iff check_35b2af2797c6_22 e
example : tests check_35b2af2797c6_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第四十二条（节选）　县（市、区）人民政府应当参照本章的规定，建立相应跨区域协作机制。
主语或事项与履行记录
-/
def check_35b2af2797c6_42 : Rule :=
  ⟨"县（市、区）人民政府", .subject, "应当参照本章的规定，建立相应跨区域协作机制"⟩
theorem rule_35b2af2797c6_42 (e : Evidence) :
    review check_35b2af2797c6_42 e = .supports ↔ e.scope check_35b2af2797c6_42.lead = .yes ∧
      e.subject check_35b2af2797c6_42.lead = .yes ∧ frameMatches check_35b2af2797c6_42 e = .yes ∧ e.excepted = .no ∧
      found check_35b2af2797c6_42 e true = true ∧ found check_35b2af2797c6_42 e false = false :=
  support_iff check_35b2af2797c6_42 e
example : tests check_35b2af2797c6_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
