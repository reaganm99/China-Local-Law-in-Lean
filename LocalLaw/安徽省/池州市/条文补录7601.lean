import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第五条（节选）　起草小组应当进行调查研究，
正向行为及其限定核对
-/
def check_1f3ec6511c3a_5 : Rule :=
  ⟨"起草小组", .duty, none, "进行", "调查研究"⟩
theorem rule_1f3ec6511c3a_5 (e : Evidence) :
    review check_1f3ec6511c3a_5 e = .fulfilled ∨ review check_1f3ec6511c3a_5 e = .exercised ∨
      review check_1f3ec6511c3a_5 e = .prohibited ↔ occurred check_1f3ec6511c3a_5 e :=
  event_iff check_1f3ec6511c3a_5 e
example : tests check_1f3ec6511c3a_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第十七条（节选）　住房和城乡建设等部门应当推进城乡公共区域的适老化改造，
正向行为及其限定核对
-/
def check_a25ae08e6792_17 : Rule :=
  ⟨"住房和城乡建设等部门", .duty, none, "推进", "城乡公共区域的适老化改造"⟩
theorem rule_a25ae08e6792_17 (e : Evidence) :
    review check_a25ae08e6792_17 e = .fulfilled ∨ review check_a25ae08e6792_17 e = .exercised ∨
      review check_a25ae08e6792_17 e = .prohibited ↔ occurred check_a25ae08e6792_17 e :=
  event_iff check_a25ae08e6792_17 e
example : tests check_a25ae08e6792_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
