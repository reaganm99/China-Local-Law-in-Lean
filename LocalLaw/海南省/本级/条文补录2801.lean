import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第三十条（节选）　国家公园管理机构应当会同省人民政府自然资源和规划、生态环境、旅游文化、林业等部门以及有关市、县、自治县人民政府推动生态旅游发展，
会同职责核对
-/
def check_498efbd5e64d_30 : Rule := ⟨"国家公园管理机构", .coordination, "会同", "省人民政府自然资源和规划、生态环境、旅游文化、林业等部门以及有关市、县、自治县人民政府推动生态旅游发展"⟩
theorem rule_498efbd5e64d_30 (e : Evidence) :
    review check_498efbd5e64d_30 e = .met ↔ fulfilled check_498efbd5e64d_30 e :=
  met_iff check_498efbd5e64d_30 e
example : tests check_498efbd5e64d_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第十三条（节选）　分组审议时，提请机关应当派员到会听取意见，
派员职责核对
-/
def check_172da9795a45_13 : Rule := ⟨"分组审议时，提请机关", .delegation, "派员", "到会听取意见"⟩
theorem rule_172da9795a45_13 (e : Evidence) :
    review check_172da9795a45_13 e = .met ↔ fulfilled check_172da9795a45_13 e :=
  met_iff check_172da9795a45_13 e
example : tests check_172da9795a45_13 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第八条（节选）　常务委员会会议举行前，省人民代表大会有关专门委员会和常务委员会工作机构应当组织调研、视察等活动，
组织职责核对
-/
def check_03894ebd38e9_8 : Rule := ⟨"常务委员会会议举行前，省人民代表大会有关专门委员会和常务委员会工作机构", .coordination, "组织", "调研、视察等活动"⟩
theorem rule_03894ebd38e9_8 (e : Evidence) :
    review check_03894ebd38e9_8 e = .met ↔ fulfilled check_03894ebd38e9_8 e :=
  met_iff check_03894ebd38e9_8 e
example : tests check_03894ebd38e9_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第四条（节选）　企业工会应当组织职工依法开展企业民主管理，
组织职责核对
-/
def check_3d9a3046d31d_4 : Rule := ⟨"企业工会", .coordination, "组织", "职工依法开展企业民主管理"⟩
theorem rule_3d9a3046d31d_4 (e : Evidence) :
    review check_3d9a3046d31d_4 e = .met ↔ fulfilled check_3d9a3046d31d_4 e :=
  met_iff check_3d9a3046d31d_4 e
example : tests check_3d9a3046d31d_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第三十五条（节选）　职工董事、职工监事应当听取职工的意见和建议，
听取职责核对
-/
def check_3d9a3046d31d_35 : Rule := ⟨"职工董事、职工监事", .procedure, "听取", "职工的意见和建议"⟩
theorem rule_3d9a3046d31d_35 (e : Evidence) :
    review check_3d9a3046d31d_35 e = .met ↔ fulfilled check_3d9a3046d31d_35 e :=
  met_iff check_3d9a3046d31d_35 e
example : tests check_3d9a3046d31d_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第三十六条（节选）　董事会中没有职工代表的，董事会研究决定有关职工劳动报酬、劳动安全卫生和保险福利等涉及职工切身利益的事项，应当征求工会意见，
征求职责核对
-/
def check_3d9a3046d31d_36 : Rule := ⟨"董事会中没有职工代表的，董事会研究决定有关职工劳动报酬、劳动安全卫生和保险福利等涉及职工切身利益的事项，", .procedure, "征求", "工会意见"⟩
theorem rule_3d9a3046d31d_36 (e : Evidence) :
    review check_3d9a3046d31d_36 e = .met ↔ fulfilled check_3d9a3046d31d_36 e :=
  met_iff check_3d9a3046d31d_36 e
example : tests check_3d9a3046d31d_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第十七条（节选）　对涉及多个行政管理部门的地方性法规草案，起草单位应当征求相关部门的意见。
征求职责核对
-/
def check_f96c7ddec92d_17 : Rule := ⟨"对涉及多个行政管理部门的地方性法规草案，起草单位", .procedure, "征求", "相关部门的意见"⟩
theorem rule_f96c7ddec92d_17 (e : Evidence) :
    review check_f96c7ddec92d_17 e = .met ↔ fulfilled check_f96c7ddec92d_17 e :=
  met_iff check_f96c7ddec92d_17 e
