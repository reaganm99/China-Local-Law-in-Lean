import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第四条（节选）　促进乡村振兴应当充分尊重农牧民意愿，
办理程度核对
-/
def check_6de1e1ec983d_4 : Rule := ⟨"促进乡村振兴", .quality, "充分", "尊重农牧民意愿"⟩
theorem rule_6de1e1ec983d_4 (e : Evidence) :
    review check_6de1e1ec983d_4 e = .met ↔ fulfilled check_6de1e1ec983d_4 e :=
  met_iff check_6de1e1ec983d_4 e
example : tests check_6de1e1ec983d_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第八条（节选）　自治区人民代表大会常务委员会开展执法检查，法律、法规实施主管机关应当积极配合执法检查工作；
办理程度核对
-/
def check_f30a440b444a_8 : Rule := ⟨"自治区人民代表大会常务委员会开展执法检查，法律、法规实施主管机关", .quality, "积极", "配合执法检查工作"⟩
theorem rule_f30a440b444a_8 (e : Evidence) :
    review check_f30a440b444a_8 e = .met ↔ fulfilled check_f30a440b444a_8 e :=
  met_iff check_f30a440b444a_8 e
example : tests check_f30a440b444a_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第七条（节选）　常委会组成人员应当妥善处理履行职责和其他工作的关系，
办理程度核对
-/
def check_ab20a864266f_7 : Rule := ⟨"常委会组成人员", .quality, "妥善", "处理履行职责和其他工作的关系"⟩
theorem rule_ab20a864266f_7 (e : Evidence) :
    review check_ab20a864266f_7 e = .met ↔ fulfilled check_ab20a864266f_7 e :=
  met_iff check_ab20a864266f_7 e
example : tests check_ab20a864266f_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第十五条（节选）　常务委员会举行会议时，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_fa0928595963_15 : Rule := ⟨"常务委员会举行会议时，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_fa0928595963_15 (e : Evidence) :
    review check_fa0928595963_15 e = .met ↔ fulfilled check_fa0928595963_15 e :=
  met_iff check_fa0928595963_15 e
example : tests check_fa0928595963_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第二十二条（节选）　自治区人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_e0f536742ce6_22 : Rule := ⟨"自治区人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_e0f536742ce6_22 (e : Evidence) :
    review check_e0f536742ce6_22 e = .met ↔ fulfilled check_e0f536742ce6_22 e :=
  met_iff check_e0f536742ce6_22 e
example : tests check_e0f536742ce6_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第五条（节选）　乡镇人民政府、街道办事处以及开发区、高新区、产业园区等各类功能区管理机构，应当依法做好本区域内市场主体服务等优化营商环境工作。
行动合法性核对
-/
def check_dcc6233eef38_5 : Rule := ⟨"乡镇人民政府、街道办事处以及开发区、高新区、产业园区等各类功能区管理机构，", .lawful, "依法", "做好本区域内市场主体服务等优化营商环境工作"⟩
theorem rule_dcc6233eef38_5 (e : Evidence) :
    review check_dcc6233eef38_5 e = .met ↔ fulfilled check_dcc6233eef38_5 e :=
  met_iff check_dcc6233eef38_5 e
example : tests check_dcc6233eef38_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第三十六条（节选）　公路养护应当逐步实行养护管理和养护作业分离制度，
办理程度核对
-/
def check_e82a8b2dd0b1_36 : Rule := ⟨"公路养护", .quality, "逐步", "实行养护管理和养护作业分离制度"⟩
theorem rule_e82a8b2dd0b1_36 (e : Evidence) :
    review check_e82a8b2dd0b1_36 e = .met ↔ fulfilled check_e82a8b2dd0b1_36 e :=
  met_iff check_e82a8b2dd0b1_36 e
example : tests check_e82a8b2dd0b1_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第五十三条（节选）　行驶车辆因故障等原因需要在公路上停放的，应当按照规定设置警示标志，
行动与明示依据核对
-/
def check_e82a8b2dd0b1_53 : Rule := ⟨"行驶车辆因故障等原因需要在公路上停放的，", .reference, "按照规定", "设置警示标志"⟩
theorem rule_e82a8b2dd0b1_53 (e : Evidence) :
    review check_e82a8b2dd0b1_53 e = .met ↔ fulfilled check_e82a8b2dd0b1_53 e :=
  met_iff check_e82a8b2dd0b1_53 e
