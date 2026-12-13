import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第二十八条（节选）　按照一线放开、二线安全高效管住、区内流转自由的原则，建立与国际贸易业务发展需求相适应的监管模式。
明示办理依据和办理记录
-/
def check_ad3144615eaa_28 : Rule :=
  ⟨"", .standard, "按照一线放开、二线安全高效管住、区内流转自由的原则", "建立与国际贸易业务发展需求相适应的监管模式"⟩
theorem rule_ad3144615eaa_28 (e : Evidence) :
    review check_ad3144615eaa_28 e = .recorded ↔ e.scope check_ad3144615eaa_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ad3144615eaa_28 e = .yes ∧ e.record check_ad3144615eaa_28.action = .yes ∧
      e.follows check_ad3144615eaa_28.basis check_ad3144615eaa_28.action = .yes :=
  recorded_iff check_ad3144615eaa_28 e
example : tests check_ad3144615eaa_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第七条（节选）　天府新区管委会按照机构编制相关规定和发展需要设置工作机构。
所据情况和办理记录
-/
def check_58ca21d3338a_7 : Rule :=
  ⟨"天府新区管委会", .circumstance, "按照机构编制相关规定和发展需要", "设置工作机构"⟩
theorem rule_58ca21d3338a_7 (e : Evidence) :
    review check_58ca21d3338a_7 e = .recorded ↔ e.scope check_58ca21d3338a_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_58ca21d3338a_7 e = .yes ∧ e.record check_58ca21d3338a_7.action = .yes ∧
      e.follows check_58ca21d3338a_7.basis check_58ca21d3338a_7.action = .yes :=
  recorded_iff check_58ca21d3338a_7 e
example : tests check_58ca21d3338a_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第八条（节选）　成都东部新区管委会、成都高新区管委会、龙泉驿区人民政府、双流区人民政府、新津区人民政府和天府新区眉山管委会按照各自管理范围负责非直管区的经济社会管理。
明示办理依据和办理记录
-/
def check_58ca21d3338a_8 : Rule :=
  ⟨"成都东部新区管委会、成都高新区管委会、龙泉驿区人民政府、双流区人民政府、新津区人民政府和天府新区眉山管委会", .standard, "按照各自管理范围", "负责非直管区的经济社会管理"⟩
theorem rule_58ca21d3338a_8 (e : Evidence) :
    review check_58ca21d3338a_8 e = .recorded ↔ e.scope check_58ca21d3338a_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_58ca21d3338a_8 e = .yes ∧ e.record check_58ca21d3338a_8.action = .yes ∧
      e.follows check_58ca21d3338a_8.basis check_58ca21d3338a_8.action = .yes :=
  recorded_iff check_58ca21d3338a_8 e
example : tests check_58ca21d3338a_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第五条（节选）　县级以上地方人民政府农业、林业、水利等部门（以下统称农业技术推广部门），在同级人民政府领导下，按照各自的职责，负责本行政区域内的农业技术推广工作。
授权范围和办理记录
-/
def check_ad07597c7608_5 : Rule :=
  ⟨"县级以上地方人民政府农业、林业、水利等部门（以下统称农业技术推广部门），在同级人民政府领导下，", .authorization, "按照各自的职责", "负责本行政区域内的农业技术推广工作"⟩
theorem rule_ad07597c7608_5 (e : Evidence) :
    review check_ad07597c7608_5 e = .recorded ↔ e.scope check_ad07597c7608_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ad07597c7608_5 e = .yes ∧ e.record check_ad07597c7608_5.action = .yes ∧
      e.follows check_ad07597c7608_5.basis check_ad07597c7608_5.action = .yes :=
  recorded_iff check_ad07597c7608_5 e
example : tests check_ad07597c7608_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第四十条（节选）　常务委员会根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定、《四川省预算审查监督条例》以及四川省人民代表大会常务委员会的有关决定，确定对决算草案、预算执行情况报告、预算调整方案以及国有资产监督管理情况的重点审查内容。
明示办理依据和办理记录
-/
def check_c8f68368cb0a_40 : Rule :=
  ⟨"常务委员会", .standard, "根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定、《四川省预算审查监督条例》以及四川省人民代表大会常务委员会的有关决定", "确定对决算草案、预算执行情况报告、预算调整方案以及国有资产监督管理情况的重点审查内容"⟩
theorem rule_c8f68368cb0a_40 (e : Evidence) :
    review check_c8f68368cb0a_40 e = .recorded ↔ e.scope check_c8f68368cb0a_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c8f68368cb0a_40 e = .yes ∧ e.record check_c8f68368cb0a_40.action = .yes ∧
      e.follows check_c8f68368cb0a_40.basis check_c8f68368cb0a_40.action = .yes :=
  recorded_iff check_c8f68368cb0a_40 e
