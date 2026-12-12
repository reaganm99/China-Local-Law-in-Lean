import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第十九条（节选）　有关区应当加强历史文化名城保护机构建设，
加强工作力度核对
-/
def check_dfbd274d6aa0_19 : Rule := ⟨"有关区", .strengthen, "加强", "历史文化名城保护机构建设"⟩
theorem rule_dfbd274d6aa0_19 (e : Evidence) :
    review check_dfbd274d6aa0_19 e = .met ↔ fulfilled check_dfbd274d6aa0_19 e :=
  met_iff check_dfbd274d6aa0_19 e
example : tests check_dfbd274d6aa0_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第四条（节选）　城市副中心建设发展应当加强城乡统筹，
加强工作力度核对
-/
def check_a6bfe7439702_4 : Rule := ⟨"城市副中心建设发展", .strengthen, "加强", "城乡统筹"⟩
theorem rule_a6bfe7439702_4 (e : Evidence) :
    review check_a6bfe7439702_4 e = .met ↔ fulfilled check_a6bfe7439702_4 e :=
  met_iff check_a6bfe7439702_4 e
example : tests check_a6bfe7439702_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第十条（节选）　市有关部门、有关区人民政府应当支持城市副中心建设发展。
支持职责核对
-/
def check_a6bfe7439702_10 : Rule := ⟨"市有关部门、有关区人民政府", .assistance, "支持", "城市副中心建设发展"⟩
theorem rule_a6bfe7439702_10 (e : Evidence) :
    review check_a6bfe7439702_10 e = .met ↔ fulfilled check_a6bfe7439702_10 e :=
  met_iff check_a6bfe7439702_10 e
example : tests check_a6bfe7439702_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第十八条（节选）　城市副中心应当加强建筑高度、建设强度、建筑风貌、城市色彩、公共空间、第五立面等管控，
加强工作力度核对
-/
def check_a6bfe7439702_18 : Rule := ⟨"城市副中心", .strengthen, "加强", "建筑高度、建设强度、建筑风貌、城市色彩、公共空间、第五立面等管控"⟩
theorem rule_a6bfe7439702_18 (e : Evidence) :
    review check_a6bfe7439702_18 e = .met ↔ fulfilled check_a6bfe7439702_18 e :=
  met_iff check_a6bfe7439702_18 e
example : tests check_a6bfe7439702_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第二十四条（节选）　城市副中心应当加强水系生态保护治理；
加强工作力度核对
-/
def check_a6bfe7439702_24 : Rule := ⟨"城市副中心", .strengthen, "加强", "水系生态保护治理"⟩
theorem rule_a6bfe7439702_24 (e : Evidence) :
    review check_a6bfe7439702_24 e = .met ↔ fulfilled check_a6bfe7439702_24 e :=
  met_iff check_a6bfe7439702_24 e
example : tests check_a6bfe7439702_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第二十五条（节选）　城市副中心应当推动小城镇特色化发展，
推动职责核对
-/
def check_a6bfe7439702_25 : Rule := ⟨"城市副中心", .promotion, "推动", "小城镇特色化发展"⟩
theorem rule_a6bfe7439702_25 (e : Evidence) :
    review check_a6bfe7439702_25 e = .met ↔ fulfilled check_a6bfe7439702_25 e :=
  met_iff check_a6bfe7439702_25 e
example : tests check_a6bfe7439702_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第二十七条（节选）　城市副中心应当推进韧性城市建设，
推进职责核对
-/
def check_a6bfe7439702_27 : Rule := ⟨"城市副中心", .promotion, "推进", "韧性城市建设"⟩
theorem rule_a6bfe7439702_27 (e : Evidence) :
    review check_a6bfe7439702_27 e = .met ↔ fulfilled check_a6bfe7439702_27 e :=
  met_iff check_a6bfe7439702_27 e
example : tests check_a6bfe7439702_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第三十五条（节选）　城市副中心应当统筹绿色生产、绿色生活、绿色生态，
统筹职责核对
-/
def check_a6bfe7439702_35 : Rule := ⟨"城市副中心", .coordination, "统筹", "绿色生产、绿色生活、绿色生态"⟩
theorem rule_a6bfe7439702_35 (e : Evidence) :
    review check_a6bfe7439702_35 e = .met ↔ fulfilled check_a6bfe7439702_35 e :=
  met_iff check_a6bfe7439702_35 e
example : tests check_a6bfe7439702_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第三十七条（节选）　城市副中心应当推进建筑全生命周期绿色发展，
推进职责核对
-/
def check_a6bfe7439702_37 : Rule := ⟨"城市副中心", .promotion, "推进", "建筑全生命周期绿色发展"⟩
theorem rule_a6bfe7439702_37 (e : Evidence) :
    review check_a6bfe7439702_37 e = .met ↔ fulfilled check_a6bfe7439702_37 e :=
  met_iff check_a6bfe7439702_37 e
example : tests check_a6bfe7439702_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第三十八条（节选）　城市副中心应当推进能源绿色低碳转型，
推进职责核对
-/
def check_a6bfe7439702_38 : Rule := ⟨"城市副中心", .promotion, "推进", "能源绿色低碳转型"⟩
theorem rule_a6bfe7439702_38 (e : Evidence) :
    review check_a6bfe7439702_38 e = .met ↔ fulfilled check_a6bfe7439702_38 e :=
  met_iff check_a6bfe7439702_38 e
example : tests check_a6bfe7439702_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第四十条（节选）　城市副中心应当加强资源节约集约循环利用，
加强工作力度核对
-/
def check_a6bfe7439702_40 : Rule := ⟨"城市副中心", .strengthen, "加强", "资源节约集约循环利用"⟩
theorem rule_a6bfe7439702_40 (e : Evidence) :
    review check_a6bfe7439702_40 e = .met ↔ fulfilled check_a6bfe7439702_40 e :=
  met_iff check_a6bfe7439702_40 e
example : tests check_a6bfe7439702_40 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第四十六条（节选）　城市副中心应当促进城市数据资源集聚，
促进职责核对
-/
def check_a6bfe7439702_46 : Rule := ⟨"城市副中心", .promotion, "促进", "城市数据资源集聚"⟩
theorem rule_a6bfe7439702_46 (e : Evidence) :
    review check_a6bfe7439702_46 e = .met ↔ fulfilled check_a6bfe7439702_46 e :=
  met_iff check_a6bfe7439702_46 e
example : tests check_a6bfe7439702_46 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第四十七条（节选）　城市副中心应当推进城市治理适数化改革，
推进职责核对
-/
def check_a6bfe7439702_47 : Rule := ⟨"城市副中心", .promotion, "推进", "城市治理适数化改革"⟩
theorem rule_a6bfe7439702_47 (e : Evidence) :
    review check_a6bfe7439702_47 e = .met ↔ fulfilled check_a6bfe7439702_47 e :=
  met_iff check_a6bfe7439702_47 e
example : tests check_a6bfe7439702_47 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第四十八条（节选）　城市副中心应当推动数字技术和教育、医疗、住房、就业、养老等公共服务融合，
推动职责核对
-/
def check_a6bfe7439702_48 : Rule := ⟨"城市副中心", .promotion, "推动", "数字技术和教育、医疗、住房、就业、养老等公共服务融合"⟩
theorem rule_a6bfe7439702_48 (e : Evidence) :
    review check_a6bfe7439702_48 e = .met ↔ fulfilled check_a6bfe7439702_48 e :=
  met_iff check_a6bfe7439702_48 e
