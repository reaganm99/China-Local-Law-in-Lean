import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第十九条（节选）　企业更改名称、变更法定代表人以及在保税区内转产、迁移、合并、转让或提前终止等，须经管委会批准，在规定期限内到工商行政管理、税务等部门办理变更登记、注销登记等有关手续，并向海关备案。
单字义务词与主语或事项与履行记录
-/
def check_de36b2fe3259_19 : Rule :=
  ⟨"企业更改名称、变更法定代表人以及在保税区内转产、迁移、合并、转让或提前终止等，", .subject, "须经管委会批准，在规定期限内到工商行政管理、税务等部门办理变更登记、注销登记等有关手续，并向海关备案"⟩
theorem rule_de36b2fe3259_19 (e : Evidence) :
    review check_de36b2fe3259_19 e = .supports ↔ e.scope check_de36b2fe3259_19.lead = .yes ∧
      e.subject check_de36b2fe3259_19.lead = .yes ∧ frameMatches check_de36b2fe3259_19 e = .yes ∧ e.excepted = .no ∧
      found check_de36b2fe3259_19 e true = true ∧ found check_de36b2fe3259_19 e false = false :=
  support_iff check_de36b2fe3259_19 e
example : tests check_de36b2fe3259_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第十九条（节选）　排水户应配合城市排水设施行政主管部门的调度。
单字义务词与主语或事项与履行记录
-/
def check_148c18c0bd02_19 : Rule :=
  ⟨"排水户", .subject, "应配合城市排水设施行政主管部门的调度"⟩
theorem rule_148c18c0bd02_19 (e : Evidence) :
    review check_148c18c0bd02_19 e = .supports ↔ e.scope check_148c18c0bd02_19.lead = .yes ∧
      e.subject check_148c18c0bd02_19.lead = .yes ∧ frameMatches check_148c18c0bd02_19 e = .yes ∧ e.excepted = .no ∧
      found check_148c18c0bd02_19 e true = true ∧ found check_148c18c0bd02_19 e false = false :=
  support_iff check_148c18c0bd02_19 e
example : tests check_148c18c0bd02_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第二十四条（节选）　建设工程施工可能造成城市排水设施损坏的，建设或施工单位应与排水设施管护单位商定保护措施。
单字义务词与前件与履行记录
-/
def check_148c18c0bd02_24 : Rule :=
  ⟨"建设工程施工可能造成城市排水设施损坏的，建设或施工单位", .condition, "应与排水设施管护单位商定保护措施"⟩
theorem rule_148c18c0bd02_24 (e : Evidence) :
    review check_148c18c0bd02_24 e = .supports ↔ e.scope check_148c18c0bd02_24.lead = .yes ∧
      e.subject check_148c18c0bd02_24.lead = .yes ∧ frameMatches check_148c18c0bd02_24 e = .yes ∧ e.excepted = .no ∧
      found check_148c18c0bd02_24 e true = true ∧ found check_148c18c0bd02_24 e false = false :=
  support_iff check_148c18c0bd02_24 e
example : tests check_148c18c0bd02_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第二十五条（节选）　改建和移动的排水设施应符合排水设施技术标准和规范。
单字义务词与主语或事项与履行记录
-/
def check_148c18c0bd02_25 : Rule :=
  ⟨"改建和移动的排水设施", .subject, "应符合排水设施技术标准和规范"⟩
theorem rule_148c18c0bd02_25 (e : Evidence) :
    review check_148c18c0bd02_25 e = .supports ↔ e.scope check_148c18c0bd02_25.lead = .yes ∧
      e.subject check_148c18c0bd02_25.lead = .yes ∧ frameMatches check_148c18c0bd02_25 e = .yes ∧ e.excepted = .no ∧
      found check_148c18c0bd02_25 e true = true ∧ found check_148c18c0bd02_25 e false = false :=
  support_iff check_148c18c0bd02_25 e
example : tests check_148c18c0bd02_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第十九条（节选）　殡葬管理行政收费，殡葬行业经营性收费，应按物价部门的规定收取。
单字义务词与主语或事项与履行记录
-/
def check_76ae26ece708_19 : Rule :=
  ⟨"殡葬管理行政收费，殡葬行业经营性收费，", .subject, "应按物价部门的规定收取"⟩