example : tests check_c8f68368cb0a_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第六十二条（节选）　规范性文件的备案、审查和处理，按照《四川省各级人民代表大会常务委员会规范性文件备案审查条例》办理。
明示办理依据和办理记录
-/
def check_c8f68368cb0a_62 : Rule :=
  ⟨"规范性文件的备案、审查和处理，", .standard, "按照《四川省各级人民代表大会常务委员会规范性文件备案审查条例》", "办理"⟩
theorem rule_c8f68368cb0a_62 (e : Evidence) :
    review check_c8f68368cb0a_62 e = .recorded ↔ e.scope check_c8f68368cb0a_62.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c8f68368cb0a_62 e = .yes ∧ e.record check_c8f68368cb0a_62.action = .yes ∧
      e.follows check_c8f68368cb0a_62.basis check_c8f68368cb0a_62.action = .yes :=
  recorded_iff check_c8f68368cb0a_62 e
example : tests check_c8f68368cb0a_62 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第三十八条（节选）　市（州）、县（市、区）人民政府根据征地补偿安置方案，组织测算并落实土地补偿费、安置补助费、农村村民住宅、其他地上附着物、青苗等的补偿费以及被征地农民社会保障费用等，保证足额到位，专款专用。
明示办理依据和办理记录
-/
def check_151546df6503_38 : Rule :=
  ⟨"市（州）、县（市、区）人民政府", .standard, "根据征地补偿安置方案", "组织测算并落实土地补偿费、安置补助费、农村村民住宅、其他地上附着物、青苗等的补偿费以及被征地农民社会保障费用等，保证足额到位，专款专用"⟩
theorem rule_151546df6503_38 (e : Evidence) :
    review check_151546df6503_38 e = .recorded ↔ e.scope check_151546df6503_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_151546df6503_38 e = .yes ∧ e.record check_151546df6503_38.action = .yes ∧
      e.follows check_151546df6503_38.basis check_151546df6503_38.action = .yes :=
  recorded_iff check_151546df6503_38 e
example : tests check_151546df6503_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第三十一条（节选）　地方各级人民政府及其有关行政部门和各级各类学校应建立对优秀教师的表彰奖励制度，依照《优秀教师和优秀教育工作者奖励暂行规定》和《教学成果奖励条例》及其他有关法律、法规的规定，对优秀教师进行奖励。
明示办理依据和办理记录
-/
def check_76e25cb8a3bc_31 : Rule :=
  ⟨"地方各级人民政府及其有关行政部门和各级各类学校应建立对优秀教师的表彰奖励制度，", .standard, "依照《优秀教师和优秀教育工作者奖励暂行规定》和《教学成果奖励条例》及其他有关法律、法规的规定", "对优秀教师进行奖励"⟩
theorem rule_76e25cb8a3bc_31 (e : Evidence) :
    review check_76e25cb8a3bc_31 e = .recorded ↔ e.scope check_76e25cb8a3bc_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_76e25cb8a3bc_31 e = .yes ∧ e.record check_76e25cb8a3bc_31.action = .yes ∧
      e.follows check_76e25cb8a3bc_31.basis check_76e25cb8a3bc_31.action = .yes :=
  recorded_iff check_76e25cb8a3bc_31 e
example : tests check_76e25cb8a3bc_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第六条（节选）　地方各级残疾人联合会依照法律、法规、章程或者接受政府委托，开展残疾人工作，动员社会力量，发展残疾人事业。
授权范围和办理记录
-/
def check_37f5db8a9828_6 : Rule :=
  ⟨"地方各级残疾人联合会", .authorization, "依照法律、法规、章程或者接受政府委托", "开展残疾人工作，动员社会力量，发展残疾人事业"⟩
theorem rule_37f5db8a9828_6 (e : Evidence) :
    review check_37f5db8a9828_6 e = .recorded ↔ e.scope check_37f5db8a9828_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_37f5db8a9828_6 e = .yes ∧ e.record check_37f5db8a9828_6.action = .yes ∧
      e.follows check_37f5db8a9828_6.basis check_37f5db8a9828_6.action = .yes :=
  recorded_iff check_37f5db8a9828_6 e
