import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第十三条（节选）　自治区人民政府有关部门提出的立法建议项目，自治区司法行政部门应当组织全面审查，
组织职责核对
-/
def check_a43a4efdddf9_13 : Rule := ⟨"自治区人民政府有关部门提出的立法建议项目，自治区司法行政部门", .coordination, "组织", "全面审查"⟩
theorem rule_a43a4efdddf9_13 (e : Evidence) :
    review check_a43a4efdddf9_13 e = .met ↔ fulfilled check_a43a4efdddf9_13 e :=
  met_iff check_a43a4efdddf9_13 e
example : tests check_a43a4efdddf9_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第五十六条（节选）　常务委员会法制工作机构对报请批准的地方性法规、自治条例和单行条例，应当征求有关的专门委员会、机关、组织的意见。
征求职责核对
-/
def check_a43a4efdddf9_56 : Rule := ⟨"常务委员会法制工作机构对报请批准的地方性法规、自治条例和单行条例，", .procedure, "征求", "有关的专门委员会、机关、组织的意见"⟩
theorem rule_a43a4efdddf9_56 (e : Evidence) :
    review check_a43a4efdddf9_56 e = .met ↔ fulfilled check_a43a4efdddf9_56 e :=
  met_iff check_a43a4efdddf9_56 e
example : tests check_a43a4efdddf9_56 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第十条（节选）　预备会议前，各代表团应当组织代表审议自治区人民代表大会常务委员会提出的主席团和秘书长名单草案，
组织职责核对
-/
def check_f8fbae7d799a_10 : Rule := ⟨"预备会议前，各代表团", .coordination, "组织", "代表审议自治区人民代表大会常务委员会提出的主席团和秘书长名单草案"⟩
theorem rule_f8fbae7d799a_10 (e : Evidence) :
    review check_f8fbae7d799a_10 e = .met ↔ fulfilled check_f8fbae7d799a_10 e :=
  met_iff check_f8fbae7d799a_10 e
example : tests check_f8fbae7d799a_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第二十四条（节选）　自治区人民政府、新疆生产建设兵团应当推进兵地在维稳、经济、社会、文化、生态环境保护、干部人才等领域深度融合，
推进职责核对
-/
def check_4959a571f2ad_24 : Rule := ⟨"自治区人民政府、新疆生产建设兵团", .promotion, "推进", "兵地在维稳、经济、社会、文化、生态环境保护、干部人才等领域深度融合"⟩
theorem rule_4959a571f2ad_24 (e : Evidence) :
    review check_4959a571f2ad_24 e = .met ↔ fulfilled check_4959a571f2ad_24 e :=
  met_iff check_4959a571f2ad_24 e
example : tests check_4959a571f2ad_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第三十条（节选）　高等学校、科研院所、学术团体等应当加强中华民族共同体历史、中华民族多元一体格局的研究，
加强工作力度核对
-/
def check_4959a571f2ad_30 : Rule := ⟨"高等学校、科研院所、学术团体等", .strengthen, "加强", "中华民族共同体历史、中华民族多元一体格局的研究"⟩
theorem rule_4959a571f2ad_30 (e : Evidence) :
    review check_4959a571f2ad_30 e = .met ↔ fulfilled check_4959a571f2ad_30 e :=
  met_iff check_4959a571f2ad_30 e
example : tests check_4959a571f2ad_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第四十一条（节选）　宣传、文化、网信等部门、单位应当鼓励和支持创作反映新疆和谐稳定、民族团结、欣欣向荣、奋发昂扬新面貌的优秀文学作品、艺术作品、广播电视电影节目，
鼓励支持职责核对
-/
def check_4959a571f2ad_41 : Rule := ⟨"宣传、文化、网信等部门、单位", .combined, "鼓励和支持", "创作反映新疆和谐稳定、民族团结、欣欣向荣、奋发昂扬新面貌的优秀文学作品、艺术作品、广播电视电影节目"⟩
theorem rule_4959a571f2ad_41 (e : Evidence) :
    review check_4959a571f2ad_41 e = .met ↔ fulfilled check_4959a571f2ad_41 e :=
  met_iff check_4959a571f2ad_41 e
