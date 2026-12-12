import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第二条（节选）　义务教育是强制性、免费性、普及性的公益性事业，各级人民政府必须依法保障所有适龄儿童、少年平等接受义务教育。
行动合法性核对
-/
def check_ff0a24b463c4_2 : Rule := ⟨"义务教育是强制性、免费性、普及性的公益性事业，各级人民政府", .lawful, "依法", "保障所有适龄儿童、少年平等接受义务教育"⟩
theorem rule_ff0a24b463c4_2 (e : Evidence) :
    review check_ff0a24b463c4_2 e = .met ↔ fulfilled check_ff0a24b463c4_2 e :=
  met_iff check_ff0a24b463c4_2 e
example : tests check_ff0a24b463c4_2 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第二十九条（节选）　县级人民政府及其教育行政部门应当妥善安排学校拆迁后学生的就学。
办理程度核对
-/
def check_ff0a24b463c4_29 : Rule := ⟨"县级人民政府及其教育行政部门", .quality, "妥善", "安排学校拆迁后学生的就学"⟩
theorem rule_ff0a24b463c4_29 (e : Evidence) :
    review check_ff0a24b463c4_29 e = .met ↔ fulfilled check_ff0a24b463c4_29 e :=
  met_iff check_ff0a24b463c4_29 e
example : tests check_ff0a24b463c4_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第二十条（节选）　有关专门委员会、常务委员会工作机构以及有关方面应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_52bf21deac90_20 : Rule := ⟨"有关专门委员会、常务委员会工作机构以及有关方面", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_52bf21deac90_20 (e : Evidence) :
    review check_52bf21deac90_20 e = .met ↔ fulfilled check_52bf21deac90_20 e :=
  met_iff check_52bf21deac90_20 e
example : tests check_52bf21deac90_20 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第三十四条（节选）　在经营者自主定价领域，政府定价机构应当依法制定相应的监督管理办法，
行动合法性核对
-/
def check_6de1381e0511_34 : Rule := ⟨"在经营者自主定价领域，政府定价机构", .lawful, "依法", "制定相应的监督管理办法"⟩
theorem rule_6de1381e0511_34 (e : Evidence) :
    review check_6de1381e0511_34 e = .met ↔ fulfilled check_6de1381e0511_34 e :=
  met_iff check_6de1381e0511_34 e
example : tests check_6de1381e0511_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第五条（节选）　企业应当依法支持职工组建和健全工会组织，
行动合法性核对
-/
def check_a5e0560f81e7_5 : Rule := ⟨"企业", .lawful, "依法", "支持职工组建和健全工会组织"⟩
theorem rule_a5e0560f81e7_5 (e : Evidence) :
    review check_a5e0560f81e7_5 e = .met ↔ fulfilled check_a5e0560f81e7_5 e :=
  met_iff check_a5e0560f81e7_5 e
example : tests check_a5e0560f81e7_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第十五条（节选）　邮政、电信、广播电视、铁路、公路、民航、供电、供水、供气等公用企业事业单位，应当严格执行国家和省物价部门批准的价格标准、价格政策，
办理程度核对
-/
def check_26ab622a738a_15 : Rule := ⟨"邮政、电信、广播电视、铁路、公路、民航、供电、供水、供气等公用企业事业单位，", .quality, "严格", "执行国家和省物价部门批准的价格标准、价格政策"⟩
theorem rule_26ab622a738a_15 (e : Evidence) :
    review check_26ab622a738a_15 e = .met ↔ fulfilled check_26ab622a738a_15 e :=
  met_iff check_26ab622a738a_15 e
example : tests check_26ab622a738a_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第三十二条（节选）　县级以上人民政府应当积极推进政务服务事项纳入政务服务中心集中办理，
办理程度核对
-/
def check_fccf89162cd6_32 : Rule := ⟨"县级以上人民政府", .quality, "积极", "推进政务服务事项纳入政务服务中心集中办理"⟩
theorem rule_fccf89162cd6_32 (e : Evidence) :
    review check_fccf89162cd6_32 e = .met ↔ fulfilled check_fccf89162cd6_32 e :=
  met_iff check_fccf89162cd6_32 e
example : tests check_fccf89162cd6_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第五十一条（节选）　各级人民法院应当严格执行立案登记制，
办理程度核对
-/
def check_fccf89162cd6_51 : Rule := ⟨"各级人民法院", .quality, "严格", "执行立案登记制"⟩
theorem rule_fccf89162cd6_51 (e : Evidence) :
    review check_fccf89162cd6_51 e = .met ↔ fulfilled check_fccf89162cd6_51 e :=
  met_iff check_fccf89162cd6_51 e
example : tests check_fccf89162cd6_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第二十九条（节选）　国家机关和有关社会公共服务单位应当充分利用公共基础数据库，
办理程度核对
-/
def check_fc111b2819ed_29 : Rule := ⟨"国家机关和有关社会公共服务单位", .quality, "充分", "利用公共基础数据库"⟩
theorem rule_fc111b2819ed_29 (e : Evidence) :
    review check_fc111b2819ed_29 e = .met ↔ fulfilled check_fc111b2819ed_29 e :=
  met_iff check_fc111b2819ed_29 e
