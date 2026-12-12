import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第十八条（节选）　国有传统地方戏剧院团应当加强对民营、业余传统地方戏剧表演团体的指导和帮扶，
加强工作力度核对
-/
def check_16727c12d46f_18 : Rule := ⟨"国有传统地方戏剧院团", .strengthen, "加强", "对民营、业余传统地方戏剧表演团体的指导和帮扶"⟩
theorem rule_16727c12d46f_18 (e : Evidence) :
    review check_16727c12d46f_18 e = .met ↔ fulfilled check_16727c12d46f_18 e :=
  met_iff check_16727c12d46f_18 e
example : tests check_16727c12d46f_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第十九条（节选）　市、县级人民政府及其文化行政主管部门应当支持传统地方戏剧创作创新，
支持职责核对
-/
def check_16727c12d46f_19 : Rule := ⟨"市、县级人民政府及其文化行政主管部门", .assistance, "支持", "传统地方戏剧创作创新"⟩
theorem rule_16727c12d46f_19 (e : Evidence) :
    review check_16727c12d46f_19 e = .met ↔ fulfilled check_16727c12d46f_19 e :=
  met_iff check_16727c12d46f_19 e
example : tests check_16727c12d46f_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第二十九条（节选）　历史文化名城、名镇、名村和传统村落所在地的乡（镇）人民政府、街道办事处应当加强消防宣传，
加强工作力度核对
-/
def check_35a9ae37604f_29 : Rule := ⟨"历史文化名城、名镇、名村和传统村落所在地的乡（镇）人民政府、街道办事处", .strengthen, "加强", "消防宣传"⟩
theorem rule_35a9ae37604f_29 (e : Evidence) :
    review check_35a9ae37604f_29 e = .met ↔ fulfilled check_35a9ae37604f_29 e :=
  met_iff check_35a9ae37604f_29 e
example : tests check_35a9ae37604f_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_578ea3df8164_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_578ea3df8164_23 (e : Evidence) :
    review check_578ea3df8164_23 e = .met ↔ fulfilled check_578ea3df8164_23 e :=
  met_iff check_578ea3df8164_23 e
example : tests check_578ea3df8164_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第三十七条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_578ea3df8164_37 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_578ea3df8164_37 (e : Evidence) :
    review check_578ea3df8164_37 e = .met ↔ fulfilled check_578ea3df8164_37 e :=
  met_iff check_578ea3df8164_37 e
example : tests check_578ea3df8164_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第六条（节选）　城市人民政府及新闻媒体应当加强关于水知识的宣传教育，
加强工作力度核对
-/
def check_fa176c358cbc_6 : Rule := ⟨"城市人民政府及新闻媒体", .strengthen, "加强", "关于水知识的宣传教育"⟩
theorem rule_fa176c358cbc_6 (e : Evidence) :
    review check_fa176c358cbc_6 e = .met ↔ fulfilled check_fa176c358cbc_6 e :=
  met_iff check_fa176c358cbc_6 e
example : tests check_fa176c358cbc_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第六条（节选）　市、县级人民政府应当组织热源单位、供热单位建立健全供热预警和应急保障机制，
组织职责核对
-/
def check_f0c5a083d1f8_6 : Rule := ⟨"市、县级人民政府", .coordination, "组织", "热源单位、供热单位建立健全供热预警和应急保障机制"⟩
theorem rule_f0c5a083d1f8_6 (e : Evidence) :
    review check_f0c5a083d1f8_6 e = .met ↔ fulfilled check_f0c5a083d1f8_6 e :=
  met_iff check_f0c5a083d1f8_6 e
example : tests check_f0c5a083d1f8_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第十条（节选）　市、县级人民政府应当统筹推进调峰热源建设，
统筹推进职责核对
-/
def check_f0c5a083d1f8_10 : Rule := ⟨"市、县级人民政府", .combined, "统筹推进", "调峰热源建设"⟩
theorem rule_f0c5a083d1f8_10 (e : Evidence) :
    review check_f0c5a083d1f8_10 e = .met ↔ fulfilled check_f0c5a083d1f8_10 e :=
  met_iff check_f0c5a083d1f8_10 e
