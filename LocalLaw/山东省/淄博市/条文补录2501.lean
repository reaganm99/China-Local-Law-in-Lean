import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第二十条（节选）　在建成区周边开展植树造林、山体水体生态修复等，应当优先选用乡土树种、因地制宜种植高大乔木，
行动优先性核对
-/
def check_4e77e667146b_20 : Rule := ⟨"在建成区周边开展植树造林、山体水体生态修复等，", .priority, "优先", "选用乡土树种、因地制宜种植高大乔木"⟩
theorem rule_4e77e667146b_20 (e : Evidence) :
    review check_4e77e667146b_20 e = .met ↔ fulfilled check_4e77e667146b_20 e :=
  met_iff check_4e77e667146b_20 e
example : tests check_4e77e667146b_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第四条（节选）　市、区人民政府有关部门，应当按照各自职责做好城市绿化的相关工作。
行动与明示依据核对
-/
def check_367c357a3d58_4 : Rule := ⟨"市、区人民政府有关部门，", .reference, "按照各自职责", "做好城市绿化的相关工作"⟩
theorem rule_367c357a3d58_4 (e : Evidence) :
    review check_367c357a3d58_4 e = .met ↔ fulfilled check_367c357a3d58_4 e :=
  met_iff check_367c357a3d58_4 e
example : tests check_367c357a3d58_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第二十二条（节选）　在水源地保护范围内的建设项目，有关部门在审批时应当按照有关规定征求水行政主管部门的意见。
行动与明示依据核对
-/
def check_9e3a5f471a41_22 : Rule := ⟨"在水源地保护范围内的建设项目，有关部门在审批时", .reference, "按照有关规定", "征求水行政主管部门的意见"⟩
theorem rule_9e3a5f471a41_22 (e : Evidence) :
    review check_9e3a5f471a41_22 e = .met ↔ fulfilled check_9e3a5f471a41_22 e :=
  met_iff check_9e3a5f471a41_22 e
example : tests check_9e3a5f471a41_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第二十九条（节选）　向城市排水和污水处理设施排放污水、废水的单位和个人，应当按照规定缴纳污水处理费。
行动与明示依据核对
-/
def check_a706f4520460_29 : Rule := ⟨"向城市排水和污水处理设施排放污水、废水的单位和个人，", .reference, "按照规定", "缴纳污水处理费"⟩
theorem rule_a706f4520460_29 (e : Evidence) :
    review check_a706f4520460_29 e = .met ↔ fulfilled check_a706f4520460_29 e :=
  met_iff check_a706f4520460_29 e
example : tests check_a706f4520460_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第二十五条（节选）　房地产开发项目及其配套建设的基础设施和公共服务配套设施竣工后，房地产开发企业必须依法组织竣工验收，
行动合法性核对
-/
def check_a18af50f8859_25 : Rule := ⟨"房地产开发项目及其配套建设的基础设施和公共服务配套设施竣工后，房地产开发企业", .lawful, "依法", "组织竣工验收"⟩
theorem rule_a18af50f8859_25 (e : Evidence) :
    review check_a18af50f8859_25 e = .met ↔ fulfilled check_a18af50f8859_25 e :=
  met_iff check_a18af50f8859_25 e
example : tests check_a18af50f8859_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第十四条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域，开办扰动地表、损坏和影响地貌植被、挖填土石方等可能造成水土流失的生产建设项目，生产建设单位应当依法编制水土保持方案。
行动合法性核对
-/
def check_24f50eb6686a_14 : Rule := ⟨"在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域，开办扰动地表、损坏和影响地貌植被、挖填土石方等可能造成水土流失的生产建设项目，生产建设单位", .lawful, "依法", "编制水土保持方案"⟩
theorem rule_24f50eb6686a_14 (e : Evidence) :
    review check_24f50eb6686a_14 e = .met ↔ fulfilled check_24f50eb6686a_14 e :=
  met_iff check_24f50eb6686a_14 e
example : tests check_24f50eb6686a_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第三十七条（节选）　单位燃气用户应当按照标准规范的要求设置燃气泄漏安全保护装置。
行动与明示依据核对
-/
def check_01e3bef050d1_37 : Rule := ⟨"单位燃气用户", .reference, "按照标准", "规范的要求设置燃气泄漏安全保护装置"⟩
theorem rule_01e3bef050d1_37 (e : Evidence) :
    review check_01e3bef050d1_37 e = .met ↔ fulfilled check_01e3bef050d1_37 e :=
  met_iff check_01e3bef050d1_37 e
example : tests check_01e3bef050d1_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第四十一条（节选）　对于严重威胁公共安全的燃气安全事故隐患，住房城乡建设主管部门以及其他有关部门和单位应当依法采取措施，
行动合法性核对
-/
def check_01e3bef050d1_41 : Rule := ⟨"对于严重威胁公共安全的燃气安全事故隐患，住房城乡建设主管部门以及其他有关部门和单位", .lawful, "依法", "采取措施"⟩
theorem rule_01e3bef050d1_41 (e : Evidence) :
    review check_01e3bef050d1_41 e = .met ↔ fulfilled check_01e3bef050d1_41 e :=
  met_iff check_01e3bef050d1_41 e
example : tests check_01e3bef050d1_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第十条（节选）　物业服务用房由建设单位无偿提供，属于全体业主共有，建设单位应当依法办理不动产权属登记。
行动合法性核对
-/
def check_a19fcb1ab656_10 : Rule := ⟨"物业服务用房由建设单位无偿提供，属于全体业主共有，建设单位", .lawful, "依法", "办理不动产权属登记"⟩
theorem rule_a19fcb1ab656_10 (e : Evidence) :
    review check_a19fcb1ab656_10 e = .met ↔ fulfilled check_a19fcb1ab656_10 e :=
  met_iff check_a19fcb1ab656_10 e
example : tests check_a19fcb1ab656_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第十三条（节选）　供水、供电、供气、供热、通信、有线电视等专业经营单位应当依法履行专业经营设施设备的维修养护责任，
行动合法性核对
-/
def check_a19fcb1ab656_13 : Rule := ⟨"供水、供电、供气、供热、通信、有线电视等专业经营单位", .lawful, "依法", "履行专业经营设施设备的维修养护责任"⟩
theorem rule_a19fcb1ab656_13 (e : Evidence) :
    review check_a19fcb1ab656_13 e = .met ↔ fulfilled check_a19fcb1ab656_13 e :=
  met_iff check_a19fcb1ab656_13 e
example : tests check_a19fcb1ab656_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第八条（节选）　镇（街道）应当按照职责做好辖区矛盾纠纷预防排查化解工作，
行动与明示依据核对
-/
def check_20d9fd2edc59_8 : Rule := ⟨"镇（街道）", .reference, "按照职责", "做好辖区矛盾纠纷预防排查化解工作"⟩
theorem rule_20d9fd2edc59_8 (e : Evidence) :
    review check_20d9fd2edc59_8 e = .met ↔ fulfilled check_20d9fd2edc59_8 e :=
  met_iff check_20d9fd2edc59_8 e
example : tests check_20d9fd2edc59_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