example : tests check_e82a8b2dd0b1_53 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第十条（节选）　冰川所在地县级以上人民政府编制国土空间规划时，应当充分考虑冰川系统保护的需要，
办理程度核对
-/
def check_3f3efb4dc3c9_10 : Rule := ⟨"冰川所在地县级以上人民政府编制国土空间规划时，", .quality, "充分", "考虑冰川系统保护的需要"⟩
theorem rule_3f3efb4dc3c9_10 (e : Evidence) :
    review check_3f3efb4dc3c9_10 e = .met ↔ fulfilled check_3f3efb4dc3c9_10 e :=
  met_iff check_3f3efb4dc3c9_10 e
example : tests check_3f3efb4dc3c9_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第十七条（节选）　国家公园、自然保护区内的冰川的保护，应当严格执行有关国家公园、自然保护区管理等方面的法律法规。
办理程度核对
-/
def check_3f3efb4dc3c9_17 : Rule := ⟨"国家公园、自然保护区内的冰川的保护，", .quality, "严格", "执行有关国家公园、自然保护区管理等方面的法律法规"⟩
theorem rule_3f3efb4dc3c9_17 (e : Evidence) :
    review check_3f3efb4dc3c9_17 e = .met ↔ fulfilled check_3f3efb4dc3c9_17 e :=
  met_iff check_3f3efb4dc3c9_17 e
example : tests check_3f3efb4dc3c9_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第八条（节选）　报刊、广播、电视、网站等新闻媒体应当积极开展社区治理宣传工作，
办理程度核对
-/
def check_c4abc0ad9c84_8 : Rule := ⟨"报刊、广播、电视、网站等新闻媒体", .quality, "积极", "开展社区治理宣传工作"⟩
theorem rule_c4abc0ad9c84_8 (e : Evidence) :
    review check_c4abc0ad9c84_8 e = .met ↔ fulfilled check_c4abc0ad9c84_8 e :=
  met_iff check_c4abc0ad9c84_8 e
example : tests check_c4abc0ad9c84_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第六十四条（节选）　宗教事务部门以及其他有关部门应当依法对宗教团体、宗教院校、宗教活动场所进行监督检查；
行动合法性核对
-/
def check_72b689561d53_64 : Rule := ⟨"宗教事务部门以及其他有关部门", .lawful, "依法", "对宗教团体、宗教院校、宗教活动场所进行监督检查"⟩
theorem rule_72b689561d53_64 (e : Evidence) :
    review check_72b689561d53_64 e = .met ↔ fulfilled check_72b689561d53_64 e :=
  met_iff check_72b689561d53_64 e
example : tests check_72b689561d53_64 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第十一条（节选）　农村集体经济组织作为农牧民专业合作社成员的，应当严格执行财务管理制度，
办理程度核对
-/
def check_d65b11640eb8_11 : Rule := ⟨"农村集体经济组织作为农牧民专业合作社成员的，", .quality, "严格", "执行财务管理制度"⟩
theorem rule_d65b11640eb8_11 (e : Evidence) :
    review check_d65b11640eb8_11 e = .met ↔ fulfilled check_d65b11640eb8_11 e :=
  met_iff check_d65b11640eb8_11 e
example : tests check_d65b11640eb8_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第十一条（节选）　村庄规划应当合理安排农业生产、村民住宅、公共服务、乡村产业等布局，
办理程度核对
-/
def check_b0e19c782bc7_11 : Rule := ⟨"村庄规划", .quality, "合理", "安排农业生产、村民住宅、公共服务、乡村产业等布局"⟩
theorem rule_b0e19c782bc7_11 (e : Evidence) :
    review check_b0e19c782bc7_11 e = .met ↔ fulfilled check_b0e19c782bc7_11 e :=
  met_iff check_b0e19c782bc7_11 e