example : tests check_a6bfe7439702_48 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第三十三条（节选）　市、相关区人民政府和有关部门应当支持农业技术推广机构、农业科研机构、高等学校和科技人员与乡镇人民政府、村级组织建立联系合作机制，
支持职责核对
-/
def check_9233738b5baf_33 : Rule := ⟨"市、相关区人民政府和有关部门", .assistance, "支持", "农业技术推广机构、农业科研机构、高等学校和科技人员与乡镇人民政府、村级组织建立联系合作机制"⟩
theorem rule_9233738b5baf_33 (e : Evidence) :
    review check_9233738b5baf_33 e = .met ↔ fulfilled check_9233738b5baf_33 e :=
  met_iff check_9233738b5baf_33 e
example : tests check_9233738b5baf_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第三十八条（节选）　市、涉农区人民政府及其有关部门应当支持乡镇人民政府、村民委员会挖掘村庄特色文体资源，
支持职责核对
-/
def check_9233738b5baf_38 : Rule := ⟨"市、涉农区人民政府及其有关部门", .assistance, "支持", "乡镇人民政府、村民委员会挖掘村庄特色文体资源"⟩
theorem rule_9233738b5baf_38 (e : Evidence) :
    review check_9233738b5baf_38 e = .met ↔ fulfilled check_9233738b5baf_38 e :=
  met_iff check_9233738b5baf_38 e
example : tests check_9233738b5baf_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第四十三条（节选）　市农业农村、园林绿化、水务、财政等有关部门应当统筹农村公共基础设施建设和管理，
统筹职责核对
-/
def check_9233738b5baf_43 : Rule := ⟨"市农业农村、园林绿化、水务、财政等有关部门", .coordination, "统筹", "农村公共基础设施建设和管理"⟩
theorem rule_9233738b5baf_43 (e : Evidence) :
    review check_9233738b5baf_43 e = .met ↔ fulfilled check_9233738b5baf_43 e :=
  met_iff check_9233738b5baf_43 e
example : tests check_9233738b5baf_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第五十三条（节选）　市、相关区人民政府及其有关部门应当加大政府债券资金对乡村建设行动、城乡融合发展、生态环境建设等乡村振兴重点项目的支持。
加强工作力度核对
-/
def check_9233738b5baf_53 : Rule := ⟨"市、相关区人民政府及其有关部门", .strengthen, "加大", "政府债券资金对乡村建设行动、城乡融合发展、生态环境建设等乡村振兴重点项目的支持"⟩
theorem rule_9233738b5baf_53 (e : Evidence) :
    review check_9233738b5baf_53 e = .met ↔ fulfilled check_9233738b5baf_53 e :=
  met_iff check_9233738b5baf_53 e
example : tests check_9233738b5baf_53 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第二十九条（节选）　市、区人民政府应当促进女性公平就业，
促进职责核对
-/
def check_5640cfd8d364_29 : Rule := ⟨"市、区人民政府", .promotion, "促进", "女性公平就业"⟩
theorem rule_5640cfd8d364_29 (e : Evidence) :
    review check_5640cfd8d364_29 e = .met ↔ fulfilled check_5640cfd8d364_29 e :=
  met_iff check_5640cfd8d364_29 e
example : tests check_5640cfd8d364_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第五条（节选）　代表建议、批评和意见的提出和办理，应当统筹兼顾国家利益、社会公共利益和人民群众切身利益。
统筹职责核对
-/
def check_c744bcdb48a6_5 : Rule := ⟨"代表建议、批评和意见的提出和办理，", .coordination, "统筹", "兼顾国家利益、社会公共利益和人民群众切身利益"⟩
theorem rule_c744bcdb48a6_5 (e : Evidence) :
    review check_c744bcdb48a6_5 e = .met ↔ fulfilled check_c744bcdb48a6_5 e :=
  met_iff check_c744bcdb48a6_5 e
example : tests check_c744bcdb48a6_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第十四条（节选）　代表所在单位应当支持代表参加视察，
支持职责核对
-/
def check_18a44c7ae0a5_14 : Rule := ⟨"代表所在单位", .assistance, "支持", "代表参加视察"⟩
theorem rule_18a44c7ae0a5_14 (e : Evidence) :
    review check_18a44c7ae0a5_14 e = .met ↔ fulfilled check_18a44c7ae0a5_14 e :=
  met_iff check_18a44c7ae0a5_14 e
example : tests check_18a44c7ae0a5_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第十三条（节选）　市人大常委会讨论、决定重大事项，应当加强调查研究，
加强工作力度核对
-/
def check_e3ac9ceea7c0_13 : Rule := ⟨"市人大常委会讨论、决定重大事项，", .strengthen, "加强", "调查研究"⟩
theorem rule_e3ac9ceea7c0_13 (e : Evidence) :
    review check_e3ac9ceea7c0_13 e = .met ↔ fulfilled check_e3ac9ceea7c0_13 e :=
  met_iff check_e3ac9ceea7c0_13 e
example : tests check_e3ac9ceea7c0_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第十一条（节选）　市、区人力资源社会保障部门应当会同中小企业工作主管部门定期发布创业信息，
会同职责核对
-/
def check_6c2c6488da41_11 : Rule := ⟨"市、区人力资源社会保障部门", .coordination, "会同", "中小企业工作主管部门定期发布创业信息"⟩
theorem rule_6c2c6488da41_11 (e : Evidence) :
    review check_6c2c6488da41_11 e = .met ↔ fulfilled check_6c2c6488da41_11 e :=
  met_iff check_6c2c6488da41_11 e
example : tests check_6c2c6488da41_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第十三条（节选）　市、区规划自然资源、住房城乡建设等部门制定和实施国土空间规划，应当统筹考虑小型微型企业创业基地、科技企业孵化器、大学科技园、众创空间、文化产业园等各类载体的建设用地需求，
统筹职责核对
-/
def check_6c2c6488da41_13 : Rule := ⟨"市、区规划自然资源、住房城乡建设等部门制定和实施国土空间规划，", .coordination, "统筹", "考虑小型微型企业创业基地、科技企业孵化器、大学科技园、众创空间、文化产业园等各类载体的建设用地需求"⟩
theorem rule_6c2c6488da41_13 (e : Evidence) :
    review check_6c2c6488da41_13 e = .met ↔ fulfilled check_6c2c6488da41_13 e :=
  met_iff check_6c2c6488da41_13 e
example : tests check_6c2c6488da41_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第三十条（节选）　市发展改革、商务、知识产权、经济信息化、市场监督管理等部门应当支持中小企业自主品牌的培育和建设，
支持职责核对
-/
def check_6c2c6488da41_30 : Rule := ⟨"市发展改革、商务、知识产权、经济信息化、市场监督管理等部门", .assistance, "支持", "中小企业自主品牌的培育和建设"⟩
theorem rule_6c2c6488da41_30 (e : Evidence) :
    review check_6c2c6488da41_30 e = .met ↔ fulfilled check_6c2c6488da41_30 e :=
  met_iff check_6c2c6488da41_30 e
