import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第十二条（节选）　公共体育设施应当对未成年人、老年人、残疾人、现（退）役军人、消防救援人员等实行优惠。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00e1b4ab477f_12 : Rule :=
  ⟨"公共体育设施", "公共体育设施", "", "对未成年人、老年人、残疾人、现（退）役军人、消防救援人员等实行优惠", .duty⟩
theorem rule_00e1b4ab477f_12 (e : Evidence) :
    review check_00e1b4ab477f_12 e = outcome check_00e1b4ab477f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_00e1b4ab477f_12.context = .yes ∧ e.party check_00e1b4ab477f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00e1b4ab477f_12.action = .yes ∧ qualification check_00e1b4ab477f_12 e = .yes :=
  review_iff check_00e1b4ab477f_12 e
example : tests check_00e1b4ab477f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第六十条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以协同相关设区的市人民代表大会及其常务委员会制定地方性法规，在本行政区域内或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_637dda4ef60e_60 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "协同相关设区的市人民代表大会及其常务委员会制定地方性法规，在本行政区域内或者有关区域内实施", .choice⟩
theorem rule_637dda4ef60e_60 (e : Evidence) :
    review check_637dda4ef60e_60 e = outcome check_637dda4ef60e_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_637dda4ef60e_60.context = .yes ∧ e.party check_637dda4ef60e_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_637dda4ef60e_60.action = .yes ∧ qualification check_637dda4ef60e_60 e = .yes :=
  review_iff check_637dda4ef60e_60 e
example : tests check_637dda4ef60e_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第二十五条（节选）　城市园林绿地养护和管理应当按照国家和省、市绿化养护管理技术规范和标准进行，保持树木花草繁茂，园林绿化设施完好、功能完整。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ffff0f50957_25 : Rule :=
  ⟨"城市园林绿地养护和管理", "城市园林绿地养护和管理", "", "按照国家和省、市绿化养护管理技术规范和标准进行，保持树木花草繁茂，园林绿化设施完好、功能完整", .duty⟩
theorem rule_5ffff0f50957_25 (e : Evidence) :
    review check_5ffff0f50957_25 e = outcome check_5ffff0f50957_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ffff0f50957_25.context = .yes ∧ e.party check_5ffff0f50957_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ffff0f50957_25.action = .yes ∧ qualification check_5ffff0f50957_25 e = .yes :=
  review_iff check_5ffff0f50957_25 e
example : tests check_5ffff0f50957_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第七条（节选）　化解纠纷，应当依照法律；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8818c79ee13a_7 : Rule :=
  ⟨"化解纠纷，", "本分句依上下文确定的适用主体", "", "依照法律", .duty⟩
theorem rule_8818c79ee13a_7 (e : Evidence) :
    review check_8818c79ee13a_7 e = outcome check_8818c79ee13a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8818c79ee13a_7.context = .yes ∧ e.party check_8818c79ee13a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8818c79ee13a_7.action = .yes ∧ qualification check_8818c79ee13a_7 e = .yes :=
  review_iff check_8818c79ee13a_7 e
example : tests check_8818c79ee13a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第二十条（节选）　海绵城市设施养护、维修，应当符合海绵城市设施养护、维修技术标准和规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa3347508eea_20 : Rule :=
  ⟨"海绵城市设施养护、维修，", "本分句依上下文确定的适用主体", "", "符合海绵城市设施养护、维修技术标准和规范", .duty⟩
theorem rule_fa3347508eea_20 (e : Evidence) :
    review check_fa3347508eea_20 e = outcome check_fa3347508eea_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa3347508eea_20.context = .yes ∧ e.party check_fa3347508eea_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa3347508eea_20.action = .yes ∧ qualification check_fa3347508eea_20 e = .yes :=
  review_iff check_fa3347508eea_20 e
example : tests check_fa3347508eea_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
