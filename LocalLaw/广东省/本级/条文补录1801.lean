import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第九条（节选）　省人民政府及其有关部门，自贸试验区片区所在市人民政府及其有关部门应当按照各自职责，支持省自贸试验区工作办公室和自贸试验区片区管理机构的各项工作，
依明示要求办理
-/
def check_15853e7aa7af_9 : Rule := ⟨"省人民政府及其有关部门，自贸试验区片区所在市人民政府及其有关部门", .instruction, "按照各自职责", "支持省自贸试验区工作办公室和自贸试验区片区管理机构的各项工作"⟩
theorem rule_15853e7aa7af_9 (e : Evidence) :
    review check_15853e7aa7af_9 e = .missing ↔ gap check_15853e7aa7af_9 e :=
  gap_iff check_15853e7aa7af_9 e
example : tests check_15853e7aa7af_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第十八条（节选）　发生河流重要控制断面流量小于最小下泄流量、水库运行故障以及重大水污染事故等情况的，流域管理机构、相关地方人民政府及其水行政主管部门和水库等工程管理单位，应当按照规定的权限和职责，及时采取压减取水量直至关闭取水口、实施水库应急泄流方案、加强水文监测等措施。
依明示要求办理
-/
def check_7ddfa9096da2_18 : Rule := ⟨"发生河流重要控制断面流量小于最小下泄流量、水库运行故障以及重大水污染事故等情况的，流域管理机构、相关地方人民政府及其水行政主管部门和水库等工程管理单位，", .instruction, "按照规定的权限和职责", "及时采取压减取水量直至关闭取水口、实施水库应急泄流方案、加强水文监测等措施"⟩
theorem rule_7ddfa9096da2_18 (e : Evidence) :
    review check_7ddfa9096da2_18 e = .missing ↔ gap check_7ddfa9096da2_18 e :=
  gap_iff check_7ddfa9096da2_18 e
example : tests check_7ddfa9096da2_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第三十三条（节选）　县级人民政府、乡镇人民政府应当按照农村公路绿化规划，组织实施农村公路绿化工作。
依明示要求办理
-/
def check_03304b9e1c24_33 : Rule := ⟨"县级人民政府、乡镇人民政府", .instruction, "按照农村公路绿化规划", "组织实施农村公路绿化工作"⟩
theorem rule_03304b9e1c24_33 (e : Evidence) :
    review check_03304b9e1c24_33 e = .missing ↔ gap check_03304b9e1c24_33 e :=
  gap_iff check_03304b9e1c24_33 e
example : tests check_03304b9e1c24_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第九条（节选）　受赠人应当按照国家和省的有关规定，建立健全财务会计、资产使用等各项管理制度，
依明示要求办理
-/
def check_6653551a691d_9 : Rule := ⟨"受赠人", .instruction, "按照国家和省的有关规定", "建立健全财务会计、资产使用等各项管理制度"⟩
theorem rule_6653551a691d_9 (e : Evidence) :
    review check_6653551a691d_9 e = .missing ↔ gap check_6653551a691d_9 e :=
  gap_iff check_6653551a691d_9 e
example : tests check_6653551a691d_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第四十二条（节选）　地级以上市、县级人民政府应当按照地域统筹、设施共享的原则，建立生活垃圾处理生态补偿机制，
依明示要求办理
-/
def check_f58a6e422c0b_42 : Rule := ⟨"地级以上市、县级人民政府", .instruction, "按照地域统筹、设施共享的原则", "建立生活垃圾处理生态补偿机制"⟩
theorem rule_f58a6e422c0b_42 (e : Evidence) :
    review check_f58a6e422c0b_42 e = .missing ↔ gap check_f58a6e422c0b_42 e :=
  gap_iff check_f58a6e422c0b_42 e
