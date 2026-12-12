import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当积极履行职责，
办理程度核对
-/
def check_3d593e3ad18e_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", .quality, "积极", "履行职责"⟩
theorem rule_3d593e3ad18e_6 (e : Evidence) :
    review check_3d593e3ad18e_6 e = .met ↔ fulfilled check_3d593e3ad18e_6 e :=
  met_iff check_3d593e3ad18e_6 e
example : tests check_3d593e3ad18e_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第五十一条（节选）　本市人民法院应当依法采取财产保全、行为保全等保全措施，
行动合法性核对
-/
def check_3d593e3ad18e_51 : Rule := ⟨"本市人民法院", .lawful, "依法", "采取财产保全、行为保全等保全措施"⟩
theorem rule_3d593e3ad18e_51 (e : Evidence) :
    review check_3d593e3ad18e_51 e = .met ↔ fulfilled check_3d593e3ad18e_51 e :=
  met_iff check_3d593e3ad18e_51 e
example : tests check_3d593e3ad18e_51 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第四十二条（节选）　村（居）民应当规范使用粪污无害化处理设施，
办理程度核对
-/
def check_e94d9ca5beb4_42 : Rule := ⟨"村（居）民", .quality, "规范", "使用粪污无害化处理设施"⟩
theorem rule_e94d9ca5beb4_42 (e : Evidence) :
    review check_e94d9ca5beb4_42 e = .met ↔ fulfilled check_e94d9ca5beb4_42 e :=
  met_iff check_e94d9ca5beb4_42 e
example : tests check_e94d9ca5beb4_42 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第十五条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_6fd0924362eb_15 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_6fd0924362eb_15 (e : Evidence) :
    review check_6fd0924362eb_15 e = .met ↔ fulfilled check_6fd0924362eb_15 e :=
  met_iff check_6fd0924362eb_15 e
example : tests check_6fd0924362eb_15 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第三十一条（节选）　市、县人民政府城乡规划主管部门应当依法出具建设用地的规划条件。
行动合法性核对
-/
def check_adfa622165bf_31 : Rule := ⟨"市、县人民政府城乡规划主管部门", .lawful, "依法", "出具建设用地的规划条件"⟩
theorem rule_adfa622165bf_31 (e : Evidence) :
    review check_adfa622165bf_31 e = .met ↔ fulfilled check_adfa622165bf_31 e :=
  met_iff check_adfa622165bf_31 e
example : tests check_adfa622165bf_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第十条（节选）　市、县（区）人民政府在编制国土空间规划时，应当科学构建城市通风廊道，
办理程度核对
-/
def check_5ab7482024a3_10 : Rule := ⟨"市、县（区）人民政府在编制国土空间规划时，", .quality, "科学", "构建城市通风廊道"⟩
theorem rule_5ab7482024a3_10 (e : Evidence) :
    review check_5ab7482024a3_10 e = .met ↔ fulfilled check_5ab7482024a3_10 e :=
  met_iff check_5ab7482024a3_10 e
example : tests check_5ab7482024a3_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第七条（节选）　国家机关、企事业单位、社会团体、其他组织应当积极参与文明行为促进工作。
办理程度核对
-/
def check_35ace803d647_7 : Rule := ⟨"国家机关、企事业单位、社会团体、其他组织", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_35ace803d647_7 (e : Evidence) :
    review check_35ace803d647_7 e = .met ↔ fulfilled check_35ace803d647_7 e :=
  met_iff check_35ace803d647_7 e
example : tests check_35ace803d647_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第六十条（节选）　供水、供电、供燃气等专业经营单位，应当依法承担物业服务区域内相关管线和设施设备的维修、养护责任。
行动合法性核对
-/
def check_f8d46ccd85fa_60 : Rule := ⟨"供水、供电、供燃气等专业经营单位，", .lawful, "依法", "承担物业服务区域内相关管线和设施设备的维修、养护责任"⟩
theorem rule_f8d46ccd85fa_60 (e : Evidence) :
    review check_f8d46ccd85fa_60 e = .met ↔ fulfilled check_f8d46ccd85fa_60 e :=
  met_iff check_f8d46ccd85fa_60 e
example : tests check_f8d46ccd85fa_60 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第八条（节选）　市、区县人民政府应当逐步建立集中式饮用水水源地在线监控、水质监测工作机制，
办理程度核对
-/
def check_004236776583_8 : Rule := ⟨"市、区县人民政府", .quality, "逐步", "建立集中式饮用水水源地在线监控、水质监测工作机制"⟩
theorem rule_004236776583_8 (e : Evidence) :
    review check_004236776583_8 e = .met ↔ fulfilled check_004236776583_8 e :=
  met_iff check_004236776583_8 e
example : tests check_004236776583_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