example : tests check_37f5db8a9828_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第三条（节选）　县级以上地方人民政府水行政主管部门根据分级管理权限，负责职责范围内的取水许可制度和水资源有偿使用制度的组织实施。
授权范围和办理记录
-/
def check_86573cdf3649_3 : Rule :=
  ⟨"县级以上地方人民政府水行政主管部门", .authorization, "根据分级管理权限", "负责职责范围内的取水许可制度和水资源有偿使用制度的组织实施"⟩
theorem rule_86573cdf3649_3 (e : Evidence) :
    review check_86573cdf3649_3 e = .recorded ↔ e.scope check_86573cdf3649_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_86573cdf3649_3 e = .yes ∧ e.record check_86573cdf3649_3.action = .yes ∧
      e.follows check_86573cdf3649_3.basis check_86573cdf3649_3.action = .yes :=
  recorded_iff check_86573cdf3649_3 e
example : tests check_86573cdf3649_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第七条（节选）　县级以上地方人民政府有关部门按照职责分工，负责水资源开发、利用、节约和保护的有关工作。
授权范围和办理记录
-/
def check_86573cdf3649_7 : Rule :=
  ⟨"县级以上地方人民政府有关部门", .authorization, "按照职责分工", "负责水资源开发、利用、节约和保护的有关工作"⟩
theorem rule_86573cdf3649_7 (e : Evidence) :
    review check_86573cdf3649_7 e = .recorded ↔ e.scope check_86573cdf3649_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_86573cdf3649_7 e = .yes ∧ e.record check_86573cdf3649_7.action = .yes ∧
      e.follows check_86573cdf3649_7.basis check_86573cdf3649_7.action = .yes :=
  recorded_iff check_86573cdf3649_7 e
example : tests check_86573cdf3649_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第三条（节选）　县级以上地方人民政府建设行政主管部门和其他有关部门在本级人民政府的领导下，按照各自的职责负责有关的防洪工作。
授权范围和办理记录
-/
def check_45377f78dd0a_3 : Rule :=
  ⟨"县级以上地方人民政府建设行政主管部门和其他有关部门在本级人民政府的领导下，", .authorization, "按照各自的职责", "负责有关的防洪工作"⟩
theorem rule_45377f78dd0a_3 (e : Evidence) :
    review check_45377f78dd0a_3 e = .recorded ↔ e.scope check_45377f78dd0a_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45377f78dd0a_3 e = .yes ∧ e.record check_45377f78dd0a_3.action = .yes ∧
      e.follows check_45377f78dd0a_3.basis check_45377f78dd0a_3.action = .yes :=
  recorded_iff check_45377f78dd0a_3 e
example : tests check_45377f78dd0a_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第八十三条（节选）　省人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_1760ab9b4aa8_83 : Rule :=
  ⟨"省人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_1760ab9b4aa8_83 (e : Evidence) :
    review check_1760ab9b4aa8_83 e = .recorded ↔ e.scope check_1760ab9b4aa8_83.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1760ab9b4aa8_83 e = .yes ∧ e.record check_1760ab9b4aa8_83.action = .yes ∧
      e.follows check_1760ab9b4aa8_83.basis check_1760ab9b4aa8_83.action = .yes :=
  recorded_iff check_1760ab9b4aa8_83 e
example : tests check_1760ab9b4aa8_83 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第八十五条（节选）　对本省地方性法规、自治条例和单行条例、地方政府规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_1760ab9b4aa8_85 : Rule :=
  ⟨"对本省地方性法规、自治条例和单行条例、地方政府规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_1760ab9b4aa8_85 (e : Evidence) :
    review check_1760ab9b4aa8_85 e = .recorded ↔ e.scope check_1760ab9b4aa8_85.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1760ab9b4aa8_85 e = .yes ∧ e.record check_1760ab9b4aa8_85.action = .yes ∧
      e.follows check_1760ab9b4aa8_85.basis check_1760ab9b4aa8_85.action = .yes :=
  recorded_iff check_1760ab9b4aa8_85 e
example : tests check_1760ab9b4aa8_85 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第二十二条（节选）　在会议期间，省人民代表大会各专门委员会根据需要，对列入会议议程的有关议案进行审议，提出审议意见，向主席团报告。
所据情况和办理记录
-/
def check_9e9f764b8b56_22 : Rule :=
  ⟨"在会议期间，省人民代表大会各专门委员会", .circumstance, "根据需要", "对列入会议议程的有关议案进行审议，提出审议意见，向主席团报告"⟩
theorem rule_9e9f764b8b56_22 (e : Evidence) :
    review check_9e9f764b8b56_22 e = .recorded ↔ e.scope check_9e9f764b8b56_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9e9f764b8b56_22 e = .yes ∧ e.record check_9e9f764b8b56_22.action = .yes ∧
      e.follows check_9e9f764b8b56_22.basis check_9e9f764b8b56_22.action = .yes :=
  recorded_iff check_9e9f764b8b56_22 e
