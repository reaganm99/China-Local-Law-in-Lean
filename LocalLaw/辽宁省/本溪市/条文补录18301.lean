import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第十六条（节选）　新建、扩建、改建商住两用建筑的，商用和住宅供水管道须分别铺设，单独计量。
单字义务词与前件与履行记录
-/
def check_2e50890532d3_16 : Rule :=
  ⟨"新建、扩建、改建商住两用建筑的，商用和住宅供水管道", .condition, "须分别铺设，单独计量"⟩
theorem rule_2e50890532d3_16 (e : Evidence) :
    review check_2e50890532d3_16 e = .supports ↔ e.scope check_2e50890532d3_16.lead = .yes ∧
      e.subject check_2e50890532d3_16.lead = .yes ∧ frameMatches check_2e50890532d3_16 e = .yes ∧ e.excepted = .no ∧
      found check_2e50890532d3_16 e true = true ∧ found check_2e50890532d3_16 e false = false :=
  support_iff check_2e50890532d3_16 e
example : tests check_2e50890532d3_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第二十一条（节选）　从事城市公共交通线路运营应依法取得道路运输经营许可证。
单字义务词与主语或事项与履行记录
-/
def check_85417078c8b3_21 : Rule :=
  ⟨"从事城市公共交通线路运营", .subject, "应依法取得道路运输经营许可证"⟩
theorem rule_85417078c8b3_21 (e : Evidence) :
    review check_85417078c8b3_21 e = .supports ↔ e.scope check_85417078c8b3_21.lead = .yes ∧
      e.subject check_85417078c8b3_21.lead = .yes ∧ frameMatches check_85417078c8b3_21 e = .yes ∧ e.excepted = .no ∧
      found check_85417078c8b3_21 e true = true ∧ found check_85417078c8b3_21 e false = false :=
  support_iff check_85417078c8b3_21 e
example : tests check_85417078c8b3_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第五条（节选）　编制城市规划须符合城市实际。
单字义务词与主语或事项与履行记录
-/
def check_2665932de1b0_5 : Rule :=
  ⟨"编制城市规划", .subject, "须符合城市实际"⟩
theorem rule_2665932de1b0_5 (e : Evidence) :
    review check_2665932de1b0_5 e = .supports ↔ e.scope check_2665932de1b0_5.lead = .yes ∧
      e.subject check_2665932de1b0_5.lead = .yes ∧ frameMatches check_2665932de1b0_5 e = .yes ∧ e.excepted = .no ∧
      found check_2665932de1b0_5 e true = true ∧ found check_2665932de1b0_5 e false = false :=
  support_iff check_2665932de1b0_5 e
example : tests check_2665932de1b0_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第十条（节选）　中心市区应在总体规划基础上编制分区规划。
单字义务词与主语或事项与履行记录
-/
def check_2665932de1b0_10 : Rule :=
  ⟨"中心市区", .subject, "应在总体规划基础上编制分区规划"⟩
theorem rule_2665932de1b0_10 (e : Evidence) :
    review check_2665932de1b0_10 e = .supports ↔ e.scope check_2665932de1b0_10.lead = .yes ∧
      e.subject check_2665932de1b0_10.lead = .yes ∧ frameMatches check_2665932de1b0_10 e = .yes ∧ e.excepted = .no ∧
      found check_2665932de1b0_10 e true = true ∧ found check_2665932de1b0_10 e false = false :=
  support_iff check_2665932de1b0_10 e
example : tests check_2665932de1b0_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第二十三条（节选）　城市新区开发和各项建设的选址、定点，应具备可靠的水资源、能源、交通、防灾等条件。
单字义务词与主语或事项与履行记录
-/
def check_2665932de1b0_23 : Rule :=
  ⟨"城市新区开发和各项建设的选址、定点，", .subject, "应具备可靠的水资源、能源、交通、防灾等条件"⟩
theorem rule_2665932de1b0_23 (e : Evidence) :
    review check_2665932de1b0_23 e = .supports ↔ e.scope check_2665932de1b0_23.lead = .yes ∧
      e.subject check_2665932de1b0_23.lead = .yes ∧ frameMatches check_2665932de1b0_23 e = .yes ∧ e.excepted = .no ∧
      found check_2665932de1b0_23 e true = true ∧ found check_2665932de1b0_23 e false = false :=
  support_iff check_2665932de1b0_23 e
example : tests check_2665932de1b0_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第四十条（节选）　管线工程应根据城市规划逐步进行综合改造。
单字义务词与主语或事项与履行记录
-/
def check_2665932de1b0_40 : Rule :=
  ⟨"管线工程", .subject, "应根据城市规划逐步进行综合改造"⟩
