import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
-/
/- 原文节选　第五条　自治州各级人民政府应当深入开展民族团结进步教育，加强各民族交往交流交融，促进各民族相互了解、尊重、包容、欣赏、学习、帮助，实现各民族和睦相处、和衷共济、和谐发展。 -/
def norm_663943060dda_5 : Norm := ⟨"自治州各级人民政府", "深入开展民族团结进步教育，加强各民族交往交流交融，促进各民族相互了解、尊重、包容、欣赏、学习、帮助，实现各民族和睦相处、和衷共济、和谐发展", .require⟩
theorem cases_663943060dda_5 : Cases norm_663943060dda_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　自治州各级人民政府应当加强对民族团结进步工作的领导，巩固深化全国民族团结进步示范州创建成果，将民族团结进步工作纳入国民经济和社会发展总体规划，与经济社会发展各项工作结合，明确责任，落实任务，实行目标管理。 -/
def norm_663943060dda_6 : Norm := ⟨"自治州各级人民政府", "加强对民族团结进步工作的领导，巩固深化全国民族团结进步示范州创建成果，将民族团结进步工作纳入国民经济和社会发展总体规划，与经济社会发展各项工作结合，明确责任，落实任务，实行目标管理", .require⟩
theorem cases_663943060dda_6 : Cases norm_663943060dda_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　自治州各级人民政府应当定期召开民族团结进步表彰大会。 -/
def norm_663943060dda_9 : Norm := ⟨"自治州各级人民政府", "定期召开民族团结进步表彰大会", .require⟩
theorem cases_663943060dda_9 : Cases norm_663943060dda_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　自治州内的任何组织和个人应当自觉维护国家统一、民族团结、[法律权威、社会稳定，相互尊重风俗习惯。 -/
def norm_663943060dda_18 : Norm := ⟨"自治州内的任何组织和个人", "自觉维护国家统一、民族团结、[法律权威、社会稳定，相互尊重风俗习惯", .require⟩
theorem cases_663943060dda_18 : Cases norm_663943060dda_18 .aligned .opposed := obligation _ _

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
-/
/- 原文节选　第九条　自治州各级人民政府及其相关部门应当加强对从事禁毒、戒毒（康复）工作人员的职业保护，防范、减少职业风险，对禁毒、戒毒（康复）工作中牺牲、伤残的人员及家属进行抚恤和优待。 -/
def norm_baacb5e44359_9 : Norm := ⟨"自治州各级人民政府及其相关部门", "加强对从事禁毒、戒毒（康复）工作人员的职业保护，防范、减少职业风险，对禁毒、戒毒（康复）工作中牺牲、伤残的人员及家属进行抚恤和优待", .require⟩
theorem cases_baacb5e44359_9 : Cases norm_baacb5e44359_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　自治州各级人民政府应当建立健全禁毒宣传教育工作体系，规划建设禁毒宣传教育基地并免费向社会开放，全面开展禁毒常态化教育宣传，实现毒品预防宣传教育全社会覆盖。 -/
def norm_baacb5e44359_10 : Norm := ⟨"自治州各级人民政府", "建立健全禁毒宣传教育工作体系，规划建设禁毒宣传教育基地并免费向社会开放，全面开展禁毒常态化教育宣传，实现毒品预防宣传教育全社会覆盖", .require⟩
theorem cases_baacb5e44359_10 : Cases norm_baacb5e44359_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　吸毒成瘾人员应当接受戒毒康复治疗。 -/
def norm_baacb5e44359_33 : Norm := ⟨"吸毒成瘾人员", "接受戒毒康复治疗", .require⟩
theorem cases_baacb5e44359_33 : Cases norm_baacb5e44359_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　自治州各级人民政府及其相关部门应当建立社区戒毒康复人员后续跟踪管控机制，实行分级分类管控。 -/
def norm_baacb5e44359_36 : Norm := ⟨"自治州各级人民政府及其相关部门", "建立社区戒毒康复人员后续跟踪管控机制，实行分级分类管控", .require⟩
theorem cases_baacb5e44359_36 : Cases norm_baacb5e44359_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　自治州各级人民政府及其相关部门应当加强社区戒毒康复人员的档案、信息管理，对其中的未成年人档案予以封存。 -/
def norm_baacb5e44359_40 : Norm := ⟨"自治州各级人民政府及其相关部门", "加强社区戒毒康复人员的档案、信息管理，对其中的未成年人档案予以封存", .require⟩
theorem cases_baacb5e44359_40 : Cases norm_baacb5e44359_40 .aligned .opposed := obligation _ _

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
-/
/- 原文节选　第七条　代表大会及其常务委员会应当加强立法工作的组织协调，发挥地方立法工作中的主导作用。 -/
def norm_c870e5fa9ef4_7 : Norm := ⟨"代表大会及其常务委员会", "加强立法工作的组织协调，发挥地方立法工作中的主导作用", .require⟩
theorem cases_c870e5fa9ef4_7 : Cases norm_c870e5fa9ef4_7 .aligned .opposed := obligation _ _

end LocalLaw.Duty
