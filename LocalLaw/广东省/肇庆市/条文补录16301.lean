import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第二十二条（节选）　本条例下列用语的含义：（一）畜禽养殖场，是指达到规模标准的畜禽养殖场，规模标准依据《中华人民共和国畜牧法》《畜禽规模养殖污染防治条例》等法律法规规定。（二）畜禽养殖户，是指未达到畜禽规模养殖场标准的养殖户。
按引导语核对前两项的归属
-/
def check_9a6424013e15_22 : Rule :=
  ⟨"本条例下列用语的含义", .member, "畜禽养殖场，是指达到规模标准的畜禽养殖场，规模标准依据《中华人民共和国畜牧法》《畜禽规模养殖污染防治条例》等法律法规规定", "畜禽养殖户，是指未达到畜禽规模养殖场标准的养殖户"⟩
theorem rule_9a6424013e15_22 (e : Evidence) (i : Position) :
    review check_9a6424013e15_22 e i = .listed ↔
    e.applies check_9a6424013e15_22 i (words check_9a6424013e15_22 i) = .yes ∧
    e.fact check_9a6424013e15_22 i (words check_9a6424013e15_22 i) = .yes :=
  positive_iff check_9a6424013e15_22 e i
example : tests check_9a6424013e15_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第十五条（节选）　在历史文化名城、名镇、名村、历史文化街区、历史地段、传统村落保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_89a2459f3a48_15 : Rule :=
  ⟨"在历史文化名城、名镇、名村、历史文化街区、历史地段、传统村落保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_89a2459f3a48_15 (e : Evidence) (i : Position) :
    review check_89a2459f3a48_15 e i = .prohibited ↔
    e.applies check_89a2459f3a48_15 i (words check_89a2459f3a48_15 i) = .yes ∧
    e.fact check_89a2459f3a48_15 i (words check_89a2459f3a48_15 i) = .yes :=
  positive_iff check_89a2459f3a48_15 e i
example : tests check_89a2459f3a48_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第十八条（节选）　公民应当遵守下列就医文明行为规范：（一）尊重医务人员，配合开展诊疗活动。（二）公民与医疗卫生机构或者医务人员发生纠纷时，应当通过合法的途径解决，不得在医疗卫生场所聚众闹事。
按引导语核对前两项的归属
-/
def check_72aa8655c830_18 : Rule :=
  ⟨"公民应当遵守下列就医文明行为规范", .member, "尊重医务人员，配合开展诊疗活动", "公民与医疗卫生机构或者医务人员发生纠纷时，应当通过合法的途径解决，不得在医疗卫生场所聚众闹事"⟩
theorem rule_72aa8655c830_18 (e : Evidence) (i : Position) :
    review check_72aa8655c830_18 e i = .listed ↔
    e.applies check_72aa8655c830_18 i (words check_72aa8655c830_18 i) = .yes ∧
    e.fact check_72aa8655c830_18 i (words check_72aa8655c830_18 i) = .yes :=
  positive_iff check_72aa8655c830_18 e i
example : tests check_72aa8655c830_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
