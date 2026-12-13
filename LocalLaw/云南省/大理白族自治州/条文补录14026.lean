import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第七条（节选）　自治州、县（市）人民政府应当加强对乡村清洁工作的组织领导，
正向行为及其限定核对
-/
def check_aa0fa60bb8b3_7 : Rule :=
  ⟨"自治州、县（市）人民政府", .duty, none, "加强", "对乡村清洁工作的组织领导"⟩
theorem rule_aa0fa60bb8b3_7 (e : Evidence) :
    review check_aa0fa60bb8b3_7 e = .fulfilled ∨ review check_aa0fa60bb8b3_7 e = .exercised ∨
      review check_aa0fa60bb8b3_7 e = .prohibited ↔ occurred check_aa0fa60bb8b3_7 e :=
  event_iff check_aa0fa60bb8b3_7 e
example : tests check_aa0fa60bb8b3_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第十八条（节选）　民宿经营者应当落实安全生产主体责任，
正向行为及其限定核对
-/
def check_49f3d306932f_18 : Rule :=
  ⟨"民宿经营者", .duty, none, "落实", "安全生产主体责任"⟩
theorem rule_49f3d306932f_18 (e : Evidence) :
    review check_49f3d306932f_18 e = .fulfilled ∨ review check_49f3d306932f_18 e = .exercised ∨
      review check_49f3d306932f_18 e = .prohibited ↔ occurred check_49f3d306932f_18 e :=
  event_iff check_49f3d306932f_18 e
example : tests check_49f3d306932f_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第二十条（节选）　民宿经营者应当保护消费者隐私，
正向行为及其限定核对
-/
def check_49f3d306932f_20 : Rule :=
  ⟨"民宿经营者", .duty, none, "保护", "消费者隐私"⟩
theorem rule_49f3d306932f_20 (e : Evidence) :
    review check_49f3d306932f_20 e = .fulfilled ∨ review check_49f3d306932f_20 e = .exercised ∨
      review check_49f3d306932f_20 e = .prohibited ↔ occurred check_49f3d306932f_20 e :=
  event_iff check_49f3d306932f_20 e
example : tests check_49f3d306932f_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第五条（节选）　自治州、县（市）人民政府应当加强对非物质文化遗产保护工作的领导，
正向行为及其限定核对
-/
def check_c2540e3171f2_5 : Rule :=
  ⟨"自治州、县（市）人民政府", .duty, none, "加强", "对非物质文化遗产保护工作的领导"⟩
theorem rule_c2540e3171f2_5 (e : Evidence) :
    review check_c2540e3171f2_5 e = .fulfilled ∨ review check_c2540e3171f2_5 e = .exercised ∨
      review check_c2540e3171f2_5 e = .prohibited ↔ occurred check_c2540e3171f2_5 e :=
  event_iff check_c2540e3171f2_5 e
example : tests check_c2540e3171f2_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
