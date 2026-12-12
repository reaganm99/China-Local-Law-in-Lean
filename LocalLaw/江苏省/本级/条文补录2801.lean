import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第二十条（节选）　试验区应当推动区内传统工业区向科创产业园转型。
推动职责核对
-/
def check_7fc69fc23cde_20 : Rule := ⟨"试验区", .promotion, "推动", "区内传统工业区向科创产业园转型"⟩
theorem rule_7fc69fc23cde_20 (e : Evidence) :
    review check_7fc69fc23cde_20 e = .met ↔ fulfilled check_7fc69fc23cde_20 e :=
  met_iff check_7fc69fc23cde_20 e
example : tests check_7fc69fc23cde_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第二十七条（节选）　试验区制定涉及市场主体相关政策，应当征求区内企业、行业协会、商会等方面意见。
征求职责核对
-/
def check_7fc69fc23cde_27 : Rule := ⟨"试验区制定涉及市场主体相关政策，", .procedure, "征求", "区内企业、行业协会、商会等方面意见"⟩
theorem rule_7fc69fc23cde_27 (e : Evidence) :
    review check_7fc69fc23cde_27 e = .met ↔ fulfilled check_7fc69fc23cde_27 e :=
  met_iff check_7fc69fc23cde_27 e
example : tests check_7fc69fc23cde_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第五十一条（节选）　试验区应当加强知识产权保护，
加强工作力度核对
-/
def check_7fc69fc23cde_51 : Rule := ⟨"试验区", .strengthen, "加强", "知识产权保护"⟩
theorem rule_7fc69fc23cde_51 (e : Evidence) :
    review check_7fc69fc23cde_51 e = .met ↔ fulfilled check_7fc69fc23cde_51 e :=
  met_iff check_7fc69fc23cde_51 e
example : tests check_7fc69fc23cde_51 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第六条（节选）　县级以上地方人民政府及其中医药主管部门等应当加强对中医药事业的宣传，
加强工作力度核对
-/
def check_ce5961234a58_6 : Rule := ⟨"县级以上地方人民政府及其中医药主管部门等", .strengthen, "加强", "对中医药事业的宣传"⟩
theorem rule_ce5961234a58_6 (e : Evidence) :
    review check_ce5961234a58_6 e = .met ↔ fulfilled check_ce5961234a58_6 e :=
  met_iff check_ce5961234a58_6 e
example : tests check_ce5961234a58_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第十二条（节选）　省、设区的市人民政府设立的创业投资引导基金，应当引导创业投资机构、私募股权投资基金，
引导职责核对
-/
def check_9d2013bf8d66_12 : Rule := ⟨"省、设区的市人民政府设立的创业投资引导基金，", .promotion, "引导", "创业投资机构、私募股权投资基金"⟩
theorem rule_9d2013bf8d66_12 (e : Evidence) :
    review check_9d2013bf8d66_12 e = .met ↔ fulfilled check_9d2013bf8d66_12 e :=
  met_iff check_9d2013bf8d66_12 e
example : tests check_9d2013bf8d66_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第四十八条（节选）　县级以上地方人民政府及其中小企业促进综合管理、商务、市场监管等有关部门应当支持中小企业自主品牌培育，
支持职责核对
-/
def check_9d2013bf8d66_48 : Rule := ⟨"县级以上地方人民政府及其中小企业促进综合管理、商务、市场监管等有关部门", .assistance, "支持", "中小企业自主品牌培育"⟩
theorem rule_9d2013bf8d66_48 (e : Evidence) :
    review check_9d2013bf8d66_48 e = .met ↔ fulfilled check_9d2013bf8d66_48 e :=
  met_iff check_9d2013bf8d66_48 e
example : tests check_9d2013bf8d66_48 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第十八条（节选）　工业和信息化、科技、农业农村等有关部门应当支持农机装备的研发、推广应用，
支持职责核对
-/
def check_5137605e8517_18 : Rule := ⟨"工业和信息化、科技、农业农村等有关部门", .assistance, "支持", "农机装备的研发、推广应用"⟩
theorem rule_5137605e8517_18 (e : Evidence) :
    review check_5137605e8517_18 e = .met ↔ fulfilled check_5137605e8517_18 e :=
  met_iff check_5137605e8517_18 e
example : tests check_5137605e8517_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第二十一条（节选）　省产研院应当加强对创新资源相对薄弱地区的支持，
加强工作力度核对
-/
def check_ac22b8742974_21 : Rule := ⟨"省产研院", .strengthen, "加强", "对创新资源相对薄弱地区的支持"⟩
theorem rule_ac22b8742974_21 (e : Evidence) :
    review check_ac22b8742974_21 e = .met ↔ fulfilled check_ac22b8742974_21 e :=
  met_iff check_ac22b8742974_21 e
example : tests check_ac22b8742974_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第二十条（节选）　省人民代表大会有关专门委员会、常务委员会有关工作机构应当督促承办单位做好代表议案涉及事项的办理工作。
督促职责核对
-/
def check_c1245f747905_20 : Rule := ⟨"省人民代表大会有关专门委员会、常务委员会有关工作机构", .procedure, "督促", "承办单位做好代表议案涉及事项的办理工作"⟩
theorem rule_c1245f747905_20 (e : Evidence) :
    review check_c1245f747905_20 e = .met ↔ fulfilled check_c1245f747905_20 e :=
  met_iff check_c1245f747905_20 e
example : tests check_c1245f747905_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第三十九条（节选）　财政经济委员会进行初步审查时，应当邀请有关的代表、专门委员会、常务委员会工作机构参加，
邀请职责核对
-/
def check_294b2a91c307_39 : Rule := ⟨"财政经济委员会进行初步审查时，", .procedure, "邀请", "有关的代表、专门委员会、常务委员会工作机构参加"⟩
theorem rule_294b2a91c307_39 (e : Evidence) :
    review check_294b2a91c307_39 e = .met ↔ fulfilled check_294b2a91c307_39 e :=
  met_iff check_294b2a91c307_39 e
example : tests check_294b2a91c307_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第二十条（节选）　职工董事、职工监事应当听取职工的意见和建议，
听取职责核对
-/
def check_ae37a3ab3520_20 : Rule := ⟨"职工董事、职工监事", .procedure, "听取", "职工的意见和建议"⟩
theorem rule_ae37a3ab3520_20 (e : Evidence) :
    review check_ae37a3ab3520_20 e = .met ↔ fulfilled check_ae37a3ab3520_20 e :=
  met_iff check_ae37a3ab3520_20 e
example : tests check_ae37a3ab3520_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第七条（节选）　县级以上地方人民政府及其有关部门和新闻媒体应当加强优化营商环境法律、法规和政策措施的宣传，
加强工作力度核对
-/
def check_db1269d466ad_7 : Rule := ⟨"县级以上地方人民政府及其有关部门和新闻媒体", .strengthen, "加强", "优化营商环境法律、法规和政策措施的宣传"⟩
theorem rule_db1269d466ad_7 (e : Evidence) :
    review check_db1269d466ad_7 e = .met ↔ fulfilled check_db1269d466ad_7 e :=
  met_iff check_db1269d466ad_7 e
