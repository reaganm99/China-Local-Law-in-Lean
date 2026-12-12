import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第三十五条（节选）　农村生活垃圾收集、运输、处置单位应当根据农村生活垃圾污染环境突发事件应急预案的规定，制定相应的应急预案，
依明示要求办理
-/
def check_1e8ce9ade0f5_35 : Rule := ⟨"农村生活垃圾收集、运输、处置单位", .instruction, "根据农村生活垃圾污染环境突发事件应急预案的规定", "制定相应的应急预案"⟩
theorem rule_1e8ce9ade0f5_35 (e : Evidence) :
    review check_1e8ce9ade0f5_35 e = .missing ↔ gap check_1e8ce9ade0f5_35 e :=
  gap_iff check_1e8ce9ade0f5_35 e
example : tests check_1e8ce9ade0f5_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第十五条（节选）　县（市、区）人民政府文物行政主管部门应当根据全市古民居保护总体规划，组织编制本行政区域古民居保护规划，
依明示要求办理
-/
def check_d2cb3a6c9dc7_15 : Rule := ⟨"县（市、区）人民政府文物行政主管部门", .instruction, "根据全市古民居保护总体规划", "组织编制本行政区域古民居保护规划"⟩
theorem rule_d2cb3a6c9dc7_15 (e : Evidence) :
    review check_d2cb3a6c9dc7_15 e = .missing ↔ gap check_d2cb3a6c9dc7_15 e :=
  gap_iff check_d2cb3a6c9dc7_15 e
example : tests check_d2cb3a6c9dc7_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第十七条（节选）　市、县（市、区）人民政府、咸宁高新技术产业开发区管理委员会应当根据山体保护规划要求，实施生态保护工程，
依明示要求办理
-/
def check_a8a6ce332521_17 : Rule := ⟨"市、县（市、区）人民政府、咸宁高新技术产业开发区管理委员会", .instruction, "根据山体保护规划要求", "实施生态保护工程"⟩
theorem rule_a8a6ce332521_17 (e : Evidence) :
    review check_a8a6ce332521_17 e = .missing ↔ gap check_a8a6ce332521_17 e :=
  gap_iff check_a8a6ce332521_17 e
example : tests check_a8a6ce332521_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第十一条（节选）　旧城改造、新区开发、新建住宅小区应当按照相关规定和规划要求，配套建设相应的市政公用设施和文化、教育、通信、绿化、消防、人防、环境卫生、生活服务等设施。
依明示要求办理
-/
def check_750efd66a66d_11 : Rule := ⟨"旧城改造、新区开发、新建住宅小区", .instruction, "按照相关规定和规划要求", "配套建设相应的市政公用设施和文化、教育、通信、绿化、消防、人防、环境卫生、生活服务等设施"⟩
theorem rule_750efd66a66d_11 (e : Evidence) :
    review check_750efd66a66d_11 e = .missing ↔ gap check_750efd66a66d_11 e :=
  gap_iff check_750efd66a66d_11 e
example : tests check_750efd66a66d_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第二十一条（节选）　市、县（市、区）人民政府住房、城乡建设、自然资源和规划、市场监督管理等部门以及乡镇人民政府、街道办事处应当按照各自职责，加强对加装电梯工程质量、安全及电梯使用、维护保养的监督管理，
依明示要求办理
-/
def check_d9457914818a_21 : Rule := ⟨"市、县（市、区）人民政府住房、城乡建设、自然资源和规划、市场监督管理等部门以及乡镇人民政府、街道办事处", .instruction, "按照各自职责", "加强对加装电梯工程质量、安全及电梯使用、维护保养的监督管理"⟩
theorem rule_d9457914818a_21 (e : Evidence) :
    review check_d9457914818a_21 e = .missing ↔ gap check_d9457914818a_21 e :=
  gap_iff check_d9457914818a_21 e
example : tests check_d9457914818a_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
