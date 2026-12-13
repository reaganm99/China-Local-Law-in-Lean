import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第二十一条（节选）　市、县、区人民政府应当支持企业开展茶叶加工技术创新，开发含茶元素的食品、饮品、药品、日用品等精深加工产品，提升信阳毛尖茶的附加值。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c7aa218003b2_21 : Rule :=
  ⟨"市、县、区人民政府", "市、县、区人民政府", "", "支持企业开展茶叶加工技术创新，开发含茶元素的食品、饮品、药品、日用品等精深加工产品，提升信阳毛尖茶的附加值", .duty⟩
theorem rule_c7aa218003b2_21 (e : Evidence) :
    review check_c7aa218003b2_21 e = outcome check_c7aa218003b2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7aa218003b2_21.context = .yes ∧ e.party check_c7aa218003b2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7aa218003b2_21.action = .yes ∧ qualification check_c7aa218003b2_21 e = .yes :=
  review_iff check_c7aa218003b2_21 e
example : tests check_c7aa218003b2_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第二十二条（节选）　市、县、区人民政府可以从药品店、餐饮店、旅馆、超市（便利店）、烘焙店、书店、健身房等行业先行试点，将一个行业准入涉及的多张许可证整合为一张综合许可证，实现一证准营。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b4553b9c3f5_22 : Rule :=
  ⟨"市、县、区人民政府", "市、县、区人民政府", "", "从药品店、餐饮店、旅馆、超市（便利店）、烘焙店、书店、健身房等行业先行试点，将一个行业准入涉及的多张许可证整合为一张综合许可证，实现一证准营", .choice⟩
theorem rule_1b4553b9c3f5_22 (e : Evidence) :
    review check_1b4553b9c3f5_22 e = outcome check_1b4553b9c3f5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b4553b9c3f5_22.context = .yes ∧ e.party check_1b4553b9c3f5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b4553b9c3f5_22.action = .yes ∧ qualification check_1b4553b9c3f5_22 e = .yes :=
  review_iff check_1b4553b9c3f5_22 e
example : tests check_1b4553b9c3f5_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第二十四条（节选）　接待住宿时，民宿经营者应当查验消费者身份证件，按照规定如实登记，并将登记信息实时传输报送公安机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab519164291f_24 : Rule :=
  ⟨"接待住宿时", "民宿经营者", "", "查验消费者身份证件，按照规定如实登记，并将登记信息实时传输报送公安机关", .duty⟩
theorem rule_ab519164291f_24 (e : Evidence) :
    review check_ab519164291f_24 e = outcome check_ab519164291f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab519164291f_24.context = .yes ∧ e.party check_ab519164291f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab519164291f_24.action = .yes ∧ qualification check_ab519164291f_24 e = .yes :=
  review_iff check_ab519164291f_24 e
example : tests check_ab519164291f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
