import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第二十六条（节选）　业主大会会议不得就已公告议题以外的事项进行表决。
直接禁止行为
-/
def check_60b93c32470a_26 : Rule := ⟨.direct, "业主大会会议", "", "就已公告议题以外的事项进行表决"⟩
theorem rule_60b93c32470a_26 (e : Evidence) :
    review check_60b93c32470a_26 e = .conflict ↔ conflictFacts check_60b93c32470a_26 e :=
  conflict_iff check_60b93c32470a_26 e
example : tests check_60b93c32470a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第四十一条（节选）　物业买受人无正当理由不得拖延办理物业交付手续。
直接禁止行为
-/
def check_60b93c32470a_41 : Rule := ⟨.direct, "物业买受人无正当理由", "", "拖延办理物业交付手续"⟩
theorem rule_60b93c32470a_41 (e : Evidence) :
    review check_60b93c32470a_41 e = .conflict ↔ conflictFacts check_60b93c32470a_41 e :=
  conflict_iff check_60b93c32470a_41 e
example : tests check_60b93c32470a_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第二十七条（节选）　收容救助的犬只不得用于营利活动。
直接禁止行为
-/
def check_d1a1f976935f_27 : Rule := ⟨.direct, "收容救助的犬只", "", "用于营利活动"⟩
theorem rule_d1a1f976935f_27 (e : Evidence) :
    review check_d1a1f976935f_27 e = .conflict ↔ conflictFacts check_d1a1f976935f_27 e :=
  conflict_iff check_d1a1f976935f_27 e
example : tests check_d1a1f976935f_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第二十二条（节选）　评估机构不得转让或者变相转让受托的房屋征收评估业务。
直接禁止行为
-/
def check_bd5c2bb2fe08_22 : Rule := ⟨.direct, "评估机构", "", "转让或者变相转让受托的房屋征收评估业务"⟩
theorem rule_bd5c2bb2fe08_22 (e : Evidence) :
    review check_bd5c2bb2fe08_22 e = .conflict ↔ conflictFacts check_bd5c2bb2fe08_22 e :=
  conflict_iff check_bd5c2bb2fe08_22 e
example : tests check_bd5c2bb2fe08_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第二十二条（节选）　禁止通过雨水收集口、雨水管道排放或者倾倒污水。
直接禁止行为
-/
def check_8f5c0d76b74b_22 : Rule := ⟨.direct, "", "", "通过雨水收集口、雨水管道排放或者倾倒污水"⟩
theorem rule_8f5c0d76b74b_22 (e : Evidence) :
    review check_8f5c0d76b74b_22 e = .conflict ↔ conflictFacts check_8f5c0d76b74b_22 e :=
  conflict_iff check_8f5c0d76b74b_22 e
example : tests check_8f5c0d76b74b_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
