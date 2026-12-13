import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第七条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_66e50e816a9c_7 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_66e50e816a9c_7 (e : Evidence) :
    review check_66e50e816a9c_7 e = .fulfilled ∨ review check_66e50e816a9c_7 e = .exercised ∨
      review check_66e50e816a9c_7 e = .prohibited ↔ occurred check_66e50e816a9c_7 e :=
  event_iff check_66e50e816a9c_7 e
example : tests check_66e50e816a9c_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第三十七条（节选）　地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_66e50e816a9c_37 : Rule :=
  ⟨"地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_66e50e816a9c_37 (e : Evidence) :
    review check_66e50e816a9c_37 e = .fulfilled ∨ review check_66e50e816a9c_37 e = .exercised ∨
      review check_66e50e816a9c_37 e = .prohibited ↔ occurred check_66e50e816a9c_37 e :=
  event_iff check_66e50e816a9c_37 e
example : tests check_66e50e816a9c_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第十四条（节选）　公园管理单位应当加强公园安全管理，
正向行为及其限定核对
-/
def check_d9fef56c45ff_14 : Rule :=
  ⟨"公园管理单位", .duty, none, "加强", "公园安全管理"⟩
theorem rule_d9fef56c45ff_14 (e : Evidence) :
    review check_d9fef56c45ff_14 e = .fulfilled ∨ review check_d9fef56c45ff_14 e = .exercised ∨
      review check_d9fef56c45ff_14 e = .prohibited ↔ occurred check_d9fef56c45ff_14 e :=
  event_iff check_d9fef56c45ff_14 e
example : tests check_d9fef56c45ff_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
