import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当按照国家和省有关规定，建立知识产权纠纷多元化解机制和知识产权维权援助机制。
依明示要求办理
-/
def check_51c0390a6eaf_19 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .instruction, "按照国家和省有关规定", "建立知识产权纠纷多元化解机制和知识产权维权援助机制"⟩
theorem rule_51c0390a6eaf_19 (e : Evidence) :
    review check_51c0390a6eaf_19 e = .missing ↔ gap check_51c0390a6eaf_19 e :=
  gap_iff check_51c0390a6eaf_19 e
example : tests check_51c0390a6eaf_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第十五条（节选）　市、县（市、区）人民政府应当按照减量化、资源化、无害化的原则，科学确定农村生活垃圾治理模式，
依明示要求办理
-/
def check_83908b107ac3_15 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照减量化、资源化、无害化的原则", "科学确定农村生活垃圾治理模式"⟩
theorem rule_83908b107ac3_15 (e : Evidence) :
    review check_83908b107ac3_15 e = .missing ↔ gap check_83908b107ac3_15 e :=
  gap_iff check_83908b107ac3_15 e
example : tests check_83908b107ac3_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第八条（节选）　市、大运河沿线县（区）人民政府应当按照国家和省相关规划要求，划定滨河生态空间与核心监控区，
依明示要求办理
-/
def check_1f90e138c4ab_8 : Rule := ⟨"市、大运河沿线县（区）人民政府", .instruction, "按照国家和省相关规划要求", "划定滨河生态空间与核心监控区"⟩
theorem rule_1f90e138c4ab_8 (e : Evidence) :
    review check_1f90e138c4ab_8 e = .missing ↔ gap check_1f90e138c4ab_8 e :=
  gap_iff check_1f90e138c4ab_8 e
example : tests check_1f90e138c4ab_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第十条（节选）　市、大运河沿线县（区）人民政府文化和旅游主管部门应当按照国家和省有关规定，设置大运河文化遗产保护标志说明牌、界桩等标识。
依明示要求办理
-/
def check_1f90e138c4ab_10 : Rule := ⟨"市、大运河沿线县（区）人民政府文化和旅游主管部门", .instruction, "按照国家和省有关规定", "设置大运河文化遗产保护标志说明牌、界桩等标识"⟩
theorem rule_1f90e138c4ab_10 (e : Evidence) :
    review check_1f90e138c4ab_10 e = .missing ↔ gap check_1f90e138c4ab_10 e :=
  gap_iff check_1f90e138c4ab_10 e
example : tests check_1f90e138c4ab_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第九条（节选）　市人民政府有关部门、单位应当根据市智慧城市发展总体规划，编制本部门、本领域智慧城市发展专项规划。
依明示要求办理
-/
def check_9749cb09df81_9 : Rule := ⟨"市人民政府有关部门、单位", .instruction, "根据市智慧城市发展总体规划", "编制本部门、本领域智慧城市发展专项规划"⟩
theorem rule_9749cb09df81_9 (e : Evidence) :
    review check_9749cb09df81_9 e = .missing ↔ gap check_9749cb09df81_9 e :=
  gap_iff check_9749cb09df81_9 e
example : tests check_9749cb09df81_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第十条（节选）　县（市、区）人民政府应当根据市智慧城市发展总体规划和部门、领域智慧城市发展专项规划，编制区域智慧城市发展专项规划。
依明示要求办理
-/
def check_9749cb09df81_10 : Rule := ⟨"县（市、区）人民政府", .instruction, "根据市智慧城市发展总体规划和部门、领域智慧城市发展专项规划", "编制区域智慧城市发展专项规划"⟩
theorem rule_9749cb09df81_10 (e : Evidence) :
    review check_9749cb09df81_10 e = .missing ↔ gap check_9749cb09df81_10 e :=
  gap_iff check_9749cb09df81_10 e
example : tests check_9749cb09df81_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第四十条（节选）　农业、水利、气象、科技、体育、商务、金融、不动产登记等部门、单位应当根据各自职责，扩大信息技术的应用，
依明示要求办理
-/
def check_9749cb09df81_40 : Rule := ⟨"农业、水利、气象、科技、体育、商务、金融、不动产登记等部门、单位", .instruction, "根据各自职责", "扩大信息技术的应用"⟩
theorem rule_9749cb09df81_40 (e : Evidence) :
    review check_9749cb09df81_40 e = .missing ↔ gap check_9749cb09df81_40 e :=
  gap_iff check_9749cb09df81_40 e
example : tests check_9749cb09df81_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当按照因地制宜、统筹规划、城乡一体的原则，加强山水林田湖草系统保护和修复工作，
依明示要求办理
-/
def check_037a28b8c8f0_23 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照因地制宜、统筹规划、城乡一体的原则", "加强山水林田湖草系统保护和修复工作"⟩
theorem rule_037a28b8c8f0_23 (e : Evidence) :
    review check_037a28b8c8f0_23 e = .missing ↔ gap check_037a28b8c8f0_23 e :=
  gap_iff check_037a28b8c8f0_23 e
example : tests check_037a28b8c8f0_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第六十条（节选）　县（市、区）人民政府应当根据畜禽养殖污染防治的需要，扶持畜禽养殖废弃物收运体系建设，
根据实际情况办理
-/
def check_037a28b8c8f0_60 : Rule := ⟨"县（市、区）人民政府", .circumstance, "根据畜禽养殖污染防治的需要", "扶持畜禽养殖废弃物收运体系建设"⟩
theorem rule_037a28b8c8f0_60 (e : Evidence) :
    review check_037a28b8c8f0_60 e = .missing ↔ gap check_037a28b8c8f0_60 e :=
  gap_iff check_037a28b8c8f0_60 e
example : tests check_037a28b8c8f0_60 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