example : tests check_f58a6e422c0b_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第四十四条（节选）　省人民政府住房城乡建设主管部门、地级以上市人民政府环境卫生主管部门应当根据国家技术标准，制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范。
依明示要求办理
-/
def check_f58a6e422c0b_44 : Rule := ⟨"省人民政府住房城乡建设主管部门、地级以上市人民政府环境卫生主管部门", .instruction, "根据国家技术标准", "制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范"⟩
theorem rule_f58a6e422c0b_44 (e : Evidence) :
    review check_f58a6e422c0b_44 e = .missing ↔ gap check_f58a6e422c0b_44 e :=
  gap_iff check_f58a6e422c0b_44 e
example : tests check_f58a6e422c0b_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第四十九条（节选）　县级以上人民政府应当结合实际情况，改善环境卫生工作人员工作条件，
结合特定情况办理
-/
def check_f58a6e422c0b_49 : Rule := ⟨"县级以上人民政府", .consider, "结合实际情况", "改善环境卫生工作人员工作条件"⟩
theorem rule_f58a6e422c0b_49 (e : Evidence) :
    review check_f58a6e422c0b_49 e = .missing ↔ gap check_f58a6e422c0b_49 e :=
  gap_iff check_f58a6e422c0b_49 e
example : tests check_f58a6e422c0b_49 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第五条（节选）　省、市、县人民政府城乡规划主管部门负责本行政区域内城乡规划管理工作，其他有关部门应当按照各自职责，做好城乡规划管理的相关工作。
依明示要求办理
-/
def check_af315c3996bd_5 : Rule := ⟨"省、市、县人民政府城乡规划主管部门负责本行政区域内城乡规划管理工作，其他有关部门", .instruction, "按照各自职责", "做好城乡规划管理的相关工作"⟩
theorem rule_af315c3996bd_5 (e : Evidence) :
    review check_af315c3996bd_5 e = .missing ↔ gap check_af315c3996bd_5 e :=
  gap_iff check_af315c3996bd_5 e
example : tests check_af315c3996bd_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第二十三条（节选）　编制近期建设规划和年度实施计划，应当依据总体规划的要求，提出规划年限内的建设用地安排，
依明示要求办理
-/
def check_af315c3996bd_23 : Rule := ⟨"编制近期建设规划和年度实施计划，", .instruction, "依据总体规划的要求", "提出规划年限内的建设用地安排"⟩
theorem rule_af315c3996bd_23 (e : Evidence) :
    review check_af315c3996bd_23 e = .missing ↔ gap check_af315c3996bd_23 e :=
  gap_iff check_af315c3996bd_23 e
example : tests check_af315c3996bd_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第六十八条（节选）　城市、县人民政府城乡规划主管部门应当根据城乡规划，划定各类自然风貌区的边界控制线并制定保护措施，
依明示要求办理
-/
def check_af315c3996bd_68 : Rule := ⟨"城市、县人民政府城乡规划主管部门", .instruction, "根据城乡规划", "划定各类自然风貌区的边界控制线并制定保护措施"⟩
theorem rule_af315c3996bd_68 (e : Evidence) :
    review check_af315c3996bd_68 e = .missing ↔ gap check_af315c3996bd_68 e :=
  gap_iff check_af315c3996bd_68 e
example : tests check_af315c3996bd_68 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第十四条（节选）　省、地级以上市人民政府生态环境主管部门应当根据国家和省的有关规定，建立健全本行政区域大气环境质量和大气污染源监测网络，
依明示要求办理
-/
def check_2365ca7868c5_14 : Rule := ⟨"省、地级以上市人民政府生态环境主管部门", .instruction, "根据国家和省的有关规定", "建立健全本行政区域大气环境质量和大气污染源监测网络"⟩
theorem rule_2365ca7868c5_14 (e : Evidence) :
    review check_2365ca7868c5_14 e = .missing ↔ gap check_2365ca7868c5_14 e :=
  gap_iff check_2365ca7868c5_14 e
example : tests check_2365ca7868c5_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第二十四条（节选）　普通教育机构应当根据实际需要，配备特殊教育师资和康复、心理等专业人员，
根据实际情况办理
-/
def check_effc2d126e0f_24 : Rule := ⟨"普通教育机构", .circumstance, "根据实际需要", "配备特殊教育师资和康复、心理等专业人员"⟩
theorem rule_effc2d126e0f_24 (e : Evidence) :
    review check_effc2d126e0f_24 e = .missing ↔ gap check_effc2d126e0f_24 e :=
  gap_iff check_effc2d126e0f_24 e