example : tests check_fc111b2819ed_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第二十八条（节选）　有关单位应当妥善处理涉及改革的信访事项，
办理程度核对
-/
def check_48e33b1633c8_28 : Rule := ⟨"有关单位", .quality, "妥善", "处理涉及改革的信访事项"⟩
theorem rule_48e33b1633c8_28 (e : Evidence) :
    review check_48e33b1633c8_28 e = .met ↔ fulfilled check_48e33b1633c8_28 e :=
  met_iff check_48e33b1633c8_28 e
example : tests check_48e33b1633c8_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第三十三条（节选）　公共图书馆应当积极创造条件采选适合残疾人需要的文献信息，
办理程度核对
-/
def check_50741d75a530_33 : Rule := ⟨"公共图书馆", .quality, "积极", "创造条件采选适合残疾人需要的文献信息"⟩
theorem rule_50741d75a530_33 (e : Evidence) :
    review check_50741d75a530_33 e = .met ↔ fulfilled check_50741d75a530_33 e :=
  met_iff check_50741d75a530_33 e
example : tests check_50741d75a530_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第十七条（节选）　招标人应当依法确定中标人。
行动合法性核对
-/
def check_f89ec83c9176_17 : Rule := ⟨"招标人", .lawful, "依法", "确定中标人"⟩
theorem rule_f89ec83c9176_17 (e : Evidence) :
    review check_f89ec83c9176_17 e = .met ↔ fulfilled check_f89ec83c9176_17 e :=
  met_iff check_f89ec83c9176_17 e
example : tests check_f89ec83c9176_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第三十条（节选）　从事社区养老服务的企业事业单位和社会组织，应当依法办理登记，
行动合法性核对
-/
def check_1fe3565e0c3c_30 : Rule := ⟨"从事社区养老服务的企业事业单位和社会组织，", .lawful, "依法", "办理登记"⟩
theorem rule_1fe3565e0c3c_30 (e : Evidence) :
    review check_1fe3565e0c3c_30 e = .met ↔ fulfilled check_1fe3565e0c3c_30 e :=
  met_iff check_1fe3565e0c3c_30 e
example : tests check_1fe3565e0c3c_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第二十二条（节选）　审计组应当按照审计方案开展审计，
行动与明示依据核对
-/
def check_2db6416b9e89_22 : Rule := ⟨"审计组", .reference, "按照审计方案", "开展审计"⟩
theorem rule_2db6416b9e89_22 (e : Evidence) :
    review check_2db6416b9e89_22 e = .met ↔ fulfilled check_2db6416b9e89_22 e :=
  met_iff check_2db6416b9e89_22 e
example : tests check_2db6416b9e89_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第十条（节选）　农村公路建设应当充分利用现有道路进行改建和扩建。
办理程度核对
-/
def check_d1ff492bedb4_10 : Rule := ⟨"农村公路建设", .quality, "充分", "利用现有道路进行改建和扩建"⟩
theorem rule_d1ff492bedb4_10 (e : Evidence) :
    review check_d1ff492bedb4_10 e = .met ↔ fulfilled check_d1ff492bedb4_10 e :=
  met_iff check_d1ff492bedb4_10 e
example : tests check_d1ff492bedb4_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第三十二条（节选）　农村公路建设、养护和管理资金应当严格管理、专款专用，
办理程度核对
-/
def check_d1ff492bedb4_32 : Rule := ⟨"农村公路建设、养护和管理资金", .quality, "严格", "管理、专款专用"⟩
theorem rule_d1ff492bedb4_32 (e : Evidence) :
    review check_d1ff492bedb4_32 e = .met ↔ fulfilled check_d1ff492bedb4_32 e :=
  met_iff check_d1ff492bedb4_32 e
example : tests check_d1ff492bedb4_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第四十一条（节选）　承包方、流转受让方应当依法保护和合理利用土地，
行动合法性核对
-/
def check_5f82e110aae9_41 : Rule := ⟨"承包方、流转受让方", .lawful, "依法", "保护和合理利用土地"⟩
theorem rule_5f82e110aae9_41 (e : Evidence) :
    review check_5f82e110aae9_41 e = .met ↔ fulfilled check_5f82e110aae9_41 e :=
  met_iff check_5f82e110aae9_41 e
example : tests check_5f82e110aae9_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第四十三条（节选）　土地整理等涉农资金应当优先安排规模经营项目。
行动优先性核对
-/
def check_5f82e110aae9_43 : Rule := ⟨"土地整理等涉农资金", .priority, "优先", "安排规模经营项目"⟩
theorem rule_5f82e110aae9_43 (e : Evidence) :
    review check_5f82e110aae9_43 e = .met ↔ fulfilled check_5f82e110aae9_43 e :=
  met_iff check_5f82e110aae9_43 e
