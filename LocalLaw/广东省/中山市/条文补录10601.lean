import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第四十条（节选）　市人民代表大会常务委员会会议第二次审议地方性法规案，法制委员会提出关于法规草案修改情况的报告，印发常务委员会会议，由分组会议进一步审议。
明列事项的承办核对
-/
def check_b88b5d80b6ad_40 : Rule :=
  ⟨"市人民代表大会常务委员会会议第二次审议地方性法规案，法制委员会提出关于法规草案修改情况的报告，印发常务委员会会议", .matter, "分组会议进一步审议"⟩
theorem rule_b88b5d80b6ad_40 (e : Evidence) :
    review check_b88b5d80b6ad_40 e = .recorded ↔ e.scope check_b88b5d80b6ad_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b88b5d80b6ad_40 e = .yes ∧ e.office check_b88b5d80b6ad_40.handling = .yes ∧
      e.action check_b88b5d80b6ad_40.handling = .yes :=
  recorded_iff check_b88b5d80b6ad_40 e
example : tests check_b88b5d80b6ad_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第四十一条（节选）　市人民代表大会常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，由分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_b88b5d80b6ad_41 : Rule :=
  ⟨"市人民代表大会常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告", .matter, "分组会议对法规草案修改稿进行审议"⟩
theorem rule_b88b5d80b6ad_41 (e : Evidence) :
    review check_b88b5d80b6ad_41 e = .recorded ↔ e.scope check_b88b5d80b6ad_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b88b5d80b6ad_41 e = .yes ∧ e.office check_b88b5d80b6ad_41.handling = .yes ∧
      e.action check_b88b5d80b6ad_41.handling = .yes :=
  recorded_iff check_b88b5d80b6ad_41 e
example : tests check_b88b5d80b6ad_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第二十条（节选）　已建成住宅的阳台、露台的排水设施未接入公共污水管网的，由镇人民政府、街道办事处统筹指导逐步进行改造。
明示前提的承办核对
-/
def check_90f6773ccffc_20 : Rule :=
  ⟨"已建成住宅的阳台、露台的排水设施未接入公共污水管网的", .ifCase, "镇人民政府、街道办事处统筹指导逐步进行改造"⟩
theorem rule_90f6773ccffc_20 (e : Evidence) :
    review check_90f6773ccffc_20 e = .recorded ↔ e.scope check_90f6773ccffc_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_90f6773ccffc_20 e = .yes ∧ e.office check_90f6773ccffc_20.handling = .yes ∧
      e.action check_90f6773ccffc_20.handling = .yes :=
  recorded_iff check_90f6773ccffc_20 e
example : tests check_90f6773ccffc_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第二十四条（节选）　因划定和调整饮用水水源保护区，对饮用水水源保护区内的公民、法人和其他组织的合法权益造成损害的，由项目和设施所在地的镇人民政府进行协商并依法补偿。
明示前提的承办核对
-/
def check_a0789d8a85d8_24 : Rule :=
  ⟨"因划定和调整饮用水水源保护区，对饮用水水源保护区内的公民、法人和其他组织的合法权益造成损害的", .ifCase, "项目和设施所在地的镇人民政府进行协商并依法补偿"⟩
theorem rule_a0789d8a85d8_24 (e : Evidence) :
    review check_a0789d8a85d8_24 e = .recorded ↔ e.scope check_a0789d8a85d8_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a0789d8a85d8_24 e = .yes ∧ e.office check_a0789d8a85d8_24.handling = .yes ∧
      e.action check_a0789d8a85d8_24.handling = .yes :=
  recorded_iff check_a0789d8a85d8_24 e
example : tests check_a0789d8a85d8_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第十九条（节选）　市财政投资建设项目中的海绵城市设施，由市城市管理和综合执法、水行政、交通运输、住房和城乡建设等主管部门按各自职责负责运行维护，或者其委托的单位负责运行维护。
明列事项的承办核对
-/
def check_946b43d36635_19 : Rule :=
  ⟨"市财政投资建设项目中的海绵城市设施", .matter, "市城市管理和综合执法、水行政、交通运输、住房和城乡建设等主管部门按各自职责负责运行维护，或者其委托的单位负责运行维护"⟩
theorem rule_946b43d36635_19 (e : Evidence) :
    review check_946b43d36635_19 e = .recorded ↔ e.scope check_946b43d36635_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_946b43d36635_19 e = .yes ∧ e.office check_946b43d36635_19.handling = .yes ∧
      e.action check_946b43d36635_19.handling = .yes :=
  recorded_iff check_946b43d36635_19 e
example : tests check_946b43d36635_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