example : tests check_effc2d126e0f_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第十三条（节选）　省、市人民政府及其有关部门应当根据民族自治地方的实际，优先安排基础设施建设项目。
根据实际情况办理
-/
def check_20b9e05bf9b0_13 : Rule := ⟨"省、市人民政府及其有关部门", .circumstance, "根据民族自治地方的实际", "优先安排基础设施建设项目"⟩
theorem rule_20b9e05bf9b0_13 (e : Evidence) :
    review check_20b9e05bf9b0_13 e = .missing ↔ gap check_20b9e05bf9b0_13 e :=
  gap_iff check_20b9e05bf9b0_13 e
example : tests check_20b9e05bf9b0_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第八条（节选）　工会、共产主义青年团、残疾人联合会、科学技术协会、关心下一代工作委员会以及居民委员会、村民委员会、中小学校和幼儿园等应当结合工作实际，积极开展家庭教育工作，
结合特定情况办理
-/
def check_b7f049e921a7_8 : Rule := ⟨"工会、共产主义青年团、残疾人联合会、科学技术协会、关心下一代工作委员会以及居民委员会、村民委员会、中小学校和幼儿园等", .consider, "结合工作实际", "积极开展家庭教育工作"⟩
theorem rule_b7f049e921a7_8 (e : Evidence) :
    review check_b7f049e921a7_8 e = .missing ↔ gap check_b7f049e921a7_8 e :=
  gap_iff check_b7f049e921a7_8 e
example : tests check_b7f049e921a7_8 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第十五条（节选）　封山育林期间，应当根据林木生长情况和国家封山育林技术规程的规定，采取补植、套种、平茬等育林措施，
依明示要求办理
-/
def check_5507fd7bc510_15 : Rule := ⟨"封山育林期间，", .instruction, "根据林木生长情况和国家封山育林技术规程的规定", "采取补植、套种、平茬等育林措施"⟩
theorem rule_5507fd7bc510_15 (e : Evidence) :
    review check_5507fd7bc510_15 e = .missing ↔ gap check_5507fd7bc510_15 e :=
  gap_iff check_5507fd7bc510_15 e
example : tests check_5507fd7bc510_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第三十六条（节选）　种植者应当根据岭南中药材的营养特点及土壤的供肥能力，确定施肥种类、时间、数量和方法，
根据实际情况办理
-/
def check_9a527fc6e3f4_36 : Rule := ⟨"种植者", .circumstance, "根据岭南中药材的营养特点及土壤的供肥能力", "确定施肥种类、时间、数量和方法"⟩
theorem rule_9a527fc6e3f4_36 (e : Evidence) :
    review check_9a527fc6e3f4_36 e = .missing ↔ gap check_9a527fc6e3f4_36 e :=
  gap_iff check_9a527fc6e3f4_36 e
example : tests check_9a527fc6e3f4_36 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第二十一条（节选）　散居少数民族应当依照国家和本省的有关规定，实行计划生育，
依明示要求办理
-/
def check_6476eff2df5f_21 : Rule := ⟨"散居少数民族", .instruction, "依照国家和本省的有关规定", "实行计划生育"⟩
theorem rule_6476eff2df5f_21 (e : Evidence) :
    review check_6476eff2df5f_21 e = .missing ↔ gap check_6476eff2df5f_21 e :=
  gap_iff check_6476eff2df5f_21 e
example : tests check_6476eff2df5f_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第三十三条（节选）　县级以上人民政府应当根据实际情况，制定相关政策措施，
根据实际情况办理
-/
def check_42272f657f0e_33 : Rule := ⟨"县级以上人民政府", .circumstance, "根据实际情况", "制定相关政策措施"⟩
theorem rule_42272f657f0e_33 (e : Evidence) :
    review check_42272f657f0e_33 e = .missing ↔ gap check_42272f657f0e_33 e :=
  gap_iff check_42272f657f0e_33 e
