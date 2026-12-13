import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第十四条（节选）　倡导和遵守下列旅游行为：（一）尊重旅游地历史文化传统、民族风俗习惯、礼仪禁忌；（二）爱护文物古迹、风景名胜、古树名木、旅游设施；（三）在英雄烈士纪念设施保护范围内，不从事有损纪念英雄烈士环境和氛围的活动；（四）爱护旅游资源环境，遵守旅游秩序。
按项核对政策支持
-/
def check_124ce75c09d8_14 : Rule :=
  ⟨"倡导和遵守下列旅游行为：", .support, ["尊重旅游地历史文化传统、民族风俗习惯、礼仪禁忌", "爱护文物古迹、风景名胜、古树名木、旅游设施", "在英雄烈士纪念设施保护范围内，不从事有损纪念英雄烈士环境和氛围的活动", "爱护旅游资源环境，遵守旅游秩序"]⟩
theorem rule_124ce75c09d8_14 (i : Nat) (e : Evidence) :
    review check_124ce75c09d8_14 i e = positive check_124ce75c09d8_14.mode ↔
    e.scope check_124ce75c09d8_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_124ce75c09d8_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_124ce75c09d8_14 i e
example : tests check_124ce75c09d8_14 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第十六条（节选）　倡导和遵守下列树立良好家风的行为：（一）尊老爱幼，弘扬敬老养老和爱幼护幼的传统美德，传承良好家风家教；（二）夫妻和睦，相互尊重，平等相待；（三）教育引导未成年人树立正确的世界观、人生观和价值观，养成良好行为习惯，增强自我保护的意识和能力，理性拒绝文身；（四）家庭成员之间相互尊重，友善关爱，勤俭持家，和谐相处。
按项核对政策支持
-/
def check_124ce75c09d8_16 : Rule :=
  ⟨"倡导和遵守下列树立良好家风的行为：", .support, ["尊老爱幼，弘扬敬老养老和爱幼护幼的传统美德，传承良好家风家教", "夫妻和睦，相互尊重，平等相待", "教育引导未成年人树立正确的世界观、人生观和价值观，养成良好行为习惯，增强自我保护的意识和能力，理性拒绝文身", "家庭成员之间相互尊重，友善关爱，勤俭持家，和谐相处"]⟩
theorem rule_124ce75c09d8_16 (i : Nat) (e : Evidence) :
    review check_124ce75c09d8_16 i e = positive check_124ce75c09d8_16.mode ↔
    e.scope check_124ce75c09d8_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_124ce75c09d8_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_124ce75c09d8_16 i e
example : tests check_124ce75c09d8_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第十七条（节选）　倡导和遵守下列校园文明行为：（一）尊师重教，培育健康向上的校风、教风、学风；（二）关注学生身心健康，引导学生养成良好行为习惯；（三）关爱学生，维护学生合法权益；（四）尊敬师长，爱护同学，助人为乐；（五）维护校园安宁和教学秩序。
按项核对政策支持
-/
def check_124ce75c09d8_17 : Rule :=
  ⟨"倡导和遵守下列校园文明行为：", .support, ["尊师重教，培育健康向上的校风、教风、学风", "关注学生身心健康，引导学生养成良好行为习惯", "关爱学生，维护学生合法权益", "尊敬师长，爱护同学，助人为乐", "维护校园安宁和教学秩序"]⟩
theorem rule_124ce75c09d8_17 (i : Nat) (e : Evidence) :
    review check_124ce75c09d8_17 i e = positive check_124ce75c09d8_17.mode ↔
    e.scope check_124ce75c09d8_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_124ce75c09d8_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_124ce75c09d8_17 i e
example : tests check_124ce75c09d8_17 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第十一条（节选）　在松山战役战场遗址保护范围内从事下列活动，应当经龙陵县文物行政主管部门审核后，依照有关法律、法规的规定报相关主管部门批准：（一）举办游乐、演艺、商品展销等活动；（二）影视拍摄；（三）使用不可移动文物或者保护、纪念、管理设施进行商业经营活动；（四）复制、拓印文物及纪念设施。
按项核对办理要求
-/
def check_43f55ebdc6cc_11 : Rule :=
  ⟨"在松山战役战场遗址保护范围内从事下列活动，应当经龙陵县文物行政主管部门审核后，依照有关法律、法规的规定报相关主管部门批准：", .duty, ["举办游乐、演艺、商品展销等活动", "影视拍摄", "使用不可移动文物或者保护、纪念、管理设施进行商业经营活动", "复制、拓印文物及纪念设施"]⟩
theorem rule_43f55ebdc6cc_11 (i : Nat) (e : Evidence) :
    review check_43f55ebdc6cc_11 i e = positive check_43f55ebdc6cc_11.mode ↔
    e.scope check_43f55ebdc6cc_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43f55ebdc6cc_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_43f55ebdc6cc_11 i e
example : tests check_43f55ebdc6cc_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