example : tests check_9e9f764b8b56_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第三条（节选）　行政性、事业性收费依照国家有关规定和本条例进行管理。
明示办理依据和办理记录
-/
def check_b18bf3acba7a_3 : Rule :=
  ⟨"行政性、事业性收费", .standard, "依照国家有关规定和本条例", "进行管理"⟩
theorem rule_b18bf3acba7a_3 (e : Evidence) :
    review check_b18bf3acba7a_3 e = .recorded ↔ e.scope check_b18bf3acba7a_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b18bf3acba7a_3 e = .yes ∧ e.record check_b18bf3acba7a_3.action = .yes ∧
      e.follows check_b18bf3acba7a_3.basis check_b18bf3acba7a_3.action = .yes :=
  recorded_iff check_b18bf3acba7a_3 e
example : tests check_b18bf3acba7a_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第十二条（节选）　政府指导价，是县级以上人民政府及其物价部门、有关业务主管部门按照国家规定的权限，通过规定基价和浮动幅度、差率、利润率、最高限价和最低保护价等，指导经营者制定的价格。
授权范围和办理记录
-/
def check_b18bf3acba7a_12 : Rule :=
  ⟨"政府指导价，是县级以上人民政府及其物价部门、有关业务主管部门", .authorization, "按照国家规定的权限", "通过规定基价和浮动幅度、差率、利润率、最高限价和最低保护价等，指导经营者制定的价格"⟩
theorem rule_b18bf3acba7a_12 (e : Evidence) :
    review check_b18bf3acba7a_12 e = .recorded ↔ e.scope check_b18bf3acba7a_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b18bf3acba7a_12 e = .yes ∧ e.record check_b18bf3acba7a_12.action = .yes ∧
      e.follows check_b18bf3acba7a_12.basis check_b18bf3acba7a_12.action = .yes :=
  recorded_iff check_b18bf3acba7a_12 e
example : tests check_b18bf3acba7a_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第三十二条（节选）　四川省人民政府依照本条例制定实施细则。
明示办理依据和办理记录
-/
def check_4596a561c399_32 : Rule :=
  ⟨"四川省人民政府", .standard, "依照本条例", "制定实施细则"⟩
theorem rule_4596a561c399_32 (e : Evidence) :
    review check_4596a561c399_32 e = .recorded ↔ e.scope check_4596a561c399_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4596a561c399_32 e = .yes ∧ e.record check_4596a561c399_32.action = .yes ∧
      e.follows check_4596a561c399_32.basis check_4596a561c399_32.action = .yes :=
  recorded_iff check_4596a561c399_32 e
example : tests check_4596a561c399_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第十七条（节选）　省人民政府根据国家基本养老服务清单，制定发布省级基本养老服务清单，并动态管理。
明示办理依据和办理记录
-/
def check_45cf83735c66_17 : Rule :=
  ⟨"省人民政府", .standard, "根据国家基本养老服务清单", "制定发布省级基本养老服务清单，并动态管理"⟩
theorem rule_45cf83735c66_17 (e : Evidence) :
    review check_45cf83735c66_17 e = .recorded ↔ e.scope check_45cf83735c66_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45cf83735c66_17 e = .yes ∧ e.record check_45cf83735c66_17.action = .yes ∧
      e.follows check_45cf83735c66_17.basis check_45cf83735c66_17.action = .yes :=
  recorded_iff check_45cf83735c66_17 e
example : tests check_45cf83735c66_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第九条（节选）　单位根据有关规定和内部审计工作需要，设立或者明确承担内部审计职责的机构（以下统称内部审计机构），并配备专职或者兼职内部审计人员。
所据情况和办理记录
-/
def check_d6cd9254226c_9 : Rule :=
  ⟨"单位", .circumstance, "根据有关规定和内部审计工作需要", "设立或者明确承担内部审计职责的机构（以下统称内部审计机构），并配备专职或者兼职内部审计人员"⟩
theorem rule_d6cd9254226c_9 (e : Evidence) :
    review check_d6cd9254226c_9 e = .recorded ↔ e.scope check_d6cd9254226c_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d6cd9254226c_9 e = .yes ∧ e.record check_d6cd9254226c_9.action = .yes ∧
      e.follows check_d6cd9254226c_9.basis check_d6cd9254226c_9.action = .yes :=
  recorded_iff check_d6cd9254226c_9 e
