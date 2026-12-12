import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第三十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_64a97f9c26ef_32 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_64a97f9c26ef_32 (e : Evidence) :
    review check_64a97f9c26ef_32 e = .missing ↔ gap check_64a97f9c26ef_32 e :=
  gap_iff check_64a97f9c26ef_32 e
example : tests check_64a97f9c26ef_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第十四条（节选）　防灾避险明白卡应当载明可能发生地质灾害的位置、类型、范围、受威胁对象、预警信号、人员撤离和转移路线、避险安置场所、应急联系方式等内容。
登记备案要求
-/
def check_90613f378254_14 : Rule := ⟨"防灾避险明白卡", none, "", none, .register, "载明", "可能发生地质灾害的位置、类型、范围、受威胁对象、预警信号、人员撤离和转移路线、避险安置场所、应急联系方式等内容"⟩
theorem rule_90613f378254_14 (e : Evidence) :
    review check_90613f378254_14 e = .missing ↔ gap check_90613f378254_14 e :=
  gap_iff check_90613f378254_14 e
example : tests check_90613f378254_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第四十五条（节选）　城市管理主管部门和有关部门应当将部门职责范围、管理规范、执法依据、执法程序、处罚标准、运行流程以及城市管理动态信息及时向社会公开，
公示公开要求
-/
def check_acc75c4018f7_45 : Rule := ⟨"城市管理主管部门和有关部门", none, "将部门职责范围、管理规范、执法依据、执法程序、处罚标准、运行流程以及城市管理动态信息及时", some "向社会", .publish, "公开", ""⟩
theorem rule_acc75c4018f7_45 (e : Evidence) :
    review check_acc75c4018f7_45 e = .missing ↔ gap check_acc75c4018f7_45 e :=
  gap_iff check_acc75c4018f7_45 e
example : tests check_acc75c4018f7_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第二十四条（节选）　市、县（区）人民政府农业农村主管部门应当依法公布农作物种质资源的收集、保存、利用、对外交流、推广等信息，
公示公开要求
-/
def check_edde271e7cee_24 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", some "依法", "", none, .publish, "公布", "农作物种质资源的收集、保存、利用、对外交流、推广等信息"⟩
theorem rule_edde271e7cee_24 (e : Evidence) :
    review check_edde271e7cee_24 e = .missing ↔ gap check_edde271e7cee_24 e :=
  gap_iff check_edde271e7cee_24 e
example : tests check_edde271e7cee_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
