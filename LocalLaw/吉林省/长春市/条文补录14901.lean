import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第十八条（节选）　市、县（市）区人民政府应当促进政府有关部门、街道办事处、乡（镇）人民政府工作与社区工作的有效衔接，推进社区就业服务、社会保障服务、救助服务、公共卫生服务、文化教育体育服务、公益法律服务、流动人口管理服务、治安服务以及环境绿化美化服务等基本公共服务体系建设。
明示主体的整句履行义务
-/
def check_913c11d90d70_18 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "促进政府有关部门、街道办事处、乡（镇）人民政府工作与社区工作的有效衔接，推进社区就业服务、社会保障服务、救助服务、公共卫生服务、文化教育体育服务、公益法律服务、流动人口管理服务、治安服务以及环境绿化美化服务等基本公共服务体系建设", .duty⟩
theorem rule_913c11d90d70_18 (e : Evidence) :
    review check_913c11d90d70_18 e = outcome check_913c11d90d70_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_913c11d90d70_18.context = .yes ∧ e.party check_913c11d90d70_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_913c11d90d70_18.action = .yes ∧ qualification check_913c11d90d70_18 e = .yes :=
  review_iff check_913c11d90d70_18 e
example : tests check_913c11d90d70_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第二十四条（节选）　市、区人民政府应当优先将危险房屋列入城市建设改造计划。
明示主体的整句履行义务
-/
def check_f9676546c285_24 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "优先将危险房屋列入城市建设改造计划", .duty⟩
theorem rule_f9676546c285_24 (e : Evidence) :
    review check_f9676546c285_24 e = outcome check_f9676546c285_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9676546c285_24.context = .yes ∧ e.party check_f9676546c285_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9676546c285_24.action = .yes ∧ qualification check_f9676546c285_24 e = .yes :=
  review_iff check_f9676546c285_24 e
example : tests check_f9676546c285_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第二十八条（节选）　市和辖有民族乡的县（市）、区人民政府应当有计划地组织教师、医生、科技人员到民族乡工作，帮助民族乡提高中学、小学教学质量和卫生院、所的医疗水平，开展科学技术知识的普及工作和科技人员、专业人员的培训工作，组织和促进科学技术的交流和协作。
明示主体的整句履行义务
-/
def check_0f14257b68c7_28 : Rule :=
  ⟨"市和辖有民族乡的县（市）、区人民政府", "市和辖有民族乡的县（市）、区人民政府", "", "有计划地组织教师、医生、科技人员到民族乡工作，帮助民族乡提高中学、小学教学质量和卫生院、所的医疗水平，开展科学技术知识的普及工作和科技人员、专业人员的培训工作，组织和促进科学技术的交流和协作", .duty⟩
theorem rule_0f14257b68c7_28 (e : Evidence) :
    review check_0f14257b68c7_28 e = outcome check_0f14257b68c7_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f14257b68c7_28.context = .yes ∧ e.party check_0f14257b68c7_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f14257b68c7_28.action = .yes ∧ qualification check_0f14257b68c7_28 e = .yes :=
  review_iff check_0f14257b68c7_28 e
example : tests check_0f14257b68c7_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第二十三条（节选）　市、县（市）区人民政府应当依托冰雪、温泉、黑土地、森林、湖泊、湿地等资源和优质的医疗卫生资源、教育科研资源，开发具有本地特色的综合型生态、冰雪、避暑、工业、康养、研学等旅游产品。
明示主体的整句履行义务
-/
def check_a355a167776d_23 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "依托冰雪、温泉、黑土地、森林、湖泊、湿地等资源和优质的医疗卫生资源、教育科研资源，开发具有本地特色的综合型生态、冰雪、避暑、工业、康养、研学等旅游产品", .duty⟩
theorem rule_a355a167776d_23 (e : Evidence) :
    review check_a355a167776d_23 e = outcome check_a355a167776d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a355a167776d_23.context = .yes ∧ e.party check_a355a167776d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a355a167776d_23.action = .yes ∧ qualification check_a355a167776d_23 e = .yes :=
  review_iff check_a355a167776d_23 e
example : tests check_a355a167776d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第四十一条（节选）　公民、法人和其他组织应当服从人民政府发布的气象灾害应急处置决定、命令，配合实施其依法采取的气象灾害应急措施，开展相应的自救互救行动。
明示主体的整句履行义务
-/
def check_496f77c7568f_41 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "", "服从人民政府发布的气象灾害应急处置决定、命令，配合实施其依法采取的气象灾害应急措施，开展相应的自救互救行动", .duty⟩
theorem rule_496f77c7568f_41 (e : Evidence) :
    review check_496f77c7568f_41 e = outcome check_496f77c7568f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_496f77c7568f_41.context = .yes ∧ e.party check_496f77c7568f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_496f77c7568f_41.action = .yes ∧ qualification check_496f77c7568f_41 e = .yes :=
  review_iff check_496f77c7568f_41 e
