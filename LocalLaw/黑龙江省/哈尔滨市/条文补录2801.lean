import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第三十三条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_bfd4409ecff7_33 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_bfd4409ecff7_33 (e : Evidence) :
    review check_bfd4409ecff7_33 e = .met ↔ fulfilled check_bfd4409ecff7_33 e :=
  met_iff check_bfd4409ecff7_33 e
example : tests check_bfd4409ecff7_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第四十条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_bfd4409ecff7_40 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_bfd4409ecff7_40 (e : Evidence) :
    review check_bfd4409ecff7_40 e = .met ↔ fulfilled check_bfd4409ecff7_40 e :=
  met_iff check_bfd4409ecff7_40 e
example : tests check_bfd4409ecff7_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第九条（节选）　制定旧址保护规划、审批与旧址有关的建设工程、决定与旧址保护有关的其他重大事项，应当听取专家意见。
听取职责核对
-/
def check_5b477d01b66e_9 : Rule := ⟨"制定旧址保护规划、审批与旧址有关的建设工程、决定与旧址保护有关的其他重大事项，", .procedure, "听取", "专家意见"⟩
theorem rule_5b477d01b66e_9 (e : Evidence) :
    review check_5b477d01b66e_9 e = .met ↔ fulfilled check_5b477d01b66e_9 e :=
  met_iff check_5b477d01b66e_9 e
example : tests check_5b477d01b66e_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第十三条（节选）　相关基层人民政府和街道办事处应当配合有关部门做好养犬管理工作。
配合职责核对
-/
def check_fe3a14d16910_13 : Rule := ⟨"相关基层人民政府和街道办事处", .assistance, "配合", "有关部门做好养犬管理工作"⟩
theorem rule_fe3a14d16910_13 (e : Evidence) :
    review check_fe3a14d16910_13 e = .met ↔ fulfilled check_fe3a14d16910_13 e :=
  met_iff check_fe3a14d16910_13 e
example : tests check_fe3a14d16910_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第五条（节选）　人社部门在劳动保障监察工作中应当听取工会组织的意见和建议。
听取职责核对
-/
def check_0827004afcca_5 : Rule := ⟨"人社部门在劳动保障监察工作中", .procedure, "听取", "工会组织的意见和建议"⟩
theorem rule_0827004afcca_5 (e : Evidence) :
    review check_0827004afcca_5 e = .met ↔ fulfilled check_0827004afcca_5 e :=
  met_iff check_0827004afcca_5 e
example : tests check_0827004afcca_5 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第九条（节选）　人社部门应当加强劳动保障监察信息化建设，
加强工作力度核对
-/
def check_0827004afcca_9 : Rule := ⟨"人社部门", .strengthen, "加强", "劳动保障监察信息化建设"⟩
theorem rule_0827004afcca_9 (e : Evidence) :
    review check_0827004afcca_9 e = .met ↔ fulfilled check_0827004afcca_9 e :=
  met_iff check_0827004afcca_9 e
example : tests check_0827004afcca_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第四十一条（节选）　在旧城区改建过程中，应当加强历史文化街区、历史文化风貌区与外围区域道路衔接，
加强工作力度核对
-/
def check_826390397154_41 : Rule := ⟨"在旧城区改建过程中，", .strengthen, "加强", "历史文化街区、历史文化风貌区与外围区域道路衔接"⟩
theorem rule_826390397154_41 (e : Evidence) :
    review check_826390397154_41 e = .met ↔ fulfilled check_826390397154_41 e :=
  met_iff check_826390397154_41 e
example : tests check_826390397154_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第六十四条（节选）　市、区县（市）人民政府及其相关部门、保护责任人应当支持教育部门和学校建立学生定期参观博物馆、展览馆、艺术馆等历史建筑的长效机制。
支持职责核对
-/
def check_826390397154_64 : Rule := ⟨"市、区县（市）人民政府及其相关部门、保护责任人", .assistance, "支持", "教育部门和学校建立学生定期参观博物馆、展览馆、艺术馆等历史建筑的长效机制"⟩
theorem rule_826390397154_64 (e : Evidence) :
    review check_826390397154_64 e = .met ↔ fulfilled check_826390397154_64 e :=
  met_iff check_826390397154_64 e
example : tests check_826390397154_64 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第二十九条（节选）　污水处理设施建设应当统筹考虑污泥处理处置，
统筹职责核对
-/
def check_36aa82c3d685_29 : Rule := ⟨"污水处理设施建设", .coordination, "统筹", "考虑污泥处理处置"⟩
theorem rule_36aa82c3d685_29 (e : Evidence) :
    review check_36aa82c3d685_29 e = .met ↔ fulfilled check_36aa82c3d685_29 e :=
  met_iff check_36aa82c3d685_29 e
