import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_94b268257578_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_94b268257578_4 (e : Evidence) :
    review check_94b268257578_4 e = .fulfilled ∨ review check_94b268257578_4 e = .exercised ∨
      review check_94b268257578_4 e = .prohibited ↔ occurred check_94b268257578_4 e :=
  event_iff check_94b268257578_4 e
example : tests check_94b268257578_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第十一条（节选）　旧城改建区三百米半径内应当规划建设街头绿地，
正向行为及其限定核对
-/
def check_9a0586dae762_11 : Rule :=
  ⟨"旧城改建区三百米半径内", .duty, none, "规划", "建设街头绿地"⟩
theorem rule_9a0586dae762_11 (e : Evidence) :
    review check_9a0586dae762_11 e = .fulfilled ∨ review check_9a0586dae762_11 e = .exercised ∨
      review check_9a0586dae762_11 e = .prohibited ↔ occurred check_9a0586dae762_11 e :=
  event_iff check_9a0586dae762_11 e
example : tests check_9a0586dae762_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第八条（节选）　府澴河流域建设项目、重要基础设施和产业布局的相关规划或者实施方案，应当符合流域综合治理和统筹发展规划、国土空间规划，
正向行为及其限定核对
-/
def check_8876d6ab3c17_8 : Rule :=
  ⟨"府澴河流域建设项目、重要基础设施和产业布局的相关规划或者实施方案，", .duty, none, "符合", "流域综合治理和统筹发展规划、国土空间规划"⟩
theorem rule_8876d6ab3c17_8 (e : Evidence) :
    review check_8876d6ab3c17_8 e = .fulfilled ∨ review check_8876d6ab3c17_8 e = .exercised ∨
      review check_8876d6ab3c17_8 e = .prohibited ↔ occurred check_8876d6ab3c17_8 e :=
  event_iff check_8876d6ab3c17_8 e
example : tests check_8876d6ab3c17_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
