import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第三十七条（节选）　市人民代表大会财政经济委员会根据各代表团的审查意见，对关于上一年国民经济和社会发展计划执行情况与本年计划草案的报告、本年国民经济和社会发展计划草案，关于上一年预算执行情况与本年预算草案的报告、本年预算草案进行审查，向主席团提出审查结果报告。
所据情况和办理记录
-/
def check_0c0e9e376f6f_37 : Rule :=
  ⟨"市人民代表大会财政经济委员会", .circumstance, "根据各代表团的审查意见", "对关于上一年国民经济和社会发展计划执行情况与本年计划草案的报告、本年国民经济和社会发展计划草案，关于上一年预算执行情况与本年预算草案的报告、本年预算草案进行审查，向主席团提出审查结果报告"⟩
theorem rule_0c0e9e376f6f_37 (e : Evidence) :
    review check_0c0e9e376f6f_37 e = .recorded ↔ e.scope check_0c0e9e376f6f_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0c0e9e376f6f_37 e = .yes ∧ e.record check_0c0e9e376f6f_37.action = .yes ∧
      e.follows check_0c0e9e376f6f_37.basis check_0c0e9e376f6f_37.action = .yes :=
  recorded_iff check_0c0e9e376f6f_37 e
example : tests check_0c0e9e376f6f_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第二十四条（节选）　区域性股权市场设立专精特新板，根据专精特新型中小企业特点，提供挂牌展示、托管交易、投融资服务、培训辅导等服务。
所据情况和办理记录
-/
def check_6c2c6488da41_24 : Rule :=
  ⟨"区域性股权市场设立专精特新板，", .circumstance, "根据专精特新型中小企业特点", "提供挂牌展示、托管交易、投融资服务、培训辅导等服务"⟩
theorem rule_6c2c6488da41_24 (e : Evidence) :
    review check_6c2c6488da41_24 e = .recorded ↔ e.scope check_6c2c6488da41_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6c2c6488da41_24 e = .yes ∧ e.record check_6c2c6488da41_24.action = .yes ∧
      e.follows check_6c2c6488da41_24.basis check_6c2c6488da41_24.action = .yes :=
  recorded_iff check_6c2c6488da41_24 e
example : tests check_6c2c6488da41_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第十八条（节选）　国家机关、企业事业单位、高等院校、社会团体和其他组织的体育场地、设施按照资源共享、互惠互利、互助合作的原则，对专项的健身社会组织、健身团队和本社区的健身社会组织、健身团队有序开放。
明示办理依据和办理记录
-/
def check_a0ef8dd9b933_18 : Rule :=
  ⟨"国家机关、企业事业单位、高等院校、社会团体和其他组织的体育场地、设施", .standard, "按照资源共享、互惠互利、互助合作的原则", "对专项的健身社会组织、健身团队和本社区的健身社会组织、健身团队有序开放"⟩
theorem rule_a0ef8dd9b933_18 (e : Evidence) :
    review check_a0ef8dd9b933_18 e = .recorded ↔ e.scope check_a0ef8dd9b933_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a0ef8dd9b933_18 e = .yes ∧ e.record check_a0ef8dd9b933_18.action = .yes ∧
      e.follows check_a0ef8dd9b933_18.basis check_a0ef8dd9b933_18.action = .yes :=
  recorded_iff check_a0ef8dd9b933_18 e
example : tests check_a0ef8dd9b933_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第二十五条（节选）　本条例实施前公路的用地范围与上述规定不一致的，按照现状范围确定。
明示办理依据和办理记录
-/
def check_45c91a7b44e6_25 : Rule :=
  ⟨"本条例实施前公路的用地范围与上述规定不一致的，", .standard, "按照现状范围", "确定"⟩
theorem rule_45c91a7b44e6_25 (e : Evidence) :
    review check_45c91a7b44e6_25 e = .recorded ↔ e.scope check_45c91a7b44e6_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45c91a7b44e6_25 e = .yes ∧ e.record check_45c91a7b44e6_25.action = .yes ∧
      e.follows check_45c91a7b44e6_25.basis check_45c91a7b44e6_25.action = .yes :=
  recorded_iff check_45c91a7b44e6_25 e
