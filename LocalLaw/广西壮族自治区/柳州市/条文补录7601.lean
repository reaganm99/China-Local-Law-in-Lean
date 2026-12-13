import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第二十一条（节选）　传统村落应当实行整体保护，
正向行为及其限定核对
-/
def check_26db3c0682d0_21 : Rule :=
  ⟨"传统村落", .duty, none, "实行", "整体保护"⟩
theorem rule_26db3c0682d0_21 (e : Evidence) :
    review check_26db3c0682d0_21 e = .fulfilled ∨ review check_26db3c0682d0_21 e = .exercised ∨
      review check_26db3c0682d0_21 e = .prohibited ↔ occurred check_26db3c0682d0_21 e :=
  event_iff check_26db3c0682d0_21 e
example : tests check_26db3c0682d0_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第八条（节选）　城市绿地系统规划应当确定城市绿化目标和布局，
正向行为及其限定核对
-/
def check_ee089d6b8452_8 : Rule :=
  ⟨"城市绿地系统规划", .duty, none, "确定", "城市绿化目标和布局"⟩
theorem rule_ee089d6b8452_8 (e : Evidence) :
    review check_ee089d6b8452_8 e = .fulfilled ∨ review check_ee089d6b8452_8 e = .exercised ∨
      review check_ee089d6b8452_8 e = .prohibited ↔ occurred check_ee089d6b8452_8 e :=
  event_iff check_ee089d6b8452_8 e
example : tests check_ee089d6b8452_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第二十七条（节选）　柳江干流岸线外侧二百米范围内、柳江主要支流岸线外侧一百米范围内为畜禽养殖禁养区，禁养区内不得从事畜禽养殖业，
禁止行为与对象同案核对
-/
def check_ced97e37df00_27 : Rule :=
  ⟨"柳江干流岸线外侧二百米范围内、柳江主要支流岸线外侧一百米范围内为畜禽养殖禁养区，禁养区内", .ban, none, "从事", "畜禽养殖业"⟩
theorem rule_ced97e37df00_27 (e : Evidence) :
    review check_ced97e37df00_27 e = .fulfilled ∨ review check_ced97e37df00_27 e = .exercised ∨
      review check_ced97e37df00_27 e = .prohibited ↔ occurred check_ced97e37df00_27 e :=
  event_iff check_ced97e37df00_27 e
example : tests check_ced97e37df00_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第三十六条（节选）　柳江干流和支流河道整治应当保持河流自然流向和河道自然形态，
正向行为及其限定核对
-/
def check_ced97e37df00_36 : Rule :=
  ⟨"柳江干流和支流河道整治", .duty, none, "保持", "河流自然流向和河道自然形态"⟩
theorem rule_ced97e37df00_36 (e : Evidence) :
    review check_ced97e37df00_36 e = .fulfilled ∨ review check_ced97e37df00_36 e = .exercised ∨
      review check_ced97e37df00_36 e = .prohibited ↔ occurred check_ced97e37df00_36 e :=
  event_iff check_ced97e37df00_36 e
example : tests check_ced97e37df00_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第六十条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_625dff11d637_60 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_625dff11d637_60 (e : Evidence) :
    review check_625dff11d637_60 e = .fulfilled ∨ review check_625dff11d637_60 e = .exercised ∨
      review check_625dff11d637_60 e = .prohibited ↔ occurred check_625dff11d637_60 e :=
  event_iff check_625dff11d637_60 e
example : tests check_625dff11d637_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第七十一条（节选）　县（区）人民代表大会常务委员会、基层立法联系点所在单位应当提高基层立法联系点履职能力，
正向行为及其限定核对
-/
def check_625dff11d637_71 : Rule :=
  ⟨"县（区）人民代表大会常务委员会、基层立法联系点所在单位", .duty, none, "提高", "基层立法联系点履职能力"⟩
theorem rule_625dff11d637_71 (e : Evidence) :
    review check_625dff11d637_71 e = .fulfilled ∨ review check_625dff11d637_71 e = .exercised ∨
      review check_625dff11d637_71 e = .prohibited ↔ occurred check_625dff11d637_71 e :=
  event_iff check_625dff11d637_71 e
example : tests check_625dff11d637_71 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
