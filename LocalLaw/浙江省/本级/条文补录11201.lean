import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第十八条（节选）　省人民代表大会主席团交付常务委员会审议的议案，由专门委员会审议、提出报告后，再由主任会议提交常务委员会会议审议。
前一环节结束后的事项时序
-/
def check_47248d851c8c_18 : Rule :=
  ⟨"省人民代表大会主席团交付常务委员会审议的议案，由专门委员会审议、提出报告后", .done, "，再由主任会议提交常务委员会会议审议"⟩
theorem rule_47248d851c8c_18 (e : Evidence) :
    review check_47248d851c8c_18 e = .inOrder ↔ e.scope check_47248d851c8c_18.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_47248d851c8c_18.before = .yes ∧ requiredOutcome check_47248d851c8c_18 e = .yes ∧
      e.secondRecorded check_47248d851c8c_18.next = .yes ∧ ∃ i j, e.position check_47248d851c8c_18.before = some i ∧
        e.position check_47248d851c8c_18.next = some j ∧ i < j :=
  order_iff check_47248d851c8c_18 e
example : tests check_47248d851c8c_18 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第十六条（节选）　本省定价目录由省价格主管部门按照中央定价目录规定的定价权限和具体适用范围制定，经省人民政府审核同意，报国务院价格主管部门审定后公布。
前一环节结束后的事项时序
-/
def check_f86e7cb33047_16 : Rule :=
  ⟨"本省定价目录由省价格主管部门按照中央定价目录规定的定价权限和具体适用范围制定，经省人民政府审核同意，报国务院价格主管部门审定后", .done, "公布"⟩
theorem rule_f86e7cb33047_16 (e : Evidence) :
    review check_f86e7cb33047_16 e = .inOrder ↔ e.scope check_f86e7cb33047_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f86e7cb33047_16.before = .yes ∧ requiredOutcome check_f86e7cb33047_16 e = .yes ∧
      e.secondRecorded check_f86e7cb33047_16.next = .yes ∧ ∃ i j, e.position check_f86e7cb33047_16.before = some i ∧
        e.position check_f86e7cb33047_16.next = some j ∧ i < j :=
  order_iff check_f86e7cb33047_16 e
example : tests check_f86e7cb33047_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第十四条（节选）　实行告知承诺制的行政许可事项的具体范围，由省人民政府有关部门根据本行业、领域的实际情况拟定，报省人民政府批准后向社会公布。
经准许或通过后的事项时序
-/
def check_75335300d542_14 : Rule :=
  ⟨"实行告知承诺制的行政许可事项的具体范围，由省人民政府有关部门根据本行业、领域的实际情况拟定，报省人民政府批准后", .positive, "向社会公布"⟩
theorem rule_75335300d542_14 (e : Evidence) :
    review check_75335300d542_14 e = .inOrder ↔ e.scope check_75335300d542_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_75335300d542_14.before = .yes ∧ requiredOutcome check_75335300d542_14 e = .yes ∧
      e.secondRecorded check_75335300d542_14.next = .yes ∧ ∃ i j, e.position check_75335300d542_14.before = some i ∧
        e.position check_75335300d542_14.next = some j ∧ i < j :=
  order_iff check_75335300d542_14 e
example : tests check_75335300d542_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第十四条（节选）　县（市、区）国土资源主管部门根据本级土地整治规划、当地经济社会发展需要和耕地保护等规定，会同同级发展和改革、财政、水利、农业、林业、城乡规划等部门以及乡（镇）人民政府、街道办事处，拟定土地整治年度计划，报本级人民政府批准后向社会公布。
经准许或通过后的事项时序
-/
def check_0c33a0f57465_14 : Rule :=
  ⟨"县（市、区）国土资源主管部门根据本级土地整治规划、当地经济社会发展需要和耕地保护等规定，会同同级发展和改革、财政、水利、农业、林业、城乡规划等部门以及乡（镇）人民政府、街道办事处，拟定土地整治年度计划，报本级人民政府批准后", .positive, "向社会公布"⟩
theorem rule_0c33a0f57465_14 (e : Evidence) :
    review check_0c33a0f57465_14 e = .inOrder ↔ e.scope check_0c33a0f57465_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_0c33a0f57465_14.before = .yes ∧ requiredOutcome check_0c33a0f57465_14 e = .yes ∧
      e.secondRecorded check_0c33a0f57465_14.next = .yes ∧ ∃ i j, e.position check_0c33a0f57465_14.before = some i ∧
        e.position check_0c33a0f57465_14.next = some j ∧ i < j :=
  order_iff check_0c33a0f57465_14 e
