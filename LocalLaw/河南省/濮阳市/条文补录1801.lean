import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第三十二条（节选）　医院、学校、大型商超等人员密集场所，以及车站、公共交通站点等交通集散地，应当根据配建标准和交通需要，合理设置非机动车停放区，
根据实际情况办理
-/
def check_7ae6a03363fe_32 : Rule := ⟨"医院、学校、大型商超等人员密集场所，以及车站、公共交通站点等交通集散地，", .circumstance, "根据配建标准和交通需要", "合理设置非机动车停放区"⟩
theorem rule_7ae6a03363fe_32 (e : Evidence) :
    review check_7ae6a03363fe_32 e = .missing ↔ gap check_7ae6a03363fe_32 e :=
  gap_iff check_7ae6a03363fe_32 e
example : tests check_7ae6a03363fe_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第十四条（节选）　市、县人民政府应当根据城乡供水专项规划，统筹配置当地水资源，
依明示要求办理
-/
def check_076c07539ec0_14 : Rule := ⟨"市、县人民政府", .instruction, "根据城乡供水专项规划", "统筹配置当地水资源"⟩
theorem rule_076c07539ec0_14 (e : Evidence) :
    review check_076c07539ec0_14 e = .missing ↔ gap check_076c07539ec0_14 e :=
  gap_iff check_076c07539ec0_14 e
example : tests check_076c07539ec0_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第十四条（节选）　市、县（区）人民政府应当根据省煤炭消费总量控制规划和削减目标，制定本级的区域煤炭消费总量控制方案并组织实施。
根据实际情况办理
-/
def check_2a5cc839d0b2_14 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据省煤炭消费总量控制规划和削减目标", "制定本级的区域煤炭消费总量控制方案并组织实施"⟩
theorem rule_2a5cc839d0b2_14 (e : Evidence) :
    review check_2a5cc839d0b2_14 e = .missing ↔ gap check_2a5cc839d0b2_14 e :=
  gap_iff check_2a5cc839d0b2_14 e
example : tests check_2a5cc839d0b2_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第五条（节选）　市、有关县（区）发展改革、自然资源和规划、水利、住房和城乡建设、城市管理、城市综合执法、林业、农业农村、财政、公安、应急管理、监察、工信、文广体旅等部门应当按照各自的职责，共同做好马颊河的保护管理工作。
依明示要求办理
-/
def check_64efa20cae60_5 : Rule := ⟨"市、有关县（区）发展改革、自然资源和规划、水利、住房和城乡建设、城市管理、城市综合执法、林业、农业农村、财政、公安、应急管理、监察、工信、文广体旅等部门", .instruction, "按照各自的职责", "共同做好马颊河的保护管理工作"⟩
theorem rule_64efa20cae60_5 (e : Evidence) :
    review check_64efa20cae60_5 e = .missing ↔ gap check_64efa20cae60_5 e :=
  gap_iff check_64efa20cae60_5 e
example : tests check_64efa20cae60_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第十三条（节选）　市、有关县（区）人民政府和管理机构、乡（镇）人民政府应当根据规划，建设污水处理设施与配套管网，
依明示要求办理
-/
def check_64efa20cae60_13 : Rule := ⟨"市、有关县（区）人民政府和管理机构、乡（镇）人民政府", .instruction, "根据规划", "建设污水处理设施与配套管网"⟩
theorem rule_64efa20cae60_13 (e : Evidence) :
    review check_64efa20cae60_13 e = .missing ↔ gap check_64efa20cae60_13 e :=
  gap_iff check_64efa20cae60_13 e
example : tests check_64efa20cae60_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第十四条（节选）　对实行雨水、污水合流的地区，应当按照城镇排水与污水处理规划要求，进行雨水、污水分流改造。
依明示要求办理
-/
def check_64efa20cae60_14 : Rule := ⟨"对实行雨水、污水合流的地区，", .instruction, "按照城镇排水与污水处理规划要求", "进行雨水、污水分流改造"⟩
theorem rule_64efa20cae60_14 (e : Evidence) :
    review check_64efa20cae60_14 e = .missing ↔ gap check_64efa20cae60_14 e :=
  gap_iff check_64efa20cae60_14 e
example : tests check_64efa20cae60_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第十五条（节选）　市、有关县（区）人民政府和管理机构应当依据马颊河保护规划，加强湿地建设，
依明示要求办理
-/
def check_64efa20cae60_15 : Rule := ⟨"市、有关县（区）人民政府和管理机构", .instruction, "依据马颊河保护规划", "加强湿地建设"⟩
theorem rule_64efa20cae60_15 (e : Evidence) :
    review check_64efa20cae60_15 e = .missing ↔ gap check_64efa20cae60_15 e :=
  gap_iff check_64efa20cae60_15 e
example : tests check_64efa20cae60_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
