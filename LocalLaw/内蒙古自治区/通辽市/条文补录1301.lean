import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第十二条（节选）　阳台外、窗外、屋顶和外走廊不得擅自安装、堆放或者吊挂有碍市容、危及安全的物品。
擅自行为限制
-/
def check_a49dbf7bc2f6_12 : Rule := ⟨.unilateral, "阳台外、窗外、屋顶和外走廊", "擅自", "安装、堆放或者吊挂有碍市容、危及安全的物品"⟩
theorem rule_a49dbf7bc2f6_12 (e : Evidence) :
    review check_a49dbf7bc2f6_12 e = .conflict ↔ conflictFacts check_a49dbf7bc2f6_12 e :=
  conflict_iff check_a49dbf7bc2f6_12 e
example : tests check_a49dbf7bc2f6_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第十七条（节选）　沿街和广场周边的经营者不得在店外堆放、吊挂、晾晒有碍市容的物品；
直接禁止行为
-/
def check_a49dbf7bc2f6_17 : Rule := ⟨.direct, "沿街和广场周边的经营者", "", "在店外堆放、吊挂、晾晒有碍市容的物品"⟩
theorem rule_a49dbf7bc2f6_17 (e : Evidence) :
    review check_a49dbf7bc2f6_17 e = .conflict ↔ conflictFacts check_a49dbf7bc2f6_17 e :=
  conflict_iff check_a49dbf7bc2f6_17 e
example : tests check_a49dbf7bc2f6_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第二十四条（节选）　禁止在景观照明设施架设线缆、安置其他设施或者接用电源。
直接禁止行为
-/
def check_a49dbf7bc2f6_24 : Rule := ⟨.direct, "", "", "在景观照明设施架设线缆、安置其他设施或者接用电源"⟩
theorem rule_a49dbf7bc2f6_24 (e : Evidence) :
    review check_a49dbf7bc2f6_24 e = .conflict ↔ conflictFacts check_a49dbf7bc2f6_24 e :=
  conflict_iff check_a49dbf7bc2f6_24 e
example : tests check_a49dbf7bc2f6_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第十条（节选）　在雨污分流的区域，雨水管网、污水管网不得相互混接。
直接禁止行为
-/
def check_b81ffa0b4bf9_10 : Rule := ⟨.direct, "在雨污分流的区域，雨水管网、污水管网", "", "相互混接"⟩
theorem rule_b81ffa0b4bf9_10 (e : Evidence) :
    review check_b81ffa0b4bf9_10 e = .conflict ↔ conflictFacts check_b81ffa0b4bf9_10 e :=
  conflict_iff check_b81ffa0b4bf9_10 e
example : tests check_b81ffa0b4bf9_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第十七条（节选）　气象预报最大风速达到七级以上时，禁止进行露天采矿、土石方施工、拆迁施工和其他易产生扬尘的作业。
直接禁止行为
-/
def check_85a8039595e2_17 : Rule := ⟨.direct, "气象预报最大风速达到七级以上时，", "", "进行露天采矿、土石方施工、拆迁施工和其他易产生扬尘的作业"⟩
theorem rule_85a8039595e2_17 (e : Evidence) :
    review check_85a8039595e2_17 e = .conflict ↔ conflictFacts check_85a8039595e2_17 e :=
  conflict_iff check_85a8039595e2_17 e
example : tests check_85a8039595e2_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第十八条（节选）　高污染燃料禁燃区范围内，禁止储存、销售、燃用煤炭、重油、渣油等高污染燃料。
直接禁止行为
-/
def check_85a8039595e2_18 : Rule := ⟨.direct, "高污染燃料禁燃区范围内，", "", "储存、销售、燃用煤炭、重油、渣油等高污染燃料"⟩
theorem rule_85a8039595e2_18 (e : Evidence) :
    review check_85a8039595e2_18 e = .conflict ↔ conflictFacts check_85a8039595e2_18 e :=
  conflict_iff check_85a8039595e2_18 e
example : tests check_85a8039595e2_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第十七条（节选）　禁止通过虚报沙化土地治理面积、冒领等手段骗取财政生态保护补助资金。
直接禁止行为
-/
def check_9fc27101db85_17 : Rule := ⟨.direct, "", "", "通过虚报沙化土地治理面积、冒领等手段骗取财政生态保护补助资金"⟩
theorem rule_9fc27101db85_17 (e : Evidence) :
    review check_9fc27101db85_17 e = .conflict ↔ conflictFacts check_9fc27101db85_17 e :=
  conflict_iff check_9fc27101db85_17 e
example : tests check_9fc27101db85_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第十条（节选）　禁止包办、买卖婚姻和其他干涉婚姻自由的行为；
直接禁止行为
-/
def check_bb92fda25d60_10 : Rule := ⟨.direct, "", "", "包办、买卖婚姻和其他干涉婚姻自由的行为"⟩
theorem rule_bb92fda25d60_10 (e : Evidence) :
    review check_bb92fda25d60_10 e = .conflict ↔ conflictFacts check_bb92fda25d60_10 e :=
  conflict_iff check_bb92fda25d60_10 e
example : tests check_bb92fda25d60_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第十一条（节选）　禁止制造、销售封建迷信的丧葬用品；
直接禁止行为
-/
def check_bb92fda25d60_11 : Rule := ⟨.direct, "", "", "制造、销售封建迷信的丧葬用品"⟩
theorem rule_bb92fda25d60_11 (e : Evidence) :
    review check_bb92fda25d60_11 e = .conflict ↔ conflictFacts check_bb92fda25d60_11 e :=
  conflict_iff check_bb92fda25d60_11 e
example : tests check_bb92fda25d60_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第六条（节选）　所需检验费用由同级预算列支，不得向被检验人收取。
直接禁止行为
-/
def check_0c2dd2b2e6f6_6 : Rule := ⟨.direct, "所需检验费用由同级预算列支，", "", "向被检验人收取"⟩
theorem rule_0c2dd2b2e6f6_6 (e : Evidence) :
    review check_0c2dd2b2e6f6_6 e = .conflict ↔ conflictFacts check_0c2dd2b2e6f6_6 e :=
  conflict_iff check_0c2dd2b2e6f6_6 e
example : tests check_0c2dd2b2e6f6_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
