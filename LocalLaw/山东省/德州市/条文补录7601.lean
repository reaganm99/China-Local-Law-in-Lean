import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第四十一条（节选）　测温应当使用检定合格的测温器具。
正向行为及其限定核对
-/
def check_43aa2e61ea56_41 : Rule :=
  ⟨"测温", .duty, none, "使用", "检定合格的测温器具"⟩
theorem rule_43aa2e61ea56_41 (e : Evidence) :
    review check_43aa2e61ea56_41 e = .fulfilled ∨ review check_43aa2e61ea56_41 e = .exercised ∨
      review check_43aa2e61ea56_41 e = .prohibited ↔ occurred check_43aa2e61ea56_41 e :=
  event_iff check_43aa2e61ea56_41 e
example : tests check_43aa2e61ea56_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第六条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_36473c9b213a_6 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_36473c9b213a_6 (e : Evidence) :
    review check_36473c9b213a_6 e = .fulfilled ∨ review check_36473c9b213a_6 e = .exercised ∨
      review check_36473c9b213a_6 e = .prohibited ↔ occurred check_36473c9b213a_6 e :=
  event_iff check_36473c9b213a_6 e
example : tests check_36473c9b213a_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第七条（节选）　制定地方性法规应当符合本市的具体情况和实际需要，
正向行为及其限定核对
-/
def check_36473c9b213a_7 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "本市的具体情况和实际需要"⟩
theorem rule_36473c9b213a_7 (e : Evidence) :
    review check_36473c9b213a_7 e = .fulfilled ∨ review check_36473c9b213a_7 e = .exercised ∨
      review check_36473c9b213a_7 e = .prohibited ↔ occurred check_36473c9b213a_7 e :=
  event_iff check_36473c9b213a_7 e
example : tests check_36473c9b213a_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第五十六条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_36473c9b213a_56 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_36473c9b213a_56 (e : Evidence) :
    review check_36473c9b213a_56 e = .fulfilled ∨ review check_36473c9b213a_56 e = .exercised ∨
      review check_36473c9b213a_56 e = .prohibited ↔ occurred check_36473c9b213a_56 e :=
  event_iff check_36473c9b213a_56 e
example : tests check_36473c9b213a_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第三条（节选）　绿化工作应当贯彻黄河流域生态保护和高质量发展国家战略，
正向行为及其限定核对
-/
def check_fc2b1d646032_3 : Rule :=
  ⟨"绿化工作", .duty, none, "贯彻", "黄河流域生态保护和高质量发展国家战略"⟩
theorem rule_fc2b1d646032_3 (e : Evidence) :
    review check_fc2b1d646032_3 e = .fulfilled ∨ review check_fc2b1d646032_3 e = .exercised ∨
      review check_fc2b1d646032_3 e = .prohibited ↔ occurred check_fc2b1d646032_3 e :=
  event_iff check_fc2b1d646032_3 e
example : tests check_fc2b1d646032_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第十五条（节选）　老旧小区改造不得减少原有绿地面积，
禁止行为与对象同案核对
-/
def check_fc2b1d646032_15 : Rule :=
  ⟨"老旧小区改造", .ban, none, "减少", "原有绿地面积"⟩
theorem rule_fc2b1d646032_15 (e : Evidence) :
    review check_fc2b1d646032_15 e = .fulfilled ∨ review check_fc2b1d646032_15 e = .exercised ∨
      review check_fc2b1d646032_15 e = .prohibited ↔ occurred check_fc2b1d646032_15 e :=
  event_iff check_fc2b1d646032_15 e
example : tests check_fc2b1d646032_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第二十六条（节选）　运输煤炭、生活垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，
正向行为及其限定核对
-/
def check_0470e0d492b7_26 : Rule :=
  ⟨"运输煤炭、生活垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆", .duty, none, "采取", "密闭或者其他措施防止物料遗撒造成扬尘污染"⟩
theorem rule_0470e0d492b7_26 (e : Evidence) :
    review check_0470e0d492b7_26 e = .fulfilled ∨ review check_0470e0d492b7_26 e = .exercised ∨
      review check_0470e0d492b7_26 e = .prohibited ↔ occurred check_0470e0d492b7_26 e :=
  event_iff check_0470e0d492b7_26 e
example : tests check_0470e0d492b7_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
