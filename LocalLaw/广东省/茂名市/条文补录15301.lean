import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第二十八条（节选）　市、化州市人民政府应当支持和推动化橘红产业园区建设，积极推动化橘红生产基地、批发零售交易市场、电子商务和信息平台建设，完善检验检测、仓储、快递物流等配套设施建设，推动化橘红产业集群集聚发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b07f33457eb2_28 : Rule :=
  ⟨"市、化州市人民政府", "市、化州市人民政府", "", "支持和推动化橘红产业园区建设，积极推动化橘红生产基地、批发零售交易市场、电子商务和信息平台建设，完善检验检测、仓储、快递物流等配套设施建设，推动化橘红产业集群集聚发展", .duty⟩
theorem rule_b07f33457eb2_28 (e : Evidence) :
    review check_b07f33457eb2_28 e = outcome check_b07f33457eb2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b07f33457eb2_28.context = .yes ∧ e.party check_b07f33457eb2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b07f33457eb2_28.action = .yes ∧ qualification check_b07f33457eb2_28 e = .yes :=
  review_iff check_b07f33457eb2_28 e
example : tests check_b07f33457eb2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第十六条（节选）　在公布的防控时间段内，非工作人员不得擅自进入火灾防控区域。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b644322a57e_16 : Rule :=
  ⟨"在公布的防控时间段内", "非工作人员", "擅自", "进入火灾防控区域", .ban⟩
theorem rule_5b644322a57e_16 (e : Evidence) :
    review check_5b644322a57e_16 e = outcome check_5b644322a57e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b644322a57e_16.context = .yes ∧ e.party check_5b644322a57e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b644322a57e_16.action = .yes ∧ qualification check_5b644322a57e_16 e = .yes :=
  review_iff check_5b644322a57e_16 e
example : tests check_5b644322a57e_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第十七条（节选）　镇人民政府、街道办事处组建的专业或者半专业森林消防队伍，可以由退出消防救援队伍的消防员、护林员、当地民兵和有消防工作经验的志愿者组成，并定期进行培训和演练。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b644322a57e_17 : Rule :=
  ⟨"镇人民政府、街道办事处组建的专业或者半专业森林消防队伍，", "本分句依上下文确定的适用主体", "", "由退出消防救援队伍的消防员、护林员、当地民兵和有消防工作经验的志愿者组成，并定期进行培训和演练", .choice⟩
theorem rule_5b644322a57e_17 (e : Evidence) :
    review check_5b644322a57e_17 e = outcome check_5b644322a57e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b644322a57e_17.context = .yes ∧ e.party check_5b644322a57e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b644322a57e_17.action = .yes ∧ qualification check_5b644322a57e_17 e = .yes :=
  review_iff check_5b644322a57e_17 e
example : tests check_5b644322a57e_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第二十四条（节选）　从事畜禽养殖废弃物综合利用和无害化处理的第三方企业，应当应用畜禽废弃物处理先进工艺、技术和装备，加强综合利用和无害化处理设施的管理和维护，保障其正常运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f70fd66c3ac_24 : Rule :=
  ⟨"从事畜禽养殖废弃物综合利用和无害化处理的第三方企业，", "本分句依上下文确定的适用主体", "", "应用畜禽废弃物处理先进工艺、技术和装备，加强综合利用和无害化处理设施的管理和维护，保障其正常运行", .duty⟩
theorem rule_4f70fd66c3ac_24 (e : Evidence) :
    review check_4f70fd66c3ac_24 e = outcome check_4f70fd66c3ac_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f70fd66c3ac_24.context = .yes ∧ e.party check_4f70fd66c3ac_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f70fd66c3ac_24.action = .yes ∧ qualification check_4f70fd66c3ac_24 e = .yes :=
  review_iff check_4f70fd66c3ac_24 e
example : tests check_4f70fd66c3ac_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第二十五条（节选）　市、区（县级市）人民政府应当把生产有机肥作为畜禽养殖废弃物资源化利用的重要方向，加大财政投入，建立利用畜禽养殖废弃物进行有机肥生产、使用的补贴制度，统筹畜禽养殖者、第三方处理企业、农资销售商等相关方建立有机肥产销服务链条，推广使用有机肥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f70fd66c3ac_25 : Rule :=
  ⟨"市、区（县级市）人民政府", "市、区（县级市）人民政府", "", "把生产有机肥作为畜禽养殖废弃物资源化利用的重要方向，加大财政投入，建立利用畜禽养殖废弃物进行有机肥生产、使用的补贴制度，统筹畜禽养殖者、第三方处理企业、农资销售商等相关方建立有机肥产销服务链条，推广使用有机肥", .duty⟩
theorem rule_4f70fd66c3ac_25 (e : Evidence) :
    review check_4f70fd66c3ac_25 e = outcome check_4f70fd66c3ac_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f70fd66c3ac_25.context = .yes ∧ e.party check_4f70fd66c3ac_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f70fd66c3ac_25.action = .yes ∧ qualification check_4f70fd66c3ac_25 e = .yes :=
  review_iff check_4f70fd66c3ac_25 e
example : tests check_4f70fd66c3ac_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第二十七条（节选）　畜禽养殖场、养殖专业户和散养户可以通过沼气生产、沼气发电和提纯生物天然气等方式对畜禽养殖废弃物进行能源化利用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f70fd66c3ac_27 : Rule :=
  ⟨"畜禽养殖场、养殖专业户和散养户", "本分句依上下文确定的适用主体", "", "通过沼气生产、沼气发电和提纯生物天然气等方式对畜禽养殖废弃物进行能源化利用", .choice⟩
theorem rule_4f70fd66c3ac_27 (e : Evidence) :
    review check_4f70fd66c3ac_27 e = outcome check_4f70fd66c3ac_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f70fd66c3ac_27.context = .yes ∧ e.party check_4f70fd66c3ac_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f70fd66c3ac_27.action = .yes ∧ qualification check_4f70fd66c3ac_27 e = .yes :=
  review_iff check_4f70fd66c3ac_27 e
example : tests check_4f70fd66c3ac_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第十九条（节选）　在水库保护区内使用化肥、农药应当遵守国家的有关规定，鼓励使用生物肥料、有机肥料和生物农药，减少化肥、农药的施用量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7ad57ee3bcb_19 : Rule :=
  ⟨"在水库保护区内使用化肥、农药", "本分句依上下文确定的适用主体", "", "遵守国家的有关规定，鼓励使用生物肥料、有机肥料和生物农药，减少化肥、农药的施用量", .duty⟩
theorem rule_a7ad57ee3bcb_19 (e : Evidence) :
    review check_a7ad57ee3bcb_19 e = outcome check_a7ad57ee3bcb_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7ad57ee3bcb_19.context = .yes ∧ e.party check_a7ad57ee3bcb_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7ad57ee3bcb_19.action = .yes ∧ qualification check_a7ad57ee3bcb_19 e = .yes :=
  review_iff check_a7ad57ee3bcb_19 e
example : tests check_a7ad57ee3bcb_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
