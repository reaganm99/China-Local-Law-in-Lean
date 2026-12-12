import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第八条（节选）　本市行政区域内禁止饲养烈性犬、大型犬。
直接禁止行为
-/
def check_e9d04fe8975e_8 : Rule := ⟨.direct, "本市行政区域内", "", "饲养烈性犬、大型犬"⟩
theorem rule_e9d04fe8975e_8 (e : Evidence) :
    review check_e9d04fe8975e_8 e = .conflict ↔ conflictFacts check_e9d04fe8975e_8 e :=
  conflict_iff check_e9d04fe8975e_8 e
example : tests check_e9d04fe8975e_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第十六条（节选）　禁止在市和县（市、区）人民政府确定的主要街道和重点区域的公共场所上空新建架空电力、通讯、电视、广播等管线设施。
直接禁止行为
-/
def check_4a8c5ce4c918_16 : Rule := ⟨.direct, "", "", "在市和县（市、区）人民政府确定的主要街道和重点区域的公共场所上空新建架空电力、通讯、电视、广播等管线设施"⟩
theorem rule_4a8c5ce4c918_16 (e : Evidence) :
    review check_4a8c5ce4c918_16 e = .conflict ↔ conflictFacts check_4a8c5ce4c918_16 e :=
  conflict_iff check_4a8c5ce4c918_16 e
example : tests check_4a8c5ce4c918_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第十七条（节选）　禁止在畜禽养殖废弃物收集、贮存、清运、处置和利用过程中随意倾倒、堆放、丢弃、遗撒。
直接禁止行为
-/
def check_6d3924ce6023_17 : Rule := ⟨.direct, "", "", "在畜禽养殖废弃物收集、贮存、清运、处置和利用过程中随意倾倒、堆放、丢弃、遗撒"⟩
theorem rule_6d3924ce6023_17 (e : Evidence) :
    review check_6d3924ce6023_17 e = .conflict ↔ conflictFacts check_6d3924ce6023_17 e :=
  conflict_iff check_6d3924ce6023_17 e
example : tests check_6d3924ce6023_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
