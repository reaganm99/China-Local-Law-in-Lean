import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第三十一条（节选）　自治州、县（市）人民政府应当加强非物质文化遗产保护人才队伍建设，
正向行为及其限定核对
-/
def check_1e943acc02a0_31 : Rule :=
  ⟨"自治州、县（市）人民政府", .duty, none, "加强", "非物质文化遗产保护人才队伍建设"⟩
theorem rule_1e943acc02a0_31 (e : Evidence) :
    review check_1e943acc02a0_31 e = .fulfilled ∨ review check_1e943acc02a0_31 e = .exercised ∨
      review check_1e943acc02a0_31 e = .prohibited ↔ occurred check_1e943acc02a0_31 e :=
  event_iff check_1e943acc02a0_31 e
example : tests check_1e943acc02a0_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