example : tests check_5f82e110aae9_43 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第五条（节选）　国家机关、企业事业单位、社会团体和村（居）民委员会，应当依法保护华侨合法权益，
行动合法性核对
-/
def check_e4b29cf23f13_5 : Rule := ⟨"国家机关、企业事业单位、社会团体和村（居）民委员会，", .lawful, "依法", "保护华侨合法权益"⟩
theorem rule_e4b29cf23f13_5 (e : Evidence) :
    review check_e4b29cf23f13_5 e = .met ↔ fulfilled check_e4b29cf23f13_5 e :=
  met_iff check_e4b29cf23f13_5 e
example : tests check_e4b29cf23f13_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第五十条（节选）　人大常委会任命的国家机关工作人员，应当严格遵守宪法、法律、法规，
办理程度核对
-/
def check_6d0701d9bc1f_50 : Rule := ⟨"人大常委会任命的国家机关工作人员，", .quality, "严格", "遵守宪法、法律、法规"⟩
theorem rule_6d0701d9bc1f_50 (e : Evidence) :
    review check_6d0701d9bc1f_50 e = .met ↔ fulfilled check_6d0701d9bc1f_50 e :=
  met_iff check_6d0701d9bc1f_50 e
example : tests check_6d0701d9bc1f_50 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第十二条（节选）　新建居民住宅应当按照水表出户、一户一表、计量到户的要求进行设计和建设。
行动与明示依据核对
-/
def check_8d89cff50cae_12 : Rule := ⟨"新建居民住宅", .reference, "按照水表出户、一户一表、计量到户的要求", "进行设计和建设"⟩
theorem rule_8d89cff50cae_12 (e : Evidence) :
    review check_8d89cff50cae_12 e = .met ↔ fulfilled check_8d89cff50cae_12 e :=
  met_iff check_8d89cff50cae_12 e
example : tests check_8d89cff50cae_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第五条（节选）　县级以上人民政府有关部门以及其他有关组织，应当按照各自职责做好对农民专业合作社的指导、扶持、服务工作。
行动与明示依据核对
-/
def check_a62a4bae143c_5 : Rule := ⟨"县级以上人民政府有关部门以及其他有关组织，", .reference, "按照各自职责", "做好对农民专业合作社的指导、扶持、服务工作"⟩
theorem rule_a62a4bae143c_5 (e : Evidence) :
    review check_a62a4bae143c_5 e = .met ↔ fulfilled check_a62a4bae143c_5 e :=
  met_iff check_a62a4bae143c_5 e
example : tests check_a62a4bae143c_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第十二条（节选）　农民专业合作社兴办加工企业所需的非农建设用地，自然资源部门应当优先安排用地计划，
行动优先性核对
-/
def check_a62a4bae143c_12 : Rule := ⟨"农民专业合作社兴办加工企业所需的非农建设用地，自然资源部门", .priority, "优先", "安排用地计划"⟩
theorem rule_a62a4bae143c_12 (e : Evidence) :
    review check_a62a4bae143c_12 e = .met ↔ fulfilled check_a62a4bae143c_12 e :=
  met_iff check_a62a4bae143c_12 e
example : tests check_a62a4bae143c_12 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第五十一条（节选）　新闻出版、广播影视和网络传媒等单位，平时应当按照国防动员的需要做好宣传教育和相关工作，
行动与明示依据核对
-/
def check_34a2ba448c9c_51 : Rule := ⟨"新闻出版、广播影视和网络传媒等单位，平时", .reference, "按照国防动员的需要", "做好宣传教育和相关工作"⟩
theorem rule_34a2ba448c9c_51 (e : Evidence) :
    review check_34a2ba448c9c_51 e = .met ↔ fulfilled check_34a2ba448c9c_51 e :=
  met_iff check_34a2ba448c9c_51 e
example : tests check_34a2ba448c9c_51 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，应当依法保障妇女权益。
行动合法性核对
-/
def check_404c86af48be_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，", .lawful, "依法", "保障妇女权益"⟩
theorem rule_404c86af48be_2 (e : Evidence) :
    review check_404c86af48be_2 e = .met ↔ fulfilled check_404c86af48be_2 e :=
  met_iff check_404c86af48be_2 e
example : tests check_404c86af48be_2 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第二十八条（节选）　各级人民政府和有关部门在应对突发事件和开展社会救助时，应当优先保障孕期、产期、哺乳期妇女和婴幼儿的合法权益，
行动优先性核对
-/
def check_404c86af48be_28 : Rule := ⟨"各级人民政府和有关部门在应对突发事件和开展社会救助时，", .priority, "优先", "保障孕期、产期、哺乳期妇女和婴幼儿的合法权益"⟩
theorem rule_404c86af48be_28 (e : Evidence) :
    review check_404c86af48be_28 e = .met ↔ fulfilled check_404c86af48be_28 e :=
  met_iff check_404c86af48be_28 e