theorem rule_2665932de1b0_40 (e : Evidence) :
    review check_2665932de1b0_40 e = .supports ↔ e.scope check_2665932de1b0_40.lead = .yes ∧
      e.subject check_2665932de1b0_40.lead = .yes ∧ frameMatches check_2665932de1b0_40 e = .yes ∧ e.excepted = .no ∧
      found check_2665932de1b0_40 e true = true ∧ found check_2665932de1b0_40 e false = false :=
  support_iff check_2665932de1b0_40 e
example : tests check_2665932de1b0_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第四十二条（节选）　城市规划区内重要建设项目和其他住宅建设工程竣工时，城市规划行政主管部门应进行规划验收。
单字义务词与办理场合与履行记录
-/
def check_2665932de1b0_42 : Rule :=
  ⟨"城市规划区内重要建设项目和其他住宅建设工程竣工时，城市规划行政主管部门", .event, "应进行规划验收"⟩
theorem rule_2665932de1b0_42 (e : Evidence) :
    review check_2665932de1b0_42 e = .supports ↔ e.scope check_2665932de1b0_42.lead = .yes ∧
      e.subject check_2665932de1b0_42.lead = .yes ∧ frameMatches check_2665932de1b0_42 e = .yes ∧ e.excepted = .no ∧
      found check_2665932de1b0_42 e true = true ∧ found check_2665932de1b0_42 e false = false :=
  support_iff check_2665932de1b0_42 e
example : tests check_2665932de1b0_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第十五条（节选）　市科学技术行政部门应根据我市科学技术优势和经济发展需要，确定高新技术重点发展领域，选择重大研究开发项目，组织科学技术力量攻关，推进高新技术商品化、产业化。
单字义务词与主语或事项与履行记录
-/
def check_01507dc4aa16_15 : Rule :=
  ⟨"市科学技术行政部门", .subject, "应根据我市科学技术优势和经济发展需要，确定高新技术重点发展领域，选择重大研究开发项目，组织科学技术力量攻关，推进高新技术商品化、产业化"⟩
theorem rule_01507dc4aa16_15 (e : Evidence) :
    review check_01507dc4aa16_15 e = .supports ↔ e.scope check_01507dc4aa16_15.lead = .yes ∧
      e.subject check_01507dc4aa16_15.lead = .yes ∧ frameMatches check_01507dc4aa16_15 e = .yes ∧ e.excepted = .no ∧
      found check_01507dc4aa16_15 e true = true ∧ found check_01507dc4aa16_15 e false = false :=
  support_iff check_01507dc4aa16_15 e
example : tests check_01507dc4aa16_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第三十五条（节选）　各级人民政府应建立健全科学技术工作者流动制度，允许他们向能充分发挥专长的地方流动，鼓励他们向农村、区街、乡镇企业流动，鼓励引进外地的科学技术人员，并提供必要的工作、生活条件。
单字义务词与主语或事项与履行记录
-/
def check_01507dc4aa16_35 : Rule :=
  ⟨"各级人民政府", .subject, "应建立健全科学技术工作者流动制度，允许他们向能充分发挥专长的地方流动，鼓励他们向农村、区街、乡镇企业流动，鼓励引进外地的科学技术人员，并提供必要的工作、生活条件"⟩
theorem rule_01507dc4aa16_35 (e : Evidence) :
    review check_01507dc4aa16_35 e = .supports ↔ e.scope check_01507dc4aa16_35.lead = .yes ∧
      e.subject check_01507dc4aa16_35.lead = .yes ∧ frameMatches check_01507dc4aa16_35 e = .yes ∧ e.excepted = .no ∧
      found check_01507dc4aa16_35 e true = true ∧ found check_01507dc4aa16_35 e false = false :=
  support_iff check_01507dc4aa16_35 e
example : tests check_01507dc4aa16_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第十八条（节选）　其建设控制地带内进行的工程建设设计方案须经文物行政部门同意、报城乡建设规划部门批准。
单字义务词与主语或事项与履行记录
-/
def check_316188302870_18 : Rule :=
  ⟨"其建设控制地带内进行的工程建设设计方案", .subject, "须经文物行政部门同意、报城乡建设规划部门批准"⟩
theorem rule_316188302870_18 (e : Evidence) :
    review check_316188302870_18 e = .supports ↔ e.scope check_316188302870_18.lead = .yes ∧
      e.subject check_316188302870_18.lead = .yes ∧ frameMatches check_316188302870_18 e = .yes ∧ e.excepted = .no ∧
      found check_316188302870_18 e true = true ∧ found check_316188302870_18 e false = false :=
  support_iff check_316188302870_18 e
example : tests check_316188302870_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
