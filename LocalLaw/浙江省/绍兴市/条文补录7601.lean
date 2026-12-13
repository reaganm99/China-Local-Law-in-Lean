import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第四条（节选）　制定地方性法规应当遵循立法法规定的基本原则，
正向行为及其限定核对
-/
def check_1d643f0b43b8_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "遵循", "立法法规定的基本原则"⟩
theorem rule_1d643f0b43b8_4 (e : Evidence) :
    review check_1d643f0b43b8_4 e = .fulfilled ∨ review check_1d643f0b43b8_4 e = .exercised ∨
      review check_1d643f0b43b8_4 e = .prohibited ↔ occurred check_1d643f0b43b8_4 e :=
  event_iff check_1d643f0b43b8_4 e
example : tests check_1d643f0b43b8_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第五十一条（节选）　地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_1d643f0b43b8_51 : Rule :=
  ⟨"地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_1d643f0b43b8_51 (e : Evidence) :
    review check_1d643f0b43b8_51 e = .fulfilled ∨ review check_1d643f0b43b8_51 e = .exercised ∨
      review check_1d643f0b43b8_51 e = .prohibited ↔ occurred check_1d643f0b43b8_51 e :=
  event_iff check_1d643f0b43b8_51 e
example : tests check_1d643f0b43b8_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第四条（节选）　供电、供水、供气、供热、排水、通信等相关单位应当保障城市轨道交通正常建设和运营需要。
正向行为及其限定核对
-/
def check_1cd8e404c84f_4 : Rule :=
  ⟨"供电、供水、供气、供热、排水、通信等相关单位", .duty, none, "保障", "城市轨道交通正常建设和运营需要"⟩
theorem rule_1cd8e404c84f_4 (e : Evidence) :
    review check_1cd8e404c84f_4 e = .fulfilled ∨ review check_1cd8e404c84f_4 e = .exercised ∨
      review check_1cd8e404c84f_4 e = .prohibited ↔ occurred check_1cd8e404c84f_4 e :=
  event_iff check_1cd8e404c84f_4 e
example : tests check_1cd8e404c84f_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第十条（节选）　业主大会会议可以采用集体讨论或者书面、网络征求意见的形式。
可选行为及其限定核对
-/
def check_c234ef54cf3c_10 : Rule :=
  ⟨"业主大会会议", .option, none, "采用", "集体讨论或者书面、网络征求意见的形式"⟩
theorem rule_c234ef54cf3c_10 (e : Evidence) :
    review check_c234ef54cf3c_10 e = .fulfilled ∨ review check_c234ef54cf3c_10 e = .exercised ∨
      review check_c234ef54cf3c_10 e = .prohibited ↔ occurred check_c234ef54cf3c_10 e :=
  event_iff check_c234ef54cf3c_10 e
example : tests check_c234ef54cf3c_10 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