example : tests check_db1269d466ad_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第五十八条（节选）　省人民政府及其有关部门应当加大对创新资源相对薄弱地区科技成果转化项目的支持，
加强工作力度核对
-/
def check_dffa907e08c8_58 : Rule := ⟨"省人民政府及其有关部门", .strengthen, "加大", "对创新资源相对薄弱地区科技成果转化项目的支持"⟩
theorem rule_dffa907e08c8_58 (e : Evidence) :
    review check_dffa907e08c8_58 e = .met ↔ fulfilled check_dffa907e08c8_58 e :=
  met_iff check_dffa907e08c8_58 e
example : tests check_dffa907e08c8_58 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第二十三条（节选）　省、无锡市、宜兴市科技、工业和信息化、市场监管等部门应当推动宜兴陶瓷产业研发设计、创业孵化、中试服务、检验检测等科技服务机构和科技公共服务平台建设，
推动职责核对
-/
def check_31fb58e69907_23 : Rule := ⟨"省、无锡市、宜兴市科技、工业和信息化、市场监管等部门", .promotion, "推动", "宜兴陶瓷产业研发设计、创业孵化、中试服务、检验检测等科技服务机构和科技公共服务平台建设"⟩
theorem rule_31fb58e69907_23 (e : Evidence) :
    review check_31fb58e69907_23 e = .met ↔ fulfilled check_31fb58e69907_23 e :=
  met_iff check_31fb58e69907_23 e
example : tests check_31fb58e69907_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第二十六条（节选）　省、无锡市、宜兴市人民政府及其有关部门应当推动宜兴陶瓷产业绿色低碳转型发展，
推动职责核对
-/
def check_31fb58e69907_26 : Rule := ⟨"省、无锡市、宜兴市人民政府及其有关部门", .promotion, "推动", "宜兴陶瓷产业绿色低碳转型发展"⟩
theorem rule_31fb58e69907_26 (e : Evidence) :
    review check_31fb58e69907_26 e = .met ↔ fulfilled check_31fb58e69907_26 e :=
  met_iff check_31fb58e69907_26 e
example : tests check_31fb58e69907_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第二十四条（节选）　政府设立的公共图书馆交由第三方运营管理的，文化和旅游主管部门以及相关部门应当加强指导监督，
加强工作力度核对
-/
def check_4e288de2f90d_24 : Rule := ⟨"政府设立的公共图书馆交由第三方运营管理的，文化和旅游主管部门以及相关部门", .strengthen, "加强", "指导监督"⟩
theorem rule_4e288de2f90d_24 (e : Evidence) :
    review check_4e288de2f90d_24 e = .met ↔ fulfilled check_4e288de2f90d_24 e :=
  met_iff check_4e288de2f90d_24 e
example : tests check_4e288de2f90d_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第十九条（节选）　县（市、区）公共图书馆、博物馆、文化馆、美术馆应当加强对基层公共文化服务工作的指导，
加强工作力度核对
-/
def check_17f09cc88a5e_19 : Rule := ⟨"县（市、区）公共图书馆、博物馆、文化馆、美术馆", .strengthen, "加强", "对基层公共文化服务工作的指导"⟩
theorem rule_17f09cc88a5e_19 (e : Evidence) :
    review check_17f09cc88a5e_19 e = .met ↔ fulfilled check_17f09cc88a5e_19 e :=
  met_iff check_17f09cc88a5e_19 e
example : tests check_17f09cc88a5e_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第四十条（节选）　县（市、区）人民政府应当组织有关部门、乡镇人民政府定期排查农村公路急弯、陡坡、临崖、临水等危险路段、事故多发路段，
组织职责核对
-/
def check_d1053381eeca_40 : Rule := ⟨"县（市、区）人民政府", .coordination, "组织", "有关部门、乡镇人民政府定期排查农村公路急弯、陡坡、临崖、临水等危险路段、事故多发路段"⟩
theorem rule_d1053381eeca_40 (e : Evidence) :
    review check_d1053381eeca_40 e = .met ↔ fulfilled check_d1053381eeca_40 e :=
  met_iff check_d1053381eeca_40 e
example : tests check_d1053381eeca_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第二十三条（节选）　因项目建设需要调整农村河网水系的，有关人民政府应当组织科学论证，
组织职责核对
-/
def check_f9e081984c0b_23 : Rule := ⟨"因项目建设需要调整农村河网水系的，有关人民政府", .coordination, "组织", "科学论证"⟩
theorem rule_f9e081984c0b_23 (e : Evidence) :
    review check_f9e081984c0b_23 e = .met ↔ fulfilled check_f9e081984c0b_23 e :=
  met_iff check_f9e081984c0b_23 e
example : tests check_f9e081984c0b_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第二十八条（节选）　代表应当听取人民群众的意见和建议，
听取职责核对
-/
def check_b6c8d2f959a6_28 : Rule := ⟨"代表", .procedure, "听取", "人民群众的意见和建议"⟩
theorem rule_b6c8d2f959a6_28 (e : Evidence) :
    review check_b6c8d2f959a6_28 e = .met ↔ fulfilled check_b6c8d2f959a6_28 e :=
  met_iff check_b6c8d2f959a6_28 e
example : tests check_b6c8d2f959a6_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第二十九条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b6c8d2f959a6_29 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b6c8d2f959a6_29 (e : Evidence) :
    review check_b6c8d2f959a6_29 e = .met ↔ fulfilled check_b6c8d2f959a6_29 e :=
  met_iff check_b6c8d2f959a6_29 e
example : tests check_b6c8d2f959a6_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第四十六条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b6c8d2f959a6_46 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b6c8d2f959a6_46 (e : Evidence) :
    review check_b6c8d2f959a6_46 e = .met ↔ fulfilled check_b6c8d2f959a6_46 e :=
  met_iff check_b6c8d2f959a6_46 e
example : tests check_b6c8d2f959a6_46 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第九条（节选）　共产主义青年团、妇女联合会、残疾人联合会以及其他社会组织应当促进平等就业工作，
促进职责核对
-/
def check_8878110c6bcf_9 : Rule := ⟨"共产主义青年团、妇女联合会、残疾人联合会以及其他社会组织", .promotion, "促进", "平等就业工作"⟩
theorem rule_8878110c6bcf_9 (e : Evidence) :
    review check_8878110c6bcf_9 e = .met ↔ fulfilled check_8878110c6bcf_9 e :=
  met_iff check_8878110c6bcf_9 e
example : tests check_8878110c6bcf_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第十五条（节选）　历史文化名城、名镇和历史文化保护区所在地人民政府，应当组织文物等行政主管部门对保护范围内的地下文物埋藏情况进行普查，
组织职责核对
-/
def check_2890a8c09f0c_15 : Rule := ⟨"历史文化名城、名镇和历史文化保护区所在地人民政府，", .coordination, "组织", "文物等行政主管部门对保护范围内的地下文物埋藏情况进行普查"⟩
theorem rule_2890a8c09f0c_15 (e : Evidence) :
    review check_2890a8c09f0c_15 e = .met ↔ fulfilled check_2890a8c09f0c_15 e :=
  met_iff check_2890a8c09f0c_15 e