example : tests check_404c86af48be_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第二十九条（节选）　村务监督委员会应当积极配合和参与审计工作。
办理程度核对
-/
def check_d83a689ed2cf_29 : Rule := ⟨"村务监督委员会", .quality, "积极", "配合和参与审计工作"⟩
theorem rule_d83a689ed2cf_29 (e : Evidence) :
    review check_d83a689ed2cf_29 e = .met ↔ fulfilled check_d83a689ed2cf_29 e :=
  met_iff check_d83a689ed2cf_29 e
example : tests check_d83a689ed2cf_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第十二条（节选）　残疾人应当依法参加社会保险。
行动合法性核对
-/
def check_b335d74bc9ca_12 : Rule := ⟨"残疾人", .lawful, "依法", "参加社会保险"⟩
theorem rule_b335d74bc9ca_12 (e : Evidence) :
    review check_b335d74bc9ca_12 e = .met ↔ fulfilled check_b335d74bc9ca_12 e :=
  met_iff check_b335d74bc9ca_12 e
example : tests check_b335d74bc9ca_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第二条（节选）　上级国家机关(指湖北省和辖有自治县的市的国家机关，下同)及其所属部门，应当认真实施《中华人民共和国民族区域自治法》，
办理程度核对
-/
def check_b8a9cbb76102_2 : Rule := ⟨"上级国家机关(指湖北省和辖有自治县的市的国家机关，下同)及其所属部门，", .quality, "认真", "实施《中华人民共和国民族区域自治法》"⟩
theorem rule_b8a9cbb76102_2 (e : Evidence) :
    review check_b8a9cbb76102_2 e = .met ↔ fulfilled check_b8a9cbb76102_2 e :=
  met_iff check_b8a9cbb76102_2 e
example : tests check_b8a9cbb76102_2 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第八条（节选）　对民族自治地方实施的退耕还林、天然林保护等工程，应当按规定落实工程建设资金、补帖经费和退耕还林补助。
行动与明示依据核对
-/
def check_b8a9cbb76102_8 : Rule := ⟨"对民族自治地方实施的退耕还林、天然林保护等工程，", .reference, "按规定", "落实工程建设资金、补帖经费和退耕还林补助"⟩
theorem rule_b8a9cbb76102_8 (e : Evidence) :
    review check_b8a9cbb76102_8 e = .met ↔ fulfilled check_b8a9cbb76102_8 e :=
  met_iff check_b8a9cbb76102_8 e
example : tests check_b8a9cbb76102_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第十六条（节选）　对民族自治地方的公路、铁路及民航建设耕地占用税和企业所得税，凡符合国家对西部开发实行税收优惠照顾条件的，应当按规定予以减免。
行动与明示依据核对
-/
def check_b8a9cbb76102_16 : Rule := ⟨"对民族自治地方的公路、铁路及民航建设耕地占用税和企业所得税，凡符合国家对西部开发实行税收优惠照顾条件的，", .reference, "按规定", "予以减免"⟩
theorem rule_b8a9cbb76102_16 (e : Evidence) :
    review check_b8a9cbb76102_16 e = .met ↔ fulfilled check_b8a9cbb76102_16 e :=
  met_iff check_b8a9cbb76102_16 e
example : tests check_b8a9cbb76102_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第二十七条（节选）　烟草专卖行政主管部门和其他有关部门应当依法将失信信息纳入国家企业信用信息公示系统、省社会信用信息服务平台，
行动合法性核对
-/
def check_2ebef7767791_27 : Rule := ⟨"烟草专卖行政主管部门和其他有关部门", .lawful, "依法", "将失信信息纳入国家企业信用信息公示系统、省社会信用信息服务平台"⟩
theorem rule_2ebef7767791_27 (e : Evidence) :
    review check_2ebef7767791_27 e = .met ↔ fulfilled check_2ebef7767791_27 e :=
  met_iff check_2ebef7767791_27 e
example : tests check_2ebef7767791_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第四条（节选）　乡（镇）人民政府必须依法加强对集体、私营矿山企业和个体采矿安全工作的管理，
行动合法性核对
-/
def check_1b9e4bea41df_4 : Rule := ⟨"乡（镇）人民政府", .lawful, "依法", "加强对集体、私营矿山企业和个体采矿安全工作的管理"⟩
theorem rule_1b9e4bea41df_4 (e : Evidence) :
    review check_1b9e4bea41df_4 e = .met ↔ fulfilled check_1b9e4bea41df_4 e :=
  met_iff check_1b9e4bea41df_4 e
example : tests check_1b9e4bea41df_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第十一条（节选）　各级人民政府及其教育、劳动和社会保障行政部门及其他有关部门，应当依法保护职业学校和职业培训机构的办学自主权，
行动合法性核对
-/
def check_f1126cabf11c_11 : Rule := ⟨"各级人民政府及其教育、劳动和社会保障行政部门及其他有关部门，", .lawful, "依法", "保护职业学校和职业培训机构的办学自主权"⟩
theorem rule_f1126cabf11c_11 (e : Evidence) :
    review check_f1126cabf11c_11 e = .met ↔ fulfilled check_f1126cabf11c_11 e :=
  met_iff check_f1126cabf11c_11 e
