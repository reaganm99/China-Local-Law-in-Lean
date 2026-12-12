import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第九条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等团体和其他社会组织应当协同做好学校安全工作。
协同职责核对
-/
def check_a5c6ea98f137_9 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等团体和其他社会组织", .coordination, "协同", "做好学校安全工作"⟩
theorem rule_a5c6ea98f137_9 (e : Evidence) :
    review check_a5c6ea98f137_9 e = .met ↔ fulfilled check_a5c6ea98f137_9 e :=
  met_iff check_a5c6ea98f137_9 e
example : tests check_a5c6ea98f137_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第四十六条（节选）　教职工、学生、学生监护人以及其他有关人员应当配合有关部门依法进行安全事故调查、处理。
配合职责核对
-/
def check_a5c6ea98f137_46 : Rule := ⟨"教职工、学生、学生监护人以及其他有关人员", .assistance, "配合", "有关部门依法进行安全事故调查、处理"⟩
theorem rule_a5c6ea98f137_46 (e : Evidence) :
    review check_a5c6ea98f137_46 e = .met ↔ fulfilled check_a5c6ea98f137_46 e :=
  met_iff check_a5c6ea98f137_46 e
example : tests check_a5c6ea98f137_46 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第三十三条（节选）　乡镇人民代表大会举行投票选举前，主席团应当组织主席、副主席，
组织职责核对
-/
def check_1c91a4cc3275_33 : Rule := ⟨"乡镇人民代表大会举行投票选举前，主席团", .coordination, "组织", "主席、副主席"⟩
theorem rule_1c91a4cc3275_33 (e : Evidence) :
    review check_1c91a4cc3275_33 e = .met ↔ fulfilled check_1c91a4cc3275_33 e :=
  met_iff check_1c91a4cc3275_33 e
example : tests check_1c91a4cc3275_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第七条（节选）　承接行政处罚权的乡镇人民政府、街道办事处应当加强执法能力建设，
加强工作力度核对
-/
def check_62c94517d1d2_7 : Rule := ⟨"承接行政处罚权的乡镇人民政府、街道办事处", .strengthen, "加强", "执法能力建设"⟩
theorem rule_62c94517d1d2_7 (e : Evidence) :
    review check_62c94517d1d2_7 e = .met ↔ fulfilled check_62c94517d1d2_7 e :=
  met_iff check_62c94517d1d2_7 e
example : tests check_62c94517d1d2_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第十九条（节选）　交通运输综合行政执法机构之间应当加强执法协作，
加强工作力度核对
-/
def check_62c94517d1d2_19 : Rule := ⟨"交通运输综合行政执法机构之间", .strengthen, "加强", "执法协作"⟩
theorem rule_62c94517d1d2_19 (e : Evidence) :
    review check_62c94517d1d2_19 e = .met ↔ fulfilled check_62c94517d1d2_19 e :=
  met_iff check_62c94517d1d2_19 e
example : tests check_62c94517d1d2_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第八条（节选）　各级人民政府以及有关部门、单位和新闻媒体应当加强宣传企业家先进事迹，
加强工作力度核对
-/
def check_b04f1925291a_8 : Rule := ⟨"各级人民政府以及有关部门、单位和新闻媒体", .strengthen, "加强", "宣传企业家先进事迹"⟩
theorem rule_b04f1925291a_8 (e : Evidence) :
    review check_b04f1925291a_8 e = .met ↔ fulfilled check_b04f1925291a_8 e :=
  met_iff check_b04f1925291a_8 e
example : tests check_b04f1925291a_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第三十六条（节选）　县级以上人民政府应当支持符合产业政策、具有发展潜力的企业上市、挂牌融资；
支持职责核对
-/
def check_b04f1925291a_36 : Rule := ⟨"县级以上人民政府", .assistance, "支持", "符合产业政策、具有发展潜力的企业上市、挂牌融资"⟩
theorem rule_b04f1925291a_36 (e : Evidence) :
    review check_b04f1925291a_36 e = .met ↔ fulfilled check_b04f1925291a_36 e :=
  met_iff check_b04f1925291a_36 e
example : tests check_b04f1925291a_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第四十条（节选）　县级以上人民政府及其交通运输、发展改革、商务等部门应当推进交通基础设施建设，
推进职责核对
-/
def check_b04f1925291a_40 : Rule := ⟨"县级以上人民政府及其交通运输、发展改革、商务等部门", .promotion, "推进", "交通基础设施建设"⟩
theorem rule_b04f1925291a_40 (e : Evidence) :
    review check_b04f1925291a_40 e = .met ↔ fulfilled check_b04f1925291a_40 e :=
  met_iff check_b04f1925291a_40 e
