import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第六条（节选）　本条例适用范围内的村庄应当编制村庄规划。
正向行为及其限定核对
-/
def check_ae0edef0af31_6 : Rule :=
  ⟨"本条例适用范围内的村庄", .duty, none, "编制", "村庄规划"⟩
theorem rule_ae0edef0af31_6 (e : Evidence) :
    review check_ae0edef0af31_6 e = .fulfilled ∨ review check_ae0edef0af31_6 e = .exercised ∨
      review check_ae0edef0af31_6 e = .prohibited ↔ occurred check_ae0edef0af31_6 e :=
  event_iff check_ae0edef0af31_6 e
example : tests check_ae0edef0af31_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第二十六条（节选）　城市管理部门应当参与照明工程设计方案审查和工程竣工验收。
正向行为及其限定核对
-/
def check_28ac0bec9152_26 : Rule :=
  ⟨"城市管理部门", .duty, none, "参与", "照明工程设计方案审查和工程竣工验收"⟩
theorem rule_28ac0bec9152_26 (e : Evidence) :
    review check_28ac0bec9152_26 e = .fulfilled ∨ review check_28ac0bec9152_26 e = .exercised ∨
      review check_28ac0bec9152_26 e = .prohibited ↔ occurred check_28ac0bec9152_26 e :=
  event_iff check_28ac0bec9152_26 e
example : tests check_28ac0bec9152_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
