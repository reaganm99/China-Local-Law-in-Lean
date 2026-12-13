import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第十三条（节选）　村庄设计应当尊重村庄原有格局和传统村落风貌，
正向行为及其限定核对
-/
def check_a64400ca802b_13 : Rule :=
  ⟨"村庄设计", .duty, none, "尊重", "村庄原有格局和传统村落风貌"⟩
theorem rule_a64400ca802b_13 (e : Evidence) :
    review check_a64400ca802b_13 e = .fulfilled ∨ review check_a64400ca802b_13 e = .exercised ∨
      review check_a64400ca802b_13 e = .prohibited ↔ occurred check_a64400ca802b_13 e :=
  event_iff check_a64400ca802b_13 e
example : tests check_a64400ca802b_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第四十一条（节选）　县（区）、乡镇人民政府应当建设综合便民服务机构，
正向行为及其限定核对
-/
def check_a64400ca802b_41 : Rule :=
  ⟨"县（区）、乡镇人民政府", .duty, none, "建设", "综合便民服务机构"⟩
theorem rule_a64400ca802b_41 (e : Evidence) :
    review check_a64400ca802b_41 e = .fulfilled ∨ review check_a64400ca802b_41 e = .exercised ∨
      review check_a64400ca802b_41 e = .prohibited ↔ occurred check_a64400ca802b_41 e :=
  event_iff check_a64400ca802b_41 e
example : tests check_a64400ca802b_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第十八条（节选）　市人民政府、宕昌县人民政府应当加强哈达铺红军长征民间藏品的征集、收藏和管理，
正向行为及其限定核对
-/
def check_df932d460ccb_18 : Rule :=
  ⟨"市人民政府、宕昌县人民政府", .duty, none, "加强", "哈达铺红军长征民间藏品的征集、收藏和管理"⟩
theorem rule_df932d460ccb_18 (e : Evidence) :
    review check_df932d460ccb_18 e = .fulfilled ∨ review check_df932d460ccb_18 e = .exercised ∨
      review check_df932d460ccb_18 e = .prohibited ↔ occurred check_df932d460ccb_18 e :=
  event_iff check_df932d460ccb_18 e
example : tests check_df932d460ccb_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第四十三条（节选）　市、县（区）人民政府依照本条例，结合当地实际，可以制定具体的管理办法。
可选行为及其限定核对
-/
def check_0eab1c420efe_43 : Rule :=
  ⟨"市、县（区）人民政府依照本条例，结合当地实际，", .option, none, "制定", "具体的管理办法"⟩
theorem rule_0eab1c420efe_43 (e : Evidence) :
    review check_0eab1c420efe_43 e = .fulfilled ∨ review check_0eab1c420efe_43 e = .exercised ∨
      review check_0eab1c420efe_43 e = .prohibited ↔ occurred check_0eab1c420efe_43 e :=
  event_iff check_0eab1c420efe_43 e
example : tests check_0eab1c420efe_43 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第九条（节选）　业主、业主大会、业主委员会、建设单位、物业服务人或者有关部门可以委托具备相应专业资质的物业服务第三方评估机构，
可选行为及其限定核对
-/
def check_7c74d41aef51_9 : Rule :=
  ⟨"业主、业主大会、业主委员会、建设单位、物业服务人或者有关部门", .option, none, "委托", "具备相应专业资质的物业服务第三方评估机构"⟩
theorem rule_7c74d41aef51_9 (e : Evidence) :
    review check_7c74d41aef51_9 e = .fulfilled ∨ review check_7c74d41aef51_9 e = .exercised ∨
      review check_7c74d41aef51_9 e = .prohibited ↔ occurred check_7c74d41aef51_9 e :=
  event_iff check_7c74d41aef51_9 e
example : tests check_7c74d41aef51_9 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
