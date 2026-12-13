import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第十六条（节选）　传统村落应当实行整体保护，
正向行为及其限定核对
-/
def check_6bd8705c5241_16 : Rule :=
  ⟨"传统村落", .duty, none, "实行", "整体保护"⟩
theorem rule_6bd8705c5241_16 (e : Evidence) :
    review check_6bd8705c5241_16 e = .fulfilled ∨ review check_6bd8705c5241_16 e = .exercised ∨
      review check_6bd8705c5241_16 e = .prohibited ↔ occurred check_6bd8705c5241_16 e :=
  event_iff check_6bd8705c5241_16 e
example : tests check_6bd8705c5241_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第十八条（节选）　传统建筑的维护修缮，应当保护其原有的空间布局、建筑外观、主体结构、典型构件以及独特的建筑材料和传统工艺。
正向行为及其限定核对
-/
def check_6bd8705c5241_18 : Rule :=
  ⟨"传统建筑的维护修缮，", .duty, none, "保护", "其原有的空间布局、建筑外观、主体结构、典型构件以及独特的建筑材料和传统工艺"⟩
theorem rule_6bd8705c5241_18 (e : Evidence) :
    review check_6bd8705c5241_18 e = .fulfilled ∨ review check_6bd8705c5241_18 e = .exercised ∨
      review check_6bd8705c5241_18 e = .prohibited ↔ occurred check_6bd8705c5241_18 e :=
  event_iff check_6bd8705c5241_18 e
example : tests check_6bd8705c5241_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第二十八条（节选）　传统村落利用与发展应当尊重村（居）民意愿，
正向行为及其限定核对
-/
def check_6bd8705c5241_28 : Rule :=
  ⟨"传统村落利用与发展", .duty, none, "尊重", "村（居）民意愿"⟩
theorem rule_6bd8705c5241_28 (e : Evidence) :
    review check_6bd8705c5241_28 e = .fulfilled ∨ review check_6bd8705c5241_28 e = .exercised ∨
      review check_6bd8705c5241_28 e = .prohibited ↔ occurred check_6bd8705c5241_28 e :=
  event_iff check_6bd8705c5241_28 e
example : tests check_6bd8705c5241_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第二十条（节选）　一般保护区内，生产、生活和建设活动，应当严格执行法律、法规和本条例的规定。
正向行为及其限定核对
-/
def check_0373655375c3_20 : Rule :=
  ⟨"一般保护区内，生产、生活和建设活动，", .duty, (some "严格"), "执行", "法律、法规和本条例的规定"⟩
theorem rule_0373655375c3_20 (e : Evidence) :
    review check_0373655375c3_20 e = .fulfilled ∨ review check_0373655375c3_20 e = .exercised ∨
      review check_0373655375c3_20 e = .prohibited ↔ occurred check_0373655375c3_20 e :=
  event_iff check_0373655375c3_20 e
example : tests check_0373655375c3_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第五十七条（节选）　市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_c2820e8b8453_57 : Rule :=
  ⟨"市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_c2820e8b8453_57 (e : Evidence) :
    review check_c2820e8b8453_57 e = .fulfilled ∨ review check_c2820e8b8453_57 e = .exercised ∨
      review check_c2820e8b8453_57 e = .prohibited ↔ occurred check_c2820e8b8453_57 e :=
  event_iff check_c2820e8b8453_57 e
example : tests check_c2820e8b8453_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第十一条（节选）　建筑物、构筑物和其他设施的外立面应当保持整洁、完好、美观，
正向行为及其限定核对
-/
def check_b8fd2ca845e3_11 : Rule :=
  ⟨"建筑物、构筑物和其他设施的外立面", .duty, none, "保持", "整洁、完好、美观"⟩
theorem rule_b8fd2ca845e3_11 (e : Evidence) :
    review check_b8fd2ca845e3_11 e = .fulfilled ∨ review check_b8fd2ca845e3_11 e = .exercised ∨
      review check_b8fd2ca845e3_11 e = .prohibited ↔ occurred check_b8fd2ca845e3_11 e :=
  event_iff check_b8fd2ca845e3_11 e
example : tests check_b8fd2ca845e3_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第十八条（节选）　公共绿地、绿化带、行道树及其设施，应当保持整洁、完好，
正向行为及其限定核对
-/
def check_b8fd2ca845e3_18 : Rule :=
  ⟨"公共绿地、绿化带、行道树及其设施，", .duty, none, "保持", "整洁、完好"⟩
theorem rule_b8fd2ca845e3_18 (e : Evidence) :
    review check_b8fd2ca845e3_18 e = .fulfilled ∨ review check_b8fd2ca845e3_18 e = .exercised ∨
      review check_b8fd2ca845e3_18 e = .prohibited ↔ occurred check_b8fd2ca845e3_18 e :=
  event_iff check_b8fd2ca845e3_18 e
example : tests check_b8fd2ca845e3_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第二十三条（节选）　务工人员自发形成临时劳务集市的，应当保持周围环境整洁，
正向行为及其限定核对
-/
def check_b8fd2ca845e3_23 : Rule :=
  ⟨"务工人员自发形成临时劳务集市的，", .duty, none, "保持", "周围环境整洁"⟩
theorem rule_b8fd2ca845e3_23 (e : Evidence) :
    review check_b8fd2ca845e3_23 e = .fulfilled ∨ review check_b8fd2ca845e3_23 e = .exercised ∨
      review check_b8fd2ca845e3_23 e = .prohibited ↔ occurred check_b8fd2ca845e3_23 e :=
  event_iff check_b8fd2ca845e3_23 e
example : tests check_b8fd2ca845e3_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第十九条（节选）　任何单位和个人不得危害二次供水设施安全，
禁止行为与对象同案核对
-/
def check_ce0b0a05f96d_19 : Rule :=
  ⟨"任何单位和个人", .ban, none, "危害", "二次供水设施安全"⟩
theorem rule_ce0b0a05f96d_19 (e : Evidence) :
    review check_ce0b0a05f96d_19 e = .fulfilled ∨ review check_ce0b0a05f96d_19 e = .exercised ∨
      review check_ce0b0a05f96d_19 e = .prohibited ↔ occurred check_ce0b0a05f96d_19 e :=
  event_iff check_ce0b0a05f96d_19 e
example : tests check_ce0b0a05f96d_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第三十二条（节选）　停车场建设应当符合扬尘污染防治有关要求，
正向行为及其限定核对
-/
def check_baec4ad0fda2_32 : Rule :=
  ⟨"停车场建设", .duty, none, "符合", "扬尘污染防治有关要求"⟩
theorem rule_baec4ad0fda2_32 (e : Evidence) :
    review check_baec4ad0fda2_32 e = .fulfilled ∨ review check_baec4ad0fda2_32 e = .exercised ∨
      review check_baec4ad0fda2_32 e = .prohibited ↔ occurred check_baec4ad0fda2_32 e :=
  event_iff check_baec4ad0fda2_32 e
example : tests check_baec4ad0fda2_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
