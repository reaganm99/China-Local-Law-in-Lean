import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第二十四条（节选）　在古淮河取水，应当编制水资源论证报告书或者填写水资源论证表，
正向行为及其限定核对
-/
def check_886a0c835495_24 : Rule :=
  ⟨"在古淮河取水，", .duty, none, "编制", "水资源论证报告书或者填写水资源论证表"⟩
theorem rule_886a0c835495_24 (e : Evidence) :
    review check_886a0c835495_24 e = .fulfilled ∨ review check_886a0c835495_24 e = .exercised ∨
      review check_886a0c835495_24 e = .prohibited ↔ occurred check_886a0c835495_24 e :=
  event_iff check_886a0c835495_24 e
example : tests check_886a0c835495_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第三十二条（节选）　湿地的管理、保护和修复情况，应当纳入领导干部自然资源资产离任审计。
正向行为及其限定核对
-/
def check_bfc91567ae57_32 : Rule :=
  ⟨"湿地的管理、保护和修复情况，", .duty, none, "纳入", "领导干部自然资源资产离任审计"⟩
theorem rule_bfc91567ae57_32 (e : Evidence) :
    review check_bfc91567ae57_32 e = .fulfilled ∨ review check_bfc91567ae57_32 e = .exercised ∨
      review check_bfc91567ae57_32 e = .prohibited ↔ occurred check_bfc91567ae57_32 e :=
  event_iff check_bfc91567ae57_32 e
example : tests check_bfc91567ae57_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
