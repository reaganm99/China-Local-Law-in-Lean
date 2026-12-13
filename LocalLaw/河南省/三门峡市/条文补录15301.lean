import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第二十九条（节选）　从生活垃圾中分类并集中收集的有害垃圾，属于危险废物的，应当按照危险废物管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_82213b7c4ea9_29 : Rule :=
  ⟨"从生活垃圾中分类并集中收集的有害垃圾，属于危险废物的，", "本分句依上下文确定的适用主体", "", "按照危险废物管理", .duty⟩
theorem rule_82213b7c4ea9_29 (e : Evidence) :
    review check_82213b7c4ea9_29 e = outcome check_82213b7c4ea9_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_82213b7c4ea9_29.context = .yes ∧ e.party check_82213b7c4ea9_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_82213b7c4ea9_29.action = .yes ∧ qualification check_82213b7c4ea9_29 e = .yes :=
  review_iff check_82213b7c4ea9_29 e
example : tests check_82213b7c4ea9_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第三十五条（节选）　宠物或者牲畜在城市道路和其他公共场所产生的粪便，其所有人或者管理人应当及时彻底清除。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_82213b7c4ea9_35 : Rule :=
  ⟨"宠物或者牲畜在城市道路和其他公共场所产生的粪便", "其所有人或者管理人", "及时", "彻底清除", .duty⟩
theorem rule_82213b7c4ea9_35 (e : Evidence) :
    review check_82213b7c4ea9_35 e = outcome check_82213b7c4ea9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_82213b7c4ea9_35.context = .yes ∧ e.party check_82213b7c4ea9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_82213b7c4ea9_35.action = .yes ∧ qualification check_82213b7c4ea9_35 e = .yes :=
  review_iff check_82213b7c4ea9_35 e
example : tests check_82213b7c4ea9_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第二十三条（节选）　生态环境、水利、河务、住房和城乡建设等有关行政主管部门应当加强对白天鹅栖息地水质、水源环境监测，及时将监测结果通报林业行政主管部门，并共同采取措施，加大保护和治理力度，保障白天鹅栖息地水生态安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2667b19caf67_23 : Rule :=
  ⟨"生态环境、水利、河务、住房和城乡建设等有关行政主管部门", "生态环境、水利、河务、住房和城乡建设等有关行政主管部门", "", "加强对白天鹅栖息地水质、水源环境监测，及时将监测结果通报林业行政主管部门，并共同采取措施，加大保护和治理力度，保障白天鹅栖息地水生态安全", .duty⟩
theorem rule_2667b19caf67_23 (e : Evidence) :
    review check_2667b19caf67_23 e = outcome check_2667b19caf67_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2667b19caf67_23.context = .yes ∧ e.party check_2667b19caf67_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2667b19caf67_23.action = .yes ∧ qualification check_2667b19caf67_23 e = .yes :=
  review_iff check_2667b19caf67_23 e
example : tests check_2667b19caf67_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
