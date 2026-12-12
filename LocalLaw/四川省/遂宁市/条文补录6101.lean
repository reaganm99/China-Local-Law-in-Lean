import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第六条（节选）　市、县（市、区）人民政府应当重点从以下几个方面为海绵城市建设管理提供支持和保障：（一）加强人才队伍建设，鼓励开展行业培训、技术交流等活动；（二）广泛开展科普宣传，引导、鼓励单位和个人参与海绵城市建设管理；
列举前两项分别核对
-/
def check_e854c666f069_6 : Rule :=
  ⟨"市、县（市、区）人民政府应当重点从以下几个方面为海绵城市建设管理提供支持和保障", .must, "加强人才队伍建设，鼓励开展行业培训、技术交流等活动", "广泛开展科普宣传，引导、鼓励单位和个人参与海绵城市建设管理"⟩
theorem rule_e854c666f069_6 (e : Evidence) (i : Position) :
    review check_e854c666f069_6 e i = .fulfilled ↔
    e.applies check_e854c666f069_6 i (words check_e854c666f069_6 i) = .yes ∧
    e.fact check_e854c666f069_6 i (words check_e854c666f069_6 i) = .yes :=
  positive_iff check_e854c666f069_6 e i
example : tests check_e854c666f069_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第十七条（节选）　业主共有资金包括：（一）业主共同决定由全体业主分摊交存的费用；（二）利用业主共有的建（构）筑物、停车场地、泳池、房屋外墙、电梯等共有部分从事经营活动，扣除合理成本之后产生的收益；
列举前两项归类核对
-/
def check_8fcc0df56b5b_17 : Rule :=
  ⟨"业主共有资金包括", .member, "业主共同决定由全体业主分摊交存的费用", "利用业主共有的建（构）筑物、停车场地、泳池、房屋外墙、电梯等共有部分从事经营活动，扣除合理成本之后产生的收益"⟩
theorem rule_8fcc0df56b5b_17 (e : Evidence) (i : Position) :
    review check_8fcc0df56b5b_17 e i = .listed ↔
    e.applies check_8fcc0df56b5b_17 i (words check_8fcc0df56b5b_17 i) = .yes ∧
    e.fact check_8fcc0df56b5b_17 i (words check_8fcc0df56b5b_17 i) = .yes :=
  positive_iff check_8fcc0df56b5b_17 e i
example : tests check_8fcc0df56b5b_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
