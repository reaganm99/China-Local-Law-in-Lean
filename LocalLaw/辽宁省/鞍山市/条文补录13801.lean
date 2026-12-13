import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深入推进法治鞍山建设，保障在法治轨道上实现鞍山全面振兴。
适用语境与履行义务
-/
def check_f9df89fcc933_3 : Rule :=
  ⟨"立法", "立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深入推进法治鞍山建设，保障在法治轨道上实现鞍山全面振兴", .duty⟩
theorem rule_f9df89fcc933_3 (e : Evidence) :
    review check_f9df89fcc933_3 e = outcome check_f9df89fcc933_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9df89fcc933_3.context = .yes ∧ e.party check_f9df89fcc933_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9df89fcc933_3.action = .yes ∧ qualification check_f9df89fcc933_3 e = .yes :=
  review_iff check_f9df89fcc933_3 e
example : tests check_f9df89fcc933_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第十六条（节选）　地方铁路线路两侧应当按照国家有关规定，并根据保障铁路运输安全和实际布局，设立地方铁路线路安全保护区。
适用语境与履行义务
-/
def check_cb0a7a86f671_16 : Rule :=
  ⟨"地方铁路线路两侧", "地方铁路线路两侧", "", "按照国家有关规定，并根据保障铁路运输安全和实际布局，设立地方铁路线路安全保护区", .duty⟩
theorem rule_cb0a7a86f671_16 (e : Evidence) :
    review check_cb0a7a86f671_16 e = outcome check_cb0a7a86f671_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb0a7a86f671_16.context = .yes ∧ e.party check_cb0a7a86f671_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb0a7a86f671_16.action = .yes ∧ qualification check_cb0a7a86f671_16 e = .yes :=
  review_iff check_cb0a7a86f671_16 e
example : tests check_cb0a7a86f671_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第八条（节选）　编制城市道路挖掘计划应当与城市道路年度建设计划和专业管线年度建设计划相协调。
适用语境与履行义务
-/
def check_b94fc1686d07_8 : Rule :=
  ⟨"编制城市道路挖掘计划", "编制城市道路挖掘计划", "", "与城市道路年度建设计划和专业管线年度建设计划相协调", .duty⟩
theorem rule_b94fc1686d07_8 (e : Evidence) :
    review check_b94fc1686d07_8 e = outcome check_b94fc1686d07_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b94fc1686d07_8.context = .yes ∧ e.party check_b94fc1686d07_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b94fc1686d07_8.action = .yes ∧ qualification check_b94fc1686d07_8 e = .yes :=
  review_iff check_b94fc1686d07_8 e
example : tests check_b94fc1686d07_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第十五条（节选）　对于铁东园林地区东风街、迎宾街、铁东十二道街一带的历史文化街区（台町历史文化街区）、大孤山红楼地区（大孤山铁矿苏联专家楼）等集中成片、工业风貌保存完整、具有一定规模、能反映出某一历史时期或者某种产业类型的典型风貌特色、有较高历史价值的区域，可以由市、县（市）区人民政府依法进行区域性整体保护与利用。
适用语境与选择办理
-/
def check_217b2e9e0490_15 : Rule :=
  ⟨"对于铁东园林地区东风街、迎宾街、铁东十二道街一带的历史文化街区（台町历史文化街区）、大孤山红楼地区（大孤山铁矿苏联专家楼）等集中成片、工业风貌保存完整、具有一定规模、能反映出某一历史时期或者某种产业类型的典型风貌特色、有较高历史价值的区域", "对于铁东园林地区东风街、迎宾街、铁东十二道街一带的历史文化街区（台町历史文化街区）、大孤山红楼地区（大孤山铁矿苏联专家楼）等集中成片、工业风貌保存完整、具有一定规模、能反映出某一历史时期或者某种产业类型的典型风貌特色、有较高历史价值的区域", "", "由市、县（市）区人民政府依法进行区域性整体保护与利用", .choice⟩
theorem rule_217b2e9e0490_15 (e : Evidence) :
    review check_217b2e9e0490_15 e = outcome check_217b2e9e0490_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_217b2e9e0490_15.context = .yes ∧ e.party check_217b2e9e0490_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_217b2e9e0490_15.action = .yes ∧ qualification check_217b2e9e0490_15 e = .yes :=
  review_iff check_217b2e9e0490_15 e
example : tests check_217b2e9e0490_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第十七条（节选）　技术合同买方可以提取实施该项技术新增留利的3％-5％，奖励为实施技术做出贡献的科技人员。
适用语境与选择办理
-/
def check_2b88db53c693_17 : Rule :=
  ⟨"技术合同买方", "技术合同买方", "", "提取实施该项技术新增留利的3％-5％，奖励为实施技术做出贡献的科技人员", .choice⟩
theorem rule_2b88db53c693_17 (e : Evidence) :
    review check_2b88db53c693_17 e = outcome check_2b88db53c693_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b88db53c693_17.context = .yes ∧ e.party check_2b88db53c693_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b88db53c693_17.action = .yes ∧ qualification check_2b88db53c693_17 e = .yes :=
  review_iff check_2b88db53c693_17 e