example : tests check_45c91a7b44e6_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第三条（节选）　市人民代表大会及其常务委员会依照法定的权限和程序制定地方性法规。
明示办理依据和办理记录
-/
def check_8d2ac0144783_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .standard, "依照法定的权限和程序", "制定地方性法规"⟩
theorem rule_8d2ac0144783_3 (e : Evidence) :
    review check_8d2ac0144783_3 e = .recorded ↔ e.scope check_8d2ac0144783_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8d2ac0144783_3 e = .yes ∧ e.record check_8d2ac0144783_3.action = .yes ∧
      e.follows check_8d2ac0144783_3.basis check_8d2ac0144783_3.action = .yes :=
  recorded_iff check_8d2ac0144783_3 e
example : tests check_8d2ac0144783_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第七十二条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作等的意见。
所据情况和办理记录
-/
def check_8d2ac0144783_72 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作等的意见"⟩
theorem rule_8d2ac0144783_72 (e : Evidence) :
    review check_8d2ac0144783_72 e = .recorded ↔ e.scope check_8d2ac0144783_72.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8d2ac0144783_72 e = .yes ∧ e.record check_8d2ac0144783_72.action = .yes ∧
      e.follows check_8d2ac0144783_72.basis check_8d2ac0144783_72.action = .yes :=
  recorded_iff check_8d2ac0144783_72 e
example : tests check_8d2ac0144783_72 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第四条（节选）　本市各级人民代表大会专门委员会、常务委员会工作机构依据各自职责，负责对有关规范性文件开展同步审查等工作。
授权范围和办理记录
-/
def check_7b82e8237dfb_4 : Rule :=
  ⟨"本市各级人民代表大会专门委员会、常务委员会工作机构", .authorization, "依据各自职责", "负责对有关规范性文件开展同步审查等工作"⟩
theorem rule_7b82e8237dfb_4 (e : Evidence) :
    review check_7b82e8237dfb_4 e = .recorded ↔ e.scope check_7b82e8237dfb_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7b82e8237dfb_4 e = .yes ∧ e.record check_7b82e8237dfb_4.action = .yes ∧
      e.follows check_7b82e8237dfb_4.basis check_7b82e8237dfb_4.action = .yes :=
  recorded_iff check_7b82e8237dfb_4 e
example : tests check_7b82e8237dfb_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第八条（节选）　本市各级政务服务中心根据需要设置外语标识、外语咨询窗口，配备外语服务人员或者外语服务设施、设备，提供业务咨询、事项办理等服务。
所据情况和办理记录
-/
def check_e7e0c051a5c6_8 : Rule :=
  ⟨"本市各级政务服务中心", .circumstance, "根据需要", "设置外语标识、外语咨询窗口，配备外语服务人员或者外语服务设施、设备，提供业务咨询、事项办理等服务"⟩
theorem rule_e7e0c051a5c6_8 (e : Evidence) :
    review check_e7e0c051a5c6_8 e = .recorded ↔ e.scope check_e7e0c051a5c6_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e7e0c051a5c6_8 e = .yes ∧ e.record check_e7e0c051a5c6_8.action = .yes ∧
      e.follows check_e7e0c051a5c6_8.basis check_e7e0c051a5c6_8.action = .yes :=
  recorded_iff check_e7e0c051a5c6_8 e
example : tests check_e7e0c051a5c6_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第十条（节选）　在本市举行的国家重大活动和政府主办的国际体育赛事、国际展会、国际博览会等活动期间，政府外事、精神文明建设、共青团等部门和团体按照国家和本市的统一安排，统筹协调外语服务等相关工作。
明示办理依据和办理记录
-/
def check_e7e0c051a5c6_10 : Rule :=
  ⟨"在本市举行的国家重大活动和政府主办的国际体育赛事、国际展会、国际博览会等活动期间，政府外事、精神文明建设、共青团等部门和团体", .standard, "按照国家和本市的统一安排", "统筹协调外语服务等相关工作"⟩
theorem rule_e7e0c051a5c6_10 (e : Evidence) :
    review check_e7e0c051a5c6_10 e = .recorded ↔ e.scope check_e7e0c051a5c6_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e7e0c051a5c6_10 e = .yes ∧ e.record check_e7e0c051a5c6_10.action = .yes ∧
      e.follows check_e7e0c051a5c6_10.basis check_e7e0c051a5c6_10.action = .yes :=
  recorded_iff check_e7e0c051a5c6_10 e