example : tests check_d6cd9254226c_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第三十一条（节选）　省人民政府、制种基地所在地市（州）、县（市、区）人民政府根据实际情况支持开展种子生产保险，通过补贴保险费等措施支持发展种业保险。
所据情况和办理记录
-/
def check_8eec834cef52_31 : Rule :=
  ⟨"省人民政府、制种基地所在地市（州）、县（市、区）人民政府", .circumstance, "根据实际情况", "支持开展种子生产保险，通过补贴保险费等措施支持发展种业保险"⟩
theorem rule_8eec834cef52_31 (e : Evidence) :
    review check_8eec834cef52_31 e = .recorded ↔ e.scope check_8eec834cef52_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8eec834cef52_31 e = .yes ∧ e.record check_8eec834cef52_31.action = .yes ∧
      e.follows check_8eec834cef52_31.basis check_8eec834cef52_31.action = .yes :=
  recorded_iff check_8eec834cef52_31 e
example : tests check_8eec834cef52_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第五条（节选）　县级以上地方各级人民代表大会专门委员会、常务委员会其他工作机构（以下称相关专工委）依据各自职责，负责对有关规范性文件开展同步审查等工作。
授权范围和办理记录
-/
def check_7247cfc6f78e_5 : Rule :=
  ⟨"县级以上地方各级人民代表大会专门委员会、常务委员会其他工作机构（以下称相关专工委）", .authorization, "依据各自职责", "负责对有关规范性文件开展同步审查等工作"⟩
theorem rule_7247cfc6f78e_5 (e : Evidence) :
    review check_7247cfc6f78e_5 e = .recorded ↔ e.scope check_7247cfc6f78e_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7247cfc6f78e_5 e = .yes ∧ e.record check_7247cfc6f78e_5.action = .yes ∧
      e.follows check_7247cfc6f78e_5.basis check_7247cfc6f78e_5.action = .yes :=
  recorded_iff check_7247cfc6f78e_5 e
example : tests check_7247cfc6f78e_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第二十七条（节选）　县（市、区）人民政府移民管理机构按照年度计划编制要求，会同规划设计单位和综合监理单位编制年度计划方案，并逐级报送签订移民安置协议的地方人民政府或者其委托的移民管理机构。
明示办理依据和办理记录
-/
def check_eec87d4dc73c_27 : Rule :=
  ⟨"县（市、区）人民政府移民管理机构", .standard, "按照年度计划", "编制要求，会同规划设计单位和综合监理单位编制年度计划方案，并逐级报送签订移民安置协议的地方人民政府或者其委托的移民管理机构"⟩
theorem rule_eec87d4dc73c_27 (e : Evidence) :
    review check_eec87d4dc73c_27 e = .recorded ↔ e.scope check_eec87d4dc73c_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eec87d4dc73c_27 e = .yes ∧ e.record check_eec87d4dc73c_27.action = .yes ∧
      e.follows check_eec87d4dc73c_27.basis check_eec87d4dc73c_27.action = .yes :=
  recorded_iff check_eec87d4dc73c_27 e
example : tests check_eec87d4dc73c_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第五十三条（节选）　县级以上地方人民政府及其移民管理机构、相关部门按照职责对移民工作和资金使用全过程实行监督、稽察、审计等。
授权范围和办理记录
-/
def check_eec87d4dc73c_53 : Rule :=
  ⟨"县级以上地方人民政府及其移民管理机构、相关部门", .authorization, "按照职责", "对移民工作和资金使用全过程实行监督、稽察、审计等"⟩
theorem rule_eec87d4dc73c_53 (e : Evidence) :
    review check_eec87d4dc73c_53 e = .recorded ↔ e.scope check_eec87d4dc73c_53.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eec87d4dc73c_53 e = .yes ∧ e.record check_eec87d4dc73c_53.action = .yes ∧
      e.follows check_eec87d4dc73c_53.basis check_eec87d4dc73c_53.action = .yes :=
  recorded_iff check_eec87d4dc73c_53 e
example : tests check_eec87d4dc73c_53 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第九条（节选）　县级以上林业主管部门根据天然林保护规划制定总体设计，报上一级林业主管部门审批。
明示办理依据和办理记录
-/
def check_0b15e21c1158_9 : Rule :=
  ⟨"县级以上林业主管部门", .standard, "根据天然林保护规划", "制定总体设计，报上一级林业主管部门审批"⟩