example : tests check_b04f1925291a_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第十条（节选）　报刊、广播、电视、互联网等媒体应当加强对全民健身活动的宣传报道，
加强工作力度核对
-/
def check_646e60b1800d_10 : Rule := ⟨"报刊、广播、电视、互联网等媒体", .strengthen, "加强", "对全民健身活动的宣传报道"⟩
theorem rule_646e60b1800d_10 (e : Evidence) :
    review check_646e60b1800d_10 e = .met ↔ fulfilled check_646e60b1800d_10 e :=
  met_iff check_646e60b1800d_10 e
example : tests check_646e60b1800d_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第十二条（节选）　制定地方性法规应当加强立法协商，
加强工作力度核对
-/
def check_cd1a8c50214a_12 : Rule := ⟨"制定地方性法规", .strengthen, "加强", "立法协商"⟩
theorem rule_cd1a8c50214a_12 (e : Evidence) :
    review check_cd1a8c50214a_12 e = .met ↔ fulfilled check_cd1a8c50214a_12 e :=
  met_iff check_cd1a8c50214a_12 e
example : tests check_cd1a8c50214a_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第七条（节选）　广播、电视、报刊、互联网等媒体应当加强对公共图书馆事业发展与服务的宣传，
加强工作力度核对
-/
def check_096982c4a34c_7 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .strengthen, "加强", "对公共图书馆事业发展与服务的宣传"⟩
theorem rule_096982c4a34c_7 (e : Evidence) :
    review check_096982c4a34c_7 e = .met ↔ fulfilled check_096982c4a34c_7 e :=
  met_iff check_096982c4a34c_7 e
example : tests check_096982c4a34c_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第二十五条（节选）　省图书馆应当加强对文溯阁《四库全书》等馆藏重点文献的保护、研究和利用，
加强工作力度核对
-/
def check_096982c4a34c_25 : Rule := ⟨"省图书馆", .strengthen, "加强", "对文溯阁《四库全书》等馆藏重点文献的保护、研究和利用"⟩
theorem rule_096982c4a34c_25 (e : Evidence) :
    review check_096982c4a34c_25 e = .met ↔ fulfilled check_096982c4a34c_25 e :=
  met_iff check_096982c4a34c_25 e
example : tests check_096982c4a34c_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第二十三条（节选）　县（市、区）人民政府应当统筹推进以县级文化馆、图书馆为总馆，
统筹推进职责核对
-/
def check_099eb5788a1e_23 : Rule := ⟨"县（市、区）人民政府", .combined, "统筹推进", "以县级文化馆、图书馆为总馆"⟩
theorem rule_099eb5788a1e_23 (e : Evidence) :
    review check_099eb5788a1e_23 e = .met ↔ fulfilled check_099eb5788a1e_23 e :=
  met_iff check_099eb5788a1e_23 e
example : tests check_099eb5788a1e_23 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第三十八条（节选）　兰州、白银高新区管委会应当推进科技服务、知识产权服务、金融服务、商贸服务、文化服务和社会服务等领域扩大开放，
推进职责核对
-/
def check_32685eeb93e6_38 : Rule := ⟨"兰州、白银高新区管委会", .promotion, "推进", "科技服务、知识产权服务、金融服务、商贸服务、文化服务和社会服务等领域扩大开放"⟩
theorem rule_32685eeb93e6_38 (e : Evidence) :
    review check_32685eeb93e6_38 e = .met ↔ fulfilled check_32685eeb93e6_38 e :=
  met_iff check_32685eeb93e6_38 e
example : tests check_32685eeb93e6_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第四十五条（节选）　兰州、白银高新区管委会应当加强知识产权保护力度，
加强工作力度核对
-/
def check_32685eeb93e6_45 : Rule := ⟨"兰州、白银高新区管委会", .strengthen, "加强", "知识产权保护力度"⟩
theorem rule_32685eeb93e6_45 (e : Evidence) :
    review check_32685eeb93e6_45 e = .met ↔ fulfilled check_32685eeb93e6_45 e :=
  met_iff check_32685eeb93e6_45 e