example : tests check_6c2c6488da41_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第四十条（节选）　市经济信息化部门应当会同有关部门定期组织创新创业大赛和创新推荐会，
会同职责核对
-/
def check_6c2c6488da41_40 : Rule := ⟨"市经济信息化部门", .coordination, "会同有关部门", "定期组织创新创业大赛和创新推荐会"⟩
theorem rule_6c2c6488da41_40 (e : Evidence) :
    review check_6c2c6488da41_40 e = .met ↔ fulfilled check_6c2c6488da41_40 e :=
  met_iff check_6c2c6488da41_40 e
example : tests check_6c2c6488da41_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第四十二条（节选）　市统计部门应当会同市经济信息化部门和政府有关部门对中小企业的统计进行监测、分析，
会同职责核对
-/
def check_6c2c6488da41_42 : Rule := ⟨"市统计部门", .coordination, "会同", "市经济信息化部门和政府有关部门对中小企业的统计进行监测、分析"⟩
theorem rule_6c2c6488da41_42 (e : Evidence) :
    review check_6c2c6488da41_42 e = .met ↔ fulfilled check_6c2c6488da41_42 e :=
  met_iff check_6c2c6488da41_42 e
example : tests check_6c2c6488da41_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第六条（节选）　各级人民政府和新闻媒体应当加强对私营个体经济的宣传，
加强工作力度核对
-/
def check_30c186e41709_6 : Rule := ⟨"各级人民政府和新闻媒体", .strengthen, "加强", "对私营个体经济的宣传"⟩
theorem rule_30c186e41709_6 (e : Evidence) :
    review check_30c186e41709_6 e = .met ↔ fulfilled check_30c186e41709_6 e :=
  met_iff check_30c186e41709_6 e
example : tests check_30c186e41709_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第十八条（节选）　政府主管部门应当支持私营企业和个体工商户采用参股、控股、兼并、收购等多种形式参与国有、集体企业改制。
支持职责核对
-/
def check_30c186e41709_18 : Rule := ⟨"政府主管部门", .assistance, "支持", "私营企业和个体工商户采用参股、控股、兼并、收购等多种形式参与国有、集体企业改制"⟩
theorem rule_30c186e41709_18 (e : Evidence) :
    review check_30c186e41709_18 e = .met ↔ fulfilled check_30c186e41709_18 e :=
  met_iff check_30c186e41709_18 e
example : tests check_30c186e41709_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第五十七条（节选）　社会团体、企业事业单位和基层组织应当协助国家机关维护信访秩序。
协助职责核对
-/
def check_dc11849470fc_57 : Rule := ⟨"社会团体、企业事业单位和基层组织", .assistance, "协助", "国家机关维护信访秩序"⟩
theorem rule_dc11849470fc_57 (e : Evidence) :
    review check_dc11849470fc_57 e = .met ↔ fulfilled check_dc11849470fc_57 e :=
  met_iff check_dc11849470fc_57 e
example : tests check_dc11849470fc_57 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第四十六条（节选）　各级人民政府及其有关部门、公益性文化单位应当支持驻京部队基层文化建设，
支持职责核对
-/
def check_70b7445c1a91_46 : Rule := ⟨"各级人民政府及其有关部门、公益性文化单位", .assistance, "支持", "驻京部队基层文化建设"⟩
theorem rule_70b7445c1a91_46 (e : Evidence) :
    review check_70b7445c1a91_46 e = .met ↔ fulfilled check_70b7445c1a91_46 e :=
  met_iff check_70b7445c1a91_46 e
example : tests check_70b7445c1a91_46 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第二十八条（节选）　市和区人民政府应当加强对农业机械化扶持资金使用情况的监督。
加强工作力度核对
-/
def check_7a1870422274_28 : Rule := ⟨"市和区人民政府", .strengthen, "加强", "对农业机械化扶持资金使用情况的监督"⟩
theorem rule_7a1870422274_28 (e : Evidence) :
    review check_7a1870422274_28 e = .met ↔ fulfilled check_7a1870422274_28 e :=
  met_iff check_7a1870422274_28 e
example : tests check_7a1870422274_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第四条（节选）　乡联社、村合作社应当加强集体资产管理。
加强工作力度核对
-/
def check_e89f1cef2b5d_4 : Rule := ⟨"乡联社、村合作社", .strengthen, "加强", "集体资产管理"⟩
theorem rule_e89f1cef2b5d_4 (e : Evidence) :
    review check_e89f1cef2b5d_4 e = .met ↔ fulfilled check_e89f1cef2b5d_4 e :=
  met_iff check_e89f1cef2b5d_4 e
example : tests check_e89f1cef2b5d_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第二十七条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8d2ac0144783_27 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8d2ac0144783_27 (e : Evidence) :
    review check_8d2ac0144783_27 e = .met ↔ fulfilled check_8d2ac0144783_27 e :=
  met_iff check_8d2ac0144783_27 e
example : tests check_8d2ac0144783_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第二十九条（节选）　法制委员会审议法规案时，应当邀请提案人、有关专门委员会列席会议，
邀请职责核对
-/
def check_8d2ac0144783_29 : Rule := ⟨"法制委员会审议法规案时，", .procedure, "邀请", "提案人、有关专门委员会列席会议"⟩
theorem rule_8d2ac0144783_29 (e : Evidence) :
    review check_8d2ac0144783_29 e = .met ↔ fulfilled check_8d2ac0144783_29 e :=
  met_iff check_8d2ac0144783_29 e
example : tests check_8d2ac0144783_29 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第二十八条（节选）　驻在乡、民族乡、镇行政区域内的区属单位的职工，应当参加乡、民族乡、镇人民代表大会代表的选举；
参加职责核对
-/
def check_ca5e1d356da0_28 : Rule := ⟨"驻在乡、民族乡、镇行政区域内的区属单位的职工，", .procedure, "参加", "乡、民族乡、镇人民代表大会代表的选举"⟩
theorem rule_ca5e1d356da0_28 (e : Evidence) :
    review check_ca5e1d356da0_28 e = .met ↔ fulfilled check_ca5e1d356da0_28 e :=
  met_iff check_ca5e1d356da0_28 e
example : tests check_ca5e1d356da0_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第八条（节选）　行业协会、商会应当加强本行业、本领域的自律管理、自我约束，
加强工作力度核对
-/
def check_490acade2619_8 : Rule := ⟨"行业协会、商会", .strengthen, "加强", "本行业、本领域的自律管理、自我约束"⟩
theorem rule_490acade2619_8 (e : Evidence) :
    review check_490acade2619_8 e = .met ↔ fulfilled check_490acade2619_8 e :=
  met_iff check_490acade2619_8 e
example : tests check_490acade2619_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第四条（节选）　市、区人民政府应当加强对可再生能源开发利用工作的组织领导和统筹协调，
加强工作力度核对
-/
def check_b70f2588d1a3_4 : Rule := ⟨"市、区人民政府", .strengthen, "加强", "对可再生能源开发利用工作的组织领导和统筹协调"⟩
theorem rule_b70f2588d1a3_4 (e : Evidence) :
    review check_b70f2588d1a3_4 e = .met ↔ fulfilled check_b70f2588d1a3_4 e :=
  met_iff check_b70f2588d1a3_4 e
example : tests check_b70f2588d1a3_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第二十八条（节选）　对规范性文件进行审查，遇有重要问题和重要情况，备案审查工作机构、人民代表大会专门委员会、常务委员会工作机构应当加强沟通协调，
加强工作力度核对
-/
def check_7b82e8237dfb_28 : Rule := ⟨"对规范性文件进行审查，遇有重要问题和重要情况，备案审查工作机构、人民代表大会专门委员会、常务委员会工作机构", .strengthen, "加强", "沟通协调"⟩
theorem rule_7b82e8237dfb_28 (e : Evidence) :
    review check_7b82e8237dfb_28 e = .met ↔ fulfilled check_7b82e8237dfb_28 e :=
  met_iff check_7b82e8237dfb_28 e