example : tests check_2890a8c09f0c_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第十四条（节选）　编制发展规划以及专项规划、区域规划，应当征求人民代表大会有关专门委员会、人民代表大会常务委员会有关工作机构、政治协商会议有关专门委员会、有关人民政府以及相关部门的意见。
征求职责核对
-/
def check_e55bd150b552_14 : Rule := ⟨"编制发展规划以及专项规划、区域规划，", .procedure, "征求", "人民代表大会有关专门委员会、人民代表大会常务委员会有关工作机构、政治协商会议有关专门委员会、有关人民政府以及相关部门的意见"⟩
theorem rule_e55bd150b552_14 (e : Evidence) :
    review check_e55bd150b552_14 e = .met ↔ fulfilled check_e55bd150b552_14 e :=
  met_iff check_e55bd150b552_14 e
example : tests check_e55bd150b552_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第十七条（节选）　鉴定人执业应当参加国务院司法行政部门规定的培训。
参加职责核对
-/
def check_8fa0cd95c18d_17 : Rule := ⟨"鉴定人执业", .procedure, "参加", "国务院司法行政部门规定的培训"⟩
theorem rule_8fa0cd95c18d_17 (e : Evidence) :
    review check_8fa0cd95c18d_17 e = .met ↔ fulfilled check_8fa0cd95c18d_17 e :=
  met_iff check_8fa0cd95c18d_17 e
example : tests check_8fa0cd95c18d_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第二十二条（节选）　人大常委会会议审议人事任免案时，有关机关应当派员到会听取意见，
派员职责核对
-/
def check_b945cfbd49e3_22 : Rule := ⟨"人大常委会会议审议人事任免案时，有关机关", .delegation, "派员", "到会听取意见"⟩
theorem rule_b945cfbd49e3_22 (e : Evidence) :
    review check_b945cfbd49e3_22 e = .met ↔ fulfilled check_b945cfbd49e3_22 e :=
  met_iff check_b945cfbd49e3_22 e
example : tests check_b945cfbd49e3_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第五条（节选）　各级人民代表大会常务委员会开展备案审查工作，应当听取制定机关说明情况，
听取职责核对
-/
def check_9e5d8d8cfb92_5 : Rule := ⟨"各级人民代表大会常务委员会开展备案审查工作，", .procedure, "听取", "制定机关说明情况"⟩
theorem rule_9e5d8d8cfb92_5 (e : Evidence) :
    review check_9e5d8d8cfb92_5 e = .met ↔ fulfilled check_9e5d8d8cfb92_5 e :=
  met_iff check_9e5d8d8cfb92_5 e
example : tests check_9e5d8d8cfb92_5 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第三十四条（节选）　对规范性文件进行审查研究，相关委员会、备案审查工作机构应当加强调查研究，
加强工作力度核对
-/
def check_9e5d8d8cfb92_34 : Rule := ⟨"对规范性文件进行审查研究，相关委员会、备案审查工作机构", .strengthen, "加强", "调查研究"⟩
theorem rule_9e5d8d8cfb92_34 (e : Evidence) :
    review check_9e5d8d8cfb92_34 e = .met ↔ fulfilled check_9e5d8d8cfb92_34 e :=
  met_iff check_9e5d8d8cfb92_34 e
example : tests check_9e5d8d8cfb92_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第十四条（节选）　哲学社会科学工作主管部门、教育部门、社科联以及高等学校、党校（行政学院）、社会科学院等哲学社会科学机构，应当加强哲学社会科学学术研究和学科建设工作，
加强工作力度核对
-/
def check_2d0a2d9c3018_14 : Rule := ⟨"哲学社会科学工作主管部门、教育部门、社科联以及高等学校、党校（行政学院）、社会科学院等哲学社会科学机构，", .strengthen, "加强", "哲学社会科学学术研究和学科建设工作"⟩
theorem rule_2d0a2d9c3018_14 (e : Evidence) :
    review check_2d0a2d9c3018_14 e = .met ↔ fulfilled check_2d0a2d9c3018_14 e :=
  met_iff check_2d0a2d9c3018_14 e
example : tests check_2d0a2d9c3018_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第三十八条（节选）　哲学社会科学工作主管部门、有关部门、社科联和哲学社会科学机构，应当加强哲学社会科学数字化建设，
加强工作力度核对
-/
def check_2d0a2d9c3018_38 : Rule := ⟨"哲学社会科学工作主管部门、有关部门、社科联和哲学社会科学机构，", .strengthen, "加强", "哲学社会科学数字化建设"⟩
theorem rule_2d0a2d9c3018_38 (e : Evidence) :
    review check_2d0a2d9c3018_38 e = .met ↔ fulfilled check_2d0a2d9c3018_38 e :=
  met_iff check_2d0a2d9c3018_38 e
example : tests check_2d0a2d9c3018_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第二十一条（节选）　前两款规定的委托人应当督促受托人依照有关法律、法规的规定和合同约定履行污染防治义务，
督促职责核对
-/
def check_b3896a6eb331_21 : Rule := ⟨"前两款规定的委托人", .procedure, "督促", "受托人依照有关法律、法规的规定和合同约定履行污染防治义务"⟩
theorem rule_b3896a6eb331_21 (e : Evidence) :
    review check_b3896a6eb331_21 e = .met ↔ fulfilled check_b3896a6eb331_21 e :=
  met_iff check_b3896a6eb331_21 e
example : tests check_b3896a6eb331_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第二十五条（节选）　生态环境主管部门应当会同农业农村、水利主管部门依法加强对农田灌溉用水水质的管理，
会同职责核对
-/
def check_0a2b1f5bf235_25 : Rule := ⟨"生态环境主管部门", .coordination, "会同", "农业农村、水利主管部门依法加强对农田灌溉用水水质的管理"⟩
theorem rule_0a2b1f5bf235_25 (e : Evidence) :
    review check_0a2b1f5bf235_25 e = .met ↔ fulfilled check_0a2b1f5bf235_25 e :=
  met_iff check_0a2b1f5bf235_25 e
example : tests check_0a2b1f5bf235_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第三条（节选）　城乡供水应当推进农村与城市同水源、同管网、同水质，
推进职责核对
-/
def check_447d787a3cf1_3 : Rule := ⟨"城乡供水", .promotion, "推进", "农村与城市同水源、同管网、同水质"⟩
theorem rule_447d787a3cf1_3 (e : Evidence) :
    review check_447d787a3cf1_3 e = .met ↔ fulfilled check_447d787a3cf1_3 e :=
  met_iff check_447d787a3cf1_3 e
example : tests check_447d787a3cf1_3 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第七条（节选）　在城乡供水工作中，应当加强新技术、新工艺、新设备、新材料的研究、开发、推广和应用，
加强工作力度核对
-/
def check_447d787a3cf1_7 : Rule := ⟨"在城乡供水工作中，", .strengthen, "加强", "新技术、新工艺、新设备、新材料的研究、开发、推广和应用"⟩
theorem rule_447d787a3cf1_7 (e : Evidence) :
    review check_447d787a3cf1_7 e = .met ↔ fulfilled check_447d787a3cf1_7 e :=
  met_iff check_447d787a3cf1_7 e