example : tests check_f96c7ddec92d_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第三十二条（节选）　县级以上人大常委会在听取和审议审计工作报告后的六个月内，应当听取和审议本级人民政府关于审计查出问题整改情况的报告。
听取审议职责核对
-/
def check_3becb9c2f46d_32 : Rule := ⟨"县级以上人大常委会在听取和审议审计工作报告后的六个月内，", .combined, "听取和审议", "本级人民政府关于审计查出问题整改情况的报告"⟩
theorem rule_3becb9c2f46d_32 (e : Evidence) :
    review check_3becb9c2f46d_32 e = .met ↔ fulfilled check_3becb9c2f46d_32 e :=
  met_iff check_3becb9c2f46d_32 e
example : tests check_3becb9c2f46d_32 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第七条（节选）　开展备案审查工作应当加强调查研究，
加强工作力度核对
-/
def check_df5c3177541b_7 : Rule := ⟨"开展备案审查工作", .strengthen, "加强", "调查研究"⟩
theorem rule_df5c3177541b_7 (e : Evidence) :
    review check_df5c3177541b_7 e = .met ↔ fulfilled check_df5c3177541b_7 e :=
  met_iff check_df5c3177541b_7 e
example : tests check_df5c3177541b_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第二十九条（节选）　确实无法避让的，相关单位在施工前应当会同市、县、自治县人民政府园林绿化主管部门确定保护措施。
会同职责核对
-/
def check_aeadc4615c3a_29 : Rule := ⟨"确实无法避让的，相关单位在施工前", .coordination, "会同", "市、县、自治县人民政府园林绿化主管部门确定保护措施"⟩
theorem rule_aeadc4615c3a_29 (e : Evidence) :
    review check_aeadc4615c3a_29 e = .met ↔ fulfilled check_aeadc4615c3a_29 e :=
  met_iff check_aeadc4615c3a_29 e
example : tests check_aeadc4615c3a_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第四十一条（节选）　各级人民政府及有关部门、人民法院、人民检察院等应当加强信息化建设，
加强工作力度核对
-/
def check_efdd6ec6e3bf_41 : Rule := ⟨"各级人民政府及有关部门、人民法院、人民检察院等", .strengthen, "加强", "信息化建设"⟩
theorem rule_efdd6ec6e3bf_41 (e : Evidence) :
    review check_efdd6ec6e3bf_41 e = .met ↔ fulfilled check_efdd6ec6e3bf_41 e :=
  met_iff check_efdd6ec6e3bf_41 e
example : tests check_efdd6ec6e3bf_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第八条（节选）　各级国家机关决定重大事项和制定法规、规章、规范性文件及各项制度，涉及妇女权益的重大问题时，应当征求同级妇女联合会的意见，
征求职责核对
-/
def check_ca28d14acef3_8 : Rule := ⟨"各级国家机关决定重大事项和制定法规、规章、规范性文件及各项制度，涉及妇女权益的重大问题时，", .procedure, "征求", "同级妇女联合会的意见"⟩
theorem rule_ca28d14acef3_8 (e : Evidence) :
    review check_ca28d14acef3_8 e = .met ↔ fulfilled check_ca28d14acef3_8 e :=
  met_iff check_ca28d14acef3_8 e
example : tests check_ca28d14acef3_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第二十四条（节选）　每年全省应当组织警报试鸣，
组织职责核对
-/
def check_a51a2802384c_24 : Rule := ⟨"每年全省", .coordination, "组织", "警报试鸣"⟩
theorem rule_a51a2802384c_24 (e : Evidence) :
    review check_a51a2802384c_24 e = .met ↔ fulfilled check_a51a2802384c_24 e :=
  met_iff check_a51a2802384c_24 e
example : tests check_a51a2802384c_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第二十一条（节选）　工会应当协助政府和企业、事业单位做好下岗职工再就业和困难职工帮扶工作，
协助职责核对
-/
def check_b30070b3e33a_21 : Rule := ⟨"工会", .assistance, "协助", "政府和企业、事业单位做好下岗职工再就业和困难职工帮扶工作"⟩
theorem rule_b30070b3e33a_21 (e : Evidence) :
    review check_b30070b3e33a_21 e = .met ↔ fulfilled check_b30070b3e33a_21 e :=
  met_iff check_b30070b3e33a_21 e
