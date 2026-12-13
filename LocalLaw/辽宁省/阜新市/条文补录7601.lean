import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第七条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_d7aad9c26b2b_7 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_d7aad9c26b2b_7 (e : Evidence) :
    review check_d7aad9c26b2b_7 e = .fulfilled ∨ review check_d7aad9c26b2b_7 e = .exercised ∨
      review check_d7aad9c26b2b_7 e = .prohibited ↔ occurred check_d7aad9c26b2b_7 e :=
  event_iff check_d7aad9c26b2b_7 e
example : tests check_d7aad9c26b2b_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第四十条（节选）　地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_d7aad9c26b2b_40 : Rule :=
  ⟨"地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_d7aad9c26b2b_40 (e : Evidence) :
    review check_d7aad9c26b2b_40 e = .fulfilled ∨ review check_d7aad9c26b2b_40 e = .exercised ∨
      review check_d7aad9c26b2b_40 e = .prohibited ↔ occurred check_d7aad9c26b2b_40 e :=
  event_iff check_d7aad9c26b2b_40 e
example : tests check_d7aad9c26b2b_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第八条（节选）　同一政务服务事项应当实行无差别受理、同标准办理。
正向行为及其限定核对
-/
def check_be9b4bb2d1ff_8 : Rule :=
  ⟨"同一政务服务事项", .duty, none, "实行", "无差别受理、同标准办理"⟩
theorem rule_be9b4bb2d1ff_8 (e : Evidence) :
    review check_be9b4bb2d1ff_8 e = .fulfilled ∨ review check_be9b4bb2d1ff_8 e = .exercised ∨
      review check_be9b4bb2d1ff_8 e = .prohibited ↔ occurred check_be9b4bb2d1ff_8 e :=
  event_iff check_be9b4bb2d1ff_8 e
example : tests check_be9b4bb2d1ff_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第十条（节选）　辽代城址、塔、墓葬的保护和利用，应当纳入各级人民政府国民经济和社会发展规划和年度计划、国土空间规划。
正向行为及其限定核对
-/
def check_4552e5af0e39_10 : Rule :=
  ⟨"辽代城址、塔、墓葬的保护和利用，", .duty, none, "纳入", "各级人民政府国民经济和社会发展规划和年度计划、国土空间规划"⟩
theorem rule_4552e5af0e39_10 (e : Evidence) :
    review check_4552e5af0e39_10 e = .fulfilled ∨ review check_4552e5af0e39_10 e = .exercised ∨
      review check_4552e5af0e39_10 e = .prohibited ↔ occurred check_4552e5af0e39_10 e :=
  event_iff check_4552e5af0e39_10 e
example : tests check_4552e5af0e39_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
