import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第十四条（节选）　常务委员会举行会议时，召开全体会议和分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_98e040e8498d_14 : Rule :=
  ⟨"常务委员会举行会议时，召开全体会议和分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_98e040e8498d_14 (e : Evidence) :
    review check_98e040e8498d_14 e = .recorded ↔ e.scope check_98e040e8498d_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_98e040e8498d_14 e = .yes ∧ e.record check_98e040e8498d_14.action = .yes ∧
      e.follows check_98e040e8498d_14.basis check_98e040e8498d_14.action = .yes :=
  recorded_iff check_98e040e8498d_14 e
example : tests check_98e040e8498d_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第三条（节选）　县级以上人民政府科学技术行政部门、经济综合管理部门和其他有关行政部门依照法定职责，具体管理、指导和协调科技成果转化工作。
授权范围和办理记录
-/
def check_b231509666f4_3 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门、经济综合管理部门和其他有关行政部门", .authorization, "依照法定职责", "具体管理、指导和协调科技成果转化工作"⟩
theorem rule_b231509666f4_3 (e : Evidence) :
    review check_b231509666f4_3 e = .recorded ↔ e.scope check_b231509666f4_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b231509666f4_3 e = .yes ∧ e.record check_b231509666f4_3.action = .yes ∧
      e.follows check_b231509666f4_3.basis check_b231509666f4_3.action = .yes :=
  recorded_iff check_b231509666f4_3 e
example : tests check_b231509666f4_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第二十三条（节选）　农村饮用水供水工程按照谁投资建设谁管理和谁受益的原则，对供水工程设施进行管理和合理使用。
明示办理依据和办理记录
-/
def check_8a8a1fd97796_23 : Rule :=
  ⟨"农村饮用水供水工程", .standard, "按照谁投资建设谁管理和谁受益的原则", "对供水工程设施进行管理和合理使用"⟩
theorem rule_8a8a1fd97796_23 (e : Evidence) :
    review check_8a8a1fd97796_23 e = .recorded ↔ e.scope check_8a8a1fd97796_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8a8a1fd97796_23 e = .yes ∧ e.record check_8a8a1fd97796_23.action = .yes ∧
      e.follows check_8a8a1fd97796_23.basis check_8a8a1fd97796_23.action = .yes :=
  recorded_iff check_8a8a1fd97796_23 e
example : tests check_8a8a1fd97796_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第四条（节选）　县级以上各级人大常委会每年审查和批准本级决算的同时，听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支情况的审计工作报告，根据审议情况，提出审议意见或者作出相关决议，交由本级人民政府研究处理。
所据情况和办理记录
-/
def check_703e67c27460_4 : Rule :=
  ⟨"县级以上各级人大常委会每年审查和批准本级决算的同时，听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支情况的审计工作报告，", .circumstance, "根据审议情况", "提出审议意见或者作出相关决议，交由本级人民政府研究处理"⟩
theorem rule_703e67c27460_4 (e : Evidence) :
    review check_703e67c27460_4 e = .recorded ↔ e.scope check_703e67c27460_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_703e67c27460_4 e = .yes ∧ e.record check_703e67c27460_4.action = .yes ∧
      e.follows check_703e67c27460_4.basis check_703e67c27460_4.action = .yes :=
  recorded_iff check_703e67c27460_4 e
example : tests check_703e67c27460_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第三十四条（节选）　在本省城市规划区外的国有土地范围内取得房地产开发用地的土地使用权，从事房地产开发、交易活动以及实施房地产管理，依照《中华人民共和国城市房地产管理法》执行。
明示办理依据和办理记录
-/
def check_bd49e22160c2_34 : Rule :=
  ⟨"在本省城市规划区外的国有土地范围内取得房地产开发用地的土地使用权，从事房地产开发、交易活动以及实施房地产管理，", .standard, "依照《中华人民共和国城市房地产管理法》", "执行"⟩
theorem rule_bd49e22160c2_34 (e : Evidence) :
    review check_bd49e22160c2_34 e = .recorded ↔ e.scope check_bd49e22160c2_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bd49e22160c2_34 e = .yes ∧ e.record check_bd49e22160c2_34.action = .yes ∧
      e.follows check_bd49e22160c2_34.basis check_bd49e22160c2_34.action = .yes :=
  recorded_iff check_bd49e22160c2_34 e
example : tests check_bd49e22160c2_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第十五条（节选）　易地建设费的收取按照省物价、财政主管部门批准的标准执行。
明示办理依据和办理记录
-/
def check_02d3bc83e797_15 : Rule :=
  ⟨"易地建设费的收取", .standard, "按照省物价、财政主管部门批准的标准", "执行"⟩
