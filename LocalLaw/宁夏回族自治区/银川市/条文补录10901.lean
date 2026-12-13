import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第三条（节选）　房地产开发经营管理，按照经济效益、社会效益、环境效益相统一原则，实行全面规划、合理布局、综合开发、配套建设。
明示办理依据和办理记录
-/
def check_1b968d79ad37_3 : Rule :=
  ⟨"房地产开发经营管理，", .standard, "按照经济效益、社会效益、环境效益相统一原则", "实行全面规划、合理布局、综合开发、配套建设"⟩
theorem rule_1b968d79ad37_3 (e : Evidence) :
    review check_1b968d79ad37_3 e = .recorded ↔ e.scope check_1b968d79ad37_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1b968d79ad37_3 e = .yes ∧ e.record check_1b968d79ad37_3.action = .yes ∧
      e.follows check_1b968d79ad37_3.basis check_1b968d79ad37_3.action = .yes :=
  recorded_iff check_1b968d79ad37_3 e
example : tests check_1b968d79ad37_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第二十一条（节选）　市、县（市）区人民政府根据需要确定重点城市更新项目。
所据情况和办理记录
-/
def check_919a965d6b6f_21 : Rule :=
  ⟨"市、县（市）区人民政府", .circumstance, "根据需要", "确定重点城市更新项目"⟩
theorem rule_919a965d6b6f_21 (e : Evidence) :
    review check_919a965d6b6f_21 e = .recorded ↔ e.scope check_919a965d6b6f_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_919a965d6b6f_21 e = .yes ∧ e.record check_919a965d6b6f_21.action = .yes ∧
      e.follows check_919a965d6b6f_21.basis check_919a965d6b6f_21.action = .yes :=
  recorded_iff check_919a965d6b6f_21 e
example : tests check_919a965d6b6f_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第十一条（节选）　市、县（市、区）人民政府根据实际需要统筹规划志愿服务场地建设，在社区综合服务设施中配置志愿服务站点。
所据情况和办理记录
-/
def check_ce6b0e3ee5d8_11 : Rule :=
  ⟨"市、县（市、区）人民政府", .circumstance, "根据实际需要", "统筹规划志愿服务场地建设，在社区综合服务设施中配置志愿服务站点"⟩
theorem rule_ce6b0e3ee5d8_11 (e : Evidence) :
    review check_ce6b0e3ee5d8_11 e = .recorded ↔ e.scope check_ce6b0e3ee5d8_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ce6b0e3ee5d8_11 e = .yes ∧ e.record check_ce6b0e3ee5d8_11.action = .yes ∧
      e.follows check_ce6b0e3ee5d8_11.basis check_ce6b0e3ee5d8_11.action = .yes :=
  recorded_iff check_ce6b0e3ee5d8_11 e
example : tests check_ce6b0e3ee5d8_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第十四条（节选）　市、县（市、区）人民政府根据实际需要建设志愿服务项目孵化基地或者设立志愿服务项目孵化功能区，引导社会工作服务机构与志愿服务组织、志愿者建立融合机制，在项目策划、项目运作、资源共享等方面进行协作。
所据情况和办理记录
-/
def check_ce6b0e3ee5d8_14 : Rule :=
  ⟨"市、县（市、区）人民政府", .circumstance, "根据实际需要", "建设志愿服务项目孵化基地或者设立志愿服务项目孵化功能区，引导社会工作服务机构与志愿服务组织、志愿者建立融合机制，在项目策划、项目运作、资源共享等方面进行协作"⟩
theorem rule_ce6b0e3ee5d8_14 (e : Evidence) :
    review check_ce6b0e3ee5d8_14 e = .recorded ↔ e.scope check_ce6b0e3ee5d8_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ce6b0e3ee5d8_14 e = .yes ∧ e.record check_ce6b0e3ee5d8_14.action = .yes ∧
      e.follows check_ce6b0e3ee5d8_14.basis check_ce6b0e3ee5d8_14.action = .yes :=
  recorded_iff check_ce6b0e3ee5d8_14 e
example : tests check_ce6b0e3ee5d8_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第五条（节选）　市、县（市、区）人民政府发展改革、自然资源、生态环境、城市管理、农业农村、工业和信息化等主管部门，按照各自职责共同做好水资源管理工作。
授权范围和办理记录
-/
def check_7a952116babf_5 : Rule :=
  ⟨"市、县（市、区）人民政府发展改革、自然资源、生态环境、城市管理、农业农村、工业和信息化等主管部门，", .authorization, "按照各自职责", "共同做好水资源管理工作"⟩
theorem rule_7a952116babf_5 (e : Evidence) :
    review check_7a952116babf_5 e = .recorded ↔ e.scope check_7a952116babf_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7a952116babf_5 e = .yes ∧ e.record check_7a952116babf_5.action = .yes ∧
      e.follows check_7a952116babf_5.basis check_7a952116babf_5.action = .yes :=
  recorded_iff check_7a952116babf_5 e
example : tests check_7a952116babf_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第二十五条（节选）　县（市、区）生活垃圾主管部门根据本辖区实际情况，确定生活垃圾具体投放时间段，并组织实施。
所据情况和办理记录
-/
def check_2ca310dfe2c6_25 : Rule :=
  ⟨"县（市、区）生活垃圾主管部门", .circumstance, "根据本辖区实际情况", "确定生活垃圾具体投放时间段，并组织实施"⟩
theorem rule_2ca310dfe2c6_25 (e : Evidence) :
    review check_2ca310dfe2c6_25 e = .recorded ↔ e.scope check_2ca310dfe2c6_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2ca310dfe2c6_25 e = .yes ∧ e.record check_2ca310dfe2c6_25.action = .yes ∧
      e.follows check_2ca310dfe2c6_25.basis check_2ca310dfe2c6_25.action = .yes :=
  recorded_iff check_2ca310dfe2c6_25 e
example : tests check_2ca310dfe2c6_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第三十条（节选）　市人民政府依据本条例制定行政执法责任制的实施细则。
明示办理依据和办理记录
-/
def check_2ce60144cea6_30 : Rule :=
  ⟨"市人民政府", .standard, "依据本条例", "制定行政执法责任制的实施细则"⟩
theorem rule_2ce60144cea6_30 (e : Evidence) :
    review check_2ce60144cea6_30 e = .recorded ↔ e.scope check_2ce60144cea6_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2ce60144cea6_30 e = .yes ∧ e.record check_2ce60144cea6_30.action = .yes ∧
      e.follows check_2ce60144cea6_30.basis check_2ce60144cea6_30.action = .yes :=
  recorded_iff check_2ce60144cea6_30 e
example : tests check_2ce60144cea6_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第六条（节选）　市人民政府按照城市规划保障开发区的土地供应。
明示办理依据和办理记录
-/
def check_d8d1d272783e_6 : Rule :=
  ⟨"市人民政府", .standard, "按照城市规划", "保障开发区的土地供应"⟩
theorem rule_d8d1d272783e_6 (e : Evidence) :
    review check_d8d1d272783e_6 e = .recorded ↔ e.scope check_d8d1d272783e_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d8d1d272783e_6 e = .yes ∧ e.record check_d8d1d272783e_6.action = .yes ∧
      e.follows check_d8d1d272783e_6.basis check_d8d1d272783e_6.action = .yes :=
  recorded_iff check_d8d1d272783e_6 e
example : tests check_d8d1d272783e_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
