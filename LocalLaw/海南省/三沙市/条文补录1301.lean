import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第二十一条（节选）　市人大常委会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_6d38f7a3b3a0_21 : Rule := ⟨.direct, "市人大常委会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_6d38f7a3b3a0_21 (e : Evidence) :
    review check_6d38f7a3b3a0_21 e = .conflict ↔ conflictFacts check_6d38f7a3b3a0_21 e :=
  conflict_iff check_6d38f7a3b3a0_21 e
example : tests check_6d38f7a3b3a0_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第二十一条（节选）　严禁在海上焚烧废弃物。
直接禁止行为
-/
def check_461eca087b79_21 : Rule := ⟨.direct, "", "", "在海上焚烧废弃物"⟩
theorem rule_461eca087b79_21 (e : Evidence) :
    review check_461eca087b79_21 e = .conflict ↔ conflictFacts check_461eca087b79_21 e :=
  conflict_iff check_461eca087b79_21 e
example : tests check_461eca087b79_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第十六条（节选）　禁止捕捉、杀害海龟、采挖海龟卵。
直接禁止行为
-/
def check_3158c292a873_16 : Rule := ⟨.direct, "", "", "捕捉、杀害海龟、采挖海龟卵"⟩
theorem rule_3158c292a873_16 (e : Evidence) :
    review check_3158c292a873_16 e = .conflict ↔ conflictFacts check_3158c292a873_16 e :=
  conflict_iff check_3158c292a873_16 e
example : tests check_3158c292a873_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第二十条（节选）　禁止在市区内饲养家畜家禽。
直接禁止行为
-/
def check_42d0ff8b8187_20 : Rule := ⟨.direct, "", "", "在市区内饲养家畜家禽"⟩
theorem rule_42d0ff8b8187_20 (e : Evidence) :
    review check_42d0ff8b8187_20 e = .conflict ↔ conflictFacts check_42d0ff8b8187_20 e :=
  conflict_iff check_42d0ff8b8187_20 e
example : tests check_42d0ff8b8187_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