example : tests check_b0e19c782bc7_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第二十七条（节选）　建设占用土地，涉及农用地转为建设用地的，应当依法办理农用地转用审批手续。
行动合法性核对
-/
def check_b0e19c782bc7_27 : Rule := ⟨"建设占用土地，涉及农用地转为建设用地的，", .lawful, "依法", "办理农用地转用审批手续"⟩
theorem rule_b0e19c782bc7_27 (e : Evidence) :
    review check_b0e19c782bc7_27 e = .met ↔ fulfilled check_b0e19c782bc7_27 e :=
  met_iff check_b0e19c782bc7_27 e
example : tests check_b0e19c782bc7_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第二十七条（节选）　国家机关、社会团体、企业事业单位和其他组织，应当依法保障和维护妇女享有与男子平等的财产权益。
行动合法性核对
-/
def check_c06d4353a3e2_27 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织，", .lawful, "依法", "保障和维护妇女享有与男子平等的财产权益"⟩
theorem rule_c06d4353a3e2_27 (e : Evidence) :
    review check_c06d4353a3e2_27 e = .met ↔ fulfilled check_c06d4353a3e2_27 e :=
  met_iff check_c06d4353a3e2_27 e
example : tests check_c06d4353a3e2_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第三十三条（节选）　国家机关、社会团体、企业事业单位和其他组织，应当依法保障和维护妇女享有与男子平等的人身权利。
行动合法性核对
-/
def check_c06d4353a3e2_33 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织，", .lawful, "依法", "保障和维护妇女享有与男子平等的人身权利"⟩
theorem rule_c06d4353a3e2_33 (e : Evidence) :
    review check_c06d4353a3e2_33 e = .met ↔ fulfilled check_c06d4353a3e2_33 e :=
  met_iff check_c06d4353a3e2_33 e
example : tests check_c06d4353a3e2_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第三十八条（节选）　国家机关、社会团体、企业事业单位和其他组织，应当依法保障和维护妇女享有与男子平等的婚姻家庭权益。
行动合法性核对
-/
def check_c06d4353a3e2_38 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织，", .lawful, "依法", "保障和维护妇女享有与男子平等的婚姻家庭权益"⟩
theorem rule_c06d4353a3e2_38 (e : Evidence) :
    review check_c06d4353a3e2_38 e = .met ↔ fulfilled check_c06d4353a3e2_38 e :=
  met_iff check_c06d4353a3e2_38 e
example : tests check_c06d4353a3e2_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第四十一条（节选）　国家机关、社会团体、企业事业单位和村（居）民委员会以及其他组织，按照各自职责，应当积极开展预防和制止家庭暴力的法治教育，
办理程度核对
-/
def check_c06d4353a3e2_41 : Rule := ⟨"国家机关、社会团体、企业事业单位和村（居）民委员会以及其他组织，按照各自职责，", .quality, "积极", "开展预防和制止家庭暴力的法治教育"⟩
theorem rule_c06d4353a3e2_41 (e : Evidence) :
    review check_c06d4353a3e2_41 e = .met ↔ fulfilled check_c06d4353a3e2_41 e :=
  met_iff check_c06d4353a3e2_41 e
example : tests check_c06d4353a3e2_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第十三条（节选）　用人单位应当积极吸纳就业，
办理程度核对
-/
def check_c2c340bb3ca0_13 : Rule := ⟨"用人单位", .quality, "积极", "吸纳就业"⟩
theorem rule_c2c340bb3ca0_13 (e : Evidence) :
    review check_c2c340bb3ca0_13 e = .met ↔ fulfilled check_c2c340bb3ca0_13 e :=
  met_iff check_c2c340bb3ca0_13 e
example : tests check_c2c340bb3ca0_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第七条（节选）　各级人民政府及其教育行政部门、各有关部门、学校和其他教育机构应当依法履行职责，
行动合法性核对
-/
def check_6ebbc5830e5a_7 : Rule := ⟨"各级人民政府及其教育行政部门、各有关部门、学校和其他教育机构", .lawful, "依法", "履行职责"⟩
theorem rule_6ebbc5830e5a_7 (e : Evidence) :
    review check_6ebbc5830e5a_7 e = .met ↔ fulfilled check_6ebbc5830e5a_7 e :=
  met_iff check_6ebbc5830e5a_7 e