example : tests check_447d787a3cf1_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第五十七条（节选）　设区的市、县（市、区）城市管理主管部门应当加强对街道办事处、乡镇人民政府承接的市容环卫执法工作的业务指导。
加强工作力度核对
-/
def check_1761c1f1f33c_57 : Rule := ⟨"设区的市、县（市、区）城市管理主管部门", .strengthen, "加强", "对街道办事处、乡镇人民政府承接的市容环卫执法工作的业务指导"⟩
theorem rule_1761c1f1f33c_57 (e : Evidence) :
    review check_1761c1f1f33c_57 e = .met ↔ fulfilled check_1761c1f1f33c_57 e :=
  met_iff check_1761c1f1f33c_57 e
example : tests check_1761c1f1f33c_57 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第七条（节选）　省人民政府妇女儿童工作委员会应当会同有关部门定期发布社会性别统计报告，
会同职责核对
-/
def check_d09616cdb5f5_7 : Rule := ⟨"省人民政府妇女儿童工作委员会", .coordination, "会同有关部门", "定期发布社会性别统计报告"⟩
theorem rule_d09616cdb5f5_7 (e : Evidence) :
    review check_d09616cdb5f5_7 e = .met ↔ fulfilled check_d09616cdb5f5_7 e :=
  met_iff check_d09616cdb5f5_7 e
example : tests check_d09616cdb5f5_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第三十五条（节选）　平台企业制定平台进入退出、订单分配、订单完成时长、抽成报酬、工作时间、奖惩等涉及劳动者权益的制度规则和平台算法时，应当听取妇女组织和女性劳动者意见建议，
听取职责核对
-/
def check_d09616cdb5f5_35 : Rule := ⟨"平台企业制定平台进入退出、订单分配、订单完成时长、抽成报酬、工作时间、奖惩等涉及劳动者权益的制度规则和平台算法时，", .procedure, "听取", "妇女组织和女性劳动者意见建议"⟩
theorem rule_d09616cdb5f5_35 (e : Evidence) :
    review check_d09616cdb5f5_35 e = .met ↔ fulfilled check_d09616cdb5f5_35 e :=
  met_iff check_d09616cdb5f5_35 e
example : tests check_d09616cdb5f5_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第六十条（节选）　其他有关组织和个人应当配合行政机关的监督检查工作。
配合职责核对
-/
def check_35d9f85b351c_60 : Rule := ⟨"其他有关组织和个人", .assistance, "配合", "行政机关的监督检查工作"⟩
theorem rule_35d9f85b351c_60 (e : Evidence) :
    review check_35d9f85b351c_60 e = .met ↔ fulfilled check_35d9f85b351c_60 e :=
  met_iff check_35d9f85b351c_60 e
example : tests check_35d9f85b351c_60 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第四十一条（节选）　县级以上的地方各级人民代表大会代表应当参加本级人民代表大会常务委员会组织的履职学习培训。
参加职责核对
-/
def check_082aca1a2496_41 : Rule := ⟨"县级以上的地方各级人民代表大会代表", .procedure, "参加", "本级人民代表大会常务委员会组织的履职学习培训"⟩
theorem rule_082aca1a2496_41 (e : Evidence) :
    review check_082aca1a2496_41 e = .met ↔ fulfilled check_082aca1a2496_41 e :=
  met_iff check_082aca1a2496_41 e
example : tests check_082aca1a2496_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第四十三条（节选）　县级以上的地方各级人民代表大会常务委员会和乡级人民代表大会主席团应当督促有关机关、组织及时办理代表建议、批评和意见。
督促职责核对
-/
def check_082aca1a2496_43 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会和乡级人民代表大会主席团", .procedure, "督促", "有关机关、组织及时办理代表建议、批评和意见"⟩
theorem rule_082aca1a2496_43 (e : Evidence) :
    review check_082aca1a2496_43 e = .met ↔ fulfilled check_082aca1a2496_43 e :=
  met_iff check_082aca1a2496_43 e
example : tests check_082aca1a2496_43 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第十七条（节选）　用人单位应当支持工会开展互助补充保险等职工互助互济活动。
支持职责核对
-/
def check_7c677d2a6b44_17 : Rule := ⟨"用人单位", .assistance, "支持", "工会开展互助补充保险等职工互助互济活动"⟩
theorem rule_7c677d2a6b44_17 (e : Evidence) :
    review check_7c677d2a6b44_17 e = .met ↔ fulfilled check_7c677d2a6b44_17 e :=
  met_iff check_7c677d2a6b44_17 e
example : tests check_7c677d2a6b44_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第三十一条（节选）　上级工会应当督促用人单位依法建立工会，
督促职责核对
-/
def check_7c677d2a6b44_31 : Rule := ⟨"上级工会", .procedure, "督促", "用人单位依法建立工会"⟩
theorem rule_7c677d2a6b44_31 (e : Evidence) :
    review check_7c677d2a6b44_31 e = .met ↔ fulfilled check_7c677d2a6b44_31 e :=
  met_iff check_7c677d2a6b44_31 e
example : tests check_7c677d2a6b44_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第十八条（节选）　劳动法律监督组织实施劳动法律监督应当听取职工和用人单位的意见，
听取职责核对
-/
def check_9ceba6c05c3d_18 : Rule := ⟨"劳动法律监督组织实施劳动法律监督", .procedure, "听取", "职工和用人单位的意见"⟩
theorem rule_9ceba6c05c3d_18 (e : Evidence) :
    review check_9ceba6c05c3d_18 e = .met ↔ fulfilled check_9ceba6c05c3d_18 e :=
  met_iff check_9ceba6c05c3d_18 e
example : tests check_9ceba6c05c3d_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第十五条（节选）　市辖区、不设区的市人民代表大会专门委员会、常务委员会办事机构和其他工作机构，应当加强同人大街道工委的联系，
加强工作力度核对
-/
def check_123c48696ff8_15 : Rule := ⟨"市辖区、不设区的市人民代表大会专门委员会、常务委员会办事机构和其他工作机构，", .strengthen, "加强", "同人大街道工委的联系"⟩
theorem rule_123c48696ff8_15 (e : Evidence) :
    review check_123c48696ff8_15 e = .met ↔ fulfilled check_123c48696ff8_15 e :=
  met_iff check_123c48696ff8_15 e
example : tests check_123c48696ff8_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第四条（节选）　消费者协会、行业协会、新闻单位和其他有关组织，对生产、销售假冒伪劣商品的行为，应当加强社会监督和舆论监督，
加强工作力度核对
-/
def check_afb0a8326d07_4 : Rule := ⟨"消费者协会、行业协会、新闻单位和其他有关组织，对生产、销售假冒伪劣商品的行为，", .strengthen, "加强", "社会监督和舆论监督"⟩
theorem rule_afb0a8326d07_4 (e : Evidence) :
    review check_afb0a8326d07_4 e = .met ↔ fulfilled check_afb0a8326d07_4 e :=
  met_iff check_afb0a8326d07_4 e
