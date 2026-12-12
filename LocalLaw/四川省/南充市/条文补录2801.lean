import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第六条（节选）　市、县（市、区）人民政府应当推进构建空间布局合理、功能定位准确、四至边界清晰的自然保护地体系，
推进职责核对
-/
def check_ca9bca9bef45_6 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "构建空间布局合理、功能定位准确、四至边界清晰的自然保护地体系"⟩
theorem rule_ca9bca9bef45_6 (e : Evidence) :
    review check_ca9bca9bef45_6 e = .met ↔ fulfilled check_ca9bca9bef45_6 e :=
  met_iff check_ca9bca9bef45_6 e
example : tests check_ca9bca9bef45_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第十条（节选）　东河、西河、螺溪河、西充河、流江河、升钟水库等河流、重点湖库属地县级人民政府应当协同开展水生态环境评价，
协同职责核对
-/
def check_ca9bca9bef45_10 : Rule := ⟨"东河、西河、螺溪河、西充河、流江河、升钟水库等河流、重点湖库属地县级人民政府", .coordination, "协同", "开展水生态环境评价"⟩
theorem rule_ca9bca9bef45_10 (e : Evidence) :
    review check_ca9bca9bef45_10 e = .met ↔ fulfilled check_ca9bca9bef45_10 e :=
  met_iff check_ca9bca9bef45_10 e
example : tests check_ca9bca9bef45_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第二十四条（节选）　起草地方性法规草案应当加强调查研究，
加强工作力度核对
-/
def check_d463517bf8b4_24 : Rule := ⟨"起草地方性法规草案", .strengthen, "加强", "调查研究"⟩
theorem rule_d463517bf8b4_24 (e : Evidence) :
    review check_d463517bf8b4_24 e = .met ↔ fulfilled check_d463517bf8b4_24 e :=
  met_iff check_d463517bf8b4_24 e
example : tests check_d463517bf8b4_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第四十七条（节选）　常务委员会会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d463517bf8b4_47 : Rule := ⟨"常务委员会会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d463517bf8b4_47 (e : Evidence) :
    review check_d463517bf8b4_47 e = .met ↔ fulfilled check_d463517bf8b4_47 e :=
  met_iff check_d463517bf8b4_47 e
example : tests check_d463517bf8b4_47 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第二十七条（节选）　公益性的地方戏剧院（团）应当强化公益属性，
加强工作力度核对
-/
def check_4b4f180cab7f_27 : Rule := ⟨"公益性的地方戏剧院（团）", .strengthen, "强化", "公益属性"⟩
theorem rule_4b4f180cab7f_27 (e : Evidence) :
    review check_4b4f180cab7f_27 e = .met ↔ fulfilled check_4b4f180cab7f_27 e :=
  met_iff check_4b4f180cab7f_27 e
example : tests check_4b4f180cab7f_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第八条（节选）　市、县（市、区）人民政府，镇（乡）人民政府（街道办事处）及机关、团体、企业事业单位、学校、社区、居（村）民委员会等应当加强环境卫生的宣传教育，
加强工作力度核对
-/
def check_421bb1e539e8_8 : Rule := ⟨"市、县（市、区）人民政府，镇（乡）人民政府（街道办事处）及机关、团体、企业事业单位、学校、社区、居（村）民委员会等", .strengthen, "加强", "环境卫生的宣传教育"⟩
theorem rule_421bb1e539e8_8 (e : Evidence) :
    review check_421bb1e539e8_8 e = .met ↔ fulfilled check_421bb1e539e8_8 e :=
  met_iff check_421bb1e539e8_8 e
example : tests check_421bb1e539e8_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第十八条（节选）　市精神文明建设工作机构应当组织制定不文明行为重点治理清单并动态调整。
组织职责核对
-/
def check_8d200477b451_18 : Rule := ⟨"市精神文明建设工作机构", .coordination, "组织", "制定不文明行为重点治理清单并动态调整"⟩
theorem rule_8d200477b451_18 (e : Evidence) :
    review check_8d200477b451_18 e = .met ↔ fulfilled check_8d200477b451_18 e :=
  met_iff check_8d200477b451_18 e
example : tests check_8d200477b451_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第二十五条（节选）　图书馆、博物馆、文化馆等公共文化服务和设施经营管理单位，应当加强公共文化设施建设管理和服务，
加强工作力度核对
-/
def check_8d200477b451_25 : Rule := ⟨"图书馆、博物馆、文化馆等公共文化服务和设施经营管理单位，", .strengthen, "加强", "公共文化设施建设管理和服务"⟩
theorem rule_8d200477b451_25 (e : Evidence) :
    review check_8d200477b451_25 e = .met ↔ fulfilled check_8d200477b451_25 e :=
  met_iff check_8d200477b451_25 e
example : tests check_8d200477b451_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第八条（节选）　每年12月10日为南充市红色资源保护传承主题宣传日，市、县（市、区）人民政府应当组织开展红色资源保护传承宣传、教育等活动。
组织开展职责核对
-/
def check_fc50e20508c1_8 : Rule := ⟨"每年12月10日为南充市红色资源保护传承主题宣传日，市、县（市、区）人民政府", .combined, "组织开展", "红色资源保护传承宣传、教育等活动"⟩
theorem rule_fc50e20508c1_8 (e : Evidence) :
    review check_fc50e20508c1_8 e = .met ↔ fulfilled check_fc50e20508c1_8 e :=
  met_iff check_fc50e20508c1_8 e
example : tests check_fc50e20508c1_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第三十条（节选）　红色资源展示内容和解说词应当征求相关部门的意见，
征求职责核对
-/
def check_fc50e20508c1_30 : Rule := ⟨"红色资源展示内容和解说词", .procedure, "征求", "相关部门的意见"⟩
theorem rule_fc50e20508c1_30 (e : Evidence) :
    review check_fc50e20508c1_30 e = .met ↔ fulfilled check_fc50e20508c1_30 e :=
  met_iff check_fc50e20508c1_30 e
example : tests check_fc50e20508c1_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当推动红色旅游与文化旅游、乡村旅游、生态旅游等融合发展，
推动职责核对
-/
def check_fc50e20508c1_34 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "红色旅游与文化旅游、乡村旅游、生态旅游等融合发展"⟩
theorem rule_fc50e20508c1_34 (e : Evidence) :
    review check_fc50e20508c1_34 e = .met ↔ fulfilled check_fc50e20508c1_34 e :=
  met_iff check_fc50e20508c1_34 e
example : tests check_fc50e20508c1_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