example : tests check_42272f657f0e_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第十四条（节选）　县级以上林长应当根据区域林业资源保护发展需要，建立健全跨区域的协同发展工作机制，
根据实际情况办理
-/
def check_bbca3833c592_14 : Rule := ⟨"县级以上林长", .circumstance, "根据区域林业资源保护发展需要", "建立健全跨区域的协同发展工作机制"⟩
theorem rule_bbca3833c592_14 (e : Evidence) :
    review check_bbca3833c592_14 e = .missing ↔ gap check_bbca3833c592_14 e :=
  gap_iff check_bbca3833c592_14 e
example : tests check_bbca3833c592_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第二十七条（节选）　县级以上人民政府标准化行政主管部门及有关行政主管部门应当按照职责分工，加强标准化法律法规、标准化知识宣传普及，
依明示要求办理
-/
def check_847b7b9ab5dc_27 : Rule := ⟨"县级以上人民政府标准化行政主管部门及有关行政主管部门", .instruction, "按照职责分工", "加强标准化法律法规、标准化知识宣传普及"⟩
theorem rule_847b7b9ab5dc_27 (e : Evidence) :
    review check_847b7b9ab5dc_27 e = .missing ↔ gap check_847b7b9ab5dc_27 e :=
  gap_iff check_847b7b9ab5dc_27 e
example : tests check_847b7b9ab5dc_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第八条（节选）　省人民政府林业、标准化主管部门应当根据地方自然条件、风俗习惯、林木特性等特殊要求，建立和完善森林保护、培育和利用的地方标准。
依明示要求办理
-/
def check_3dc273cf44ae_8 : Rule := ⟨"省人民政府林业、标准化主管部门", .instruction, "根据地方自然条件、风俗习惯、林木特性等特殊要求", "建立和完善森林保护、培育和利用的地方标准"⟩
theorem rule_3dc273cf44ae_8 (e : Evidence) :
    review check_3dc273cf44ae_8 e = .missing ↔ gap check_3dc273cf44ae_8 e :=
  gap_iff check_3dc273cf44ae_8 e
example : tests check_3dc273cf44ae_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第十二条（节选）　有关基础设施建设、土地开发整理、矿产资源和旅游开发、城乡建设、公共服务设施建设等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当按照水土保持技术规范和标准，提出预防和治理水土流失的对策与措施。
依明示要求办理
-/
def check_ffbf3ebc24fb_12 : Rule := ⟨"有关基础设施建设、土地开发整理、矿产资源和旅游开发、城乡建设、公共服务设施建设等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关", .instruction, "按照水土保持技术规范和标准", "提出预防和治理水土流失的对策与措施"⟩
theorem rule_ffbf3ebc24fb_12 (e : Evidence) :
    review check_ffbf3ebc24fb_12 e = .missing ↔ gap check_ffbf3ebc24fb_12 e :=
  gap_iff check_ffbf3ebc24fb_12 e
example : tests check_ffbf3ebc24fb_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第二十二条（节选）　生产建设项目竣工验收时，生产建设单位应当按照水土保持技术规范、标准和经批准的水土保持方案，编制水土保持设施验收报告，
依明示要求办理
-/
def check_ffbf3ebc24fb_22 : Rule := ⟨"生产建设项目竣工验收时，生产建设单位", .instruction, "按照水土保持技术规范、标准和经批准的水土保持方案", "编制水土保持设施验收报告"⟩
theorem rule_ffbf3ebc24fb_22 (e : Evidence) :
    review check_ffbf3ebc24fb_22 e = .missing ↔ gap check_ffbf3ebc24fb_22 e :=
  gap_iff check_ffbf3ebc24fb_22 e
example : tests check_ffbf3ebc24fb_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第十四条（节选）　有关地级以上市、县级人民政府应当按照水生态环境保护规划确定的水生态环境质量改善目标的要求，编制限期达标规划，
依明示要求办理
-/
def check_fa0ffd2b5a0f_14 : Rule := ⟨"有关地级以上市、县级人民政府", .instruction, "按照水生态环境保护规划确定的水生态环境质量改善目标的要求", "编制限期达标规划"⟩
theorem rule_fa0ffd2b5a0f_14 (e : Evidence) :
    review check_fa0ffd2b5a0f_14 e = .missing ↔ gap check_fa0ffd2b5a0f_14 e :=
  gap_iff check_fa0ffd2b5a0f_14 e
