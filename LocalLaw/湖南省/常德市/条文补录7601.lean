import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第四十七条（节选）　地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_5754e60f6ea6_47 : Rule :=
  ⟨"地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_5754e60f6ea6_47 (e : Evidence) :
    review check_5754e60f6ea6_47 e = .fulfilled ∨ review check_5754e60f6ea6_47 e = .exercised ∨
      review check_5754e60f6ea6_47 e = .prohibited ↔ occurred check_5754e60f6ea6_47 e :=
  event_iff check_5754e60f6ea6_47 e
example : tests check_5754e60f6ea6_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第十七条（节选）　设施管理单位应当加强维护和管理，
正向行为及其限定核对
-/
def check_4abf8979d4ce_17 : Rule :=
  ⟨"设施管理单位", .duty, none, "加强", "维护和管理"⟩
theorem rule_4abf8979d4ce_17 (e : Evidence) :
    review check_4abf8979d4ce_17 e = .fulfilled ∨ review check_4abf8979d4ce_17 e = .exercised ∨
      review check_4abf8979d4ce_17 e = .prohibited ↔ occurred check_4abf8979d4ce_17 e :=
  event_iff check_4abf8979d4ce_17 e
example : tests check_4abf8979d4ce_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
