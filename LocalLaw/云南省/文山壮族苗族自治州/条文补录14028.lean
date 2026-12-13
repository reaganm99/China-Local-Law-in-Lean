import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第六条（节选）　州、县（市）人民政府应当制定乡村清洁政策措施，规划建设垃圾、污水、废弃物等的清理、收集、贮存、转运、处理和乡村卫生厕所、农村雨污分离等乡村清洁基础设施。
适用语境与履行义务
-/
def check_f9aa647760df_6 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "制定乡村清洁政策措施，规划建设垃圾、污水、废弃物等的清理、收集、贮存、转运、处理和乡村卫生厕所、农村雨污分离等乡村清洁基础设施", .duty⟩
theorem rule_f9aa647760df_6 (e : Evidence) :
    review check_f9aa647760df_6 e = outcome check_f9aa647760df_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9aa647760df_6.context = .yes ∧ e.party check_f9aa647760df_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9aa647760df_6.action = .yes ∧ qualification check_f9aa647760df_6 e = .yes :=
  review_iff check_f9aa647760df_6 e
example : tests check_f9aa647760df_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第三条（节选）　养老服务应当坚持政府主导、社会参与、统筹发展、保障基本、适度普惠的原则。
适用语境与履行义务
-/
def check_c051385cd0d4_3 : Rule :=
  ⟨"养老服务", "养老服务", "", "坚持政府主导、社会参与、统筹发展、保障基本、适度普惠的原则", .duty⟩
theorem rule_c051385cd0d4_3 (e : Evidence) :
    review check_c051385cd0d4_3 e = outcome check_c051385cd0d4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c051385cd0d4_3.context = .yes ∧ e.party check_c051385cd0d4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c051385cd0d4_3.action = .yes ∧ qualification check_c051385cd0d4_3 e = .yes :=
  review_iff check_c051385cd0d4_3 e
example : tests check_c051385cd0d4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第八条（节选）　全社会应当践行社会主义核心价值观，弘扬中华民族传统美德，广泛开展敬老、养老、助老宣传教育活动，形成尊重、关心、帮助老年人的社会风尚。
适用语境与履行义务
-/
def check_c051385cd0d4_8 : Rule :=
  ⟨"全社会", "全社会", "", "践行社会主义核心价值观，弘扬中华民族传统美德，广泛开展敬老、养老、助老宣传教育活动，形成尊重、关心、帮助老年人的社会风尚", .duty⟩
theorem rule_c051385cd0d4_8 (e : Evidence) :
    review check_c051385cd0d4_8 e = outcome check_c051385cd0d4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c051385cd0d4_8.context = .yes ∧ e.party check_c051385cd0d4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c051385cd0d4_8.action = .yes ∧ qualification check_c051385cd0d4_8 e = .yes :=
  review_iff check_c051385cd0d4_8 e
example : tests check_c051385cd0d4_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第十一条（节选）　州、县（市）人民政府在编制国土空间规划时，应当按照人均用地不低于国家和省规定的标准，分区分级规划设置社区养老服务设施，并根据本地经济社会发展水平和养老服务需求等情况逐步提高标准。
适用语境与履行义务
-/
def check_c051385cd0d4_11 : Rule :=
  ⟨"州、县（市）人民政府在编制国土空间规划时", "州、县（市）人民政府在编制国土空间规划时", "", "按照人均用地不低于国家和省规定的标准，分区分级规划设置社区养老服务设施，并根据本地经济社会发展水平和养老服务需求等情况逐步提高标准", .duty⟩
theorem rule_c051385cd0d4_11 (e : Evidence) :
    review check_c051385cd0d4_11 e = outcome check_c051385cd0d4_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c051385cd0d4_11.context = .yes ∧ e.party check_c051385cd0d4_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c051385cd0d4_11.action = .yes ∧ qualification check_c051385cd0d4_11 e = .yes :=
  review_iff check_c051385cd0d4_11 e
example : tests check_c051385cd0d4_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第三十条（节选）　农村地区应当将乡镇卫生院与敬老院、村卫生室与农村日间照料中心统筹规划、毗邻建设。
适用语境与履行义务
-/
def check_c051385cd0d4_30 : Rule :=
  ⟨"农村地区", "农村地区", "", "将乡镇卫生院与敬老院、村卫生室与农村日间照料中心统筹规划、毗邻建设", .duty⟩
