import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第三十五条（节选）　地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_a4c7a87c16d3_35 : Rule :=
  ⟨"地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_a4c7a87c16d3_35 (e : Evidence) :
    review check_a4c7a87c16d3_35 e = .fulfilled ∨ review check_a4c7a87c16d3_35 e = .exercised ∨
      review check_a4c7a87c16d3_35 e = .prohibited ↔ occurred check_a4c7a87c16d3_35 e :=
  event_iff check_a4c7a87c16d3_35 e
example : tests check_a4c7a87c16d3_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第三十四条（节选）　历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段和历史建筑的利用，应当保障原住居民的合法权益，
正向行为及其限定核对
-/
def check_5a7a2972cd09_34 : Rule :=
  ⟨"历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段和历史建筑的利用，", .duty, none, "保障", "原住居民的合法权益"⟩
theorem rule_5a7a2972cd09_34 (e : Evidence) :
    review check_5a7a2972cd09_34 e = .fulfilled ∨ review check_5a7a2972cd09_34 e = .exercised ∨
      review check_5a7a2972cd09_34 e = .prohibited ↔ occurred check_5a7a2972cd09_34 e :=
  event_iff check_5a7a2972cd09_34 e
example : tests check_5a7a2972cd09_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第十一条（节选）　公民应当维护交通出行秩序，
正向行为及其限定核对
-/
def check_7584c1216666_11 : Rule :=
  ⟨"公民", .duty, none, "维护", "交通出行秩序"⟩
theorem rule_7584c1216666_11 (e : Evidence) :
    review check_7584c1216666_11 e = .fulfilled ∨ review check_7584c1216666_11 e = .exercised ∨
      review check_7584c1216666_11 e = .prohibited ↔ occurred check_7584c1216666_11 e :=
  event_iff check_7584c1216666_11 e
example : tests check_7584c1216666_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第十二条（节选）　公民应当维护社区文明，
正向行为及其限定核对
-/
def check_7584c1216666_12 : Rule :=
  ⟨"公民", .duty, none, "维护", "社区文明"⟩
theorem rule_7584c1216666_12 (e : Evidence) :
    review check_7584c1216666_12 e = .fulfilled ∨ review check_7584c1216666_12 e = .exercised ∨
      review check_7584c1216666_12 e = .prohibited ↔ occurred check_7584c1216666_12 e :=
  event_iff check_7584c1216666_12 e
example : tests check_7584c1216666_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