example : tests check_e7e0c051a5c6_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第三十一条（节选）　市人民代表大会代表按照原选举单位的人民代表大会常务委员会的安排，通过列席会议、建立与原选举单位代表的固定联系、参加联系选民活动等方式，与原选举单位和人民群众保持密切联系。
明示办理依据和办理记录
-/
def check_c2c574d595ee_31 : Rule :=
  ⟨"市人民代表大会代表", .standard, "按照原选举单位的人民代表大会常务委员会的安排", "通过列席会议、建立与原选举单位代表的固定联系、参加联系选民活动等方式，与原选举单位和人民群众保持密切联系"⟩
theorem rule_c2c574d595ee_31 (e : Evidence) :
    review check_c2c574d595ee_31 e = .recorded ↔ e.scope check_c2c574d595ee_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c2c574d595ee_31 e = .yes ∧ e.record check_c2c574d595ee_31.action = .yes ∧
      e.follows check_c2c574d595ee_31.basis check_c2c574d595ee_31.action = .yes :=
  recorded_iff check_c2c574d595ee_31 e
example : tests check_c2c574d595ee_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第三十八条（节选）　代表依法执行代表职务，本市根据需要给予往返的旅费和必要的物质上的便利或者补贴。
所据情况和办理记录
-/
def check_c2c574d595ee_38 : Rule :=
  ⟨"代表依法执行代表职务，本市", .circumstance, "根据需要", "给予往返的旅费和必要的物质上的便利或者补贴"⟩
theorem rule_c2c574d595ee_38 (e : Evidence) :
    review check_c2c574d595ee_38 e = .recorded ↔ e.scope check_c2c574d595ee_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c2c574d595ee_38 e = .yes ∧ e.record check_c2c574d595ee_38.action = .yes ∧
      e.follows check_c2c574d595ee_38.basis check_c2c574d595ee_38.action = .yes :=
  recorded_iff check_c2c574d595ee_38 e
example : tests check_c2c574d595ee_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第五条（节选）　残疾人联合会依照法律、法规、章程或者接受政府委托开展残疾人工作，参与与残疾人事业有关的社会管理和公共服务，动员社会力量，发展残疾人事业。
授权范围和办理记录
-/
def check_d4c0b22ca88a_5 : Rule :=
  ⟨"残疾人联合会", .authorization, "依照法律、法规、章程或者接受政府委托", "开展残疾人工作，参与与残疾人事业有关的社会管理和公共服务，动员社会力量，发展残疾人事业"⟩
theorem rule_d4c0b22ca88a_5 (e : Evidence) :
    review check_d4c0b22ca88a_5 e = .recorded ↔ e.scope check_d4c0b22ca88a_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d4c0b22ca88a_5 e = .yes ∧ e.record check_d4c0b22ca88a_5.action = .yes ∧
      e.follows check_d4c0b22ca88a_5.basis check_d4c0b22ca88a_5.action = .yes :=
  recorded_iff check_d4c0b22ca88a_5 e
example : tests check_d4c0b22ca88a_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第三条（节选）　市和区矿山安全主管部门按照《矿山安全法》、《实施条例》的规定和市人民政府确定的职责，对本行政区域内的矿山安全工作实施统一监督。
授权范围和办理记录
-/
def check_290ebfbcc630_3 : Rule :=
  ⟨"市和区矿山安全主管部门", .authorization, "按照《矿山安全法》、《实施条例》的规定和市人民政府确定的职责", "对本行政区域内的矿山安全工作实施统一监督"⟩
theorem rule_290ebfbcc630_3 (e : Evidence) :
    review check_290ebfbcc630_3 e = .recorded ↔ e.scope check_290ebfbcc630_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_290ebfbcc630_3 e = .yes ∧ e.record check_290ebfbcc630_3.action = .yes ∧
      e.follows check_290ebfbcc630_3.basis check_290ebfbcc630_3.action = .yes :=
  recorded_iff check_290ebfbcc630_3 e
example : tests check_290ebfbcc630_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第十四条（节选）　区人民政府在编制财政预算时按照优待民族乡的原则对民族乡的财政给予照顾和支持。
明示办理依据和办理记录
-/
def check_3a418b23f3a3_14 : Rule :=
  ⟨"区人民政府在编制财政预算时", .standard, "按照优待民族乡的原则", "对民族乡的财政给予照顾和支持"⟩
theorem rule_3a418b23f3a3_14 (e : Evidence) :
    review check_3a418b23f3a3_14 e = .recorded ↔ e.scope check_3a418b23f3a3_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3a418b23f3a3_14 e = .yes ∧ e.record check_3a418b23f3a3_14.action = .yes ∧
      e.follows check_3a418b23f3a3_14.basis check_3a418b23f3a3_14.action = .yes :=
  recorded_iff check_3a418b23f3a3_14 e
