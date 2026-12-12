import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第十四条（节选）　在市政燃气管网覆盖范围内，新建、改建、扩建使用燃气的建设工程项目，由建设单位或者产权单位投资建设配套的燃气设施，经验收合格后，建设单位或者产权单位应当按照相关规定将燃气设施设备及工程图纸资料等移交燃气经营者，
明示办理依据核对
-/
def check_8474f0cee302_14 : Rule :=
  ⟨"在市政燃气管网覆盖范围内，新建、改建、扩建使用燃气的建设工程项目，由建设单位或者产权单位投资建设配套的燃气设施，经验收合格后，建设单位或者产权单位应当", false, "按照相关规定", "将燃气设施设备及工程图纸资料等移交燃气经营者", .rules, false⟩
theorem rule_8474f0cee302_14 (e : Evidence) :
    review check_8474f0cee302_14 e = .met ↔ observed check_8474f0cee302_14 e :=
  met_iff check_8474f0cee302_14 e
example : tests check_8474f0cee302_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第三十七条（节选）　燃气用户应当按照规定，定期对燃气泄漏报警装置进行检测，
明示办理依据核对
-/
def check_8474f0cee302_37 : Rule :=
  ⟨"燃气用户应当", false, "按照规定", "定期对燃气泄漏报警装置进行检测", .rules, false⟩
theorem rule_8474f0cee302_37 (e : Evidence) :
    review check_8474f0cee302_37 e = .met ↔ observed check_8474f0cee302_37 e :=
  met_iff check_8474f0cee302_37 e
example : tests check_8474f0cee302_37 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第十三条（节选）　技术合同履行后，由市科学技术管理部门对技术交易额或者技术性收入额进行核定，技术交易当事人或者技术交易服务机构可以按照有关规定提取酬金。
可选办理依据核对
-/
def check_2b88db53c693_13 : Rule :=
  ⟨"技术合同履行后，由市科学技术管理部门对技术交易额或者技术性收入额进行核定，技术交易当事人或者技术交易服务机构可以", true, "按照有关规定", "提取酬金", .rules, false⟩
theorem rule_2b88db53c693_13 (e : Evidence) :
    review check_2b88db53c693_13 e = .met ↔ observed check_2b88db53c693_13 e :=
  met_iff check_2b88db53c693_13 e
example : tests check_2b88db53c693_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第十六条（节选）　提取的具体比例可以按照有关规定执行。
可选办理依据核对
-/
def check_2b88db53c693_16 : Rule :=
  ⟨"提取的具体比例可以", true, "按照有关规定", "执行", .rules, false⟩
theorem rule_2b88db53c693_16 (e : Evidence) :
    review check_2b88db53c693_16 e = .met ↔ observed check_2b88db53c693_16 e :=
  met_iff check_2b88db53c693_16 e
example : tests check_2b88db53c693_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