example : tests check_fa0ffd2b5a0f_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第二十七条（节选）　合作区应当按照全面建设、重点突破、有序推进的原则，统筹资源要素、优化空间布局，
依明示要求办理
-/
def check_4b047e1ff6a9_27 : Rule := ⟨"合作区", .instruction, "按照全面建设、重点突破、有序推进的原则", "统筹资源要素、优化空间布局"⟩
theorem rule_4b047e1ff6a9_27 (e : Evidence) :
    review check_4b047e1ff6a9_27 e = .missing ↔ gap check_4b047e1ff6a9_27 e :=
  gap_iff check_4b047e1ff6a9_27 e
example : tests check_4b047e1ff6a9_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第八条（节选）　省、地级以上市人民政府燃气管理部门应当按照数字政府改革建设要求，推进燃气安全监管信息化建设，
依明示要求办理
-/
def check_73217265eb57_8 : Rule := ⟨"省、地级以上市人民政府燃气管理部门", .instruction, "按照数字政府改革建设要求", "推进燃气安全监管信息化建设"⟩
theorem rule_73217265eb57_8 (e : Evidence) :
    review check_73217265eb57_8 e = .missing ↔ gap check_73217265eb57_8 e :=
  gap_iff check_73217265eb57_8 e
example : tests check_73217265eb57_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第四十四条（节选）　负责知识产权保护的主管部门、司法行政部门应当按照各自职责，推动建立知识产权鉴定技术标准，
依明示要求办理
-/
def check_8e1f04055e97_44 : Rule := ⟨"负责知识产权保护的主管部门、司法行政部门", .instruction, "按照各自职责", "推动建立知识产权鉴定技术标准"⟩
theorem rule_8e1f04055e97_44 (e : Evidence) :
    review check_8e1f04055e97_44 e = .missing ↔ gap check_8e1f04055e97_44 e :=
  gap_iff check_8e1f04055e97_44 e
example : tests check_8e1f04055e97_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第九十三条（节选）　县级以上人民政府及其有关部门应当根据本地实际，确定低收入家庭的认定标准，
根据实际情况办理
-/
def check_8df9b92c80c1_93 : Rule := ⟨"县级以上人民政府及其有关部门", .circumstance, "根据本地实际", "确定低收入家庭的认定标准"⟩
theorem rule_8df9b92c80c1_93 (e : Evidence) :
    review check_8df9b92c80c1_93 e = .missing ↔ gap check_8df9b92c80c1_93 e :=
  gap_iff check_8df9b92c80c1_93 e
example : tests check_8df9b92c80c1_93 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第十三条（节选）　工会、共青团、妇联等人民团体应当结合各自工作对象的特点，组织开展形式多样的社会科学普及活动。
结合特定情况办理
-/
def check_c2e25f8bfe74_13 : Rule := ⟨"工会、共青团、妇联等人民团体", .consider, "结合各自工作对象的特点", "组织开展形式多样的社会科学普及活动"⟩
theorem rule_c2e25f8bfe74_13 (e : Evidence) :
    review check_c2e25f8bfe74_13 e = .missing ↔ gap check_c2e25f8bfe74_13 e :=
  gap_iff check_c2e25f8bfe74_13 e
example : tests check_c2e25f8bfe74_13 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第七条（节选）　居民委员会、村民委员会、企业事业单位、社会组织应当结合各自的实际情况，开展面向居民、村民、职工等的应急知识普及活动。
结合特定情况办理
-/
def check_200647ffa78f_7 : Rule := ⟨"居民委员会、村民委员会、企业事业单位、社会组织", .consider, "结合各自的实际情况", "开展面向居民、村民、职工等的应急知识普及活动"⟩
theorem rule_200647ffa78f_7 (e : Evidence) :
    review check_200647ffa78f_7 e = .missing ↔ gap check_200647ffa78f_7 e :=
  gap_iff check_200647ffa78f_7 e