example : tests check_3a418b23f3a3_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第六条（节选）　区科学技术部门按照管理权限负责本行政区域内的技术市场管理工作。
授权范围和办理记录
-/
def check_c045ca4c6261_6 : Rule :=
  ⟨"区科学技术部门", .authorization, "按照管理权限", "负责本行政区域内的技术市场管理工作"⟩
theorem rule_c045ca4c6261_6 (e : Evidence) :
    review check_c045ca4c6261_6 e = .recorded ↔ e.scope check_c045ca4c6261_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c045ca4c6261_6 e = .yes ∧ e.record check_c045ca4c6261_6.action = .yes ∧
      e.follows check_c045ca4c6261_6.basis check_c045ca4c6261_6.action = .yes :=
  recorded_iff check_c045ca4c6261_6 e
example : tests check_c045ca4c6261_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第十三条（节选）　办理时限由市政务服务部门会同有关部门依据相关法律、法规、规章、政策规定和行业标准确定。
明示办理依据和办理记录
-/
def check_d0b8878945dc_13 : Rule :=
  ⟨"办理时限由市政务服务部门会同有关部门", .standard, "依据相关法律、法规、规章、政策规定和行业标准", "确定"⟩
theorem rule_d0b8878945dc_13 (e : Evidence) :
    review check_d0b8878945dc_13 e = .recorded ↔ e.scope check_d0b8878945dc_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d0b8878945dc_13 e = .yes ∧ e.record check_d0b8878945dc_13.action = .yes ∧
      e.follows check_d0b8878945dc_13.basis check_d0b8878945dc_13.action = .yes :=
  recorded_iff check_d0b8878945dc_13 e
example : tests check_d0b8878945dc_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第十条（节选）　公民申请法律援助的经济困难条件，按照国家和本市低收入家庭认定标准执行。
明示办理依据和办理记录
-/
def check_6e07009da71d_10 : Rule :=
  ⟨"公民申请法律援助的经济困难条件，", .standard, "按照国家和本市低收入家庭认定标准", "执行"⟩
theorem rule_6e07009da71d_10 (e : Evidence) :
    review check_6e07009da71d_10 e = .recorded ↔ e.scope check_6e07009da71d_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6e07009da71d_10 e = .yes ∧ e.record check_6e07009da71d_10.action = .yes ∧
      e.follows check_6e07009da71d_10.basis check_6e07009da71d_10.action = .yes :=
  recorded_iff check_6e07009da71d_10 e
example : tests check_6e07009da71d_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第四条（节选）　市和区、县人民政府其他有关部门按照本级人民政府规定的职责分工，负责本部门有关的测绘工作。
授权范围和办理记录
-/
def check_c48ba73bd3a9_4 : Rule :=
  ⟨"市和区、县人民政府其他有关部门", .authorization, "按照本级人民政府规定的职责分工", "负责本部门有关的测绘工作"⟩
theorem rule_c48ba73bd3a9_4 (e : Evidence) :
    review check_c48ba73bd3a9_4 e = .recorded ↔ e.scope check_c48ba73bd3a9_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c48ba73bd3a9_4 e = .yes ∧ e.record check_c48ba73bd3a9_4.action = .yes ∧
      e.follows check_c48ba73bd3a9_4.basis check_c48ba73bd3a9_4.action = .yes :=
  recorded_iff check_c48ba73bd3a9_4 e
example : tests check_c48ba73bd3a9_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第五条（节选）　发展改革、财政、科技、规划自然资源、市场监督管理、知识产权等部门，依照各自职责做好有关种子工作。
授权范围和办理记录
-/
def check_ea7d5f1b9db0_5 : Rule :=
  ⟨"发展改革、财政、科技、规划自然资源、市场监督管理、知识产权等部门，", .authorization, "依照各自职责", "做好有关种子工作"⟩
theorem rule_ea7d5f1b9db0_5 (e : Evidence) :
    review check_ea7d5f1b9db0_5 e = .recorded ↔ e.scope check_ea7d5f1b9db0_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ea7d5f1b9db0_5 e = .yes ∧ e.record check_ea7d5f1b9db0_5.action = .yes ∧
      e.follows check_ea7d5f1b9db0_5.basis check_ea7d5f1b9db0_5.action = .yes :=
  recorded_iff check_ea7d5f1b9db0_5 e
example : tests check_ea7d5f1b9db0_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