theorem rule_0b15e21c1158_9 (e : Evidence) :
    review check_0b15e21c1158_9 e = .recorded ↔ e.scope check_0b15e21c1158_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0b15e21c1158_9 e = .yes ∧ e.record check_0b15e21c1158_9.action = .yes ∧
      e.follows check_0b15e21c1158_9.basis check_0b15e21c1158_9.action = .yes :=
  recorded_iff check_0b15e21c1158_9 e
example : tests check_0b15e21c1158_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第三十五条（节选）　中央驻川部门（机构）的政务服务事项进入所在地人民政府政务服务中心集中受理、办理的，依照本条例执行。
明示办理依据和办理记录
-/
def check_30b9508c6962_35 : Rule :=
  ⟨"中央驻川部门（机构）的政务服务事项进入所在地人民政府政务服务中心集中受理、办理的，", .standard, "依照本条例", "执行"⟩
theorem rule_30b9508c6962_35 (e : Evidence) :
    review check_30b9508c6962_35 e = .recorded ↔ e.scope check_30b9508c6962_35.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_30b9508c6962_35 e = .yes ∧ e.record check_30b9508c6962_35.action = .yes ∧
      e.follows check_30b9508c6962_35.basis check_30b9508c6962_35.action = .yes :=
  recorded_iff check_30b9508c6962_35 e
example : tests check_30b9508c6962_35 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第九十七条（节选）　乡（镇）人民政府、街道办事处按照一人一档要求建立档案，实行动态管理、精准施策。
明示办理依据和办理记录
-/
def check_fc14fff78fca_97 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", .standard, "按照一人一档要求", "建立档案，实行动态管理、精准施策"⟩
theorem rule_fc14fff78fca_97 (e : Evidence) :
    review check_fc14fff78fca_97 e = .recorded ↔ e.scope check_fc14fff78fca_97.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fc14fff78fca_97 e = .yes ∧ e.record check_fc14fff78fca_97.action = .yes ∧
      e.follows check_fc14fff78fca_97.basis check_fc14fff78fca_97.action = .yes :=
  recorded_iff check_fc14fff78fca_97 e
example : tests check_fc14fff78fca_97 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第八条（节选）　机关运行所需经费由财政性资金予以保障，按照事权、财权相统一的原则实行预算管理。
明示办理依据和办理记录
-/
def check_95d83ec817d1_8 : Rule :=
  ⟨"机关运行所需经费由财政性资金予以保障，", .standard, "按照事权、财权相统一的原则", "实行预算管理"⟩
theorem rule_95d83ec817d1_8 (e : Evidence) :
    review check_95d83ec817d1_8 e = .recorded ↔ e.scope check_95d83ec817d1_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_95d83ec817d1_8 e = .yes ∧ e.record check_95d83ec817d1_8.action = .yes ∧
      e.follows check_95d83ec817d1_8.basis check_95d83ec817d1_8.action = .yes :=
  recorded_iff check_95d83ec817d1_8 e
example : tests check_95d83ec817d1_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第二十条（节选）　村民委员会依据本村实际，指导、监督村民小组实行组务公开。
所据情况和办理记录
-/
def check_818dbe345820_20 : Rule :=
  ⟨"村民委员会", .circumstance, "依据本村实际", "指导、监督村民小组实行组务公开"⟩
theorem rule_818dbe345820_20 (e : Evidence) :
    review check_818dbe345820_20 e = .recorded ↔ e.scope check_818dbe345820_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_818dbe345820_20 e = .yes ∧ e.record check_818dbe345820_20.action = .yes ∧
      e.follows check_818dbe345820_20.basis check_818dbe345820_20.action = .yes :=
  recorded_iff check_818dbe345820_20 e
example : tests check_818dbe345820_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第二条（节选）　四川省所辖自治州、自治县的人民代表大会依照当地民族的政治、经济、社会和文化的特点，制定自治条例和单行条例。
所据情况和办理记录
-/
def check_b079fe003397_2 : Rule :=
  ⟨"四川省所辖自治州、自治县的人民代表大会", .circumstance, "依照当地民族的政治、经济、社会和文化的特点", "制定自治条例和单行条例"⟩
theorem rule_b079fe003397_2 (e : Evidence) :
    review check_b079fe003397_2 e = .recorded ↔ e.scope check_b079fe003397_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b079fe003397_2 e = .yes ∧ e.record check_b079fe003397_2.action = .yes ∧
      e.follows check_b079fe003397_2.basis check_b079fe003397_2.action = .yes :=
  recorded_iff check_b079fe003397_2 e
