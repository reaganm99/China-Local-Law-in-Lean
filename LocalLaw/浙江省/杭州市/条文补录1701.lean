import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第三十五条（节选）　区、县（市）城乡建设主管部门应当加强对农村住房建设的监督指导和抽查监管。
加强工作
-/
def check_b5495c42a799_35 : Rule := ⟨"区、县（市）城乡建设主管部门", .strengthen, "对农村住房建设的监督指导和抽查监管"⟩
theorem rule_b5495c42a799_35 (e : Evidence) :
    review check_b5495c42a799_35 e = .missing ↔ gap check_b5495c42a799_35 e :=
  gap_iff check_b5495c42a799_35 e
example : tests check_b5495c42a799_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对健康促进工作的领导，
加强工作
-/
def check_f7979d994ea1_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对健康促进工作的领导"⟩
theorem rule_f7979d994ea1_4 (e : Evidence) :
    review check_f7979d994ea1_4 e = .missing ↔ gap check_f7979d994ea1_4 e :=
  gap_iff check_f7979d994ea1_4 e
example : tests check_f7979d994ea1_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第二十二条（节选）　社区居民委员会、村民委员会应当加强对本社区、本村公共体育设施的管理；
加强工作
-/
def check_30e8f663053d_22 : Rule := ⟨"社区居民委员会、村民委员会", .strengthen, "对本社区、本村公共体育设施的管理"⟩
theorem rule_30e8f663053d_22 (e : Evidence) :
    review check_30e8f663053d_22 e = .missing ↔ gap check_30e8f663053d_22 e :=
  gap_iff check_30e8f663053d_22 e
example : tests check_30e8f663053d_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对控制吸烟工作的领导，
加强工作
-/
def check_7fbaf7880c02_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对控制吸烟工作的领导"⟩
theorem rule_7fbaf7880c02_4 (e : Evidence) :
    review check_7fbaf7880c02_4 e = .missing ↔ gap check_7fbaf7880c02_4 e :=
  gap_iff check_7fbaf7880c02_4 e
example : tests check_7fbaf7880c02_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第四条（节选）　市、县（市）人民政府应当加强土地管理工作，
加强工作
-/
def check_05bb26118c4f_4 : Rule := ⟨"市、县（市）人民政府", .strengthen, "土地管理工作"⟩
theorem rule_05bb26118c4f_4 (e : Evidence) :
    review check_05bb26118c4f_4 e = .missing ↔ gap check_05bb26118c4f_4 e :=
  gap_iff check_05bb26118c4f_4 e
example : tests check_05bb26118c4f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第二十八条（节选）　市和区、县（市）人民政府应当加强环境综合治理，
加强工作
-/
def check_b7fbb9fe4361_28 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "环境综合治理"⟩
theorem rule_b7fbb9fe4361_28 (e : Evidence) :
    review check_b7fbb9fe4361_28 e = .missing ↔ gap check_b7fbb9fe4361_28 e :=
  gap_iff check_b7fbb9fe4361_28 e
example : tests check_b7fbb9fe4361_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对城市地下管线建设管理工作的领导，
加强工作
-/
def check_1173fc86e5ae_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对城市地下管线建设管理工作的领导"⟩
theorem rule_1173fc86e5ae_4 (e : Evidence) :
    review check_1173fc86e5ae_4 e = .missing ↔ gap check_1173fc86e5ae_4 e :=
  gap_iff check_1173fc86e5ae_4 e
example : tests check_1173fc86e5ae_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第三十二条（节选）　财政、审计等有关行政主管部门应当加强对城市绿化建设、养护投入的财政性资金及绿化费用征收、使用的监督管理。
加强工作
-/
def check_1b4dd39acc1e_32 : Rule := ⟨"财政、审计等有关行政主管部门", .strengthen, "对城市绿化建设、养护投入的财政性资金及绿化费用征收、使用的监督管理"⟩
theorem rule_1b4dd39acc1e_32 (e : Evidence) :
    review check_1b4dd39acc1e_32 e = .missing ↔ gap check_1b4dd39acc1e_32 e :=
  gap_iff check_1b4dd39acc1e_32 e
