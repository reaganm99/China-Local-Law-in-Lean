import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第十七条（节选）　【预报预警发布】州、县（市）气象主管机构所属的气象台站应当按照职责向社会统一发布灾害性天气预报、警报和气象灾害预警信号。
明确要求的主语或事项与履行记录
-/
def check_3245bf218c37_17 : Rule :=
  ⟨"【预报预警发布】州、县（市）气象主管机构所属的气象台站", .subject, "应当按照职责向社会统一发布灾害性天气预报、警报和气象灾害预警信号"⟩
theorem rule_3245bf218c37_17 (e : Evidence) :
    review check_3245bf218c37_17 e = .supports ↔ e.scope check_3245bf218c37_17.lead = .yes ∧
      e.subject check_3245bf218c37_17.lead = .yes ∧ frameMatches check_3245bf218c37_17 e = .yes ∧ e.excepted = .no ∧
      found check_3245bf218c37_17 e true = true ∧ found check_3245bf218c37_17 e false = false :=
  support_iff check_3245bf218c37_17 e
example : tests check_3245bf218c37_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第十九条（节选）　【乡镇和重要场所传播责任】乡、镇人民政府、街道办事处以及居民委员会、村民委员会收到气象主管机构所属气象台站提供的灾害性天气警报、气象灾害预警信号后，应当利用多种有效方式及时向辖区内的公众传播。
明确要求的办理场合与履行记录
-/
def check_3245bf218c37_19 : Rule :=
  ⟨"【乡镇和重要场所传播责任】乡、镇人民政府、街道办事处以及居民委员会、村民委员会收到气象主管机构所属气象台站提供的灾害性天气警报、气象灾害预警信号后，", .event, "应当利用多种有效方式及时向辖区内的公众传播"⟩
theorem rule_3245bf218c37_19 (e : Evidence) :
    review check_3245bf218c37_19 e = .supports ↔ e.scope check_3245bf218c37_19.lead = .yes ∧
      e.subject check_3245bf218c37_19.lead = .yes ∧ frameMatches check_3245bf218c37_19 e = .yes ∧ e.excepted = .no ∧
      found check_3245bf218c37_19 e true = true ∧ found check_3245bf218c37_19 e false = false :=
  support_iff check_3245bf218c37_19 e
example : tests check_3245bf218c37_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第十六条（节选）　文物保护单位、登记为不可移动文物的建筑物、构筑物和历史建筑应当进行防火处理；
明确要求的主语或事项与履行记录
-/
def check_e88c8f675ce4_16 : Rule :=
  ⟨"文物保护单位、登记为不可移动文物的建筑物、构筑物和历史建筑", .subject, "应当进行防火处理"⟩
theorem rule_e88c8f675ce4_16 (e : Evidence) :
    review check_e88c8f675ce4_16 e = .supports ↔ e.scope check_e88c8f675ce4_16.lead = .yes ∧
      e.subject check_e88c8f675ce4_16.lead = .yes ∧ frameMatches check_e88c8f675ce4_16 e = .yes ∧ e.excepted = .no ∧
      found check_e88c8f675ce4_16 e true = true ∧ found check_e88c8f675ce4_16 e false = false :=
  support_iff check_e88c8f675ce4_16 e
example : tests check_e88c8f675ce4_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
