import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第三十七条（节选）　各级林业行政主管部门应当对有关单位遵守森林消防法律、法规、规章的情况，以及有关单位的森林消防设施建设规划、设计、施工情况，依法进行监督检查和验收；
同一事项的主体范围与履行义务
-/
def check_d5c92af4539d_37 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "各级林业行政主管部门", "", "对有关单位遵守森林消防法律、法规、规章的情况，以及有关单位的森林消防设施建设规划、设计、施工情况，依法进行监督检查和验收", .duty⟩
theorem rule_d5c92af4539d_37 (e : Evidence) :
    review check_d5c92af4539d_37 e = outcome check_d5c92af4539d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5c92af4539d_37.context = .yes ∧ e.party check_d5c92af4539d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5c92af4539d_37.action = .yes ∧ qualification check_d5c92af4539d_37 e = .yes :=
  review_iff check_d5c92af4539d_37 e
example : tests check_d5c92af4539d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第三十条（节选）　新建、改建、扩建养老机构、福利机构，应当按照消防技术标准设置相关消防设施。
同一事项的主体范围与履行义务
-/
def check_3c86310b273e_30 : Rule :=
  ⟨"新建、改建、扩建养老机构、福利机构", "依原条核实的行为主体或事项", "", "按照消防技术标准设置相关消防设施", .duty⟩
theorem rule_3c86310b273e_30 (e : Evidence) :
    review check_3c86310b273e_30 e = outcome check_3c86310b273e_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c86310b273e_30.context = .yes ∧ e.party check_3c86310b273e_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c86310b273e_30.action = .yes ∧ qualification check_3c86310b273e_30 e = .yes :=
  review_iff check_3c86310b273e_30 e
example : tests check_3c86310b273e_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第十六条（节选）　特种设备检验、检测机构进行检验、检测，应当客观、公正，符合安全技术规范的要求。
同一事项的主体范围与履行义务
-/
def check_1b573c856149_16 : Rule :=
  ⟨"特种设备检验、检测机构进行检验、检测", "依原条核实的行为主体或事项", "", "客观、公正，符合安全技术规范的要求", .duty⟩
theorem rule_1b573c856149_16 (e : Evidence) :
    review check_1b573c856149_16 e = outcome check_1b573c856149_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b573c856149_16.context = .yes ∧ e.party check_1b573c856149_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b573c856149_16.action = .yes ∧ qualification check_1b573c856149_16 e = .yes :=
  review_iff check_1b573c856149_16 e
example : tests check_1b573c856149_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第三十七条（节选）　（七）符合条件的高层次人才可以按照规定享受市场化薪酬等待遇。
同一事项的主体范围与选择办理
-/
def check_84498656d85e_37 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（七）符合条件的高层次人才", "", "按照规定享受市场化薪酬等待遇", .choice⟩
theorem rule_84498656d85e_37 (e : Evidence) :
    review check_84498656d85e_37 e = outcome check_84498656d85e_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_84498656d85e_37.context = .yes ∧ e.party check_84498656d85e_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84498656d85e_37.action = .yes ∧ qualification check_84498656d85e_37 e = .yes :=
  review_iff check_84498656d85e_37 e
example : tests check_84498656d85e_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第五条（节选）　鉴湖水域沿岸的一切单位和个人，都有义务保护鉴湖水域不受污染，并有权对污染鉴湖水域的行为进行监督和检举。
同一事项的主体范围与行使权利
-/
def check_d16b582efcd8_5 : Rule :=
  ⟨"鉴湖水域沿岸的一切单位和个人，都有义务保护鉴湖水域不受污染，并", "依原条核实的行为主体或事项", "", "对污染鉴湖水域的行为进行监督和检举", .right⟩
theorem rule_d16b582efcd8_5 (e : Evidence) :
    review check_d16b582efcd8_5 e = outcome check_d16b582efcd8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d16b582efcd8_5.context = .yes ∧ e.party check_d16b582efcd8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d16b582efcd8_5.action = .yes ∧ qualification check_d16b582efcd8_5 e = .yes :=
  review_iff check_d16b582efcd8_5 e
example : tests check_d16b582efcd8_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第十三条（节选）　食用农产品生产企业、农民专业合作社应当在追溯食用农产品交付给采购的生产经营者前，如实录入食用农产品的承诺达标合格证或者其他质量安全合格证明，以及采购方的名称、统一社会信用代码等追溯信息。
同一事项的主体范围与履行义务
-/
def check_d3d79a263e8a_13 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "食用农产品生产企业、农民专业合作社", "", "在追溯食用农产品交付给采购的生产经营者前，如实录入食用农产品的承诺达标合格证或者其他质量安全合格证明，以及采购方的名称、统一社会信用代码等追溯信息", .duty⟩
theorem rule_d3d79a263e8a_13 (e : Evidence) :
    review check_d3d79a263e8a_13 e = outcome check_d3d79a263e8a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d79a263e8a_13.context = .yes ∧ e.party check_d3d79a263e8a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d79a263e8a_13.action = .yes ∧ qualification check_d3d79a263e8a_13 e = .yes :=
  review_iff check_d3d79a263e8a_13 e
example : tests check_d3d79a263e8a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
