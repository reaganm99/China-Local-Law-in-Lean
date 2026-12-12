import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第十条（节选）　县（市、区）人民政府及其相关部门应当鼓励、支持种植业、养殖业、捕捞业依托共富工坊向加工制造业延伸，
鼓励支持职责核对
-/
def check_b7a5371a28f7_10 : Rule := ⟨"县（市、区）人民政府及其相关部门", .combined, "鼓励、支持", "种植业、养殖业、捕捞业依托共富工坊向加工制造业延伸"⟩
theorem rule_b7a5371a28f7_10 (e : Evidence) :
    review check_b7a5371a28f7_10 e = .met ↔ fulfilled check_b7a5371a28f7_10 e :=
  met_iff check_b7a5371a28f7_10 e
example : tests check_b7a5371a28f7_10 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第十一条（节选）　县（市、区）人民政府及其相关部门应当鼓励、支持生产经营状况良好、信誉度高的企业与共富工坊建立结对合作机制，
鼓励支持职责核对
-/
def check_b7a5371a28f7_11 : Rule := ⟨"县（市、区）人民政府及其相关部门", .combined, "鼓励、支持", "生产经营状况良好、信誉度高的企业与共富工坊建立结对合作机制"⟩
theorem rule_b7a5371a28f7_11 (e : Evidence) :
    review check_b7a5371a28f7_11 e = .met ↔ fulfilled check_b7a5371a28f7_11 e :=
  met_iff check_b7a5371a28f7_11 e
example : tests check_b7a5371a28f7_11 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第十条（节选）　报刊、广播电视、网络平台等媒体应当加强养犬管理法律法规、行为规范以及狂犬病防治的宣传，
加强工作力度核对
-/
def check_de02767fde9a_10 : Rule := ⟨"报刊、广播电视、网络平台等媒体", .strengthen, "加强", "养犬管理法律法规、行为规范以及狂犬病防治的宣传"⟩
theorem rule_de02767fde9a_10 (e : Evidence) :
    review check_de02767fde9a_10 e = .met ↔ fulfilled check_de02767fde9a_10 e :=
  met_iff check_de02767fde9a_10 e
example : tests check_de02767fde9a_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第十二条（节选）　养犬人应当加强养犬知识学习，
加强工作力度核对
-/
def check_de02767fde9a_12 : Rule := ⟨"养犬人", .strengthen, "加强", "养犬知识学习"⟩
theorem rule_de02767fde9a_12 (e : Evidence) :
    review check_de02767fde9a_12 e = .met ↔ fulfilled check_de02767fde9a_12 e :=
  met_iff check_de02767fde9a_12 e
example : tests check_de02767fde9a_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第十二条（节选）　专门委员会和常务委员会工作机构进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_53d701852949_12 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_53d701852949_12 (e : Evidence) :
    review check_53d701852949_12 e = .met ↔ fulfilled check_53d701852949_12 e :=
  met_iff check_53d701852949_12 e
example : tests check_53d701852949_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_53d701852949_14 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_53d701852949_14 (e : Evidence) :
    review check_53d701852949_14 e = .met ↔ fulfilled check_53d701852949_14 e :=
  met_iff check_53d701852949_14 e
example : tests check_53d701852949_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第三十二条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_53d701852949_32 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_53d701852949_32 (e : Evidence) :
    review check_53d701852949_32 e = .met ↔ fulfilled check_53d701852949_32 e :=
  met_iff check_53d701852949_32 e
example : tests check_53d701852949_32 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第三十三条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的市人民代表大会代表列席会议；
邀请职责核对
-/
def check_53d701852949_33 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_53d701852949_33 (e : Evidence) :
    review check_53d701852949_33 e = .met ↔ fulfilled check_53d701852949_33 e :=
  met_iff check_53d701852949_33 e
example : tests check_53d701852949_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当统筹安排生活垃圾收集、运输、处置设施，
统筹职责核对
-/
def check_4a0e015fb313_37 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "安排生活垃圾收集、运输、处置设施"⟩
theorem rule_4a0e015fb313_37 (e : Evidence) :
    review check_4a0e015fb313_37 e = .met ↔ fulfilled check_4a0e015fb313_37 e :=
  met_iff check_4a0e015fb313_37 e
