import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第三十七条（节选）　禁止从事下列危及排水设施安全的活动：（一）损毁、盗窃排水设施；（二）穿凿、堵塞排水设施；
按引导语核对前两项禁止事项
-/
def check_b81ffa0b4bf9_37 : Rule :=
  ⟨"禁止从事下列危及排水设施安全的活动", .ban, "损毁、盗窃排水设施", "穿凿、堵塞排水设施"⟩
theorem rule_b81ffa0b4bf9_37 (e : Evidence) (i : Position) :
    review check_b81ffa0b4bf9_37 e i = .prohibited ↔
    e.applies check_b81ffa0b4bf9_37 i (words check_b81ffa0b4bf9_37 i) = .yes ∧
    e.fact check_b81ffa0b4bf9_37 i (words check_b81ffa0b4bf9_37 i) = .yes :=
  positive_iff check_b81ffa0b4bf9_37 e i
example : tests check_b81ffa0b4bf9_37 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第十条（节选）　下列重点防控单位应当制定本单位极端天气应急预案，并报行业主管部门备案：（一）铁路、航空、道路运输等公共交通运营单位；（二）学校、医院、商场、宾馆、企业、大型超市、幼托机构、养老机构、旅游景区、文化体育场馆等场所的经营、管理单位；
按引导语核对前两项的归属
-/
def check_aaaf00b61ab1_10 : Rule :=
  ⟨"下列重点防控单位应当制定本单位极端天气应急预案，并报行业主管部门备案", .member, "铁路、航空、道路运输等公共交通运营单位", "学校、医院、商场、宾馆、企业、大型超市、幼托机构、养老机构、旅游景区、文化体育场馆等场所的经营、管理单位"⟩
theorem rule_aaaf00b61ab1_10 (e : Evidence) (i : Position) :
    review check_aaaf00b61ab1_10 e i = .listed ↔
    e.applies check_aaaf00b61ab1_10 i (words check_aaaf00b61ab1_10 i) = .yes ∧
    e.fact check_aaaf00b61ab1_10 i (words check_aaaf00b61ab1_10 i) = .yes :=
  positive_iff check_aaaf00b61ab1_10 e i
example : tests check_aaaf00b61ab1_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第七条（节选）　保护区管理机构负责保护区保护、规划、管理、利用和建设的具体工作，其主要职责是：（一）贯彻执行国家有关自然保护的法律、法规和方针、政策；（二）制定保护区生态保护绩效考核等管理制度；
按引导语核对前两项义务
-/
def check_8b0ce4593f62_7 : Rule :=
  ⟨"保护区管理机构负责保护区保护、规划、管理、利用和建设的具体工作，其主要职责是", .must, "贯彻执行国家有关自然保护的法律、法规和方针、政策", "制定保护区生态保护绩效考核等管理制度"⟩
theorem rule_8b0ce4593f62_7 (e : Evidence) (i : Position) :
    review check_8b0ce4593f62_7 e i = .fulfilled ↔
    e.applies check_8b0ce4593f62_7 i (words check_8b0ce4593f62_7 i) = .yes ∧
    e.fact check_8b0ce4593f62_7 i (words check_8b0ce4593f62_7 i) = .yes :=
  positive_iff check_8b0ce4593f62_7 e i
example : tests check_8b0ce4593f62_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文节选
第三条（节选）　保护对象包括：（一）蒙医正骨医药医疗知识；（二）与蒙医正骨密切相关的医疗技能、技法、器材以及用具；
按引导语核对前两项的归属
-/
def check_79a6c54cd685_3 : Rule :=
  ⟨"保护对象包括", .member, "蒙医正骨医药医疗知识", "与蒙医正骨密切相关的医疗技能、技法、器材以及用具"⟩
theorem rule_79a6c54cd685_3 (e : Evidence) (i : Position) :
    review check_79a6c54cd685_3 e i = .listed ↔
    e.applies check_79a6c54cd685_3 i (words check_79a6c54cd685_3 i) = .yes ∧
    e.fact check_79a6c54cd685_3 i (words check_79a6c54cd685_3 i) = .yes :=
  positive_iff check_79a6c54cd685_3 e i
example : tests check_79a6c54cd685_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
