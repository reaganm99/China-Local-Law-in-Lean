import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第二十六条（节选）　乡联社、村合作社集体资金在不改变资金所有权前提下，按照自愿互利、有偿使用的原则由合作基金会管理，提高资金使用效益。
同一事项的主体范围与行使权利
-/
def check_e89f1cef2b5d_26 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "乡联社、村合作社集体资金在不改变资金所", "", "前提下，按照自愿互利、有偿使用的原则由合作基金会管理，提高资金使用效益", .right⟩
theorem rule_e89f1cef2b5d_26 (e : Evidence) :
    review check_e89f1cef2b5d_26 e = outcome check_e89f1cef2b5d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e89f1cef2b5d_26.context = .yes ∧ e.party check_e89f1cef2b5d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e89f1cef2b5d_26.action = .yes ∧ qualification check_e89f1cef2b5d_26 e = .yes :=
  review_iff check_e89f1cef2b5d_26 e
example : tests check_e89f1cef2b5d_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第四十四条（节选）　（二）调集应急救援所需物资、设备、工具，准备应急设施和避难场所，并确保其处于良好状态、随时可以投入正常使用；
同一事项的主体范围与选择办理
-/
def check_c747a087ce4a_44 : Rule :=
  ⟨"（二）调集应急救援所需物资、设备、工具，准备应急设施和避难场所，并确保其处于良好状态、随时", "依原条核实的行为主体或事项", "", "投入正常使用", .choice⟩
theorem rule_c747a087ce4a_44 (e : Evidence) :
    review check_c747a087ce4a_44 e = outcome check_c747a087ce4a_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_c747a087ce4a_44.context = .yes ∧ e.party check_c747a087ce4a_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c747a087ce4a_44.action = .yes ∧ qualification check_c747a087ce4a_44 e = .yes :=
  review_iff check_c747a087ce4a_44 e
example : tests check_c747a087ce4a_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第十八条（节选）　本市禁止生产、销售和使用未经国家机动车产品主管部门许可生产的摩托车（含轻便摩托车）、动力装置驱动的三轮车、四轮车。
同一事项的主体范围与禁止行为
-/
def check_b63be49b9f98_18 : Rule :=
  ⟨"本市", "依原条核实的行为主体或事项", "", "生产、销售和使用未经国家机动车产品主管部门许可生产的摩托车（含轻便摩托车）、动力装置驱动的三轮车、四轮车", .ban⟩
theorem rule_b63be49b9f98_18 (e : Evidence) :
    review check_b63be49b9f98_18 e = outcome check_b63be49b9f98_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_18.context = .yes ∧ e.party check_b63be49b9f98_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_18.action = .yes ∧ qualification check_b63be49b9f98_18 e = .yes :=
  review_iff check_b63be49b9f98_18 e
example : tests check_b63be49b9f98_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第三十条（节选）　（三）不得占用安全出口外的人员疏散场地；
同一事项的主体范围与禁止行为
-/
def check_e9ae54ac125c_30 : Rule :=
  ⟨"（三）", "依原条核实的行为主体或事项", "", "占用安全出口外的人员疏散场地", .ban⟩
theorem rule_e9ae54ac125c_30 (e : Evidence) :
    review check_e9ae54ac125c_30 e = outcome check_e9ae54ac125c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ae54ac125c_30.context = .yes ∧ e.party check_e9ae54ac125c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ae54ac125c_30.action = .yes ∧ qualification check_e9ae54ac125c_30 e = .yes :=
  review_iff check_e9ae54ac125c_30 e
example : tests check_e9ae54ac125c_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第三十四条（节选）　（二）有关工作人员应当掌握火灾应急预案的内容，熟练使用消防设施和器材，了解安全出口和疏散通道的位置及本岗位的应急救援职责；
同一事项的主体范围与履行义务
-/
def check_e9ae54ac125c_34 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（二）有关工作人员", "", "掌握火灾应急预案的内容，熟练使用消防设施和器材，了解安全出口和疏散通道的位置及本岗位的应急救援职责", .duty⟩
theorem rule_e9ae54ac125c_34 (e : Evidence) :
    review check_e9ae54ac125c_34 e = outcome check_e9ae54ac125c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ae54ac125c_34.context = .yes ∧ e.party check_e9ae54ac125c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ae54ac125c_34.action = .yes ∧ qualification check_e9ae54ac125c_34 e = .yes :=
  review_iff check_e9ae54ac125c_34 e
example : tests check_e9ae54ac125c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第七条（节选）　（二）自备水源供水设施与城镇公共供水管网不得有任何连接；
同一事项的主体范围与禁止行为
-/
def check_9760137ced04_7 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（二）自备水源供水设施与城镇公共供水管网", "", "有任何连接", .ban⟩
theorem rule_9760137ced04_7 (e : Evidence) :
    review check_9760137ced04_7 e = outcome check_9760137ced04_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9760137ced04_7.context = .yes ∧ e.party check_9760137ced04_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9760137ced04_7.action = .yes ∧ qualification check_9760137ced04_7 e = .yes :=
  review_iff check_9760137ced04_7 e
example : tests check_9760137ced04_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
