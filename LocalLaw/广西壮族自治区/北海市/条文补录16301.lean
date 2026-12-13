import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第十七条（节选）　市场开办者应当按照下列要求，履行环境卫生职责：（一）配备密闭式垃圾分类收集容器，对垃圾日产日清；（二）配备专（兼）职保洁人员，保持农贸市场环境整洁卫生；
按引导语核对前两项义务
-/
def check_1ceda34ac6d6_17 : Rule :=
  ⟨"市场开办者应当按照下列要求，履行环境卫生职责", .must, "配备密闭式垃圾分类收集容器，对垃圾日产日清", "配备专（兼）职保洁人员，保持农贸市场环境整洁卫生"⟩
theorem rule_1ceda34ac6d6_17 (e : Evidence) (i : Position) :
    review check_1ceda34ac6d6_17 e i = .fulfilled ↔
    e.applies check_1ceda34ac6d6_17 i (words check_1ceda34ac6d6_17 i) = .yes ∧
    e.fact check_1ceda34ac6d6_17 i (words check_1ceda34ac6d6_17 i) = .yes :=
  positive_iff check_1ceda34ac6d6_17 e i
example : tests check_1ceda34ac6d6_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第三十二条（节选）　违反本条例第二十一条规定，在合浦汉墓群的建设控制地带内有下列行为之一的，按照下列规定给予处罚；构成犯罪的，依法追究刑事责任：（一）违反第一项规定，建设污染合浦汉墓群及其环境的设施的，由环境保护行政部门依照有关法律、法规的规定给予处罚；（二）违反第二项规定，建设歪曲、损害合浦汉墓群真实性的各类人造景观、景点的，由文物行政部门责令限期整改。
按引导语核对前两项的归属
-/
def check_8db319d20e08_32 : Rule :=
  ⟨"违反本条例第二十一条规定，在合浦汉墓群的建设控制地带内有下列行为之一的，按照下列规定给予处罚；构成犯罪的，依法追究刑事责任", .member, "违反第一项规定，建设污染合浦汉墓群及其环境的设施的，由环境保护行政部门依照有关法律、法规的规定给予处罚", "违反第二项规定，建设歪曲、损害合浦汉墓群真实性的各类人造景观、景点的，由文物行政部门责令限期整改"⟩
theorem rule_8db319d20e08_32 (e : Evidence) (i : Position) :
    review check_8db319d20e08_32 e i = .listed ↔
    e.applies check_8db319d20e08_32 i (words check_8db319d20e08_32 i) = .yes ∧
    e.fact check_8db319d20e08_32 i (words check_8db319d20e08_32 i) = .yes :=
  positive_iff check_8db319d20e08_32 e i
example : tests check_8db319d20e08_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第二十八条（节选）　任何单位和个人不得在海滩实施下列行为：（一）擅自摆卖物品；（二）烹饪、烧烤食品；
按引导语核对前两项禁止事项
-/
def check_1a2c3b94b74e_28 : Rule :=
  ⟨"任何单位和个人不得在海滩实施下列行为", .ban, "擅自摆卖物品", "烹饪、烧烤食品"⟩
theorem rule_1a2c3b94b74e_28 (e : Evidence) (i : Position) :
    review check_1a2c3b94b74e_28 e i = .prohibited ↔
    e.applies check_1a2c3b94b74e_28 i (words check_1a2c3b94b74e_28 i) = .yes ∧
    e.fact check_1a2c3b94b74e_28 i (words check_1a2c3b94b74e_28 i) = .yes :=
  positive_iff check_1a2c3b94b74e_28 e i
example : tests check_1a2c3b94b74e_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