example : tests check_f0c5a083d1f8_10 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第八条（节选）　城市管理行政主管部门及广播电视、新闻出版、教育、文化、卫生等单位，应当加强对市容和环境卫生法律法规、科学知识和行为规范的宣传教育工作，
加强工作力度核对
-/
def check_2b7615f24642_8 : Rule := ⟨"城市管理行政主管部门及广播电视、新闻出版、教育、文化、卫生等单位，", .strengthen, "加强", "对市容和环境卫生法律法规、科学知识和行为规范的宣传教育工作"⟩
theorem rule_2b7615f24642_8 (e : Evidence) :
    review check_2b7615f24642_8 e = .met ↔ fulfilled check_2b7615f24642_8 e :=
  met_iff check_2b7615f24642_8 e
example : tests check_2b7615f24642_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第十条（节选）　市、县（市、区）人民政府应当鼓励、支持城市市容和环境卫生的科技研发，
鼓励支持职责核对
-/
def check_2b7615f24642_10 : Rule := ⟨"市、县（市、区）人民政府", .combined, "鼓励、支持", "城市市容和环境卫生的科技研发"⟩
theorem rule_2b7615f24642_10 (e : Evidence) :
    review check_2b7615f24642_10 e = .met ↔ fulfilled check_2b7615f24642_10 e :=
  met_iff check_2b7615f24642_10 e
example : tests check_2b7615f24642_10 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第二十条（节选）　市、县级人民政府应当强化城市设计对城市更新项目实施的引导作用，
加强工作力度核对
-/
def check_6e7ba13f4f1d_20 : Rule := ⟨"市、县级人民政府", .strengthen, "强化", "城市设计对城市更新项目实施的引导作用"⟩
theorem rule_6e7ba13f4f1d_20 (e : Evidence) :
    review check_6e7ba13f4f1d_20 e = .met ↔ fulfilled check_6e7ba13f4f1d_20 e :=
  met_iff check_6e7ba13f4f1d_20 e
example : tests check_6e7ba13f4f1d_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第二十一条（节选）　城市更新工作应当加强住宅项目容积率管控。
加强工作力度核对
-/
def check_6e7ba13f4f1d_21 : Rule := ⟨"城市更新工作", .strengthen, "加强", "住宅项目容积率管控"⟩
theorem rule_6e7ba13f4f1d_21 (e : Evidence) :
    review check_6e7ba13f4f1d_21 e = .met ↔ fulfilled check_6e7ba13f4f1d_21 e :=
  met_iff check_6e7ba13f4f1d_21 e
example : tests check_6e7ba13f4f1d_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第三十一条（节选）　实施市容市貌整治提升的，应当协同推进市政设施、园林绿化、道路街巷、建筑物外立面等整治美化，
协同职责核对
-/
def check_6e7ba13f4f1d_31 : Rule := ⟨"实施市容市貌整治提升的，", .coordination, "协同", "推进市政设施、园林绿化、道路街巷、建筑物外立面等整治美化"⟩
theorem rule_6e7ba13f4f1d_31 (e : Evidence) :
    review check_6e7ba13f4f1d_31 e = .met ↔ fulfilled check_6e7ba13f4f1d_31 e :=
  met_iff check_6e7ba13f4f1d_31 e
example : tests check_6e7ba13f4f1d_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第十八条（节选）　市、县（市、区）、乡（镇）人民政府和街道办事处应当加强对祭祀活动的监督管理，
加强工作力度核对
-/
def check_fe6e45bc579f_18 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府和街道办事处", .strengthen, "加强", "对祭祀活动的监督管理"⟩
theorem rule_fe6e45bc579f_18 (e : Evidence) :
    review check_fe6e45bc579f_18 e = .met ↔ fulfilled check_fe6e45bc579f_18 e :=
  met_iff check_fe6e45bc579f_18 e
example : tests check_fe6e45bc579f_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第十四条（节选）　居民委员会、村民委员会、用人单位、就读学校以及房屋出租人、出借人等，应当协助做好居住登记和居住证的申领受理、发放等工作。
协助职责核对
-/
def check_6a37607592b5_14 : Rule := ⟨"居民委员会、村民委员会、用人单位、就读学校以及房屋出租人、出借人等，", .assistance, "协助", "做好居住登记和居住证的申领受理、发放等工作"⟩
theorem rule_6a37607592b5_14 (e : Evidence) :
    review check_6a37607592b5_14 e = .met ↔ fulfilled check_6a37607592b5_14 e :=
  met_iff check_6a37607592b5_14 e