example : tests check_7b82e8237dfb_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第十四条（节选）　市和区、县公共图书馆应当协助文化行政主管部门做好对本地区图书馆的业务指导工作。
协助职责核对
-/
def check_f4d13b260f20_14 : Rule := ⟨"市和区、县公共图书馆", .assistance, "协助", "文化行政主管部门做好对本地区图书馆的业务指导工作"⟩
theorem rule_f4d13b260f20_14 (e : Evidence) :
    review check_f4d13b260f20_14 e = .met ↔ fulfilled check_f4d13b260f20_14 e :=
  met_iff check_f4d13b260f20_14 e
example : tests check_f4d13b260f20_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第三十三条（节选）　本市各级人民政府投资兴建的公共图书馆，学校图书馆、科学研究机构图书馆应当参加以首都图书馆为信息网络中心的图书馆网络建设。
参加职责核对
-/
def check_f4d13b260f20_33 : Rule := ⟨"本市各级人民政府投资兴建的公共图书馆，学校图书馆、科学研究机构图书馆", .procedure, "参加", "以首都图书馆为信息网络中心的图书馆网络建设"⟩
theorem rule_f4d13b260f20_33 (e : Evidence) :
    review check_f4d13b260f20_33 e = .met ↔ fulfilled check_f4d13b260f20_33 e :=
  met_iff check_f4d13b260f20_33 e
example : tests check_f4d13b260f20_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第七条（节选）　本市各级人民政府及其有关部门、基层群众性自治组织和新闻媒体应当加强土壤污染防治的宣传教育，
加强工作力度核对
-/
def check_d51425112e1d_7 : Rule := ⟨"本市各级人民政府及其有关部门、基层群众性自治组织和新闻媒体", .strengthen, "加强", "土壤污染防治的宣传教育"⟩
theorem rule_d51425112e1d_7 (e : Evidence) :
    review check_d51425112e1d_7 e = .met ↔ fulfilled check_d51425112e1d_7 e :=
  met_iff check_d51425112e1d_7 e
example : tests check_d51425112e1d_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第十条（节选）　本市应当加强自然资源、生态环境、经济社会、文化遗产资源、各类设施和地理空间数据库的建设；
加强工作力度核对
-/
def check_6265f046b122_10 : Rule := ⟨"本市", .strengthen, "加强", "自然资源、生态环境、经济社会、文化遗产资源、各类设施和地理空间数据库的建设"⟩
theorem rule_6265f046b122_10 (e : Evidence) :
    review check_6265f046b122_10 e = .met ↔ fulfilled check_6265f046b122_10 e :=
  met_iff check_6265f046b122_10 e
example : tests check_6265f046b122_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第三十九条（节选）　具备实施条件的项目，有关部门应当听取项目所在地街道办事处、乡镇人民政府以及有关单位和个人意见，
听取职责核对
-/
def check_491eeed24ef3_39 : Rule := ⟨"具备实施条件的项目，有关部门", .procedure, "听取", "项目所在地街道办事处、乡镇人民政府以及有关单位和个人意见"⟩
theorem rule_491eeed24ef3_39 (e : Evidence) :
    review check_491eeed24ef3_39 e = .met ↔ fulfilled check_491eeed24ef3_39 e :=
  met_iff check_491eeed24ef3_39 e
example : tests check_491eeed24ef3_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第十一条（节选）　市投资促进服务机构应当统筹本市在境外设立的贸易投资网络、产业园区，
统筹职责核对
-/
def check_2139762f0f55_11 : Rule := ⟨"市投资促进服务机构", .coordination, "统筹", "本市在境外设立的贸易投资网络、产业园区"⟩
theorem rule_2139762f0f55_11 (e : Evidence) :
    review check_2139762f0f55_11 e = .met ↔ fulfilled check_2139762f0f55_11 e :=
  met_iff check_2139762f0f55_11 e
example : tests check_2139762f0f55_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第三十三条（节选）　供水、排水、污水处理、供电、供气、供热、垃圾处理、通信等市政基础设施的运行管理单位和轨道交通运营单位、管线施工和运营单位，应当加强设备、设施日常维护和施工现场安全管理，
加强工作力度核对
-/
def check_714a6aeecc12_33 : Rule := ⟨"供水、排水、污水处理、供电、供气、供热、垃圾处理、通信等市政基础设施的运行管理单位和轨道交通运营单位、管线施工和运营单位，", .strengthen, "加强", "设备、设施日常维护和施工现场安全管理"⟩
theorem rule_714a6aeecc12_33 (e : Evidence) :
    review check_714a6aeecc12_33 e = .met ↔ fulfilled check_714a6aeecc12_33 e :=
  met_iff check_714a6aeecc12_33 e
example : tests check_714a6aeecc12_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第二十七条（节选）　区、县人民政府应当组织相关部门定期对学校的安全管理工作进行监督和指导。
组织职责核对
-/
def check_92bcc0147d61_27 : Rule := ⟨"区、县人民政府", .coordination, "组织", "相关部门定期对学校的安全管理工作进行监督和指导"⟩
theorem rule_92bcc0147d61_27 (e : Evidence) :
    review check_92bcc0147d61_27 e = .met ↔ fulfilled check_92bcc0147d61_27 e :=
  met_iff check_92bcc0147d61_27 e
example : tests check_92bcc0147d61_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第三十四条（节选）　教育、人事等行政部门应当统筹规划教师队伍建设，
统筹职责核对
-/
def check_92bcc0147d61_34 : Rule := ⟨"教育、人事等行政部门", .coordination, "统筹", "规划教师队伍建设"⟩
theorem rule_92bcc0147d61_34 (e : Evidence) :
    review check_92bcc0147d61_34 e = .met ↔ fulfilled check_92bcc0147d61_34 e :=
  met_iff check_92bcc0147d61_34 e
example : tests check_92bcc0147d61_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第四十五条（节选）　有关机关、组织应当支持代表执行代表职务。
支持职责核对
-/
def check_c2c574d595ee_45 : Rule := ⟨"有关机关、组织", .assistance, "支持", "代表执行代表职务"⟩
theorem rule_c2c574d595ee_45 (e : Evidence) :
    review check_c2c574d595ee_45 e = .met ↔ fulfilled check_c2c574d595ee_45 e :=
  met_iff check_c2c574d595ee_45 e
example : tests check_c2c574d595ee_45 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第四十六条（节选）　常务委员会和乡、民族乡、镇的人民代表大会主席团，应当加强培训工作，
加强工作力度核对
-/
def check_c2c574d595ee_46 : Rule := ⟨"常务委员会和乡、民族乡、镇的人民代表大会主席团，", .strengthen, "加强", "培训工作"⟩
theorem rule_c2c574d595ee_46 (e : Evidence) :
    review check_c2c574d595ee_46 e = .met ↔ fulfilled check_c2c574d595ee_46 e :=
  met_iff check_c2c574d595ee_46 e