example : tests check_200647ffa78f_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第五十七条（节选）　受突发事件影响地区的人民政府应当根据本地区遭受的损失和采取应急处置措施的情况，组织实施救助、救治、康复、补偿、抚慰、抚恤、安置和心理援助等善后工作，
根据实际情况办理
-/
def check_200647ffa78f_57 : Rule := ⟨"受突发事件影响地区的人民政府", .circumstance, "根据本地区遭受的损失和采取应急处置措施的情况", "组织实施救助、救治、康复、补偿、抚慰、抚恤、安置和心理援助等善后工作"⟩
theorem rule_200647ffa78f_57 (e : Evidence) :
    review check_200647ffa78f_57 e = .missing ↔ gap check_200647ffa78f_57 e :=
  gap_iff check_200647ffa78f_57 e
example : tests check_200647ffa78f_57 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第五十八条（节选）　突发事件发生地经济社会受到严重影响的，县级以上人民政府应当根据损失评估情况和有关规定，依法给予费用减免、财政资助和金融、土地、社会保障、产业扶持等政策支持，
依明示要求办理
-/
def check_200647ffa78f_58 : Rule := ⟨"突发事件发生地经济社会受到严重影响的，县级以上人民政府", .instruction, "根据损失评估情况和有关规定", "依法给予费用减免、财政资助和金融、土地、社会保障、产业扶持等政策支持"⟩
theorem rule_200647ffa78f_58 (e : Evidence) :
    review check_200647ffa78f_58 e = .missing ↔ gap check_200647ffa78f_58 e :=
  gap_iff check_200647ffa78f_58 e
example : tests check_200647ffa78f_58 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第二十九条（节选）　使用空调制冷、采暖的公共建筑应当按照国家的规定，实行室内温度控制制度。
依明示要求办理
-/
def check_50409fafc431_29 : Rule := ⟨"使用空调制冷、采暖的公共建筑", .instruction, "按照国家的规定", "实行室内温度控制制度"⟩
theorem rule_50409fafc431_29 (e : Evidence) :
    review check_50409fafc431_29 e = .missing ↔ gap check_50409fafc431_29 e :=
  gap_iff check_50409fafc431_29 e
example : tests check_50409fafc431_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第十条（节选）　计算机信息系统的运营、使用单位应当按照国家有关规定，建立、健全计算机信息系统安全管理制度，
依明示要求办理
-/
def check_ff0f08617738_10 : Rule := ⟨"计算机信息系统的运营、使用单位", .instruction, "按照国家有关规定", "建立、健全计算机信息系统安全管理制度"⟩
theorem rule_ff0f08617738_10 (e : Evidence) :
    review check_ff0f08617738_10 e = .missing ↔ gap check_ff0f08617738_10 e :=
  gap_iff check_ff0f08617738_10 e
example : tests check_ff0f08617738_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第十三条（节选）　水库、水电站、拦河闸坝等工程管理单位应当根据防御洪水方案、工程规划设计和工程实际状况，制定汛期调度运用计划，
根据实际情况办理
-/
def check_86217c80e785_13 : Rule := ⟨"水库、水电站、拦河闸坝等工程管理单位", .circumstance, "根据防御洪水方案、工程规划设计和工程实际状况", "制定汛期调度运用计划"⟩
theorem rule_86217c80e785_13 (e : Evidence) :
    review check_86217c80e785_13 e = .missing ↔ gap check_86217c80e785_13 e :=
  gap_iff check_86217c80e785_13 e
example : tests check_86217c80e785_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第二十五条（节选）　县级以上人民政府水行政主管部门应当根据管理权限和实际需要，核定具有供水、灌溉功能的水库运行的最低限制水位；
根据实际情况办理
-/
def check_86217c80e785_25 : Rule := ⟨"县级以上人民政府水行政主管部门", .circumstance, "根据管理权限和实际需要", "核定具有供水、灌溉功能的水库运行的最低限制水位"⟩
theorem rule_86217c80e785_25 (e : Evidence) :
    review check_86217c80e785_25 e = .missing ↔ gap check_86217c80e785_25 e :=
  gap_iff check_86217c80e785_25 e
