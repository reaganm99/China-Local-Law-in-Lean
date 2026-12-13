import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第十三条（节选）　供热设施的维护、维修、改造、更新等有关责任按照以下规定划分：（一）热源企业厂区以及出墙一米以内的供热设施，由热源企业负责；（二）热源企业出墙一米以外至居民热用户入户阀门的供热设施，由供热企业负责；（三）居民热用户入户阀门至室内的供热设施，由居民热用户负责；（四）非居民热用户与供热企业之间的维护、维修、改造、更新等有关责任，由双方合同约定。
按项核对办理规定
-/
def check_574e8e95fe28_13 : Rule :=
  ⟨"供热设施的维护、维修、改造、更新等有关责任按照以下规定划分：", .standard, ["热源企业厂区以及出墙一米以内的供热设施，由热源企业负责", "热源企业出墙一米以外至居民热用户入户阀门的供热设施，由供热企业负责", "居民热用户入户阀门至室内的供热设施，由居民热用户负责", "非居民热用户与供热企业之间的维护、维修、改造、更新等有关责任，由双方合同约定"]⟩
theorem rule_574e8e95fe28_13 (i : Nat) (e : Evidence) :
    review check_574e8e95fe28_13 i e = positive check_574e8e95fe28_13.mode ↔
    e.scope check_574e8e95fe28_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_574e8e95fe28_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_574e8e95fe28_13 i e
example : tests check_574e8e95fe28_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
