import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第十二条（节选）　区域性、行业性的人民调解委员会委员，由设立该人民调解委员会的组织聘任。
明列事项的承办核对
-/
def check_dffff1f9936f_12 : Rule :=
  ⟨"区域性、行业性的人民调解委员会委员", .matter, "设立该人民调解委员会的组织聘任"⟩
theorem rule_dffff1f9936f_12 (e : Evidence) :
    review check_dffff1f9936f_12 e = .recorded ↔ e.scope check_dffff1f9936f_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dffff1f9936f_12 e = .yes ∧ e.office check_dffff1f9936f_12.handling = .yes ∧
      e.action check_dffff1f9936f_12.handling = .yes :=
  recorded_iff check_dffff1f9936f_12 e
example : tests check_dffff1f9936f_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第十三条（节选）　城市道路及其桥梁名称，由城市建设行政主管部门征求市、县（市）地名主管部门意见后报市、县（市）人民政府审批。
明列事项的承办核对
-/
def check_de0b118bafec_13 : Rule :=
  ⟨"城市道路及其桥梁名称", .matter, "城市建设行政主管部门征求市、县（市）地名主管部门意见后报市、县（市）人民政府审批"⟩
theorem rule_de0b118bafec_13 (e : Evidence) :
    review check_de0b118bafec_13 e = .recorded ↔ e.scope check_de0b118bafec_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de0b118bafec_13 e = .yes ∧ e.office check_de0b118bafec_13.handling = .yes ∧
      e.action check_de0b118bafec_13.handling = .yes :=
  recorded_iff check_de0b118bafec_13 e
example : tests check_de0b118bafec_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第三十二条（节选）　因路名变更、路型变化或者道路延伸而更换的门牌号、住宅楼幢号，由道路建设单位或者市和区、县（市）人民政府负责设置。
明列事项的承办核对
-/
def check_de0b118bafec_32 : Rule :=
  ⟨"因路名变更、路型变化或者道路延伸而更换的门牌号、住宅楼幢号", .matter, "道路建设单位或者市和区、县（市）人民政府负责设置"⟩
theorem rule_de0b118bafec_32 (e : Evidence) :
    review check_de0b118bafec_32 e = .recorded ↔ e.scope check_de0b118bafec_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de0b118bafec_32 e = .yes ∧ e.office check_de0b118bafec_32.handling = .yes ∧
      e.action check_de0b118bafec_32.handling = .yes :=
  recorded_iff check_de0b118bafec_32 e
example : tests check_de0b118bafec_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第三十二条（节选）　在乡、村庄规划区范围内使用集体土地进行乡镇企业、乡村公共设施、公益事业设施、农村村民住宅等建设的，由市、县（市）人民政府城乡规划主管部门按照国家和省有关规定核发乡村建设规划许可证。
明示前提的承办核对
-/
def check_6e1d1f706004_32 : Rule :=
  ⟨"在乡、村庄规划区范围内使用集体土地进行乡镇企业、乡村公共设施、公益事业设施、农村村民住宅等建设的", .ifCase, "市、县（市）人民政府城乡规划主管部门按照国家和省有关规定核发乡村建设规划许可证"⟩
theorem rule_6e1d1f706004_32 (e : Evidence) :
    review check_6e1d1f706004_32 e = .recorded ↔ e.scope check_6e1d1f706004_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6e1d1f706004_32 e = .yes ∧ e.office check_6e1d1f706004_32.handling = .yes ∧
      e.action check_6e1d1f706004_32.handling = .yes :=
  recorded_iff check_6e1d1f706004_32 e
example : tests check_6e1d1f706004_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第五十八条（节选）　对城市国际化促进工作有突出贡献的单位、个人和项目，由市人民政府按规定予以表彰。
明列事项的承办核对
-/
def check_b7fbb9fe4361_58 : Rule :=
  ⟨"对城市国际化促进工作有突出贡献的单位、个人和项目", .matter, "市人民政府按规定予以表彰"⟩
theorem rule_b7fbb9fe4361_58 (e : Evidence) :
    review check_b7fbb9fe4361_58 e = .recorded ↔ e.scope check_b7fbb9fe4361_58.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b7fbb9fe4361_58 e = .yes ∧ e.office check_b7fbb9fe4361_58.handling = .yes ∧
      e.action check_b7fbb9fe4361_58.handling = .yes :=
  recorded_iff check_b7fbb9fe4361_58 e
example : tests check_b7fbb9fe4361_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第二十条（节选）　列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿。
明示前提的承办核对
-/
def check_5a09125f22fb_20 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的", .ifCase, "法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿"⟩
theorem rule_5a09125f22fb_20 (e : Evidence) :
    review check_5a09125f22fb_20 e = .recorded ↔ e.scope check_5a09125f22fb_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5a09125f22fb_20 e = .yes ∧ e.office check_5a09125f22fb_20.handling = .yes ∧
      e.action check_5a09125f22fb_20.handling = .yes :=
  recorded_iff check_5a09125f22fb_20 e
example : tests check_5a09125f22fb_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
