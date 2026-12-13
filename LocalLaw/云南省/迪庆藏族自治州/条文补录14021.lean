import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第五条（节选）　市人民政府应当建设综合性城市管理数据库，
正向行为及其限定核对
-/
def check_1d9ccb0f1607_5 : Rule :=
  ⟨"市人民政府", .duty, none, "建设", "综合性城市管理数据库"⟩
theorem rule_1d9ccb0f1607_5 (e : Evidence) :
    review check_1d9ccb0f1607_5 e = .fulfilled ∨ review check_1d9ccb0f1607_5 e = .exercised ∨
      review check_1d9ccb0f1607_5 e = .prohibited ↔ occurred check_1d9ccb0f1607_5 e :=
  event_iff check_1d9ccb0f1607_5 e
example : tests check_1d9ccb0f1607_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第十七条（节选）　市政公用设施应当保持整洁、完好、安全，
正向行为及其限定核对
-/
def check_1d9ccb0f1607_17 : Rule :=
  ⟨"市政公用设施", .duty, none, "保持", "整洁、完好、安全"⟩
theorem rule_1d9ccb0f1607_17 (e : Evidence) :
    review check_1d9ccb0f1607_17 e = .fulfilled ∨ review check_1d9ccb0f1607_17 e = .exercised ∨
      review check_1d9ccb0f1607_17 e = .prohibited ↔ occurred check_1d9ccb0f1607_17 e :=
  event_iff check_1d9ccb0f1607_17 e
example : tests check_1d9ccb0f1607_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