example : tests check_2b88db53c693_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第九条（节选）　自然人、法人和非法人组织（以下统称诉求人）可以通过热线自主选择以语音、文字、图片、视频等形式，针对经济调节、市场监管、社会管理、公共服务、生态环境保护等领域提出咨询、求助、投诉、举报、意见建议等非紧急诉求。
适用语境与选择办理
-/
def check_91d11344c4e4_9 : Rule :=
  ⟨"自然人、法人和非法人组织（以下统称诉求人）", "自然人、法人和非法人组织（以下统称诉求人）", "", "通过热线自主选择以语音、文字、图片、视频等形式，针对经济调节、市场监管、社会管理、公共服务、生态环境保护等领域提出咨询、求助、投诉、举报、意见建议等非紧急诉求", .choice⟩
theorem rule_91d11344c4e4_9 (e : Evidence) :
    review check_91d11344c4e4_9 e = outcome check_91d11344c4e4_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_91d11344c4e4_9.context = .yes ∧ e.party check_91d11344c4e4_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91d11344c4e4_9.action = .yes ∧ qualification check_91d11344c4e4_9 e = .yes :=
  review_iff check_91d11344c4e4_9 e
example : tests check_91d11344c4e4_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第四十二条（节选）　市、县（市）区人民政府有关主管部门，应当依托“民心网（8890）民生问题大数据平台”，受理不文明行为的投诉、举报。
适用语境与履行义务
-/
def check_b1296230f444_42 : Rule :=
  ⟨"市、县（市）区人民政府有关主管部门", "市、县（市）区人民政府有关主管部门", "", "依托“民心网（8890）民生问题大数据平台”，受理不文明行为的投诉、举报", .duty⟩
theorem rule_b1296230f444_42 (e : Evidence) :
    review check_b1296230f444_42 e = outcome check_b1296230f444_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1296230f444_42.context = .yes ∧ e.party check_b1296230f444_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1296230f444_42.action = .yes ∧ qualification check_b1296230f444_42 e = .yes :=
  review_iff check_b1296230f444_42 e
example : tests check_b1296230f444_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第十一条（节选）　市、县（市）人民政府应当按照气象灾害防御重点单位界定标准和规范，组织气象主管机构和行业主管部门确定气象灾害防御重点单位，并向社会公布。
适用语境与履行义务
-/
def check_7edc535ebdf6_11 : Rule :=
  ⟨"市、县（市）人民政府", "市、县（市）人民政府", "", "按照气象灾害防御重点单位界定标准和规范，组织气象主管机构和行业主管部门确定气象灾害防御重点单位，并向社会公布", .duty⟩
theorem rule_7edc535ebdf6_11 (e : Evidence) :
    review check_7edc535ebdf6_11 e = outcome check_7edc535ebdf6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7edc535ebdf6_11.context = .yes ∧ e.party check_7edc535ebdf6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7edc535ebdf6_11.action = .yes ∧ qualification check_7edc535ebdf6_11 e = .yes :=
  review_iff check_7edc535ebdf6_11 e
example : tests check_7edc535ebdf6_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第七条（节选）　各相关部门应当建立住宅小区物业管理综合协调和目标责任机制，强化执法部门进小区执法的责任落实，及时依法处置住宅小区内各类违法行为。
适用语境与履行义务
-/
def check_88c5a80c8c16_7 : Rule :=
  ⟨"各相关部门", "各相关部门", "", "建立住宅小区物业管理综合协调和目标责任机制，强化执法部门进小区执法的责任落实，及时依法处置住宅小区内各类违法行为", .duty⟩
theorem rule_88c5a80c8c16_7 (e : Evidence) :
    review check_88c5a80c8c16_7 e = outcome check_88c5a80c8c16_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_88c5a80c8c16_7.context = .yes ∧ e.party check_88c5a80c8c16_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88c5a80c8c16_7.action = .yes ∧ qualification check_88c5a80c8c16_7 e = .yes :=
  review_iff check_88c5a80c8c16_7 e
example : tests check_88c5a80c8c16_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第二十八条（节选）　已分类投放的生活垃圾应当分类收集、分类运输、分类处理。
适用语境与履行义务
-/
def check_6b4fdfd03549_28 : Rule :=
  ⟨"已分类投放的生活垃圾", "已分类投放的生活垃圾", "", "分类收集、分类运输、分类处理", .duty⟩
theorem rule_6b4fdfd03549_28 (e : Evidence) :
    review check_6b4fdfd03549_28 e = outcome check_6b4fdfd03549_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b4fdfd03549_28.context = .yes ∧ e.party check_6b4fdfd03549_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b4fdfd03549_28.action = .yes ∧ qualification check_6b4fdfd03549_28 e = .yes :=
  review_iff check_6b4fdfd03549_28 e
example : tests check_6b4fdfd03549_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