example : tests check_f1126cabf11c_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第二十六条（节选）　实行质量创优的工程项目，发包承包双方应当严格履行合同中有关质量创优奖励的约定。
办理程度核对
-/
def check_6f4ef5f0be3e_26 : Rule := ⟨"实行质量创优的工程项目，发包承包双方", .quality, "严格", "履行合同中有关质量创优奖励的约定"⟩
theorem rule_6f4ef5f0be3e_26 (e : Evidence) :
    review check_6f4ef5f0be3e_26 e = .met ↔ fulfilled check_6f4ef5f0be3e_26 e :=
  met_iff check_6f4ef5f0be3e_26 e
example : tests check_6f4ef5f0be3e_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第二十九条（节选）　志愿服务经费的筹集、使用和管理情况，应当依法接受有关部门和社会的监督。
行动合法性核对
-/
def check_2ea001829bc1_29 : Rule := ⟨"志愿服务经费的筹集、使用和管理情况，", .lawful, "依法", "接受有关部门和社会的监督"⟩
theorem rule_2ea001829bc1_29 (e : Evidence) :
    review check_2ea001829bc1_29 e = .met ↔ fulfilled check_2ea001829bc1_29 e :=
  met_iff check_2ea001829bc1_29 e
example : tests check_2ea001829bc1_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第二条（节选）　抗旱工作应当优先满足城乡居民生活用水，
行动优先性核对
-/
def check_1adf542f1ca6_2 : Rule := ⟨"抗旱工作", .priority, "优先", "满足城乡居民生活用水"⟩
theorem rule_1adf542f1ca6_2 (e : Evidence) :
    review check_1adf542f1ca6_2 e = .met ↔ fulfilled check_1adf542f1ca6_2 e :=
  met_iff check_1adf542f1ca6_2 e
example : tests check_1adf542f1ca6_2 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第三条（节选）　发展旅游业应当有效保护旅游资源，
办理程度核对
-/
def check_f1ee77ccddae_3 : Rule := ⟨"发展旅游业", .quality, "有效", "保护旅游资源"⟩
theorem rule_f1ee77ccddae_3 (e : Evidence) :
    review check_f1ee77ccddae_3 e = .met ↔ fulfilled check_f1ee77ccddae_3 e :=
  met_iff check_f1ee77ccddae_3 e
example : tests check_f1ee77ccddae_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第十三条（节选）　使用无线电频率应当依法缴纳无线电频率占用费。
行动合法性核对
-/
def check_f4f7a9a06d81_13 : Rule := ⟨"使用无线电频率", .lawful, "依法", "缴纳无线电频率占用费"⟩
theorem rule_f4f7a9a06d81_13 (e : Evidence) :
    review check_f4f7a9a06d81_13 e = .met ↔ fulfilled check_f4f7a9a06d81_13 e :=
  met_iff check_f4f7a9a06d81_13 e
example : tests check_f4f7a9a06d81_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第十一条（节选）　各级人民政府和有关主管部门，应当严格执行国家扶持林业发展的优惠政策，
办理程度核对
-/
def check_f689939c800a_11 : Rule := ⟨"各级人民政府和有关主管部门，", .quality, "严格", "执行国家扶持林业发展的优惠政策"⟩
theorem rule_f689939c800a_11 (e : Evidence) :
    review check_f689939c800a_11 e = .met ↔ fulfilled check_f689939c800a_11 e :=
  met_iff check_f689939c800a_11 e
example : tests check_f689939c800a_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第十二条（节选）　各级人民政府应当依法建立健全护林组织和护林联防组织；
行动合法性核对
-/
def check_f689939c800a_12 : Rule := ⟨"各级人民政府", .lawful, "依法", "建立健全护林组织和护林联防组织"⟩
theorem rule_f689939c800a_12 (e : Evidence) :
    review check_f689939c800a_12 e = .met ↔ fulfilled check_f689939c800a_12 e :=
  met_iff check_f689939c800a_12 e
example : tests check_f689939c800a_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第二十一条（节选）　乡镇人民政府、街道办事处依法应当主动公开的政府信息，
办理程度核对
-/
def check_068a878dedaa_21 : Rule := ⟨"乡镇人民政府、街道办事处依法", .quality, "主动", "公开的政府信息"⟩
theorem rule_068a878dedaa_21 (e : Evidence) :
    review check_068a878dedaa_21 e = .met ↔ fulfilled check_068a878dedaa_21 e :=
  met_iff check_068a878dedaa_21 e
example : tests check_068a878dedaa_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第十九条（节选）　森林资源依法流转后，流转双方向不动产登记机构提出林权登记申请，不动产登记机构应当按照规定办理登记。
行动与明示依据核对
-/
def check_e2a8a2e390c8_19 : Rule := ⟨"森林资源依法流转后，流转双方向不动产登记机构提出林权登记申请，不动产登记机构", .reference, "按照规定", "办理登记"⟩
theorem rule_e2a8a2e390c8_19 (e : Evidence) :
    review check_e2a8a2e390c8_19 e = .met ↔ fulfilled check_e2a8a2e390c8_19 e :=
  met_iff check_e2a8a2e390c8_19 e
