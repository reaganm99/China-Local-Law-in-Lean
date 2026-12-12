import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第三十三条（节选）　电网企业应当依据电力发展、电网的建设与改造等专项规划，同步安排新能源发电项目配套电网工程，
依明示要求办理
-/
def check_4799a4c8793f_33 : Rule := ⟨"电网企业", .instruction, "依据电力发展、电网的建设与改造等专项规划", "同步安排新能源发电项目配套电网工程"⟩
theorem rule_4799a4c8793f_33 (e : Evidence) :
    review check_4799a4c8793f_33 e = .missing ↔ gap check_4799a4c8793f_33 e :=
  gap_iff check_4799a4c8793f_33 e
example : tests check_4799a4c8793f_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第三十六条（节选）　税务机关应当按照国家有关规定，落实新能源项目相关税收优惠政策。
依明示要求办理
-/
def check_4799a4c8793f_36 : Rule := ⟨"税务机关", .instruction, "按照国家有关规定", "落实新能源项目相关税收优惠政策"⟩
theorem rule_4799a4c8793f_36 (e : Evidence) :
    review check_4799a4c8793f_36 e = .missing ↔ gap check_4799a4c8793f_36 e :=
  gap_iff check_4799a4c8793f_36 e
example : tests check_4799a4c8793f_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第十条（节选）　市、县（市、区）人民政府、有关部门和有关单位，应当按照气象灾害防御要求，完善基础设施建设和防御措施，
依明示要求办理
-/
def check_fb081004fcea_10 : Rule := ⟨"市、县（市、区）人民政府、有关部门和有关单位，", .instruction, "按照气象灾害防御要求", "完善基础设施建设和防御措施"⟩
theorem rule_fb081004fcea_10 (e : Evidence) :
    review check_fb081004fcea_10 e = .missing ↔ gap check_fb081004fcea_10 e :=
  gap_iff check_fb081004fcea_10 e
example : tests check_fb081004fcea_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第十七条（节选）　市、县（市、区）人民政府、有关部门应当根据气象主管机构所属气象台站发布的气象灾害监测、预报、预警信息以及气象灾害的严重性、紧急程度和灾情变化情况，及时作出启动相应应急预案的决定，
根据实际情况办理
-/
def check_fb081004fcea_17 : Rule := ⟨"市、县（市、区）人民政府、有关部门", .circumstance, "根据气象主管机构所属气象台站发布的气象灾害监测、预报、预警信息以及气象灾害的严重性、紧急程度和灾情变化情况", "及时作出启动相应应急预案的决定"⟩
theorem rule_fb081004fcea_17 (e : Evidence) :
    review check_fb081004fcea_17 e = .missing ↔ gap check_fb081004fcea_17 e :=
  gap_iff check_fb081004fcea_17 e
example : tests check_fb081004fcea_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第八条（节选）　畜禽养殖专业户、养殖散户应当按照有关规定和标准，建设相应的防雨、防渗、防漏、防外溢的粪污贮存设施，
依明示要求办理
-/
def check_94e0c61a0ba0_8 : Rule := ⟨"畜禽养殖专业户、养殖散户", .instruction, "按照有关规定和标准", "建设相应的防雨、防渗、防漏、防外溢的粪污贮存设施"⟩
theorem rule_94e0c61a0ba0_8 (e : Evidence) :
    review check_94e0c61a0ba0_8 e = .missing ↔ gap check_94e0c61a0ba0_8 e :=
  gap_iff check_94e0c61a0ba0_8 e
example : tests check_94e0c61a0ba0_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