theorem rule_c051385cd0d4_30 (e : Evidence) :
    review check_c051385cd0d4_30 e = outcome check_c051385cd0d4_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c051385cd0d4_30.context = .yes ∧ e.party check_c051385cd0d4_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c051385cd0d4_30.action = .yes ∧ qualification check_c051385cd0d4_30 e = .yes :=
  review_iff check_c051385cd0d4_30 e
example : tests check_c051385cd0d4_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第三条（节选）　城市养犬管理活动应当遵循政府依法管理、养犬人自律、基层组织和社会组织参与、社会公众监督相结合的原则。
适用语境与履行义务
-/
def check_448475a3e855_3 : Rule :=
  ⟨"城市养犬管理活动", "城市养犬管理活动", "", "遵循政府依法管理、养犬人自律、基层组织和社会组织参与、社会公众监督相结合的原则", .duty⟩
theorem rule_448475a3e855_3 (e : Evidence) :
    review check_448475a3e855_3 e = outcome check_448475a3e855_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_448475a3e855_3.context = .yes ∧ e.party check_448475a3e855_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_448475a3e855_3.action = .yes ∧ qualification check_448475a3e855_3 e = .yes :=
  review_iff check_448475a3e855_3 e
example : tests check_448475a3e855_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第九条（节选）　公民应当践行社会主义核心价值观，维护社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律法规、公序良俗及其他文明行为规范。
适用语境与履行义务
-/
def check_118e54c98881_9 : Rule :=
  ⟨"公民", "公民", "", "践行社会主义核心价值观，维护社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律法规、公序良俗及其他文明行为规范", .duty⟩
theorem rule_118e54c98881_9 (e : Evidence) :
    review check_118e54c98881_9 e = outcome check_118e54c98881_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_118e54c98881_9.context = .yes ∧ e.party check_118e54c98881_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_118e54c98881_9.action = .yes ∧ qualification check_118e54c98881_9 e = .yes :=
  review_iff check_118e54c98881_9 e
example : tests check_118e54c98881_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第二十五条（节选）　餐饮服务经营者应当主动对消费者进行防止食品浪费提示提醒，配备公勺公筷，为消费者提供安全、卫生、环保、便携的打包服务。
适用语境与履行义务
-/
def check_118e54c98881_25 : Rule :=
  ⟨"餐饮服务经营者", "餐饮服务经营者", "", "主动对消费者进行防止食品浪费提示提醒，配备公勺公筷，为消费者提供安全、卫生、环保、便携的打包服务", .duty⟩
theorem rule_118e54c98881_25 (e : Evidence) :
    review check_118e54c98881_25 e = outcome check_118e54c98881_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_118e54c98881_25.context = .yes ∧ e.party check_118e54c98881_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_118e54c98881_25.action = .yes ∧ qualification check_118e54c98881_25 e = .yes :=
  review_iff check_118e54c98881_25 e
example : tests check_118e54c98881_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当加强辖区河道管理，及时发现、纠正和阻止河道违法行为。
适用语境与履行义务
-/
def check_9f296c1890c0_8 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "", "加强辖区河道管理，及时发现、纠正和阻止河道违法行为", .duty⟩
theorem rule_9f296c1890c0_8 (e : Evidence) :
    review check_9f296c1890c0_8 e = outcome check_9f296c1890c0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f296c1890c0_8.context = .yes ∧ e.party check_9f296c1890c0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f296c1890c0_8.action = .yes ∧ qualification check_9f296c1890c0_8 e = .yes :=
  review_iff check_9f296c1890c0_8 e
example : tests check_9f296c1890c0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第九条（节选）　自治州、县（市）水行政主管部门应当加强对盘龙河干流稼依水库至天保出境口段及其重要支流畴阳河安乐闸至交汇口段、南利河干流八嘎村至小寨村出口段、清水江干流古登寨至坝达出口段、西洋江干流拖派村至南山村出口段等重要河段的管理。
适用语境与履行义务
-/
def check_9f296c1890c0_9 : Rule :=
  ⟨"自治州、县（市）水行政主管部门", "自治州、县（市）水行政主管部门", "", "加强对盘龙河干流稼依水库至天保出境口段及其重要支流畴阳河安乐闸至交汇口段、南利河干流八嘎村至小寨村出口段、清水江干流古登寨至坝达出口段、西洋江干流拖派村至南山村出口段等重要河段的管理", .duty⟩
