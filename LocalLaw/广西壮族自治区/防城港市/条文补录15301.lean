import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第六条（节选）　村（居）民委员会、业主大会（业主委员会）、物业服务人或者其他管理人应当协助有关部门和乡镇人民政府、街道办事处做好养犬管理工作，开展依法养犬、文明养犬宣传活动，劝阻不文明养犬行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e51e5c80cafb_6 : Rule :=
  ⟨"村（居）民委员会、业主大会（业主委员会）、物业服务人或者其他管理人", "村（居）民委员会、业主大会（业主委员会）、物业服务人或者其他管理人", "", "协助有关部门和乡镇人民政府、街道办事处做好养犬管理工作，开展依法养犬、文明养犬宣传活动，劝阻不文明养犬行为", .duty⟩
theorem rule_e51e5c80cafb_6 (e : Evidence) :
    review check_e51e5c80cafb_6 e = outcome check_e51e5c80cafb_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e51e5c80cafb_6.context = .yes ∧ e.party check_e51e5c80cafb_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e51e5c80cafb_6.action = .yes ∧ qualification check_e51e5c80cafb_6 e = .yes :=
  review_iff check_e51e5c80cafb_6 e
example : tests check_e51e5c80cafb_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第二十二条（节选）　犬只伤人的，养犬人应当立即制止，将伤者送至医疗机构诊治；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e51e5c80cafb_22 : Rule :=
  ⟨"犬只伤人的，养犬人", "本分句依上下文确定的适用主体", "立即", "制止，将伤者送至医疗机构诊治", .duty⟩
theorem rule_e51e5c80cafb_22 (e : Evidence) :
    review check_e51e5c80cafb_22 e = outcome check_e51e5c80cafb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e51e5c80cafb_22.context = .yes ∧ e.party check_e51e5c80cafb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e51e5c80cafb_22.action = .yes ∧ qualification check_e51e5c80cafb_22 e = .yes :=
  review_iff check_e51e5c80cafb_22 e
example : tests check_e51e5c80cafb_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第二十九条（节选）　打捞的漂浮物、动物尸体和水生植物应当及时清运，进行无害化处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dd01acd33b9b_29 : Rule :=
  ⟨"打捞的漂浮物、动物尸体和水生植物", "本分句依上下文确定的适用主体", "及时", "清运，进行无害化处置", .duty⟩
theorem rule_dd01acd33b9b_29 (e : Evidence) :
    review check_dd01acd33b9b_29 e = outcome check_dd01acd33b9b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd01acd33b9b_29.context = .yes ∧ e.party check_dd01acd33b9b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd01acd33b9b_29.action = .yes ∧ qualification check_dd01acd33b9b_29 e = .yes :=
  review_iff check_dd01acd33b9b_29 e
example : tests check_dd01acd33b9b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第三十条（节选）　农业农村和林业主管部门应当指导农业、林业科学生产，合理使用农药和化肥，减轻农业、林业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dd01acd33b9b_30 : Rule :=
  ⟨"农业农村和林业主管部门", "农业农村和林业主管部门", "", "指导农业、林业科学生产，合理使用农药和化肥，减轻农业、林业面源污染", .duty⟩
theorem rule_dd01acd33b9b_30 (e : Evidence) :
    review check_dd01acd33b9b_30 e = outcome check_dd01acd33b9b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd01acd33b9b_30.context = .yes ∧ e.party check_dd01acd33b9b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd01acd33b9b_30.action = .yes ∧ qualification check_dd01acd33b9b_30 e = .yes :=
  review_iff check_dd01acd33b9b_30 e
example : tests check_dd01acd33b9b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
