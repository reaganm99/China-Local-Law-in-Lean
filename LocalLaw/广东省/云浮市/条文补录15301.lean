import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第二十六条（节选）　市、县（市、区）人民政府和工业园区管理机构应当鼓励和引导企业加强技术和产业创新，促进工业园区企业与高等院校、科研机构等加强技术创新合作，协同推进创新关键技术攻关，加速科技成果的转化，加快形成新质生产力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_116f64bd05ae_26 : Rule :=
  ⟨"市、县（市、区）人民政府和工业园区管理机构", "市、县（市、区）人民政府和工业园区管理机构", "", "鼓励和引导企业加强技术和产业创新，促进工业园区企业与高等院校、科研机构等加强技术创新合作，协同推进创新关键技术攻关，加速科技成果的转化，加快形成新质生产力", .duty⟩
theorem rule_116f64bd05ae_26 (e : Evidence) :
    review check_116f64bd05ae_26 e = outcome check_116f64bd05ae_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_116f64bd05ae_26.context = .yes ∧ e.party check_116f64bd05ae_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_116f64bd05ae_26.action = .yes ∧ qualification check_116f64bd05ae_26 e = .yes :=
  review_iff check_116f64bd05ae_26 e
example : tests check_116f64bd05ae_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第十八条（节选）　生活垃圾应当按照国家、省的有关规定分类处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00da94801d25_18 : Rule :=
  ⟨"生活垃圾", "本分句依上下文确定的适用主体", "", "按照国家、省的有关规定分类处理", .duty⟩
theorem rule_00da94801d25_18 (e : Evidence) :
    review check_00da94801d25_18 e = outcome check_00da94801d25_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_00da94801d25_18.context = .yes ∧ e.party check_00da94801d25_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00da94801d25_18.action = .yes ∧ qualification check_00da94801d25_18 e = .yes :=
  review_iff check_00da94801d25_18 e
example : tests check_00da94801d25_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第十四条（节选）　新建、改建、扩建畜禽养殖场应当依法进行生态环境影响评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_212ff0d5ddb7_14 : Rule :=
  ⟨"新建、改建、扩建畜禽养殖场", "本分句依上下文确定的适用主体", "依法", "进行生态环境影响评价", .duty⟩
theorem rule_212ff0d5ddb7_14 (e : Evidence) :
    review check_212ff0d5ddb7_14 e = outcome check_212ff0d5ddb7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_212ff0d5ddb7_14.context = .yes ∧ e.party check_212ff0d5ddb7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_212ff0d5ddb7_14.action = .yes ∧ qualification check_212ff0d5ddb7_14 e = .yes :=
  review_iff check_212ff0d5ddb7_14 e
example : tests check_212ff0d5ddb7_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
