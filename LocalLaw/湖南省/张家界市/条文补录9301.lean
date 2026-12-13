import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第十条（节选）　农村村民申请住房建设，应当持下列材料向村民委员会提出申请：（一）住房建设审批表;（二）农村宅基地使用承诺书；（三）住房建设工程设计方案或者住房和城乡建设主管部门免费提供的住房建筑设计图；（四）申请人身份证和户口薄。
按项核对办理要求
-/
def check_0116f0dbdeb8_10 : Rule :=
  ⟨"农村村民申请住房建设，应当持下列材料向村民委员会提出申请：", .duty, ["住房建设审批表", "农村宅基地使用承诺书", "住房建设工程设计方案或者住房和城乡建设主管部门免费提供的住房建筑设计图", "申请人身份证和户口薄"]⟩
theorem rule_0116f0dbdeb8_10 (i : Nat) (e : Evidence) :
    review check_0116f0dbdeb8_10 i e = positive check_0116f0dbdeb8_10.mode ↔
    e.scope check_0116f0dbdeb8_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0116f0dbdeb8_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0116f0dbdeb8_10 i e
example : tests check_0116f0dbdeb8_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第十一条（节选）　符合下列条件之一的树木可以纳入名木范畴:(一)国家级领导人、外国政要、文化名人名流所植的树木;(二)分布在名胜古迹、历史园林、宗教场所、名人故居等，与著名历史文化名人或者重大历史事件有关的树木;(三)列入世界自然遗产或者世界文化遗产保护内涵的标志性树木;(四)树木分类中作为模式标本来源的具有重要科学价值的树木;(五)其他具有重要历史、文化、观赏和科学价值或者具有重要纪念意义的树木。
按项核对择一事由
-/
def check_2a9fef91f002_11 : Rule :=
  ⟨"符合下列条件之一的树木可以纳入名木范畴:", .trigger, ["国家级领导人、外国政要、文化名人名流所植的树木", "分布在名胜古迹、历史园林、宗教场所、名人故居等，与著名历史文化名人或者重大历史事件有关的树木", "列入世界自然遗产或者世界文化遗产保护内涵的标志性树木", "树木分类中作为模式标本来源的具有重要科学价值的树木", "其他具有重要历史、文化、观赏和科学价值或者具有重要纪念意义的树木"]⟩
theorem rule_2a9fef91f002_11 (i : Nat) (e : Evidence) :
    review check_2a9fef91f002_11 i e = positive check_2a9fef91f002_11.mode ↔
    e.scope check_2a9fef91f002_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a9fef91f002_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a9fef91f002_11 i e
example : tests check_2a9fef91f002_11 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
