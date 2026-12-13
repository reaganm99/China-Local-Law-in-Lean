import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第六条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_7ec78885903d_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_7ec78885903d_6 (e : Evidence) :
    review check_7ec78885903d_6 e = .fulfilled ∨ review check_7ec78885903d_6 e = .exercised ∨
      review check_7ec78885903d_6 e = .prohibited ↔ occurred check_7ec78885903d_6 e :=
  event_iff check_7ec78885903d_6 e
example : tests check_7ec78885903d_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第九条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_7ec78885903d_9 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_7ec78885903d_9 (e : Evidence) :
    review check_7ec78885903d_9 e = .fulfilled ∨ review check_7ec78885903d_9 e = .exercised ∨
      review check_7ec78885903d_9 e = .prohibited ↔ occurred check_7ec78885903d_9 e :=
  event_iff check_7ec78885903d_9 e
example : tests check_7ec78885903d_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第三十九条（节选）　地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_7ec78885903d_39 : Rule :=
  ⟨"地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_7ec78885903d_39 (e : Evidence) :
    review check_7ec78885903d_39 e = .fulfilled ∨ review check_7ec78885903d_39 e = .exercised ∨
      review check_7ec78885903d_39 e = .prohibited ↔ occurred check_7ec78885903d_39 e :=
  event_iff check_7ec78885903d_39 e
example : tests check_7ec78885903d_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第十一条（节选）　新能源发展相关规划应当纳入国土空间规划，
正向行为及其限定核对
-/
def check_4799a4c8793f_11 : Rule :=
  ⟨"新能源发展相关规划", .duty, none, "纳入", "国土空间规划"⟩
theorem rule_4799a4c8793f_11 (e : Evidence) :
    review check_4799a4c8793f_11 e = .fulfilled ∨ review check_4799a4c8793f_11 e = .exercised ∨
      review check_4799a4c8793f_11 e = .prohibited ↔ occurred check_4799a4c8793f_11 e :=
  event_iff check_4799a4c8793f_11 e
example : tests check_4799a4c8793f_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