example : tests check_afb0a8326d07_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第九条（节选）　收费公路收费站的设置，应当统筹规划、合理布局，
统筹职责核对
-/
def check_1fe930c4113d_9 : Rule := ⟨"收费公路收费站的设置，", .coordination, "统筹", "规划、合理布局"⟩
theorem rule_1fe930c4113d_9 (e : Evidence) :
    review check_1fe930c4113d_9 e = .met ↔ fulfilled check_1fe930c4113d_9 e :=
  met_iff check_1fe930c4113d_9 e
example : tests check_1fe930c4113d_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第十三条（节选）　科技等部门应当支持数字经济产业领域科技创新，
支持职责核对
-/
def check_fbaa91550a49_13 : Rule := ⟨"科技等部门", .assistance, "支持", "数字经济产业领域科技创新"⟩
theorem rule_fbaa91550a49_13 (e : Evidence) :
    review check_fbaa91550a49_13 e = .met ↔ fulfilled check_fbaa91550a49_13 e :=
  met_iff check_fbaa91550a49_13 e
example : tests check_fbaa91550a49_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第十七条（节选）　县级以上地方人民政府编制国土空间规划时应当统筹考虑数字基础设施的空间布局安排。
统筹职责核对
-/
def check_fbaa91550a49_17 : Rule := ⟨"县级以上地方人民政府编制国土空间规划时", .coordination, "统筹", "考虑数字基础设施的空间布局安排"⟩
theorem rule_fbaa91550a49_17 (e : Evidence) :
    review check_fbaa91550a49_17 e = .met ↔ fulfilled check_fbaa91550a49_17 e :=
  met_iff check_fbaa91550a49_17 e
example : tests check_fbaa91550a49_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第十八条（节选）　数据主管部门应当会同有关部门推动建立数据合作机制，
会同职责核对
-/
def check_6b8312be9606_18 : Rule := ⟨"数据主管部门", .coordination, "会同有关部门", "推动建立数据合作机制"⟩
theorem rule_6b8312be9606_18 (e : Evidence) :
    review check_6b8312be9606_18 e = .met ↔ fulfilled check_6b8312be9606_18 e :=
  met_iff check_6b8312be9606_18 e
example : tests check_6b8312be9606_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第四十二条（节选）　交通运输主管部门应当协助生态环境主管部门督促客运经营者、货运经营者配备达到规定排放标准的营运机动车，
协助职责核对
-/
def check_8efdf5b0b9d4_42 : Rule := ⟨"交通运输主管部门", .assistance, "协助", "生态环境主管部门督促客运经营者、货运经营者配备达到规定排放标准的营运机动车"⟩
theorem rule_8efdf5b0b9d4_42 (e : Evidence) :
    review check_8efdf5b0b9d4_42 e = .met ↔ fulfilled check_8efdf5b0b9d4_42 e :=
  met_iff check_8efdf5b0b9d4_42 e
example : tests check_8efdf5b0b9d4_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第十五条（节选）　县级以上地方人民政府及其相关部门以及新闻媒体、学校等单位，应当组织开展核安全和核事故应急知识公益宣传教育，
组织开展职责核对
-/
def check_933d4736365f_15 : Rule := ⟨"县级以上地方人民政府及其相关部门以及新闻媒体、学校等单位，", .combined, "组织开展", "核安全和核事故应急知识公益宣传教育"⟩
theorem rule_933d4736365f_15 (e : Evidence) :
    review check_933d4736365f_15 e = .met ↔ fulfilled check_933d4736365f_15 e :=
  met_iff check_933d4736365f_15 e
example : tests check_933d4736365f_15 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第二十条（节选）　应急计划区内的基层组织、企业事业单位和个人，应当配合做好核事故应急准备工作。
配合职责核对
-/
def check_933d4736365f_20 : Rule := ⟨"应急计划区内的基层组织、企业事业单位和个人，", .assistance, "配合", "做好核事故应急准备工作"⟩
theorem rule_933d4736365f_20 (e : Evidence) :
    review check_933d4736365f_20 e = .met ↔ fulfilled check_933d4736365f_20 e :=
  met_iff check_933d4736365f_20 e
example : tests check_933d4736365f_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第十四条（节选）　水上搜救中心应当组织开展应对不同险情的水上搜寻救助训练和演习。
组织开展职责核对
-/
def check_87c1b1e47fd8_14 : Rule := ⟨"水上搜救中心", .combined, "组织开展", "应对不同险情的水上搜寻救助训练和演习"⟩
theorem rule_87c1b1e47fd8_14 (e : Evidence) :
    review check_87c1b1e47fd8_14 e = .met ↔ fulfilled check_87c1b1e47fd8_14 e :=
  met_iff check_87c1b1e47fd8_14 e
example : tests check_87c1b1e47fd8_14 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第四十五条（节选）　港口、码头、装卸站和船舶修造厂所在地县级以上地方人民政府应当统筹规划、建设船舶污染物、废弃物的接收、转运、处理处置设施，
统筹职责核对
-/
def check_68c7c935e7ba_45 : Rule := ⟨"港口、码头、装卸站和船舶修造厂所在地县级以上地方人民政府", .coordination, "统筹", "规划、建设船舶污染物、废弃物的接收、转运、处理处置设施"⟩
theorem rule_68c7c935e7ba_45 (e : Evidence) :
    review check_68c7c935e7ba_45 e = .met ↔ fulfilled check_68c7c935e7ba_45 e :=
  met_iff check_68c7c935e7ba_45 e
example : tests check_68c7c935e7ba_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第六十三条（节选）　地方各级人民政府应当统筹规划农业灌溉取水水源，
统筹职责核对
-/
def check_68c7c935e7ba_63 : Rule := ⟨"地方各级人民政府", .coordination, "统筹", "规划农业灌溉取水水源"⟩
theorem rule_68c7c935e7ba_63 (e : Evidence) :
    review check_68c7c935e7ba_63 e = .met ↔ fulfilled check_68c7c935e7ba_63 e :=
  met_iff check_68c7c935e7ba_63 e
example : tests check_68c7c935e7ba_63 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第七十二条（节选）　县级以上地方人民政府应当组织制定预警方案，
组织职责核对
-/
def check_68c7c935e7ba_72 : Rule := ⟨"县级以上地方人民政府", .coordination, "组织", "制定预警方案"⟩
theorem rule_68c7c935e7ba_72 (e : Evidence) :
    review check_68c7c935e7ba_72 e = .met ↔ fulfilled check_68c7c935e7ba_72 e :=
  met_iff check_68c7c935e7ba_72 e
example : tests check_68c7c935e7ba_72 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第九条（节选）　开发利用水资源，应当统筹安排地表水和地下水，
统筹职责核对
-/
def check_2ec49ccdef84_9 : Rule := ⟨"开发利用水资源，", .coordination, "统筹", "安排地表水和地下水"⟩
theorem rule_2ec49ccdef84_9 (e : Evidence) :
    review check_2ec49ccdef84_9 e = .met ↔ fulfilled check_2ec49ccdef84_9 e :=
  met_iff check_2ec49ccdef84_9 e