set_option maxRecDepth 4096 in
example : tests check_0c33a0f57465_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第七条（节选）　设区的市的地方性法规须报省人民代表大会常务委员会批准后施行。
经准许或通过后的事项时序
-/
def check_c36d7bfedabb_7 : Rule :=
  ⟨"设区的市的地方性法规须报省人民代表大会常务委员会批准后", .positive, "施行"⟩
theorem rule_c36d7bfedabb_7 (e : Evidence) :
    review check_c36d7bfedabb_7 e = .inOrder ↔ e.scope check_c36d7bfedabb_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c36d7bfedabb_7.before = .yes ∧ requiredOutcome check_c36d7bfedabb_7 e = .yes ∧
      e.secondRecorded check_c36d7bfedabb_7.next = .yes ∧ ∃ i j, e.position check_c36d7bfedabb_7.before = some i ∧
        e.position check_c36d7bfedabb_7.next = some j ∧ i < j :=
  order_iff check_c36d7bfedabb_7 e
example : tests check_c36d7bfedabb_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第九十四条（节选）　设区的市人民代表大会及其常务委员会制定的地方性法规和景宁畲族自治县人民代表大会制定的自治条例、单行条例，分别由设区的市人民代表大会常务委员会和景宁畲族自治县人民代表大会常务委员会解释，并依照本条例第五章的规定报请省人民代表大会常务委员会审查批准后，分别由设区的市人民代表大会常务委员会和景宁畲族自治县人民代表大会常务委员会公布。
经准许或通过后的事项时序
-/
def check_c36d7bfedabb_94 : Rule :=
  ⟨"设区的市人民代表大会及其常务委员会制定的地方性法规和景宁畲族自治县人民代表大会制定的自治条例、单行条例，分别由设区的市人民代表大会常务委员会和景宁畲族自治县人民代表大会常务委员会解释，并依照本条例第五章的规定报请省人民代表大会常务委员会审查批准后", .positive, "，分别由设区的市人民代表大会常务委员会和景宁畲族自治县人民代表大会常务委员会公布"⟩
theorem rule_c36d7bfedabb_94 (e : Evidence) :
    review check_c36d7bfedabb_94 e = .inOrder ↔ e.scope check_c36d7bfedabb_94.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c36d7bfedabb_94.before = .yes ∧ requiredOutcome check_c36d7bfedabb_94 e = .yes ∧
      e.secondRecorded check_c36d7bfedabb_94.next = .yes ∧ ∃ i j, e.position check_c36d7bfedabb_94.before = some i ∧
        e.position check_c36d7bfedabb_94.next = some j ∧ i < j :=
  order_iff check_c36d7bfedabb_94 e
set_option maxRecDepth 4096 in
example : tests check_c36d7bfedabb_94 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第十条（节选）　省宗教团体设立的宗教院校聘用外籍专业人员，应当征得该宗教团体同意后，向省宗教事务部门提出申请。
经准许或通过后的事项时序
-/
def check_438661073c0e_10 : Rule :=
  ⟨"省宗教团体设立的宗教院校聘用外籍专业人员，应当征得该宗教团体同意后", .positive, "，向省宗教事务部门提出申请"⟩
theorem rule_438661073c0e_10 (e : Evidence) :
    review check_438661073c0e_10 e = .inOrder ↔ e.scope check_438661073c0e_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_438661073c0e_10.before = .yes ∧ requiredOutcome check_438661073c0e_10 e = .yes ∧
      e.secondRecorded check_438661073c0e_10.next = .yes ∧ ∃ i j, e.position check_438661073c0e_10.before = some i ∧
        e.position check_438661073c0e_10.next = some j ∧ i < j :=
  order_iff check_438661073c0e_10 e
example : tests check_438661073c0e_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第五十一条（节选）　设立文物商店，需报经省文物行政部门审查批准后，方可开业。
经准许或通过后的事项时序
-/
def check_50e39c7537f2_51 : Rule :=
  ⟨"设立文物商店，需报经省文物行政部门审查批准后", .positive, "，方可开业"⟩
theorem rule_50e39c7537f2_51 (e : Evidence) :
    review check_50e39c7537f2_51 e = .inOrder ↔ e.scope check_50e39c7537f2_51.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_50e39c7537f2_51.before = .yes ∧ requiredOutcome check_50e39c7537f2_51 e = .yes ∧
      e.secondRecorded check_50e39c7537f2_51.next = .yes ∧ ∃ i j, e.position check_50e39c7537f2_51.before = some i ∧
        e.position check_50e39c7537f2_51.next = some j ∧ i < j :=
  order_iff check_50e39c7537f2_51 e