example : tests check_6ebbc5830e5a_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第十一条（节选）　财政、审计等部门应当依法对残疾人事业经费、彩票公益金、残疾人就业保障金、社会捐赠等资金的使用情况进行监督。
行动合法性核对
-/
def check_1dfd55235607_11 : Rule := ⟨"财政、审计等部门", .lawful, "依法", "对残疾人事业经费、彩票公益金、残疾人就业保障金、社会捐赠等资金的使用情况进行监督"⟩
theorem rule_1dfd55235607_11 (e : Evidence) :
    review check_1dfd55235607_11 e = .met ↔ fulfilled check_1dfd55235607_11 e :=
  met_iff check_1dfd55235607_11 e
example : tests check_1dfd55235607_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第三十九条（节选）　残疾人职工与用人单位发生劳动争议的，当地法律援助机构应当依法提供法律服务，
行动合法性核对
-/
def check_1dfd55235607_39 : Rule := ⟨"残疾人职工与用人单位发生劳动争议的，当地法律援助机构", .lawful, "依法", "提供法律服务"⟩
theorem rule_1dfd55235607_39 (e : Evidence) :
    review check_1dfd55235607_39 e = .met ↔ fulfilled check_1dfd55235607_39 e :=
  met_iff check_1dfd55235607_39 e
example : tests check_1dfd55235607_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第五十条（节选）　残疾人应当依法参加社会保险。
行动合法性核对
-/
def check_1dfd55235607_50 : Rule := ⟨"残疾人", .lawful, "依法", "参加社会保险"⟩
theorem rule_1dfd55235607_50 (e : Evidence) :
    review check_1dfd55235607_50 e = .met ↔ fulfilled check_1dfd55235607_50 e :=
  met_iff check_1dfd55235607_50 e
example : tests check_1dfd55235607_50 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第十条（节选）　医疗、保健机构应当按照自治区卫生健康行政部门的规定出具出生医学证明。
行动与明示依据核对
-/
def check_2d3f842df26e_10 : Rule := ⟨"医疗、保健机构", .reference, "按照自治区卫生健康行政部门的规定", "出具出生医学证明"⟩
theorem rule_2d3f842df26e_10 (e : Evidence) :
    review check_2d3f842df26e_10 e = .met ↔ fulfilled check_2d3f842df26e_10 e :=
  met_iff check_2d3f842df26e_10 e
example : tests check_2d3f842df26e_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第十五条（节选）　开发、利用水资源，应当优先满足城乡居民生活用水，
行动优先性核对
-/
def check_2a384ddce6c1_15 : Rule := ⟨"开发、利用水资源，", .priority, "优先", "满足城乡居民生活用水"⟩
theorem rule_2a384ddce6c1_15 (e : Evidence) :
    review check_2a384ddce6c1_15 e = .met ↔ fulfilled check_2a384ddce6c1_15 e :=
  met_iff check_2a384ddce6c1_15 e
example : tests check_2a384ddce6c1_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第三十九条（节选）　开采地下水的单位，应当合理确定井深、井距和开采量，
办理程度核对
-/
def check_2a384ddce6c1_39 : Rule := ⟨"开采地下水的单位，", .quality, "合理", "确定井深、井距和开采量"⟩
theorem rule_2a384ddce6c1_39 (e : Evidence) :
    review check_2a384ddce6c1_39 e = .met ↔ fulfilled check_2a384ddce6c1_39 e :=
  met_iff check_2a384ddce6c1_39 e
example : tests check_2a384ddce6c1_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第九条（节选）　利用财政性资金设立科学技术计划项目应当合理设置科学技术普及工作任务，
办理程度核对
-/
def check_54079843570b_9 : Rule := ⟨"利用财政性资金设立科学技术计划项目", .quality, "合理", "设置科学技术普及工作任务"⟩
theorem rule_54079843570b_9 (e : Evidence) :
    review check_54079843570b_9 e = .met ↔ fulfilled check_54079843570b_9 e :=
  met_iff check_54079843570b_9 e
