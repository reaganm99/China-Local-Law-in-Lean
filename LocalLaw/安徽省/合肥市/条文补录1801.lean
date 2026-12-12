import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第十条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_85032ca7f8cb_10 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_85032ca7f8cb_10 (e : Evidence) :
    review check_85032ca7f8cb_10 e = .missing ↔ gap check_85032ca7f8cb_10 e :=
  gap_iff check_85032ca7f8cb_10 e
example : tests check_85032ca7f8cb_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第四条（节选）　有关部门、司法机关、法律法规授权的具有管理公共事务职能的组织应当按照各自职责，做好优化营商环境工作。
依明示要求办理
-/
def check_b99e924cb398_4 : Rule := ⟨"有关部门、司法机关、法律法规授权的具有管理公共事务职能的组织", .instruction, "按照各自职责", "做好优化营商环境工作"⟩
theorem rule_b99e924cb398_4 (e : Evidence) :
    review check_b99e924cb398_4 e = .missing ↔ gap check_b99e924cb398_4 e :=
  gap_iff check_b99e924cb398_4 e
example : tests check_b99e924cb398_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第三十四条（节选）　市、县（市）区人民政府及其有关部门应当根据经济社会发展和市场主体需求，建立开放、精准、有效的人才引进、培养、评价、激励机制，
根据实际情况办理
-/
def check_b99e924cb398_34 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .circumstance, "根据经济社会发展和市场主体需求", "建立开放、精准、有效的人才引进、培养、评价、激励机制"⟩
theorem rule_b99e924cb398_34 (e : Evidence) :
    review check_b99e924cb398_34 e = .missing ↔ gap check_b99e924cb398_34 e :=
  gap_iff check_b99e924cb398_34 e
example : tests check_b99e924cb398_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第五十八条（节选）　市、县（市）区人民政府及其有关部门应当根据经济社会发展以及法律和行政法规制定、修改、废止情况，及时开展涉及市场主体生产经营活动的政府规章、行政规范性文件和其他措施的评估和专项清理工作。
根据实际情况办理
-/
def check_b99e924cb398_58 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .circumstance, "根据经济社会发展以及法律和行政法规制定、修改、废止情况", "及时开展涉及市场主体生产经营活动的政府规章、行政规范性文件和其他措施的评估和专项清理工作"⟩
theorem rule_b99e924cb398_58 (e : Evidence) :
    review check_b99e924cb398_58 e = .missing ↔ gap check_b99e924cb398_58 e :=
  gap_iff check_b99e924cb398_58 e
example : tests check_b99e924cb398_58 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第十二条（节选）　市、县（市）区人民政府应当按照优化布局、集中塑造、彰显特色、四季均衡的原则，建设公园绿地。
依明示要求办理
-/
def check_d615cb1ded8d_12 : Rule := ⟨"市、县（市）区人民政府", .instruction, "按照优化布局、集中塑造、彰显特色、四季均衡的原则", "建设公园绿地"⟩
theorem rule_d615cb1ded8d_12 (e : Evidence) :
    review check_d615cb1ded8d_12 e = .missing ↔ gap check_d615cb1ded8d_12 e :=
  gap_iff check_d615cb1ded8d_12 e
example : tests check_d615cb1ded8d_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第十三条（节选）　绿道建设应当按照生态优先、注重节约的要求，科学有序推进、逐步建设成网，
依明示要求办理
-/
def check_d615cb1ded8d_13 : Rule := ⟨"绿道建设", .instruction, "按照生态优先、注重节约的要求", "科学有序推进、逐步建设成网"⟩
theorem rule_d615cb1ded8d_13 (e : Evidence) :
    review check_d615cb1ded8d_13 e = .missing ↔ gap check_d615cb1ded8d_13 e :=
  gap_iff check_d615cb1ded8d_13 e
example : tests check_d615cb1ded8d_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第十七条（节选）　在噪声敏感建筑物集中区域施工作业，建设单位应当按照国家规定，设置噪声自动监测系统，
依明示要求办理
-/
def check_c18dfeedc321_17 : Rule := ⟨"在噪声敏感建筑物集中区域施工作业，建设单位", .instruction, "按照国家规定", "设置噪声自动监测系统"⟩
theorem rule_c18dfeedc321_17 (e : Evidence) :
    review check_c18dfeedc321_17 e = .missing ↔ gap check_c18dfeedc321_17 e :=
  gap_iff check_c18dfeedc321_17 e
example : tests check_c18dfeedc321_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第三十六条（节选）　市、县（市）区城乡建设行政主管部门应当按照统一的标准和规范，开展地下管线普查；
依明示要求办理
-/
def check_7e4dea7042cf_36 : Rule := ⟨"市、县（市）区城乡建设行政主管部门", .instruction, "按照统一的标准和规范", "开展地下管线普查"⟩
theorem rule_7e4dea7042cf_36 (e : Evidence) :
    review check_7e4dea7042cf_36 e = .missing ↔ gap check_7e4dea7042cf_36 e :=
  gap_iff check_7e4dea7042cf_36 e
