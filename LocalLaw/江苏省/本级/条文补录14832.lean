import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第五十七条（节选）　申请国有林地使用权登记，应当提交有批准权的人民政府或者主管部门的批准文件，与地上森林、林木一并登记。
适用语境与履行义务
-/
def check_4b6702646b86_57 : Rule :=
  ⟨"申请国有林地使用权登记", "申请国有林地使用权登记", "", "提交有批准权的人民政府或者主管部门的批准文件，与地上森林、林木一并登记", .duty⟩
theorem rule_4b6702646b86_57 (e : Evidence) :
    review check_4b6702646b86_57 e = outcome check_4b6702646b86_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_57.context = .yes ∧ e.party check_4b6702646b86_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_57.action = .yes ∧ qualification check_4b6702646b86_57 e = .yes :=
  review_iff check_4b6702646b86_57 e
example : tests check_4b6702646b86_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第七条（节选）　广告应当具有可识别性，能够使消费者辨明其为广告。
适用语境与履行义务
-/
def check_48cf6f57df5d_7 : Rule :=
  ⟨"广告", "广告", "", "具有可识别性，能够使消费者辨明其为广告", .duty⟩
theorem rule_48cf6f57df5d_7 (e : Evidence) :
    review check_48cf6f57df5d_7 e = outcome check_48cf6f57df5d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_48cf6f57df5d_7.context = .yes ∧ e.party check_48cf6f57df5d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48cf6f57df5d_7.action = .yes ∧ qualification check_48cf6f57df5d_7 e = .yes :=
  review_iff check_48cf6f57df5d_7 e
example : tests check_48cf6f57df5d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第十二条（节选）　人民法院应当依法惩处各种刑事犯罪分子，通过公开审判对公民进行法制教育。
适用语境与履行义务
-/
def check_04dab6aed38c_12 : Rule :=
  ⟨"人民法院", "人民法院", "", "依法惩处各种刑事犯罪分子，通过公开审判对公民进行法制教育", .duty⟩
theorem rule_04dab6aed38c_12 (e : Evidence) :
    review check_04dab6aed38c_12 e = outcome check_04dab6aed38c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_04dab6aed38c_12.context = .yes ∧ e.party check_04dab6aed38c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04dab6aed38c_12.action = .yes ∧ qualification check_04dab6aed38c_12 e = .yes :=
  review_iff check_04dab6aed38c_12 e
example : tests check_04dab6aed38c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第二十八条（节选）　在统计资料法定保存期限内，政府统计调查对象可以查询其报送的统计资料以及相关信息。
适用语境与选择办理
-/
def check_b2af5621c42d_28 : Rule :=
  ⟨"在统计资料法定保存期限内", "政府统计调查对象", "", "查询其报送的统计资料以及相关信息", .choice⟩
theorem rule_b2af5621c42d_28 (e : Evidence) :
    review check_b2af5621c42d_28 e = outcome check_b2af5621c42d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2af5621c42d_28.context = .yes ∧ e.party check_b2af5621c42d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2af5621c42d_28.action = .yes ∧ qualification check_b2af5621c42d_28 e = .yes :=
  review_iff check_b2af5621c42d_28 e
example : tests check_b2af5621c42d_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第三十七条（节选）　行政机关作出减损当事人合法权益或者增加当事人义务的行政行为前，应当听取当事人的陈述和申辩。
适用语境与履行义务
-/
def check_9058c6e11002_37 : Rule :=
  ⟨"行政机关作出减损当事人合法权益或者增加当事人义务的行政行为前", "行政机关作出减损当事人合法权益或者增加当事人义务的行政行为前", "", "听取当事人的陈述和申辩", .duty⟩
theorem rule_9058c6e11002_37 (e : Evidence) :
    review check_9058c6e11002_37 e = outcome check_9058c6e11002_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9058c6e11002_37.context = .yes ∧ e.party check_9058c6e11002_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9058c6e11002_37.action = .yes ∧ qualification check_9058c6e11002_37 e = .yes :=
  review_iff check_9058c6e11002_37 e
example : tests check_9058c6e11002_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