example : tests check_86217c80e785_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第二十七条（节选）　气象、自然资源、农业农村、排水、水文等有关主管部门和单位应当按照职责分工，加强监测预报预警，
依明示要求办理
-/
def check_86217c80e785_27 : Rule := ⟨"气象、自然资源、农业农村、排水、水文等有关主管部门和单位", .instruction, "按照职责分工", "加强监测预报预警"⟩
theorem rule_86217c80e785_27 (e : Evidence) :
    review check_86217c80e785_27 e = .missing ↔ gap check_86217c80e785_27 e :=
  gap_iff check_86217c80e785_27 e
example : tests check_86217c80e785_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第三十四条（节选）　防汛应急响应启动后，住房城乡建设、交通运输、水利、排水、城市管理、铁路等部门和单位应当根据职责分工，加强对管网、泵站、涵闸、城市河湖、城镇道路、轨道交通、立交桥、涵洞、隧道、地下工程及其附属设施内涝防御措施的监督检查，
依明示要求办理
-/
def check_86217c80e785_34 : Rule := ⟨"防汛应急响应启动后，住房城乡建设、交通运输、水利、排水、城市管理、铁路等部门和单位", .instruction, "根据职责分工", "加强对管网、泵站、涵闸、城市河湖、城镇道路、轨道交通、立交桥、涵洞、隧道、地下工程及其附属设施内涝防御措施的监督检查"⟩
theorem rule_86217c80e785_34 (e : Evidence) :
    review check_86217c80e785_34 e = .missing ↔ gap check_86217c80e785_34 e :=
  gap_iff check_86217c80e785_34 e
example : tests check_86217c80e785_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第十一条（节选）　公安、民政、司法行政、人力资源社会保障等有关部门、人民检察院、人民法院以及共产主义青年团、妇女联合会等人民团体应当根据预防未成年人犯罪工作需要，加强未成年人司法社会工作专业人才、志愿者服务队伍建设，
根据实际情况办理
-/
def check_f20e1015ece9_11 : Rule := ⟨"公安、民政、司法行政、人力资源社会保障等有关部门、人民检察院、人民法院以及共产主义青年团、妇女联合会等人民团体", .circumstance, "根据预防未成年人犯罪工作需要", "加强未成年人司法社会工作专业人才、志愿者服务队伍建设"⟩
theorem rule_f20e1015ece9_11 (e : Evidence) :
    review check_f20e1015ece9_11 e = .missing ↔ gap check_f20e1015ece9_11 e :=
  gap_iff check_f20e1015ece9_11 e
example : tests check_f20e1015ece9_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第五十五条（节选）　未成年犯管教所应当根据未成年犯的违法犯罪情况和个人其他情况，制定不同的矫治方案。
根据实际情况办理
-/
def check_f20e1015ece9_55 : Rule := ⟨"未成年犯管教所", .circumstance, "根据未成年犯的违法犯罪情况和个人其他情况", "制定不同的矫治方案"⟩
theorem rule_f20e1015ece9_55 (e : Evidence) :
    review check_f20e1015ece9_55 e = .missing ↔ gap check_f20e1015ece9_55 e :=
  gap_iff check_f20e1015ece9_55 e
example : tests check_f20e1015ece9_55 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第四十三条（节选）　纳入省重点监管食品电子追溯系统的食品生产经营企业，应当按照食品电子追溯的标准和规范，建立完善企业内部电子追溯体系，
依明示要求办理
-/
def check_963e732d8d37_43 : Rule := ⟨"纳入省重点监管食品电子追溯系统的食品生产经营企业，", .instruction, "按照食品电子追溯的标准和规范", "建立完善企业内部电子追溯体系"⟩
theorem rule_963e732d8d37_43 (e : Evidence) :
    review check_963e732d8d37_43 e = .missing ↔ gap check_963e732d8d37_43 e :=
  gap_iff check_963e732d8d37_43 e
example : tests check_963e732d8d37_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