example : tests check_7e4dea7042cf_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第八条（节选）　城市新区、各类园区、成片开发区域的新建道路应当根据功能需求和地下综合管廊专项规划，同步建设以干线、支线管廊为主的地下综合管廊。
依明示要求办理
-/
def check_b6de4ce093af_8 : Rule := ⟨"城市新区、各类园区、成片开发区域的新建道路", .instruction, "根据功能需求和地下综合管廊专项规划", "同步建设以干线、支线管廊为主的地下综合管廊"⟩
theorem rule_b6de4ce093af_8 (e : Evidence) :
    review check_b6de4ce093af_8 e = .missing ↔ gap check_b6de4ce093af_8 e :=
  gap_iff check_b6de4ce093af_8 e
example : tests check_b6de4ce093af_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第四条（节选）　市、县（市）人民政府应当依据国民经济和社会发展规划，遵循适度超前的原则，
依明示要求办理
-/
def check_26073ceee461_4 : Rule := ⟨"市、县（市）人民政府", .instruction, "依据国民经济和社会发展规划", "遵循适度超前的原则"⟩
theorem rule_26073ceee461_4 (e : Evidence) :
    review check_26073ceee461_4 e = .missing ↔ gap check_26073ceee461_4 e :=
  gap_iff check_26073ceee461_4 e
example : tests check_26073ceee461_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第七条（节选）　市、县（市）人民政府应当按照优先保障生活用水、统筹兼顾工业用水和其他建设用水的原则，编制城市供水水源开发利用规划，
依明示要求办理
-/
def check_26073ceee461_7 : Rule := ⟨"市、县（市）人民政府", .instruction, "按照优先保障生活用水、统筹兼顾工业用水和其他建设用水的原则", "编制城市供水水源开发利用规划"⟩
theorem rule_26073ceee461_7 (e : Evidence) :
    review check_26073ceee461_7 e = .missing ↔ gap check_26073ceee461_7 e :=
  gap_iff check_26073ceee461_7 e
example : tests check_26073ceee461_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第七条（节选）　城市管理委员会应当根据城市综合管理目标，制定具体考核方式、方法，
根据实际情况办理
-/
def check_c30e87c6a164_7 : Rule := ⟨"城市管理委员会", .circumstance, "根据城市综合管理目标", "制定具体考核方式、方法"⟩
theorem rule_c30e87c6a164_7 (e : Evidence) :
    review check_c30e87c6a164_7 e = .missing ↔ gap check_c30e87c6a164_7 e :=
  gap_iff check_c30e87c6a164_7 e
example : tests check_c30e87c6a164_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第九条（节选）　市节约用水办公室应当根据行业用水定额标准，制定计划用水户的年度用水计划；
依明示要求办理
-/
def check_218386b4a27e_9 : Rule := ⟨"市节约用水办公室", .instruction, "根据行业用水定额标准", "制定计划用水户的年度用水计划"⟩
theorem rule_218386b4a27e_9 (e : Evidence) :
    review check_218386b4a27e_9 e = .missing ↔ gap check_218386b4a27e_9 e :=
  gap_iff check_218386b4a27e_9 e
example : tests check_218386b4a27e_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第十一条（节选）　新建、改建、扩建城市桥涵时，应当按照有关设计规范，同步设置限载、限高、限宽等警示标志、交通通航标志，
依明示要求办理
-/
def check_bf2c6b460b4e_11 : Rule := ⟨"新建、改建、扩建城市桥涵时，", .instruction, "按照有关设计规范", "同步设置限载、限高、限宽等警示标志、交通通航标志"⟩
theorem rule_bf2c6b460b4e_11 (e : Evidence) :
    review check_bf2c6b460b4e_11 e = .missing ↔ gap check_bf2c6b460b4e_11 e :=
  gap_iff check_bf2c6b460b4e_11 e
example : tests check_bf2c6b460b4e_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第七条（节选）　市、县（市）区人民政府，开发区管理机构应当按照削减和控制本行政区域重点水污染物排放总量的规定，实施重点水污染物总量控制制度。
依明示要求办理
-/
def check_9dc5c5065217_7 : Rule := ⟨"市、县（市）区人民政府，开发区管理机构", .instruction, "按照削减和控制本行政区域重点水污染物排放总量的规定", "实施重点水污染物总量控制制度"⟩
theorem rule_9dc5c5065217_7 (e : Evidence) :
    review check_9dc5c5065217_7 e = .missing ↔ gap check_9dc5c5065217_7 e :=
  gap_iff check_9dc5c5065217_7 e
