import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第十五条（节选）　国家公园内的建设项目应当符合国家公园规划，
正向行为及其限定核对
-/
def check_2a1f5f75a109_15 : Rule :=
  ⟨"国家公园内的建设项目", .duty, none, "符合", "国家公园规划"⟩
theorem rule_2a1f5f75a109_15 (e : Evidence) :
    review check_2a1f5f75a109_15 e = .fulfilled ∨ review check_2a1f5f75a109_15 e = .exercised ∨
      review check_2a1f5f75a109_15 e = .prohibited ↔ occurred check_2a1f5f75a109_15 e :=
  event_iff check_2a1f5f75a109_15 e
example : tests check_2a1f5f75a109_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