example : tests check_1b4dd39acc1e_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第四十七条（节选）　公安、卫生、安监、食品药品监管等主管部门应当加强对学前教育机构安全、卫生等工作的监督和指导。
加强工作
-/
def check_6414920be96c_47 : Rule := ⟨"公安、卫生、安监、食品药品监管等主管部门", .strengthen, "对学前教育机构安全、卫生等工作的监督和指导"⟩
theorem rule_6414920be96c_47 (e : Evidence) :
    review check_6414920be96c_47 e = .missing ↔ gap check_6414920be96c_47 e :=
  gap_iff check_6414920be96c_47 e
example : tests check_6414920be96c_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第五条（节选）　市、区、县（市）人民政府应当加强对安全生产工作的领导，
加强工作
-/
def check_818fff0eb814_5 : Rule := ⟨"市、区、县（市）人民政府", .strengthen, "对安全生产工作的领导"⟩
theorem rule_818fff0eb814_5 (e : Evidence) :
    review check_818fff0eb814_5 e = .missing ↔ gap check_818fff0eb814_5 e :=
  gap_iff check_818fff0eb814_5 e
example : tests check_818fff0eb814_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第二十五条（节选）　保护管理机构应当加强对古城墙的日常巡查工作，
加强工作
-/
def check_310a62bb0129_25 : Rule := ⟨"保护管理机构", .strengthen, "对古城墙的日常巡查工作"⟩
theorem rule_310a62bb0129_25 (e : Evidence) :
    review check_310a62bb0129_25 e = .missing ↔ gap check_310a62bb0129_25 e :=
  gap_iff check_310a62bb0129_25 e
example : tests check_310a62bb0129_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第十五条（节选）　民政部门应当加强对社区慈善工作的支持、指导和服务。
加强工作
-/
def check_c8125479719f_15 : Rule := ⟨"民政部门", .strengthen, "对社区慈善工作的支持、指导和服务"⟩
theorem rule_c8125479719f_15 (e : Evidence) :
    review check_c8125479719f_15 e = .missing ↔ gap check_c8125479719f_15 e :=
  gap_iff check_c8125479719f_15 e
example : tests check_c8125479719f_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第十八条（节选）　市和区、县（市）人民政府及其有关部门应当加强慈善文化建设，
加强工作
-/
def check_c8125479719f_18 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", .strengthen, "慈善文化建设"⟩
theorem rule_c8125479719f_18 (e : Evidence) :
    review check_c8125479719f_18 e = .missing ↔ gap check_c8125479719f_18 e :=
  gap_iff check_c8125479719f_18 e
example : tests check_c8125479719f_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第四十五条（节选）　市和区、县（市）人民政府及其有关部门应当加强数字贸易法律、法规、规章以及技术、知识、发展成效等方面的宣传、教育，
加强工作
-/
def check_eb661f87f076_45 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", .strengthen, "数字贸易法律、法规、规章以及技术、知识、发展成效等方面的宣传、教育"⟩
theorem rule_eb661f87f076_45 (e : Evidence) :
    review check_eb661f87f076_45 e = .missing ↔ gap check_eb661f87f076_45 e :=
  gap_iff check_eb661f87f076_45 e
example : tests check_eb661f87f076_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对旅游工作的领导，
加强工作
-/
def check_03816d55ea45_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对旅游工作的领导"⟩
theorem rule_03816d55ea45_4 (e : Evidence) :
    review check_03816d55ea45_4 e = .missing ↔ gap check_03816d55ea45_4 e :=
  gap_iff check_03816d55ea45_4 e
example : tests check_03816d55ea45_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第四十四条（节选）　市和区、县（市）人民政府应当加强信息技术专业人才的培养。
加强工作
-/
def check_f7d7a0ce10e0_44 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "信息技术专业人才的培养"⟩
theorem rule_f7d7a0ce10e0_44 (e : Evidence) :
    review check_f7d7a0ce10e0_44 e = .missing ↔ gap check_f7d7a0ce10e0_44 e :=
  gap_iff check_f7d7a0ce10e0_44 e
example : tests check_f7d7a0ce10e0_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第二十三条（节选）　建设工程质量监督机构应当加强现场建筑节能材料、设备以及重要部位的监督检查，
加强工作
-/
def check_847d4b1e5572_23 : Rule := ⟨"建设工程质量监督机构", .strengthen, "现场建筑节能材料、设备以及重要部位的监督检查"⟩
theorem rule_847d4b1e5572_23 (e : Evidence) :
    review check_847d4b1e5572_23 e = .missing ↔ gap check_847d4b1e5572_23 e :=
  gap_iff check_847d4b1e5572_23 e
