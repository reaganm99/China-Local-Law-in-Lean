import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第五条（节选）　各级机关和有关部门、单位应当按照各自职责，共同做好优化营商环境工作。
依明示要求办理
-/
def check_0935029951d5_5 : Rule := ⟨"各级机关和有关部门、单位", .instruction, "按照各自职责", "共同做好优化营商环境工作"⟩
theorem rule_0935029951d5_5 (e : Evidence) :
    review check_0935029951d5_5 e = .missing ↔ gap check_0935029951d5_5 e :=
  gap_iff check_0935029951d5_5 e
example : tests check_0935029951d5_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第三十五条（节选）　市人民政府应当按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，
依明示要求办理
-/
def check_0935029951d5_35 : Rule := ⟨"市人民政府", .instruction, "按照国家有关规定", "优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程"⟩
theorem rule_0935029951d5_35 (e : Evidence) :
    review check_0935029951d5_35 e = .missing ↔ gap check_0935029951d5_35 e :=
  gap_iff check_0935029951d5_35 e
example : tests check_0935029951d5_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第三十七条（节选）　制定与市场主体生产经营活动密切相关的地方性法规、规章和其他规范性文件，应当结合实际，确定是否为市场主体留出必要的适应调整期。
结合特定情况办理
-/
def check_0935029951d5_37 : Rule := ⟨"制定与市场主体生产经营活动密切相关的地方性法规、规章和其他规范性文件，", .consider, "结合实际", "确定是否为市场主体留出必要的适应调整期"⟩
theorem rule_0935029951d5_37 (e : Evidence) :
    review check_0935029951d5_37 e = .missing ↔ gap check_0935029951d5_37 e :=
  gap_iff check_0935029951d5_37 e
example : tests check_0935029951d5_37 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第七条（节选）　未达到大气环境质量标准的县（市）人民政府，应当按照市大气环境质量限期达标规划要求，制定并向社会公布本地区大气环境质量限期达标计划。
依明示要求办理
-/
def check_61235a447140_7 : Rule := ⟨"未达到大气环境质量标准的县（市）人民政府，", .instruction, "按照市大气环境质量限期达标规划要求", "制定并向社会公布本地区大气环境质量限期达标计划"⟩
theorem rule_61235a447140_7 (e : Evidence) :
    review check_61235a447140_7 e = .missing ↔ gap check_61235a447140_7 e :=
  gap_iff check_61235a447140_7 e
example : tests check_61235a447140_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第三十三条（节选）　公安、交通、住建、文化和旅游、生态环境等行政管理部门应当根据文明行为促进工作需要，采取有效措施，
根据实际情况办理
-/
def check_b1296230f444_33 : Rule := ⟨"公安、交通、住建、文化和旅游、生态环境等行政管理部门", .circumstance, "根据文明行为促进工作需要", "采取有效措施"⟩
theorem rule_b1296230f444_33 (e : Evidence) :
    review check_b1296230f444_33 e = .missing ↔ gap check_b1296230f444_33 e :=
  gap_iff check_b1296230f444_33 e
example : tests check_b1296230f444_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第三十八条（节选）　窗口服务行业、单位应当根据本行业、本单位的特点，依法制定相关文明行为规范，
根据实际情况办理
-/
def check_b1296230f444_38 : Rule := ⟨"窗口服务行业、单位", .circumstance, "根据本行业、本单位的特点", "依法制定相关文明行为规范"⟩
theorem rule_b1296230f444_38 (e : Evidence) :
    review check_b1296230f444_38 e = .missing ↔ gap check_b1296230f444_38 e :=
  gap_iff check_b1296230f444_38 e
example : tests check_b1296230f444_38 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第十三条（节选）　市、县（市）区人民政府应当根据生活垃圾分类专项规划，制定生活垃圾分类设施的年度建设计划，
依明示要求办理
-/
def check_6b4fdfd03549_13 : Rule := ⟨"市、县（市）区人民政府", .instruction, "根据生活垃圾分类专项规划", "制定生活垃圾分类设施的年度建设计划"⟩
theorem rule_6b4fdfd03549_13 (e : Evidence) :
    review check_6b4fdfd03549_13 e = .missing ↔ gap check_6b4fdfd03549_13 e :=
  gap_iff check_6b4fdfd03549_13 e
example : tests check_6b4fdfd03549_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第二十一条（节选）　政府采购应当按照规定，优先采购可循环利用的产品。
依明示要求办理
-/
def check_6b4fdfd03549_21 : Rule := ⟨"政府采购", .instruction, "按照规定", "优先采购可循环利用的产品"⟩
theorem rule_6b4fdfd03549_21 (e : Evidence) :
    review check_6b4fdfd03549_21 e = .missing ↔ gap check_6b4fdfd03549_21 e :=
  gap_iff check_6b4fdfd03549_21 e
example : tests check_6b4fdfd03549_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鞍山市矿山扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
原文节选
第五条（节选）　新建、改建、扩建矿山，应当根据环境影响评价和排污许可等要求，建设矿山扬尘监控、监测、污染防治等设施，
依明示要求办理
-/
def check_4ef32c379922_5 : Rule := ⟨"新建、改建、扩建矿山，", .instruction, "根据环境影响评价和排污许可等要求", "建设矿山扬尘监控、监测、污染防治等设施"⟩
theorem rule_4ef32c379922_5 (e : Evidence) :
    review check_4ef32c379922_5 e = .missing ↔ gap check_4ef32c379922_5 e :=
  gap_iff check_4ef32c379922_5 e
example : tests check_4ef32c379922_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第三十四条（节选）　市、县（市）区人民政府应当根据城市创新和发展需要，统筹规划科学技术研究开发和中介服务机构的布局，
根据实际情况办理
-/
def check_fa3276c16b72_34 : Rule := ⟨"市、县（市）区人民政府", .circumstance, "根据城市创新和发展需要", "统筹规划科学技术研究开发和中介服务机构的布局"⟩
theorem rule_fa3276c16b72_34 (e : Evidence) :
    review check_fa3276c16b72_34 e = .missing ↔ gap check_fa3276c16b72_34 e :=
  gap_iff check_fa3276c16b72_34 e
example : tests check_fa3276c16b72_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第三条（节选）　市、县（市）区人民政府应当根据国民经济和社会发展目标制定节能规划，合理调整产业结构、企业结构、产品结构和能源消费结构，
依明示要求办理
-/
def check_8849bf7d82dd_3 : Rule := ⟨"市、县（市）区人民政府", .instruction, "根据国民经济和社会发展目标制定节能规划", "合理调整产业结构、企业结构、产品结构和能源消费结构"⟩
theorem rule_8849bf7d82dd_3 (e : Evidence) :
    review check_8849bf7d82dd_3 e = .missing ↔ gap check_8849bf7d82dd_3 e :=
  gap_iff check_8849bf7d82dd_3 e
example : tests check_8849bf7d82dd_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
