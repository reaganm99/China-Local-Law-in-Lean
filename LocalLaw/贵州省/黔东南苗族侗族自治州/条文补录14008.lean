import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第六条（节选）　村（居）民应当履行清洁义务，按照要求处置产生的生产生活垃圾、污水等，保持各自住宅房前屋后、庭院等的环境清洁卫生。
主语或事项与履行记录
-/
def check_1b92b0c33d88_6 : Rule :=
  ⟨"村（居）民", .subject, "应当履行清洁义务，按照要求处置产生的生产生活垃圾、污水等，保持各自住宅房前屋后、庭院等的环境清洁卫生"⟩
theorem rule_1b92b0c33d88_6 (e : Evidence) :
    review check_1b92b0c33d88_6 e = .supports ↔ e.scope check_1b92b0c33d88_6.lead = .yes ∧
      e.subject check_1b92b0c33d88_6.lead = .yes ∧ frameMatches check_1b92b0c33d88_6 e = .yes ∧ e.excepted = .no ∧
      found check_1b92b0c33d88_6 e true = true ∧ found check_1b92b0c33d88_6 e false = false :=
  support_iff check_1b92b0c33d88_6 e
example : tests check_1b92b0c33d88_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第十三条（节选）　乡（镇）和村（居）所在地等人员活动较为密集的场所应当规划建设卫生公厕等公共服务设施，向公众开放并保持日常清洁。
主语或事项与履行记录
-/
def check_1b92b0c33d88_13 : Rule :=
  ⟨"乡（镇）和村（居）所在地等人员活动较为密集的场所", .subject, "应当规划建设卫生公厕等公共服务设施，向公众开放并保持日常清洁"⟩
theorem rule_1b92b0c33d88_13 (e : Evidence) :
    review check_1b92b0c33d88_13 e = .supports ↔ e.scope check_1b92b0c33d88_13.lead = .yes ∧
      e.subject check_1b92b0c33d88_13.lead = .yes ∧ frameMatches check_1b92b0c33d88_13 e = .yes ∧ e.excepted = .no ∧
      found check_1b92b0c33d88_13 e true = true ∧ found check_1b92b0c33d88_13 e false = false :=
  support_iff check_1b92b0c33d88_13 e
example : tests check_1b92b0c33d88_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第三十二条（节选）　村寨和其他公共区域内有碍观瞻的废弃建筑物、生产生活废弃物堆放场所、大面积裸露地面，应当采取清理、修缮或者净化、绿化、美化等措施。
主语或事项与履行记录
-/
def check_1b92b0c33d88_32 : Rule :=
  ⟨"村寨和其他公共区域内有碍观瞻的废弃建筑物、生产生活废弃物堆放场所、大面积裸露地面，", .subject, "应当采取清理、修缮或者净化、绿化、美化等措施"⟩
theorem rule_1b92b0c33d88_32 (e : Evidence) :
    review check_1b92b0c33d88_32 e = .supports ↔ e.scope check_1b92b0c33d88_32.lead = .yes ∧
      e.subject check_1b92b0c33d88_32.lead = .yes ∧ frameMatches check_1b92b0c33d88_32 e = .yes ∧ e.excepted = .no ∧
      found check_1b92b0c33d88_32 e true = true ∧ found check_1b92b0c33d88_32 e false = false :=
  support_iff check_1b92b0c33d88_32 e
example : tests check_1b92b0c33d88_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