example : tests check_50e39c7537f2_51 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第十一条（节选）　村民选举委员会不依法履行职责，致使选举工作无法正常进行的，经乡、镇村民委员会选举工作指导机构调查核实，报经县（市、区）村民委员会选举工作指导机构批准后，按本办法第八条规定重新产生村民选举委员会。
经准许或通过后的事项时序
-/
def check_0a37f9b61e1a_11 : Rule :=
  ⟨"村民选举委员会不依法履行职责，致使选举工作无法正常进行的，经乡、镇村民委员会选举工作指导机构调查核实，报经县（市、区）村民委员会选举工作指导机构批准后", .positive, "，按本办法第八条规定重新产生村民选举委员会"⟩
theorem rule_0a37f9b61e1a_11 (e : Evidence) :
    review check_0a37f9b61e1a_11 e = .inOrder ↔ e.scope check_0a37f9b61e1a_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_0a37f9b61e1a_11.before = .yes ∧ requiredOutcome check_0a37f9b61e1a_11 e = .yes ∧
      e.secondRecorded check_0a37f9b61e1a_11.next = .yes ∧ ∃ i j, e.position check_0a37f9b61e1a_11.before = some i ∧
        e.position check_0a37f9b61e1a_11.next = some j ∧ i < j :=
  order_iff check_0a37f9b61e1a_11 e
example : tests check_0a37f9b61e1a_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第十九条（节选）　社管会可以根据社员与本社集体财产关系提出收益分配的具体方案，经本社社员（代表）大会表决通过并报县级人民政府农业农村主管部门和乡镇人民政府备案后实施。
前一环节结束后的事项时序
-/
def check_edb23f184acc_19 : Rule :=
  ⟨"社管会可以根据社员与本社集体财产关系提出收益分配的具体方案，经本社社员（代表）大会表决通过并报县级人民政府农业农村主管部门和乡镇人民政府备案后", .done, "实施"⟩
theorem rule_edb23f184acc_19 (e : Evidence) :
    review check_edb23f184acc_19 e = .inOrder ↔ e.scope check_edb23f184acc_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_edb23f184acc_19.before = .yes ∧ requiredOutcome check_edb23f184acc_19 e = .yes ∧
      e.secondRecorded check_edb23f184acc_19.next = .yes ∧ ∃ i j, e.position check_edb23f184acc_19.before = some i ∧
        e.position check_edb23f184acc_19.next = some j ∧ i < j :=
  order_iff check_edb23f184acc_19 e
example : tests check_edb23f184acc_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第十三条（节选）　县级以上气象主管机构根据防灾减灾需要制定人工影响天气作业方案，经本级人民政府批准后，组织实施人工影响天气作业。
经准许或通过后的事项时序
-/
def check_97c2d006f5e4_13 : Rule :=
  ⟨"县级以上气象主管机构根据防灾减灾需要制定人工影响天气作业方案，经本级人民政府批准后", .positive, "，组织实施人工影响天气作业"⟩
theorem rule_97c2d006f5e4_13 (e : Evidence) :
    review check_97c2d006f5e4_13 e = .inOrder ↔ e.scope check_97c2d006f5e4_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_97c2d006f5e4_13.before = .yes ∧ requiredOutcome check_97c2d006f5e4_13 e = .yes ∧
      e.secondRecorded check_97c2d006f5e4_13.next = .yes ∧ ∃ i j, e.position check_97c2d006f5e4_13.before = some i ∧
        e.position check_97c2d006f5e4_13.next = some j ∧ i < j :=
  order_iff check_97c2d006f5e4_13 e
example : tests check_97c2d006f5e4_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第二十一条（节选）　限制开采年产量二十万吨以下用作普通建筑材料的砂、石、粘土矿产资源，确需开采的，由县级地质矿产主管部门报市（地）地质矿产主管部门审核，省地质矿产主管部门批准后，方可登记并颁发采矿许可证。
经准许或通过后的事项时序
-/
def check_92bb65534183_21 : Rule :=
  ⟨"限制开采年产量二十万吨以下用作普通建筑材料的砂、石、粘土矿产资源，确需开采的，由县级地质矿产主管部门报市（地）地质矿产主管部门审核，省地质矿产主管部门批准后", .positive, "，方可登记并颁发采矿许可证"⟩
theorem rule_92bb65534183_21 (e : Evidence) :
    review check_92bb65534183_21 e = .inOrder ↔ e.scope check_92bb65534183_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_92bb65534183_21.before = .yes ∧ requiredOutcome check_92bb65534183_21 e = .yes ∧
      e.secondRecorded check_92bb65534183_21.next = .yes ∧ ∃ i j, e.position check_92bb65534183_21.before = some i ∧
        e.position check_92bb65534183_21.next = some j ∧ i < j :=
  order_iff check_92bb65534183_21 e
example : tests check_92bb65534183_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