example : tests check_847d4b1e5572_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第五条（节选）　市和区、县（市）人民政府应当加强对河湖保护治理工作的组织领导，
加强工作
-/
def check_71edcb100373_5 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对河湖保护治理工作的组织领导"⟩
theorem rule_71edcb100373_5 (e : Evidence) :
    review check_71edcb100373_5 e = .missing ↔ gap check_71edcb100373_5 e :=
  gap_iff check_71edcb100373_5 e
example : tests check_71edcb100373_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第十二条（节选）　市和区、县（市）人民政府应当加强河湖保护，
加强工作
-/
def check_71edcb100373_12 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "河湖保护"⟩
theorem rule_71edcb100373_12 (e : Evidence) :
    review check_71edcb100373_12 e = .missing ↔ gap check_71edcb100373_12 e :=
  gap_iff check_71edcb100373_12 e
example : tests check_71edcb100373_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第三十条（节选）　城市河道管理部门应当加强对城市河道养护工作的监督管理。
加强工作
-/
def check_71edcb100373_30 : Rule := ⟨"城市河道管理部门", .strengthen, "对城市河道养护工作的监督管理"⟩
theorem rule_71edcb100373_30 (e : Evidence) :
    review check_71edcb100373_30 e = .missing ↔ gap check_71edcb100373_30 e :=
  gap_iff check_71edcb100373_30 e
example : tests check_71edcb100373_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第三十五条（节选）　区、县（市）人民政府应当加强对严格管控类耕地的用途管理，
加强工作
-/
def check_f0b4232fc984_35 : Rule := ⟨"区、县（市）人民政府", .strengthen, "对严格管控类耕地的用途管理"⟩
theorem rule_f0b4232fc984_35 (e : Evidence) :
    review check_f0b4232fc984_35 e = .missing ↔ gap check_f0b4232fc984_35 e :=
  gap_iff check_f0b4232fc984_35 e
example : tests check_f0b4232fc984_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第四十二条（节选）　市和区、县（市）人民政府应当组织开展生物多样性本底调查，
组织开展活动
-/
def check_f0b4232fc984_42 : Rule := ⟨"市和区、县（市）人民政府", .organizeConduct, "生物多样性本底调查"⟩
theorem rule_f0b4232fc984_42 (e : Evidence) :
    review check_f0b4232fc984_42 e = .missing ↔ gap check_f0b4232fc984_42 e :=
  gap_iff check_f0b4232fc984_42 e
example : tests check_f0b4232fc984_42 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第五十八条（节选）　市和区、县（市）人民政府应当加强对生态旅游景区原生生态系统、自然景观和文物古迹的保护。
加强工作
-/
def check_f0b4232fc984_58 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对生态旅游景区原生生态系统、自然景观和文物古迹的保护"⟩
theorem rule_f0b4232fc984_58 (e : Evidence) :
    review check_f0b4232fc984_58 e = .missing ↔ gap check_f0b4232fc984_58 e :=
  gap_iff check_f0b4232fc984_58 e
example : tests check_f0b4232fc984_58 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第六十一条（节选）　市和区、县（市）人民政府应当组织开展生态文化资源调查，
组织开展活动
-/
def check_f0b4232fc984_61 : Rule := ⟨"市和区、县（市）人民政府", .organizeConduct, "生态文化资源调查"⟩
theorem rule_f0b4232fc984_61 (e : Evidence) :
    review check_f0b4232fc984_61 e = .missing ↔ gap check_f0b4232fc984_61 e :=
  gap_iff check_f0b4232fc984_61 e
example : tests check_f0b4232fc984_61 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第六十二条（节选）　市和区、县（市）人民政府及其相关部门应当开展生态文明宣传，
开展活动
-/
def check_f0b4232fc984_62 : Rule := ⟨"市和区、县（市）人民政府及其相关部门", .conduct, "生态文明宣传"⟩
theorem rule_f0b4232fc984_62 (e : Evidence) :
    review check_f0b4232fc984_62 e = .missing ↔ gap check_f0b4232fc984_62 e :=
  gap_iff check_f0b4232fc984_62 e