example : tests check_c2c574d595ee_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第二十四条（节选）　农民专业合作社应当加强对成员的培训，
加强工作力度核对
-/
def check_964a54902e2e_24 : Rule := ⟨"农民专业合作社", .strengthen, "加强", "对成员的培训"⟩
theorem rule_964a54902e2e_24 (e : Evidence) :
    review check_964a54902e2e_24 e = .met ↔ fulfilled check_964a54902e2e_24 e :=
  met_iff check_964a54902e2e_24 e
example : tests check_964a54902e2e_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第二十一条（节选）　民用无人驾驶航空器系统生产者应当协助有关部门进行管理，
协助职责核对
-/
def check_51829f9577e9_21 : Rule := ⟨"民用无人驾驶航空器系统生产者", .assistance, "协助", "有关部门进行管理"⟩
theorem rule_51829f9577e9_21 (e : Evidence) :
    review check_51829f9577e9_21 e = .met ↔ fulfilled check_51829f9577e9_21 e :=
  met_iff check_51829f9577e9_21 e
example : tests check_51829f9577e9_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第三十七条（节选）　本市实行村级公益事业补助制度，乡、民族乡、镇人民政府应当加强对村级公益事业补助资金使用的审核和监督。
加强工作力度核对
-/
def check_7a1c3c943ebe_37 : Rule := ⟨"本市实行村级公益事业补助制度，乡、民族乡、镇人民政府", .strengthen, "加强", "对村级公益事业补助资金使用的审核和监督"⟩
theorem rule_7a1c3c943ebe_37 (e : Evidence) :
    review check_7a1c3c943ebe_37 e = .met ↔ fulfilled check_7a1c3c943ebe_37 e :=
  met_iff check_7a1c3c943ebe_37 e
example : tests check_7a1c3c943ebe_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第六十三条（节选）　市和区、县人民政府及其部门在突发事件应对工作中，应当组织开展心理咨询、抚慰等心理危机干预工作。
组织开展职责核对
-/
def check_c747a087ce4a_63 : Rule := ⟨"市和区、县人民政府及其部门在突发事件应对工作中，", .combined, "组织开展", "心理咨询、抚慰等心理危机干预工作"⟩
theorem rule_c747a087ce4a_63 (e : Evidence) :
    review check_c747a087ce4a_63 e = .met ↔ fulfilled check_c747a087ce4a_63 e :=
  met_iff check_c747a087ce4a_63 e
example : tests check_c747a087ce4a_63 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第三条（节选）　本市应当加强永定河、潮白河、北运河等主要排洪河道、大中型水库、泥石流易发区和规划市区等重点区域的防洪工作，
加强工作力度核对
-/
def check_48a8b1488034_3 : Rule := ⟨"本市", .strengthen, "加强", "永定河、潮白河、北运河等主要排洪河道、大中型水库、泥石流易发区和规划市区等重点区域的防洪工作"⟩
theorem rule_48a8b1488034_3 (e : Evidence) :
    review check_48a8b1488034_3 e = .met ↔ fulfilled check_48a8b1488034_3 e :=
  met_iff check_48a8b1488034_3 e
example : tests check_48a8b1488034_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第九条（节选）　在制定涉及少数民族的重要政策、决定以及处理涉及少数民族的重要问题时，应当听取少数民族代表人士的意见，
听取职责核对
-/
def check_3a418b23f3a3_9 : Rule := ⟨"在制定涉及少数民族的重要政策、决定以及处理涉及少数民族的重要问题时，", .procedure, "听取", "少数民族代表人士的意见"⟩
theorem rule_3a418b23f3a3_9 (e : Evidence) :
    review check_3a418b23f3a3_9 e = .met ↔ fulfilled check_3a418b23f3a3_9 e :=
  met_iff check_3a418b23f3a3_9 e
example : tests check_3a418b23f3a3_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第六条（节选）　城市管理部门和广播电视、新闻出版、教育、文化和旅游、卫生健康等部门，应当加强市容环境卫生宣传教育工作，
加强工作力度核对
-/
def check_eece1816ecf7_6 : Rule := ⟨"城市管理部门和广播电视、新闻出版、教育、文化和旅游、卫生健康等部门，", .strengthen, "加强", "市容环境卫生宣传教育工作"⟩
theorem rule_eece1816ecf7_6 (e : Evidence) :
    review check_eece1816ecf7_6 e = .met ↔ fulfilled check_eece1816ecf7_6 e :=
  met_iff check_eece1816ecf7_6 e
example : tests check_eece1816ecf7_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第八条（节选）　有关行业主管部门、新闻媒体应当加强对建筑绿色发展的宣传，
加强工作力度核对
-/
def check_869b4067cc8c_8 : Rule := ⟨"有关行业主管部门、新闻媒体", .strengthen, "加强", "对建筑绿色发展的宣传"⟩
theorem rule_869b4067cc8c_8 (e : Evidence) :
    review check_869b4067cc8c_8 e = .met ↔ fulfilled check_869b4067cc8c_8 e :=
  met_iff check_869b4067cc8c_8 e
example : tests check_869b4067cc8c_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第十四条（节选）　电网企业应当支持可再生能源建筑应用，
支持职责核对
-/
def check_869b4067cc8c_14 : Rule := ⟨"电网企业", .assistance, "支持", "可再生能源建筑应用"⟩
theorem rule_869b4067cc8c_14 (e : Evidence) :
    review check_869b4067cc8c_14 e = .met ↔ fulfilled check_869b4067cc8c_14 e :=
  met_iff check_869b4067cc8c_14 e
example : tests check_869b4067cc8c_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第五条（节选）　建设工程相关行业协会、学会应当加强行业自律，
加强工作力度核对
-/
def check_635dcb8af2d1_5 : Rule := ⟨"建设工程相关行业协会、学会", .strengthen, "加强", "行业自律"⟩
theorem rule_635dcb8af2d1_5 (e : Evidence) :
    review check_635dcb8af2d1_5 e = .met ↔ fulfilled check_635dcb8af2d1_5 e :=
  met_iff check_635dcb8af2d1_5 e
example : tests check_635dcb8af2d1_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第三十二条（节选）　制定考评办法、标准和具体事项范围应当听取有关部门、街道办事处、乡镇人民政府等单位和公众意见，
听取职责核对
-/
def check_d0b8878945dc_32 : Rule := ⟨"制定考评办法、标准和具体事项范围", .procedure, "听取", "有关部门、街道办事处、乡镇人民政府等单位和公众意见"⟩
theorem rule_d0b8878945dc_32 (e : Evidence) :
    review check_d0b8878945dc_32 e = .met ↔ fulfilled check_d0b8878945dc_32 e :=
  met_iff check_d0b8878945dc_32 e
example : tests check_d0b8878945dc_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第三十一条（节选）　经济和信息化部门应当推动中小企业数字化转型，
推动职责核对
-/
def check_38d40b066a52_31 : Rule := ⟨"经济和信息化部门", .promotion, "推动", "中小企业数字化转型"⟩
theorem rule_38d40b066a52_31 (e : Evidence) :
    review check_38d40b066a52_31 e = .met ↔ fulfilled check_38d40b066a52_31 e :=
  met_iff check_38d40b066a52_31 e
example : tests check_38d40b066a52_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第四十五条（节选）　学校和家庭应当加强青少年的文明行为习惯养成教育。
加强工作力度核对
-/
def check_f169fc7964b5_45 : Rule := ⟨"学校和家庭", .strengthen, "加强", "青少年的文明行为习惯养成教育"⟩
theorem rule_f169fc7964b5_45 (e : Evidence) :
    review check_f169fc7964b5_45 e = .met ↔ fulfilled check_f169fc7964b5_45 e :=
  met_iff check_f169fc7964b5_45 e
