import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第八条（节选）　各级人民政府可以依照有关规定统筹使用各类涉及传统村落的财政资金，支持传统村落保护和利用工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7902e4e621f0_8 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "依照有关规定统筹使用各类涉及传统村落的财政资金，支持传统村落保护和利用工作", .choice⟩
theorem rule_7902e4e621f0_8 (e : Evidence) :
    review check_7902e4e621f0_8 e = outcome check_7902e4e621f0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7902e4e621f0_8.context = .yes ∧ e.party check_7902e4e621f0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7902e4e621f0_8.action = .yes ∧ qualification check_7902e4e621f0_8 e = .yes :=
  review_iff check_7902e4e621f0_8 e
example : tests check_7902e4e621f0_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第二十六条（节选）　传统村落所在地的乡（镇）人民政府、街道办事处应当会同县（市、区）住房和城乡建设、应急管理等部门和消防救援机构根据传统村落的实际情况制定消防安全保障方案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7902e4e621f0_26 : Rule :=
  ⟨"传统村落所在地的乡（镇）人民政府、街道办事处", "传统村落所在地的乡（镇）人民政府、街道办事处", "", "会同县（市、区）住房和城乡建设、应急管理等部门和消防救援机构根据传统村落的实际情况制定消防安全保障方案", .duty⟩
theorem rule_7902e4e621f0_26 (e : Evidence) :
    review check_7902e4e621f0_26 e = outcome check_7902e4e621f0_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7902e4e621f0_26.context = .yes ∧ e.party check_7902e4e621f0_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7902e4e621f0_26.action = .yes ∧ qualification check_7902e4e621f0_26 e = .yes :=
  review_iff check_7902e4e621f0_26 e
example : tests check_7902e4e621f0_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强与国内外高水平大学、科研机构合作，推进本行政区域实体化研究机构的建设，建立投入保障机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c473d4a755b9_14 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "加强与国内外高水平大学、科研机构合作，推进本行政区域实体化研究机构的建设，建立投入保障机制", .duty⟩
theorem rule_c473d4a755b9_14 (e : Evidence) :
    review check_c473d4a755b9_14 e = outcome check_c473d4a755b9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c473d4a755b9_14.context = .yes ∧ e.party check_c473d4a755b9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c473d4a755b9_14.action = .yes ∧ qualification check_c473d4a755b9_14 e = .yes :=
  review_iff check_c473d4a755b9_14 e
example : tests check_c473d4a755b9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第十一条（节选）　电子标识应当记载养犬人的身份信息和犬只的身份信息等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_839a5fcdf7d8_11 : Rule :=
  ⟨"电子标识", "本分句依上下文确定的适用主体", "", "记载养犬人的身份信息和犬只的身份信息等内容", .duty⟩
theorem rule_839a5fcdf7d8_11 (e : Evidence) :
    review check_839a5fcdf7d8_11 e = outcome check_839a5fcdf7d8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_839a5fcdf7d8_11.context = .yes ∧ e.party check_839a5fcdf7d8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_839a5fcdf7d8_11.action = .yes ∧ qualification check_839a5fcdf7d8_11 e = .yes :=
  review_iff check_839a5fcdf7d8_11 e
example : tests check_839a5fcdf7d8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第二十三条（节选）　携带犬只乘坐出租车的，应当征得驾驶人的同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_839a5fcdf7d8_23 : Rule :=
  ⟨"携带犬只乘坐出租车的，", "本分句依上下文确定的适用主体", "", "征得驾驶人的同意", .duty⟩
theorem rule_839a5fcdf7d8_23 (e : Evidence) :
    review check_839a5fcdf7d8_23 e = outcome check_839a5fcdf7d8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_839a5fcdf7d8_23.context = .yes ∧ e.party check_839a5fcdf7d8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_839a5fcdf7d8_23.action = .yes ∧ qualification check_839a5fcdf7d8_23 e = .yes :=
  review_iff check_839a5fcdf7d8_23 e
example : tests check_839a5fcdf7d8_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
