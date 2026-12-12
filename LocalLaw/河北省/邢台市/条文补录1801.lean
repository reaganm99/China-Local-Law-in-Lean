import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第二十七条（节选）　市、县级人民政府应当根据历史文化名城保护规划，建设文化展示、传统居住、特色商业、休闲体验等特定功能区，
依明示要求办理
-/
def check_30d470be526d_27 : Rule := ⟨"市、县级人民政府", .instruction, "根据历史文化名城保护规划", "建设文化展示、传统居住、特色商业、休闲体验等特定功能区"⟩
theorem rule_30d470be526d_27 (e : Evidence) :
    review check_30d470be526d_27 e = .missing ↔ gap check_30d470be526d_27 e :=
  gap_iff check_30d470be526d_27 e
example : tests check_30d470be526d_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第十八条（节选）　市、县级人民政府应当依据本市城乡生活垃圾处理目标,结合生活垃圾产生和处理情况，组织编制市、县环境卫生专项规划。
根据实际情况办理
-/
def check_46c7c08395e7_18 : Rule := ⟨"市、县级人民政府", .circumstance, "依据本市城乡生活垃圾处理目标,结合生活垃圾产生和处理情况", "组织编制市、县环境卫生专项规划"⟩
theorem rule_46c7c08395e7_18 (e : Evidence) :
    review check_46c7c08395e7_18 e = .missing ↔ gap check_46c7c08395e7_18 e :=
  gap_iff check_46c7c08395e7_18 e
example : tests check_46c7c08395e7_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第二十条（节选）　市、县级人民政府应当按照环境卫生专项规划，同步推进城镇和农村环境卫生设施建设，
依明示要求办理
-/
def check_46c7c08395e7_20 : Rule := ⟨"市、县级人民政府", .instruction, "按照环境卫生专项规划", "同步推进城镇和农村环境卫生设施建设"⟩
theorem rule_46c7c08395e7_20 (e : Evidence) :
    review check_46c7c08395e7_20 e = .missing ↔ gap check_46c7c08395e7_20 e :=
  gap_iff check_46c7c08395e7_20 e
example : tests check_46c7c08395e7_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第二十一条（节选）　城市新区开发、旧城改造、道路新建、改建，应当依照国家有关规定和环境卫生专项规划，配套建设生活废弃物的清扫、收集、转运、处置等环境卫生设施，
依明示要求办理
-/
def check_46c7c08395e7_21 : Rule := ⟨"城市新区开发、旧城改造、道路新建、改建，", .instruction, "依照国家有关规定和环境卫生专项规划", "配套建设生活废弃物的清扫、收集、转运、处置等环境卫生设施"⟩
theorem rule_46c7c08395e7_21 (e : Evidence) :
    review check_46c7c08395e7_21 e = .missing ↔ gap check_46c7c08395e7_21 e :=
  gap_iff check_46c7c08395e7_21 e
example : tests check_46c7c08395e7_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第三十二条（节选）　从事城市新区开发、旧区改造、道路新（改）建、住宅小区开发建设的单位，以及机场、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，应当依照国家有关规定和城市环境卫生专业规划，配套建设公共厕所及其他生活废弃物的清扫、收集、运输和处理等城市环境卫生设施，
依明示要求办理
-/
def check_b29cbe1416e3_32 : Rule := ⟨"从事城市新区开发、旧区改造、道路新（改）建、住宅小区开发建设的单位，以及机场、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，", .instruction, "依照国家有关规定和城市环境卫生专业规划", "配套建设公共厕所及其他生活废弃物的清扫、收集、运输和处理等城市环境卫生设施"⟩
theorem rule_b29cbe1416e3_32 (e : Evidence) :
    review check_b29cbe1416e3_32 e = .missing ↔ gap check_b29cbe1416e3_32 e :=
  gap_iff check_b29cbe1416e3_32 e
example : tests check_b29cbe1416e3_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第九条（节选）　市、县级人民政府应当按照国家有关规定，承担促进快递业创新、安全、绿色发展和在推进快递进村、加强末端设施建设等方面的地方财政支出责任。
依明示要求办理
-/
def check_34e1cbc683f0_9 : Rule := ⟨"市、县级人民政府", .instruction, "按照国家有关规定", "承担促进快递业创新、安全、绿色发展和在推进快递进村、加强末端设施建设等方面的地方财政支出责任"⟩
theorem rule_34e1cbc683f0_9 (e : Evidence) :
    review check_34e1cbc683f0_9 e = .missing ↔ gap check_34e1cbc683f0_9 e :=
  gap_iff check_34e1cbc683f0_9 e
example : tests check_34e1cbc683f0_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第二十六条（节选）　市、县级人民政府邮政、人力资源和社会保障等管理部门应当按照职责分工，依法组织实施快递工程技术人员职称评审，
依明示要求办理
-/
def check_34e1cbc683f0_26 : Rule := ⟨"市、县级人民政府邮政、人力资源和社会保障等管理部门", .instruction, "按照职责分工", "依法组织实施快递工程技术人员职称评审"⟩
theorem rule_34e1cbc683f0_26 (e : Evidence) :
    review check_34e1cbc683f0_26 e = .missing ↔ gap check_34e1cbc683f0_26 e :=
  gap_iff check_34e1cbc683f0_26 e
example : tests check_34e1cbc683f0_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第十条（节选）　市和有关县级人民政府水行政、自然资源和规划等主管部门应当按照职责分工，组织开展百泉泉域水资源科学考察和调查评价。
依明示要求办理
-/
def check_256c269c871b_10 : Rule := ⟨"市和有关县级人民政府水行政、自然资源和规划等主管部门", .instruction, "按照职责分工", "组织开展百泉泉域水资源科学考察和调查评价"⟩
theorem rule_256c269c871b_10 (e : Evidence) :
    review check_256c269c871b_10 e = .missing ↔ gap check_256c269c871b_10 e :=
  gap_iff check_256c269c871b_10 e
example : tests check_256c269c871b_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第六条（节选）　市、县级人民政府其他有关部门和人民法院、人民检察院等相关单位应当按照各自职责，做好社会信用体系建设的相关工作。
依明示要求办理
-/
def check_14e16e130e0d_6 : Rule := ⟨"市、县级人民政府其他有关部门和人民法院、人民检察院等相关单位", .instruction, "按照各自职责", "做好社会信用体系建设的相关工作"⟩
theorem rule_14e16e130e0d_6 (e : Evidence) :
    review check_14e16e130e0d_6 e = .missing ↔ gap check_14e16e130e0d_6 e :=
  gap_iff check_14e16e130e0d_6 e
example : tests check_14e16e130e0d_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
