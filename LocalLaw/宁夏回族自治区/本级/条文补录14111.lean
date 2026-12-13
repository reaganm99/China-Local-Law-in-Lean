import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第二十二条（节选）　在自治区人民代表大会闭会期间，根据主任会议的提请，常务委员会可以作出撤销自治区高级人民法院院长职务的决定，由自治区高级人民法院报经最高人民法院提请全国人大常委会批准后，由常务委员会报自治区人民代表大会备案。
经准许或通过后的事项时序
-/
def check_68a99bfa92ab_22 : Rule :=
  ⟨"在自治区人民代表大会闭会期间，根据主任会议的提请，常务委员会可以作出撤销自治区高级人民法院院长职务的决定，由自治区高级人民法院报经最高人民法院提请全国人大常委会批准后", .positive, "，由常务委员会报自治区人民代表大会备案"⟩
theorem rule_68a99bfa92ab_22 (e : Evidence) :
    review check_68a99bfa92ab_22 e = .inOrder ↔ e.scope check_68a99bfa92ab_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_68a99bfa92ab_22.before = .yes ∧ requiredOutcome check_68a99bfa92ab_22 e = .yes ∧
      e.secondRecorded check_68a99bfa92ab_22.next = .yes ∧ ∃ i j, e.position check_68a99bfa92ab_22.before = some i ∧
        e.position check_68a99bfa92ab_22.next = some j ∧ i < j :=
  order_iff check_68a99bfa92ab_22 e
example : tests check_68a99bfa92ab_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第二十四条（节选）　房地产开发项目竣工，依照《建设工程质量管理条例》的规定验收合格后，方可交付使用。
经准许或通过后的事项时序
-/
def check_e556c6cd0450_24 : Rule :=
  ⟨"房地产开发项目竣工，依照《建设工程质量管理条例》的规定验收合格后", .positive, "，方可交付使用"⟩
theorem rule_e556c6cd0450_24 (e : Evidence) :
    review check_e556c6cd0450_24 e = .inOrder ↔ e.scope check_e556c6cd0450_24.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e556c6cd0450_24.before = .yes ∧ requiredOutcome check_e556c6cd0450_24 e = .yes ∧
      e.secondRecorded check_e556c6cd0450_24.next = .yes ∧ ∃ i j, e.position check_e556c6cd0450_24.before = some i ∧
        e.position check_e556c6cd0450_24.next = some j ∧ i < j :=
  order_iff check_e556c6cd0450_24 e
example : tests check_e556c6cd0450_24 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第十条（节选）　设区的市、县（市、区）人民政府根据国家和自治区相关要求，拟订生态保护红线划定方案，报自治区人民政府审定后提请国务院批准。
前一环节结束后的事项时序
-/
def check_b3316b2921b1_10 : Rule :=
  ⟨"设区的市、县（市、区）人民政府根据国家和自治区相关要求，拟订生态保护红线划定方案，报自治区人民政府审定后", .done, "提请国务院批准"⟩
theorem rule_b3316b2921b1_10 (e : Evidence) :
    review check_b3316b2921b1_10 e = .inOrder ↔ e.scope check_b3316b2921b1_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b3316b2921b1_10.before = .yes ∧ requiredOutcome check_b3316b2921b1_10 e = .yes ∧
      e.secondRecorded check_b3316b2921b1_10.next = .yes ∧ ∃ i j, e.position check_b3316b2921b1_10.before = some i ∧
        e.position check_b3316b2921b1_10.next = some j ∧ i < j :=
  order_iff check_b3316b2921b1_10 e
example : tests check_b3316b2921b1_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
