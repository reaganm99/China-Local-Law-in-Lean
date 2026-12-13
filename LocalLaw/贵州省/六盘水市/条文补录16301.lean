import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第十一条（节选）　符合下列条件之一的城市山体，应当列入一类保护城市山体名录：（一）位于国家和省级风景名胜区的核心景区，各级各类自然保护区的核心区、缓冲区内；（二）具有重要的历史人文价值，构成城市记忆重要组成部分；
按引导语核对前两项的归属
-/
def check_32e302150251_11 : Rule :=
  ⟨"符合下列条件之一的城市山体，应当列入一类保护城市山体名录", .member, "位于国家和省级风景名胜区的核心景区，各级各类自然保护区的核心区、缓冲区内", "具有重要的历史人文价值，构成城市记忆重要组成部分"⟩
theorem rule_32e302150251_11 (e : Evidence) (i : Position) :
    review check_32e302150251_11 e i = .listed ↔
    e.applies check_32e302150251_11 i (words check_32e302150251_11 i) = .yes ∧
    e.fact check_32e302150251_11 i (words check_32e302150251_11 i) = .yes :=
  positive_iff check_32e302150251_11 e i
example : tests check_32e302150251_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第四十七条（节选）　本条例中下列用语的含义：（一）生活垃圾，是指在日常生活或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物；（二）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
按引导语核对前两项的归属
-/
def check_df16c6745c49_47 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "生活垃圾，是指在日常生活或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物", "可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等"⟩
theorem rule_df16c6745c49_47 (e : Evidence) (i : Position) :
    review check_df16c6745c49_47 e i = .listed ↔
    e.applies check_df16c6745c49_47 i (words check_df16c6745c49_47 i) = .yes ∧
    e.fact check_df16c6745c49_47 i (words check_df16c6745c49_47 i) = .yes :=
  positive_iff check_df16c6745c49_47 e i
example : tests check_df16c6745c49_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
