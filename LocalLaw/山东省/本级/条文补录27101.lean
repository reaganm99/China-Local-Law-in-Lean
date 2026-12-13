import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第十条（节选）　机关、团体、基层群众性自治组织、企业事业单位和其他组织应当将反家庭暴力宣传教育与法治宣传教育、家庭美德教育等相结合，普及反家庭暴力知识，增强公民的反家庭暴力意识。
整句前提与履行义务
-/
def check_056e36bc6b07_10 : Rule :=
  ⟨"机关、团体、基层群众性自治组织、企业事业单位和其他组织", "机关、团体、基层群众性自治组织、企业事业单位和其他组织", "", "将反家庭暴力宣传教育与法治宣传教育、家庭美德教育等相结合，普及反家庭暴力知识，增强公民的反家庭暴力意识", .duty⟩
theorem rule_056e36bc6b07_10 (e : Evidence) :
    review check_056e36bc6b07_10 e = outcome check_056e36bc6b07_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_056e36bc6b07_10.context = .yes ∧ e.party check_056e36bc6b07_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_056e36bc6b07_10.action = .yes ∧ qualification check_056e36bc6b07_10 e = .yes :=
  review_iff check_056e36bc6b07_10 e
example : tests check_056e36bc6b07_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第十四条（节选）　广播、电视、报刊、网络等媒体应当通过专题报道、专版策划等方式，经常开展家庭美德和反家庭暴力宣传教育，提高全社会反家庭暴力意识，营造良好舆论环境。
整句前提与履行义务
-/
def check_056e36bc6b07_14 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", "广播、电视、报刊、网络等媒体", "", "通过专题报道、专版策划等方式，经常开展家庭美德和反家庭暴力宣传教育，提高全社会反家庭暴力意识，营造良好舆论环境", .duty⟩
theorem rule_056e36bc6b07_14 (e : Evidence) :
    review check_056e36bc6b07_14 e = outcome check_056e36bc6b07_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_056e36bc6b07_14.context = .yes ∧ e.party check_056e36bc6b07_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_056e36bc6b07_14.action = .yes ∧ qualification check_056e36bc6b07_14 e = .yes :=
  review_iff check_056e36bc6b07_14 e
example : tests check_056e36bc6b07_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第三十四条（节选）　人民法院应当依法对家庭暴力受害人缓收、减收或者免收诉讼费用。
整句前提与履行义务
-/
def check_056e36bc6b07_34 : Rule :=
  ⟨"人民法院", "人民法院", "依法", "对家庭暴力受害人缓收、减收或者免收诉讼费用", .duty⟩
theorem rule_056e36bc6b07_34 (e : Evidence) :
    review check_056e36bc6b07_34 e = outcome check_056e36bc6b07_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_056e36bc6b07_34.context = .yes ∧ e.party check_056e36bc6b07_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_056e36bc6b07_34.action = .yes ∧ qualification check_056e36bc6b07_34 e = .yes :=
  review_iff check_056e36bc6b07_34 e
example : tests check_056e36bc6b07_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