example : tests check_b079fe003397_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第三十九条（节选）　县级以上地方各级人民政府按照分级管理的原则组织实施取水许可制度。
明示办理依据和办理记录
-/
def check_f870708159c4_39 : Rule :=
  ⟨"县级以上地方各级人民政府", .standard, "按照分级管理的原则", "组织实施取水许可制度"⟩
theorem rule_f870708159c4_39 (e : Evidence) :
    review check_f870708159c4_39 e = .recorded ↔ e.scope check_f870708159c4_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f870708159c4_39 e = .yes ∧ e.record check_f870708159c4_39.action = .yes ∧
      e.follows check_f870708159c4_39.basis check_f870708159c4_39.action = .yes :=
  recorded_iff check_f870708159c4_39 e
example : tests check_f870708159c4_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第十二条（节选）　县级以上总河长办公室根据需要确定相关部门作为联络员单位，协助本级河湖长开展相关工作。
所据情况和办理记录
-/
def check_f73a5d331b4b_12 : Rule :=
  ⟨"县级以上总河长办公室", .circumstance, "根据需要", "确定相关部门作为联络员单位，协助本级河湖长开展相关工作"⟩
theorem rule_f73a5d331b4b_12 (e : Evidence) :
    review check_f73a5d331b4b_12 e = .recorded ↔ e.scope check_f73a5d331b4b_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f73a5d331b4b_12 e = .yes ∧ e.record check_f73a5d331b4b_12.action = .yes ∧
      e.follows check_f73a5d331b4b_12.basis check_f73a5d331b4b_12.action = .yes :=
  recorded_iff check_f73a5d331b4b_12 e
example : tests check_f73a5d331b4b_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第六十四条（节选）　县级以上地方人民政府负有环境保护监督管理职责的部门，根据各自职责对工业噪声、建筑施工噪声、交通运输噪声、社会生活噪声污染防治实施监督管理。
授权范围和办理记录
-/
def check_e344322d1fe5_64 : Rule :=
  ⟨"县级以上地方人民政府负有环境保护监督管理职责的部门，", .authorization, "根据各自职责", "对工业噪声、建筑施工噪声、交通运输噪声、社会生活噪声污染防治实施监督管理"⟩
theorem rule_e344322d1fe5_64 (e : Evidence) :
    review check_e344322d1fe5_64 e = .recorded ↔ e.scope check_e344322d1fe5_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e344322d1fe5_64 e = .yes ∧ e.record check_e344322d1fe5_64.action = .yes ∧
      e.follows check_e344322d1fe5_64.basis check_e344322d1fe5_64.action = .yes :=
  recorded_iff check_e344322d1fe5_64 e
example : tests check_e344322d1fe5_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第八条（节选）　社会保障卡按照有关规定作为办理公共服务、政务服务等事项的有效身份凭证。
明示办理依据和办理记录
-/
def check_8b2d32049fc0_8 : Rule :=
  ⟨"社会保障卡", .standard, "按照有关规定", "作为办理公共服务、政务服务等事项的有效身份凭证"⟩
theorem rule_8b2d32049fc0_8 (e : Evidence) :
    review check_8b2d32049fc0_8 e = .recorded ↔ e.scope check_8b2d32049fc0_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8b2d32049fc0_8 e = .yes ∧ e.record check_8b2d32049fc0_8.action = .yes ∧
      e.follows check_8b2d32049fc0_8.basis check_8b2d32049fc0_8.action = .yes :=
  recorded_iff check_8b2d32049fc0_8 e
example : tests check_8b2d32049fc0_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第三十八条（节选）　地方各级人民政府根据实际需要，支持红十字会承担与其职责相关的政府公共服务职能，推动红十字事业可持续发展。
所据情况和办理记录
-/
def check_1228c84fcc44_38 : Rule :=
  ⟨"地方各级人民政府", .circumstance, "根据实际需要", "支持红十字会承担与其职责相关的政府公共服务职能，推动红十字事业可持续发展"⟩
theorem rule_1228c84fcc44_38 (e : Evidence) :
    review check_1228c84fcc44_38 e = .recorded ↔ e.scope check_1228c84fcc44_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1228c84fcc44_38 e = .yes ∧ e.record check_1228c84fcc44_38.action = .yes ∧
      e.follows check_1228c84fcc44_38.basis check_1228c84fcc44_38.action = .yes :=
  recorded_iff check_1228c84fcc44_38 e