example : tests check_32685eeb93e6_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当加强对养老服务的公益宣传。
加强工作力度核对
-/
def check_cc23b9ca1c1b_7 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "对养老服务的公益宣传"⟩
theorem rule_cc23b9ca1c1b_7 (e : Evidence) :
    review check_cc23b9ca1c1b_7 e = .met ↔ fulfilled check_cc23b9ca1c1b_7 e :=
  met_iff check_cc23b9ca1c1b_7 e
example : tests check_cc23b9ca1c1b_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第十二条（节选）　农村饮用水供水工程规划，应当统筹城乡经济社会发展，
统筹职责核对
-/
def check_8a8a1fd97796_12 : Rule := ⟨"农村饮用水供水工程规划，", .coordination, "统筹", "城乡经济社会发展"⟩
theorem rule_8a8a1fd97796_12 (e : Evidence) :
    review check_8a8a1fd97796_12 e = .met ↔ fulfilled check_8a8a1fd97796_12 e :=
  met_iff check_8a8a1fd97796_12 e
example : tests check_8a8a1fd97796_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第二十条（节选）　县级以上人民政府生态环境主管部门负责农村饮用水水源地保护和污染防治工作，水行政主管部门应当配合做好水源地保护相关工作。
配合职责核对
-/
def check_8a8a1fd97796_20 : Rule := ⟨"县级以上人民政府生态环境主管部门负责农村饮用水水源地保护和污染防治工作，水行政主管部门", .assistance, "配合", "做好水源地保护相关工作"⟩
theorem rule_8a8a1fd97796_20 (e : Evidence) :
    review check_8a8a1fd97796_20 e = .met ↔ fulfilled check_8a8a1fd97796_20 e :=
  met_iff check_8a8a1fd97796_20 e
example : tests check_8a8a1fd97796_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第七条（节选）　行业协会、商会应当配合单用途预付消费卡行业主管部门做好相关管理工作，
配合职责核对
-/
def check_15dd48d27e6a_7 : Rule := ⟨"行业协会、商会", .assistance, "配合", "单用途预付消费卡行业主管部门做好相关管理工作"⟩
theorem rule_15dd48d27e6a_7 (e : Evidence) :
    review check_15dd48d27e6a_7 e = .met ↔ fulfilled check_15dd48d27e6a_7 e :=
  met_iff check_15dd48d27e6a_7 e
example : tests check_15dd48d27e6a_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第六条（节选）　企业、事业单位工会应当组织职工对本单位实行厂务公开的情况进行民主监督。
组织职责核对
-/
def check_f0ab8200a442_6 : Rule := ⟨"企业、事业单位工会", .coordination, "组织", "职工对本单位实行厂务公开的情况进行民主监督"⟩
theorem rule_f0ab8200a442_6 (e : Evidence) :
    review check_f0ab8200a442_6 e = .met ↔ fulfilled check_f0ab8200a442_6 e :=
  met_iff check_f0ab8200a442_6 e
example : tests check_f0ab8200a442_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第三十一条（节选）　对规范性文件进行审查，备案审查工作机构、相关专工委应当加强调查研究，
加强工作力度核对
-/
def check_d8449a05defa_31 : Rule := ⟨"对规范性文件进行审查，备案审查工作机构、相关专工委", .strengthen, "加强", "调查研究"⟩
theorem rule_d8449a05defa_31 (e : Evidence) :
    review check_d8449a05defa_31 e = .met ↔ fulfilled check_d8449a05defa_31 e :=
  met_iff check_d8449a05defa_31 e
example : tests check_d8449a05defa_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第三十九条（节选）　县级以上人民政府体育行政部门和其他有关部门，应当加强高危险性体育赛事活动事前、事中、事后安全监管，
加强工作力度核对
-/
def check_a6347e270ec6_39 : Rule := ⟨"县级以上人民政府体育行政部门和其他有关部门，", .strengthen, "加强", "高危险性体育赛事活动事前、事中、事后安全监管"⟩
theorem rule_a6347e270ec6_39 (e : Evidence) :
    review check_a6347e270ec6_39 e = .met ↔ fulfilled check_a6347e270ec6_39 e :=
  met_iff check_a6347e270ec6_39 e
example : tests check_a6347e270ec6_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第三十三条（节选）　乡、民族乡、镇的人民代表大会代表应当参加上级人民代表大会常务委员会和本级人民代表大会主席团组织的代表履职学习培训。
参加职责核对
-/
def check_261e897a005c_33 : Rule := ⟨"乡、民族乡、镇的人民代表大会代表", .procedure, "参加", "上级人民代表大会常务委员会和本级人民代表大会主席团组织的代表履职学习培训"⟩
theorem rule_261e897a005c_33 (e : Evidence) :
    review check_261e897a005c_33 e = .met ↔ fulfilled check_261e897a005c_33 e :=
  met_iff check_261e897a005c_33 e