example : tests check_54079843570b_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第十条（节选）　红十字会应当依法设立理事会、监事会。
行动合法性核对
-/
def check_6a78d5be8e88_10 : Rule := ⟨"红十字会", .lawful, "依法", "设立理事会、监事会"⟩
theorem rule_6a78d5be8e88_10 (e : Evidence) :
    review check_6a78d5be8e88_10 e = .met ↔ fulfilled check_6a78d5be8e88_10 e :=
  met_iff check_6a78d5be8e88_10 e
example : tests check_6a78d5be8e88_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第十六条（节选）　统计机构、统计人员应当依法履行职责，
行动合法性核对
-/
def check_e43192586c54_16 : Rule := ⟨"统计机构、统计人员", .lawful, "依法", "履行职责"⟩
theorem rule_e43192586c54_16 (e : Evidence) :
    review check_e43192586c54_16 e = .met ↔ fulfilled check_e43192586c54_16 e :=
  met_iff check_e43192586c54_16 e
example : tests check_e43192586c54_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第六条（节选）　自治区各新闻媒体应当积极开展敬老、爱老、养老的宣传，
办理程度核对
-/
def check_d526e8aaf9ea_6 : Rule := ⟨"自治区各新闻媒体", .quality, "积极", "开展敬老、爱老、养老的宣传"⟩
theorem rule_d526e8aaf9ea_6 (e : Evidence) :
    review check_d526e8aaf9ea_6 e = .met ↔ fulfilled check_d526e8aaf9ea_6 e :=
  met_iff check_d526e8aaf9ea_6 e
example : tests check_d526e8aaf9ea_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第四条（节选）　自治区应当逐步建立自治区、市(地)、县、乡(镇)四级职业技术教育网络；
办理程度核对
-/
def check_35d7427320a8_4 : Rule := ⟨"自治区", .quality, "逐步", "建立自治区、市(地)、县、乡(镇)四级职业技术教育网络"⟩
theorem rule_35d7427320a8_4 (e : Evidence) :
    review check_35d7427320a8_4 e = .met ↔ fulfilled check_35d7427320a8_4 e :=
  met_iff check_35d7427320a8_4 e
example : tests check_35d7427320a8_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第二十三条（节选）　县级以上人民政府应当逐步建立健全职业教育服务体系；
办理程度核对
-/
def check_35d7427320a8_23 : Rule := ⟨"县级以上人民政府", .quality, "逐步", "建立健全职业教育服务体系"⟩
theorem rule_35d7427320a8_23 (e : Evidence) :
    review check_35d7427320a8_23 e = .met ↔ fulfilled check_35d7427320a8_23 e :=
  met_iff check_35d7427320a8_23 e
example : tests check_35d7427320a8_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第六十二条（节选）　因救灾需要临时征用房屋、运输工具、通信设备等，应当依法给予补偿。
行动合法性核对
-/
def check_c8a4fd7ea7a5_62 : Rule := ⟨"因救灾需要临时征用房屋、运输工具、通信设备等，", .lawful, "依法", "给予补偿"⟩
theorem rule_c8a4fd7ea7a5_62 (e : Evidence) :
    review check_c8a4fd7ea7a5_62 e = .met ↔ fulfilled check_c8a4fd7ea7a5_62 e :=
  met_iff check_c8a4fd7ea7a5_62 e
example : tests check_c8a4fd7ea7a5_62 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第三条（节选）　公民行使集会、游行、示威的权利，各级人民政府应当依法予以保障。
行动合法性核对
-/
def check_c081b77cdcfa_3 : Rule := ⟨"公民行使集会、游行、示威的权利，各级人民政府", .lawful, "依法", "予以保障"⟩
theorem rule_c081b77cdcfa_3 (e : Evidence) :
    review check_c081b77cdcfa_3 e = .met ↔ fulfilled check_c081b77cdcfa_3 e :=
  met_iff check_c081b77cdcfa_3 e