example : tests check_9dc5c5065217_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第十六条（节选）　市、县（市）区人民政府应当根据上级人民政府制定的水量分配方案，建立本行政区域的用水总量控制指标体系。
依明示要求办理
-/
def check_9dc5c5065217_16 : Rule := ⟨"市、县（市）区人民政府", .instruction, "根据上级人民政府制定的水量分配方案", "建立本行政区域的用水总量控制指标体系"⟩
theorem rule_9dc5c5065217_16 (e : Evidence) :
    review check_9dc5c5065217_16 e = .missing ↔ gap check_9dc5c5065217_16 e :=
  gap_iff check_9dc5c5065217_16 e
example : tests check_9dc5c5065217_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第十四条（节选）　市、县（市）水行政主管部门应当根据流域规划和水中长期供求规划，编制水量分配方案和旱情紧急情况下的水量调度预案，
依明示要求办理
-/
def check_c6737056e579_14 : Rule := ⟨"市、县（市）水行政主管部门", .instruction, "根据流域规划和水中长期供求规划", "编制水量分配方案和旱情紧急情况下的水量调度预案"⟩
theorem rule_c6737056e579_14 (e : Evidence) :
    review check_c6737056e579_14 e = .missing ↔ gap check_c6737056e579_14 e :=
  gap_iff check_c6737056e579_14 e
example : tests check_c6737056e579_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第三十六条（节选）　市、县（市）区人民政府应当依据国家规定建立饮用水水源保护区制度，保障饮用水安全。
依明示要求办理
-/
def check_c6737056e579_36 : Rule := ⟨"市、县（市）区人民政府", .instruction, "依据国家规定建立饮用水水源保护区制度", "保障饮用水安全"⟩
theorem rule_c6737056e579_36 (e : Evidence) :
    review check_c6737056e579_36 e = .missing ↔ gap check_c6737056e579_36 e :=
  gap_iff check_c6737056e579_36 e
example : tests check_c6737056e579_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第五十条（节选）　市、县（市）区人民政府应当根据灭火救援的紧急需要，及时组织人员，
根据实际情况办理
-/
def check_d236f17a97c9_50 : Rule := ⟨"市、县（市）区人民政府", .circumstance, "根据灭火救援的紧急需要", "及时组织人员"⟩
theorem rule_d236f17a97c9_50 (e : Evidence) :
    review check_d236f17a97c9_50 e = .missing ↔ gap check_d236f17a97c9_50 e :=
  gap_iff check_d236f17a97c9_50 e
example : tests check_d236f17a97c9_50 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第十八条（节选）　发展改革、规划、城乡建设、交通等有关部门应当依照抗震设防要求和工程建设强制性标准，加强对抗震设计、施工、监理和竣工验收的监督管理。
依明示要求办理
-/
def check_4c977261ece8_18 : Rule := ⟨"发展改革、规划、城乡建设、交通等有关部门", .instruction, "依照抗震设防要求和工程建设强制性标准", "加强对抗震设计、施工、监理和竣工验收的监督管理"⟩
theorem rule_4c977261ece8_18 (e : Evidence) :
    review check_4c977261ece8_18 e = .missing ↔ gap check_4c977261ece8_18 e :=
  gap_iff check_4c977261ece8_18 e
example : tests check_4c977261ece8_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第十二条（节选）　公安机关交通管理部门应当根据交通流量、安全状况，组织有关部门对具备条件的道路路口设置右转危险区域，
根据实际情况办理
-/
def check_a761f4bb454d_12 : Rule := ⟨"公安机关交通管理部门", .circumstance, "根据交通流量、安全状况", "组织有关部门对具备条件的道路路口设置右转危险区域"⟩
theorem rule_a761f4bb454d_12 (e : Evidence) :
    review check_a761f4bb454d_12 e = .missing ↔ gap check_a761f4bb454d_12 e :=
  gap_iff check_a761f4bb454d_12 e
example : tests check_a761f4bb454d_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第五条（节选）　城乡建设、自然资源和规划、卫生健康、交通运输、公安、农业农村、林业和园林、城市管理、市场监督管理、应急管理等部门，应当按照各自职责，做好饮用水水源环境保护有关工作。
依明示要求办理
-/
def check_a377b3df02c0_5 : Rule := ⟨"城乡建设、自然资源和规划、卫生健康、交通运输、公安、农业农村、林业和园林、城市管理、市场监督管理、应急管理等部门，", .instruction, "按照各自职责", "做好饮用水水源环境保护有关工作"⟩
theorem rule_a377b3df02c0_5 (e : Evidence) :
    review check_a377b3df02c0_5 e = .missing ↔ gap check_a377b3df02c0_5 e :=
  gap_iff check_a377b3df02c0_5 e
example : tests check_a377b3df02c0_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
