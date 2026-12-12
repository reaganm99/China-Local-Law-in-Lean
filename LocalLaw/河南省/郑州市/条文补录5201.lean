import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第九条（节选）　会计、出纳应经会计业务培训，并按照国家有关规定取得会计从业资格证书。
单类引用要求核对
-/
def check_ca8aee5d1914_9 : Rule :=
  ⟨"会计、出纳应经会计业务培训，并", "按照国家有关规定", .national, none, "取得会计从业资格证书"⟩
theorem rule_ca8aee5d1914_9 (e : Evidence) :
    review check_ca8aee5d1914_9 e = .conforms ↔ aligned check_ca8aee5d1914_9 e :=
  aligned_iff check_ca8aee5d1914_9 e
example : tests check_ca8aee5d1914_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第十六条（节选）　村民委员会、村民小组应根据国家有关规定，结合当地实际情况，提取公积金、公益金等专用基金。
单类引用要求核对
-/
def check_ca8aee5d1914_16 : Rule :=
  ⟨"村民委员会、村民小组应", "根据国家有关规定", .national, none, "结合当地实际情况，提取公积金、公益金等专用基金"⟩
theorem rule_ca8aee5d1914_16 (e : Evidence) :
    review check_ca8aee5d1914_16 e = .conforms ↔ aligned check_ca8aee5d1914_16 e :=
  aligned_iff check_ca8aee5d1914_16 e
example : tests check_ca8aee5d1914_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第十八条（节选）　编制城乡规划，应当进行生态环境影响评价的，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_61601bbe5521_18 : Rule :=
  ⟨"编制城乡规划，应当进行生态环境影响评价的，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_61601bbe5521_18 (e : Evidence) :
    review check_61601bbe5521_18 e = .conforms ↔ aligned check_61601bbe5521_18 e :=
  aligned_iff check_61601bbe5521_18 e
example : tests check_61601bbe5521_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第五十八条（节选）　在乡、村庄规划区内使用原有宅基地进行住宅建设的，按照省有关规定执行。
单类引用要求核对
-/
def check_61601bbe5521_58 : Rule :=
  ⟨"在乡、村庄规划区内使用原有宅基地进行住宅建设的，", "按照省有关规定", .provincial, none, "执行"⟩
theorem rule_61601bbe5521_58 (e : Evidence) :
    review check_61601bbe5521_58 e = .conforms ↔ aligned check_61601bbe5521_58 e :=
  aligned_iff check_61601bbe5521_58 e
example : tests check_61601bbe5521_58 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第二十三条（节选）　从事城市公共汽车客运经营应当具备的条件，按照国家有关规定执行。
单类引用要求核对
-/
def check_30f08d120002_23 : Rule :=
  ⟨"从事城市公共汽车客运经营应当具备的条件，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_30f08d120002_23 (e : Evidence) :
    review check_30f08d120002_23 e = .conforms ↔ aligned check_30f08d120002_23 e :=
  aligned_iff check_30f08d120002_23 e
example : tests check_30f08d120002_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第十六条（节选）　经批准准予转让的，由受让方到土地管理部门办理国有土地使用权出让手续，并按照国家有关规定缴纳土地使用权出让金；
单类引用要求核对
-/
def check_1f60d6f30c91_16 : Rule :=
  ⟨"经批准准予转让的，由受让方到土地管理部门办理国有土地使用权出让手续，并", "按照国家有关规定", .national, none, "缴纳土地使用权出让金"⟩
theorem rule_1f60d6f30c91_16 (e : Evidence) :
    review check_1f60d6f30c91_16 e = .conforms ↔ aligned check_1f60d6f30c91_16 e :=
  aligned_iff check_1f60d6f30c91_16 e
example : tests check_1f60d6f30c91_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第四条（节选）　基层工会组织职工依照法律规定参加本单位的民主管理和民主监督。
单类引用要求核对
-/
def check_f4fa7755f77a_4 : Rule :=
  ⟨"基层工会组织职工", "依照法律规定", .laws, none, "参加本单位的民主管理和民主监督"⟩
theorem rule_f4fa7755f77a_4 (e : Evidence) :
    review check_f4fa7755f77a_4 e = .conforms ↔ aligned check_f4fa7755f77a_4 e :=
  aligned_iff check_f4fa7755f77a_4 e
example : tests check_f4fa7755f77a_4 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第十五条（节选）　工会依照法律规定，代表职工与企业、事业单位签订劳动合同。
单类引用要求核对
-/
def check_f4fa7755f77a_15 : Rule :=
  ⟨"工会", "依照法律规定", .laws, none, "代表职工与企业、事业单位签订劳动合同"⟩