example : tests check_f169fc7964b5_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第六条（节选）　依法成立的旅游行业组织应当加强行业自律，
加强工作力度核对
-/
def check_4c578a87a59e_6 : Rule := ⟨"依法成立的旅游行业组织", .strengthen, "加强", "行业自律"⟩
theorem rule_4c578a87a59e_6 (e : Evidence) :
    review check_4c578a87a59e_6 e = .met ↔ fulfilled check_4c578a87a59e_6 e :=
  met_iff check_4c578a87a59e_6 e
example : tests check_4c578a87a59e_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第十三条（节选）　市、区人民政府应当推进旅游业与工业、农业、商业、科技、教育、文化、体育和医疗等相关产业融合；
推进职责核对
-/
def check_4c578a87a59e_13 : Rule := ⟨"市、区人民政府", .promotion, "推进", "旅游业与工业、农业、商业、科技、教育、文化、体育和医疗等相关产业融合"⟩
theorem rule_4c578a87a59e_13 (e : Evidence) :
    review check_4c578a87a59e_13 e = .met ↔ fulfilled check_4c578a87a59e_13 e :=
  met_iff check_4c578a87a59e_13 e
example : tests check_4c578a87a59e_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第三十五条（节选）　语言文字机构、残疾人联合会应当加大手语翻译等人才的培养，
加强工作力度核对
-/
def check_79c697495497_35 : Rule := ⟨"语言文字机构、残疾人联合会", .strengthen, "加大", "手语翻译等人才的培养"⟩
theorem rule_79c697495497_35 (e : Evidence) :
    review check_79c697495497_35 e = .met ↔ fulfilled check_79c697495497_35 e :=
  met_iff check_79c697495497_35 e
example : tests check_79c697495497_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第六条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，应当协助各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作，
协助职责核对
-/
def check_1885527c062b_6 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，", .assistance, "协助", "各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作"⟩
theorem rule_1885527c062b_6 (e : Evidence) :
    review check_1885527c062b_6 e = .met ↔ fulfilled check_1885527c062b_6 e :=
  met_iff check_1885527c062b_6 e
example : tests check_1885527c062b_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第三十六条（节选）　市规划自然资源部门应当会同气象主管机构、住房城乡建设等部门制定通风廊道技术规范和管理办法。
会同职责核对
-/
def check_3672cad15814_36 : Rule := ⟨"市规划自然资源部门", .coordination, "会同", "气象主管机构、住房城乡建设等部门制定通风廊道技术规范和管理办法"⟩
theorem rule_3672cad15814_36 (e : Evidence) :
    review check_3672cad15814_36 e = .met ↔ fulfilled check_3672cad15814_36 e :=
  met_iff check_3672cad15814_36 e
example : tests check_3672cad15814_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第四十二条（节选）　农业农村、园林绿化等部门应当引导低温、寒潮等气象灾害多发地区的农民，
引导职责核对
-/
def check_3672cad15814_42 : Rule := ⟨"农业农村、园林绿化等部门", .promotion, "引导", "低温、寒潮等气象灾害多发地区的农民"⟩
theorem rule_3672cad15814_42 (e : Evidence) :
    review check_3672cad15814_42 e = .met ↔ fulfilled check_3672cad15814_42 e :=
  met_iff check_3672cad15814_42 e
example : tests check_3672cad15814_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第十六条（节选）　编制生态清洁小流域建设方案应当听取流域所在地相关单位和个人的意见，
听取职责核对
-/
def check_59c897e1fced_16 : Rule := ⟨"编制生态清洁小流域建设方案", .procedure, "听取", "流域所在地相关单位和个人的意见"⟩
theorem rule_59c897e1fced_16 (e : Evidence) :
    review check_59c897e1fced_16 e = .met ↔ fulfilled check_59c897e1fced_16 e :=
  met_iff check_59c897e1fced_16 e
example : tests check_59c897e1fced_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第十二条（节选）　市规划和自然资源部门、有关区人民政府组织编制涉及永定河流域的国土空间规划，应当统筹考虑流域的水资源、水环境承载能力和防洪排涝要求，
统筹职责核对
-/
def check_a1d28a3cc3d7_12 : Rule := ⟨"市规划和自然资源部门、有关区人民政府组织编制涉及永定河流域的国土空间规划，", .coordination, "统筹", "考虑流域的水资源、水环境承载能力和防洪排涝要求"⟩
theorem rule_a1d28a3cc3d7_12 (e : Evidence) :
    review check_a1d28a3cc3d7_12 e = .met ↔ fulfilled check_a1d28a3cc3d7_12 e :=
  met_iff check_a1d28a3cc3d7_12 e
example : tests check_a1d28a3cc3d7_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第五十八条（节选）　出现严重干旱、重要控制断面流量持续低于预警流量等情形，可能造成永定河干流断流时，市水务部门应当配合海河流域管理机构实施应急调度。
配合职责核对
-/
def check_a1d28a3cc3d7_58 : Rule := ⟨"出现严重干旱、重要控制断面流量持续低于预警流量等情形，可能造成永定河干流断流时，市水务部门", .assistance, "配合", "海河流域管理机构实施应急调度"⟩
theorem rule_a1d28a3cc3d7_58 (e : Evidence) :
    review check_a1d28a3cc3d7_58 e = .met ↔ fulfilled check_a1d28a3cc3d7_58 e :=
  met_iff check_a1d28a3cc3d7_58 e
example : tests check_a1d28a3cc3d7_58 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第六条（节选）　本市河湖保护管理工作实行目标责任制和考核评价制度，上级人民政府应当加强对下级人民政府河湖保护管理工作落实情况的监督。
加强工作力度核对
-/
def check_67ba9cb96090_6 : Rule := ⟨"本市河湖保护管理工作实行目标责任制和考核评价制度，上级人民政府", .strengthen, "加强", "对下级人民政府河湖保护管理工作落实情况的监督"⟩
theorem rule_67ba9cb96090_6 (e : Evidence) :
    review check_67ba9cb96090_6 e = .met ↔ fulfilled check_67ba9cb96090_6 e :=
  met_iff check_67ba9cb96090_6 e
example : tests check_67ba9cb96090_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第六十五条（节选）　市、区人民政府应当统筹规划本行政区域内消防组织建设，
统筹职责核对
-/
def check_e9ae54ac125c_65 : Rule := ⟨"市、区人民政府", .coordination, "统筹", "规划本行政区域内消防组织建设"⟩
theorem rule_e9ae54ac125c_65 (e : Evidence) :
    review check_e9ae54ac125c_65 e = .met ↔ fulfilled check_e9ae54ac125c_65 e :=
  met_iff check_e9ae54ac125c_65 e
example : tests check_e9ae54ac125c_65 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第十七条（节选）　湿地名录的确定应当征求规划自然资源部门的意见。
征求职责核对
-/
def check_89753a224609_17 : Rule := ⟨"湿地名录的确定", .procedure, "征求", "规划自然资源部门的意见"⟩
theorem rule_89753a224609_17 (e : Evidence) :
    review check_89753a224609_17 e = .met ↔ fulfilled check_89753a224609_17 e :=
  met_iff check_89753a224609_17 e
