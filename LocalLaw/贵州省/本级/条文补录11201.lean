import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第七条（节选）　省人大常委会拟讨论涉及重大体制、重大政策调整和重大创新举措等的决议、决定草案，应当报请省委同意后，按照法定程序办理。
经准许或通过后的事项时序
-/
def check_a4ac14d3c07d_7 : Rule :=
  ⟨"省人大常委会拟讨论涉及重大体制、重大政策调整和重大创新举措等的决议、决定草案，应当报请省委同意后", .positive, "，按照法定程序办理"⟩
theorem rule_a4ac14d3c07d_7 (e : Evidence) :
    review check_a4ac14d3c07d_7 e = .inOrder ↔ e.scope check_a4ac14d3c07d_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a4ac14d3c07d_7.before = .yes ∧ requiredOutcome check_a4ac14d3c07d_7 e = .yes ∧
      e.secondRecorded check_a4ac14d3c07d_7.next = .yes ∧ ∃ i j, e.position check_a4ac14d3c07d_7.before = some i ∧
        e.position check_a4ac14d3c07d_7.next = some j ∧ i < j :=
  order_iff check_a4ac14d3c07d_7 e
example : tests check_a4ac14d3c07d_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第四十四条（节选）　报请批准的地方性法规、自治条例和单行条例经批准后，分别由市人民代表大会常务委员会、民族自治地方人民代表大会常务委员会发布公告予以公布。
经准许或通过后的事项时序
-/
def check_3f94a88eb82f_44 : Rule :=
  ⟨"报请批准的地方性法规、自治条例和单行条例经批准后", .positive, "，分别由市人民代表大会常务委员会、民族自治地方人民代表大会常务委员会发布公告予以公布"⟩
theorem rule_3f94a88eb82f_44 (e : Evidence) :
    review check_3f94a88eb82f_44 e = .inOrder ↔ e.scope check_3f94a88eb82f_44.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3f94a88eb82f_44.before = .yes ∧ requiredOutcome check_3f94a88eb82f_44 e = .yes ∧
      e.secondRecorded check_3f94a88eb82f_44.next = .yes ∧ ∃ i j, e.position check_3f94a88eb82f_44.before = some i ∧
        e.position check_3f94a88eb82f_44.next = some j ∧ i < j :=
  order_iff check_3f94a88eb82f_44 e
example : tests check_3f94a88eb82f_44 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第三十四条（节选）　特殊情况下，需要兼任另外一个宗教活动场所主要教职的，应当由该宗教活动场所征得所在地宗教团体同意后，报县级人民政府宗教事务部门，县级人民政府宗教事务部门逐级报省人民政府宗教事务部门备案。
经准许或通过后的事项时序
-/
def check_5ca8e990f689_34 : Rule :=
  ⟨"特殊情况下，需要兼任另外一个宗教活动场所主要教职的，应当由该宗教活动场所征得所在地宗教团体同意后", .positive, "，报县级人民政府宗教事务部门，县级人民政府宗教事务部门逐级报省人民政府宗教事务部门备案"⟩
theorem rule_5ca8e990f689_34 (e : Evidence) :
    review check_5ca8e990f689_34 e = .inOrder ↔ e.scope check_5ca8e990f689_34.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5ca8e990f689_34.before = .yes ∧ requiredOutcome check_5ca8e990f689_34 e = .yes ∧
      e.secondRecorded check_5ca8e990f689_34.next = .yes ∧ ∃ i j, e.position check_5ca8e990f689_34.before = some i ∧
        e.position check_5ca8e990f689_34.next = some j ∧ i < j :=
  order_iff check_5ca8e990f689_34 e
example : tests check_5ca8e990f689_34 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
