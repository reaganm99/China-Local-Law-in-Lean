import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第二十二条（节选）　农村畜禽养殖实行人畜分离，畜禽粪便和养殖废弃物应当按照乡村清洁要求进行收集处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa0fa60bb8b3_22 : Rule :=
  ⟨"农村畜禽养殖实行人畜分离，畜禽粪便和养殖废弃物", "本分句依上下文确定的适用主体", "", "按照乡村清洁要求进行收集处理", .duty⟩
theorem rule_aa0fa60bb8b3_22 (e : Evidence) :
    review check_aa0fa60bb8b3_22 e = outcome check_aa0fa60bb8b3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa0fa60bb8b3_22.context = .yes ∧ e.party check_aa0fa60bb8b3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa0fa60bb8b3_22.action = .yes ∧ qualification check_aa0fa60bb8b3_22 e = .yes :=
  review_iff check_aa0fa60bb8b3_22 e
example : tests check_aa0fa60bb8b3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第二十四条（节选）　农业生产者应当科学合理使用农药、化肥、农用薄膜、育苗器具等，及时清理、回收农药、化肥等包装物和农用薄膜、育苗器具等农业废弃物，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa0fa60bb8b3_24 : Rule :=
  ⟨"农业生产者", "本分句依上下文确定的适用主体", "", "科学合理使用农药、化肥、农用薄膜、育苗器具等，及时清理、回收农药、化肥等包装物和农用薄膜、育苗器具等农业废弃物，防止污染环境", .duty⟩
theorem rule_aa0fa60bb8b3_24 (e : Evidence) :
    review check_aa0fa60bb8b3_24 e = outcome check_aa0fa60bb8b3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa0fa60bb8b3_24.context = .yes ∧ e.party check_aa0fa60bb8b3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa0fa60bb8b3_24.action = .yes ∧ qualification check_aa0fa60bb8b3_24 e = .yes :=
  review_iff check_aa0fa60bb8b3_24 e
example : tests check_aa0fa60bb8b3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第十九条（节选）　民宿接待未成年人入住，或者接待未成年人和成年人共同入住时，应当询问父母或者其他监护人的联系方式、入住人员的身份关系等有关情况；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_49f3d306932f_19 : Rule :=
  ⟨"民宿接待未成年人入住，或者接待未成年人和成年人共同入住时，", "本分句依上下文确定的适用主体", "", "询问父母或者其他监护人的联系方式、入住人员的身份关系等有关情况", .duty⟩
theorem rule_49f3d306932f_19 (e : Evidence) :
    review check_49f3d306932f_19 e = outcome check_49f3d306932f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_49f3d306932f_19.context = .yes ∧ e.party check_49f3d306932f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49f3d306932f_19.action = .yes ∧ qualification check_49f3d306932f_19 e = .yes :=
  review_iff check_49f3d306932f_19 e
example : tests check_49f3d306932f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
