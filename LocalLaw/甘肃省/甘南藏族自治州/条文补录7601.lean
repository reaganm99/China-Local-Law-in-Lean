import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第六条（节选）　自治州人民代表大会及其常务委员会立法活动所需经费，应当列入州级财政预算。
正向行为及其限定核对
-/
def check_e170ceb835b4_6 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会立法活动所需经费，", .duty, none, "列入", "州级财政预算"⟩
theorem rule_e170ceb835b4_6 (e : Evidence) :
    review check_e170ceb835b4_6 e = .fulfilled ∨ review check_e170ceb835b4_6 e = .exercised ∨
      review check_e170ceb835b4_6 e = .prohibited ↔ occurred check_e170ceb835b4_6 e :=
  event_iff check_e170ceb835b4_6 e
example : tests check_e170ceb835b4_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第十五条（节选）　经审查、筛选、编制的五年立法规划草案应当提请主任会议讨论，
正向行为及其限定核对
-/
def check_e170ceb835b4_15 : Rule :=
  ⟨"经审查、筛选、编制的五年立法规划草案", .duty, none, "提请", "主任会议讨论"⟩
theorem rule_e170ceb835b4_15 (e : Evidence) :
    review check_e170ceb835b4_15 e = .fulfilled ∨ review check_e170ceb835b4_15 e = .exercised ∨
      review check_e170ceb835b4_15 e = .prohibited ↔ occurred check_e170ceb835b4_15 e :=
  event_iff check_e170ceb835b4_15 e
example : tests check_e170ceb835b4_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
