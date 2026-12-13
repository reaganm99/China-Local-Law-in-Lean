import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第二十四条（节选）　违反本条例第十条规定，设计制作、代理和发布内容不实、证明材料不全的技术商品广告的，由工商行政管理部门依法予以处罚。
同版引条前件
-/
def check_24e467591258_24 : Rule :=
  ⟨⟨"24e467591258", 10, 0, 0⟩, "设计制作、代理和发布内容不实、证明材料不全的技术商品广告的，由工商行政管理部门依法予以处罚"⟩
theorem rule_24e467591258_24 (e : Evidence) :
    review check_24e467591258_24 e = .triggerMatched ↔
      e.basis = check_24e467591258_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_24e467591258_24.remainder = .yes :=
  trigger_iff check_24e467591258_24 e
example : tests check_24e467591258_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第四十九条（节选）　违反本条例第二十六条第二款规定，未经许可从事旅行社业务的，由旅游主管部门依照《辽宁省旅游条例》第四十八条第一款规定予以处罚。
同版引款前件
-/
def check_fbac4d2b03b2_49 : Rule :=
  ⟨⟨"fbac4d2b03b2", 26, 2, 0⟩, "未经许可从事旅行社业务的，由旅游主管部门依照《辽宁省旅游条例》第四十八条第一款规定予以处罚"⟩
theorem rule_fbac4d2b03b2_49 (e : Evidence) :
    review check_fbac4d2b03b2_49 e = .triggerMatched ↔
      e.basis = check_fbac4d2b03b2_49.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_fbac4d2b03b2_49.remainder = .yes :=
  trigger_iff check_fbac4d2b03b2_49 e
example : tests check_fbac4d2b03b2_49 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第五十条（节选）　违反本条例第二十七条第二款规定，旅行社未及时足额支付其临时聘用的导游服务费的，由旅游主管部门依照《中华人民共和国旅游法》第九十六条规定予以处罚。
同版引款前件
-/
def check_fbac4d2b03b2_50 : Rule :=
  ⟨⟨"fbac4d2b03b2", 27, 2, 0⟩, "旅行社未及时足额支付其临时聘用的导游服务费的，由旅游主管部门依照《中华人民共和国旅游法》第九十六条规定予以处罚"⟩
theorem rule_fbac4d2b03b2_50 (e : Evidence) :
    review check_fbac4d2b03b2_50 e = .triggerMatched ↔
      e.basis = check_fbac4d2b03b2_50.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_fbac4d2b03b2_50.remainder = .yes :=
  trigger_iff check_fbac4d2b03b2_50 e
example : tests check_fbac4d2b03b2_50 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第五十五条（节选）　违反本条例第三十四条规定，景区未符合法律、法规规定的条件开放的，由景区主管部门依照《中华人民共和国旅游法》第一百零五条第一款规定予以处罚。
同版引条前件
-/
def check_fbac4d2b03b2_55 : Rule :=
  ⟨⟨"fbac4d2b03b2", 34, 0, 0⟩, "景区未符合法律、法规规定的条件开放的，由景区主管部门依照《中华人民共和国旅游法》第一百零五条第一款规定予以处罚"⟩
theorem rule_fbac4d2b03b2_55 (e : Evidence) :
    review check_fbac4d2b03b2_55 e = .triggerMatched ↔
      e.basis = check_fbac4d2b03b2_55.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_fbac4d2b03b2_55.remainder = .yes :=
  trigger_iff check_fbac4d2b03b2_55 e
example : tests check_fbac4d2b03b2_55 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第五十六条（节选）　违反本条例第三十六条规定，景区在旅游者数量可能达到最大承载量时，未实施旅游者流量控制方案的，由景区主管部门依照《中华人民共和国旅游法》第一百零五条第二款规定予以处罚。
同版引条前件
-/
def check_fbac4d2b03b2_56 : Rule :=
  ⟨⟨"fbac4d2b03b2", 36, 0, 0⟩, "景区在旅游者数量可能达到最大承载量时，未实施旅游者流量控制方案的，由景区主管部门依照《中华人民共和国旅游法》第一百零五条第二款规定予以处罚"⟩
theorem rule_fbac4d2b03b2_56 (e : Evidence) :
    review check_fbac4d2b03b2_56 e = .triggerMatched ↔
      e.basis = check_fbac4d2b03b2_56.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_fbac4d2b03b2_56.remainder = .yes :=
  trigger_iff check_fbac4d2b03b2_56 e
example : tests check_fbac4d2b03b2_56 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
