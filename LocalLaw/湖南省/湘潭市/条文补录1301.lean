import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文节选
第五条（节选）　禁止任何部门、单位和个人以任何理由截留、挤占、挪用校园餐膳食经费。
直接禁止行为
-/
def check_c987b08b0e09_5 : Rule := ⟨.direct, "", "", "任何部门、单位和个人以任何理由截留、挤占、挪用校园餐膳食经费"⟩
theorem rule_c987b08b0e09_5 (e : Evidence) :
    review check_c987b08b0e09_5 e = .conflict ↔ conflictFacts check_c987b08b0e09_5 e :=
  conflict_iff check_c987b08b0e09_5 e
example : tests check_c987b08b0e09_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第二十三条（节选）　在历史建筑的核心保护范围内，不得擅自进行新建、扩建、改建等建设活动。
擅自行为限制
-/
def check_082a4fa46c50_23 : Rule := ⟨.unilateral, "在历史建筑的核心保护范围内，", "擅自", "进行新建、扩建、改建等建设活动"⟩
theorem rule_082a4fa46c50_23 (e : Evidence) :
    review check_082a4fa46c50_23 e = .conflict ↔ conflictFacts check_082a4fa46c50_23 e :=
  conflict_iff check_082a4fa46c50_23 e
example : tests check_082a4fa46c50_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第九条（节选）　禁止歪曲、丑化、亵渎、否定英雄烈士和革命前辈、模范人物及其事迹和精神。
直接禁止行为
-/
def check_56c02e8356cb_9 : Rule := ⟨.direct, "", "", "歪曲、丑化、亵渎、否定英雄烈士和革命前辈、模范人物及其事迹和精神"⟩
theorem rule_56c02e8356cb_9 (e : Evidence) :
    review check_56c02e8356cb_9 e = .conflict ↔ conflictFacts check_56c02e8356cb_9 e :=
  conflict_iff check_56c02e8356cb_9 e
example : tests check_56c02e8356cb_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第十一条（节选）　城镇、乡村建设以及公共服务基础设施建设不得影响灌区工程的安全与运行。
直接禁止行为
-/
def check_21aae30947d7_11 : Rule := ⟨.direct, "城镇、乡村建设以及公共服务基础设施建设", "", "影响灌区工程的安全与运行"⟩
theorem rule_21aae30947d7_11 (e : Evidence) :
    review check_21aae30947d7_11 e = .conflict ↔ conflictFacts check_21aae30947d7_11 e :=
  conflict_iff check_21aae30947d7_11 e
example : tests check_21aae30947d7_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
