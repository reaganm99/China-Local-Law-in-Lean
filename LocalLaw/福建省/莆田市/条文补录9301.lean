import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第十五条（节选）　产生生活垃圾的单位和个人应当按照下列规定，定点分类投放生活垃圾：（一）可回收物应当投放至可回收物收集容器，其中的大件垃圾应当单独临时堆放在指定场所或者交售给再生资源回收企业。（二）厨余垃圾应当沥干水分后再投放至厨余垃圾收集容器。（三）有害垃圾应当在采取防止破损或者渗漏的措施后投放至专用收集容器或专门设置的投放点。（四）其他垃圾应当投放至其他垃圾收集容器或密闭收集点。
按项核对办理要求
-/
def check_eed03bb2e2ef_15 : Rule :=
  ⟨"产生生活垃圾的单位和个人应当按照下列规定，定点分类投放生活垃圾：", .duty, ["可回收物应当投放至可回收物收集容器，其中的大件垃圾应当单独临时堆放在指定场所或者交售给再生资源回收企业", "厨余垃圾应当沥干水分后再投放至厨余垃圾收集容器", "有害垃圾应当在采取防止破损或者渗漏的措施后投放至专用收集容器或专门设置的投放点", "其他垃圾应当投放至其他垃圾收集容器或密闭收集点"]⟩
theorem rule_eed03bb2e2ef_15 (i : Nat) (e : Evidence) :
    review check_eed03bb2e2ef_15 i e = positive check_eed03bb2e2ef_15.mode ↔
    e.scope check_eed03bb2e2ef_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eed03bb2e2ef_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eed03bb2e2ef_15 i e
example : tests check_eed03bb2e2ef_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第十条（节选）　倡导文明健康、绿色环保、厉行节约的生活方式，自觉践行下列行为规范：（一）节约粮食、水、电、油、气等资源；（二）减少使用塑料袋和一次性餐具；（三）适量点餐、践行“光盘行动”；（四）提倡分餐制、使用公筷公勺；（五）优先选择步行、骑车或者乘坐公共交通工具出行。
按项核对政策支持
-/
def check_cbbd90c03a4a_10 : Rule :=
  ⟨"倡导文明健康、绿色环保、厉行节约的生活方式，自觉践行下列行为规范：", .support, ["节约粮食、水、电、油、气等资源", "减少使用塑料袋和一次性餐具", "适量点餐、践行“光盘行动”", "提倡分餐制、使用公筷公勺", "优先选择步行、骑车或者乘坐公共交通工具出行"]⟩
theorem rule_cbbd90c03a4a_10 (i : Nat) (e : Evidence) :
    review check_cbbd90c03a4a_10 i e = positive check_cbbd90c03a4a_10.mode ↔
    e.scope check_cbbd90c03a4a_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cbbd90c03a4a_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cbbd90c03a4a_10 i e
example : tests check_cbbd90c03a4a_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
