import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第十二条（节选）　市自然资源主管部门根据城市总体规划的要求，组织编制城市的控制性详细规划，经本级人民政府批准后，报本级人民代表大会常务委员会和自治区人民政府备案。
经准许或通过后的事项时序
-/
def check_1b8f1ea5abd0_12 : Rule :=
  ⟨"市自然资源主管部门根据城市总体规划的要求，组织编制城市的控制性详细规划，经本级人民政府批准后", .positive, "，报本级人民代表大会常务委员会和自治区人民政府备案"⟩
theorem rule_1b8f1ea5abd0_12 (e : Evidence) :
    review check_1b8f1ea5abd0_12 e = .inOrder ↔ e.scope check_1b8f1ea5abd0_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1b8f1ea5abd0_12.before = .yes ∧ requiredOutcome check_1b8f1ea5abd0_12 e = .yes ∧
      e.secondRecorded check_1b8f1ea5abd0_12.next = .yes ∧ ∃ i j, e.position check_1b8f1ea5abd0_12.before = some i ∧
        e.position check_1b8f1ea5abd0_12.next = some j ∧ i < j :=
  order_iff check_1b8f1ea5abd0_12 e
example : tests check_1b8f1ea5abd0_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第二十七条（节选）　热用户应在采暖期开始前三十日向供热单位提出书面申请，经供热单位同意后，由供热单位采取停暖措施，热用户应当向供热单位按采暖费总额的百分之三十交纳费用。
经准许或通过后的事项时序
-/
def check_7643bc850a98_27 : Rule :=
  ⟨"热用户应在采暖期开始前三十日向供热单位提出书面申请，经供热单位同意后", .positive, "，由供热单位采取停暖措施，热用户应当向供热单位按采暖费总额的百分之三十交纳费用"⟩
theorem rule_7643bc850a98_27 (e : Evidence) :
    review check_7643bc850a98_27 e = .inOrder ↔ e.scope check_7643bc850a98_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_7643bc850a98_27.before = .yes ∧ requiredOutcome check_7643bc850a98_27 e = .yes ∧
      e.secondRecorded check_7643bc850a98_27.next = .yes ∧ ∃ i j, e.position check_7643bc850a98_27.before = some i ∧
        e.position check_7643bc850a98_27.next = some j ∧ i < j :=
  order_iff check_7643bc850a98_27 e
example : tests check_7643bc850a98_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第十九条（节选）　房地产开发项目工程竣工，依照国务院《建设工程质量管理条例》的规定验收合格后，方可交付使用。
经准许或通过后的事项时序
-/
def check_1b968d79ad37_19 : Rule :=
  ⟨"房地产开发项目工程竣工，依照国务院《建设工程质量管理条例》的规定验收合格后", .positive, "，方可交付使用"⟩
theorem rule_1b968d79ad37_19 (e : Evidence) :
    review check_1b968d79ad37_19 e = .inOrder ↔ e.scope check_1b968d79ad37_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1b968d79ad37_19.before = .yes ∧ requiredOutcome check_1b968d79ad37_19 e = .yes ∧
      e.secondRecorded check_1b968d79ad37_19.next = .yes ∧ ∃ i j, e.position check_1b968d79ad37_19.before = some i ∧
        e.position check_1b968d79ad37_19.next = some j ∧ i < j :=
  order_iff check_1b968d79ad37_19 e
example : tests check_1b968d79ad37_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第七条（节选）　青年志愿者组织成立后，应当到上一级青年志愿者组织备案，各级青年志愿者组织开展服务活动应当接受上一级青年志愿者组织的指导和同级共青团组织的管理。
前一环节结束后的事项时序
-/
def check_c05034812ede_7 : Rule :=
  ⟨"青年志愿者组织成立后", .done, "，应当到上一级青年志愿者组织备案，各级青年志愿者组织开展服务活动应当接受上一级青年志愿者组织的指导和同级共青团组织的管理"⟩
theorem rule_c05034812ede_7 (e : Evidence) :
    review check_c05034812ede_7 e = .inOrder ↔ e.scope check_c05034812ede_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c05034812ede_7.before = .yes ∧ requiredOutcome check_c05034812ede_7 e = .yes ∧
      e.secondRecorded check_c05034812ede_7.next = .yes ∧ ∃ i j, e.position check_c05034812ede_7.before = some i ∧
        e.position check_c05034812ede_7.next = some j ∧ i < j :=
  order_iff check_c05034812ede_7 e
example : tests check_c05034812ede_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第十六条（节选）　开发区管委会根据发展需要，经批准后，可设立陆路口岸，在口岸内建立出口加工区、保税物流中心、出口监管仓库和保税仓库等。
经准许或通过后的事项时序
-/
def check_d8d1d272783e_16 : Rule :=
  ⟨"开发区管委会根据发展需要，经批准后", .positive, "，可设立陆路口岸，在口岸内建立出口加工区、保税物流中心、出口监管仓库和保税仓库等"⟩
theorem rule_d8d1d272783e_16 (e : Evidence) :
    review check_d8d1d272783e_16 e = .inOrder ↔ e.scope check_d8d1d272783e_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d8d1d272783e_16.before = .yes ∧ requiredOutcome check_d8d1d272783e_16 e = .yes ∧
      e.secondRecorded check_d8d1d272783e_16.next = .yes ∧ ∃ i j, e.position check_d8d1d272783e_16.before = some i ∧
        e.position check_d8d1d272783e_16.next = some j ∧ i < j :=
  order_iff check_d8d1d272783e_16 e
example : tests check_d8d1d272783e_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