example : tests check_e2a8a2e390c8_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第六条（节选）　符合建立民兵、预备役组织条件的单位应当依法建立民兵组织、预备役部队，
行动合法性核对
-/
def check_0a42eeb04ecb_6 : Rule := ⟨"符合建立民兵、预备役组织条件的单位", .lawful, "依法", "建立民兵组织、预备役部队"⟩
theorem rule_0a42eeb04ecb_6 (e : Evidence) :
    review check_0a42eeb04ecb_6 e = .met ↔ fulfilled check_0a42eeb04ecb_6 e :=
  met_iff check_0a42eeb04ecb_6 e
example : tests check_0a42eeb04ecb_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第二十三条（节选）　与气候条件相关的城乡规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源利用项目应当依法进行气候可行性论证，
行动合法性核对
-/
def check_abc73e5515db_23 : Rule := ⟨"与气候条件相关的城乡规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源利用项目", .lawful, "依法", "进行气候可行性论证"⟩
theorem rule_abc73e5515db_23 (e : Evidence) :
    review check_abc73e5515db_23 e = .met ↔ fulfilled check_abc73e5515db_23 e :=
  met_iff check_abc73e5515db_23 e
example : tests check_abc73e5515db_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第三十四条（节选）　生态环境、自然资源、水行政等主管部门应当依法加强监督管理和指导。
行动合法性核对
-/
def check_11584eabb1f8_34 : Rule := ⟨"生态环境、自然资源、水行政等主管部门", .lawful, "依法", "加强监督管理和指导"⟩
theorem rule_11584eabb1f8_34 (e : Evidence) :
    review check_11584eabb1f8_34 e = .met ↔ fulfilled check_11584eabb1f8_34 e :=
  met_iff check_11584eabb1f8_34 e
example : tests check_11584eabb1f8_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第六条（节选）　有接受教育能力的公民，应当积极参加法制宣传教育活动，
办理程度核对
-/
def check_aee6523730c0_6 : Rule := ⟨"有接受教育能力的公民，", .quality, "积极", "参加法制宣传教育活动"⟩
theorem rule_aee6523730c0_6 (e : Evidence) :
    review check_aee6523730c0_6 e = .met ↔ fulfilled check_aee6523730c0_6 e :=
  met_iff check_aee6523730c0_6 e
example : tests check_aee6523730c0_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第十六条（节选）　农村村民、城镇居民应当依法参与基层民主自治和其他社会事务管理活动，
行动合法性核对
-/
def check_aee6523730c0_16 : Rule := ⟨"农村村民、城镇居民", .lawful, "依法", "参与基层民主自治和其他社会事务管理活动"⟩
theorem rule_aee6523730c0_16 (e : Evidence) :
    review check_aee6523730c0_16 e = .met ↔ fulfilled check_aee6523730c0_16 e :=
  met_iff check_aee6523730c0_16 e
example : tests check_aee6523730c0_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第十三条（节选）　编制清江流域水生态环境保护规划应当严格遵守生态保护红线、环境质量底线、资源利用上线和生态环境准入清单，
办理程度核对
-/
def check_c29499afb362_13 : Rule := ⟨"编制清江流域水生态环境保护规划", .quality, "严格", "遵守生态保护红线、环境质量底线、资源利用上线和生态环境准入清单"⟩
theorem rule_c29499afb362_13 (e : Evidence) :
    review check_c29499afb362_13 e = .met ↔ fulfilled check_c29499afb362_13 e :=
  met_iff check_c29499afb362_13 e
example : tests check_c29499afb362_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第五十五条（节选）　在湖泊保护范围内从事生产、经营活动的单位和个人，应当严格遵守湖泊保护法律、法规的规定和湖泊保护规划的规定，
办理程度核对
-/
def check_a6386d3bf255_55 : Rule := ⟨"在湖泊保护范围内从事生产、经营活动的单位和个人，", .quality, "严格", "遵守湖泊保护法律、法规的规定和湖泊保护规划的规定"⟩
theorem rule_a6386d3bf255_55 (e : Evidence) :
    review check_a6386d3bf255_55 e = .met ↔ fulfilled check_a6386d3bf255_55 e :=
  met_iff check_a6386d3bf255_55 e
example : tests check_a6386d3bf255_55 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第二十三条（节选）　电力设施所有人、管理人应当切实履行社会责任和义务，
办理程度核对
-/
def check_1bdfdbe77caf_23 : Rule := ⟨"电力设施所有人、管理人", .quality, "切实", "履行社会责任和义务"⟩
theorem rule_1bdfdbe77caf_23 (e : Evidence) :
    review check_1bdfdbe77caf_23 e = .met ↔ fulfilled check_1bdfdbe77caf_23 e :=
  met_iff check_1bdfdbe77caf_23 e
