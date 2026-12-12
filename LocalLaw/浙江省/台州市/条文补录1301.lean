import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第二十七条（节选）　不得在主要街道和重点区域乞讨、卖艺或者进行麻将、扑克等影响市容的活动。
直接禁止行为
-/
def check_4a0e015fb313_27 : Rule := ⟨.direct, "", "", "在主要街道和重点区域乞讨、卖艺或者进行麻将、扑克等影响市容的活动"⟩
theorem rule_4a0e015fb313_27 (e : Evidence) :
    review check_4a0e015fb313_27 e = .conflict ↔ conflictFacts check_4a0e015fb313_27 e :=
  conflict_iff check_4a0e015fb313_27 e
example : tests check_4a0e015fb313_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文节选
第十一条（节选）　无关人员不得进入母婴室。
直接禁止行为
-/
def check_f51160a49b48_11 : Rule := ⟨.direct, "无关人员", "", "进入母婴室"⟩
theorem rule_f51160a49b48_11 (e : Evidence) :
    review check_f51160a49b48_11 e = .conflict ↔ conflictFacts check_f51160a49b48_11 e :=
  conflict_iff check_f51160a49b48_11 e
example : tests check_f51160a49b48_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第十条（节选）　规划为城市道路、城市公共绿地、城市河道等公共区域不得划入物业管理区域。
直接禁止行为
-/
def check_2a6797460486_10 : Rule := ⟨.direct, "规划为城市道路、城市公共绿地、城市河道等公共区域", "", "划入物业管理区域"⟩
theorem rule_2a6797460486_10 (e : Evidence) :
    review check_2a6797460486_10 e = .conflict ↔ conflictFacts check_2a6797460486_10 e :=
  conflict_iff check_2a6797460486_10 e
example : tests check_2a6797460486_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
