import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第十八条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_72594047bd5b_18 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_72594047bd5b_18 (e : Evidence) :
    review check_72594047bd5b_18 e = .met ↔ fulfilled check_72594047bd5b_18 e :=
  met_iff check_72594047bd5b_18 e
example : tests check_72594047bd5b_18 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第三十六条（节选）　县（市、区）人民政府农业农村主管部门应当依法指导农业投入品生产者、经营者在乡（镇）、村规范设置农资包装废弃物回收点，
行动合法性核对
-/
def check_6b618fdf92f3_36 : Rule := ⟨"县（市、区）人民政府农业农村主管部门", .lawful, "依法", "指导农业投入品生产者、经营者在乡（镇）、村规范设置农资包装废弃物回收点"⟩
theorem rule_6b618fdf92f3_36 (e : Evidence) :
    review check_6b618fdf92f3_36 e = .met ↔ fulfilled check_6b618fdf92f3_36 e :=
  met_iff check_6b618fdf92f3_36 e
example : tests check_6b618fdf92f3_36 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体、其他组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_b44bda08991f_7 : Rule := ⟨"国家机关、企业事业单位、社会团体、其他组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_b44bda08991f_7 (e : Evidence) :
    review check_b44bda08991f_7 e = .met ↔ fulfilled check_b44bda08991f_7 e :=
  met_iff check_b44bda08991f_7 e
example : tests check_b44bda08991f_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第二十一条（节选）　市、县（市、区）、乡（镇）人民政府应当科学合理确定城乡污水集中处理设施运维管理模式，
办理程度核对
-/
def check_958467b713fd_21 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府", .quality, "科学合理", "确定城乡污水集中处理设施运维管理模式"⟩
theorem rule_958467b713fd_21 (e : Evidence) :
    review check_958467b713fd_21 e = .met ↔ fulfilled check_958467b713fd_21 e :=
  met_iff check_958467b713fd_21 e
example : tests check_958467b713fd_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第二十五条（节选）　生态环境、自然资源和规划、水行政主管部门应当按照各自职责建立健全巡查制度，
行动与明示依据核对
-/
def check_958467b713fd_25 : Rule := ⟨"生态环境、自然资源和规划、水行政主管部门", .reference, "按照各自职责", "建立健全巡查制度"⟩
theorem rule_958467b713fd_25 (e : Evidence) :
    review check_958467b713fd_25 e = .met ↔ fulfilled check_958467b713fd_25 e :=
  met_iff check_958467b713fd_25 e
example : tests check_958467b713fd_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第六条（节选）　广播、电视、报刊、网络等新闻媒体应当积极开展海绵城市建设管理的公益宣传和舆论监督，
办理程度核对
-/
def check_660871b695af_6 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .quality, "积极", "开展海绵城市建设管理的公益宣传和舆论监督"⟩
theorem rule_660871b695af_6 (e : Evidence) :
    review check_660871b695af_6 e = .met ↔ fulfilled check_660871b695af_6 e :=
  met_iff check_660871b695af_6 e
example : tests check_660871b695af_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