example : tests check_1228c84fcc44_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第十一条（节选）　县级以上地方各级人民政府各工作部门和行业主管部门根据各自的职责和统计任务的需要，设置综合统计机构，配置统计人员并指定统计负责人，在当地人民政府统计机构的指导下负责本部门、行业的统计工作。
所据情况和办理记录
-/
def check_931a7814ace7_11 : Rule :=
  ⟨"县级以上地方各级人民政府各工作部门和行业主管部门", .circumstance, "根据各自的职责和统计任务的需要", "设置综合统计机构，配置统计人员并指定统计负责人，在当地人民政府统计机构的指导下负责本部门、行业的统计工作"⟩
theorem rule_931a7814ace7_11 (e : Evidence) :
    review check_931a7814ace7_11 e = .recorded ↔ e.scope check_931a7814ace7_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_931a7814ace7_11 e = .yes ∧ e.record check_931a7814ace7_11.action = .yes ∧
      e.follows check_931a7814ace7_11.basis check_931a7814ace7_11.action = .yes :=
  recorded_iff check_931a7814ace7_11 e
example : tests check_931a7814ace7_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第二十九条（节选）　对县级以上地方人民政府驻外机构的财会监督，依照本条例执行。
明示办理依据和办理记录
-/
def check_5fe52c96f18d_29 : Rule :=
  ⟨"对县级以上地方人民政府驻外机构的财会监督，", .standard, "依照本条例", "执行"⟩
theorem rule_5fe52c96f18d_29 (e : Evidence) :
    review check_5fe52c96f18d_29 e = .recorded ↔ e.scope check_5fe52c96f18d_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5fe52c96f18d_29 e = .yes ∧ e.record check_5fe52c96f18d_29.action = .yes ∧
      e.follows check_5fe52c96f18d_29.basis check_5fe52c96f18d_29.action = .yes :=
  recorded_iff check_5fe52c96f18d_29 e
example : tests check_5fe52c96f18d_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第三十三条（节选）　县级以上地方人民政府质量监督管理部门、工商行政管理部门、知识产权保护部门按照各自职责分工，负责本行政区域内酒类地理标志产品监督管理，查处伪造、冒用酒类地理标志产品专用标志、专利和商标等侵权行为。
授权范围和办理记录
-/
def check_c970b2b2d406_33 : Rule :=
  ⟨"县级以上地方人民政府质量监督管理部门、工商行政管理部门、知识产权保护部门", .authorization, "按照各自职责分工", "负责本行政区域内酒类地理标志产品监督管理，查处伪造、冒用酒类地理标志产品专用标志、专利和商标等侵权行为"⟩
theorem rule_c970b2b2d406_33 (e : Evidence) :
    review check_c970b2b2d406_33 e = .recorded ↔ e.scope check_c970b2b2d406_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c970b2b2d406_33 e = .yes ∧ e.record check_c970b2b2d406_33.action = .yes ∧
      e.follows check_c970b2b2d406_33.basis check_c970b2b2d406_33.action = .yes :=
  recorded_iff check_c970b2b2d406_33 e
example : tests check_c970b2b2d406_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第三十六条（节选）　风景名胜区管理机构根据法律法规授权或者接受县级以上地方人民政府及有关部门依法委托行使相关行政管理职权。
授权范围和办理记录
-/
def check_176ca4b79cef_36 : Rule :=
  ⟨"风景名胜区管理机构", .authorization, "根据法律法规授权或者接受县级以上地方人民政府及有关部门依法委托", "行使相关行政管理职权"⟩
theorem rule_176ca4b79cef_36 (e : Evidence) :
    review check_176ca4b79cef_36 e = .recorded ↔ e.scope check_176ca4b79cef_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_176ca4b79cef_36 e = .yes ∧ e.record check_176ca4b79cef_36.action = .yes ∧
      e.follows check_176ca4b79cef_36.basis check_176ca4b79cef_36.action = .yes :=
  recorded_iff check_176ca4b79cef_36 e
example : tests check_176ca4b79cef_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第九条（节选）　东部新区管委会根据职责履行东部新区的经济、社会、文化、生态文明建设等行政管理职能。
授权范围和办理记录
-/
def check_422eb1c415b2_9 : Rule :=
  ⟨"东部新区管委会", .authorization, "根据职责", "履行东部新区的经济、社会、文化、生态文明建设等行政管理职能"⟩
theorem rule_422eb1c415b2_9 (e : Evidence) :
    review check_422eb1c415b2_9 e = .recorded ↔ e.scope check_422eb1c415b2_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_422eb1c415b2_9 e = .yes ∧ e.record check_422eb1c415b2_9.action = .yes ∧
      e.follows check_422eb1c415b2_9.basis check_422eb1c415b2_9.action = .yes :=
  recorded_iff check_422eb1c415b2_9 e
example : tests check_422eb1c415b2_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
