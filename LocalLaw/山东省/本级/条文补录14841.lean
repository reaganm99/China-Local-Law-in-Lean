import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第二十二条（节选）　造成他人损失的，应当依法承担赔偿责任。
正向行为及其限定核对
-/
def check_8b9c7bb76098_22 : Rule :=
  ⟨"造成他人损失的，", .duty, (some "依法"), "承担", "赔偿责任"⟩
theorem rule_8b9c7bb76098_22 (e : Evidence) :
    review check_8b9c7bb76098_22 e = .fulfilled ∨ review check_8b9c7bb76098_22 e = .exercised ∨
      review check_8b9c7bb76098_22 e = .prohibited ↔ occurred check_8b9c7bb76098_22 e :=
  event_iff check_8b9c7bb76098_22 e
example : tests check_8b9c7bb76098_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第四十四条（节选）　学校组织学生实习，应当建立实习安全管理制度和安全评估机制，
正向行为及其限定核对
-/
def check_a9a199b748f7_44 : Rule :=
  ⟨"学校组织学生实习，", .duty, none, "建立", "实习安全管理制度和安全评估机制"⟩
theorem rule_a9a199b748f7_44 (e : Evidence) :
    review check_a9a199b748f7_44 e = .fulfilled ∨ review check_a9a199b748f7_44 e = .exercised ∨
      review check_a9a199b748f7_44 e = .prohibited ↔ occurred check_a9a199b748f7_44 e :=
  event_iff check_a9a199b748f7_44 e
example : tests check_a9a199b748f7_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第十四条（节选）　进行非物质文化遗产调查，应当征得调查对象的同意，
正向行为及其限定核对
-/
def check_362e5db5185c_14 : Rule :=
  ⟨"进行非物质文化遗产调查，", .duty, none, "征得", "调查对象的同意"⟩
theorem rule_362e5db5185c_14 (e : Evidence) :
    review check_362e5db5185c_14 e = .fulfilled ∨ review check_362e5db5185c_14 e = .exercised ∨
      review check_362e5db5185c_14 e = .prohibited ↔ occurred check_362e5db5185c_14 e :=
  event_iff check_362e5db5185c_14 e
example : tests check_362e5db5185c_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
