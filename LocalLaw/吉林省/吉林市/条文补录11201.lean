import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第九条（节选）　市人防主管部门应根据城市总体规划编制人防工程设施建设规划，经批准后组织实施。
经准许或通过后的事项时序
-/
def check_905357760079_9 : Rule :=
  ⟨"市人防主管部门应根据城市总体规划编制人防工程设施建设规划，经批准后", .positive, "组织实施"⟩
theorem rule_905357760079_9 (e : Evidence) :
    review check_905357760079_9 e = .inOrder ↔ e.scope check_905357760079_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_905357760079_9.before = .yes ∧ requiredOutcome check_905357760079_9 e = .yes ∧
      e.secondRecorded check_905357760079_9.next = .yes ∧ ∃ i j, e.position check_905357760079_9.before = some i ∧
        e.position check_905357760079_9.next = some j ∧ i < j :=
  order_iff check_905357760079_9 e
example : tests check_905357760079_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第四十七条（节选）　本市制定的地方性法规须报省人民代表大会常务委员会批准后发布公告予以公布，并应当在市人民代表大会常务委员会公报、《江城日报》及有关的官方网站上刊登。
经准许或通过后的事项时序
-/
def check_e18200e5f990_47 : Rule :=
  ⟨"本市制定的地方性法规须报省人民代表大会常务委员会批准后", .positive, "发布公告予以公布，并应当在市人民代表大会常务委员会公报、《江城日报》及有关的官方网站上刊登"⟩
theorem rule_e18200e5f990_47 (e : Evidence) :
    review check_e18200e5f990_47 e = .inOrder ↔ e.scope check_e18200e5f990_47.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e18200e5f990_47.before = .yes ∧ requiredOutcome check_e18200e5f990_47 e = .yes ∧
      e.secondRecorded check_e18200e5f990_47.next = .yes ∧ ∃ i j, e.position check_e18200e5f990_47.before = some i ∧
        e.position check_e18200e5f990_47.next = some j ∧ i < j :=
  order_iff check_e18200e5f990_47 e
example : tests check_e18200e5f990_47 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第五十四条（节选）　城市功能照明设施必须经竣工验收合格后，方可交付使用。
经准许或通过后的事项时序
-/
def check_0ecadfda04d0_54 : Rule :=
  ⟨"城市功能照明设施必须经竣工验收合格后", .positive, "，方可交付使用"⟩
theorem rule_0ecadfda04d0_54 (e : Evidence) :
    review check_0ecadfda04d0_54 e = .inOrder ↔ e.scope check_0ecadfda04d0_54.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_0ecadfda04d0_54.before = .yes ∧ requiredOutcome check_0ecadfda04d0_54 e = .yes ∧
      e.secondRecorded check_0ecadfda04d0_54.next = .yes ∧ ∃ i j, e.position check_0ecadfda04d0_54.before = some i ∧
        e.position check_0ecadfda04d0_54.next = some j ∧ i < j :=
  order_iff check_0ecadfda04d0_54 e
example : tests check_0ecadfda04d0_54 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第十三条（节选）　新建的跨堤道路、穿堤涵闸、泵站及埋设的管线等工程设施，必须经河道主管部门验收合格后方可启用，并服从河道主管部门的安全管理。
经准许或通过后的事项时序
-/
def check_1730cf77969b_13 : Rule :=
  ⟨"新建的跨堤道路、穿堤涵闸、泵站及埋设的管线等工程设施，必须经河道主管部门验收合格后", .positive, "方可启用，并服从河道主管部门的安全管理"⟩
theorem rule_1730cf77969b_13 (e : Evidence) :
    review check_1730cf77969b_13 e = .inOrder ↔ e.scope check_1730cf77969b_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1730cf77969b_13.before = .yes ∧ requiredOutcome check_1730cf77969b_13 e = .yes ∧
      e.secondRecorded check_1730cf77969b_13.next = .yes ∧ ∃ i j, e.position check_1730cf77969b_13.before = some i ∧
        e.position check_1730cf77969b_13.next = some j ∧ i < j :=
  order_iff check_1730cf77969b_13 e
example : tests check_1730cf77969b_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