example : tests check_2ec49ccdef84_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第二十三条（节选）　航道保护范围涉及重要渔业水域的，还应当会同同级农业农村部门划定。
会同职责核对
-/
def check_cea0c0e1bcaa_23 : Rule := ⟨"航道保护范围涉及重要渔业水域的，还", .coordination, "会同", "同级农业农村部门划定"⟩
theorem rule_cea0c0e1bcaa_23 (e : Evidence) :
    review check_cea0c0e1bcaa_23 e = .met ↔ fulfilled check_cea0c0e1bcaa_23 e :=
  met_iff check_cea0c0e1bcaa_23 e
example : tests check_cea0c0e1bcaa_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第二十二条（节选）　洪泽湖水资源配置与调度应当统筹本地水源与引江水源，
统筹职责核对
-/
def check_5e510dac9013_22 : Rule := ⟨"洪泽湖水资源配置与调度", .coordination, "统筹", "本地水源与引江水源"⟩
theorem rule_5e510dac9013_22 (e : Evidence) :
    review check_5e510dac9013_22 e = .met ↔ fulfilled check_5e510dac9013_22 e :=
  met_iff check_5e510dac9013_22 e
example : tests check_5e510dac9013_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第十三条（节选）　沿海地区应当加强海洋资源保护利用，
加强工作力度核对
-/
def check_0a7fe08d0cdf_13 : Rule := ⟨"沿海地区", .strengthen, "加强", "海洋资源保护利用"⟩
theorem rule_0a7fe08d0cdf_13 (e : Evidence) :
    review check_0a7fe08d0cdf_13 e = .met ↔ fulfilled check_0a7fe08d0cdf_13 e :=
  met_iff check_0a7fe08d0cdf_13 e
example : tests check_0a7fe08d0cdf_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第五十一条（节选）　县级以上地方人民政府应当支持消费者权益保护委员会依法开展工作，
支持职责核对
-/
def check_5105daa0642a_51 : Rule := ⟨"县级以上地方人民政府", .assistance, "支持", "消费者权益保护委员会依法开展工作"⟩
theorem rule_5105daa0642a_51 (e : Evidence) :
    review check_5105daa0642a_51 e = .met ↔ fulfilled check_5105daa0642a_51 e :=
  met_iff check_5105daa0642a_51 e
example : tests check_5105daa0642a_51 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第四十八条（节选）　古建筑、近代现代代表性建筑以及其他保护建筑的管理单位，应当加强用火用电用气的消防安全管理，
加强工作力度核对
-/
def check_01a9c73ee46d_48 : Rule := ⟨"古建筑、近代现代代表性建筑以及其他保护建筑的管理单位，", .strengthen, "加强", "用火用电用气的消防安全管理"⟩
theorem rule_01a9c73ee46d_48 (e : Evidence) :
    review check_01a9c73ee46d_48 e = .met ↔ fulfilled check_01a9c73ee46d_48 e :=
  met_iff check_01a9c73ee46d_48 e
example : tests check_01a9c73ee46d_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第五十七条（节选）　教育、人力资源社会保障等部门应当组织指导学校及其他教育机构开展消防教育工作，
组织职责核对
-/
def check_01a9c73ee46d_57 : Rule := ⟨"教育、人力资源社会保障等部门", .coordination, "组织", "指导学校及其他教育机构开展消防教育工作"⟩
theorem rule_01a9c73ee46d_57 (e : Evidence) :
    review check_01a9c73ee46d_57 e = .met ↔ fulfilled check_01a9c73ee46d_57 e :=
  met_iff check_01a9c73ee46d_57 e
example : tests check_01a9c73ee46d_57 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第五十九条（节选）　国家综合性消防救援队、政府专职消防救援队应当加强能力建设，
加强工作力度核对
-/
def check_01a9c73ee46d_59 : Rule := ⟨"国家综合性消防救援队、政府专职消防救援队", .strengthen, "加强", "能力建设"⟩
theorem rule_01a9c73ee46d_59 (e : Evidence) :
    review check_01a9c73ee46d_59 e = .met ↔ fulfilled check_01a9c73ee46d_59 e :=
  met_iff check_01a9c73ee46d_59 e
example : tests check_01a9c73ee46d_59 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第五十一条（节选）　爱卫办应当加强对创建达标单位的监督管理，
加强工作力度核对
-/
def check_2229c3ad0e74_51 : Rule := ⟨"爱卫办", .strengthen, "加强", "对创建达标单位的监督管理"⟩
theorem rule_2229c3ad0e74_51 (e : Evidence) :
    review check_2229c3ad0e74_51 e = .met ↔ fulfilled check_2229c3ad0e74_51 e :=
  met_iff check_2229c3ad0e74_51 e
example : tests check_2229c3ad0e74_51 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第十八条（节选）　经专有部分占建筑物总面积百分之二十以上且占总人数百分之二十以上的业主提议，业主委员会应当组织召开业主大会临时会议。
组织职责核对
-/
def check_4ba1afce5484_18 : Rule := ⟨"经专有部分占建筑物总面积百分之二十以上且占总人数百分之二十以上的业主提议，业主委员会", .coordination, "组织", "召开业主大会临时会议"⟩
theorem rule_4ba1afce5484_18 (e : Evidence) :
    review check_4ba1afce5484_18 e = .met ↔ fulfilled check_4ba1afce5484_18 e :=
  met_iff check_4ba1afce5484_18 e
example : tests check_4ba1afce5484_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第五十八条（节选）　物业所在地的县（市、区）物业管理行政主管部门、街道办事处（乡镇人民政府）应当加强对物业服务企业交接工作的监管。
加强工作力度核对
-/
def check_4ba1afce5484_58 : Rule := ⟨"物业所在地的县（市、区）物业管理行政主管部门、街道办事处（乡镇人民政府）", .strengthen, "加强", "对物业服务企业交接工作的监管"⟩
theorem rule_4ba1afce5484_58 (e : Evidence) :
    review check_4ba1afce5484_58 e = .met ↔ fulfilled check_4ba1afce5484_58 e :=
  met_iff check_4ba1afce5484_58 e
example : tests check_4ba1afce5484_58 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第十三条（节选）　有关部门应当加强协作配合，
加强工作力度核对
-/
def check_b926d136596c_13 : Rule := ⟨"有关部门", .strengthen, "加强", "协作配合"⟩
theorem rule_b926d136596c_13 (e : Evidence) :
    review check_b926d136596c_13 e = .met ↔ fulfilled check_b926d136596c_13 e :=
  met_iff check_b926d136596c_13 e
