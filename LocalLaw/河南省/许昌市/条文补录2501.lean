import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第十九条（节选）　雨水排水口应当按照有关标准规范设置，
行动与明示依据核对
-/
def check_27ec65d568d8_19 : Rule := ⟨"雨水排水口", .reference, "按照有关标准", "规范设置"⟩
theorem rule_27ec65d568d8_19 (e : Evidence) :
    review check_27ec65d568d8_19 e = .met ↔ fulfilled check_27ec65d568d8_19 e :=
  met_iff check_27ec65d568d8_19 e
example : tests check_27ec65d568d8_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第三十条（节选）　单位、个人应当按照规定交纳生活垃圾处理费和建筑垃圾处置费。
行动与明示依据核对
-/
def check_9835f3a0e0aa_30 : Rule := ⟨"单位、个人", .reference, "按照规定", "交纳生活垃圾处理费和建筑垃圾处置费"⟩
theorem rule_9835f3a0e0aa_30 (e : Evidence) :
    review check_9835f3a0e0aa_30 e = .met ↔ fulfilled check_9835f3a0e0aa_30 e :=
  met_iff check_9835f3a0e0aa_30 e
example : tests check_9835f3a0e0aa_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第三十三条（节选）　运输建筑垃圾的车辆，应当规范使用行驶记录仪、装卸记录仪，
办理程度核对
-/
def check_9835f3a0e0aa_33 : Rule := ⟨"运输建筑垃圾的车辆，", .quality, "规范", "使用行驶记录仪、装卸记录仪"⟩
theorem rule_9835f3a0e0aa_33 (e : Evidence) :
    review check_9835f3a0e0aa_33 e = .met ↔ fulfilled check_9835f3a0e0aa_33 e :=
  met_iff check_9835f3a0e0aa_33 e
example : tests check_9835f3a0e0aa_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第三十五条（节选）　建筑垃圾消纳场所、中转场所应当按照规定设置遮挡围墙和车辆清洗设施，
行动与明示依据核对
-/
def check_9835f3a0e0aa_35 : Rule := ⟨"建筑垃圾消纳场所、中转场所", .reference, "按照规定", "设置遮挡围墙和车辆清洗设施"⟩
theorem rule_9835f3a0e0aa_35 (e : Evidence) :
    review check_9835f3a0e0aa_35 e = .met ↔ fulfilled check_9835f3a0e0aa_35 e :=
  met_iff check_9835f3a0e0aa_35 e
example : tests check_9835f3a0e0aa_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第十三条（节选）　建设单位、施工单位在保障工程质量的前提下，应当优先使用工程建设中产生的可现场回收利用的建筑垃圾。
行动优先性核对
-/
def check_8a509f1694d2_13 : Rule := ⟨"建设单位、施工单位在保障工程质量的前提下，", .priority, "优先", "使用工程建设中产生的可现场回收利用的建筑垃圾"⟩
theorem rule_8a509f1694d2_13 (e : Evidence) :
    review check_8a509f1694d2_13 e = .met ↔ fulfilled check_8a509f1694d2_13 e :=
  met_iff check_8a509f1694d2_13 e
example : tests check_8a509f1694d2_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第十九条（节选）　道路工程的建设单位在满足使用功能、保障工程质量的前提下，应当优先使用建筑垃圾作为筑路材料。
行动优先性核对
-/
def check_8a509f1694d2_19 : Rule := ⟨"道路工程的建设单位在满足使用功能、保障工程质量的前提下，", .priority, "优先", "使用建筑垃圾作为筑路材料"⟩
theorem rule_8a509f1694d2_19 (e : Evidence) :
    review check_8a509f1694d2_19 e = .met ↔ fulfilled check_8a509f1694d2_19 e :=
  met_iff check_8a509f1694d2_19 e
example : tests check_8a509f1694d2_19 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作。
办理程度核对
-/
def check_f5baf8e9b95c_7 : Rule := ⟨"国家机关、企业事业单位、社会团体、其他组织和个人", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_f5baf8e9b95c_7 (e : Evidence) :
    review check_f5baf8e9b95c_7 e = .met ↔ fulfilled check_f5baf8e9b95c_7 e :=
  met_iff check_f5baf8e9b95c_7 e
example : tests check_f5baf8e9b95c_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第九条（节选）　市、贾鲁河流域县级人民政府及其有关部门在编制涉及贾鲁河流域的相关规划时，应当严格落实国家、省有关规划和管控要求，
办理程度核对
-/
def check_603d82e533de_9 : Rule := ⟨"市、贾鲁河流域县级人民政府及其有关部门在编制涉及贾鲁河流域的相关规划时，", .quality, "严格", "落实国家、省有关规划和管控要求"⟩
theorem rule_603d82e533de_9 (e : Evidence) :
    review check_603d82e533de_9 e = .met ↔ fulfilled check_603d82e533de_9 e :=
  met_iff check_603d82e533de_9 e
example : tests check_603d82e533de_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第十七条（节选）　住宅小区的共用供热设施由物业服务企业等单位自行管理的，应当逐步改造移交，
办理程度核对
-/
def check_c1de39ad20a4_17 : Rule := ⟨"住宅小区的共用供热设施由物业服务企业等单位自行管理的，", .quality, "逐步", "改造移交"⟩
theorem rule_c1de39ad20a4_17 (e : Evidence) :
    review check_c1de39ad20a4_17 e = .met ↔ fulfilled check_c1de39ad20a4_17 e :=
  met_iff check_c1de39ad20a4_17 e
example : tests check_c1de39ad20a4_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第十八条（节选）　热生产企业、热经营企业应当依法签订供用热力合同，
行动合法性核对
-/
def check_c1de39ad20a4_18 : Rule := ⟨"热生产企业、热经营企业", .lawful, "依法", "签订供用热力合同"⟩
theorem rule_c1de39ad20a4_18 (e : Evidence) :
    review check_c1de39ad20a4_18 e = .met ↔ fulfilled check_c1de39ad20a4_18 e :=
  met_iff check_c1de39ad20a4_18 e
example : tests check_c1de39ad20a4_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
