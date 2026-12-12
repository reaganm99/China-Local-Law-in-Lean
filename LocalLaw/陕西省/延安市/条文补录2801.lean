import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第十一条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作委员会和法制工作委员会、办公室应当督促立法规划、立法计划的落实。
督促职责核对
-/
def check_eda75d09a9c1_11 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会有关的工作委员会和法制工作委员会、办公室", .procedure, "督促", "立法规划、立法计划的落实"⟩
theorem rule_eda75d09a9c1_11 (e : Evidence) :
    review check_eda75d09a9c1_11 e = .met ↔ fulfilled check_eda75d09a9c1_11 e :=
  met_iff check_eda75d09a9c1_11 e
example : tests check_eda75d09a9c1_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第二十条（节选）　专门委员会和工作委员会进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_eda75d09a9c1_20 : Rule := ⟨"专门委员会和工作委员会进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_eda75d09a9c1_20 (e : Evidence) :
    review check_eda75d09a9c1_20 e = .met ↔ fulfilled check_eda75d09a9c1_20 e :=
  met_iff check_eda75d09a9c1_20 e
example : tests check_eda75d09a9c1_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_eda75d09a9c1_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_eda75d09a9c1_22 (e : Evidence) :
    review check_eda75d09a9c1_22 e = .met ↔ fulfilled check_eda75d09a9c1_22 e :=
  met_iff check_eda75d09a9c1_22 e
example : tests check_eda75d09a9c1_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第三十三条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_eda75d09a9c1_33 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_eda75d09a9c1_33 (e : Evidence) :
    review check_eda75d09a9c1_33 e = .met ↔ fulfilled check_eda75d09a9c1_33 e :=
  met_iff check_eda75d09a9c1_33 e
example : tests check_eda75d09a9c1_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第五十九条（节选）　学校、幼儿园应当组织开展生活垃圾源头减量和分类知识教育，
组织开展职责核对
-/
def check_acb4bdf41d93_59 : Rule := ⟨"学校、幼儿园", .combined, "组织开展", "生活垃圾源头减量和分类知识教育"⟩
theorem rule_acb4bdf41d93_59 (e : Evidence) :
    review check_acb4bdf41d93_59 e = .met ↔ fulfilled check_acb4bdf41d93_59 e :=
  met_iff check_acb4bdf41d93_59 e
example : tests check_acb4bdf41d93_59 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当推进新能源机动车、非道路移动机械配套基础设施规划建设，
推进职责核对
-/
def check_9baf11b4df71_36 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "新能源机动车、非道路移动机械配套基础设施规划建设"⟩
theorem rule_9baf11b4df71_36 (e : Evidence) :
    review check_9baf11b4df71_36 e = .met ↔ fulfilled check_9baf11b4df71_36 e :=
  met_iff check_9baf11b4df71_36 e
example : tests check_9baf11b4df71_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第三十四条（节选）　乡（镇）人民政府、街道办事处、村民委员会、居民委员会应当配合有关部门划定畜禽养殖区域，
配合职责核对
-/
def check_58458c5574c3_34 : Rule := ⟨"乡（镇）人民政府、街道办事处、村民委员会、居民委员会", .assistance, "配合", "有关部门划定畜禽养殖区域"⟩
theorem rule_58458c5574c3_34 (e : Evidence) :
    review check_58458c5574c3_34 e = .met ↔ fulfilled check_58458c5574c3_34 e :=
  met_iff check_58458c5574c3_34 e
example : tests check_58458c5574c3_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第二十九条（节选）　市、县（市、区）精神文明建设指导委员会办公室应当组织开展延安精神和革命传统、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律法规宣传教育，
组织开展职责核对
-/
def check_ba56def81081_29 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会办公室", .combined, "组织开展", "延安精神和革命传统、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律法规宣传教育"⟩
theorem rule_ba56def81081_29 (e : Evidence) :
    review check_ba56def81081_29 e = .met ↔ fulfilled check_ba56def81081_29 e :=
  met_iff check_ba56def81081_29 e
example : tests check_ba56def81081_29 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当鼓励和支持海绵城市建设科学研究和先进适用技术、设备及材料的推广应用；
鼓励支持职责核对
-/
def check_4c81fa3ef5d0_22 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .combined, "鼓励和支持", "海绵城市建设科学研究和先进适用技术、设备及材料的推广应用"⟩
theorem rule_4c81fa3ef5d0_22 (e : Evidence) :
    review check_4c81fa3ef5d0_22 e = .met ↔ fulfilled check_4c81fa3ef5d0_22 e :=
  met_iff check_4c81fa3ef5d0_22 e
example : tests check_4c81fa3ef5d0_22 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第十三条（节选）　市、县（市、区）苹果产业主管部门应当指导苹果生产经营者，
指导职责核对
-/
def check_3cef652fa6bf_13 : Rule := ⟨"市、县（市、区）苹果产业主管部门", .assistance, "指导", "苹果生产经营者"⟩
theorem rule_3cef652fa6bf_13 (e : Evidence) :
    review check_3cef652fa6bf_13 e = .met ↔ fulfilled check_3cef652fa6bf_13 e :=
  met_iff check_3cef652fa6bf_13 e
example : tests check_3cef652fa6bf_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当推进苹果产业投入品电子信息监管平台建设，
推进职责核对
-/
def check_3cef652fa6bf_17 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "推进", "苹果产业投入品电子信息监管平台建设"⟩
theorem rule_3cef652fa6bf_17 (e : Evidence) :
    review check_3cef652fa6bf_17 e = .met ↔ fulfilled check_3cef652fa6bf_17 e :=
  met_iff check_3cef652fa6bf_17 e
example : tests check_3cef652fa6bf_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第三条（节选）　魏长城所在地镇人民政府、街道办事处应当配合上级人民政府及有关部门做好魏长城保护相关工作。
配合职责核对
-/
def check_e7cd2e14b1ae_3 : Rule := ⟨"魏长城所在地镇人民政府、街道办事处", .assistance, "配合", "上级人民政府及有关部门做好魏长城保护相关工作"⟩
theorem rule_e7cd2e14b1ae_3 (e : Evidence) :
    review check_e7cd2e14b1ae_3 e = .met ↔ fulfilled check_e7cd2e14b1ae_3 e :=
  met_iff check_e7cd2e14b1ae_3 e
example : tests check_e7cd2e14b1ae_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第十七条（节选）　市、魏长城所在地的县人民政府文物主管部门应当推进魏长城资源信息化管理，
推进职责核对
-/
def check_e7cd2e14b1ae_17 : Rule := ⟨"市、魏长城所在地的县人民政府文物主管部门", .promotion, "推进", "魏长城资源信息化管理"⟩
theorem rule_e7cd2e14b1ae_17 (e : Evidence) :
    review check_e7cd2e14b1ae_17 e = .met ↔ fulfilled check_e7cd2e14b1ae_17 e :=
  met_iff check_e7cd2e14b1ae_17 e
example : tests check_e7cd2e14b1ae_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