example : tests check_36aa82c3d685_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第三十二条（节选）　市、区县（市）人民政府应当鼓励污水处理再生利用，
鼓励职责核对
-/
def check_36aa82c3d685_32 : Rule := ⟨"市、区县（市）人民政府", .promotion, "鼓励", "污水处理再生利用"⟩
theorem rule_36aa82c3d685_32 (e : Evidence) :
    review check_36aa82c3d685_32 e = .met ↔ fulfilled check_36aa82c3d685_32 e :=
  met_iff check_36aa82c3d685_32 e
example : tests check_36aa82c3d685_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第七条（节选）　大众传播媒体应当加强维护和保障妇女权益的宣传，
加强工作力度核对
-/
def check_7cb2c352e524_7 : Rule := ⟨"大众传播媒体", .strengthen, "加强", "维护和保障妇女权益的宣传"⟩
theorem rule_7cb2c352e524_7 (e : Evidence) :
    review check_7cb2c352e524_7 e = .met ↔ fulfilled check_7cb2c352e524_7 e :=
  met_iff check_7cb2c352e524_7 e
example : tests check_7cb2c352e524_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第二十二条（节选）　从事客运出租汽车经营活动的驾驶员应当参加驾驶员从业资格考试，
参加职责核对
-/
def check_cde91cab2cd8_22 : Rule := ⟨"从事客运出租汽车经营活动的驾驶员", .procedure, "参加", "驾驶员从业资格考试"⟩
theorem rule_cde91cab2cd8_22 (e : Evidence) :
    review check_cde91cab2cd8_22 e = .met ↔ fulfilled check_cde91cab2cd8_22 e :=
  met_iff check_cde91cab2cd8_22 e
example : tests check_cde91cab2cd8_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第十一条（节选）　市人民政府应当加大财政支持力度。
加强工作力度核对
-/
def check_4e8c88a4fc02_11 : Rule := ⟨"市人民政府", .strengthen, "加大", "财政支持力度"⟩
theorem rule_4e8c88a4fc02_11 (e : Evidence) :
    review check_4e8c88a4fc02_11 e = .met ↔ fulfilled check_4e8c88a4fc02_11 e :=
  met_iff check_4e8c88a4fc02_11 e
example : tests check_4e8c88a4fc02_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第八条（节选）　市、县（市）人民政府应当鼓励散装水泥、预拌混凝土的发展应用，
鼓励职责核对
-/
def check_09fb2516b39b_8 : Rule := ⟨"市、县（市）人民政府", .promotion, "鼓励", "散装水泥、预拌混凝土的发展应用"⟩
theorem rule_09fb2516b39b_8 (e : Evidence) :
    review check_09fb2516b39b_8 e = .met ↔ fulfilled check_09fb2516b39b_8 e :=
  met_iff check_09fb2516b39b_8 e
example : tests check_09fb2516b39b_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第二十八条（节选）　市、区县（市）人民政府应当鼓励开展文明城市、文明村镇、文明单位、文明窗口、文明校园、文明社区、文明家庭等群众性精神文明创建活动，
鼓励职责核对
-/
def check_0f638236db51_28 : Rule := ⟨"市、区县（市）人民政府", .promotion, "鼓励", "开展文明城市、文明村镇、文明单位、文明窗口、文明校园、文明社区、文明家庭等群众性精神文明创建活动"⟩
theorem rule_0f638236db51_28 (e : Evidence) :
    review check_0f638236db51_28 e = .met ↔ fulfilled check_0f638236db51_28 e :=
  met_iff check_0f638236db51_28 e
example : tests check_0f638236db51_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第十一条（节选）　市人民政府和沿江区、县人民政府应当支持文化产业与旅游产业融合发展，
支持职责核对
-/
def check_f97717d27600_11 : Rule := ⟨"市人民政府和沿江区、县人民政府", .assistance, "支持", "文化产业与旅游产业融合发展"⟩
theorem rule_f97717d27600_11 (e : Evidence) :
    review check_f97717d27600_11 e = .met ↔ fulfilled check_f97717d27600_11 e :=
  met_iff check_f97717d27600_11 e
example : tests check_f97717d27600_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第十八条（节选）　市人民政府和沿江区、县人民政府应当鼓励和支持院校、科研机构等单位依托自然生态资源、文化遗产资源、爱国主义教育基地、旅游景区等建设研学实践教育基地，
鼓励支持职责核对
-/
def check_f97717d27600_18 : Rule := ⟨"市人民政府和沿江区、县人民政府", .combined, "鼓励和支持", "院校、科研机构等单位依托自然生态资源、文化遗产资源、爱国主义教育基地、旅游景区等建设研学实践教育基地"⟩
theorem rule_f97717d27600_18 (e : Evidence) :
    review check_f97717d27600_18 e = .met ↔ fulfilled check_f97717d27600_18 e :=
  met_iff check_f97717d27600_18 e