theorem rule_76ae26ece708_19 (e : Evidence) :
    review check_76ae26ece708_19 e = .supports ↔ e.scope check_76ae26ece708_19.lead = .yes ∧
      e.subject check_76ae26ece708_19.lead = .yes ∧ frameMatches check_76ae26ece708_19 e = .yes ∧ e.excepted = .no ∧
      found check_76ae26ece708_19 e true = true ∧ found check_76ae26ece708_19 e false = false :=
  support_iff check_76ae26ece708_19 e
example : tests check_76ae26ece708_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第二十一条（节选）　管道燃气用量较大的用户，应制定安全用气规程，实行专人管理，并向燃气经营企业申报用气计划，实行计划供气。
单字义务词与主语或事项与履行记录
-/
def check_101afdfa5aa6_21 : Rule :=
  ⟨"管道燃气用量较大的用户，", .subject, "应制定安全用气规程，实行专人管理，并向燃气经营企业申报用气计划，实行计划供气"⟩
theorem rule_101afdfa5aa6_21 (e : Evidence) :
    review check_101afdfa5aa6_21 e = .supports ↔ e.scope check_101afdfa5aa6_21.lead = .yes ∧
      e.subject check_101afdfa5aa6_21.lead = .yes ∧ frameMatches check_101afdfa5aa6_21 e = .yes ∧ e.excepted = .no ∧
      found check_101afdfa5aa6_21 e true = true ∧ found check_101afdfa5aa6_21 e false = false :=
  support_iff check_101afdfa5aa6_21 e
example : tests check_101afdfa5aa6_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第二十五条（节选）　燃气经营企业应严格执行燃气行业的安全法规和安全技术标准，建立和完善各项安全管理制度，及时消除事故隐患，确保正常的生产、供气。
单字义务词与主语或事项与履行记录
-/
def check_101afdfa5aa6_25 : Rule :=
  ⟨"燃气经营企业", .subject, "应严格执行燃气行业的安全法规和安全技术标准，建立和完善各项安全管理制度，及时消除事故隐患，确保正常的生产、供气"⟩
theorem rule_101afdfa5aa6_25 (e : Evidence) :
    review check_101afdfa5aa6_25 e = .supports ↔ e.scope check_101afdfa5aa6_25.lead = .yes ∧
      e.subject check_101afdfa5aa6_25.lead = .yes ∧ frameMatches check_101afdfa5aa6_25 e = .yes ∧ e.excepted = .no ∧
      found check_101afdfa5aa6_25 e true = true ∧ found check_101afdfa5aa6_25 e false = false :=
  support_iff check_101afdfa5aa6_25 e
example : tests check_101afdfa5aa6_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第十九条（节选）　因征用、占用蔬菜基地而拆除或损坏基地基础设施的，用地单位或个人应负责重建或补偿。
单字义务词与前件与履行记录
-/
def check_32a5609c54be_19 : Rule :=
  ⟨"因征用、占用蔬菜基地而拆除或损坏基地基础设施的，用地单位或个人", .condition, "应负责重建或补偿"⟩
theorem rule_32a5609c54be_19 (e : Evidence) :
    review check_32a5609c54be_19 e = .supports ↔ e.scope check_32a5609c54be_19.lead = .yes ∧
      e.subject check_32a5609c54be_19.lead = .yes ∧ frameMatches check_32a5609c54be_19 e = .yes ∧ e.excepted = .no ∧
      found check_32a5609c54be_19 e true = true ∧ found check_32a5609c54be_19 e false = false :=
  support_iff check_32a5609c54be_19 e
example : tests check_32a5609c54be_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第二十三条（节选）　对非法批准征用、占用蔬菜基地的责任人员应给予行政处分。
单字义务词与主语或事项与履行记录
-/
def check_32a5609c54be_23 : Rule :=
  ⟨"对非法批准征用、占用蔬菜基地的责任人员", .subject, "应给予行政处分"⟩
theorem rule_32a5609c54be_23 (e : Evidence) :
    review check_32a5609c54be_23 e = .supports ↔ e.scope check_32a5609c54be_23.lead = .yes ∧
      e.subject check_32a5609c54be_23.lead = .yes ∧ frameMatches check_32a5609c54be_23 e = .yes ∧ e.excepted = .no ∧
      found check_32a5609c54be_23 e true = true ∧ found check_32a5609c54be_23 e false = false :=
  support_iff check_32a5609c54be_23 e
example : tests check_32a5609c54be_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
