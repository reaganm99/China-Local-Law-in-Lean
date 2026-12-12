import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第九条（节选）　禁止生产、经营早期抽薹的当归种子。
直接禁止行为
-/
def check_4ea9200a929a_9 : Rule := ⟨.direct, "", "", "生产、经营早期抽薹的当归种子"⟩
theorem rule_4ea9200a929a_9 (e : Evidence) :
    review check_4ea9200a929a_9 e = .conflict ↔ conflictFacts check_4ea9200a929a_9 e :=
  conflict_iff check_4ea9200a929a_9 e
example : tests check_4ea9200a929a_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第十六条（节选）　道地产区外的当归不得冒用岷县当归品牌。
直接禁止行为
-/
def check_4ea9200a929a_16 : Rule := ⟨.direct, "道地产区外的当归", "", "冒用岷县当归品牌"⟩
theorem rule_4ea9200a929a_16 (e : Evidence) :
    review check_4ea9200a929a_16 e = .conflict ↔ conflictFacts check_4ea9200a929a_16 e :=
  conflict_iff check_4ea9200a929a_16 e
example : tests check_4ea9200a929a_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第九条（节选）　市、县（区）气象主管机构所属的气象台站统一发布公众气象预报、灾害性天气警报、气象灾害预警信号，其他任何组织和个人不得以任何形式向社会发布以上气象信息。
直接禁止行为
-/
def check_4ab5d237a6d7_9 : Rule := ⟨.direct, "市、县（区）气象主管机构所属的气象台站统一发布公众气象预报、灾害性天气警报、气象灾害预警信号，其他任何组织和个人", "", "以任何形式向社会发布以上气象信息"⟩
theorem rule_4ab5d237a6d7_9 (e : Evidence) :
    review check_4ab5d237a6d7_9 e = .conflict ↔ conflictFacts check_4ab5d237a6d7_9 e :=
  conflict_iff check_4ab5d237a6d7_9 e
example : tests check_4ab5d237a6d7_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第九条（节选）　禁止建设单位选聘不符合条件的物业服务人参与前期物业管理。
直接禁止行为
-/
def check_a5538cdc7801_9 : Rule := ⟨.direct, "", "", "建设单位选聘不符合条件的物业服务人参与前期物业管理"⟩
theorem rule_a5538cdc7801_9 (e : Evidence) :
    review check_a5538cdc7801_9 e = .conflict ↔ conflictFacts check_a5538cdc7801_9 e :=
  conflict_iff check_a5538cdc7801_9 e
example : tests check_a5538cdc7801_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