example : tests check_f97717d27600_18 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第二十六条（节选）　市人民政府和沿江区、县人民政府应当引导支持市场主体投资沿江旅游产业，
引导职责核对
-/
def check_f97717d27600_26 : Rule := ⟨"市人民政府和沿江区、县人民政府", .promotion, "引导", "支持市场主体投资沿江旅游产业"⟩
theorem rule_f97717d27600_26 (e : Evidence) :
    review check_f97717d27600_26 e = .met ↔ fulfilled check_f97717d27600_26 e :=
  met_iff check_f97717d27600_26 e
example : tests check_f97717d27600_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第十一条（节选）　市、区县（市）人民政府应当推进村庄清洁行动，
推进职责核对
-/
def check_1f3345a79058_11 : Rule := ⟨"市、区县（市）人民政府", .promotion, "推进", "村庄清洁行动"⟩
theorem rule_1f3345a79058_11 (e : Evidence) :
    review check_1f3345a79058_11 e = .met ↔ fulfilled check_1f3345a79058_11 e :=
  met_iff check_1f3345a79058_11 e
example : tests check_1f3345a79058_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第十二条（节选）　市、区县（市）人民政府应当推进农贸市场合理布局和标准化建设，
推进职责核对
-/
def check_1f3345a79058_12 : Rule := ⟨"市、区县（市）人民政府", .promotion, "推进", "农贸市场合理布局和标准化建设"⟩
theorem rule_1f3345a79058_12 (e : Evidence) :
    review check_1f3345a79058_12 e = .met ↔ fulfilled check_1f3345a79058_12 e :=
  met_iff check_1f3345a79058_12 e
example : tests check_1f3345a79058_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第三十条（节选）　市、区县（市）爱卫会应当组织开展控烟宣传教育，
组织开展职责核对
-/
def check_1f3345a79058_30 : Rule := ⟨"市、区县（市）爱卫会", .combined, "组织开展", "控烟宣传教育"⟩
theorem rule_1f3345a79058_30 (e : Evidence) :
    review check_1f3345a79058_30 e = .met ↔ fulfilled check_1f3345a79058_30 e :=
  met_iff check_1f3345a79058_30 e
example : tests check_1f3345a79058_30 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第二十四条（节选）　居民住宅小区电梯存在严重事故隐患，不采取更新、改造、修理难以消除隐患且相关方对经费筹集、整改方案等未达成一致的，所在地街道办事处、乡镇人民政府应当组织电梯使用管理单位、业主代表共同商议，
组织职责核对
-/
def check_7772e4cc1411_24 : Rule := ⟨"居民住宅小区电梯存在严重事故隐患，不采取更新、改造、修理难以消除隐患且相关方对经费筹集、整改方案等未达成一致的，所在地街道办事处、乡镇人民政府", .coordination, "组织", "电梯使用管理单位、业主代表共同商议"⟩
theorem rule_7772e4cc1411_24 (e : Evidence) :
    review check_7772e4cc1411_24 e = .met ↔ fulfilled check_7772e4cc1411_24 e :=
  met_iff check_7772e4cc1411_24 e
example : tests check_7772e4cc1411_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第三十三条（节选）　社会信用主管部门、信用信息提供单位，应当加强社会信用信息安全防护，
加强工作力度核对
-/
def check_94544702489d_33 : Rule := ⟨"社会信用主管部门、信用信息提供单位，", .strengthen, "加强", "社会信用信息安全防护"⟩
theorem rule_94544702489d_33 (e : Evidence) :
    review check_94544702489d_33 e = .met ↔ fulfilled check_94544702489d_33 e :=
  met_iff check_94544702489d_33 e
example : tests check_94544702489d_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第八条（节选）　市、区文物行政部门，以及遗址所在地的镇人民政府、街道办事处，应当组织开展遗址保护宣传教育，
组织开展职责核对
-/
def check_0413cc6581f6_8 : Rule := ⟨"市、区文物行政部门，以及遗址所在地的镇人民政府、街道办事处，", .combined, "组织开展", "遗址保护宣传教育"⟩
theorem rule_0413cc6581f6_8 (e : Evidence) :
    review check_0413cc6581f6_8 e = .met ↔ fulfilled check_0413cc6581f6_8 e :=
  met_iff check_0413cc6581f6_8 e
example : tests check_0413cc6581f6_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市高水平开放促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
原文节选
第七条（节选）　市人民政府及有关部门应当支持中国（黑龙江）自由贸易试验区哈尔滨片区、哈尔滨综合保税区、哈尔滨临空经济区（以下统称功能区）根据功能定位，
支持职责核对
-/
def check_d11c90ac11e8_7 : Rule := ⟨"市人民政府及有关部门", .assistance, "支持", "中国（黑龙江）自由贸易试验区哈尔滨片区、哈尔滨综合保税区、哈尔滨临空经济区（以下统称功能区）根据功能定位"⟩
theorem rule_d11c90ac11e8_7 (e : Evidence) :
    review check_d11c90ac11e8_7 e = .met ↔ fulfilled check_d11c90ac11e8_7 e :=
  met_iff check_d11c90ac11e8_7 e
example : tests check_d11c90ac11e8_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
