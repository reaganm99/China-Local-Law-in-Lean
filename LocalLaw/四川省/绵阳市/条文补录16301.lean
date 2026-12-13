import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第三十六条（节选）　收容留检场所负责收容下列犬只：（一）无主犬；（二）遗失犬、遗弃犬；
按引导语核对前两项的归属
-/
def check_f16a70cecd1a_36 : Rule :=
  ⟨"收容留检场所负责收容下列犬只", .member, "无主犬", "遗失犬、遗弃犬"⟩
theorem rule_f16a70cecd1a_36 (e : Evidence) (i : Position) :
    review check_f16a70cecd1a_36 e i = .listed ↔
    e.applies check_f16a70cecd1a_36 i (words check_f16a70cecd1a_36 i) = .yes ∧
    e.fact check_f16a70cecd1a_36 i (words check_f16a70cecd1a_36 i) = .yes :=
  positive_iff check_f16a70cecd1a_36 e i
example : tests check_f16a70cecd1a_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第二十六条（节选）　在交通出行方面，重点治理下列行为：（一）驾驶机动车、非机动车不遵守交通信号指示灯、逆向行驶和超速行驶、不礼让行人；（二）驾驶机动车不按照规定车道行驶、随意变更车道、超车不提前开启转向灯、夜间违规使用远光灯，随意鸣笛；
按引导语核对前两项的归属
-/
def check_b44bda08991f_26 : Rule :=
  ⟨"在交通出行方面，重点治理下列行为", .member, "驾驶机动车、非机动车不遵守交通信号指示灯、逆向行驶和超速行驶、不礼让行人", "驾驶机动车不按照规定车道行驶、随意变更车道、超车不提前开启转向灯、夜间违规使用远光灯，随意鸣笛"⟩
theorem rule_b44bda08991f_26 (e : Evidence) (i : Position) :
    review check_b44bda08991f_26 e i = .listed ↔
    e.applies check_b44bda08991f_26 i (words check_b44bda08991f_26 i) = .yes ∧
    e.fact check_b44bda08991f_26 i (words check_b44bda08991f_26 i) = .yes :=
  positive_iff check_b44bda08991f_26 e i
example : tests check_b44bda08991f_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第二十七条（节选）　在社区生活方面，重点治理下列行为：（一）在楼道等公共区域堆放杂物；（二）违反规定装修作业或者室内活动产生噪声，干扰周围生活环境；
按引导语核对前两项的归属
-/
def check_b44bda08991f_27 : Rule :=
  ⟨"在社区生活方面，重点治理下列行为", .member, "在楼道等公共区域堆放杂物", "违反规定装修作业或者室内活动产生噪声，干扰周围生活环境"⟩
theorem rule_b44bda08991f_27 (e : Evidence) (i : Position) :
    review check_b44bda08991f_27 e i = .listed ↔
    e.applies check_b44bda08991f_27 i (words check_b44bda08991f_27 i) = .yes ∧
    e.fact check_b44bda08991f_27 i (words check_b44bda08991f_27 i) = .yes :=
  positive_iff check_b44bda08991f_27 e i
example : tests check_b44bda08991f_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第二十八条（节选）　在农村环境卫生方面，重点治理下列行为：（一）随意倾倒生活垃圾、畜禽粪便、生活污水；（二）在禁烧区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
按引导语核对前两项的归属
-/
def check_b44bda08991f_28 : Rule :=
  ⟨"在农村环境卫生方面，重点治理下列行为", .member, "随意倾倒生活垃圾、畜禽粪便、生活污水", "在禁烧区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_b44bda08991f_28 (e : Evidence) (i : Position) :
    review check_b44bda08991f_28 e i = .listed ↔
    e.applies check_b44bda08991f_28 i (words check_b44bda08991f_28 i) = .yes ∧
    e.fact check_b44bda08991f_28 i (words check_b44bda08991f_28 i) = .yes :=
  positive_iff check_b44bda08991f_28 e i
example : tests check_b44bda08991f_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第三十四条（节选）　国家机关应当在文明行为促进工作中发挥示范作用，体现社会文明进步的要求：（一）坚持公平公正，在制定经济社会政策、重大改革措施以及与群众利益密切相关政策时，广泛听取意见，兼顾各方利益；（二）坚持诚实信用，在债务融资、政府采购、招标投标等市场交易领域严格履行约定义务；
按引导语核对前两项的归属
-/
def check_b44bda08991f_34 : Rule :=
  ⟨"国家机关应当在文明行为促进工作中发挥示范作用，体现社会文明进步的要求", .member, "坚持公平公正，在制定经济社会政策、重大改革措施以及与群众利益密切相关政策时，广泛听取意见，兼顾各方利益", "坚持诚实信用，在债务融资、政府采购、招标投标等市场交易领域严格履行约定义务"⟩
theorem rule_b44bda08991f_34 (e : Evidence) (i : Position) :
    review check_b44bda08991f_34 e i = .listed ↔
    e.applies check_b44bda08991f_34 i (words check_b44bda08991f_34 i) = .yes ∧
    e.fact check_b44bda08991f_34 i (words check_b44bda08991f_34 i) = .yes :=
  positive_iff check_b44bda08991f_34 e i
example : tests check_b44bda08991f_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
