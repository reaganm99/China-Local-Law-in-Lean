import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第七条（节选）　市、县（市、区）人民政府应当支持职业学校、企业，
支持职责核对
-/
def check_ff80da77009e_7 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "职业学校、企业"⟩
theorem rule_ff80da77009e_7 (e : Evidence) :
    review check_ff80da77009e_7 e = .met ↔ fulfilled check_ff80da77009e_7 e :=
  met_iff check_ff80da77009e_7 e
example : tests check_ff80da77009e_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第二十六条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3416fc61315e_26 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3416fc61315e_26 (e : Evidence) :
    review check_3416fc61315e_26 e = .met ↔ fulfilled check_3416fc61315e_26 e :=
  met_iff check_3416fc61315e_26 e
example : tests check_3416fc61315e_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第四十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3416fc61315e_43 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3416fc61315e_43 (e : Evidence) :
    review check_3416fc61315e_43 e = .met ↔ fulfilled check_3416fc61315e_43 e :=
  met_iff check_3416fc61315e_43 e
example : tests check_3416fc61315e_43 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第二十七条（节选）　教育部门应当会同文化广电和旅游（文物）部门编写适合中小学生特点的大运河文化读本读物，
会同职责核对
-/
def check_cf5176a3d232_27 : Rule := ⟨"教育部门", .coordination, "会同", "文化广电和旅游（文物）部门编写适合中小学生特点的大运河文化读本读物"⟩
theorem rule_cf5176a3d232_27 (e : Evidence) :
    review check_cf5176a3d232_27 e = .met ↔ fulfilled check_cf5176a3d232_27 e :=
  met_iff check_cf5176a3d232_27 e
example : tests check_cf5176a3d232_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第三十四条（节选）　新建、改建、扩建城市道路，应当统筹考虑非机动车的停放需要，
统筹职责核对
-/
def check_0512061ac914_34 : Rule := ⟨"新建、改建、扩建城市道路，", .coordination, "统筹", "考虑非机动车的停放需要"⟩
theorem rule_0512061ac914_34 (e : Evidence) :
    review check_0512061ac914_34 e = .met ↔ fulfilled check_0512061ac914_34 e :=
  met_iff check_0512061ac914_34 e
example : tests check_0512061ac914_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第二十七条（节选）　生态环境主管部门应当组织建立扬尘污染环境监测网络，
组织职责核对
-/
def check_6a78c034ec17_27 : Rule := ⟨"生态环境主管部门", .coordination, "组织", "建立扬尘污染环境监测网络"⟩
theorem rule_6a78c034ec17_27 (e : Evidence) :
    review check_6a78c034ec17_27 e = .met ↔ fulfilled check_6a78c034ec17_27 e :=
  met_iff check_6a78c034ec17_27 e
example : tests check_6a78c034ec17_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第十条（节选）　编制城乡生活垃圾分类和治理专项规划，应当统筹安排生活垃圾分类转运、处置等设施的布局和用地。
统筹职责核对
-/
def check_de53272b50a8_10 : Rule := ⟨"编制城乡生活垃圾分类和治理专项规划，", .coordination, "统筹", "安排生活垃圾分类转运、处置等设施的布局和用地"⟩
theorem rule_de53272b50a8_10 (e : Evidence) :
    review check_de53272b50a8_10 e = .met ↔ fulfilled check_de53272b50a8_10 e :=
  met_iff check_de53272b50a8_10 e
example : tests check_de53272b50a8_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第三条（节选）　畜禽养殖污染防治应当统筹考虑保护生态环境与促进畜禽养殖业发展的需要，
统筹职责核对
-/
def check_71acaa7a4db3_3 : Rule := ⟨"畜禽养殖污染防治", .coordination, "统筹", "考虑保护生态环境与促进畜禽养殖业发展的需要"⟩
theorem rule_71acaa7a4db3_3 (e : Evidence) :
    review check_71acaa7a4db3_3 e = .met ↔ fulfilled check_71acaa7a4db3_3 e :=
  met_iff check_71acaa7a4db3_3 e
example : tests check_71acaa7a4db3_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第十条（节选）　市、县（市、区）农业农村主管部门应当会同市生态环境主管部门及其派出机构组织编制畜禽养殖业发展规划，
会同职责核对
-/
def check_71acaa7a4db3_10 : Rule := ⟨"市、县（市、区）农业农村主管部门", .coordination, "会同", "市生态环境主管部门及其派出机构组织编制畜禽养殖业发展规划"⟩
theorem rule_71acaa7a4db3_10 (e : Evidence) :
    review check_71acaa7a4db3_10 e = .met ↔ fulfilled check_71acaa7a4db3_10 e :=
  met_iff check_71acaa7a4db3_10 e
example : tests check_71acaa7a4db3_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第十七条（节选）　市、县（市、区）人民政府以及功能区管委会应当鼓励和支持研究、推广、应用先进技术和装备，
鼓励支持职责核对
-/
def check_71acaa7a4db3_17 : Rule := ⟨"市、县（市、区）人民政府以及功能区管委会", .combined, "鼓励和支持", "研究、推广、应用先进技术和装备"⟩
theorem rule_71acaa7a4db3_17 (e : Evidence) :
    review check_71acaa7a4db3_17 e = .met ↔ fulfilled check_71acaa7a4db3_17 e :=
  met_iff check_71acaa7a4db3_17 e
example : tests check_71acaa7a4db3_17 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第二十七条（节选）　林业、住房和城乡建设等部门和风景名胜区管委会应当加强对古树名木和古树后续资源的保护，
加强工作力度核对
-/
def check_d20a6d265fb1_27 : Rule := ⟨"林业、住房和城乡建设等部门和风景名胜区管委会", .strengthen, "加强", "对古树名木和古树后续资源的保护"⟩
theorem rule_d20a6d265fb1_27 (e : Evidence) :
    review check_d20a6d265fb1_27 e = .met ↔ fulfilled check_d20a6d265fb1_27 e :=
  met_iff check_d20a6d265fb1_27 e
example : tests check_d20a6d265fb1_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第十五条（节选）　对流传区域不限于本市范围的非物质文化遗产代表性项目，文化主管部门和其他有关部门应当支持本地项目保护单位、代表性传承人与外地进行交流合作，
支持职责核对
-/
def check_c75f1b44cabf_15 : Rule := ⟨"对流传区域不限于本市范围的非物质文化遗产代表性项目，文化主管部门和其他有关部门", .assistance, "支持", "本地项目保护单位、代表性传承人与外地进行交流合作"⟩
theorem rule_c75f1b44cabf_15 (e : Evidence) :
    review check_c75f1b44cabf_15 e = .met ↔ fulfilled check_c75f1b44cabf_15 e :=
  met_iff check_c75f1b44cabf_15 e
example : tests check_c75f1b44cabf_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