example : tests check_496f77c7568f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第十一条（节选）　市、县（市）区人民政府应当对在社会急救医疗工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
明示主体的整句履行义务
-/
def check_ce4d30c74586_11 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "对在社会急救医疗工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励", .duty⟩
theorem rule_ce4d30c74586_11 (e : Evidence) :
    review check_ce4d30c74586_11 e = outcome check_ce4d30c74586_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce4d30c74586_11.context = .yes ∧ e.party check_ce4d30c74586_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce4d30c74586_11.action = .yes ∧ qualification check_ce4d30c74586_11 e = .yes :=
  review_iff check_ce4d30c74586_11 e
example : tests check_ce4d30c74586_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第十二条（节选）　市、县（市）、双阳区、九台区卫生健康主管部门应当根据本市医疗卫生服务体系规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况、医疗机构分布情况、接诊能力和医疗急救需求等因素，建立健全陆上、水面、空中等门类齐全的立体化院前医疗急救网络，合理布局、依法设置院前医疗急救机构。
明示主体的整句履行义务
-/
def check_ce4d30c74586_12 : Rule :=
  ⟨"市、县（市）、双阳区、九台区卫生健康主管部门", "市、县（市）、双阳区、九台区卫生健康主管部门", "", "根据本市医疗卫生服务体系规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况、医疗机构分布情况、接诊能力和医疗急救需求等因素，建立健全陆上、水面、空中等门类齐全的立体化院前医疗急救网络，合理布局、依法设置院前医疗急救机构", .duty⟩
theorem rule_ce4d30c74586_12 (e : Evidence) :
    review check_ce4d30c74586_12 e = outcome check_ce4d30c74586_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce4d30c74586_12.context = .yes ∧ e.party check_ce4d30c74586_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce4d30c74586_12.action = .yes ∧ qualification check_ce4d30c74586_12 e = .yes :=
  review_iff check_ce4d30c74586_12 e
example : tests check_ce4d30c74586_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第三十六条（节选）　街道办事处应当推进辖区平安建设，动员、组织群防群治力量，共同维护社会治安和社会秩序，保障辖区公共安全。
明示主体的整句履行义务
-/
def check_f05c7bb461dc_36 : Rule :=
  ⟨"街道办事处", "街道办事处", "", "推进辖区平安建设，动员、组织群防群治力量，共同维护社会治安和社会秩序，保障辖区公共安全", .duty⟩
theorem rule_f05c7bb461dc_36 (e : Evidence) :
    review check_f05c7bb461dc_36 e = outcome check_f05c7bb461dc_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f05c7bb461dc_36.context = .yes ∧ e.party check_f05c7bb461dc_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f05c7bb461dc_36.action = .yes ∧ qualification check_f05c7bb461dc_36 e = .yes :=
  review_iff check_f05c7bb461dc_36 e
example : tests check_f05c7bb461dc_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第二十九条（节选）　公安机关以及居民委员会、村民委员会等有关组织应当协助执行人民法院发出的人身安全保护令。
明示主体的整句履行义务
-/
def check_b285b05dbf89_29 : Rule :=
  ⟨"公安机关以及居民委员会、村民委员会等有关组织", "公安机关以及居民委员会、村民委员会等有关组织", "", "协助执行人民法院发出的人身安全保护令", .duty⟩
theorem rule_b285b05dbf89_29 (e : Evidence) :
    review check_b285b05dbf89_29 e = outcome check_b285b05dbf89_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b285b05dbf89_29.context = .yes ∧ e.party check_b285b05dbf89_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b285b05dbf89_29.action = .yes ∧ qualification check_b285b05dbf89_29 e = .yes :=
  review_iff check_b285b05dbf89_29 e
example : tests check_b285b05dbf89_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第二十五条（节选）　市、县（市）区人民政府应当根据保护饮用水水源的实际需要，在准保护区内采取工程措施或者建造湿地、水源涵养林和生态隔离带等生态保护措施，积极开展河道疏浚和生态修复，防止水土流失、减轻库区淤积，避免水污染物直接排入饮用水水体，确保饮用水安全。
明示主体的整句履行义务
-/
def check_5c11ad1a5271_25 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "根据保护饮用水水源的实际需要，在准保护区内采取工程措施或者建造湿地、水源涵养林和生态隔离带等生态保护措施，积极开展河道疏浚和生态修复，防止水土流失、减轻库区淤积，避免水污染物直接排入饮用水水体，确保饮用水安全", .duty⟩
theorem rule_5c11ad1a5271_25 (e : Evidence) :
    review check_5c11ad1a5271_25 e = outcome check_5c11ad1a5271_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c11ad1a5271_25.context = .yes ∧ e.party check_5c11ad1a5271_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c11ad1a5271_25.action = .yes ∧ qualification check_5c11ad1a5271_25 e = .yes :=
  review_iff check_5c11ad1a5271_25 e
example : tests check_5c11ad1a5271_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
