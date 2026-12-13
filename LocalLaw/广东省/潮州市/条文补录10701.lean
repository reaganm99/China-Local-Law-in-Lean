import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第六条（节选）　制定地方性法规应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
主语或事项与履行记录
-/
def check_03071e0ac407_6 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_03071e0ac407_6 (e : Evidence) :
    review check_03071e0ac407_6 e = .supports ↔ e.scope check_03071e0ac407_6.lead = .yes ∧
      e.subject check_03071e0ac407_6.lead = .yes ∧ frameMatches check_03071e0ac407_6 e = .yes ∧ e.excepted = .no ∧
      found check_03071e0ac407_6 e true = true ∧ found check_03071e0ac407_6 e false = false :=
  support_iff check_03071e0ac407_6 e
example : tests check_03071e0ac407_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第七条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
主语或事项与履行记录
-/
def check_03071e0ac407_7 : Rule :=
  ⟨"制定地方性法规", .subject, "应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_03071e0ac407_7 (e : Evidence) :
    review check_03071e0ac407_7 e = .supports ↔ e.scope check_03071e0ac407_7.lead = .yes ∧
      e.subject check_03071e0ac407_7.lead = .yes ∧ frameMatches check_03071e0ac407_7 e = .yes ∧ e.excepted = .no ∧
      found check_03071e0ac407_7 e true = true ∧ found check_03071e0ac407_7 e false = false :=
  support_iff check_03071e0ac407_7 e
example : tests check_03071e0ac407_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第十一条（节选）　饶平县人民政府依据市人民政府的规定，每年度组织对黄冈河流域内各镇、黄冈河干流和分支流、水库、山塘、人工引水工程河（库）长和县级负有环境保护监督管理职责的部门进行考核评价，考核评价结果应当向社会公开。
主语或事项与履行记录
-/
def check_e2c06bf84c40_11 : Rule :=
  ⟨"饶平县人民政府依据市人民政府的规定，每年度组织对黄冈河流域内各镇、黄冈河干流和分支流、水库、山塘、人工引水工程河（库）长和县级负有环境保护监督管理职责的部门进行考核评价，考核评价结果", .subject, "应当向社会公开"⟩
theorem rule_e2c06bf84c40_11 (e : Evidence) :
    review check_e2c06bf84c40_11 e = .supports ↔ e.scope check_e2c06bf84c40_11.lead = .yes ∧
      e.subject check_e2c06bf84c40_11.lead = .yes ∧ frameMatches check_e2c06bf84c40_11 e = .yes ∧ e.excepted = .no ∧
      found check_e2c06bf84c40_11 e true = true ∧ found check_e2c06bf84c40_11 e false = false :=
  support_iff check_e2c06bf84c40_11 e
example : tests check_e2c06bf84c40_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第二十八条（节选）　在黄冈河流域内航行、停泊或者进行相关作业的船舶，应当按照国家有关规范和标准，配备相应的防污设备和器材，并保持良好的技术状态。
主语或事项与履行记录
-/
def check_e2c06bf84c40_28 : Rule :=
  ⟨"在黄冈河流域内航行、停泊或者进行相关作业的船舶，", .subject, "应当按照国家有关规范和标准，配备相应的防污设备和器材，并保持良好的技术状态"⟩
theorem rule_e2c06bf84c40_28 (e : Evidence) :
    review check_e2c06bf84c40_28 e = .supports ↔ e.scope check_e2c06bf84c40_28.lead = .yes ∧
      e.subject check_e2c06bf84c40_28.lead = .yes ∧ frameMatches check_e2c06bf84c40_28 e = .yes ∧ e.excepted = .no ∧
      found check_e2c06bf84c40_28 e true = true ∧ found check_e2c06bf84c40_28 e false = false :=
  support_iff check_e2c06bf84c40_28 e
example : tests check_e2c06bf84c40_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
