import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第十四条（节选）　自治条例、单行条例、地方性法规规范应当明确、具体，具有针对性和可执行性。
主语或事项与履行记录
-/
def check_ce90999cf0a1_14 : Rule :=
  ⟨"自治条例、单行条例、地方性法规规范", .subject, "应当明确、具体，具有针对性和可执行性"⟩
theorem rule_ce90999cf0a1_14 (e : Evidence) :
    review check_ce90999cf0a1_14 e = .supports ↔ e.scope check_ce90999cf0a1_14.lead = .yes ∧
      e.subject check_ce90999cf0a1_14.lead = .yes ∧ frameMatches check_ce90999cf0a1_14 e = .yes ∧ e.excepted = .no ∧
      found check_ce90999cf0a1_14 e true = true ∧ found check_ce90999cf0a1_14 e false = false :=
  support_iff check_ce90999cf0a1_14 e
example : tests check_ce90999cf0a1_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第二十六条（节选）　自治州、县人民政府及其有关部门应当构建覆盖绿色设计、规范回收、高值利用、无害处置等环节的风电、光伏、储能等设备循环利用体系，建立健全退役设备处理责任机制，强化资源再生利用能力，稳妥推进设备再制造，依法规范固体废弃物无害化处置，强化废弃物回收利用监管，打造清洁能源循环利用产业集聚区。
主语或事项与履行记录
-/
def check_aa407425dced_26 : Rule :=
  ⟨"自治州、县人民政府及其有关部门", .subject, "应当构建覆盖绿色设计、规范回收、高值利用、无害处置等环节的风电、光伏、储能等设备循环利用体系，建立健全退役设备处理责任机制，强化资源再生利用能力，稳妥推进设备再制造，依法规范固体废弃物无害化处置，强化废弃物回收利用监管，打造清洁能源循环利用产业集聚区"⟩
theorem rule_aa407425dced_26 (e : Evidence) :
    review check_aa407425dced_26 e = .supports ↔ e.scope check_aa407425dced_26.lead = .yes ∧
      e.subject check_aa407425dced_26.lead = .yes ∧ frameMatches check_aa407425dced_26 e = .yes ∧ e.excepted = .no ∧
      found check_aa407425dced_26 e true = true ∧ found check_aa407425dced_26 e false = false :=
  support_iff check_aa407425dced_26 e
set_option maxRecDepth 4096 in
example : tests check_aa407425dced_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第十八条（节选）　库区的利用应当以水库安全为底线，服从水污染防治和水资源保护的总体要求，服务和保障民生，发挥水库综合效益。
主语或事项与履行记录
-/
def check_cc3f7da3c0f6_18 : Rule :=
  ⟨"库区的利用", .subject, "应当以水库安全为底线，服从水污染防治和水资源保护的总体要求，服务和保障民生，发挥水库综合效益"⟩
theorem rule_cc3f7da3c0f6_18 (e : Evidence) :
    review check_cc3f7da3c0f6_18 e = .supports ↔ e.scope check_cc3f7da3c0f6_18.lead = .yes ∧
      e.subject check_cc3f7da3c0f6_18.lead = .yes ∧ frameMatches check_cc3f7da3c0f6_18 e = .yes ∧ e.excepted = .no ∧
      found check_cc3f7da3c0f6_18 e true = true ∧ found check_cc3f7da3c0f6_18 e false = false :=
  support_iff check_cc3f7da3c0f6_18 e
example : tests check_cc3f7da3c0f6_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