example : tests check_261e897a005c_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第七十三条（节选）　县（市、区）、乡(镇)人民政府和街道办事处，应当指导学校、居民委员会、村民委员会、企业事业单位、人民团体和社会组织做好留守未成年人的关爱保护工作。
指导职责核对
-/
def check_48f5db816f89_73 : Rule := ⟨"县（市、区）、乡(镇)人民政府和街道办事处，", .assistance, "指导", "学校、居民委员会、村民委员会、企业事业单位、人民团体和社会组织做好留守未成年人的关爱保护工作"⟩
theorem rule_48f5db816f89_73 (e : Evidence) :
    review check_48f5db816f89_73 e = .met ↔ fulfilled check_48f5db816f89_73 e :=
  met_iff check_48f5db816f89_73 e
example : tests check_48f5db816f89_73 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第六条（节选）　各级人民政府应当鼓励支持母婴保健的教育和科学研究，
鼓励职责核对
-/
def check_27584b7c4922_6 : Rule := ⟨"各级人民政府", .promotion, "鼓励", "支持母婴保健的教育和科学研究"⟩
theorem rule_27584b7c4922_6 (e : Evidence) :
    review check_27584b7c4922_6 e = .met ↔ fulfilled check_27584b7c4922_6 e :=
  met_iff check_27584b7c4922_6 e
example : tests check_27584b7c4922_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第三十条（节选）　省和市、州文化行政部门应当加大对民族自治地方文化基础设施建设的扶持力度，
加强工作力度核对
-/
def check_7db03e26753f_30 : Rule := ⟨"省和市、州文化行政部门", .strengthen, "加大", "对民族自治地方文化基础设施建设的扶持力度"⟩
theorem rule_7db03e26753f_30 (e : Evidence) :
    review check_7db03e26753f_30 e = .met ↔ fulfilled check_7db03e26753f_30 e :=
  met_iff check_7db03e26753f_30 e
example : tests check_7db03e26753f_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第三十二条（节选）　省和市、州有关部门应当支持少数民族新闻、广播影视和出版事业发展。
支持职责核对
-/
def check_7db03e26753f_32 : Rule := ⟨"省和市、州有关部门", .assistance, "支持", "少数民族新闻、广播影视和出版事业发展"⟩
theorem rule_7db03e26753f_32 (e : Evidence) :
    review check_7db03e26753f_32 e = .met ↔ fulfilled check_7db03e26753f_32 e :=
  met_iff check_7db03e26753f_32 e
example : tests check_7db03e26753f_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第三十六条（节选）　县级以上应急委员会、专项应急指挥机构应当组织协调运输经营单位，
组织协调职责核对
-/
def check_3d2631f4608e_36 : Rule := ⟨"县级以上应急委员会、专项应急指挥机构", .combined, "组织协调", "运输经营单位"⟩
theorem rule_3d2631f4608e_36 (e : Evidence) :
    review check_3d2631f4608e_36 e = .met ↔ fulfilled check_3d2631f4608e_36 e :=
  met_iff check_3d2631f4608e_36 e
example : tests check_3d2631f4608e_36 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第二十七条（节选）　草原地区的各级人民政府林业和草原主管部门应当会同农业农村主管部门重点组织建设人工草场，
会同职责核对
-/
def check_1355fee6d584_27 : Rule := ⟨"草原地区的各级人民政府林业和草原主管部门", .coordination, "会同", "农业农村主管部门重点组织建设人工草场"⟩
theorem rule_1355fee6d584_27 (e : Evidence) :
    review check_1355fee6d584_27 e = .met ↔ fulfilled check_1355fee6d584_27 e :=
  met_iff check_1355fee6d584_27 e
example : tests check_1355fee6d584_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第二十四条（节选）　开发区应当加强高水平对外开放，
加强工作力度核对
-/
def check_a2f21c192f35_24 : Rule := ⟨"开发区", .strengthen, "加强", "高水平对外开放"⟩
theorem rule_a2f21c192f35_24 (e : Evidence) :
    review check_a2f21c192f35_24 e = .met ↔ fulfilled check_a2f21c192f35_24 e :=
  met_iff check_a2f21c192f35_24 e
