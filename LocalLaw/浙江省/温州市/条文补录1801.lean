import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第三十条（节选）　市、县（市）住房和城乡建设主管部门应当根据环境卫生设施专项规划及环境卫生设施设置标准，制定环境卫生设施建设年度实施计划，
依明示要求办理
-/
def check_82ed56df4de1_30 : Rule := ⟨"市、县（市）住房和城乡建设主管部门", .instruction, "根据环境卫生设施专项规划及环境卫生设施设置标准", "制定环境卫生设施建设年度实施计划"⟩
theorem rule_82ed56df4de1_30 (e : Evidence) :
    review check_82ed56df4de1_30 e = .missing ↔ gap check_82ed56df4de1_30 e :=
  gap_iff check_82ed56df4de1_30 e
example : tests check_82ed56df4de1_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第八条（节选）　制定市教育设施建设标准，应当根据中等职业学校、特殊教育学校、专门学校的教学和管理需要、学生群体特点，合理配置实习实训场所和其他功能用房的面积。
根据实际情况办理
-/
def check_3a601538e98a_8 : Rule := ⟨"制定市教育设施建设标准，", .circumstance, "根据中等职业学校、特殊教育学校、专门学校的教学和管理需要、学生群体特点", "合理配置实习实训场所和其他功能用房的面积"⟩
theorem rule_3a601538e98a_8 (e : Evidence) :
    review check_3a601538e98a_8 e = .missing ↔ gap check_3a601538e98a_8 e :=
  gap_iff check_3a601538e98a_8 e
example : tests check_3a601538e98a_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第二十三条（节选）　发展改革、经济和信息化、科学技术、农业农村、卫生健康、市场监督管理等部门应当依据各自职责，统筹本领域的公共研究开发平台建设布局，
依明示要求办理
-/
def check_d245458ab8c0_23 : Rule := ⟨"发展改革、经济和信息化、科学技术、农业农村、卫生健康、市场监督管理等部门", .instruction, "依据各自职责", "统筹本领域的公共研究开发平台建设布局"⟩
theorem rule_d245458ab8c0_23 (e : Evidence) :
    review check_d245458ab8c0_23 e = .missing ↔ gap check_d245458ab8c0_23 e :=
  gap_iff check_d245458ab8c0_23 e
example : tests check_d245458ab8c0_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第十三条（节选）　市、县（市、区）人民政府应当依据城市热岛效应评估结果，采取应对热岛效应的有效措施。
根据实际情况办理
-/
def check_a4f1dc7cdb2e_13 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "依据城市热岛效应评估结果", "采取应对热岛效应的有效措施"⟩
theorem rule_a4f1dc7cdb2e_13 (e : Evidence) :
    review check_a4f1dc7cdb2e_13 e = .missing ↔ gap check_a4f1dc7cdb2e_13 e :=
  gap_iff check_a4f1dc7cdb2e_13 e
example : tests check_a4f1dc7cdb2e_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第十五条（节选）　市、县（市、区）气象主管机构应当按照国家和省有关规定，组织对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证。
依明示要求办理
-/
def check_a4f1dc7cdb2e_15 : Rule := ⟨"市、县（市、区）气象主管机构", .instruction, "按照国家和省有关规定", "组织对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证"⟩
theorem rule_a4f1dc7cdb2e_15 (e : Evidence) :
    review check_a4f1dc7cdb2e_15 e = .missing ↔ gap check_a4f1dc7cdb2e_15 e :=
  gap_iff check_a4f1dc7cdb2e_15 e
example : tests check_a4f1dc7cdb2e_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当根据本地实际，制定并组织实施青年群体就业创业激励政策，
根据实际情况办理
-/
def check_6ea74613f973_14 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .circumstance, "根据本地实际", "制定并组织实施青年群体就业创业激励政策"⟩
theorem rule_6ea74613f973_14 (e : Evidence) :
    review check_6ea74613f973_14 e = .missing ↔ gap check_6ea74613f973_14 e :=
  gap_iff check_6ea74613f973_14 e
example : tests check_6ea74613f973_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
