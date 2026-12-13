import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第六条（节选）　邮政管理机构、公安机关、国家安全机关和海关应当相互配合，建立健全安全保障机制，加强对邮政通信与信息安全的监督管理，确保邮政通信与信息安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d2d1d5d9e34_6 : Rule :=
  ⟨"邮政管理机构、公安机关、国家安全机关和海关", "本分句依上下文确定的适用主体", "", "相互配合，建立健全安全保障机制，加强对邮政通信与信息安全的监督管理，确保邮政通信与信息安全", .duty⟩
theorem rule_0d2d1d5d9e34_6 (e : Evidence) :
    review check_0d2d1d5d9e34_6 e = outcome check_0d2d1d5d9e34_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d2d1d5d9e34_6.context = .yes ∧ e.party check_0d2d1d5d9e34_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d2d1d5d9e34_6.action = .yes ∧ qualification check_0d2d1d5d9e34_6 e = .yes :=
  review_iff check_0d2d1d5d9e34_6 e
example : tests check_0d2d1d5d9e34_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第十九条（节选）　在公用通信网覆盖范围以外的地区，有富余能力的专用通信网，经自治区邮电通信主管部门批准，可以临时经营部分公众业务，并服从邮电通信主管部门的管理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c351da1cef2c_19 : Rule :=
  ⟨"在公用通信网覆盖范围以外的地区，有富余能力的专用通信网，经自治区邮电通信主管部门批准，", "本分句依上下文确定的适用主体", "", "临时经营部分公众业务，并服从邮电通信主管部门的管理", .choice⟩
theorem rule_c351da1cef2c_19 (e : Evidence) :
    review check_c351da1cef2c_19 e = outcome check_c351da1cef2c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c351da1cef2c_19.context = .yes ∧ e.party check_c351da1cef2c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c351da1cef2c_19.action = .yes ∧ qualification check_c351da1cef2c_19 e = .yes :=
  review_iff check_c351da1cef2c_19 e
example : tests check_c351da1cef2c_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第十三条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67c3ed3cee5e_13 : Rule :=
  ⟨"各类建（构）筑物、场所和设施安装雷电防护装置", "本分句依上下文确定的适用主体", "", "符合国家有关防雷标准的规定", .duty⟩
theorem rule_67c3ed3cee5e_13 (e : Evidence) :
    review check_67c3ed3cee5e_13 e = outcome check_67c3ed3cee5e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c3ed3cee5e_13.context = .yes ∧ e.party check_67c3ed3cee5e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c3ed3cee5e_13.action = .yes ∧ qualification check_67c3ed3cee5e_13 e = .yes :=
  review_iff check_67c3ed3cee5e_13 e
example : tests check_67c3ed3cee5e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
