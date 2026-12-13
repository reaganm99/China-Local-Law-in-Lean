import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第四十五条（节选）　禁止开垦草原。
直接禁止行为
-/
def check_d4ff5d87c899_45 : Rule := ⟨.direct, "", "", "开垦草原"⟩
theorem rule_d4ff5d87c899_45 (e : Evidence) :
    review check_d4ff5d87c899_45 e = .conflict ↔ conflictFacts check_d4ff5d87c899_45 e :=
  conflict_iff check_d4ff5d87c899_45 e
example : tests check_d4ff5d87c899_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第四十六条（节选）　禁止在荒漠、半荒漠和严重退化、沙化、盐碱化和水土流失的草原以及生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动。
直接禁止行为
-/
def check_d4ff5d87c899_46 : Rule := ⟨.direct, "", "", "在荒漠、半荒漠和严重退化、沙化、盐碱化和水土流失的草原以及生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动"⟩
theorem rule_d4ff5d87c899_46 (e : Evidence) :
    review check_d4ff5d87c899_46 e = .conflict ↔ conflictFacts check_d4ff5d87c899_46 e :=
  conflict_iff check_d4ff5d87c899_46 e
example : tests check_d4ff5d87c899_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第四十九条（节选）　禁止采集、收购、出售草原上的国家一级保护野生植物。
直接禁止行为
-/
def check_d4ff5d87c899_49 : Rule := ⟨.direct, "", "", "采集、收购、出售草原上的国家一级保护野生植物"⟩
theorem rule_d4ff5d87c899_49 (e : Evidence) :
    review check_d4ff5d87c899_49 e = .conflict ↔ conflictFacts check_d4ff5d87c899_49 e :=
  conflict_iff check_d4ff5d87c899_49 e
example : tests check_d4ff5d87c899_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第五十一条（节选）　禁止在草原上非法捕杀、买卖和运输草原上的鹰、雕、隼、豹、狼、狐狸、鼬等草原鼠虫害天敌。
直接禁止行为
-/
def check_d4ff5d87c899_51 : Rule := ⟨.direct, "", "", "在草原上非法捕杀、买卖和运输草原上的鹰、雕、隼、豹、狼、狐狸、鼬等草原鼠虫害天敌"⟩
theorem rule_d4ff5d87c899_51 (e : Evidence) :
    review check_d4ff5d87c899_51 e = .conflict ↔ conflictFacts check_d4ff5d87c899_51 e :=
  conflict_iff check_d4ff5d87c899_51 e
example : tests check_d4ff5d87c899_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第十三条（节选）　已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。
直接禁止行为
-/
def check_a93a589f7836_13 : Rule := ⟨.direct, "已在户籍所在村或者居住村登记参加选举的村民，", "", "再参加其他地方村民委员会的选举"⟩
theorem rule_a93a589f7836_13 (e : Evidence) :
    review check_a93a589f7836_13 e = .conflict ↔ conflictFacts check_a93a589f7836_13 e :=
  conflict_iff check_a93a589f7836_13 e
example : tests check_a93a589f7836_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第三条（节选）　禁止任何组织或者个人利用任何手段侵占、破坏矿产资源。
直接禁止行为
-/
def check_06a1ef19c08b_3 : Rule := ⟨.direct, "", "", "任何组织或者个人利用任何手段侵占、破坏矿产资源"⟩
theorem rule_06a1ef19c08b_3 (e : Evidence) :
    review check_06a1ef19c08b_3 e = .conflict ↔ conflictFacts check_06a1ef19c08b_3 e :=
  conflict_iff check_06a1ef19c08b_3 e
example : tests check_06a1ef19c08b_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第四十条（节选）　禁止超限、超载车辆或者安全运行技术条件不符合要求的车辆出站。
直接禁止行为
-/
def check_2b44766a6920_40 : Rule := ⟨.direct, "", "", "超限、超载车辆或者安全运行技术条件不符合要求的车辆出站"⟩
theorem rule_2b44766a6920_40 (e : Evidence) :
    review check_2b44766a6920_40 e = .conflict ↔ conflictFacts check_2b44766a6920_40 e :=
  conflict_iff check_2b44766a6920_40 e
example : tests check_2b44766a6920_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
