import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第三十三条（节选）　规模化畜禽养殖场、养殖小区应当根据污染防治需要，配套建设粪便、污水处置设施并保证其正常运行和污水达标排放。
根据实际情况办理
-/
def check_d2161f2e7789_33 : Rule := ⟨"规模化畜禽养殖场、养殖小区", .circumstance, "根据污染防治需要", "配套建设粪便、污水处置设施并保证其正常运行和污水达标排放"⟩
theorem rule_d2161f2e7789_33 (e : Evidence) :
    review check_d2161f2e7789_33 e = .missing ↔ gap check_d2161f2e7789_33 e :=
  gap_iff check_d2161f2e7789_33 e
example : tests check_d2161f2e7789_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文节选
第十条（节选）　市、县（市、区）人民政府生态环境部门应当根据国家湿地公园水功能区划对水质的要求和湿地水体的自然净化能力，核定水功能区的纳污能力，
根据实际情况办理
-/
def check_0cf21354c052_10 : Rule := ⟨"市、县（市、区）人民政府生态环境部门", .circumstance, "根据国家湿地公园水功能区划对水质的要求和湿地水体的自然净化能力", "核定水功能区的纳污能力"⟩
theorem rule_0cf21354c052_10 (e : Evidence) :
    review check_0cf21354c052_10 e = .missing ↔ gap check_0cf21354c052_10 e :=
  gap_iff check_0cf21354c052_10 e
example : tests check_0cf21354c052_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第七条（节选）　市、县（市、区）人民政府应当按照产生者付费原则，建立城市生活垃圾处理收费制度。
依明示要求办理
-/
def check_fd6de7a768f1_7 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照产生者付费原则", "建立城市生活垃圾处理收费制度"⟩
theorem rule_fd6de7a768f1_7 (e : Evidence) :
    review check_fd6de7a768f1_7 e = .missing ↔ gap check_fd6de7a768f1_7 e :=
  gap_iff check_fd6de7a768f1_7 e
example : tests check_fd6de7a768f1_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第十二条（节选）　市、县（市、区）人民政府在编制国土空间等规划时，应当结合本行政区域内自然地貌形态、气象条件，进行气候可行性论证评估，
结合特定情况办理
-/
def check_d442be7e0010_12 : Rule := ⟨"市、县（市、区）人民政府在编制国土空间等规划时，", .consider, "结合本行政区域内自然地貌形态、气象条件", "进行气候可行性论证评估"⟩
theorem rule_d442be7e0010_12 (e : Evidence) :
    review check_d442be7e0010_12 e = .missing ↔ gap check_d442be7e0010_12 e :=
  gap_iff check_d442be7e0010_12 e
example : tests check_d442be7e0010_12 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第五十八条（节选）　市、县（市、区）人民政府应当根据重污染天气应急预案和本地大气污染情况，编制应急减排措施清单，
根据实际情况办理
-/
def check_d442be7e0010_58 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据重污染天气应急预案和本地大气污染情况", "编制应急减排措施清单"⟩
theorem rule_d442be7e0010_58 (e : Evidence) :
    review check_d442be7e0010_58 e = .missing ↔ gap check_d442be7e0010_58 e :=
  gap_iff check_d442be7e0010_58 e
example : tests check_d442be7e0010_58 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第六十条（节选）　重污染天气预警期间，钢铁、建材、焦化、有色金属、化工、矿山等涉及大宗物料运输的重点企业以及城市物流配送企业，应当按照制定的错峰生产管控运输方案，实行错峰生产。
依明示要求办理
-/
def check_d442be7e0010_60 : Rule := ⟨"重污染天气预警期间，钢铁、建材、焦化、有色金属、化工、矿山等涉及大宗物料运输的重点企业以及城市物流配送企业，", .instruction, "按照制定的错峰生产管控运输方案", "实行错峰生产"⟩
theorem rule_d442be7e0010_60 (e : Evidence) :
    review check_d442be7e0010_60 e = .missing ↔ gap check_d442be7e0010_60 e :=
  gap_iff check_d442be7e0010_60 e
example : tests check_d442be7e0010_60 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第十六条（节选）　旅游资源所在地的县（市、区）人民政府，应当按照旅游资源保护和开发专项规划，划定旅游资源保护范围和建设控制地带。
依明示要求办理
-/
def check_02a3183be6c9_16 : Rule := ⟨"旅游资源所在地的县（市、区）人民政府，", .instruction, "按照旅游资源保护和开发专项规划", "划定旅游资源保护范围和建设控制地带"⟩
theorem rule_02a3183be6c9_16 (e : Evidence) :
    review check_02a3183be6c9_16 e = .missing ↔ gap check_02a3183be6c9_16 e :=
  gap_iff check_02a3183be6c9_16 e
example : tests check_02a3183be6c9_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其相关部门、单位应当根据红色文化资源保护传承的实际需要，加强专业人员培养和队伍建设，
根据实际情况办理
-/
def check_91d93685b12e_21 : Rule := ⟨"市、县（市、区）人民政府及其相关部门、单位", .circumstance, "根据红色文化资源保护传承的实际需要", "加强专业人员培养和队伍建设"⟩
theorem rule_91d93685b12e_21 (e : Evidence) :
    review check_91d93685b12e_21 e = .missing ↔ gap check_91d93685b12e_21 e :=
  gap_iff check_91d93685b12e_21 e
example : tests check_91d93685b12e_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