example : tests check_a2f21c192f35_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第二十七条（节选）　开发区应当推动建设绿色园区、零碳园区，
推动职责核对
-/
def check_a2f21c192f35_27 : Rule := ⟨"开发区", .promotion, "推动", "建设绿色园区、零碳园区"⟩
theorem rule_a2f21c192f35_27 (e : Evidence) :
    review check_a2f21c192f35_27 e = .met ↔ fulfilled check_a2f21c192f35_27 e :=
  met_iff check_a2f21c192f35_27 e
example : tests check_a2f21c192f35_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第三十二条（节选）　国家机关、企业事业单位和其他组织应当支持其工作人员、成员参与文明行为促进工作，
支持职责核对
-/
def check_7b990d1ddba2_32 : Rule := ⟨"国家机关、企业事业单位和其他组织", .assistance, "支持", "其工作人员、成员参与文明行为促进工作"⟩
theorem rule_7b990d1ddba2_32 (e : Evidence) :
    review check_7b990d1ddba2_32 e = .met ↔ fulfilled check_7b990d1ddba2_32 e :=
  met_iff check_7b990d1ddba2_32 e
example : tests check_7b990d1ddba2_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第六十条（节选）　县级以上人民政府旅游主管部门应当推动行业信用体系建设，
推动职责核对
-/
def check_00a1e21648f1_60 : Rule := ⟨"县级以上人民政府旅游主管部门", .promotion, "推动", "行业信用体系建设"⟩
theorem rule_00a1e21648f1_60 (e : Evidence) :
    review check_00a1e21648f1_60 e = .met ↔ fulfilled check_00a1e21648f1_60 e :=
  met_iff check_00a1e21648f1_60 e
example : tests check_00a1e21648f1_60 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第四十五条（节选）　县级以上人民政府以及省档案主管部门、省综合档案馆应当推进档案信息资源共享服务平台建设，
推进职责核对
-/
def check_bc9a48e43f00_45 : Rule := ⟨"县级以上人民政府以及省档案主管部门、省综合档案馆", .promotion, "推进", "档案信息资源共享服务平台建设"⟩
theorem rule_bc9a48e43f00_45 (e : Evidence) :
    review check_bc9a48e43f00_45 e = .met ↔ fulfilled check_bc9a48e43f00_45 e :=
  met_iff check_bc9a48e43f00_45 e
example : tests check_bc9a48e43f00_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第三十七条（节选）　残疾人联合会所属的残疾人劳动就业服务机构，应当组织开展免费的职业指导、职业介绍和职业培训，
组织开展职责核对
-/
def check_f9605f80d088_37 : Rule := ⟨"残疾人联合会所属的残疾人劳动就业服务机构，", .combined, "组织开展", "免费的职业指导、职业介绍和职业培训"⟩
theorem rule_f9605f80d088_37 (e : Evidence) :
    review check_f9605f80d088_37 e = .met ↔ fulfilled check_f9605f80d088_37 e :=
  met_iff check_f9605f80d088_37 e
example : tests check_f9605f80d088_37 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第二十六条（节选）　建设单位在开展工程项目建设时应当统筹考虑气候资源状况，
统筹职责核对
-/
def check_b51748c5ba90_26 : Rule := ⟨"建设单位在开展工程项目建设时", .coordination, "统筹", "考虑气候资源状况"⟩
theorem rule_b51748c5ba90_26 (e : Evidence) :
    review check_b51748c5ba90_26 e = .met ↔ fulfilled check_b51748c5ba90_26 e :=
  met_iff check_b51748c5ba90_26 e
example : tests check_b51748c5ba90_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第三十三条（节选）　河西祁连山内陆河屏障区、甘南高原黄河上游屏障区、陇中陇东黄土高原屏障区、南部秦巴山区长江上游屏障区、中部沿黄河地区生态走廊等区域所在地的市（州）、县（市、区）人民政府应当加强组织协调，
加强工作力度核对
-/
def check_b51748c5ba90_33 : Rule := ⟨"河西祁连山内陆河屏障区、甘南高原黄河上游屏障区、陇中陇东黄土高原屏障区、南部秦巴山区长江上游屏障区、中部沿黄河地区生态走廊等区域所在地的市（州）、县（市、区）人民政府", .strengthen, "加强", "组织协调"⟩
theorem rule_b51748c5ba90_33 (e : Evidence) :
    review check_b51748c5ba90_33 e = .met ↔ fulfilled check_b51748c5ba90_33 e :=
  met_iff check_b51748c5ba90_33 e