example : tests check_c081b77cdcfa_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第三十二条（节选）　国家机关、人民团体、企业事业单位以及其他社会组织应当严格落实普法责任制，
办理程度核对
-/
def check_80f33d97f99c_32 : Rule := ⟨"国家机关、人民团体、企业事业单位以及其他社会组织", .quality, "严格", "落实普法责任制"⟩
theorem rule_80f33d97f99c_32 (e : Evidence) :
    review check_80f33d97f99c_32 e = .met ↔ fulfilled check_80f33d97f99c_32 e :=
  met_iff check_80f33d97f99c_32 e
example : tests check_80f33d97f99c_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第三十四条（节选）　各级信访以及其他有关部门应当依法受理群众来信来访，
行动合法性核对
-/
def check_80f33d97f99c_34 : Rule := ⟨"各级信访以及其他有关部门", .lawful, "依法", "受理群众来信来访"⟩
theorem rule_80f33d97f99c_34 (e : Evidence) :
    review check_80f33d97f99c_34 e = .met ↔ fulfilled check_80f33d97f99c_34 e :=
  met_iff check_80f33d97f99c_34 e
example : tests check_80f33d97f99c_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第三十三条（节选）　在志愿服务活动中，因志愿者组织过错给志愿者造成损害的，志愿者组织应当依法承担法律责任。
行动合法性核对
-/
def check_4981980315b6_33 : Rule := ⟨"在志愿服务活动中，因志愿者组织过错给志愿者造成损害的，志愿者组织", .lawful, "依法", "承担法律责任"⟩
theorem rule_4981980315b6_33 (e : Evidence) :
    review check_4981980315b6_33 e = .met ↔ fulfilled check_4981980315b6_33 e :=
  met_iff check_4981980315b6_33 e
example : tests check_4981980315b6_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第三条（节选）　抗旱工作应当优先保障城镇居民和农牧民生活用水，
行动优先性核对
-/
def check_cc96109000b4_3 : Rule := ⟨"抗旱工作", .priority, "优先", "保障城镇居民和农牧民生活用水"⟩
theorem rule_cc96109000b4_3 (e : Evidence) :
    review check_cc96109000b4_3 e = .met ↔ fulfilled check_cc96109000b4_3 e :=
  met_iff check_cc96109000b4_3 e
example : tests check_cc96109000b4_3 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第十六条（节选）　国有林场应当充分吸纳当地群众参与南北山绿化建设和管护，
办理程度核对
-/
def check_c480ad08e44b_16 : Rule := ⟨"国有林场", .quality, "充分", "吸纳当地群众参与南北山绿化建设和管护"⟩
theorem rule_c480ad08e44b_16 (e : Evidence) :
    review check_c480ad08e44b_16 e = .met ↔ fulfilled check_c480ad08e44b_16 e :=
  met_iff check_c480ad08e44b_16 e
example : tests check_c480ad08e44b_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第四十九条（节选）　生态环境、自然资源、水行政等主管部门应当依法加强监督管理和指导。
行动合法性核对
-/
def check_1b3607fc53e0_49 : Rule := ⟨"生态环境、自然资源、水行政等主管部门", .lawful, "依法", "加强监督管理和指导"⟩
theorem rule_1b3607fc53e0_49 (e : Evidence) :
    review check_1b3607fc53e0_49 e = .met ↔ fulfilled check_1b3607fc53e0_49 e :=
  met_iff check_1b3607fc53e0_49 e
example : tests check_1b3607fc53e0_49 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第二十二条（节选）　新建住宅小区、公共建筑物和劳动密集型工业建筑物应当按照规划建设标准设置电动自行车集中停放和充电场所，
行动与明示依据核对
-/
def check_a62c00e7ea04_22 : Rule := ⟨"新建住宅小区、公共建筑物和劳动密集型工业建筑物", .reference, "按照规划建设标准", "设置电动自行车集中停放和充电场所"⟩
theorem rule_a62c00e7ea04_22 (e : Evidence) :
    review check_a62c00e7ea04_22 e = .met ↔ fulfilled check_a62c00e7ea04_22 e :=
  met_iff check_a62c00e7ea04_22 e
