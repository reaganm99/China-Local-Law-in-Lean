import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第三十一条（节选）　公安机关应当会同有关部门对治安防范设施建设、维护和管理进行检查和指导。
整句前提与履行义务
-/
def check_fc8eb89f6135_31 : Rule :=
  ⟨"公安机关", "公安机关", "", "会同有关部门对治安防范设施建设、维护和管理进行检查和指导", .duty⟩
theorem rule_fc8eb89f6135_31 (e : Evidence) :
    review check_fc8eb89f6135_31 e = outcome check_fc8eb89f6135_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc8eb89f6135_31.context = .yes ∧ e.party check_fc8eb89f6135_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc8eb89f6135_31.action = .yes ∧ qualification check_fc8eb89f6135_31 e = .yes :=
  review_iff check_fc8eb89f6135_31 e
example : tests check_fc8eb89f6135_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第十二条（节选）　妇女联合会应当利用12338妇女维权公益服务热线、基层维权站点、网络媒体等，开展家庭美德和反家庭暴力宣传教育。
整句前提与履行义务
-/
def check_dd8c7fba045f_12 : Rule :=
  ⟨"妇女联合会", "妇女联合会", "", "利用12338妇女维权公益服务热线、基层维权站点、网络媒体等，开展家庭美德和反家庭暴力宣传教育", .duty⟩
theorem rule_dd8c7fba045f_12 (e : Evidence) :
    review check_dd8c7fba045f_12 e = outcome check_dd8c7fba045f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd8c7fba045f_12.context = .yes ∧ e.party check_dd8c7fba045f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd8c7fba045f_12.action = .yes ∧ qualification check_dd8c7fba045f_12 e = .yes :=
  review_iff check_dd8c7fba045f_12 e
example : tests check_dd8c7fba045f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第十三条（节选）　广播、电视、报刊、网络等媒体应当制作、刊播家庭美德和反家庭暴力节目、公益广告，依法对家庭暴力行为实施舆论监督，弘扬健康文明的家庭风尚。
整句前提与履行义务
-/
def check_dd8c7fba045f_13 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", "广播、电视、报刊、网络等媒体", "", "制作、刊播家庭美德和反家庭暴力节目、公益广告，依法对家庭暴力行为实施舆论监督，弘扬健康文明的家庭风尚", .duty⟩
theorem rule_dd8c7fba045f_13 (e : Evidence) :
    review check_dd8c7fba045f_13 e = outcome check_dd8c7fba045f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd8c7fba045f_13.context = .yes ∧ e.party check_dd8c7fba045f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd8c7fba045f_13.action = .yes ∧ qualification check_dd8c7fba045f_13 e = .yes :=
  review_iff check_dd8c7fba045f_13 e
example : tests check_dd8c7fba045f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第三十三条（节选）　有条件的居民委员会、村民委员会可以为家庭暴力受害人提供应急庇护救助服务。
整句前提与选择办理
-/
def check_dd8c7fba045f_33 : Rule :=
  ⟨"有条件的居民委员会、村民委员会", "有条件的居民委员会、村民委员会", "", "为家庭暴力受害人提供应急庇护救助服务", .choice⟩
theorem rule_dd8c7fba045f_33 (e : Evidence) :
    review check_dd8c7fba045f_33 e = outcome check_dd8c7fba045f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd8c7fba045f_33.context = .yes ∧ e.party check_dd8c7fba045f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd8c7fba045f_33.action = .yes ∧ qualification check_dd8c7fba045f_33 e = .yes :=
  review_iff check_dd8c7fba045f_33 e
example : tests check_dd8c7fba045f_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第三十条（节选）　承担职业病治疗的医疗卫生机构应当按照职业病医疗临床路径规范开展治疗，加强职业病临床研究，探索创新治疗方法。
整句前提与履行义务
-/
def check_c8722aaca1a0_30 : Rule :=
  ⟨"承担职业病治疗的医疗卫生机构", "承担职业病治疗的医疗卫生机构", "", "按照职业病医疗临床路径规范开展治疗，加强职业病临床研究，探索创新治疗方法", .duty⟩
theorem rule_c8722aaca1a0_30 (e : Evidence) :
    review check_c8722aaca1a0_30 e = outcome check_c8722aaca1a0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8722aaca1a0_30.context = .yes ∧ e.party check_c8722aaca1a0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8722aaca1a0_30.action = .yes ∧ qualification check_c8722aaca1a0_30 e = .yes :=
  review_iff check_c8722aaca1a0_30 e
example : tests check_c8722aaca1a0_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