example : tests check_b51748c5ba90_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第十八条（节选）　可能发生气象灾害时，县级以上气象主管机构应当指导有关监测网络成员单位进行应急观测，
指导职责核对
-/
def check_fbe069d32dbf_18 : Rule := ⟨"可能发生气象灾害时，县级以上气象主管机构", .assistance, "指导", "有关监测网络成员单位进行应急观测"⟩
theorem rule_fbe069d32dbf_18 (e : Evidence) :
    review check_fbe069d32dbf_18 e = .met ↔ fulfilled check_fbe069d32dbf_18 e :=
  met_iff check_fbe069d32dbf_18 e
example : tests check_fbe069d32dbf_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第二十一条（节选）　县级以上人民政府有关部门在国家重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及国土空间规划编制中，应当统筹考虑气候可行性和气象灾害的风险性，
统筹职责核对
-/
def check_fbe069d32dbf_21 : Rule := ⟨"县级以上人民政府有关部门在国家重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及国土空间规划编制中，", .coordination, "统筹", "考虑气候可行性和气象灾害的风险性"⟩
theorem rule_fbe069d32dbf_21 (e : Evidence) :
    review check_fbe069d32dbf_21 e = .met ↔ fulfilled check_fbe069d32dbf_21 e :=
  met_iff check_fbe069d32dbf_21 e
example : tests check_fbe069d32dbf_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第十四条（节选）　水行政主管部门在编制水土保持规划时，应当邀请有关单位和专家进行论证，
邀请职责核对
-/
def check_bf5fd5d5fa35_14 : Rule := ⟨"水行政主管部门在编制水土保持规划时，", .procedure, "邀请", "有关单位和专家进行论证"⟩
theorem rule_bf5fd5d5fa35_14 (e : Evidence) :
    review check_bf5fd5d5fa35_14 e = .met ↔ fulfilled check_bf5fd5d5fa35_14 e :=
  met_iff check_bf5fd5d5fa35_14 e
example : tests check_bf5fd5d5fa35_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第十四条（节选）　交通运输、水利等行业管理部门，应当督促行业建设单位依法落实建设工程消防设计审查验收职责。
督促职责核对
-/
def check_94c68ecf1065_14 : Rule := ⟨"交通运输、水利等行业管理部门，", .procedure, "督促", "行业建设单位依法落实建设工程消防设计审查验收职责"⟩
theorem rule_94c68ecf1065_14 (e : Evidence) :
    review check_94c68ecf1065_14 e = .met ↔ fulfilled check_94c68ecf1065_14 e :=
  met_iff check_94c68ecf1065_14 e
example : tests check_94c68ecf1065_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第三十六条（节选）　市（州）、县（市、区）人民政府应当组织疾病预防控制、生态环境、住建、水行政等有关部门至少每季度向社会公开一次从水源水到末梢水的水质监测信息。
组织职责核对
-/
def check_793aa82f8cb6_36 : Rule := ⟨"市（州）、县（市、区）人民政府", .coordination, "组织", "疾病预防控制、生态环境、住建、水行政等有关部门至少每季度向社会公开一次从水源水到末梢水的水质监测信息"⟩
theorem rule_793aa82f8cb6_36 (e : Evidence) :
    review check_793aa82f8cb6_36 e = .met ↔ fulfilled check_793aa82f8cb6_36 e :=
  met_iff check_793aa82f8cb6_36 e
example : tests check_793aa82f8cb6_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第四条（节选）　省级承担平安建设协调职责的机构应当加强矛盾纠纷预防化解数字化平台建设，
加强工作力度核对
-/
def check_0a64da2d4846_4 : Rule := ⟨"省级承担平安建设协调职责的机构", .strengthen, "加强", "矛盾纠纷预防化解数字化平台建设"⟩
theorem rule_0a64da2d4846_4 (e : Evidence) :
    review check_0a64da2d4846_4 e = .met ↔ fulfilled check_0a64da2d4846_4 e :=
  met_iff check_0a64da2d4846_4 e
example : tests check_0a64da2d4846_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第十一条（节选）　报刊、广播、电视、互联网等媒体应当加强法律知识和典型案例的宣传，
加强工作力度核对
-/
def check_0a64da2d4846_11 : Rule := ⟨"报刊、广播、电视、互联网等媒体", .strengthen, "加强", "法律知识和典型案例的宣传"⟩
theorem rule_0a64da2d4846_11 (e : Evidence) :
    review check_0a64da2d4846_11 e = .met ↔ fulfilled check_0a64da2d4846_11 e :=
  met_iff check_0a64da2d4846_11 e
