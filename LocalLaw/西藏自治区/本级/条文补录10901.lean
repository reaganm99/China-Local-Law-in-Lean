import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第九条（节选）　自治区人民代表大会常务委员会主任会议根据自治区人民代表大会常务委员会当年的工作计划安排专项工作评议，常务委员会办事机构在实施评议前两个月将评议的内容、时间和要求书面通知被评议单位。
明示办理依据和办理记录
-/
def check_015693da6be6_9 : Rule :=
  ⟨"自治区人民代表大会常务委员会主任会议", .standard, "根据自治区人民代表大会常务委员会当年的工作计划", "安排专项工作评议，常务委员会办事机构在实施评议前两个月将评议的内容、时间和要求书面通知被评议单位"⟩
theorem rule_015693da6be6_9 (e : Evidence) :
    review check_015693da6be6_9 e = .recorded ↔ e.scope check_015693da6be6_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_015693da6be6_9 e = .yes ∧ e.record check_015693da6be6_9.action = .yes ∧
      e.follows check_015693da6be6_9.basis check_015693da6be6_9.action = .yes :=
  recorded_iff check_015693da6be6_9 e
example : tests check_015693da6be6_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第十三条（节选）　乡镇（街道）、企（事）业单位、社会团体或者其他组织根据需要设立人民调解委员会。
所据情况和办理记录
-/
def check_396b79cd5006_13 : Rule :=
  ⟨"乡镇（街道）、企（事）业单位、社会团体或者其他组织", .circumstance, "根据需要", "设立人民调解委员会"⟩
theorem rule_396b79cd5006_13 (e : Evidence) :
    review check_396b79cd5006_13 e = .recorded ↔ e.scope check_396b79cd5006_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_396b79cd5006_13 e = .yes ∧ e.record check_396b79cd5006_13.action = .yes ∧
      e.follows check_396b79cd5006_13.basis check_396b79cd5006_13.action = .yes :=
  recorded_iff check_396b79cd5006_13 e
example : tests check_396b79cd5006_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第二十一条（节选）　自治区各级人民政府、人民法院、人民检察院应各自根据本条例的原则制定接受本级人民代表大会常务委员会监督的办法。
明示办理依据和办理记录
-/
def check_89497bbd3ef3_21 : Rule :=
  ⟨"自治区各级人民政府、人民法院、人民检察院应各自", .standard, "根据本条例的原则", "制定接受本级人民代表大会常务委员会监督的办法"⟩
theorem rule_89497bbd3ef3_21 (e : Evidence) :
    review check_89497bbd3ef3_21 e = .recorded ↔ e.scope check_89497bbd3ef3_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_89497bbd3ef3_21 e = .yes ∧ e.record check_89497bbd3ef3_21.action = .yes ∧
      e.follows check_89497bbd3ef3_21.basis check_89497bbd3ef3_21.action = .yes :=
  recorded_iff check_89497bbd3ef3_21 e
example : tests check_89497bbd3ef3_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第十一条（节选）　乡、民族乡、镇的人民代表大会主席、副主席根据主席团的安排，组织本级人民代表大会代表开展闭会期间的活动。
明示办理依据和办理记录
-/
def check_0dd80e945d31_11 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会主席、副主席", .standard, "根据主席团的安排", "组织本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_0dd80e945d31_11 (e : Evidence) :
    review check_0dd80e945d31_11 e = .recorded ↔ e.scope check_0dd80e945d31_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0dd80e945d31_11 e = .yes ∧ e.record check_0dd80e945d31_11.action = .yes ∧
      e.follows check_0dd80e945d31_11.basis check_0dd80e945d31_11.action = .yes :=
  recorded_iff check_0dd80e945d31_11 e
example : tests check_0dd80e945d31_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第二十一条（节选）　代表活动经费，由县级以上的各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，根据实际需要提出计划，列入本级财政预算予以保障，专款专用。
所据情况和办理记录
-/
def check_0dd80e945d31_21 : Rule :=
  ⟨"代表活动经费，由县级以上的各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，", .circumstance, "根据实际需要", "提出计划，列入本级财政预算予以保障，专款专用"⟩
theorem rule_0dd80e945d31_21 (e : Evidence) :
    review check_0dd80e945d31_21 e = .recorded ↔ e.scope check_0dd80e945d31_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0dd80e945d31_21 e = .yes ∧ e.record check_0dd80e945d31_21.action = .yes ∧
      e.follows check_0dd80e945d31_21.basis check_0dd80e945d31_21.action = .yes :=
  recorded_iff check_0dd80e945d31_21 e
example : tests check_0dd80e945d31_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第九条（节选）　自治区人民代表大会常务委员会地区工作委员会根据自治区人民代表大会常务委员会的安排，指导本地区县、乡、民族乡、镇人民代表大会的选举工作。
明示办理依据和办理记录
-/
def check_758e72528b0c_9 : Rule :=
  ⟨"自治区人民代表大会常务委员会地区工作委员会", .standard, "根据自治区人民代表大会常务委员会的安排", "指导本地区县、乡、民族乡、镇人民代表大会的选举工作"⟩
theorem rule_758e72528b0c_9 (e : Evidence) :
    review check_758e72528b0c_9 e = .recorded ↔ e.scope check_758e72528b0c_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_758e72528b0c_9 e = .yes ∧ e.record check_758e72528b0c_9.action = .yes ∧
      e.follows check_758e72528b0c_9.basis check_758e72528b0c_9.action = .yes :=
  recorded_iff check_758e72528b0c_9 e
example : tests check_758e72528b0c_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第二十二条（节选）　自治区依法保护、合理利用青稞等青藏高原种质资源，根据需要建立种质资源库。
所据情况和办理记录
-/
def check_c64de994d8bc_22 : Rule :=
  ⟨"自治区依法保护、合理利用青稞等青藏高原种质资源，", .circumstance, "根据需要", "建立种质资源库"⟩