example : tests check_6a37607592b5_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第二十一条（节选）　市、县（市）、峰峰矿区、永年区、肥乡区人民政府应当组织有关部门按照建筑垃圾处置（设施）专项规划和城乡建设用地竖向规划，
组织职责核对
-/
def check_72e9a35c3025_21 : Rule := ⟨"市、县（市）、峰峰矿区、永年区、肥乡区人民政府", .coordination, "组织", "有关部门按照建筑垃圾处置（设施）专项规划和城乡建设用地竖向规划"⟩
theorem rule_72e9a35c3025_21 (e : Evidence) :
    review check_72e9a35c3025_21 e = .met ↔ fulfilled check_72e9a35c3025_21 e :=
  met_iff check_72e9a35c3025_21 e
example : tests check_72e9a35c3025_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第二十三条（节选）　村庄应当加强饮用水源地和供水设施保护，
加强工作力度核对
-/
def check_77217e2e99d3_23 : Rule := ⟨"村庄", .strengthen, "加强", "饮用水源地和供水设施保护"⟩
theorem rule_77217e2e99d3_23 (e : Evidence) :
    review check_77217e2e99d3_23 e = .met ↔ fulfilled check_77217e2e99d3_23 e :=
  met_iff check_77217e2e99d3_23 e
example : tests check_77217e2e99d3_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第九条（节选）　编制沿河城镇建设规划，应当征求市人民政府水行政主管部门的意见。
征求职责核对
-/
def check_f146e5a771be_9 : Rule := ⟨"编制沿河城镇建设规划，", .procedure, "征求", "市人民政府水行政主管部门的意见"⟩
theorem rule_f146e5a771be_9 (e : Evidence) :
    review check_f146e5a771be_9 e = .met ↔ fulfilled check_f146e5a771be_9 e :=
  met_iff check_f146e5a771be_9 e
example : tests check_f146e5a771be_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第六条（节选）　市、县级人民政府及有关部门应当支持管道燃气的优先发展，
支持职责核对
-/
def check_d2e797ab5d2c_6 : Rule := ⟨"市、县级人民政府及有关部门", .assistance, "支持", "管道燃气的优先发展"⟩
theorem rule_d2e797ab5d2c_6 (e : Evidence) :
    review check_d2e797ab5d2c_6 e = .met ↔ fulfilled check_d2e797ab5d2c_6 e :=
  met_iff check_d2e797ab5d2c_6 e
example : tests check_d2e797ab5d2c_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第三十五条（节选）　燃气经营者应当配合燃气行政主管部门对村庄（社区）燃气安全管理员定期进行燃气安全知识培训。
配合职责核对
-/
def check_d2e797ab5d2c_35 : Rule := ⟨"燃气经营者", .assistance, "配合", "燃气行政主管部门对村庄（社区）燃气安全管理员定期进行燃气安全知识培训"⟩
theorem rule_d2e797ab5d2c_35 (e : Evidence) :
    review check_d2e797ab5d2c_35 e = .met ↔ fulfilled check_d2e797ab5d2c_35 e :=
  met_iff check_d2e797ab5d2c_35 e
example : tests check_d2e797ab5d2c_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第十六条（节选）　应当加强管理区域内防火检查和夜间巡查，
加强工作力度核对
-/
def check_780e22bf05d0_16 : Rule := ⟨"", .strengthen, "加强", "管理区域内防火检查和夜间巡查"⟩
theorem rule_780e22bf05d0_16 (e : Evidence) :
    review check_780e22bf05d0_16 e = .met ↔ fulfilled check_780e22bf05d0_16 e :=
  met_iff check_780e22bf05d0_16 e
example : tests check_780e22bf05d0_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第十五条（节选）　既有电梯，使用管理单位应当配合通信运营企业实现电梯轿厢内无线通信信号覆盖。
配合职责核对
-/
def check_27b225a0a9f6_15 : Rule := ⟨"既有电梯，使用管理单位", .assistance, "配合", "通信运营企业实现电梯轿厢内无线通信信号覆盖"⟩
theorem rule_27b225a0a9f6_15 (e : Evidence) :
    review check_27b225a0a9f6_15 e = .met ↔ fulfilled check_27b225a0a9f6_15 e :=
  met_iff check_27b225a0a9f6_15 e
example : tests check_27b225a0a9f6_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