example : tests check_89753a224609_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第十条（节选）　发展改革部门审批燃气工程建设项目，应当征求城市管理等有关部门的意见。
征求职责核对
-/
def check_5f15951357a5_10 : Rule := ⟨"发展改革部门审批燃气工程建设项目，", .procedure, "征求", "城市管理等有关部门的意见"⟩
theorem rule_5f15951357a5_10 (e : Evidence) :
    review check_5f15951357a5_10 e = .met ↔ fulfilled check_5f15951357a5_10 e :=
  met_iff check_5f15951357a5_10 e
example : tests check_5f15951357a5_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第七十条（节选）　街道办事处、乡镇人民政府进行综合执法的，应当加强对辖区内燃气供应企业、非居民用户安全生产状况的监督检查，
加强工作力度核对
-/
def check_5f15951357a5_70 : Rule := ⟨"街道办事处、乡镇人民政府进行综合执法的，", .strengthen, "加强", "对辖区内燃气供应企业、非居民用户安全生产状况的监督检查"⟩
theorem rule_5f15951357a5_70 (e : Evidence) :
    review check_5f15951357a5_70 e = .met ↔ fulfilled check_5f15951357a5_70 e :=
  met_iff check_5f15951357a5_70 e
example : tests check_5f15951357a5_70 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第十八条（节选）　市水务部门应当会同市生态环境、农业农村、园林绿化等部门和有关区人民政府加强对密云水库、官厅水库、怀柔水库、白河堡水库等水库库区的生态保护，
会同职责核对
-/
def check_3c0366df0d92_18 : Rule := ⟨"市水务部门", .coordination, "会同", "市生态环境、农业农村、园林绿化等部门和有关区人民政府加强对密云水库、官厅水库、怀柔水库、白河堡水库等水库库区的生态保护"⟩
theorem rule_3c0366df0d92_18 (e : Evidence) :
    review check_3c0366df0d92_18 e = .met ↔ fulfilled check_3c0366df0d92_18 e :=
  met_iff check_3c0366df0d92_18 e
example : tests check_3c0366df0d92_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第二十七条（节选）　市人民政府有关部门应当推动适宜的活动和资源节约型、生态友好型的项目、企业总部等在生态涵养区集中建设区落地。
推动职责核对
-/
def check_3c0366df0d92_27 : Rule := ⟨"市人民政府有关部门", .promotion, "推动", "适宜的活动和资源节约型、生态友好型的项目、企业总部等在生态涵养区集中建设区落地"⟩
theorem rule_3c0366df0d92_27 (e : Evidence) :
    review check_3c0366df0d92_27 e = .met ↔ fulfilled check_3c0366df0d92_27 e :=
  met_iff check_3c0366df0d92_27 e
example : tests check_3c0366df0d92_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第二十九条（节选）　乡、镇人民政府应当协助市和区地质矿产行政主管部门加强对本辖区内各类矿山企业开采矿产资源的监督管理。
协助职责核对
-/
def check_d3a0e77d33e0_29 : Rule := ⟨"乡、镇人民政府", .assistance, "协助", "市和区地质矿产行政主管部门加强对本辖区内各类矿山企业开采矿产资源的监督管理"⟩
theorem rule_d3a0e77d33e0_29 (e : Evidence) :
    review check_d3a0e77d33e0_29 e = .met ↔ fulfilled check_d3a0e77d33e0_29 e :=
  met_iff check_d3a0e77d33e0_29 e
example : tests check_d3a0e77d33e0_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第十一条（节选）　国家机关、社会团体、企业事业单位以及其他组织，应当加强对本单位人员的教育和管理，
加强工作力度核对
-/
def check_ea0d759128f0_11 : Rule := ⟨"国家机关、社会团体、企业事业单位以及其他组织，", .strengthen, "加强", "对本单位人员的教育和管理"⟩
theorem rule_ea0d759128f0_11 (e : Evidence) :
    review check_ea0d759128f0_11 e = .met ↔ fulfilled check_ea0d759128f0_11 e :=
  met_iff check_ea0d759128f0_11 e
example : tests check_ea0d759128f0_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第八条（节选）　农业农村、园林绿化部门和科研机构、高等院校等应当加强种子基础科学技术知识、种源安全形势和相关法律法规的宣传，
加强工作力度核对
-/
def check_ea7d5f1b9db0_8 : Rule := ⟨"农业农村、园林绿化部门和科研机构、高等院校等", .strengthen, "加强", "种子基础科学技术知识、种源安全形势和相关法律法规的宣传"⟩
theorem rule_ea7d5f1b9db0_8 (e : Evidence) :
    review check_ea7d5f1b9db0_8 e = .met ↔ fulfilled check_ea7d5f1b9db0_8 e :=
  met_iff check_ea7d5f1b9db0_8 e
example : tests check_ea7d5f1b9db0_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第四十七条（节选）　承担有关行政监督管理职责的部门应当加强对妨害应急管理秩序行为的监督检查，
加强工作力度核对
-/
def check_d0d3c410d074_47 : Rule := ⟨"承担有关行政监督管理职责的部门", .strengthen, "加强", "对妨害应急管理秩序行为的监督检查"⟩
theorem rule_d0d3c410d074_47 (e : Evidence) :
    review check_d0d3c410d074_47 e = .met ↔ fulfilled check_d0d3c410d074_47 e :=
  met_iff check_d0d3c410d074_47 e
example : tests check_d0d3c410d074_47 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第十八条（节选）　企业事业单位和其他组织等统计调查对象应当加强对统计工作的管理，
加强工作力度核对
-/
def check_a87a2afb3323_18 : Rule := ⟨"企业事业单位和其他组织等统计调查对象", .strengthen, "加强", "对统计工作的管理"⟩
theorem rule_a87a2afb3323_18 (e : Evidence) :
    review check_a87a2afb3323_18 e = .met ↔ fulfilled check_a87a2afb3323_18 e :=
  met_iff check_a87a2afb3323_18 e
example : tests check_a87a2afb3323_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第三十一条（节选）　市和区、县人民政府统计机构及有关部门在组织实施统计调查过程中，应当加强对统计调查对象的业务指导，
加强工作力度核对
-/
def check_a87a2afb3323_31 : Rule := ⟨"市和区、县人民政府统计机构及有关部门在组织实施统计调查过程中，", .strengthen, "加强", "对统计调查对象的业务指导"⟩
theorem rule_a87a2afb3323_31 (e : Evidence) :
    review check_a87a2afb3323_31 e = .met ↔ fulfilled check_a87a2afb3323_31 e :=
  met_iff check_a87a2afb3323_31 e
example : tests check_a87a2afb3323_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第七条（节选）　新闻媒体应当加强绿化科学知识、绿化法律法规和建设环境友好型社会的宣传工作，
加强工作力度核对
-/
def check_0073d439641f_7 : Rule := ⟨"新闻媒体", .strengthen, "加强", "绿化科学知识、绿化法律法规和建设环境友好型社会的宣传工作"⟩
theorem rule_0073d439641f_7 (e : Evidence) :
    review check_0073d439641f_7 e = .met ↔ fulfilled check_0073d439641f_7 e :=
  met_iff check_0073d439641f_7 e
example : tests check_0073d439641f_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第四十二条（节选）　当事人应当协助管护单位做好修剪工作。
协助职责核对
-/
def check_0073d439641f_42 : Rule := ⟨"当事人", .assistance, "协助", "管护单位做好修剪工作"⟩
theorem rule_0073d439641f_42 (e : Evidence) :
    review check_0073d439641f_42 e = .met ↔ fulfilled check_0073d439641f_42 e :=
  met_iff check_0073d439641f_42 e