example : tests check_4a0e015fb313_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第七条（节选）　市、县（市、区）人民政府应当支持金融机构、地方金融组织开发小微企业普惠金融产品，
支持职责核对
-/
def check_bc11b548a2a2_7 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "金融机构、地方金融组织开发小微企业普惠金融产品"⟩
theorem rule_bc11b548a2a2_7 (e : Evidence) :
    review check_bc11b548a2a2_7 e = .met ↔ fulfilled check_bc11b548a2a2_7 e :=
  met_iff check_bc11b548a2a2_7 e
example : tests check_bc11b548a2a2_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当支持小微企业普惠金融学术研究和教育培训机构建设。
支持职责核对
-/
def check_bc11b548a2a2_36 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "小微企业普惠金融学术研究和教育培训机构建设"⟩
theorem rule_bc11b548a2a2_36 (e : Evidence) :
    review check_bc11b548a2a2_36 e = .met ↔ fulfilled check_bc11b548a2a2_36 e :=
  met_iff check_bc11b548a2a2_36 e
example : tests check_bc11b548a2a2_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第十六条（节选）　各级人民政府、有关单位、新闻媒体应当加大宣传力度，
加强工作力度核对
-/
def check_027ae7662446_16 : Rule := ⟨"各级人民政府、有关单位、新闻媒体", .strengthen, "加大", "宣传力度"⟩
theorem rule_027ae7662446_16 (e : Evidence) :
    review check_027ae7662446_16 e = .met ↔ fulfilled check_027ae7662446_16 e :=
  met_iff check_027ae7662446_16 e
example : tests check_027ae7662446_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文节选
第十二条（节选）　市、县（市、区）人民政府应当统筹安排母婴设施建设管理补助资金，
统筹职责核对
-/
def check_f51160a49b48_12 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "安排母婴设施建设管理补助资金"⟩
theorem rule_f51160a49b48_12 (e : Evidence) :
    review check_f51160a49b48_12 e = .met ↔ fulfilled check_f51160a49b48_12 e :=
  met_iff check_f51160a49b48_12 e
example : tests check_f51160a49b48_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第二十二条（节选）　市、相关县（市、区）人民政府应当统筹推进浙东唐诗之路文化设施完善、研究创作、传播交流，
统筹推进职责核对
-/
def check_ac19a48ff19b_22 : Rule := ⟨"市、相关县（市、区）人民政府", .combined, "统筹推进", "浙东唐诗之路文化设施完善、研究创作、传播交流"⟩
theorem rule_ac19a48ff19b_22 (e : Evidence) :
    review check_ac19a48ff19b_22 e = .met ↔ fulfilled check_ac19a48ff19b_22 e :=
  met_iff check_ac19a48ff19b_22 e
example : tests check_ac19a48ff19b_22 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第二十五条（节选）　历史文化名城应当加强对浙东唐诗之路文化相关的空间尺度、历史形态的保护和管理，
加强工作力度核对
-/
def check_ac19a48ff19b_25 : Rule := ⟨"历史文化名城", .strengthen, "加强", "对浙东唐诗之路文化相关的空间尺度、历史形态的保护和管理"⟩
theorem rule_ac19a48ff19b_25 (e : Evidence) :
    review check_ac19a48ff19b_25 e = .met ↔ fulfilled check_ac19a48ff19b_25 e :=
  met_iff check_ac19a48ff19b_25 e
example : tests check_ac19a48ff19b_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第七条（节选）　职业院校应当加强产业人才需求调研，
加强工作力度核对
-/
def check_1893699d781c_7 : Rule := ⟨"职业院校", .strengthen, "加强", "产业人才需求调研"⟩
theorem rule_1893699d781c_7 (e : Evidence) :
    review check_1893699d781c_7 e = .met ↔ fulfilled check_1893699d781c_7 e :=
  met_iff check_1893699d781c_7 e
example : tests check_1893699d781c_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第十九条（节选）　市、县（市、区）人民政府有关部门和职业院校应当推进学历教育学习成果和职业技能等级学分转换互认，
推进职责核对
-/
def check_1893699d781c_19 : Rule := ⟨"市、县（市、区）人民政府有关部门和职业院校", .promotion, "推进", "学历教育学习成果和职业技能等级学分转换互认"⟩
theorem rule_1893699d781c_19 (e : Evidence) :
    review check_1893699d781c_19 e = .met ↔ fulfilled check_1893699d781c_19 e :=
  met_iff check_1893699d781c_19 e
example : tests check_1893699d781c_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
