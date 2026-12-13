import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第十三条（节选）　公民应当参与文明乡村建设，遵守下列规定：（一）自觉践行村规民约，保护生态环境，美化人居环境，促进移风易俗，维护淳朴民风，养成文明健康生活方式；（二）文明节俭操办婚丧喜庆事宜，不索要、收受高价彩礼，不大操大办，不铺张浪费；
按引导语核对前两项义务
-/
def check_eb4b1286092b_13 : Rule :=
  ⟨"公民应当参与文明乡村建设，遵守下列规定", .must, "自觉践行村规民约，保护生态环境，美化人居环境，促进移风易俗，维护淳朴民风，养成文明健康生活方式", "文明节俭操办婚丧喜庆事宜，不索要、收受高价彩礼，不大操大办，不铺张浪费"⟩
theorem rule_eb4b1286092b_13 (e : Evidence) (i : Position) :
    review check_eb4b1286092b_13 e i = .fulfilled ↔
    e.applies check_eb4b1286092b_13 i (words check_eb4b1286092b_13 i) = .yes ∧
    e.fact check_eb4b1286092b_13 i (words check_eb4b1286092b_13 i) = .yes :=
  positive_iff check_eb4b1286092b_13 e i
example : tests check_eb4b1286092b_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第二十七条（节选）　二级保护区除第二十六条禁止的行为外，禁止下列行为：（一）擅自放牧、垂钓、游泳、洗涤污物，捡拾、损坏鸟卵；（二）在水体清洗车辆、船舶；
按引导语核对前两项的归属
-/
def check_9205a9b4e796_27 : Rule :=
  ⟨"二级保护区除第二十六条禁止的行为外，禁止下列行为", .member, "擅自放牧、垂钓、游泳、洗涤污物，捡拾、损坏鸟卵", "在水体清洗车辆、船舶"⟩
theorem rule_9205a9b4e796_27 (e : Evidence) (i : Position) :
    review check_9205a9b4e796_27 e i = .listed ↔
    e.applies check_9205a9b4e796_27 i (words check_9205a9b4e796_27 i) = .yes ∧
    e.fact check_9205a9b4e796_27 i (words check_9205a9b4e796_27 i) = .yes :=
  positive_iff check_9205a9b4e796_27 e i
example : tests check_9205a9b4e796_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