example : tests check_0073d439641f_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第二十六条（节选）　各级卫生、体育部门，应当加强老年人自我保健和疾病防治的健康教育，
加强工作力度核对
-/
def check_e5aafec255f5_26 : Rule := ⟨"各级卫生、体育部门，", .strengthen, "加强", "老年人自我保健和疾病防治的健康教育"⟩
theorem rule_e5aafec255f5_26 (e : Evidence) :
    review check_e5aafec255f5_26 e = .met ↔ fulfilled check_e5aafec255f5_26 e :=
  met_iff check_e5aafec255f5_26 e
example : tests check_e5aafec255f5_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第四十条（节选）　国家机关及使用财政性资金的事业单位、团体组织等应当加强内部节水管理，
加强工作力度核对
-/
def check_a06122e15e49_40 : Rule := ⟨"国家机关及使用财政性资金的事业单位、团体组织等", .strengthen, "加强", "内部节水管理"⟩
theorem rule_a06122e15e49_40 (e : Evidence) :
    review check_a06122e15e49_40 e = .met ↔ fulfilled check_a06122e15e49_40 e :=
  met_iff check_a06122e15e49_40 e
example : tests check_a06122e15e49_40 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第四条（节选）　街道办事处应当促进精神文明建设，
促进职责核对
-/
def check_bb64a57ec8c1_4 : Rule := ⟨"街道办事处", .promotion, "促进", "精神文明建设"⟩
theorem rule_bb64a57ec8c1_4 (e : Evidence) :
    review check_bb64a57ec8c1_4 e = .met ↔ fulfilled check_bb64a57ec8c1_4 e :=
  met_iff check_bb64a57ec8c1_4 e
example : tests check_bb64a57ec8c1_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第十九条（节选）　街道办事处应当配合区人民政府有关工作部门健全辖区教育和卫生服务体系，
配合职责核对
-/
def check_bb64a57ec8c1_19 : Rule := ⟨"街道办事处", .assistance, "配合", "区人民政府有关工作部门健全辖区教育和卫生服务体系"⟩
theorem rule_bb64a57ec8c1_19 (e : Evidence) :
    review check_bb64a57ec8c1_19 e = .met ↔ fulfilled check_bb64a57ec8c1_19 e :=
  met_iff check_bb64a57ec8c1_19 e
example : tests check_bb64a57ec8c1_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第二十条（节选）　街道办事处应当配合区人民政府有关工作部门健全辖区公共文化服务体系，
配合职责核对
-/
def check_bb64a57ec8c1_20 : Rule := ⟨"街道办事处", .assistance, "配合", "区人民政府有关工作部门健全辖区公共文化服务体系"⟩
theorem rule_bb64a57ec8c1_20 (e : Evidence) :
    review check_bb64a57ec8c1_20 e = .met ↔ fulfilled check_bb64a57ec8c1_20 e :=
  met_iff check_bb64a57ec8c1_20 e
example : tests check_bb64a57ec8c1_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第三十六条（节选）　街道办事处应当鼓励、支持居民和辖区单位开展志愿服务活动，
鼓励支持职责核对
-/
def check_bb64a57ec8c1_36 : Rule := ⟨"街道办事处", .combined, "鼓励、支持", "居民和辖区单位开展志愿服务活动"⟩
theorem rule_bb64a57ec8c1_36 (e : Evidence) :
    review check_bb64a57ec8c1_36 e = .met ↔ fulfilled check_bb64a57ec8c1_36 e :=
  met_iff check_bb64a57ec8c1_36 e
example : tests check_bb64a57ec8c1_36 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第三十七条（节选）　街道办事处应当推进建立辖区社会组织联合会，
推进职责核对
-/
def check_bb64a57ec8c1_37 : Rule := ⟨"街道办事处", .promotion, "推进", "建立辖区社会组织联合会"⟩
theorem rule_bb64a57ec8c1_37 (e : Evidence) :
    review check_bb64a57ec8c1_37 e = .met ↔ fulfilled check_bb64a57ec8c1_37 e :=
  met_iff check_bb64a57ec8c1_37 e
example : tests check_bb64a57ec8c1_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第六条（节选）　广播、电视、新闻、出版、网络等有关单位，应当配合政府有关部门、运营单位开展轨道交通运营安全的教育和宣传。
配合职责核对
-/
def check_74c873796ae2_6 : Rule := ⟨"广播、电视、新闻、出版、网络等有关单位，", .assistance, "配合", "政府有关部门、运营单位开展轨道交通运营安全的教育和宣传"⟩
theorem rule_74c873796ae2_6 (e : Evidence) :
    review check_74c873796ae2_6 e = .met ↔ fulfilled check_74c873796ae2_6 e :=
  met_iff check_74c873796ae2_6 e
example : tests check_74c873796ae2_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第六条（节选）　本市应当统筹道路运输发展，
统筹职责核对
-/
def check_80728dd05c7f_6 : Rule := ⟨"本市", .coordination, "统筹", "道路运输发展"⟩
theorem rule_80728dd05c7f_6 (e : Evidence) :
    review check_80728dd05c7f_6 e = .met ↔ fulfilled check_80728dd05c7f_6 e :=
  met_iff check_80728dd05c7f_6 e
example : tests check_80728dd05c7f_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第二十五条（节选）　市、有关区人民政府及其相关部门制定长城保护相关规划、审批与长城有关的建设工程、决定与长城保护有关的重大事项，应当听取专家意见。
听取职责核对
-/
def check_d89de885c8e2_25 : Rule := ⟨"市、有关区人民政府及其相关部门制定长城保护相关规划、审批与长城有关的建设工程、决定与长城保护有关的重大事项，", .procedure, "听取", "专家意见"⟩
theorem rule_d89de885c8e2_25 (e : Evidence) :
    review check_d89de885c8e2_25 e = .met ↔ fulfilled check_d89de885c8e2_25 e :=
  met_iff check_d89de885c8e2_25 e
example : tests check_d89de885c8e2_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第三十三条（节选）　从事考古发掘的单位应当加强对长城本体、长城防御体系、消失长城点段等方面的考古调查，
加强工作力度核对
-/
def check_d89de885c8e2_33 : Rule := ⟨"从事考古发掘的单位", .strengthen, "加强", "对长城本体、长城防御体系、消失长城点段等方面的考古调查"⟩
theorem rule_d89de885c8e2_33 (e : Evidence) :
    review check_d89de885c8e2_33 e = .met ↔ fulfilled check_d89de885c8e2_33 e :=
  met_iff check_d89de885c8e2_33 e
example : tests check_d89de885c8e2_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第三十六条（节选）　市、区人民政府及其有关部门应当支持老字号企业挖掘传统技艺的文化内涵，
支持职责核对
-/
def check_b5d83e6244aa_36 : Rule := ⟨"市、区人民政府及其有关部门", .assistance, "支持", "老字号企业挖掘传统技艺的文化内涵"⟩
theorem rule_b5d83e6244aa_36 (e : Evidence) :
    review check_b5d83e6244aa_36 e = .met ↔ fulfilled check_b5d83e6244aa_36 e :=
  met_iff check_b5d83e6244aa_36 e
example : tests check_b5d83e6244aa_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