theorem rule_c64de994d8bc_22 (e : Evidence) :
    review check_c64de994d8bc_22 e = .recorded ↔ e.scope check_c64de994d8bc_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c64de994d8bc_22 e = .yes ∧ e.record check_c64de994d8bc_22.action = .yes ∧
      e.follows check_c64de994d8bc_22.basis check_c64de994d8bc_22.action = .yes :=
  recorded_iff check_c64de994d8bc_22 e
example : tests check_c64de994d8bc_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第五十七条（节选）　国有农、林、牧场依照本办法对其范围内的草原进行管理和建设，并接受当地人民政府草原监督管理机构的监督。
明示办理依据和办理记录
-/
def check_8d22e6f31869_57 : Rule :=
  ⟨"国有农、林、牧场", .standard, "依照本办法", "对其范围内的草原进行管理和建设，并接受当地人民政府草原监督管理机构的监督"⟩
theorem rule_8d22e6f31869_57 (e : Evidence) :
    review check_8d22e6f31869_57 e = .recorded ↔ e.scope check_8d22e6f31869_57.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8d22e6f31869_57 e = .yes ∧ e.record check_8d22e6f31869_57.action = .yes ∧
      e.follows check_8d22e6f31869_57.basis check_8d22e6f31869_57.action = .yes :=
  recorded_iff check_8d22e6f31869_57 e
example : tests check_8d22e6f31869_57 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第二十条（节选）　村民委员会的选举根据西藏自治区第四届人大常委会第二十四次会议通过的《关于全区暂不实行差额选举实行等额选举的决定》实行等额选举。
明示办理依据和办理记录
-/
def check_86caae73d734_20 : Rule :=
  ⟨"村民委员会的选举", .standard, "根据西藏自治区第四届人大常委会第二十四次会议通过的《关于全区暂不实行差额选举实行等额选举的决定》", "实行等额选举"⟩
theorem rule_86caae73d734_20 (e : Evidence) :
    review check_86caae73d734_20 e = .recorded ↔ e.scope check_86caae73d734_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_86caae73d734_20 e = .yes ∧ e.record check_86caae73d734_20.action = .yes ∧
      e.follows check_86caae73d734_20.basis check_86caae73d734_20.action = .yes :=
  recorded_iff check_86caae73d734_20 e
example : tests check_86caae73d734_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第四条（节选）　法治宣传教育的重点对象，根据全面依法治藏的重点任务确定和调整。
明示办理依据和办理记录
-/
def check_ea614c42eb4b_4 : Rule :=
  ⟨"法治宣传教育的重点对象，", .standard, "根据全面依法治藏的重点任务", "确定和调整"⟩
theorem rule_ea614c42eb4b_4 (e : Evidence) :
    review check_ea614c42eb4b_4 e = .recorded ↔ e.scope check_ea614c42eb4b_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ea614c42eb4b_4 e = .yes ∧ e.record check_ea614c42eb4b_4.action = .yes ∧
      e.follows check_ea614c42eb4b_4.basis check_ea614c42eb4b_4.action = .yes :=
  recorded_iff check_ea614c42eb4b_4 e
example : tests check_ea614c42eb4b_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第六条（节选）　县级以上人民政府根据流动人口服务管理工作需要建立协调机构，负责组织、协调、指导、督促、检查有关部门开展流动人口服务管理工作。
所据情况和办理记录
-/
def check_485bb695aa8b_6 : Rule :=
  ⟨"县级以上人民政府", .circumstance, "根据流动人口服务管理工作需要", "建立协调机构，负责组织、协调、指导、督促、检查有关部门开展流动人口服务管理工作"⟩
theorem rule_485bb695aa8b_6 (e : Evidence) :
    review check_485bb695aa8b_6 e = .recorded ↔ e.scope check_485bb695aa8b_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_485bb695aa8b_6 e = .yes ∧ e.record check_485bb695aa8b_6.action = .yes ∧
      e.follows check_485bb695aa8b_6.basis check_485bb695aa8b_6.action = .yes :=
  recorded_iff check_485bb695aa8b_6 e
example : tests check_485bb695aa8b_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第七十五条（节选）　自治区人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规、自治条例和单行条例草案以及立法工作的意见。
所据情况和办理记录
-/
def check_53969ad9ee78_75 : Rule :=
  ⟨"自治区人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规、自治条例和单行条例草案以及立法工作的意见"⟩
theorem rule_53969ad9ee78_75 (e : Evidence) :
    review check_53969ad9ee78_75 e = .recorded ↔ e.scope check_53969ad9ee78_75.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_53969ad9ee78_75 e = .yes ∧ e.record check_53969ad9ee78_75.action = .yes ∧
      e.follows check_53969ad9ee78_75.basis check_53969ad9ee78_75.action = .yes :=
  recorded_iff check_53969ad9ee78_75 e
example : tests check_53969ad9ee78_75 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第七十七条（节选）　对地方性法规、自治条例和单行条例、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_53969ad9ee78_77 : Rule :=
  ⟨"对地方性法规、自治条例和单行条例、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_53969ad9ee78_77 (e : Evidence) :
    review check_53969ad9ee78_77 e = .recorded ↔ e.scope check_53969ad9ee78_77.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_53969ad9ee78_77 e = .yes ∧ e.record check_53969ad9ee78_77.action = .yes ∧
      e.follows check_53969ad9ee78_77.basis check_53969ad9ee78_77.action = .yes :=
  recorded_iff check_53969ad9ee78_77 e
example : tests check_53969ad9ee78_77 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