example : tests check_b926d136596c_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第六条（节选）　地方各级人民政府及其有关部门和广播、电视、报刊等新闻媒体应当加强生态公益林保护和相关法律、法规的宣传。
加强工作力度核对
-/
def check_d0f5e6a79d4f_6 : Rule := ⟨"地方各级人民政府及其有关部门和广播、电视、报刊等新闻媒体", .strengthen, "加强", "生态公益林保护和相关法律、法规的宣传"⟩
theorem rule_d0f5e6a79d4f_6 (e : Evidence) :
    review check_d0f5e6a79d4f_6 e = .met ↔ fulfilled check_d0f5e6a79d4f_6 e :=
  met_iff check_d0f5e6a79d4f_6 e
example : tests check_d0f5e6a79d4f_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第十九条（节选）　省级以上重点基础设施建设项目确需占用国家级、省级生态公益林林地的，省林业行政主管部门依法审核占用林地申请时，应当组织专家进行可行性论证。
组织职责核对
-/
def check_d0f5e6a79d4f_19 : Rule := ⟨"省级以上重点基础设施建设项目确需占用国家级、省级生态公益林林地的，省林业行政主管部门依法审核占用林地申请时，", .coordination, "组织", "专家进行可行性论证"⟩
theorem rule_d0f5e6a79d4f_19 (e : Evidence) :
    review check_d0f5e6a79d4f_19 e = .met ↔ fulfilled check_d0f5e6a79d4f_19 e :=
  met_iff check_d0f5e6a79d4f_19 e
example : tests check_d0f5e6a79d4f_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第十八条（节选）　被督察地方、单位应当配合督察工作，
配合职责核对
-/
def check_494db03361b4_18 : Rule := ⟨"被督察地方、单位", .assistance, "配合", "督察工作"⟩
theorem rule_494db03361b4_18 (e : Evidence) :
    review check_494db03361b4_18 e = .met ↔ fulfilled check_494db03361b4_18 e :=
  met_iff check_494db03361b4_18 e
example : tests check_494db03361b4_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第五十七条（节选）　交通运输、住房城乡建设、邮政等部门应当推动公共交通、港口码头、环卫、邮政、物流等行业机动车船和非道路移动机械新能源、清洁低碳能源替代工作。
推动职责核对
-/
def check_494db03361b4_57 : Rule := ⟨"交通运输、住房城乡建设、邮政等部门", .promotion, "推动", "公共交通、港口码头、环卫、邮政、物流等行业机动车船和非道路移动机械新能源、清洁低碳能源替代工作"⟩
theorem rule_494db03361b4_57 (e : Evidence) :
    review check_494db03361b4_57 e = .met ↔ fulfilled check_494db03361b4_57 e :=
  met_iff check_494db03361b4_57 e
example : tests check_494db03361b4_57 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第十条（节选）　编制电力规划应当统筹兼顾可再生能源开发、项目建设、电网配套等因素，
统筹职责核对
-/
def check_f19cabe5c762_10 : Rule := ⟨"编制电力规划", .coordination, "统筹", "兼顾可再生能源开发、项目建设、电网配套等因素"⟩
theorem rule_f19cabe5c762_10 (e : Evidence) :
    review check_f19cabe5c762_10 e = .met ↔ fulfilled check_f19cabe5c762_10 e :=
  met_iff check_f19cabe5c762_10 e
example : tests check_f19cabe5c762_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第十一条（节选）　电力规划应当推进居民生活、工业农业生产、交通运输等领域电能替代，
推进职责核对
-/
def check_f19cabe5c762_11 : Rule := ⟨"电力规划", .promotion, "推进", "居民生活、工业农业生产、交通运输等领域电能替代"⟩
theorem rule_f19cabe5c762_11 (e : Evidence) :
    review check_f19cabe5c762_11 e = .met ↔ fulfilled check_f19cabe5c762_11 e :=
  met_iff check_f19cabe5c762_11 e
example : tests check_f19cabe5c762_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第十二条（节选）　电力规划应当引导智能电网和泛在电力物联网发展，
引导职责核对
-/
def check_f19cabe5c762_12 : Rule := ⟨"电力规划", .promotion, "引导", "智能电网和泛在电力物联网发展"⟩
theorem rule_f19cabe5c762_12 (e : Evidence) :
    review check_f19cabe5c762_12 e = .met ↔ fulfilled check_f19cabe5c762_12 e :=
  met_iff check_f19cabe5c762_12 e
example : tests check_f19cabe5c762_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第三十五条（节选）　编制地方公共信用信息补充目录，应当征求各地区、各有关部门和相关市场主体、行业协会商会、专家学者和社会公众等方面的意见。
征求职责核对
-/
def check_1e7b9c7ee0a1_35 : Rule := ⟨"编制地方公共信用信息补充目录，", .procedure, "征求", "各地区、各有关部门和相关市场主体、行业协会商会、专家学者和社会公众等方面的意见"⟩
theorem rule_1e7b9c7ee0a1_35 (e : Evidence) :
    review check_1e7b9c7ee0a1_35 e = .met ↔ fulfilled check_1e7b9c7ee0a1_35 e :=
  met_iff check_1e7b9c7ee0a1_35 e
example : tests check_1e7b9c7ee0a1_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第四十五条（节选）　编制地方失信惩戒措施补充清单，应当征求各地区、各有关部门和相关市场主体、行业协会商会、专家学者和社会公众等方面的意见。
征求职责核对
-/
def check_1e7b9c7ee0a1_45 : Rule := ⟨"编制地方失信惩戒措施补充清单，", .procedure, "征求", "各地区、各有关部门和相关市场主体、行业协会商会、专家学者和社会公众等方面的意见"⟩
theorem rule_1e7b9c7ee0a1_45 (e : Evidence) :
    review check_1e7b9c7ee0a1_45 e = .met ↔ fulfilled check_1e7b9c7ee0a1_45 e :=
  met_iff check_1e7b9c7ee0a1_45 e
example : tests check_1e7b9c7ee0a1_45 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第三十五条（节选）　各级、各类科学技术社会团体和科技馆、科学宫等公益性科普事业单位，应当加强组织建设，
加强工作力度核对
-/
def check_612dcd9a0340_35 : Rule := ⟨"各级、各类科学技术社会团体和科技馆、科学宫等公益性科普事业单位，", .strengthen, "加强", "组织建设"⟩
theorem rule_612dcd9a0340_35 (e : Evidence) :
    review check_612dcd9a0340_35 e = .met ↔ fulfilled check_612dcd9a0340_35 e :=
  met_iff check_612dcd9a0340_35 e
example : tests check_612dcd9a0340_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第十七条（节选）　利用财政性资金设立的科学技术研究开发机构和高等学校，应当促进科技成果转化，
促进职责核对
-/
def check_1ee820d50066_17 : Rule := ⟨"利用财政性资金设立的科学技术研究开发机构和高等学校，", .promotion, "促进", "科技成果转化"⟩
theorem rule_1ee820d50066_17 (e : Evidence) :
    review check_1ee820d50066_17 e = .met ↔ fulfilled check_1ee820d50066_17 e :=
  met_iff check_1ee820d50066_17 e