example : tests check_b30070b3e33a_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第三十二条（节选）　省和沿海市、县、自治县人民政府及其自然资源和规划主管部门等应当加强对用海项目的事中事后监管，
加强工作力度核对
-/
def check_8cd26a304bbc_32 : Rule := ⟨"省和沿海市、县、自治县人民政府及其自然资源和规划主管部门等", .strengthen, "加强", "对用海项目的事中事后监管"⟩
theorem rule_8cd26a304bbc_32 (e : Evidence) :
    review check_8cd26a304bbc_32 e = .met ↔ fulfilled check_8cd26a304bbc_32 e :=
  met_iff check_8cd26a304bbc_32 e
example : tests check_8cd26a304bbc_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第十九条（节选）　职业教育机构在对学生进行职业知识、职业技能教育的同时，应当加强思想品德、职业道德教育，
加强工作力度核对
-/
def check_467d15cffff0_19 : Rule := ⟨"职业教育机构在对学生进行职业知识、职业技能教育的同时，", .strengthen, "加强", "思想品德、职业道德教育"⟩
theorem rule_467d15cffff0_19 (e : Evidence) :
    review check_467d15cffff0_19 e = .met ↔ fulfilled check_467d15cffff0_19 e :=
  met_iff check_467d15cffff0_19 e
example : tests check_467d15cffff0_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位和其他组织应当鼓励和支持志愿服务活动。
鼓励支持职责核对
-/
def check_6f1dcee04ca7_7 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", .combined, "鼓励和支持", "志愿服务活动"⟩
theorem rule_6f1dcee04ca7_7 (e : Evidence) :
    review check_6f1dcee04ca7_7 e = .met ↔ fulfilled check_6f1dcee04ca7_7 e :=
  met_iff check_6f1dcee04ca7_7 e
example : tests check_6f1dcee04ca7_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第二十条（节选）　公共服务机构应当推进涉及残疾人、老年人等社会成员的服务事项网上办理，
推进职责核对
-/
def check_a5a87b670d7f_20 : Rule := ⟨"公共服务机构", .promotion, "推进", "涉及残疾人、老年人等社会成员的服务事项网上办理"⟩
theorem rule_a5a87b670d7f_20 (e : Evidence) :
    review check_a5a87b670d7f_20 e = .met ↔ fulfilled check_a5a87b670d7f_20 e :=
  met_iff check_a5a87b670d7f_20 e
example : tests check_a5a87b670d7f_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第十一条（节选）　教师应当指导小学生在校内基本完成书面作业，
指导职责核对
-/
def check_211c1696d7b9_11 : Rule := ⟨"教师", .assistance, "指导", "小学生在校内基本完成书面作业"⟩
theorem rule_211c1696d7b9_11 (e : Evidence) :
    review check_211c1696d7b9_11 e = .met ↔ fulfilled check_211c1696d7b9_11 e :=
  met_iff check_211c1696d7b9_11 e
example : tests check_211c1696d7b9_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第十三条（节选）　学校、幼儿园应当加强教职员工管理。
加强工作力度核对
-/
def check_211c1696d7b9_13 : Rule := ⟨"学校、幼儿园", .strengthen, "加强", "教职员工管理"⟩
theorem rule_211c1696d7b9_13 (e : Evidence) :
    review check_211c1696d7b9_13 e = .met ↔ fulfilled check_211c1696d7b9_13 e :=
  met_iff check_211c1696d7b9_13 e
example : tests check_211c1696d7b9_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第三十二条（节选）　乡镇人民政府和街道办事处应当统筹本行政区域内非在校未成年人的法治教育工作，
统筹职责核对
-/
def check_211c1696d7b9_32 : Rule := ⟨"乡镇人民政府和街道办事处", .coordination, "统筹", "本行政区域内非在校未成年人的法治教育工作"⟩
theorem rule_211c1696d7b9_32 (e : Evidence) :
    review check_211c1696d7b9_32 e = .met ↔ fulfilled check_211c1696d7b9_32 e :=
  met_iff check_211c1696d7b9_32 e
example : tests check_211c1696d7b9_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第十八条（节选）　在松涛水库保护范围内，有关市、县、自治县人民政府林业主管部门核发人工林采伐许可证时，应当征求松涛水利工程管理机构的意见，
征求职责核对
-/
def check_112288aac7f6_18 : Rule := ⟨"在松涛水库保护范围内，有关市、县、自治县人民政府林业主管部门核发人工林采伐许可证时，", .procedure, "征求", "松涛水利工程管理机构的意见"⟩
theorem rule_112288aac7f6_18 (e : Evidence) :
    review check_112288aac7f6_18 e = .met ↔ fulfilled check_112288aac7f6_18 e :=
  met_iff check_112288aac7f6_18 e