theorem rule_02d3bc83e797_15 (e : Evidence) :
    review check_02d3bc83e797_15 e = .recorded ↔ e.scope check_02d3bc83e797_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_02d3bc83e797_15 e = .yes ∧ e.record check_02d3bc83e797_15.action = .yes ∧
      e.follows check_02d3bc83e797_15.basis check_02d3bc83e797_15.action = .yes :=
  recorded_iff check_02d3bc83e797_15 e
example : tests check_02d3bc83e797_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第二十四条（节选）　常务委员会依据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《甘肃省预算审查监督条例》、省人民代表大会常务委员会的有关决定，确定对决算草案和预算执行情况报告的重点审查内容。
明示办理依据和办理记录
-/
def check_e774851a4655_24 : Rule :=
  ⟨"常务委员会", .standard, "依据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《甘肃省预算审查监督条例》、省人民代表大会常务委员会的有关决定", "确定对决算草案和预算执行情况报告的重点审查内容"⟩
theorem rule_e774851a4655_24 (e : Evidence) :
    review check_e774851a4655_24 e = .recorded ↔ e.scope check_e774851a4655_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e774851a4655_24 e = .yes ∧ e.record check_e774851a4655_24.action = .yes ∧
      e.follows check_e774851a4655_24.basis check_e774851a4655_24.action = .yes :=
  recorded_iff check_e774851a4655_24 e
example : tests check_e774851a4655_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第四十一条（节选）　常务委员会按照年度监督工作计划，对法律、法规或者相关法律制度实施情况组织执法检查。
明示办理依据和办理记录
-/
def check_e774851a4655_41 : Rule :=
  ⟨"常务委员会", .standard, "按照年度监督工作计划", "对法律、法规或者相关法律制度实施情况组织执法检查"⟩
theorem rule_e774851a4655_41 (e : Evidence) :
    review check_e774851a4655_41 e = .recorded ↔ e.scope check_e774851a4655_41.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e774851a4655_41 e = .yes ∧ e.record check_e774851a4655_41.action = .yes ∧
      e.follows check_e774851a4655_41.basis check_e774851a4655_41.action = .yes :=
  recorded_iff check_e774851a4655_41 e
example : tests check_e774851a4655_41 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第三条（节选）　居民委员会的选举，依照《甘肃省居民委员会选举办法》执行。
明示办理依据和办理记录
-/
def check_2a0cb65e55dd_3 : Rule :=
  ⟨"居民委员会的选举，", .standard, "依照《甘肃省居民委员会选举办法》", "执行"⟩
theorem rule_2a0cb65e55dd_3 (e : Evidence) :
    review check_2a0cb65e55dd_3 e = .recorded ↔ e.scope check_2a0cb65e55dd_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2a0cb65e55dd_3 e = .yes ∧ e.record check_2a0cb65e55dd_3.action = .yes ∧
      e.follows check_2a0cb65e55dd_3.basis check_2a0cb65e55dd_3.action = .yes :=
  recorded_iff check_2a0cb65e55dd_3 e
example : tests check_2a0cb65e55dd_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第三条（节选）　村民委员会的选举，依照《甘肃省村民委员会选举办法》执行。
明示办理依据和办理记录
-/
def check_1363eea8ec3d_3 : Rule :=
  ⟨"村民委员会的选举，", .standard, "依照《甘肃省村民委员会选举办法》", "执行"⟩
theorem rule_1363eea8ec3d_3 (e : Evidence) :
    review check_1363eea8ec3d_3 e = .recorded ↔ e.scope check_1363eea8ec3d_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1363eea8ec3d_3 e = .yes ∧ e.record check_1363eea8ec3d_3.action = .yes ∧
      e.follows check_1363eea8ec3d_3.basis check_1363eea8ec3d_3.action = .yes :=
  recorded_iff check_1363eea8ec3d_3 e
example : tests check_1363eea8ec3d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第七条（节选）　开发区管理机构作为县级以上人民政府的派出机关，依据法律、法规、规章的授权或者县级以上人民政府的委托，行使权力、承担责任。
授权范围和办理记录
-/
def check_a2f21c192f35_7 : Rule :=
  ⟨"开发区管理机构作为县级以上人民政府的派出机关，", .authorization, "依据法律、法规、规章的授权或者县级以上人民政府的委托", "行使权力、承担责任"⟩
