import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第十六条（节选）　建设布局和土地利用不合理、房屋建筑不规范、基础和公共设施不完善的村庄，应当按照村庄规划逐步进行改建、改造，达到规划的要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0116f0dbdeb8_16 : Rule :=
  ⟨"建设布局和土地利用不合理、房屋建筑不规范、基础和公共设施不完善的村庄，", "本分句依上下文确定的适用主体", "", "按照村庄规划逐步进行改建、改造，达到规划的要求", .duty⟩
theorem rule_0116f0dbdeb8_16 (e : Evidence) :
    review check_0116f0dbdeb8_16 e = outcome check_0116f0dbdeb8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0116f0dbdeb8_16.context = .yes ∧ e.party check_0116f0dbdeb8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0116f0dbdeb8_16.action = .yes ∧ qualification check_0116f0dbdeb8_16 e = .yes :=
  review_iff check_0116f0dbdeb8_16 e
example : tests check_0116f0dbdeb8_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第三十七条（节选）　机场、车站、商场、医疗机构、景区景点等人员密集的单位或者场所，应当按照相关标准配备母婴室，设置方便老人、儿童及行动不便者使用的厕位或者第三卫生间等无障碍设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ec67b33b8f9_37 : Rule :=
  ⟨"机场、车站、商场、医疗机构、景区景点等人员密集的单位或者场所，", "本分句依上下文确定的适用主体", "", "按照相关标准配备母婴室，设置方便老人、儿童及行动不便者使用的厕位或者第三卫生间等无障碍设施", .duty⟩
theorem rule_6ec67b33b8f9_37 (e : Evidence) :
    review check_6ec67b33b8f9_37 e = outcome check_6ec67b33b8f9_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ec67b33b8f9_37.context = .yes ∧ e.party check_6ec67b33b8f9_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ec67b33b8f9_37.action = .yes ∧ qualification check_6ec67b33b8f9_37 e = .yes :=
  review_iff check_6ec67b33b8f9_37 e
example : tests check_6ec67b33b8f9_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第三十七条（节选）　城市公共客运、道路客货运站场的规划、建设和管理按照有关法律、法规和规章执行，规划布局应当征求同级公安机关交通管理部门意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccf69c6c2aaf_37 : Rule :=
  ⟨"城市公共客运、道路客货运站场的规划、建设和管理按照有关法律、法规和规章执行，规划布局", "本分句依上下文确定的适用主体", "", "征求同级公安机关交通管理部门意见", .duty⟩
theorem rule_ccf69c6c2aaf_37 (e : Evidence) :
    review check_ccf69c6c2aaf_37 e = outcome check_ccf69c6c2aaf_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccf69c6c2aaf_37.context = .yes ∧ e.party check_ccf69c6c2aaf_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccf69c6c2aaf_37.action = .yes ∧ qualification check_ccf69c6c2aaf_37 e = .yes :=
  review_iff check_ccf69c6c2aaf_37 e
example : tests check_ccf69c6c2aaf_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文节选
第十三条（节选）　生活垃圾应当分类收集、分类运输。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0c05191171b_13 : Rule :=
  ⟨"生活垃圾", "本分句依上下文确定的适用主体", "", "分类收集、分类运输", .duty⟩
theorem rule_c0c05191171b_13 (e : Evidence) :
    review check_c0c05191171b_13 e = outcome check_c0c05191171b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0c05191171b_13.context = .yes ∧ e.party check_c0c05191171b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0c05191171b_13.action = .yes ∧ qualification check_c0c05191171b_13 e = .yes :=
  review_iff check_c0c05191171b_13 e
example : tests check_c0c05191171b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
