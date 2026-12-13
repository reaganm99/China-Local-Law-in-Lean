import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第十六条（节选）　公共机构应当实行绿色办公，
正向行为及其限定核对
-/
def check_7f6cc3eec192_16 : Rule :=
  ⟨"公共机构", .duty, none, "实行", "绿色办公"⟩
theorem rule_7f6cc3eec192_16 (e : Evidence) :
    review check_7f6cc3eec192_16 e = .fulfilled ∨ review check_7f6cc3eec192_16 e = .exercised ∨
      review check_7f6cc3eec192_16 e = .prohibited ↔ occurred check_7f6cc3eec192_16 e :=
  event_iff check_7f6cc3eec192_16 e
example : tests check_7f6cc3eec192_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