example : tests check_1bdfdbe77caf_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第三十四条（节选）　电力设施与其他公共设施、民用设施，在建设、改造和维护中出现相互妨碍事项时，应当妥善予以协调，
办理程度核对
-/
def check_1bdfdbe77caf_34 : Rule := ⟨"电力设施与其他公共设施、民用设施，在建设、改造和维护中出现相互妨碍事项时，", .quality, "妥善", "予以协调"⟩
theorem rule_1bdfdbe77caf_34 (e : Evidence) :
    review check_1bdfdbe77caf_34 e = .met ↔ fulfilled check_1bdfdbe77caf_34 e :=
  met_iff check_1bdfdbe77caf_34 e
example : tests check_1bdfdbe77caf_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第四十一条（节选）　举办展览会、博览会、交易会等展会活动的，展会主办方、承办方应当依法做好知识产权保护，
行动合法性核对
-/
def check_770b46c47394_41 : Rule := ⟨"举办展览会、博览会、交易会等展会活动的，展会主办方、承办方", .lawful, "依法", "做好知识产权保护"⟩
theorem rule_770b46c47394_41 (e : Evidence) :
    review check_770b46c47394_41 e = .met ↔ fulfilled check_770b46c47394_41 e :=
  met_iff check_770b46c47394_41 e
example : tests check_770b46c47394_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第五十三条（节选）　县级以上人民政府及有关部门在科技立项、成果产业化、创新基金使用等方面，应当优先支持具有自主知识产权的项目，
行动优先性核对
-/
def check_770b46c47394_53 : Rule := ⟨"县级以上人民政府及有关部门在科技立项、成果产业化、创新基金使用等方面，", .priority, "优先", "支持具有自主知识产权的项目"⟩
theorem rule_770b46c47394_53 (e : Evidence) :
    review check_770b46c47394_53 e = .met ↔ fulfilled check_770b46c47394_53 e :=
  met_iff check_770b46c47394_53 e
example : tests check_770b46c47394_53 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第二十条（节选）　在石家河遗址建设控制地带内新建建筑物、构筑物，应当依法履行相应的报批程序，
行动合法性核对
-/
def check_a11a0060db5d_20 : Rule := ⟨"在石家河遗址建设控制地带内新建建筑物、构筑物，", .lawful, "依法", "履行相应的报批程序"⟩
theorem rule_a11a0060db5d_20 (e : Evidence) :
    review check_a11a0060db5d_20 e = .met ↔ fulfilled check_a11a0060db5d_20 e :=
  met_iff check_a11a0060db5d_20 e
example : tests check_a11a0060db5d_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第二条（节选）　科普事业是公益事业，提高公众科学技术素养是全社会的共同任务，社会各界都应当积极支持、广泛参与各类科普活动。
办理程度核对
-/
def check_b4ddbfb06af1_2 : Rule := ⟨"科普事业是公益事业，提高公众科学技术素养是全社会的共同任务，社会各界都", .quality, "积极", "支持、广泛参与各类科普活动"⟩
theorem rule_b4ddbfb06af1_2 (e : Evidence) :
    review check_b4ddbfb06af1_2 e = .met ↔ fulfilled check_b4ddbfb06af1_2 e :=
  met_iff check_b4ddbfb06af1_2 e
example : tests check_b4ddbfb06af1_2 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第十六条（节选）　科技馆、博物馆、图书馆、文化馆、青少年宫和其他科普基地，应当充分发挥科普教育功能，
办理程度核对
-/
def check_b4ddbfb06af1_16 : Rule := ⟨"科技馆、博物馆、图书馆、文化馆、青少年宫和其他科普基地，", .quality, "充分", "发挥科普教育功能"⟩
theorem rule_b4ddbfb06af1_16 (e : Evidence) :
    review check_b4ddbfb06af1_16 e = .met ↔ fulfilled check_b4ddbfb06af1_16 e :=
  met_iff check_b4ddbfb06af1_16 e
example : tests check_b4ddbfb06af1_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第十五条（节选）　设计单位应当根据绿色建筑等级要求进行项目设计，
行动与明示依据核对
-/
def check_eae75f59858a_15 : Rule := ⟨"设计单位", .reference, "根据绿色建筑等级要求", "进行项目设计"⟩
theorem rule_eae75f59858a_15 (e : Evidence) :
    review check_eae75f59858a_15 e = .met ↔ fulfilled check_eae75f59858a_15 e :=
  met_iff check_eae75f59858a_15 e
example : tests check_eae75f59858a_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第十九条（节选）　国家、省明令报废的汽车和淘汰的机电设备，必须按照规定回收和拆解，
行动与明示依据核对
-/
def check_1e422418cc69_19 : Rule := ⟨"国家、省明令报废的汽车和淘汰的机电设备，", .reference, "按照规定", "回收和拆解"⟩
theorem rule_1e422418cc69_19 (e : Evidence) :
    review check_1e422418cc69_19 e = .met ↔ fulfilled check_1e422418cc69_19 e :=
  met_iff check_1e422418cc69_19 e
