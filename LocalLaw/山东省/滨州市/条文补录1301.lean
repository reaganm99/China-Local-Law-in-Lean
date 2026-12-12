import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第六条（节选）　预留的供热设施配套建设用地，任何单位和个人不得擅自占用或者改变用途。
擅自行为限制
-/
def check_5d7cb166ef77_6 : Rule := ⟨.unilateral, "预留的供热设施配套建设用地，任何单位和个人", "擅自", "占用或者改变用途"⟩
theorem rule_5d7cb166ef77_6 (e : Evidence) :
    review check_5d7cb166ef77_6 e = .conflict ↔ conflictFacts check_5d7cb166ef77_6 e :=
  conflict_iff check_5d7cb166ef77_6 e
example : tests check_5d7cb166ef77_6 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第八条（节选）　在供热管网覆盖的区域内，不得新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_5d7cb166ef77_8 : Rule := ⟨.direct, "在供热管网覆盖的区域内，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_5d7cb166ef77_8 (e : Evidence) :
    review check_5d7cb166ef77_8 e = .conflict ↔ conflictFacts check_5d7cb166ef77_8 e :=
  conflict_iff check_5d7cb166ef77_8 e
example : tests check_5d7cb166ef77_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第十四条（节选）　供热企业不得转让、出借供热经营许可证。
直接禁止行为
-/
def check_5d7cb166ef77_14 : Rule := ⟨.direct, "供热企业", "", "转让、出借供热经营许可证"⟩
theorem rule_5d7cb166ef77_14 (e : Evidence) :
    review check_5d7cb166ef77_14 e = .conflict ↔ conflictFacts check_5d7cb166ef77_14 e :=
  conflict_iff check_5d7cb166ef77_14 e
example : tests check_5d7cb166ef77_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第二十九条（节选）　供热企业不得因热用户停止或者恢复用热收取任何费用。
直接禁止行为
-/
def check_5d7cb166ef77_29 : Rule := ⟨.direct, "供热企业", "", "因热用户停止或者恢复用热收取任何费用"⟩
theorem rule_5d7cb166ef77_29 (e : Evidence) :
    review check_5d7cb166ef77_29 e = .conflict ↔ conflictFacts check_5d7cb166ef77_29 e :=
  conflict_iff check_5d7cb166ef77_29 e
example : tests check_5d7cb166ef77_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第二十五条（节选）　禁止向冬枣种植基地排放或者倾倒废水、废气、固体废物以及其他有毒有害物质。
直接禁止行为
-/
def check_e613b7ffa3e3_25 : Rule := ⟨.direct, "", "", "向冬枣种植基地排放或者倾倒废水、废气、固体废物以及其他有毒有害物质"⟩
theorem rule_e613b7ffa3e3_25 (e : Evidence) :
    review check_e613b7ffa3e3_25 e = .conflict ↔ conflictFacts check_e613b7ffa3e3_25 e :=
  conflict_iff check_e613b7ffa3e3_25 e
example : tests check_e613b7ffa3e3_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第二十条（节选）　禁止占用城区道路作为集贸市场。
直接禁止行为
-/
def check_ab4a4b09ee0a_20 : Rule := ⟨.direct, "", "", "占用城区道路作为集贸市场"⟩
theorem rule_ab4a4b09ee0a_20 (e : Evidence) :
    review check_ab4a4b09ee0a_20 e = .conflict ↔ conflictFacts check_ab4a4b09ee0a_20 e :=
  conflict_iff check_ab4a4b09ee0a_20 e
example : tests check_ab4a4b09ee0a_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第二十六条（节选）　机动车道、非机动车道内的停车泊位由公安机关交通管理部门进行管理，任何单位和个人不得擅自设置、撤除、占用。
擅自行为限制
-/
def check_ab4a4b09ee0a_26 : Rule := ⟨.unilateral, "机动车道、非机动车道内的停车泊位由公安机关交通管理部门进行管理，任何单位和个人", "擅自", "设置、撤除、占用"⟩
theorem rule_ab4a4b09ee0a_26 (e : Evidence) :
    review check_ab4a4b09ee0a_26 e = .conflict ↔ conflictFacts check_ab4a4b09ee0a_26 e :=
  conflict_iff check_ab4a4b09ee0a_26 e
example : tests check_ab4a4b09ee0a_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第二十四条（节选）　不得在城镇水域内放置设置渔网、渔箱或者其他阻鱼装置。
直接禁止行为
-/
def check_2db1b8a357d7_24 : Rule := ⟨.direct, "", "", "在城镇水域内放置设置渔网、渔箱或者其他阻鱼装置"⟩
theorem rule_2db1b8a357d7_24 (e : Evidence) :
    review check_2db1b8a357d7_24 e = .conflict ↔ conflictFacts check_2db1b8a357d7_24 e :=
  conflict_iff check_2db1b8a357d7_24 e
example : tests check_2db1b8a357d7_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第十五条（节选）　任何组织或者个人不得在电梯层门、救援通道和井道安全门外随意加装影响维护保养、检验、检测、应急救援等工作的设施或者设置障碍物；
直接禁止行为
-/
def check_292afea25931_15 : Rule := ⟨.direct, "任何组织或者个人", "", "在电梯层门、救援通道和井道安全门外随意加装影响维护保养、检验、检测、应急救援等工作的设施或者设置障碍物"⟩
theorem rule_292afea25931_15 (e : Evidence) :
    review check_292afea25931_15 e = .conflict ↔ conflictFacts check_292afea25931_15 e :=
  conflict_iff check_292afea25931_15 e
example : tests check_292afea25931_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