example : tests check_0a64da2d4846_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第十条（节选）　编制省公共信用信息补充目录，应当征求各市（州）人民政府、有关部门和相关市场主体、行业协会、商会、法律服务机构、专家学者和社会公众意见。
征求职责核对
-/
def check_8569de9331d4_10 : Rule := ⟨"编制省公共信用信息补充目录，", .procedure, "征求", "各市（州）人民政府、有关部门和相关市场主体、行业协会、商会、法律服务机构、专家学者和社会公众意见"⟩
theorem rule_8569de9331d4_10 (e : Evidence) :
    review check_8569de9331d4_10 e = .met ↔ fulfilled check_8569de9331d4_10 e :=
  met_iff check_8569de9331d4_10 e
example : tests check_8569de9331d4_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第十二条（节选）　县级以上人民政府农牧、科技、文化、卫生、人口和计划生育、环境保护等有关部门和科学技术协会，应当支持农村科普组织、科普队伍和科普活动基地建设，
支持职责核对
-/
def check_2745e50a0608_12 : Rule := ⟨"县级以上人民政府农牧、科技、文化、卫生、人口和计划生育、环境保护等有关部门和科学技术协会，", .assistance, "支持", "农村科普组织、科普队伍和科普活动基地建设"⟩
theorem rule_2745e50a0608_12 (e : Evidence) :
    review check_2745e50a0608_12 e = .met ↔ fulfilled check_2745e50a0608_12 e :=
  met_iff check_2745e50a0608_12 e
example : tests check_2745e50a0608_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第四十八条（节选）　制定法规、规章和公共政策，涉及老年人权益重大问题的，应当听取老年人和老年人组织的意见。
听取职责核对
-/
def check_7f384622ee36_48 : Rule := ⟨"制定法规、规章和公共政策，涉及老年人权益重大问题的，", .procedure, "听取", "老年人和老年人组织的意见"⟩
theorem rule_7f384622ee36_48 (e : Evidence) :
    review check_7f384622ee36_48 e = .met ↔ fulfilled check_7f384622ee36_48 e :=
  met_iff check_7f384622ee36_48 e
example : tests check_7f384622ee36_48 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第六条（节选）　上级工会、行业协会和相关企业联合会应当指导和帮助企业、事业单位、社会组织建立和规范职工代表大会制度。
指导帮助职责核对
-/
def check_90463e8bf2b2_6 : Rule := ⟨"上级工会、行业协会和相关企业联合会", .combined, "指导和帮助", "企业、事业单位、社会组织建立和规范职工代表大会制度"⟩
theorem rule_90463e8bf2b2_6 (e : Evidence) :
    review check_90463e8bf2b2_6 e = .met ↔ fulfilled check_90463e8bf2b2_6 e :=
  met_iff check_90463e8bf2b2_6 e
example : tests check_90463e8bf2b2_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第八条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处应当加强节水宣传教育，
加强工作力度核对
-/
def check_6a8723e49c97_8 : Rule := ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处", .strengthen, "加强", "节水宣传教育"⟩
theorem rule_6a8723e49c97_8 (e : Evidence) :
    review check_6a8723e49c97_8 e = .met ↔ fulfilled check_6a8723e49c97_8 e :=
  met_iff check_6a8723e49c97_8 e
example : tests check_6a8723e49c97_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第四条（节选）　全社会应当加强陆地国界宣传教育，
加强工作力度核对
-/
def check_1ee18854a5aa_4 : Rule := ⟨"全社会", .strengthen, "加强", "陆地国界宣传教育"⟩
theorem rule_1ee18854a5aa_4 (e : Evidence) :
    review check_1ee18854a5aa_4 e = .met ↔ fulfilled check_1ee18854a5aa_4 e :=
  met_iff check_1ee18854a5aa_4 e
example : tests check_1ee18854a5aa_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第五条（节选）　邮政企业、快递企业应当加强经营管理能力建设，
加强工作力度核对
-/
def check_8bdce6e75612_5 : Rule := ⟨"邮政企业、快递企业", .strengthen, "加强", "经营管理能力建设"⟩
theorem rule_8bdce6e75612_5 (e : Evidence) :
    review check_8bdce6e75612_5 e = .met ↔ fulfilled check_8bdce6e75612_5 e :=
  met_iff check_8bdce6e75612_5 e