theorem rule_a2f21c192f35_7 (e : Evidence) :
    review check_a2f21c192f35_7 e = .recorded ↔ e.scope check_a2f21c192f35_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a2f21c192f35_7 e = .yes ∧ e.record check_a2f21c192f35_7.action = .yes ∧
      e.follows check_a2f21c192f35_7.basis check_a2f21c192f35_7.action = .yes :=
  recorded_iff check_a2f21c192f35_7 e
example : tests check_a2f21c192f35_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第五十条（节选）　（三）县级人民政府民政部门根据乡镇人民政府、街道办事处提交的审核意见作出审批决定。
所据情况和办理记录
-/
def check_341d47226214_50 : Rule :=
  ⟨"（三）县级人民政府民政部门", .circumstance, "根据乡镇人民政府、街道办事处提交的审核意见", "作出审批决定"⟩
theorem rule_341d47226214_50 (e : Evidence) :
    review check_341d47226214_50 e = .recorded ↔ e.scope check_341d47226214_50.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_341d47226214_50 e = .yes ∧ e.record check_341d47226214_50.action = .yes ∧
      e.follows check_341d47226214_50.basis check_341d47226214_50.action = .yes :=
  recorded_iff check_341d47226214_50 e
example : tests check_341d47226214_50 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第十条（节选）　（四）根据需要对侵犯科技工作者合法权益的问题进行调查，并向有关单位反映。
所据情况和办理记录
-/
def check_084502eb7457_10 : Rule :=
  ⟨"（四）", .circumstance, "根据需要", "对侵犯科技工作者合法权益的问题进行调查，并向有关单位反映"⟩
theorem rule_084502eb7457_10 (e : Evidence) :
    review check_084502eb7457_10 e = .recorded ↔ e.scope check_084502eb7457_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_084502eb7457_10 e = .yes ∧ e.record check_084502eb7457_10.action = .yes ∧
      e.follows check_084502eb7457_10.basis check_084502eb7457_10.action = .yes :=
  recorded_iff check_084502eb7457_10 e
example : tests check_084502eb7457_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第三十条（节选）　民间统计调查、涉外统计调查依照国家有关法律、法规和规定执行。
明示办理依据和办理记录
-/
def check_2072d20e77dd_30 : Rule :=
  ⟨"民间统计调查、涉外统计调查", .standard, "依照国家有关法律、法规和规定", "执行"⟩
theorem rule_2072d20e77dd_30 (e : Evidence) :
    review check_2072d20e77dd_30 e = .recorded ↔ e.scope check_2072d20e77dd_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2072d20e77dd_30 e = .yes ∧ e.record check_2072d20e77dd_30.action = .yes ∧
      e.follows check_2072d20e77dd_30.basis check_2072d20e77dd_30.action = .yes :=
  recorded_iff check_2072d20e77dd_30 e
example : tests check_2072d20e77dd_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第十九条（节选）　县级以上人民政府文化和旅游主管部门根据专家评审意见和公示结果，拟定本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化和旅游主管部门备案。
所据情况和办理记录
-/
def check_3ff8b573fae6_19 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", .circumstance, "根据专家评审意见和公示结果", "拟定本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化和旅游主管部门备案"⟩
theorem rule_3ff8b573fae6_19 (e : Evidence) :
    review check_3ff8b573fae6_19 e = .recorded ↔ e.scope check_3ff8b573fae6_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3ff8b573fae6_19 e = .yes ∧ e.record check_3ff8b573fae6_19.action = .yes ∧
      e.follows check_3ff8b573fae6_19.basis check_3ff8b573fae6_19.action = .yes :=
  recorded_iff check_3ff8b573fae6_19 e
example : tests check_3ff8b573fae6_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第十五条（节选）　省人民政府自然资源主管部门依据国土空间规划，统筹黄河流域新增建设用地总量控制和计划安排，稳定生态保护空间，优化农业空间，合理控制城镇发展空间。
明示办理依据和办理记录
-/
def check_480693c61ae8_15 : Rule :=
  ⟨"省人民政府自然资源主管部门", .standard, "依据国土空间规划", "统筹黄河流域新增建设用地总量控制和计划安排，稳定生态保护空间，优化农业空间，合理控制城镇发展空间"⟩
theorem rule_480693c61ae8_15 (e : Evidence) :
    review check_480693c61ae8_15 e = .recorded ↔ e.scope check_480693c61ae8_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_480693c61ae8_15 e = .yes ∧ e.record check_480693c61ae8_15.action = .yes ∧
      e.follows check_480693c61ae8_15.basis check_480693c61ae8_15.action = .yes :=
  recorded_iff check_480693c61ae8_15 e
example : tests check_480693c61ae8_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
