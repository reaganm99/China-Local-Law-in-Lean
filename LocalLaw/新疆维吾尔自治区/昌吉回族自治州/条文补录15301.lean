import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第十三条（节选）　县（市）农业农村、林业和草原主管部门和乡（镇）人民政府应当加强农药合理使用指导服务，主动为优质农产品生产者购买和使用农药提供咨询，并组织植物保护、农业技术推广等机构提供免费技术服务，提高农药安全合理使用水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc943311556c_13 : Rule :=
  ⟨"县（市）农业农村、林业和草原主管部门和乡（镇）人民政府", "县（市）农业农村、林业和草原主管部门和乡（镇）人民政府", "", "加强农药合理使用指导服务，主动为优质农产品生产者购买和使用农药提供咨询，并组织植物保护、农业技术推广等机构提供免费技术服务，提高农药安全合理使用水平", .duty⟩
theorem rule_bc943311556c_13 (e : Evidence) :
    review check_bc943311556c_13 e = outcome check_bc943311556c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc943311556c_13.context = .yes ∧ e.party check_bc943311556c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc943311556c_13.action = .yes ∧ qualification check_bc943311556c_13 e = .yes :=
  review_iff check_bc943311556c_13 e
example : tests check_bc943311556c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第十六条（节选）　农药经营者销售农药时，应当实行索证索票制度，并建立采购销售台账，推行电子台账。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc943311556c_16 : Rule :=
  ⟨"农药经营者销售农药时，", "本分句依上下文确定的适用主体", "", "实行索证索票制度，并建立采购销售台账，推行电子台账", .duty⟩
theorem rule_bc943311556c_16 (e : Evidence) :
    review check_bc943311556c_16 e = outcome check_bc943311556c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc943311556c_16.context = .yes ∧ e.party check_bc943311556c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc943311556c_16.action = .yes ∧ qualification check_bc943311556c_16 e = .yes :=
  review_iff check_bc943311556c_16 e
example : tests check_bc943311556c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第三十六条（节选）　景区（点）应当按照国家、自治区和自治州有关规定，对老年人、残疾人、现役军人、退役军人、援疆干部人才等特殊群体实行门票减免优惠。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a4761baa7bf7_36 : Rule :=
  ⟨"景区（点）", "本分句依上下文确定的适用主体", "", "按照国家、自治区和自治州有关规定，对老年人、残疾人、现役军人、退役军人、援疆干部人才等特殊群体实行门票减免优惠", .duty⟩
theorem rule_a4761baa7bf7_36 (e : Evidence) :
    review check_a4761baa7bf7_36 e = outcome check_a4761baa7bf7_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_36.context = .yes ∧ e.party check_a4761baa7bf7_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_36.action = .yes ∧ qualification check_a4761baa7bf7_36 e = .yes :=
  review_iff check_a4761baa7bf7_36 e
example : tests check_a4761baa7bf7_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第五十二条（节选）　自治州、县（市）人民政府应当建立由文化和旅游主管部门牵头，公安、交通运输、应急管理、市场监管等部门参与的全域旅游综合服务和旅游市场监管联动执法机制，制定旅游综合监管责任清单，公布执法权限，依法查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a4761baa7bf7_52 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建立由文化和旅游主管部门牵头，公安、交通运输、应急管理、市场监管等部门参与的全域旅游综合服务和旅游市场监管联动执法机制，制定旅游综合监管责任清单，公布执法权限，依法查处违法行为", .duty⟩
theorem rule_a4761baa7bf7_52 (e : Evidence) :
    review check_a4761baa7bf7_52 e = outcome check_a4761baa7bf7_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_52.context = .yes ∧ e.party check_a4761baa7bf7_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_52.action = .yes ∧ qualification check_a4761baa7bf7_52 e = .yes :=
  review_iff check_a4761baa7bf7_52 e
example : tests check_a4761baa7bf7_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第十八条（节选）　州、县（市）生态环境、住房和城乡建设等部门应当加强地下水污染防治工作，确保地下水饮用水水源安全，实施重点工业和城乡生活污染防治，推进地下水生态修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_775e4a0c3ed5_18 : Rule :=
  ⟨"州、县（市）生态环境、住房和城乡建设等部门", "州、县（市）生态环境、住房和城乡建设等部门", "", "加强地下水污染防治工作，确保地下水饮用水水源安全，实施重点工业和城乡生活污染防治，推进地下水生态修复", .duty⟩
theorem rule_775e4a0c3ed5_18 (e : Evidence) :
    review check_775e4a0c3ed5_18 e = outcome check_775e4a0c3ed5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_775e4a0c3ed5_18.context = .yes ∧ e.party check_775e4a0c3ed5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_775e4a0c3ed5_18.action = .yes ∧ qualification check_775e4a0c3ed5_18 e = .yes :=
  review_iff check_775e4a0c3ed5_18 e
example : tests check_775e4a0c3ed5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第十三条（节选）　国省、县乡、乡村道路符合绿化条件的，防护林宽度应当达到道路绿化设计要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_858cca8d8c7f_13 : Rule :=
  ⟨"国省、县乡、乡村道路符合绿化条件的，防护林宽度", "本分句依上下文确定的适用主体", "", "达到道路绿化设计要求", .duty⟩
theorem rule_858cca8d8c7f_13 (e : Evidence) :
    review check_858cca8d8c7f_13 e = outcome check_858cca8d8c7f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_858cca8d8c7f_13.context = .yes ∧ e.party check_858cca8d8c7f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858cca8d8c7f_13.action = .yes ∧ qualification check_858cca8d8c7f_13 e = .yes :=
  review_iff check_858cca8d8c7f_13 e
example : tests check_858cca8d8c7f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
