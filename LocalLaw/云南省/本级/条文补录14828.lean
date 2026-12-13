import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第九条（节选）　禁止任何组织和个人侵占、哄抢、破坏或者非法查封、扣押、冻结、没收个体工商户和私营企业的合法财产。
直接禁止行为
-/
def check_0ba4a75d5e8c_9 : Rule := ⟨.direct, "", "", "任何组织和个人侵占、哄抢、破坏或者非法查封、扣押、冻结、没收个体工商户和私营企业的合法财产"⟩
theorem rule_0ba4a75d5e8c_9 (e : Evidence) :
    review check_0ba4a75d5e8c_9 e = .conflict ↔ conflictFacts check_0ba4a75d5e8c_9 e :=
  conflict_iff check_0ba4a75d5e8c_9 e
example : tests check_0ba4a75d5e8c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第四条（节选）　禁止任何单位和个人以任何形式侵占、破坏地热水资源。
直接禁止行为
-/
def check_edc736bcaab6_4 : Rule := ⟨.direct, "", "", "任何单位和个人以任何形式侵占、破坏地热水资源"⟩
theorem rule_edc736bcaab6_4 (e : Evidence) :
    review check_edc736bcaab6_4 e = .conflict ↔ conflictFacts check_edc736bcaab6_4 e :=
  conflict_iff check_edc736bcaab6_4 e
example : tests check_edc736bcaab6_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第十三条（节选）　禁止伪造、涂改、转让、出错、出租资质证书和设计图签。
直接禁止行为
-/
def check_5ef6de54a6c4_13 : Rule := ⟨.direct, "", "", "伪造、涂改、转让、出错、出租资质证书和设计图签"⟩
theorem rule_5ef6de54a6c4_13 (e : Evidence) :
    review check_5ef6de54a6c4_13 e = .conflict ↔ conflictFacts check_5ef6de54a6c4_13 e :=
  conflict_iff check_5ef6de54a6c4_13 e
example : tests check_5ef6de54a6c4_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第十二条（节选）　已在户籍所在地或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。
直接禁止行为
-/
def check_b17795a7fa49_12 : Rule := ⟨.direct, "已在户籍所在地或者居住村登记参加选举的村民，", "", "再参加其他地方村民委员会的选举"⟩
theorem rule_b17795a7fa49_12 (e : Evidence) :
    review check_b17795a7fa49_12 e = .conflict ↔ conflictFacts check_b17795a7fa49_12 e :=
  conflict_iff check_b17795a7fa49_12 e
example : tests check_b17795a7fa49_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第六条（节选）　禁止危害电力设施的行为。
直接禁止行为
-/
def check_b5cedd6ce132_6 : Rule := ⟨.direct, "", "", "危害电力设施的行为"⟩
theorem rule_b5cedd6ce132_6 (e : Evidence) :
    review check_b5cedd6ce132_6 e = .conflict ↔ conflictFacts check_b5cedd6ce132_6 e :=
  conflict_iff check_b5cedd6ce132_6 e
example : tests check_b5cedd6ce132_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