example : tests check_4959a571f2ad_41 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第六条（节选）　对跨区域、跨部门、跨行业和涉及人数众多、社会影响较大的矛盾纠纷，应当加强联动配合，
加强工作力度核对
-/
def check_ddd6bba47abd_6 : Rule := ⟨"对跨区域、跨部门、跨行业和涉及人数众多、社会影响较大的矛盾纠纷，", .strengthen, "加强", "联动配合"⟩
theorem rule_ddd6bba47abd_6 (e : Evidence) :
    review check_ddd6bba47abd_6 e = .met ↔ fulfilled check_ddd6bba47abd_6 e :=
  met_iff check_ddd6bba47abd_6 e
example : tests check_ddd6bba47abd_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第十一条（节选）　人民法院应当推动诉讼与非诉讼协同衔接机制落实，
推动职责核对
-/
def check_ddd6bba47abd_11 : Rule := ⟨"人民法院", .promotion, "推动", "诉讼与非诉讼协同衔接机制落实"⟩
theorem rule_ddd6bba47abd_11 (e : Evidence) :
    review check_ddd6bba47abd_11 e = .met ↔ fulfilled check_ddd6bba47abd_11 e :=
  met_iff check_ddd6bba47abd_11 e
example : tests check_ddd6bba47abd_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第十七条（节选）　边境地区应当加强矛盾纠纷调解组织和服务机构建设，
加强工作力度核对
-/
def check_ddd6bba47abd_17 : Rule := ⟨"边境地区", .strengthen, "加强", "矛盾纠纷调解组织和服务机构建设"⟩
theorem rule_ddd6bba47abd_17 (e : Evidence) :
    review check_ddd6bba47abd_17 e = .met ↔ fulfilled check_ddd6bba47abd_17 e :=
  met_iff check_ddd6bba47abd_17 e
example : tests check_ddd6bba47abd_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第四十五条（节选）　各级矛盾纠纷多元化解工作领导机构应当推动相关矛盾纠纷化解信息系统贯通融合，
推动职责核对
-/
def check_ddd6bba47abd_45 : Rule := ⟨"各级矛盾纠纷多元化解工作领导机构", .promotion, "推动", "相关矛盾纠纷化解信息系统贯通融合"⟩
theorem rule_ddd6bba47abd_45 (e : Evidence) :
    review check_ddd6bba47abd_45 e = .met ↔ fulfilled check_ddd6bba47abd_45 e :=
  met_iff check_ddd6bba47abd_45 e
example : tests check_ddd6bba47abd_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第四十六条（节选）　丝绸之路经济带创新驱动发展试验区、乌昌石国家自主创新示范区所在地县级以上人民政府以及国家高新区管理机构应当加大对科技创新的财政性资金投入力度，
加强工作力度核对
-/
def check_a983a44f3999_46 : Rule := ⟨"丝绸之路经济带创新驱动发展试验区、乌昌石国家自主创新示范区所在地县级以上人民政府以及国家高新区管理机构", .strengthen, "加大", "对科技创新的财政性资金投入力度"⟩
theorem rule_a983a44f3999_46 (e : Evidence) :
    review check_a983a44f3999_46 e = .met ↔ fulfilled check_a983a44f3999_46 e :=
  met_iff check_a983a44f3999_46 e
example : tests check_a983a44f3999_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第十四条（节选）　规划、设计和建设车站、机场、公路、铁路、城市道路、桥梁、城市轨道等建设项目，建设单位应当统筹通信设施的建设需求，
统筹职责核对
-/
def check_3afcb192b6e7_14 : Rule := ⟨"规划、设计和建设车站、机场、公路、铁路、城市道路、桥梁、城市轨道等建设项目，建设单位", .coordination, "统筹", "通信设施的建设需求"⟩
theorem rule_3afcb192b6e7_14 (e : Evidence) :
    review check_3afcb192b6e7_14 e = .met ↔ fulfilled check_3afcb192b6e7_14 e :=
  met_iff check_3afcb192b6e7_14 e
example : tests check_3afcb192b6e7_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第四十四条（节选）　中哈合作中心应当推动经贸、文化、医疗、教育、会展、金融、科技等领域的开放合作，
推动职责核对
-/
def check_8dbf4e1cf7ea_44 : Rule := ⟨"中哈合作中心", .promotion, "推动", "经贸、文化、医疗、教育、会展、金融、科技等领域的开放合作"⟩
theorem rule_8dbf4e1cf7ea_44 (e : Evidence) :
    review check_8dbf4e1cf7ea_44 e = .met ↔ fulfilled check_8dbf4e1cf7ea_44 e :=
  met_iff check_8dbf4e1cf7ea_44 e
example : tests check_8dbf4e1cf7ea_44 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