example : tests check_1ee820d50066_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第二十条（节选）　县级以上地方红十字会应当协同教育、卫生健康等部门和共青团组织，
协同职责核对
-/
def check_b65dfe32da79_20 : Rule := ⟨"县级以上地方红十字会", .coordination, "协同", "教育、卫生健康等部门和共青团组织"⟩
theorem rule_b65dfe32da79_20 (e : Evidence) :
    review check_b65dfe32da79_20 e = .met ↔ fulfilled check_b65dfe32da79_20 e :=
  met_iff check_b65dfe32da79_20 e
example : tests check_b65dfe32da79_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第十八条（节选）　县（市、区）人民政府以及乡镇人民政府、街道办事处应当加强本区域内不可移动红色物质资源建设控制地带的秩序管理，
加强工作力度核对
-/
def check_0b778cd6cc46_18 : Rule := ⟨"县（市、区）人民政府以及乡镇人民政府、街道办事处", .strengthen, "加强", "本区域内不可移动红色物质资源建设控制地带的秩序管理"⟩
theorem rule_0b778cd6cc46_18 (e : Evidence) :
    review check_0b778cd6cc46_18 e = .met ↔ fulfilled check_0b778cd6cc46_18 e :=
  met_iff check_0b778cd6cc46_18 e
example : tests check_0b778cd6cc46_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第二十五条（节选）　红色资源保护责任人应当配合有关部门和单位开展的监督检查、维修。
配合职责核对
-/
def check_0b778cd6cc46_25 : Rule := ⟨"红色资源保护责任人", .assistance, "配合", "有关部门和单位开展的监督检查、维修"⟩
theorem rule_0b778cd6cc46_25 (e : Evidence) :
    review check_0b778cd6cc46_25 e = .met ↔ fulfilled check_0b778cd6cc46_25 e :=
  met_iff check_0b778cd6cc46_25 e
example : tests check_0b778cd6cc46_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第三十条（节选）　宣传、党史、档案、教育、地方志等部门和单位以及党校（行政学院）、干部学院等干部教育培训机构，应当加强对红色资源的研究，
加强工作力度核对
-/
def check_0b778cd6cc46_30 : Rule := ⟨"宣传、党史、档案、教育、地方志等部门和单位以及党校（行政学院）、干部学院等干部教育培训机构，", .strengthen, "加强", "对红色资源的研究"⟩
theorem rule_0b778cd6cc46_30 (e : Evidence) :
    review check_0b778cd6cc46_30 e = .met ↔ fulfilled check_0b778cd6cc46_30 e :=
  met_iff check_0b778cd6cc46_30 e
example : tests check_0b778cd6cc46_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第三十八条（节选）　广播、电视、报刊、网络等媒介应当加强红色资源保护利用宣传报道和公益传播，
加强工作力度核对
-/
def check_0b778cd6cc46_38 : Rule := ⟨"广播、电视、报刊、网络等媒介", .strengthen, "加强", "红色资源保护利用宣传报道和公益传播"⟩
theorem rule_0b778cd6cc46_38 (e : Evidence) :
    review check_0b778cd6cc46_38 e = .met ↔ fulfilled check_0b778cd6cc46_38 e :=
  met_iff check_0b778cd6cc46_38 e
example : tests check_0b778cd6cc46_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第三十三条（节选）　县（市、区）、乡镇人民政府、街道办事处应当加强社区居家养老服务设施和网点建设，
加强工作力度核对
-/
def check_a0eebf2a4b94_33 : Rule := ⟨"县（市、区）、乡镇人民政府、街道办事处", .strengthen, "加强", "社区居家养老服务设施和网点建设"⟩
theorem rule_a0eebf2a4b94_33 (e : Evidence) :
    review check_a0eebf2a4b94_33 e = .met ↔ fulfilled check_a0eebf2a4b94_33 e :=
  met_iff check_a0eebf2a4b94_33 e
example : tests check_a0eebf2a4b94_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第四十条（节选）　有关行政部门、行业主管部门应当推进学校和企业诚信体系建设，
推进职责核对
-/
def check_0b90049f13c7_40 : Rule := ⟨"有关行政部门、行业主管部门", .promotion, "推进", "学校和企业诚信体系建设"⟩
theorem rule_0b90049f13c7_40 (e : Evidence) :
    review check_0b90049f13c7_40 e = .met ↔ fulfilled check_0b90049f13c7_40 e :=
  met_iff check_0b90049f13c7_40 e
example : tests check_0b90049f13c7_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第十四条（节选）　有关部门应当加强预算执行管理，
加强工作力度核对
-/
def check_4f7a9ca15ba2_14 : Rule := ⟨"有关部门", .strengthen, "加强", "预算执行管理"⟩
theorem rule_4f7a9ca15ba2_14 (e : Evidence) :
    review check_4f7a9ca15ba2_14 e = .met ↔ fulfilled check_4f7a9ca15ba2_14 e :=
  met_iff check_4f7a9ca15ba2_14 e
example : tests check_4f7a9ca15ba2_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第三十九条（节选）　财政部门与有关部门之间，财会监督与其他监督之间应当加强监督结果共享；
加强工作力度核对
-/
def check_4f7a9ca15ba2_39 : Rule := ⟨"财政部门与有关部门之间，财会监督与其他监督之间", .strengthen, "加强", "监督结果共享"⟩
theorem rule_4f7a9ca15ba2_39 (e : Evidence) :
    review check_4f7a9ca15ba2_39 e = .met ↔ fulfilled check_4f7a9ca15ba2_39 e :=
  met_iff check_4f7a9ca15ba2_39 e
example : tests check_4f7a9ca15ba2_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第七条（节选）　经营者对使用的计量器具应当加强维护和管理，
加强工作力度核对
-/
def check_cd12087beec2_7 : Rule := ⟨"经营者对使用的计量器具", .strengthen, "加强", "维护和管理"⟩
theorem rule_cd12087beec2_7 (e : Evidence) :
    review check_cd12087beec2_7 e = .met ↔ fulfilled check_cd12087beec2_7 e :=
  met_iff check_cd12087beec2_7 e
example : tests check_cd12087beec2_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第十条（节选）　农贸市场的主办者应当加强对农贸市场内使用的计量器具的管理，
加强工作力度核对
-/
def check_cd12087beec2_10 : Rule := ⟨"农贸市场的主办者", .strengthen, "加强", "对农贸市场内使用的计量器具的管理"⟩
theorem rule_cd12087beec2_10 (e : Evidence) :
    review check_cd12087beec2_10 e = .met ↔ fulfilled check_cd12087beec2_10 e :=
  met_iff check_cd12087beec2_10 e
example : tests check_cd12087beec2_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第十九条（节选）　地震重点监视防御区的县级以上地方人民政府应当组织有关部门加强防震减灾工作，
组织职责核对
-/
def check_63d1cbdae674_19 : Rule := ⟨"地震重点监视防御区的县级以上地方人民政府", .coordination, "组织", "有关部门加强防震减灾工作"⟩
theorem rule_63d1cbdae674_19 (e : Evidence) :
    review check_63d1cbdae674_19 e = .met ↔ fulfilled check_63d1cbdae674_19 e :=
  met_iff check_63d1cbdae674_19 e
example : tests check_63d1cbdae674_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
