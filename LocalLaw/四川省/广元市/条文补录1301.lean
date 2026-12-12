import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第十八条（节选）　严厉打击串通招标、串通投标、骗取中标、违法确定中标人、转包或非法分包等违法行为，任何单位和个人不得以任何方式非法干涉招标投标活动。
直接禁止行为
-/
def check_d8e580e6f49d_18 : Rule := ⟨.direct, "严厉打击串通招标、串通投标、骗取中标、违法确定中标人、转包或非法分包等违法行为，任何单位和个人", "", "以任何方式非法干涉招标投标活动"⟩
theorem rule_d8e580e6f49d_18 (e : Evidence) :
    review check_d8e580e6f49d_18 e = .conflict ↔ conflictFacts check_d8e580e6f49d_18 e :=
  conflict_iff check_d8e580e6f49d_18 e
example : tests check_d8e580e6f49d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第十四条（节选）　公共绿地、屋顶、阳台、平台、外走廊、采光（通风）通道及窗外等公共、专有区域不得违章搭建、堆放、吊挂影响市容市貌的物品；
直接禁止行为
-/
def check_76ff025e8a28_14 : Rule := ⟨.direct, "公共绿地、屋顶、阳台、平台、外走廊、采光（通风）通道及窗外等公共、专有区域", "", "违章搭建、堆放、吊挂影响市容市貌的物品"⟩
theorem rule_76ff025e8a28_14 (e : Evidence) :
    review check_76ff025e8a28_14 e = .conflict ↔ conflictFacts check_76ff025e8a28_14 e :=
  conflict_iff check_76ff025e8a28_14 e
example : tests check_76ff025e8a28_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第十八条（节选）　互联网车辆租赁人不得随意停放车辆。
直接禁止行为
-/
def check_76ff025e8a28_18 : Rule := ⟨.direct, "互联网车辆租赁人", "", "随意停放车辆"⟩
theorem rule_76ff025e8a28_18 (e : Evidence) :
    review check_76ff025e8a28_18 e = .conflict ↔ conflictFacts check_76ff025e8a28_18 e :=
  conflict_iff check_76ff025e8a28_18 e
example : tests check_76ff025e8a28_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第三十一条（节选）　不得随意堆放、倾倒装饰装修垃圾、污水或者废弃物。
直接禁止行为
-/
def check_76ff025e8a28_31 : Rule := ⟨.direct, "", "", "随意堆放、倾倒装饰装修垃圾、污水或者废弃物"⟩
theorem rule_76ff025e8a28_31 (e : Evidence) :
    review check_76ff025e8a28_31 e = .conflict ↔ conflictFacts check_76ff025e8a28_31 e :=
  conflict_iff check_76ff025e8a28_31 e
example : tests check_76ff025e8a28_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第十八条（节选）　在饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_8c227f46cd81_18 : Rule := ⟨.direct, "在饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_8c227f46cd81_18 (e : Evidence) :
    review check_8c227f46cd81_18 e = .conflict ↔ conflictFacts check_8c227f46cd81_18 e :=
  conflict_iff check_8c227f46cd81_18 e
example : tests check_8c227f46cd81_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