example : tests check_8bdce6e75612_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第八条（节选）　制定长城保护规划、审批与长城有关的建设工程、决定与长城保护有关的其他重大事项，应当听取专家意见。
听取职责核对
-/
def check_3652e865cf0c_8 : Rule := ⟨"制定长城保护规划、审批与长城有关的建设工程、决定与长城保护有关的其他重大事项，", .procedure, "听取", "专家意见"⟩
theorem rule_3652e865cf0c_8 (e : Evidence) :
    review check_3652e865cf0c_8 e = .met ↔ fulfilled check_3652e865cf0c_8 e :=
  met_iff check_3652e865cf0c_8 e
example : tests check_3652e865cf0c_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第十一条（节选）　国有陇剧院团（演出团体）应当推动陇剧艺术的挖掘、保护、传承、发展，
推动职责核对
-/
def check_41afca0ff24d_11 : Rule := ⟨"国有陇剧院团（演出团体）", .promotion, "推动", "陇剧艺术的挖掘、保护、传承、发展"⟩
theorem rule_41afca0ff24d_11 (e : Evidence) :
    review check_41afca0ff24d_11 e = .met ↔ fulfilled check_41afca0ff24d_11 e :=
  met_iff check_41afca0ff24d_11 e
example : tests check_41afca0ff24d_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第三十一条（节选）　乡（镇）人民政府应当配合有关部门做好高标准农田基础设施的维护工作，
配合职责核对
-/
def check_49d6357abb60_31 : Rule := ⟨"乡（镇）人民政府", .assistance, "配合", "有关部门做好高标准农田基础设施的维护工作"⟩
theorem rule_49d6357abb60_31 (e : Evidence) :
    review check_49d6357abb60_31 e = .met ↔ fulfilled check_49d6357abb60_31 e :=
  met_iff check_49d6357abb60_31 e
example : tests check_49d6357abb60_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第十六条（节选）　对风景名胜区内的文物保护单位、古镇、古树名木、奇峰异石、地热矿产、名泉和地质遗迹等实行特殊保护，管委会应当会同有关部门采取建立信息档案、悬挂标牌标识等保护措施。
会同职责核对
-/
def check_d24f97614274_16 : Rule := ⟨"对风景名胜区内的文物保护单位、古镇、古树名木、奇峰异石、地热矿产、名泉和地质遗迹等实行特殊保护，管委会", .coordination, "会同有关部门", "采取建立信息档案、悬挂标牌标识等保护措施"⟩
theorem rule_d24f97614274_16 (e : Evidence) :
    review check_d24f97614274_16 e = .met ↔ fulfilled check_d24f97614274_16 e :=
  met_iff check_d24f97614274_16 e
example : tests check_d24f97614274_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第二十条（节选）　管委会应当加强对风景名胜区内经营活动的管理，
加强工作力度核对
-/
def check_d24f97614274_20 : Rule := ⟨"管委会", .strengthen, "加强", "对风景名胜区内经营活动的管理"⟩
theorem rule_d24f97614274_20 (e : Evidence) :
    review check_d24f97614274_20 e = .met ↔ fulfilled check_d24f97614274_20 e :=
  met_iff check_d24f97614274_20 e
example : tests check_d24f97614274_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第八十七条（节选）　被督察单位应当配合督察工作，
配合职责核对
-/
def check_480693c61ae8_87 : Rule := ⟨"被督察单位", .assistance, "配合", "督察工作"⟩
theorem rule_480693c61ae8_87 (e : Evidence) :
    review check_480693c61ae8_87 e = .met ↔ fulfilled check_480693c61ae8_87 e :=
  met_iff check_480693c61ae8_87 e
example : tests check_480693c61ae8_87 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第九十一条（节选）　黄河流域毗邻市（州）制定有关黄河流域生态保护和高质量发展的地方性法规、政府规章、重大政策、重大规划时，应当加强沟通协作和信息共享，
加强工作力度核对
-/
def check_480693c61ae8_91 : Rule := ⟨"黄河流域毗邻市（州）制定有关黄河流域生态保护和高质量发展的地方性法规、政府规章、重大政策、重大规划时，", .strengthen, "加强", "沟通协作和信息共享"⟩
theorem rule_480693c61ae8_91 (e : Evidence) :
    review check_480693c61ae8_91 e = .met ↔ fulfilled check_480693c61ae8_91 e :=
  met_iff check_480693c61ae8_91 e
example : tests check_480693c61ae8_91 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