example : tests check_112288aac7f6_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第十九条（节选）　档案馆应当加强对档案的研究、整理，
加强工作力度核对
-/
def check_68bc4ca3ed03_19 : Rule := ⟨"档案馆", .strengthen, "加强", "对档案的研究、整理"⟩
theorem rule_68bc4ca3ed03_19 (e : Evidence) :
    review check_68bc4ca3ed03_19 e = .met ↔ fulfilled check_68bc4ca3ed03_19 e :=
  met_iff check_68bc4ca3ed03_19 e
example : tests check_68bc4ca3ed03_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第十四条（节选）　市、县、自治县人民政府应当组织气象主管机构和有关部门加强对气象灾害防御重点单位的监督检查，
组织职责核对
-/
def check_8dff7c4621df_14 : Rule := ⟨"市、县、自治县人民政府", .coordination, "组织", "气象主管机构和有关部门加强对气象灾害防御重点单位的监督检查"⟩
theorem rule_8dff7c4621df_14 (e : Evidence) :
    review check_8dff7c4621df_14 e = .met ↔ fulfilled check_8dff7c4621df_14 e :=
  met_iff check_8dff7c4621df_14 e
example : tests check_8dff7c4621df_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第四十八条（节选）　气象灾害结束后，灾害发生地县级以上人民政府应当组织有关部门、单位对气象灾害造成的损失进行调查和评估，
组织职责核对
-/
def check_8dff7c4621df_48 : Rule := ⟨"气象灾害结束后，灾害发生地县级以上人民政府", .coordination, "组织", "有关部门、单位对气象灾害造成的损失进行调查和评估"⟩
theorem rule_8dff7c4621df_48 (e : Evidence) :
    review check_8dff7c4621df_48 e = .met ↔ fulfilled check_8dff7c4621df_48 e :=
  met_iff check_8dff7c4621df_48 e
example : tests check_8dff7c4621df_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第三十条（节选）　畜禽散养密集区所在地县、乡级人民政府应当组织对畜禽粪便污水进行分户收集、集中处理利用。
组织职责核对
-/
def check_92329498e39f_30 : Rule := ⟨"畜禽散养密集区所在地县、乡级人民政府", .coordination, "组织", "对畜禽粪便污水进行分户收集、集中处理利用"⟩
theorem rule_92329498e39f_30 (e : Evidence) :
    review check_92329498e39f_30 e = .met ↔ fulfilled check_92329498e39f_30 e :=
  met_iff check_92329498e39f_30 e
example : tests check_92329498e39f_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第十七条（节选）　省人民政府和沿海市、县、自治县人民政府应当加强沿海防护林的产权管理。
加强工作力度核对
-/
def check_8e65e8c1b75f_17 : Rule := ⟨"省人民政府和沿海市、县、自治县人民政府", .strengthen, "加强", "沿海防护林的产权管理"⟩
theorem rule_8e65e8c1b75f_17 (e : Evidence) :
    review check_8e65e8c1b75f_17 e = .met ↔ fulfilled check_8e65e8c1b75f_17 e :=
  met_iff check_8e65e8c1b75f_17 e
example : tests check_8e65e8c1b75f_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第二十一条（节选）　使用财政性资金的测绘项目和使用财政性资金的建设工程的测绘项目，有关部门在批准测绘项目立项前，应当征求本级测绘地理信息主管部门的意见；
征求职责核对
-/
def check_259d9aa9d1dc_21 : Rule := ⟨"使用财政性资金的测绘项目和使用财政性资金的建设工程的测绘项目，有关部门在批准测绘项目立项前，", .procedure, "征求", "本级测绘地理信息主管部门的意见"⟩
theorem rule_259d9aa9d1dc_21 (e : Evidence) :
    review check_259d9aa9d1dc_21 e = .met ↔ fulfilled check_259d9aa9d1dc_21 e :=
  met_iff check_259d9aa9d1dc_21 e
