import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第五条（节选）　市绿化委员会应当根据国土空间规划和林业发展规划，编制全市全民义务植树规划，
依明示要求办理
-/
def check_1c6400d2e016_5 : Rule := ⟨"市绿化委员会", .instruction, "根据国土空间规划和林业发展规划", "编制全市全民义务植树规划"⟩
theorem rule_1c6400d2e016_5 (e : Evidence) :
    review check_1c6400d2e016_5 e = .missing ↔ gap check_1c6400d2e016_5 e :=
  gap_iff check_1c6400d2e016_5 e
example : tests check_1c6400d2e016_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第四条（节选）　市、县（市、区）人民政府新闻出版主管部门应当根据全民阅读公共服务基本标准和相关法律、法规的规定，制定本行政区域的全民阅读规划和年度工作计划，
依明示要求办理
-/
def check_83cae6f57241_4 : Rule := ⟨"市、县（市、区）人民政府新闻出版主管部门", .instruction, "根据全民阅读公共服务基本标准和相关法律、法规的规定", "制定本行政区域的全民阅读规划和年度工作计划"⟩
theorem rule_83cae6f57241_4 (e : Evidence) :
    review check_83cae6f57241_4 e = .missing ↔ gap check_83cae6f57241_4 e :=
  gap_iff check_83cae6f57241_4 e
example : tests check_83cae6f57241_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第十九条（节选）　市、县（市、区）人民政府教育主管部门应当根据不同学历阶段学生的学业情况，指导幼儿园、中小学校有针对性地开展与学生身心发展状况和实际情况相适应的阅读促进活动。
根据实际情况办理
-/
def check_83cae6f57241_19 : Rule := ⟨"市、县（市、区）人民政府教育主管部门", .circumstance, "根据不同学历阶段学生的学业情况", "指导幼儿园、中小学校有针对性地开展与学生身心发展状况和实际情况相适应的阅读促进活动"⟩
theorem rule_83cae6f57241_19 (e : Evidence) :
    review check_83cae6f57241_19 e = .missing ↔ gap check_83cae6f57241_19 e :=
  gap_iff check_83cae6f57241_19 e
example : tests check_83cae6f57241_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第三十一条（节选）　市、县（市、区）人民政府新闻出版、文广旅游体育、市场监管、公安等部门应当按照各自职责，加强对纸质读物、音像制品、电子出版物、线上阅读资源的监管，
依明示要求办理
-/
def check_83cae6f57241_31 : Rule := ⟨"市、县（市、区）人民政府新闻出版、文广旅游体育、市场监管、公安等部门", .instruction, "按照各自职责", "加强对纸质读物、音像制品、电子出版物、线上阅读资源的监管"⟩
theorem rule_83cae6f57241_31 (e : Evidence) :
    review check_83cae6f57241_31 e = .missing ↔ gap check_83cae6f57241_31 e :=
  gap_iff check_83cae6f57241_31 e
example : tests check_83cae6f57241_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第十三条（节选）　政务服务、公共服务等窗口服务行业和单位应当根据服务对象、服务范围等制定文明服务行为规范，教育和督促工作人员做到语言文明、服务热情、工作规范。
依明示要求办理
-/
def check_649e66a8f6c7_13 : Rule := ⟨"政务服务、公共服务等窗口服务行业和单位", .instruction, "根据服务对象、服务范围等制定文明服务行为规范", "教育和督促工作人员做到语言文明、服务热情、工作规范"⟩
theorem rule_649e66a8f6c7_13 (e : Evidence) :
    review check_649e66a8f6c7_13 e = .missing ↔ gap check_649e66a8f6c7_13 e :=
  gap_iff check_649e66a8f6c7_13 e
example : tests check_649e66a8f6c7_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第十七条（节选）　市、县（市、区）人民政府及有关部门应当按照治理工作方案要求，建立健全治理协作和联动机制，
依明示要求办理
-/
def check_649e66a8f6c7_17 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .instruction, "按照治理工作方案要求", "建立健全治理协作和联动机制"⟩
theorem rule_649e66a8f6c7_17 (e : Evidence) :
    review check_649e66a8f6c7_17 e = .missing ↔ gap check_649e66a8f6c7_17 e :=
  gap_iff check_649e66a8f6c7_17 e
example : tests check_649e66a8f6c7_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第三十二条（节选）　市、县（市、区）人民政府环境卫生主管部门应当依据城乡生活垃圾处理目标和省城乡生活垃圾管理专项规划，组织编制城乡生活垃圾处理专项规划，
依明示要求办理
-/
def check_f77949ce1559_32 : Rule := ⟨"市、县（市、区）人民政府环境卫生主管部门", .instruction, "依据城乡生活垃圾处理目标和省城乡生活垃圾管理专项规划", "组织编制城乡生活垃圾处理专项规划"⟩
theorem rule_f77949ce1559_32 (e : Evidence) :
    review check_f77949ce1559_32 e = .missing ↔ gap check_f77949ce1559_32 e :=
  gap_iff check_f77949ce1559_32 e
example : tests check_f77949ce1559_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当根据城乡生活垃圾清扫、收集、运输及处理的资金需求和有关标准，落实生活垃圾管理经费，
依明示要求办理
-/
def check_f77949ce1559_38 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据城乡生活垃圾清扫、收集、运输及处理的资金需求和有关标准", "落实生活垃圾管理经费"⟩
theorem rule_f77949ce1559_38 (e : Evidence) :
    review check_f77949ce1559_38 e = .missing ↔ gap check_f77949ce1559_38 e :=
  gap_iff check_f77949ce1559_38 e
example : tests check_f77949ce1559_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当结合实际情况，改善环境卫生工作人员工作条件，
结合特定情况办理
-/
def check_f77949ce1559_45 : Rule := ⟨"市、县（市、区）人民政府", .consider, "结合实际情况", "改善环境卫生工作人员工作条件"⟩
theorem rule_f77949ce1559_45 (e : Evidence) :
    review check_f77949ce1559_45 e = .missing ↔ gap check_f77949ce1559_45 e :=
  gap_iff check_f77949ce1559_45 e
example : tests check_f77949ce1559_45 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
