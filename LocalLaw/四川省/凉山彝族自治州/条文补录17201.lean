import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第六十四条（节选）　安宁河流域县级以上地方人民政府应当与相邻同级人民政府在安宁河流域建立自然灾害等监测预警、防御、应急处置与恢复重建协同机制，健全安宁河流域水旱灾害防御联防联控机制，完善信息共享、联合会商机制，加强水旱灾害防御、应急救援、防灾减灾、森林草原防灭火等基础设施建设，开展区域救援队伍联训联演联战，提高自然灾害预警预报、抗御能力和应对水平。
明确要求的主语或事项与履行记录
-/
def check_25d18bb74d44_64 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", .subject, "应当与相邻同级人民政府在安宁河流域建立自然灾害等监测预警、防御、应急处置与恢复重建协同机制，健全安宁河流域水旱灾害防御联防联控机制，完善信息共享、联合会商机制，加强水旱灾害防御、应急救援、防灾减灾、森林草原防灭火等基础设施建设，开展区域救援队伍联训联演联战，提高自然灾害预警预报、抗御能力和应对水平"⟩
theorem rule_25d18bb74d44_64 (e : Evidence) :
    review check_25d18bb74d44_64 e = .supports ↔ e.scope check_25d18bb74d44_64.lead = .yes ∧
      e.subject check_25d18bb74d44_64.lead = .yes ∧ frameMatches check_25d18bb74d44_64 e = .yes ∧ e.excepted = .no ∧
      found check_25d18bb74d44_64 e true = true ∧ found check_25d18bb74d44_64 e false = false :=
  support_iff check_25d18bb74d44_64 e
set_option maxRecDepth 4096 in
example : tests check_25d18bb74d44_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第三十二条（节选）　强制隔离戒毒场所收治戒毒人员，应当对其身体进行检查；
明确要求的主语或事项与履行记录
-/
def check_baacb5e44359_32 : Rule :=
  ⟨"强制隔离戒毒场所收治戒毒人员，", .subject, "应当对其身体进行检查"⟩
theorem rule_baacb5e44359_32 (e : Evidence) :
    review check_baacb5e44359_32 e = .supports ↔ e.scope check_baacb5e44359_32.lead = .yes ∧
      e.subject check_baacb5e44359_32.lead = .yes ∧ frameMatches check_baacb5e44359_32 e = .yes ∧ e.excepted = .no ∧
      found check_baacb5e44359_32 e true = true ∧ found check_baacb5e44359_32 e false = false :=
  support_iff check_baacb5e44359_32 e
example : tests check_baacb5e44359_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第十七条（节选）　自治州、县（市）看守所、公安强制隔离戒毒所、行政拘留所、收容教育所、各类戒毒康复场所等应当配合卫生健康部门开展对被监管人员、社区戒毒康复人员的艾滋病自愿检测。
明确要求的主语或事项与履行记录
-/
def check_24060305691a_17 : Rule :=
  ⟨"自治州、县（市）看守所、公安强制隔离戒毒所、行政拘留所、收容教育所、各类戒毒康复场所等", .subject, "应当配合卫生健康部门开展对被监管人员、社区戒毒康复人员的艾滋病自愿检测"⟩
theorem rule_24060305691a_17 (e : Evidence) :
    review check_24060305691a_17 e = .supports ↔ e.scope check_24060305691a_17.lead = .yes ∧
      e.subject check_24060305691a_17.lead = .yes ∧ frameMatches check_24060305691a_17 e = .yes ∧ e.excepted = .no ∧
      found check_24060305691a_17 e true = true ∧ found check_24060305691a_17 e false = false :=
  support_iff check_24060305691a_17 e
example : tests check_24060305691a_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
