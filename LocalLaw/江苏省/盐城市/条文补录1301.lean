import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第十二条（节选）　重点管理区内，禁止饲养大型犬、烈性犬。
直接禁止行为
-/
def check_4fa7f10b09c5_12 : Rule := ⟨.direct, "重点管理区内，", "", "饲养大型犬、烈性犬"⟩
theorem rule_4fa7f10b09c5_12 (e : Evidence) :
    review check_4fa7f10b09c5_12 e = .conflict ↔ conflictFacts check_4fa7f10b09c5_12 e :=
  conflict_iff check_4fa7f10b09c5_12 e
example : tests check_4fa7f10b09c5_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第六条（节选）　公安、城市管理、水利、交通运输部门根据各自职责，协同对本行政区域内禁止露天焚烧和随意弃置秸秆实施监督管理。
直接禁止行为
-/
def check_d2944538e56a_6 : Rule := ⟨.direct, "公安、城市管理、水利、交通运输部门根据各自职责，协同对本行政区域内", "", "露天焚烧和随意弃置秸秆实施监督管理"⟩
theorem rule_d2944538e56a_6 (e : Evidence) :
    review check_d2944538e56a_6 e = .conflict ↔ conflictFacts check_d2944538e56a_6 e :=
  conflict_iff check_d2944538e56a_6 e
example : tests check_d2944538e56a_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第十七条（节选）　禁止随意弃置秸秆。
直接禁止行为
-/
def check_d2944538e56a_17 : Rule := ⟨.direct, "", "", "随意弃置秸秆"⟩
theorem rule_d2944538e56a_17 (e : Evidence) :
    review check_d2944538e56a_17 e = .conflict ↔ conflictFacts check_d2944538e56a_17 e :=
  conflict_iff check_d2944538e56a_17 e
example : tests check_d2944538e56a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第十五条（节选）　本市实行雨水、污水分流排放制度，不得混接雨水、污水管网。
直接禁止行为
-/
def check_3f62efd9da1e_15 : Rule := ⟨.direct, "本市实行雨水、污水分流排放制度，", "", "混接雨水、污水管网"⟩
theorem rule_3f62efd9da1e_15 (e : Evidence) :
    review check_3f62efd9da1e_15 e = .conflict ↔ conflictFacts check_3f62efd9da1e_15 e :=
  conflict_iff check_3f62efd9da1e_15 e
example : tests check_3f62efd9da1e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第十三条（节选）　公民、法人和其他组织在申报相关淮剧项目及其保护单位或者代表性传承人的过程中不得弄虚作假。
直接禁止行为
-/
def check_d3e36e1a80fc_13 : Rule := ⟨.direct, "公民、法人和其他组织在申报相关淮剧项目及其保护单位或者代表性传承人的过程中", "", "弄虚作假"⟩
theorem rule_d3e36e1a80fc_13 (e : Evidence) :
    review check_d3e36e1a80fc_13 e = .conflict ↔ conflictFacts check_d3e36e1a80fc_13 e :=
  conflict_iff check_d3e36e1a80fc_13 e
example : tests check_d3e36e1a80fc_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第十七条（节选）　禁养区内不得建有畜禽养殖场（小区）。
直接禁止行为
-/
def check_7429da386683_17 : Rule := ⟨.direct, "禁养区内", "", "建有畜禽养殖场（小区）"⟩
theorem rule_7429da386683_17 (e : Evidence) :
    review check_7429da386683_17 e = .conflict ↔ conflictFacts check_7429da386683_17 e :=
  conflict_iff check_7429da386683_17 e
example : tests check_7429da386683_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第二十三条（节选）　革命遗址和纪念设施的保护范围和建设控制地带内，不得建设造成环境污染的设施。
直接禁止行为
-/
def check_5af94f86c7f5_23 : Rule := ⟨.direct, "革命遗址和纪念设施的保护范围和建设控制地带内，", "", "建设造成环境污染的设施"⟩
theorem rule_5af94f86c7f5_23 (e : Evidence) :
    review check_5af94f86c7f5_23 e = .conflict ↔ conflictFacts check_5af94f86c7f5_23 e :=
  conflict_iff check_5af94f86c7f5_23 e
example : tests check_5af94f86c7f5_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第三十一条（节选）　在饮用水供水设施保护范围内，不得擅自建造建（构）筑物、埋设线杆或者从事挖坑取土、栽植树木等危害供水设施安全的活动。
擅自行为限制
-/
def check_10e8fa9cbdc0_31 : Rule := ⟨.unilateral, "在饮用水供水设施保护范围内，", "擅自", "建造建（构）筑物、埋设线杆或者从事挖坑取土、栽植树木等危害供水设施安全的活动"⟩
theorem rule_10e8fa9cbdc0_31 (e : Evidence) :
    review check_10e8fa9cbdc0_31 e = .conflict ↔ conflictFacts check_10e8fa9cbdc0_31 e :=
  conflict_iff check_10e8fa9cbdc0_31 e
example : tests check_10e8fa9cbdc0_31 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第三十三条（节选）　城乡公共供水管网覆盖范围内，不得擅自新建饮用水自备水源。
擅自行为限制
-/
def check_10e8fa9cbdc0_33 : Rule := ⟨.unilateral, "城乡公共供水管网覆盖范围内，", "擅自", "新建饮用水自备水源"⟩
theorem rule_10e8fa9cbdc0_33 (e : Evidence) :
    review check_10e8fa9cbdc0_33 e = .conflict ↔ conflictFacts check_10e8fa9cbdc0_33 e :=
  conflict_iff check_10e8fa9cbdc0_33 e
example : tests check_10e8fa9cbdc0_33 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第四十条（节选）　物业服务企业或者其他负有管理职责的单位，不得以用户欠交物业费或者其他原因中止对用户的供水。
直接禁止行为
-/
def check_10e8fa9cbdc0_40 : Rule := ⟨.direct, "物业服务企业或者其他负有管理职责的单位，", "", "以用户欠交物业费或者其他原因中止对用户的供水"⟩
theorem rule_10e8fa9cbdc0_40 (e : Evidence) :
    review check_10e8fa9cbdc0_40 e = .conflict ↔ conflictFacts check_10e8fa9cbdc0_40 e :=
  conflict_iff check_10e8fa9cbdc0_40 e
example : tests check_10e8fa9cbdc0_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