theorem rule_9f296c1890c0_9 (e : Evidence) :
    review check_9f296c1890c0_9 e = outcome check_9f296c1890c0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f296c1890c0_9.context = .yes ∧ e.party check_9f296c1890c0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f296c1890c0_9.action = .yes ∧ qualification check_9f296c1890c0_9 e = .yes :=
  review_iff check_9f296c1890c0_9 e
example : tests check_9f296c1890c0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第十二条（节选）　河道管理范围的区域，由自治州、县（市）人民政府水行政主管部门统一管理，任何单位和个人不得侵占。
适用语境与禁止行为
-/
def check_9f296c1890c0_12 : Rule :=
  ⟨"河道管理范围的区域，由自治州、县（市）人民政府水行政主管部门统一管理", "任何单位和个人", "", "侵占", .ban⟩
theorem rule_9f296c1890c0_12 (e : Evidence) :
    review check_9f296c1890c0_12 e = outcome check_9f296c1890c0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f296c1890c0_12.context = .yes ∧ e.party check_9f296c1890c0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f296c1890c0_12.action = .yes ∧ qualification check_9f296c1890c0_12 e = .yes :=
  review_iff check_9f296c1890c0_12 e
example : tests check_9f296c1890c0_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第二十二条（节选）　自治州、县（市）人民政府水行政主管部门应当加强河道执法队伍建设，改善执法装备，与相关部门建立信息共享、联合巡查、协同管护、综合整治的工作机制，及时发现和查处河道违法行为。
适用语境与履行义务
-/
def check_9f296c1890c0_22 : Rule :=
  ⟨"自治州、县（市）人民政府水行政主管部门", "自治州、县（市）人民政府水行政主管部门", "", "加强河道执法队伍建设，改善执法装备，与相关部门建立信息共享、联合巡查、协同管护、综合整治的工作机制，及时发现和查处河道违法行为", .duty⟩
theorem rule_9f296c1890c0_22 (e : Evidence) :
    review check_9f296c1890c0_22 e = outcome check_9f296c1890c0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f296c1890c0_22.context = .yes ∧ e.party check_9f296c1890c0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f296c1890c0_22.action = .yes ∧ qualification check_9f296c1890c0_22 e = .yes :=
  review_iff check_9f296c1890c0_22 e
example : tests check_9f296c1890c0_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第二十三条（节选）　依据河道规划编制岸线规划时，应当明确保护区、保留区、控制利用区、开发利用区等分区和岸线控制线方案，并与水功能区划、生态红线、永久基本农田划定等成果相衔接，突出自然岸线保护和生态修复。
适用语境与履行义务
-/
def check_9f296c1890c0_23 : Rule :=
  ⟨"依据河道规划编制岸线规划时", "依据河道规划编制岸线规划时", "", "明确保护区、保留区、控制利用区、开发利用区等分区和岸线控制线方案，并与水功能区划、生态红线、永久基本农田划定等成果相衔接，突出自然岸线保护和生态修复", .duty⟩
theorem rule_9f296c1890c0_23 (e : Evidence) :
    review check_9f296c1890c0_23 e = outcome check_9f296c1890c0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f296c1890c0_23.context = .yes ∧ e.party check_9f296c1890c0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f296c1890c0_23.action = .yes ∧ qualification check_9f296c1890c0_23 e = .yes :=
  review_iff check_9f296c1890c0_23 e
example : tests check_9f296c1890c0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第二十七条（节选）　涉河工程主体项目审查及验收应当有水行政主管部门参加。
适用语境与履行义务
-/
def check_9f296c1890c0_27 : Rule :=
  ⟨"涉河工程主体项目审查及验收", "涉河工程主体项目审查及验收", "", "有水行政主管部门参加", .duty⟩
theorem rule_9f296c1890c0_27 (e : Evidence) :
    review check_9f296c1890c0_27 e = outcome check_9f296c1890c0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f296c1890c0_27.context = .yes ∧ e.party check_9f296c1890c0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f296c1890c0_27.action = .yes ∧ qualification check_9f296c1890c0_27 e = .yes :=
  review_iff check_9f296c1890c0_27 e
example : tests check_9f296c1890c0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