example : tests check_a62c00e7ea04_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第三十四条（节选）　县级以上人民政府水行政主管部门在编制水资源规划和配置水资源时，应当充分考虑水资源禀赋条件和承载能力，
办理程度核对
-/
def check_78fb7a790ec8_34 : Rule := ⟨"县级以上人民政府水行政主管部门在编制水资源规划和配置水资源时，", .quality, "充分", "考虑水资源禀赋条件和承载能力"⟩
theorem rule_78fb7a790ec8_34 (e : Evidence) :
    review check_78fb7a790ec8_34 e = .met ↔ fulfilled check_78fb7a790ec8_34 e :=
  met_iff check_78fb7a790ec8_34 e
example : tests check_78fb7a790ec8_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第三条（节选）　职工代表大会是企事业单位民主管理的基本制度，是职工行使民主管理权利的机构，自治区行政区域内的企事业单位应当依法建立健全以职工代表大会为基本形式的民主管理制度。
行动合法性核对
-/
def check_573444d651a1_3 : Rule := ⟨"职工代表大会是企事业单位民主管理的基本制度，是职工行使民主管理权利的机构，自治区行政区域内的企事业单位", .lawful, "依法", "建立健全以职工代表大会为基本形式的民主管理制度"⟩
theorem rule_573444d651a1_3 (e : Evidence) :
    review check_573444d651a1_3 e = .met ↔ fulfilled check_573444d651a1_3 e :=
  met_iff check_573444d651a1_3 e
example : tests check_573444d651a1_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第五条（节选）　企事业单位应当依法推进职工参与民主决策、民主管理和民主监督。
行动合法性核对
-/
def check_573444d651a1_5 : Rule := ⟨"企事业单位", .lawful, "依法", "推进职工参与民主决策、民主管理和民主监督"⟩
theorem rule_573444d651a1_5 (e : Evidence) :
    review check_573444d651a1_5 e = .met ↔ fulfilled check_573444d651a1_5 e :=
  met_iff check_573444d651a1_5 e
example : tests check_573444d651a1_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第八条（节选）　各类媒体应当积极宣传报道见义勇为先进事迹，
办理程度核对
-/
def check_9964549933cd_8 : Rule := ⟨"各类媒体", .quality, "积极", "宣传报道见义勇为先进事迹"⟩
theorem rule_9964549933cd_8 (e : Evidence) :
    review check_9964549933cd_8 e = .met ↔ fulfilled check_9964549933cd_8 e :=
  met_iff check_9964549933cd_8 e
example : tests check_9964549933cd_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第十六条（节选）　财政监督检查人员实施监督检查时应当依法履行职责，
行动合法性核对
-/
def check_0ca0e597db78_16 : Rule := ⟨"财政监督检查人员实施监督检查时", .lawful, "依法", "履行职责"⟩
theorem rule_0ca0e597db78_16 (e : Evidence) :
    review check_0ca0e597db78_16 e = .met ↔ fulfilled check_0ca0e597db78_16 e :=
  met_iff check_0ca0e597db78_16 e
example : tests check_0ca0e597db78_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第十二条（节选）　驾驶员、押运人员等应当按照规定使用卫星定位装置和视频监控装置，
行动与明示依据核对
-/
def check_0ee86020247a_12 : Rule := ⟨"驾驶员、押运人员等", .reference, "按照规定", "使用卫星定位装置和视频监控装置"⟩
theorem rule_0ee86020247a_12 (e : Evidence) :
    review check_0ee86020247a_12 e = .met ↔ fulfilled check_0ee86020247a_12 e :=
  met_iff check_0ee86020247a_12 e
example : tests check_0ee86020247a_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第十三条（节选）　实行政府定价和政府指导价的应当按照核定标准收取费用，
行动与明示依据核对
-/
def check_0ee86020247a_13 : Rule := ⟨"实行政府定价和政府指导价的", .reference, "按照核定标准", "收取费用"⟩
theorem rule_0ee86020247a_13 (e : Evidence) :
    review check_0ee86020247a_13 e = .met ↔ fulfilled check_0ee86020247a_13 e :=
  met_iff check_0ee86020247a_13 e
example : tests check_0ee86020247a_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
