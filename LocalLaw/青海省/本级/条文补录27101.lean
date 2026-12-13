import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第十条（节选）　广播、电视、报刊、网络等媒体应当制作、刊播反家庭暴力节目和公益广告，提高全社会反家庭暴力意识，强化对家庭暴力的舆论监督。
整句前提与履行义务
-/
def check_a22419e101fd_10 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", "广播、电视、报刊、网络等媒体", "", "制作、刊播反家庭暴力节目和公益广告，提高全社会反家庭暴力意识，强化对家庭暴力的舆论监督", .duty⟩
theorem rule_a22419e101fd_10 (e : Evidence) :
    review check_a22419e101fd_10 e = outcome check_a22419e101fd_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a22419e101fd_10.context = .yes ∧ e.party check_a22419e101fd_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a22419e101fd_10.action = .yes ∧ qualification check_a22419e101fd_10 e = .yes :=
  review_iff check_a22419e101fd_10 e
example : tests check_a22419e101fd_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第二十条（节选）　村（居）民委员会、公安派出所、基层妇联组织应当对收到公安机关告诫书的加害人、受害人进行查访，监督加害人不再实施家庭暴力，并做好查访记录。
整句前提与履行义务
-/
def check_a22419e101fd_20 : Rule :=
  ⟨"村（居）民委员会、公安派出所、基层妇联组织", "村（居）民委员会、公安派出所、基层妇联组织", "", "对收到公安机关告诫书的加害人、受害人进行查访，监督加害人不再实施家庭暴力，并做好查访记录", .duty⟩
theorem rule_a22419e101fd_20 (e : Evidence) :
    review check_a22419e101fd_20 e = outcome check_a22419e101fd_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a22419e101fd_20.context = .yes ∧ e.party check_a22419e101fd_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a22419e101fd_20.action = .yes ∧ qualification check_a22419e101fd_20 e = .yes :=
  review_iff check_a22419e101fd_20 e
example : tests check_a22419e101fd_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第二十七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、村（居）民委员会应当对实施家庭暴力的加害人进行法治教育；
整句前提与履行义务
-/
def check_a22419e101fd_27 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、村（居）民委员会", "工会、共产主义青年团、妇女联合会、残疾人联合会、村（居）民委员会", "", "对实施家庭暴力的加害人进行法治教育", .duty⟩
theorem rule_a22419e101fd_27 (e : Evidence) :
    review check_a22419e101fd_27 e = outcome check_a22419e101fd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a22419e101fd_27.context = .yes ∧ e.party check_a22419e101fd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a22419e101fd_27.action = .yes ∧ qualification check_a22419e101fd_27 e = .yes :=
  review_iff check_a22419e101fd_27 e
example : tests check_a22419e101fd_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第十四条（节选）　临时警戒线未经人民警察许可，任何人不得逾越。
整句前提与禁止行为
-/
def check_50a0708a700a_14 : Rule :=
  ⟨"临时警戒线未经人民警察许可", "任何人", "", "逾越", .ban⟩
theorem rule_50a0708a700a_14 (e : Evidence) :
    review check_50a0708a700a_14 e = outcome check_50a0708a700a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_50a0708a700a_14.context = .yes ∧ e.party check_50a0708a700a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50a0708a700a_14.action = .yes ∧ qualification check_50a0708a700a_14 e = .yes :=
  review_iff check_50a0708a700a_14 e
example : tests check_50a0708a700a_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