example : tests check_259d9aa9d1dc_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第三十一条（节选）　省和沿海市、县、自治县人民政府应当推进海上搜救指挥平台规范化、信息化建设，
推进职责核对
-/
def check_40a5c8f5e54a_31 : Rule := ⟨"省和沿海市、县、自治县人民政府", .promotion, "推进", "海上搜救指挥平台规范化、信息化建设"⟩
theorem rule_40a5c8f5e54a_31 (e : Evidence) :
    review check_40a5c8f5e54a_31 e = .met ↔ fulfilled check_40a5c8f5e54a_31 e :=
  met_iff check_40a5c8f5e54a_31 e
example : tests check_40a5c8f5e54a_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第十三条（节选）　省人民政府和沿海市、县、自治县人民政府应当组织有关部门制定防治海啸、海浪、风暴潮、赤潮灾害和重大海洋污染事故的应急预案，
组织职责核对
-/
def check_cf28889c0d39_13 : Rule := ⟨"省人民政府和沿海市、县、自治县人民政府", .coordination, "组织", "有关部门制定防治海啸、海浪、风暴潮、赤潮灾害和重大海洋污染事故的应急预案"⟩
theorem rule_cf28889c0d39_13 (e : Evidence) :
    review check_cf28889c0d39_13 e = .met ↔ fulfilled check_cf28889c0d39_13 e :=
  met_iff check_cf28889c0d39_13 e
example : tests check_cf28889c0d39_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第三十一条（节选）　单位和个人应当配合主管部门和卫生监督员的监督检查，
配合职责核对
-/
def check_1e8dbf9f5a46_31 : Rule := ⟨"单位和个人", .assistance, "配合", "主管部门和卫生监督员的监督检查"⟩
theorem rule_1e8dbf9f5a46_31 (e : Evidence) :
    review check_1e8dbf9f5a46_31 e = .met ↔ fulfilled check_1e8dbf9f5a46_31 e :=
  met_iff check_1e8dbf9f5a46_31 e
example : tests check_1e8dbf9f5a46_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第五条（节选）　各级人民政府、村（居）民委员会和社区应当加强电信设施建设的科普教育和宣传工作。
加强工作力度核对
-/
def check_9cae984094d0_5 : Rule := ⟨"各级人民政府、村（居）民委员会和社区", .strengthen, "加强", "电信设施建设的科普教育和宣传工作"⟩
theorem rule_9cae984094d0_5 (e : Evidence) :
    review check_9cae984094d0_5 e = .met ↔ fulfilled check_9cae984094d0_5 e :=
  met_iff check_9cae984094d0_5 e
example : tests check_9cae984094d0_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第十五条（节选）　红十字会应当协助当地人民政府做好备灾救灾工作，
协助职责核对
-/
def check_71b23470f524_15 : Rule := ⟨"红十字会", .assistance, "协助", "当地人民政府做好备灾救灾工作"⟩
theorem rule_71b23470f524_15 (e : Evidence) :
    review check_71b23470f524_15 e = .met ↔ fulfilled check_71b23470f524_15 e :=
  met_iff check_71b23470f524_15 e
example : tests check_71b23470f524_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第五条（节选）　市、县、自治县人民政府业务主管部门（以下简称业务主管部门）应当加强行业管理和监督，
加强工作力度核对
-/
def check_bd65ed9b2f8e_5 : Rule := ⟨"市、县、自治县人民政府业务主管部门（以下简称业务主管部门）", .strengthen, "加强", "行业管理和监督"⟩
theorem rule_bd65ed9b2f8e_5 (e : Evidence) :
    review check_bd65ed9b2f8e_5 e = .met ↔ fulfilled check_bd65ed9b2f8e_5 e :=
  met_iff check_bd65ed9b2f8e_5 e
example : tests check_bd65ed9b2f8e_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第二十二条（节选）　省人民政府应当统筹推进全省综合行政执法平台与政务服务、社会管理、社会信用以及其他业务信息平台的互联互通和信息开放共享，
统筹推进职责核对
-/
def check_bd65ed9b2f8e_22 : Rule := ⟨"省人民政府", .combined, "统筹推进", "全省综合行政执法平台与政务服务、社会管理、社会信用以及其他业务信息平台的互联互通和信息开放共享"⟩
theorem rule_bd65ed9b2f8e_22 (e : Evidence) :
    review check_bd65ed9b2f8e_22 e = .met ↔ fulfilled check_bd65ed9b2f8e_22 e :=
  met_iff check_bd65ed9b2f8e_22 e
example : tests check_bd65ed9b2f8e_22 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
