import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第七条（节选）　停车设施的规划与建设应当坚持“配建停车设施为主、路外公共停车设施为辅、路内停车为补充”的原则，将商业街区、居住区、中小学校、大型医院等供需矛盾突出区域列为规划和建设重点，构建布局合理、供给充足、智能高效、便捷可及的城市停车系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2fa615ae99b_7 : Rule :=
  ⟨"停车设施的规划与建设", "停车设施的规划与建设", "", "坚持“配建停车设施为主、路外公共停车设施为辅、路内停车为补充”的原则，将商业街区、居住区、中小学校、大型医院等供需矛盾突出区域列为规划和建设重点，构建布局合理、供给充足、智能高效、便捷可及的城市停车系统", .duty⟩
theorem rule_b2fa615ae99b_7 (e : Evidence) :
    review check_b2fa615ae99b_7 e = outcome check_b2fa615ae99b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2fa615ae99b_7.context = .yes ∧ e.party check_b2fa615ae99b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2fa615ae99b_7.action = .yes ∧ qualification check_b2fa615ae99b_7 e = .yes :=
  review_iff check_b2fa615ae99b_7 e
example : tests check_b2fa615ae99b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第六十四条（节选）　有关行政主管部门在接到报告后，应当依法予以处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_834934156f6d_64 : Rule :=
  ⟨"有关行政主管部门在接到报告后，", "本分句依上下文确定的适用主体", "依法", "予以处理", .duty⟩
theorem rule_834934156f6d_64 (e : Evidence) :
    review check_834934156f6d_64 e = outcome check_834934156f6d_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_834934156f6d_64.context = .yes ∧ e.party check_834934156f6d_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_834934156f6d_64.action = .yes ∧ qualification check_834934156f6d_64 e = .yes :=
  review_iff check_834934156f6d_64 e
example : tests check_834934156f6d_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第二十五条（节选）　驾驶改装、拼装电动车或者使用伪造、变造电动车号牌、临时号牌的，公安机关交通管理部门可以扣留其电动车，并按照法律法规的相关规定处理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9eb4f95aee79_25 : Rule :=
  ⟨"驾驶改装、拼装电动车或者使用伪造、变造电动车号牌、临时号牌的", "公安机关交通管理部门", "", "扣留其电动车，并按照法律法规的相关规定处理", .choice⟩
theorem rule_9eb4f95aee79_25 (e : Evidence) :
    review check_9eb4f95aee79_25 e = outcome check_9eb4f95aee79_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eb4f95aee79_25.context = .yes ∧ e.party check_9eb4f95aee79_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eb4f95aee79_25.action = .yes ∧ qualification check_9eb4f95aee79_25 e = .yes :=
  review_iff check_9eb4f95aee79_25 e
example : tests check_9eb4f95aee79_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
