import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第六条（节选）　消费者享有《中华人民共和国消费者权益保护法》和其他法律、法规规定的各项权利。
特定人享有权益或待遇的条件
-/
def check_7193f0a2cdcc_6 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "《中华人民共和国消费者权益保护法》和其他法律、法规规定的各项权利", .right⟩
theorem rule_7193f0a2cdcc_6 (e : Evidence) :
    review check_7193f0a2cdcc_6 e = outcome check_7193f0a2cdcc_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7193f0a2cdcc_6.context = .yes ∧ e.party check_7193f0a2cdcc_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7193f0a2cdcc_6.action = .yes ∧ qualification check_7193f0a2cdcc_6 e = .yes :=
  review_iff check_7193f0a2cdcc_6 e
example : tests check_7193f0a2cdcc_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第二十五条（节选）　开发区及其所属园区内的企业享受国家和省、市有关开发区的优惠政策。
特定人享有权益或待遇的条件
-/
def check_55d766e71e23_25 : Rule :=
  ⟨"本条适用范围与共同条件", "开发区及其所属园区内的企业", "", "国家和省、市有关开发区的优惠政策", .right⟩
theorem rule_55d766e71e23_25 (e : Evidence) :
    review check_55d766e71e23_25 e = outcome check_55d766e71e23_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_55d766e71e23_25.context = .yes ∧ e.party check_55d766e71e23_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55d766e71e23_25.action = .yes ∧ qualification check_55d766e71e23_25 e = .yes :=
  review_iff check_55d766e71e23_25 e
example : tests check_55d766e71e23_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第五条（节选）　国家机关、开发区管理委员会、公立非营利机构和人民团体，负有改革创新的工作职责。
特定人义务与承担记录
-/
def check_9d14d03d1de7_5 : Rule :=
  ⟨"国家机关、开发区管理委员会、公立非营利机构和人民团体，", "本分句依上下文确定的适用主体", "", "改革创新的工作职责", .duty⟩
theorem rule_9d14d03d1de7_5 (e : Evidence) :
    review check_9d14d03d1de7_5 e = outcome check_9d14d03d1de7_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d14d03d1de7_5.context = .yes ∧ e.party check_9d14d03d1de7_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d14d03d1de7_5.action = .yes ∧ qualification check_9d14d03d1de7_5 e = .yes :=
  review_iff check_9d14d03d1de7_5 e
example : tests check_9d14d03d1de7_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第二十八条（节选）　已婚流动人口免费享受国家规定的基本项目的计划生育技术服务。
特定人享有权益或待遇的条件
-/
def check_4c967de3368c_28 : Rule :=
  ⟨"已婚流动人口免费", "本分句依上下文确定的适用主体", "", "国家规定的基本项目的计划生育技术服务", .right⟩
theorem rule_4c967de3368c_28 (e : Evidence) :
    review check_4c967de3368c_28 e = outcome check_4c967de3368c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c967de3368c_28.context = .yes ∧ e.party check_4c967de3368c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c967de3368c_28.action = .yes ∧ qualification check_4c967de3368c_28 e = .yes :=
  review_iff check_4c967de3368c_28 e
example : tests check_4c967de3368c_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第四十二条（节选）　用户依法享有本条例规定和供用热合同约定的用热权。
特定人享有权益或待遇的条件
-/
def check_e4c0864c3966_42 : Rule :=
  ⟨"用户依法", "本分句依上下文确定的适用主体", "", "本条例规定和供用热合同约定的用热权", .right⟩
theorem rule_e4c0864c3966_42 (e : Evidence) :
    review check_e4c0864c3966_42 e = outcome check_e4c0864c3966_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4c0864c3966_42.context = .yes ∧ e.party check_e4c0864c3966_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4c0864c3966_42.action = .yes ∧ qualification check_e4c0864c3966_42 e = .yes :=
  review_iff check_e4c0864c3966_42 e
example : tests check_e4c0864c3966_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