theorem rule_f4fa7755f77a_15 (e : Evidence) :
    review check_f4fa7755f77a_15 e = .conforms ↔ aligned check_f4fa7755f77a_15 e :=
  aligned_iff check_f4fa7755f77a_15 e
example : tests check_f4fa7755f77a_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第二十条（节选）　工会按照国家有关规定有权参加新建、扩建企业和技术改造工程中的劳动条件和安全、卫生设施的设计审查、竣工验收，政府有关部门应当通知工会参加。
单类引用要求核对
-/
def check_f4fa7755f77a_20 : Rule :=
  ⟨"工会", "按照国家有关规定", .national, none, "有权参加新建、扩建企业和技术改造工程中的劳动条件和安全、卫生设施的设计审查、竣工验收，政府有关部门应当通知工会参加"⟩
theorem rule_f4fa7755f77a_20 (e : Evidence) :
    review check_f4fa7755f77a_20 e = .conforms ↔ aligned check_f4fa7755f77a_20 e :=
  aligned_iff check_f4fa7755f77a_20 e
example : tests check_f4fa7755f77a_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第二十三条（节选）　工会依照国家和省有关规定参加社会保险基金组织，监督社会保险基金的收支和管理。
两类引用要求核对
-/
def check_f4fa7755f77a_23 : Rule :=
  ⟨"工会", "依照国家和省有关规定", .national, (some .provincial), "参加社会保险基金组织，监督社会保险基金的收支和管理"⟩
theorem rule_f4fa7755f77a_23 (e : Evidence) :
    review check_f4fa7755f77a_23 e = .conforms ↔ aligned check_f4fa7755f77a_23 e :=
  aligned_iff check_f4fa7755f77a_23 e
example : tests check_f4fa7755f77a_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第三十一条（节选）　质量保证范围和期限按照国家有关规定执行。
单类引用要求核对
-/
def check_cb80a7714523_31 : Rule :=
  ⟨"质量保证范围和期限", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_cb80a7714523_31 (e : Evidence) :
    review check_cb80a7714523_31 e = .conforms ↔ aligned check_cb80a7714523_31 e :=
  aligned_iff check_cb80a7714523_31 e
example : tests check_cb80a7714523_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第八条（节选）　对在极端天气应对工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_9eb365395497_8 : Rule :=
  ⟨"对在极端天气应对工作中做出突出贡献的单位和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_9eb365395497_8 (e : Evidence) :
    review check_9eb365395497_8 e = .conforms ↔ aligned check_9eb365395497_8 e :=
  aligned_iff check_9eb365395497_8 e
example : tests check_9eb365395497_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第二十一条（节选）　涉案物品价格鉴证机构聘请有关单位和技术人员进行专业技术鉴证的费用，由委托单位按照国家、省有关规定向涉案物品价格鉴证机构缴纳。
两类引用要求核对
-/
def check_0db41c3d6b38_21 : Rule :=
  ⟨"涉案物品价格鉴证机构聘请有关单位和技术人员进行专业技术鉴证的费用，由委托单位", "按照国家、省有关规定", .national, (some .provincial), "向涉案物品价格鉴证机构缴纳"⟩
theorem rule_0db41c3d6b38_21 (e : Evidence) :
    review check_0db41c3d6b38_21 e = .conforms ↔ aligned check_0db41c3d6b38_21 e :=
  aligned_iff check_0db41c3d6b38_21 e
example : tests check_0db41c3d6b38_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第十条（节选）　在湿地保护工作中做出突出贡献的单位、个人，由市、县（市、区）人民政府按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_2f7b9219ebfa_10 : Rule :=
  ⟨"在湿地保护工作中做出突出贡献的单位、个人，由市、县（市、区）人民政府", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_2f7b9219ebfa_10 (e : Evidence) :
    review check_2f7b9219ebfa_10 e = .conforms ↔ aligned check_2f7b9219ebfa_10 e :=
  aligned_iff check_2f7b9219ebfa_10 e
example : tests check_2f7b9219ebfa_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第四十五条（节选）　对国家重要湿地、省级重要湿地的保护和管理，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_2f7b9219ebfa_45 : Rule :=
  ⟨"对国家重要湿地、省级重要湿地的保护和管理，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_2f7b9219ebfa_45 (e : Evidence) :
    review check_2f7b9219ebfa_45 e = .conforms ↔ aligned check_2f7b9219ebfa_45 e :=
  aligned_iff check_2f7b9219ebfa_45 e