example : tests check_1e422418cc69_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第八条（节选）　邮政企业应当按照城乡规划、邮政普遍服务标准设置邮政营业场所、邮政报刊亭、邮筒（箱）等邮政设施。
行动与明示依据核对
-/
def check_2c9507505cfe_8 : Rule := ⟨"邮政企业", .reference, "按照城乡规划、邮政普遍服务标准", "设置邮政营业场所、邮政报刊亭、邮筒（箱）等邮政设施"⟩
theorem rule_2c9507505cfe_8 (e : Evidence) :
    review check_2c9507505cfe_8 e = .met ↔ fulfilled check_2c9507505cfe_8 e :=
  met_iff check_2c9507505cfe_8 e
example : tests check_2c9507505cfe_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第二十七条（节选）　铁路与道路交叉的无人看守道口应当按照国家标准设置警示标志；
行动与明示依据核对
-/
def check_de1fa597a792_27 : Rule := ⟨"铁路与道路交叉的无人看守道口", .reference, "按照国家标准", "设置警示标志"⟩
theorem rule_de1fa597a792_27 (e : Evidence) :
    review check_de1fa597a792_27 e = .met ↔ fulfilled check_de1fa597a792_27 e :=
  met_iff check_de1fa597a792_27 e
example : tests check_de1fa597a792_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第二十六条（节选）　船舶水污染物处置单位应当按照规定对船舶水污染物进行资源化、无害化处理。
行动与明示依据核对
-/
def check_5dcb054b2bcb_26 : Rule := ⟨"船舶水污染物处置单位", .reference, "按照规定", "对船舶水污染物进行资源化、无害化处理"⟩
theorem rule_5dcb054b2bcb_26 (e : Evidence) :
    review check_5dcb054b2bcb_26 e = .met ↔ fulfilled check_5dcb054b2bcb_26 e :=
  met_iff check_5dcb054b2bcb_26 e
example : tests check_5dcb054b2bcb_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第二十七条（节选）　船舶以及船舶水污染物接收、转运、处置单位应当按照规定使用监督管理信息系统，
行动与明示依据核对
-/
def check_5dcb054b2bcb_27 : Rule := ⟨"船舶以及船舶水污染物接收、转运、处置单位", .reference, "按照规定", "使用监督管理信息系统"⟩
theorem rule_5dcb054b2bcb_27 (e : Evidence) :
    review check_5dcb054b2bcb_27 e = .met ↔ fulfilled check_5dcb054b2bcb_27 e :=
  met_iff check_5dcb054b2bcb_27 e
example : tests check_5dcb054b2bcb_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第八条（节选）　地方各级总工会、产业工会应当依法指导、监督基层工会开展集体协商和签订、履行集体合同。
行动合法性核对
-/
def check_a22c73038ed0_8 : Rule := ⟨"地方各级总工会、产业工会", .lawful, "依法", "指导、监督基层工会开展集体协商和签订、履行集体合同"⟩
theorem rule_a22c73038ed0_8 (e : Evidence) :
    review check_a22c73038ed0_8 e = .met ↔ fulfilled check_a22c73038ed0_8 e :=
  met_iff check_a22c73038ed0_8 e
example : tests check_a22c73038ed0_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第九条（节选）　电力企业和用户应当根据平等自愿、协商一致的原则签订供用电合同，
行动与明示依据核对
-/
def check_a86c08691218_9 : Rule := ⟨"电力企业和用户", .reference, "根据平等自愿、协商一致的原则", "签订供用电合同"⟩
theorem rule_a86c08691218_9 (e : Evidence) :
    review check_a86c08691218_9 e = .met ↔ fulfilled check_a86c08691218_9 e :=
  met_iff check_a86c08691218_9 e
example : tests check_a86c08691218_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第二十三条（节选）　在风景名胜区从事建设活动的，应当依法开展生态环境影响评价和地质灾害危险性评估，
行动合法性核对
-/
def check_bb41621a16cb_23 : Rule := ⟨"在风景名胜区从事建设活动的，", .lawful, "依法", "开展生态环境影响评价和地质灾害危险性评估"⟩
theorem rule_bb41621a16cb_23 (e : Evidence) :
    review check_bb41621a16cb_23 e = .met ↔ fulfilled check_bb41621a16cb_23 e :=
  met_iff check_bb41621a16cb_23 e
example : tests check_bb41621a16cb_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第三十一条（节选）　风景名胜区管理机构应当依法对经营规模、经营质量、价格水平等进行监督管理。
行动合法性核对
-/
def check_bb41621a16cb_31 : Rule := ⟨"风景名胜区管理机构", .lawful, "依法", "对经营规模、经营质量、价格水平等进行监督管理"⟩
theorem rule_bb41621a16cb_31 (e : Evidence) :
    review check_bb41621a16cb_31 e = .met ↔ fulfilled check_bb41621a16cb_31 e :=
  met_iff check_bb41621a16cb_31 e
example : tests check_bb41621a16cb_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
