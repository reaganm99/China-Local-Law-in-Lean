import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第九条（节选）　在村庄规划中应当具有下列农村住房建设强制性内容：（一）按照控制性标准合理确定规划期内宅基地用地计划指标；（二）按照国土空间布局规划居民点，包括居民点位置、面积、农宅建设方案以及配套的基础设施和公共服务设施等；（三）符合标准的村庄规划必备图件，包括村域国土空间规划图、重点区域现状图、重点区域规划总平面图、建设用地管理图则等。
按项核对办理要求
-/
def check_f78c0f63a0fc_9 : Rule :=
  ⟨"在村庄规划中应当具有下列农村住房建设强制性内容：", .duty, ["按照控制性标准合理确定规划期内宅基地用地计划指标", "按照国土空间布局规划居民点，包括居民点位置、面积、农宅建设方案以及配套的基础设施和公共服务设施等", "符合标准的村庄规划必备图件，包括村域国土空间规划图、重点区域现状图、重点区域规划总平面图、建设用地管理图则等"]⟩
theorem rule_f78c0f63a0fc_9 (i : Nat) (e : Evidence) :
    review check_f78c0f63a0fc_9 i e = positive check_f78c0f63a0fc_9.mode ↔
    e.scope check_f78c0f63a0fc_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f78c0f63a0fc_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f78c0f63a0fc_9 i e
example : tests check_f78c0f63a0fc_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第十九条（节选）　鼓励盘活利用下列闲置宅基地：（一）进城落户的农村村民依法自愿有偿退出的宅基地；（二）在本集体经济组织内部向符合宅基地申请条件的农户转让宅基地；（三）已按照相关政策处置的非法宅基地。
按项核对政策支持
-/
def check_f78c0f63a0fc_19 : Rule :=
  ⟨"鼓励盘活利用下列闲置宅基地：", .support, ["进城落户的农村村民依法自愿有偿退出的宅基地", "在本集体经济组织内部向符合宅基地申请条件的农户转让宅基地", "已按照相关政策处置的非法宅基地"]⟩
theorem rule_f78c0f63a0fc_19 (i : Nat) (e : Evidence) :
    review check_f78c0f63a0fc_19 i e = positive check_f78c0f63a0fc_19.mode ↔
    e.scope check_f78c0f63a0fc_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f78c0f63a0fc_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f78c0f63a0fc_19 i e
example : tests check_f78c0f63a0fc_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
