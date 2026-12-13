import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第五条（节选）　起草小组应当进行调查研究，
正向行为及其限定核对
-/
def check_a743fc9b5b9e_5 : Rule :=
  ⟨"起草小组", .duty, none, "进行", "调查研究"⟩
theorem rule_a743fc9b5b9e_5 (e : Evidence) :
    review check_a743fc9b5b9e_5 e = .fulfilled ∨ review check_a743fc9b5b9e_5 e = .exercised ∨
      review check_a743fc9b5b9e_5 e = .prohibited ↔ occurred check_a743fc9b5b9e_5 e :=
  event_iff check_a743fc9b5b9e_5 e
example : tests check_a743fc9b5b9e_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第十四条（节选）　公园内设置水、电、燃气、通信等管线和其他市政设施，应当符合有关技术规范并兼顾公园景观。
正向行为及其限定核对
-/
def check_ad63e44c3c02_14 : Rule :=
  ⟨"公园内设置水、电、燃气、通信等管线和其他市政设施，", .duty, none, "符合", "有关技术规范并兼顾公园景观"⟩
theorem rule_ad63e44c3c02_14 (e : Evidence) :
    review check_ad63e44c3c02_14 e = .fulfilled ∨ review check_ad63e44c3c02_14 e = .exercised ∨
      review check_ad63e44c3c02_14 e = .prohibited ↔ occurred check_ad63e44c3c02_14 e :=
  event_iff check_ad63e44c3c02_14 e
example : tests check_ad63e44c3c02_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第十八条（节选）　城镇绿化工程和建设项目附属绿化工程的设计，应当委托具有相应资质的单位承担。
正向行为及其限定核对
-/
def check_1f22c159645e_18 : Rule :=
  ⟨"城镇绿化工程和建设项目附属绿化工程的设计，", .duty, none, "委托", "具有相应资质的单位承担"⟩
theorem rule_1f22c159645e_18 (e : Evidence) :
    review check_1f22c159645e_18 e = .fulfilled ∨ review check_1f22c159645e_18 e = .exercised ∨
      review check_1f22c159645e_18 e = .prohibited ↔ occurred check_1f22c159645e_18 e :=
  event_iff check_1f22c159645e_18 e
example : tests check_1f22c159645e_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第十七条（节选）　广告与标识应当体现城市不同功能区特点，
正向行为及其限定核对
-/
def check_14f988fc7124_17 : Rule :=
  ⟨"广告与标识", .duty, none, "体现", "城市不同功能区特点"⟩
theorem rule_14f988fc7124_17 (e : Evidence) :
    review check_14f988fc7124_17 e = .fulfilled ∨ review check_14f988fc7124_17 e = .exercised ∨
      review check_14f988fc7124_17 e = .prohibited ↔ occurred check_14f988fc7124_17 e :=
  event_iff check_14f988fc7124_17 e
example : tests check_14f988fc7124_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第四十二条（节选）　本条例规定由城市管理行政主管部门同意或者批准的事项，城市管理行政主管部门应当公布具体的同意或者批准条件。
正向行为及其限定核对
-/
def check_14f988fc7124_42 : Rule :=
  ⟨"本条例规定由城市管理行政主管部门同意或者批准的事项，城市管理行政主管部门", .duty, none, "公布", "具体的同意或者批准条件"⟩
theorem rule_14f988fc7124_42 (e : Evidence) :
    review check_14f988fc7124_42 e = .fulfilled ∨ review check_14f988fc7124_42 e = .exercised ∨
      review check_14f988fc7124_42 e = .prohibited ↔ occurred check_14f988fc7124_42 e :=
  event_iff check_14f988fc7124_42 e
example : tests check_14f988fc7124_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