example : tests check_2f7b9219ebfa_45 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第十一条（节选）　燃气工程及燃气设施建设资金的筹措，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_c436ee3d9097_11 : Rule :=
  ⟨"燃气工程及燃气设施建设资金的筹措，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_c436ee3d9097_11 (e : Evidence) :
    review check_c436ee3d9097_11 e = .conforms ↔ aligned check_c436ee3d9097_11 e :=
  aligned_iff check_c436ee3d9097_11 e
example : tests check_c436ee3d9097_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第十四条（节选）　发生于《土地管理法》实施以后，依照国家有关规定补办征收手续后，其建筑物占地及其附属用地属国有土地。
单类引用要求核对
-/
def check_3a24525bf72e_14 : Rule :=
  ⟨"发生于《土地管理法》实施以后，", "依照国家有关规定", .national, none, "补办征收手续后，其建筑物占地及其附属用地属国有土地"⟩
theorem rule_3a24525bf72e_14 (e : Evidence) :
    review check_3a24525bf72e_14 e = .conforms ↔ aligned check_3a24525bf72e_14 e :=
  aligned_iff check_3a24525bf72e_14 e
example : tests check_3a24525bf72e_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第二十条（节选）　经有关部门批准，科技先导型企业、高新技术等企业按照国家有关规定，可适当加快固定资产折旧。
单类引用要求核对
-/
def check_f1bcee1d83e9_20 : Rule :=
  ⟨"经有关部门批准，科技先导型企业、高新技术等企业", "按照国家有关规定", .national, none, "可适当加快固定资产折旧"⟩
theorem rule_f1bcee1d83e9_20 (e : Evidence) :
    review check_f1bcee1d83e9_20 e = .conforms ↔ aligned check_f1bcee1d83e9_20 e :=
  aligned_iff check_f1bcee1d83e9_20 e
example : tests check_f1bcee1d83e9_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第二十二条（节选）　按照国家规定，经有关部门批准，企业和技术开发型科研机构可采取股份制、发行债券等形式，面向社会筹集科技资金。
单类引用要求核对
-/
def check_f1bcee1d83e9_22 : Rule :=
  ⟨"", "按照国家规定", .national, none, "经有关部门批准，企业和技术开发型科研机构可采取股份制、发行债券等形式，面向社会筹集科技资金"⟩
theorem rule_f1bcee1d83e9_22 (e : Evidence) :
    review check_f1bcee1d83e9_22 e = .conforms ↔ aligned check_f1bcee1d83e9_22 e :=
  aligned_iff check_f1bcee1d83e9_22 e
example : tests check_f1bcee1d83e9_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第二十三条（节选）　市、县（市）、区人民政府可按照国家有关规定，采取多种途径，筹集科学技术发展基金。
单类引用要求核对
-/
def check_f1bcee1d83e9_23 : Rule :=
  ⟨"市、县（市）、区人民政府可", "按照国家有关规定", .national, none, "采取多种途径，筹集科学技术发展基金"⟩
theorem rule_f1bcee1d83e9_23 (e : Evidence) :
    review check_f1bcee1d83e9_23 e = .conforms ↔ aligned check_f1bcee1d83e9_23 e :=
  aligned_iff check_f1bcee1d83e9_23 e
example : tests check_f1bcee1d83e9_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第二十七条（节选）　对国有科研机构的科学事业费，按照国家和省规定实行分类管理。
两类引用要求核对
-/
def check_f1bcee1d83e9_27 : Rule :=
  ⟨"对国有科研机构的科学事业费，", "按照国家和省规定", .national, (some .provincial), "实行分类管理"⟩
theorem rule_f1bcee1d83e9_27 (e : Evidence) :
    review check_f1bcee1d83e9_27 e = .conforms ↔ aligned check_f1bcee1d83e9_27 e :=
  aligned_iff check_f1bcee1d83e9_27 e
example : tests check_f1bcee1d83e9_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第十条（节选）　对在网格化服务管理工作中成绩突出的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_a143e5bd4fff_10 : Rule :=
  ⟨"对在网格化服务管理工作中成绩突出的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_a143e5bd4fff_10 (e : Evidence) :
    review check_a143e5bd4fff_10 e = .conforms ↔ aligned check_a143e5bd4fff_10 e :=
  aligned_iff check_a143e5bd4fff_10 e
example : tests check_a143e5bd4fff_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