example : tests check_f0b4232fc984_62 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第四十四条（节选）　司法行政部门、调解行业协会应当加强调解工作品牌建设，
加强工作
-/
def check_903ecd00d8eb_44 : Rule := ⟨"司法行政部门、调解行业协会", .strengthen, "调解工作品牌建设"⟩
theorem rule_903ecd00d8eb_44 (e : Evidence) :
    review check_903ecd00d8eb_44 e = .missing ↔ gap check_903ecd00d8eb_44 e :=
  gap_iff check_903ecd00d8eb_44 e
example : tests check_903ecd00d8eb_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第四条（节选）　市和区、县（市）人民政府应当加强对知识产权保护和促进工作的领导，
加强工作
-/
def check_4b9eec68d12d_4 : Rule := ⟨"市和区、县（市）人民政府", .strengthen, "对知识产权保护和促进工作的领导"⟩
theorem rule_4b9eec68d12d_4 (e : Evidence) :
    review check_4b9eec68d12d_4 e = .missing ↔ gap check_4b9eec68d12d_4 e :=
  gap_iff check_4b9eec68d12d_4 e
example : tests check_4b9eec68d12d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第九条（节选）　科学技术协会应当组织开展群众性、社会性、经常性的科普活动，
组织开展活动
-/
def check_beb278225c00_9 : Rule := ⟨"科学技术协会", .organizeConduct, "群众性、社会性、经常性的科普活动"⟩
theorem rule_beb278225c00_9 (e : Evidence) :
    review check_beb278225c00_9 e = .missing ↔ gap check_beb278225c00_9 e :=
  gap_iff check_beb278225c00_9 e
example : tests check_beb278225c00_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第二十五条（节选）　影视生产、发行和放映机构应当加强科普影视作品的制作、发行和放映；
加强工作
-/
def check_beb278225c00_25 : Rule := ⟨"影视生产、发行和放映机构", .strengthen, "科普影视作品的制作、发行和放映"⟩
theorem rule_beb278225c00_25 (e : Evidence) :
    review check_beb278225c00_25 e = .missing ↔ gap check_beb278225c00_25 e :=
  gap_iff check_beb278225c00_25 e
example : tests check_beb278225c00_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第三十一条（节选）　市人民政府、余杭区人民政府和良渚古城遗址保护管理机构应当组织开展良渚文化主题宣传活动，
组织开展活动
-/
def check_89cebb83f849_31 : Rule := ⟨"市人民政府、余杭区人民政府和良渚古城遗址保护管理机构", .organizeConduct, "良渚文化主题宣传活动"⟩
theorem rule_89cebb83f849_31 (e : Evidence) :
    review check_89cebb83f849_31 e = .missing ↔ gap check_89cebb83f849_31 e :=
  gap_iff check_89cebb83f849_31 e
example : tests check_89cebb83f849_31 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第十七条（节选）　市和区、县（市）人大常委会应当加强对街道居民议事工作的指导。
加强工作
-/
def check_5cd558f4c739_17 : Rule := ⟨"市和区、县（市）人大常委会", .strengthen, "对街道居民议事工作的指导"⟩
theorem rule_5cd558f4c739_17 (e : Evidence) :
    review check_5cd558f4c739_17 e = .missing ↔ gap check_5cd558f4c739_17 e :=
  gap_iff check_5cd558f4c739_17 e
example : tests check_5cd558f4c739_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第十条（节选）　市人民政府和西湖区人民政府、杭州西湖风景名胜区管委会及其有关部门应当加强对西湖龙井茶文化的宣传和教育，
加强工作
-/
def check_102a912afffd_10 : Rule := ⟨"市人民政府和西湖区人民政府、杭州西湖风景名胜区管委会及其有关部门", .strengthen, "对西湖龙井茶文化的宣传和教育"⟩
theorem rule_102a912afffd_10 (e : Evidence) :
    review check_102a912afffd_10 e = .missing ↔ gap check_102a912afffd_10 e :=
  gap_iff check_102a912afffd_10 e
example : tests check_102a912afffd_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第十三条（节选）　市人民政府应当加强对钱塘江防洪、防潮涌工作的统一领导，
加强工作
-/
def check_151e28daca59_13 : Rule := ⟨"市人民政府", .strengthen, "对钱塘江防洪、防潮涌工作的统一领导"⟩
theorem rule_151e28daca59_13 (e : Evidence) :
    review check_151e28daca59_13 e = .missing ↔ gap check_151e28daca59_13 e :=
  gap_iff check_151e28daca59_13 e
example : tests check_151e28daca59_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
