import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第八条（节选）　各级人民政府应当鼓励支持科研单位、大专院校、企业和其他组织、个人，
正向行为及其限定核对
-/
def check_93db01053232_8 : Rule :=
  ⟨"各级人民政府", .duty, none, "鼓励", "支持科研单位、大专院校、企业和其他组织、个人"⟩
theorem rule_93db01053232_8 (e : Evidence) :
    review check_93db01053232_8 e = .fulfilled ∨ review check_93db01053232_8 e = .exercised ∨
      review check_93db01053232_8 e = .prohibited ↔ occurred check_93db01053232_8 e :=
  event_iff check_93db01053232_8 e
example : tests check_93db01053232_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
