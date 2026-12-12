import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第十五条（节选）　乡镇人民政府和街道办事处应当严格执行行政执法全过程记录制度，
办理程度核对
-/
def check_d04c90d55be5_15 : Rule := ⟨"乡镇人民政府和街道办事处", .quality, "严格", "执行行政执法全过程记录制度"⟩
theorem rule_d04c90d55be5_15 (e : Evidence) :
    review check_d04c90d55be5_15 e = .met ↔ fulfilled check_d04c90d55be5_15 e :=
  met_iff check_d04c90d55be5_15 e
example : tests check_d04c90d55be5_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第四十条（节选）　人才评价应当科学合理设置评价周期，
办理程度核对
-/
def check_50c38a60dc92_40 : Rule := ⟨"人才评价", .quality, "科学合理", "设置评价周期"⟩
theorem rule_50c38a60dc92_40 (e : Evidence) :
    review check_50c38a60dc92_40 e = .met ↔ fulfilled check_50c38a60dc92_40 e :=
  met_iff check_50c38a60dc92_40 e
example : tests check_50c38a60dc92_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第十三条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_f38deb8c9401_13 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_f38deb8c9401_13 (e : Evidence) :
    review check_f38deb8c9401_13 e = .met ↔ fulfilled check_f38deb8c9401_13 e :=
  met_iff check_f38deb8c9401_13 e
example : tests check_f38deb8c9401_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第二十三条（节选）　省人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_d63fdf5fb53d_23 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_d63fdf5fb53d_23 (e : Evidence) :
    review check_d63fdf5fb53d_23 e = .met ↔ fulfilled check_d63fdf5fb53d_23 e :=
  met_iff check_d63fdf5fb53d_23 e
example : tests check_d63fdf5fb53d_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第八十一条（节选）　省、市（州）人民政府及其有关部门应当依法建立健全本行业、本领域行政裁量权基准并公布，
行动合法性核对
-/
def check_f3f86511181f_81 : Rule := ⟨"省、市（州）人民政府及其有关部门", .lawful, "依法", "建立健全本行业、本领域行政裁量权基准并公布"⟩
theorem rule_f3f86511181f_81 (e : Evidence) :
    review check_f3f86511181f_81 e = .met ↔ fulfilled check_f3f86511181f_81 e :=
  met_iff check_f3f86511181f_81 e
example : tests check_f3f86511181f_81 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第九条（节选）　鼓励科技企业申请各类科技计划项目，高新技术成果商品化和产业化项目，政府各部门应当优先给予支持。
行动优先性核对
-/
def check_8abb7fa66e9d_9 : Rule := ⟨"鼓励科技企业申请各类科技计划项目，高新技术成果商品化和产业化项目，政府各部门", .priority, "优先", "给予支持"⟩
theorem rule_8abb7fa66e9d_9 (e : Evidence) :
    review check_8abb7fa66e9d_9 e = .met ↔ fulfilled check_8abb7fa66e9d_9 e :=
  met_iff check_8abb7fa66e9d_9 e
example : tests check_8abb7fa66e9d_9 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第三十三条（节选）　行政机关及其工作人员应当依法履行监督管理职责，
行动合法性核对
-/
def check_ab354f853351_33 : Rule := ⟨"行政机关及其工作人员", .lawful, "依法", "履行监督管理职责"⟩
theorem rule_ab354f853351_33 (e : Evidence) :
    review check_ab354f853351_33 e = .met ↔ fulfilled check_ab354f853351_33 e :=
  met_iff check_ab354f853351_33 e
example : tests check_ab354f853351_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第三十条（节选）　从事居家社区养老服务的组织，应当依法办理登记手续，
行动合法性核对
-/
def check_7b8e5a0b6768_30 : Rule := ⟨"从事居家社区养老服务的组织，", .lawful, "依法", "办理登记手续"⟩
theorem rule_7b8e5a0b6768_30 (e : Evidence) :
    review check_7b8e5a0b6768_30 e = .met ↔ fulfilled check_7b8e5a0b6768_30 e :=
  met_iff check_7b8e5a0b6768_30 e
example : tests check_7b8e5a0b6768_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第十二条（节选）　从事农业机械维修的单位和个人，应当依法办理工商营业执照，
行动合法性核对
-/
def check_5659c0141131_12 : Rule := ⟨"从事农业机械维修的单位和个人，", .lawful, "依法", "办理工商营业执照"⟩
theorem rule_5659c0141131_12 (e : Evidence) :
    review check_5659c0141131_12 e = .met ↔ fulfilled check_5659c0141131_12 e :=
  met_iff check_5659c0141131_12 e
example : tests check_5659c0141131_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第十四条（节选）　农村供水工程需要穿越铁路、公路、电力、通信、燃气、排污等设施时，应当依法办理有关手续，
行动合法性核对
-/
def check_14a4fb4679e8_14 : Rule := ⟨"农村供水工程需要穿越铁路、公路、电力、通信、燃气、排污等设施时，", .lawful, "依法", "办理有关手续"⟩
theorem rule_14a4fb4679e8_14 (e : Evidence) :
    review check_14a4fb4679e8_14 e = .met ↔ fulfilled check_14a4fb4679e8_14 e :=
  met_iff check_14a4fb4679e8_14 e
example : tests check_14a4fb4679e8_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第十条（节选）　二级以上公路或中型以上桥梁、隧道工程项目应当依法办理施工许可；
行动合法性核对
-/
def check_2bc483dbde76_10 : Rule := ⟨"二级以上公路或中型以上桥梁、隧道工程项目", .lawful, "依法", "办理施工许可"⟩
theorem rule_2bc483dbde76_10 (e : Evidence) :
    review check_2bc483dbde76_10 e = .met ↔ fulfilled check_2bc483dbde76_10 e :=
  met_iff check_2bc483dbde76_10 e
example : tests check_2bc483dbde76_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第二十七条（节选）　博物馆应当依法履行合理注意义务，
行动合法性核对
-/
def check_c585ace03d55_27 : Rule := ⟨"博物馆", .lawful, "依法", "履行合理注意义务"⟩
theorem rule_c585ace03d55_27 (e : Evidence) :
    review check_c585ace03d55_27 e = .met ↔ fulfilled check_c585ace03d55_27 e :=
  met_iff check_c585ace03d55_27 e
example : tests check_c585ace03d55_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第二十条（节选）　保护规划应当按照国土空间专项规划编制目录清单相关要求纳入同级国土空间规划体系，
行动与明示依据核对
-/
def check_cb72b751a051_20 : Rule := ⟨"保护规划", .reference, "按照国土空间专项规划编制目录清单相关要求", "纳入同级国土空间规划体系"⟩
theorem rule_cb72b751a051_20 (e : Evidence) :
    review check_cb72b751a051_20 e = .met ↔ fulfilled check_cb72b751a051_20 e :=
  met_iff check_cb72b751a051_20 e
example : tests check_cb72b751a051_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第二十一条（节选）　日常养护责任人应当严格履行养护责任，
办理程度核对
-/
def check_0a1b5ce57a17_21 : Rule := ⟨"日常养护责任人", .quality, "严格", "履行养护责任"⟩
theorem rule_0a1b5ce57a17_21 (e : Evidence) :
    review check_0a1b5ce57a17_21 e = .met ↔ fulfilled check_0a1b5ce57a17_21 e :=
  met_iff check_0a1b5ce57a17_21 e
example : tests check_0a1b5ce57a17_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第十九条（节选）　图书馆、博物馆、文化馆、纪念馆、展览馆、美术馆、科技馆、规划馆、青少年宫、群众艺术馆、体育馆等公共文化服务单位应当充分发挥平台作用，
办理程度核对
-/
def check_1496b6826732_19 : Rule := ⟨"图书馆、博物馆、文化馆、纪念馆、展览馆、美术馆、科技馆、规划馆、青少年宫、群众艺术馆、体育馆等公共文化服务单位", .quality, "充分", "发挥平台作用"⟩
theorem rule_1496b6826732_19 (e : Evidence) :
    review check_1496b6826732_19 e = .met ↔ fulfilled check_1496b6826732_19 e :=
  met_iff check_1496b6826732_19 e
example : tests check_1496b6826732_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第三条（节选）　各级人民政府应当严格执行土地用途管制制度，
办理程度核对
-/
def check_818527fe48c0_3 : Rule := ⟨"各级人民政府", .quality, "严格", "执行土地用途管制制度"⟩
theorem rule_818527fe48c0_3 (e : Evidence) :
    review check_818527fe48c0_3 e = .met ↔ fulfilled check_818527fe48c0_3 e :=
  met_iff check_818527fe48c0_3 e
example : tests check_818527fe48c0_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第四十条（节选）　县级以上人民政府自然资源主管部门应当按照规定组织编制年度建设用地供应计划，
行动与明示依据核对
-/
def check_818527fe48c0_40 : Rule := ⟨"县级以上人民政府自然资源主管部门", .reference, "按照规定", "组织编制年度建设用地供应计划"⟩
theorem rule_818527fe48c0_40 (e : Evidence) :
    review check_818527fe48c0_40 e = .met ↔ fulfilled check_818527fe48c0_40 e :=
  met_iff check_818527fe48c0_40 e
example : tests check_818527fe48c0_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第六十九条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_cd18224d19e5_69 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_cd18224d19e5_69 (e : Evidence) :
    review check_cd18224d19e5_69 e = .met ↔ fulfilled check_cd18224d19e5_69 e :=
  met_iff check_cd18224d19e5_69 e
example : tests check_cd18224d19e5_69 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第十条（节选）　建设城市供热工程应当依据招标投标法的规定确定设计、施工单位。
行动与明示依据核对
-/
def check_1e8b5130c80e_10 : Rule := ⟨"建设城市供热工程", .reference, "依据招标投标法的规定", "确定设计、施工单位"⟩
theorem rule_1e8b5130c80e_10 (e : Evidence) :
    review check_1e8b5130c80e_10 e = .met ↔ fulfilled check_1e8b5130c80e_10 e :=
  met_iff check_1e8b5130c80e_10 e
example : tests check_1e8b5130c80e_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第十一条（节选）　现有住宅房屋应当逐步进行分户控制供热改造，
办理程度核对
-/
def check_1e8b5130c80e_11 : Rule := ⟨"现有住宅房屋", .quality, "逐步", "进行分户控制供热改造"⟩
theorem rule_1e8b5130c80e_11 (e : Evidence) :
    review check_1e8b5130c80e_11 e = .met ↔ fulfilled check_1e8b5130c80e_11 e :=
  met_iff check_1e8b5130c80e_11 e
example : tests check_1e8b5130c80e_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第十五条（节选）　城市公共汽电车站点应当按照国家标准设置站牌。
行动与明示依据核对
-/
def check_4f7b9d5e80c3_15 : Rule := ⟨"城市公共汽电车站点", .reference, "按照国家标准", "设置站牌"⟩
theorem rule_4f7b9d5e80c3_15 (e : Evidence) :
    review check_4f7b9d5e80c3_15 e = .met ↔ fulfilled check_4f7b9d5e80c3_15 e :=
  met_iff check_4f7b9d5e80c3_15 e
example : tests check_4f7b9d5e80c3_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第二十七条（节选）　城市内建筑物、构筑物、道路、桥梁、广场、绿地应当按照规划要求进行照明装饰。
行动与明示依据核对
-/
def check_fc175734a1ee_27 : Rule := ⟨"城市内建筑物、构筑物、道路、桥梁、广场、绿地", .reference, "按照规划要求", "进行照明装饰"⟩
theorem rule_fc175734a1ee_27 (e : Evidence) :
    review check_fc175734a1ee_27 e = .met ↔ fulfilled check_fc175734a1ee_27 e :=
  met_iff check_fc175734a1ee_27 e
example : tests check_fc175734a1ee_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第四十四条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务。
行动合法性核对
-/
def check_fc175734a1ee_44 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_fc175734a1ee_44 (e : Evidence) :
    review check_fc175734a1ee_44 e = .met ↔ fulfilled check_fc175734a1ee_44 e :=
  met_iff check_fc175734a1ee_44 e
example : tests check_fc175734a1ee_44 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第五十九条（节选）　城市市容和环境卫生行政执法人员应当依法履行监督管理职责，
行动合法性核对
-/
def check_fc175734a1ee_59 : Rule := ⟨"城市市容和环境卫生行政执法人员", .lawful, "依法", "履行监督管理职责"⟩
theorem rule_fc175734a1ee_59 (e : Evidence) :
    review check_fc175734a1ee_59 e = .met ↔ fulfilled check_fc175734a1ee_59 e :=
  met_iff check_fc175734a1ee_59 e
example : tests check_fc175734a1ee_59 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第十一条（节选）　人民检察院应当依法完善检调对接机制，
行动合法性核对
-/
def check_7e9aa5386f95_11 : Rule := ⟨"人民检察院", .lawful, "依法", "完善检调对接机制"⟩
theorem rule_7e9aa5386f95_11 (e : Evidence) :
    review check_7e9aa5386f95_11 e = .met ↔ fulfilled check_7e9aa5386f95_11 e :=
  met_iff check_7e9aa5386f95_11 e
example : tests check_7e9aa5386f95_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第十五条（节选）　法律、法规授权的具有管理公共事务职能的组织，应当依法参与同其职能相关的纠纷调处工作。
行动合法性核对
-/
def check_7e9aa5386f95_15 : Rule := ⟨"法律、法规授权的具有管理公共事务职能的组织，", .lawful, "依法", "参与同其职能相关的纠纷调处工作"⟩
theorem rule_7e9aa5386f95_15 (e : Evidence) :
    review check_7e9aa5386f95_15 e = .met ↔ fulfilled check_7e9aa5386f95_15 e :=
  met_iff check_7e9aa5386f95_15 e
example : tests check_7e9aa5386f95_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第十七条（节选）　工会、共青团、妇联、工商联、侨联和残联等团体应当积极参与纠纷化解合作工作机制，
办理程度核对
-/
def check_7e9aa5386f95_17 : Rule := ⟨"工会、共青团、妇联、工商联、侨联和残联等团体", .quality, "积极", "参与纠纷化解合作工作机制"⟩
theorem rule_7e9aa5386f95_17 (e : Evidence) :
    review check_7e9aa5386f95_17 e = .met ↔ fulfilled check_7e9aa5386f95_17 e :=
  met_iff check_7e9aa5386f95_17 e
example : tests check_7e9aa5386f95_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第二十七条（节选）　行政机关、公共企事业单位应当按照编制规范编制和更新本单位公共数据目录。
行动与明示依据核对
-/
def check_d64efb7df639_27 : Rule := ⟨"行政机关、公共企事业单位", .reference, "按照编制规范", "编制和更新本单位公共数据目录"⟩
theorem rule_d64efb7df639_27 (e : Evidence) :
    review check_d64efb7df639_27 e = .met ↔ fulfilled check_d64efb7df639_27 e :=
  met_iff check_d64efb7df639_27 e
example : tests check_d64efb7df639_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第十八条（节选）　宗教活动场所经批准筹备设立后，新建建筑物和在宗教活动场所内修建大型露天宗教造像的，应当依法办理规划、用地、建设、消防等手续，
行动合法性核对
-/
def check_60fdad97aa85_18 : Rule := ⟨"宗教活动场所经批准筹备设立后，新建建筑物和在宗教活动场所内修建大型露天宗教造像的，", .lawful, "依法", "办理规划、用地、建设、消防等手续"⟩
theorem rule_60fdad97aa85_18 (e : Evidence) :
    review check_60fdad97aa85_18 e = .met ↔ fulfilled check_60fdad97aa85_18 e :=
  met_iff check_60fdad97aa85_18 e
example : tests check_60fdad97aa85_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第二条（节选）　国家机关、社会团体、企业事业单位、城乡基层群众性自治组织，应当依法保障妇女的合法权益。
行动合法性核对
-/
def check_f642563e0525_2 : Rule := ⟨"国家机关、社会团体、企业事业单位、城乡基层群众性自治组织，", .lawful, "依法", "保障妇女的合法权益"⟩
theorem rule_f642563e0525_2 (e : Evidence) :
    review check_f642563e0525_2 e = .met ↔ fulfilled check_f642563e0525_2 e :=
  met_iff check_f642563e0525_2 e
example : tests check_f642563e0525_2 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第二十七条（节选）　煤矿必须严格执行入、出井人员检查和清点制度。
办理程度核对
-/
def check_6661b50fcd3a_27 : Rule := ⟨"煤矿", .quality, "严格", "执行入、出井人员检查和清点制度"⟩
theorem rule_6661b50fcd3a_27 (e : Evidence) :
    review check_6661b50fcd3a_27 e = .met ↔ fulfilled check_6661b50fcd3a_27 e :=
  met_iff check_6661b50fcd3a_27 e
example : tests check_6661b50fcd3a_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第四十三条（节选）　城市主要道路的人行道、行人过街设施应当按照国家无障碍设施工程建设标准设置坡道和盲道。
行动与明示依据核对
-/
def check_cf489207f45e_43 : Rule := ⟨"城市主要道路的人行道、行人过街设施", .reference, "按照国家无障碍设施工程建设标准", "设置坡道和盲道"⟩
theorem rule_cf489207f45e_43 (e : Evidence) :
    review check_cf489207f45e_43 e = .met ↔ fulfilled check_cf489207f45e_43 e :=
  met_iff check_cf489207f45e_43 e
example : tests check_cf489207f45e_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第二十条（节选）　各级人民政府在安排教育经费时，应当充分考虑少数民族教育的特点，
办理程度核对
-/
def check_6fad89b6f5e2_20 : Rule := ⟨"各级人民政府在安排教育经费时，", .quality, "充分", "考虑少数民族教育的特点"⟩
theorem rule_6fad89b6f5e2_20 (e : Evidence) :
    review check_6fad89b6f5e2_20 e = .met ↔ fulfilled check_6fad89b6f5e2_20 e :=
  met_iff check_6fad89b6f5e2_20 e
example : tests check_6fad89b6f5e2_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第五条（节选）　工会、共青团、妇联等应当按照各自职责做好志愿服务相关工作。
行动与明示依据核对
-/
def check_00447b73b3b8_5 : Rule := ⟨"工会、共青团、妇联等", .reference, "按照各自职责", "做好志愿服务相关工作"⟩
theorem rule_00447b73b3b8_5 (e : Evidence) :
    review check_00447b73b3b8_5 e = .met ↔ fulfilled check_00447b73b3b8_5 e :=
  met_iff check_00447b73b3b8_5 e
example : tests check_00447b73b3b8_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第三十二条（节选）　新闻媒体应当积极开展有关志愿服务的公益性宣传。
办理程度核对
-/
def check_00447b73b3b8_32 : Rule := ⟨"新闻媒体", .quality, "积极", "开展有关志愿服务的公益性宣传"⟩
theorem rule_00447b73b3b8_32 (e : Evidence) :
    review check_00447b73b3b8_32 e = .met ↔ fulfilled check_00447b73b3b8_32 e :=
  met_iff check_00447b73b3b8_32 e
example : tests check_00447b73b3b8_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第二十条（节选）　学校、幼儿园应当积极推动家校、家园协作，
办理程度核对
-/
def check_b606c4ec4455_20 : Rule := ⟨"学校、幼儿园", .quality, "积极", "推动家校、家园协作"⟩
theorem rule_b606c4ec4455_20 (e : Evidence) :
    review check_b606c4ec4455_20 e = .met ↔ fulfilled check_b606c4ec4455_20 e :=
  met_iff check_b606c4ec4455_20 e
example : tests check_b606c4ec4455_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第十五条（节选）　省、市（州）人民政府标准化主管部门应当按照立项、组织起草、征求意见、技术审查、批准、编号、发布、备案的程序制定地方标准。
行动与明示依据核对
-/
def check_ba6f621dd53e_15 : Rule := ⟨"省、市（州）人民政府标准化主管部门", .reference, "按照立项、组织起草、征求意见、技术审查、批准、编号、发布、备案的程序", "制定地方标准"⟩
theorem rule_ba6f621dd53e_15 (e : Evidence) :
    review check_ba6f621dd53e_15 e = .met ↔ fulfilled check_ba6f621dd53e_15 e :=
  met_iff check_ba6f621dd53e_15 e
example : tests check_ba6f621dd53e_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第十五条（节选）　设计、施工、工程监理单位及其注册执业人员应当按照民用建筑节能强制性标准进行设计、施工和监理。
行动与明示依据核对
-/
def check_c31abd5f85ef_15 : Rule := ⟨"设计、施工、工程监理单位及其注册执业人员", .reference, "按照民用建筑节能强制性标准", "进行设计、施工和监理"⟩
theorem rule_c31abd5f85ef_15 (e : Evidence) :
    review check_c31abd5f85ef_15 e = .met ↔ fulfilled check_c31abd5f85ef_15 e :=
  met_iff check_c31abd5f85ef_15 e
example : tests check_c31abd5f85ef_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第二十条（节选）　设计单位应当按照可再生能源利用的标准进行设计。
行动与明示依据核对
-/
def check_c31abd5f85ef_20 : Rule := ⟨"设计单位", .reference, "按照可再生能源利用的标准", "进行设计"⟩
theorem rule_c31abd5f85ef_20 (e : Evidence) :
    review check_c31abd5f85ef_20 e = .met ↔ fulfilled check_c31abd5f85ef_20 e :=
  met_iff check_c31abd5f85ef_20 e
example : tests check_c31abd5f85ef_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第二十三条（节选）　既有民用建筑节能改造应当优先考虑大型公共建筑。
行动优先性核对
-/
def check_c31abd5f85ef_23 : Rule := ⟨"既有民用建筑节能改造", .priority, "优先", "考虑大型公共建筑"⟩
theorem rule_c31abd5f85ef_23 (e : Evidence) :
    review check_c31abd5f85ef_23 e = .met ↔ fulfilled check_c31abd5f85ef_23 e :=
  met_iff check_c31abd5f85ef_23 e
example : tests check_c31abd5f85ef_23 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第二十八条（节选）　水网工程管理范围内的土地应当依法办理征地手续，
行动合法性核对
-/
def check_c24229e3dc52_28 : Rule := ⟨"水网工程管理范围内的土地", .lawful, "依法", "办理征地手续"⟩
theorem rule_c24229e3dc52_28 (e : Evidence) :
    review check_c24229e3dc52_28 e = .met ↔ fulfilled check_c24229e3dc52_28 e :=
  met_iff check_c24229e3dc52_28 e
example : tests check_c24229e3dc52_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第二十条（节选）　水能资源开发利用建设项目应当依法实行项目法人制、招投标制、工程监理制和合同制，
行动合法性核对
-/
def check_a85a2dc4d327_20 : Rule := ⟨"水能资源开发利用建设项目", .lawful, "依法", "实行项目法人制、招投标制、工程监理制和合同制"⟩
theorem rule_a85a2dc4d327_20 (e : Evidence) :
    review check_a85a2dc4d327_20 e = .met ↔ fulfilled check_a85a2dc4d327_20 e :=
  met_iff check_a85a2dc4d327_20 e
example : tests check_a85a2dc4d327_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第三十五条（节选）　六级风以上天气，应当严格控制火源、电源，
办理程度核对
-/
def check_25a3e998ed82_35 : Rule := ⟨"六级风以上天气，", .quality, "严格", "控制火源、电源"⟩
theorem rule_25a3e998ed82_35 (e : Evidence) :
    review check_25a3e998ed82_35 e = .met ↔ fulfilled check_25a3e998ed82_35 e :=
  met_iff check_25a3e998ed82_35 e
example : tests check_25a3e998ed82_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第二十二条（节选）　县级以上人民政府组织开展湿地保护与修复，应当充分考虑水资源禀赋条件和承载能力，
办理程度核对
-/
def check_09d8848d4898_22 : Rule := ⟨"县级以上人民政府组织开展湿地保护与修复，", .quality, "充分", "考虑水资源禀赋条件和承载能力"⟩
theorem rule_09d8848d4898_22 (e : Evidence) :
    review check_09d8848d4898_22 e = .met ↔ fulfilled check_09d8848d4898_22 e :=
  met_iff check_09d8848d4898_22 e
example : tests check_09d8848d4898_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第三十一条（节选）　县级以上人民政府应当充分考虑保障重要湿地生态功能的需要，
办理程度核对
-/
def check_09d8848d4898_31 : Rule := ⟨"县级以上人民政府", .quality, "充分", "考虑保障重要湿地生态功能的需要"⟩
theorem rule_09d8848d4898_31 (e : Evidence) :
    review check_09d8848d4898_31 e = .met ↔ fulfilled check_09d8848d4898_31 e :=
  met_iff check_09d8848d4898_31 e
example : tests check_09d8848d4898_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第五条（节选）　发展燃气事业，应当合理利用能源、统一规划、配套建设，
办理程度核对
-/
def check_9211ee88d043_5 : Rule := ⟨"发展燃气事业，", .quality, "合理", "利用能源、统一规划、配套建设"⟩
theorem rule_9211ee88d043_5 (e : Evidence) :
    review check_9211ee88d043_5 e = .met ↔ fulfilled check_9211ee88d043_5 e :=
  met_iff check_9211ee88d043_5 e
example : tests check_9211ee88d043_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第十一条（节选）　对物业服务人执行政府依法实施的各项应急措施，业主、物业使用人应当依法予以配合。
行动合法性核对
-/
def check_98bb4f2a7df6_11 : Rule := ⟨"对物业服务人执行政府依法实施的各项应急措施，业主、物业使用人", .lawful, "依法", "予以配合"⟩
theorem rule_98bb4f2a7df6_11 (e : Evidence) :
    review check_98bb4f2a7df6_11 e = .met ↔ fulfilled check_98bb4f2a7df6_11 e :=
  met_iff check_98bb4f2a7df6_11 e
example : tests check_98bb4f2a7df6_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第十八条（节选）　县级以上人民政府应当严格落实有关产业政策，
办理程度核对
-/
def check_e8d0998cc9fc_18 : Rule := ⟨"县级以上人民政府", .quality, "严格", "落实有关产业政策"⟩
theorem rule_e8d0998cc9fc_18 (e : Evidence) :
    review check_e8d0998cc9fc_18 e = .met ↔ fulfilled check_e8d0998cc9fc_18 e :=
  met_iff check_e8d0998cc9fc_18 e
example : tests check_e8d0998cc9fc_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第四十五条（节选）　大型文化、体育活动的主办方、承办方，应当依法加强知识产权保护，
行动合法性核对
-/
def check_ac3a896e93af_45 : Rule := ⟨"大型文化、体育活动的主办方、承办方，", .lawful, "依法", "加强知识产权保护"⟩
theorem rule_ac3a896e93af_45 (e : Evidence) :
    review check_ac3a896e93af_45 e = .met ↔ fulfilled check_ac3a896e93af_45 e :=
  met_iff check_ac3a896e93af_45 e
example : tests check_ac3a896e93af_45 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第八条（节选）　勘查、开采矿产资源，必须依法申请登记，
行动合法性核对
-/
def check_14d6367da2ce_8 : Rule := ⟨"勘查、开采矿产资源，", .lawful, "依法", "申请登记"⟩
theorem rule_14d6367da2ce_8 (e : Evidence) :
    review check_14d6367da2ce_8 e = .met ↔ fulfilled check_14d6367da2ce_8 e :=
  met_iff check_14d6367da2ce_8 e
example : tests check_14d6367da2ce_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第十八条（节选）　转让探矿权应当按国家有关规定办理转让审批手续。
行动与明示依据核对
-/
def check_14d6367da2ce_18 : Rule := ⟨"转让探矿权", .reference, "按国家有关规定", "办理转让审批手续"⟩
theorem rule_14d6367da2ce_18 (e : Evidence) :
    review check_14d6367da2ce_18 e = .met ↔ fulfilled check_14d6367da2ce_18 e :=
  met_iff check_14d6367da2ce_18 e
example : tests check_14d6367da2ce_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第三十五条（节选）　开采矿产资源必须按国家和省的有关规定缴纳矿产资源补偿费和其他费用。
行动与明示依据核对
-/
def check_14d6367da2ce_35 : Rule := ⟨"开采矿产资源", .reference, "按国家和省的有关规定", "缴纳矿产资源补偿费和其他费用"⟩
theorem rule_14d6367da2ce_35 (e : Evidence) :
    review check_14d6367da2ce_35 e = .met ↔ fulfilled check_14d6367da2ce_35 e :=
  met_iff check_14d6367da2ce_35 e
example : tests check_14d6367da2ce_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第三十七条（节选）　探矿权人、采矿权人应当按国家有关规定加强对废石、尾矿、废气、废水的管理，
行动与明示依据核对
-/
def check_14d6367da2ce_37 : Rule := ⟨"探矿权人、采矿权人", .reference, "按国家有关规定", "加强对废石、尾矿、废气、废水的管理"⟩
theorem rule_14d6367da2ce_37 (e : Evidence) :
    review check_14d6367da2ce_37 e = .met ↔ fulfilled check_14d6367da2ce_37 e :=
  met_iff check_14d6367da2ce_37 e
example : tests check_14d6367da2ce_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第十四条（节选）　科协应当依法行使民主权利，
行动合法性核对
-/
def check_574836463789_14 : Rule := ⟨"科协", .lawful, "依法", "行使民主权利"⟩
theorem rule_574836463789_14 (e : Evidence) :
    review check_574836463789_14 e = .met ↔ fulfilled check_574836463789_14 e :=
  met_iff check_574836463789_14 e
example : tests check_574836463789_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第三十条（节选）　捐赠人捐赠本企业产品的，应当依法承担产品质量责任和义务，
行动合法性核对
-/
def check_bdbe34b4f9a2_30 : Rule := ⟨"捐赠人捐赠本企业产品的，", .lawful, "依法", "承担产品质量责任和义务"⟩
theorem rule_bdbe34b4f9a2_30 (e : Evidence) :
    review check_bdbe34b4f9a2_30 e = .met ↔ fulfilled check_bdbe34b4f9a2_30 e :=
  met_iff check_bdbe34b4f9a2_30 e
example : tests check_bdbe34b4f9a2_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第十六条（节选）　设计单位应当按照绿色建筑等级要求进行设计，
行动与明示依据核对
-/
def check_f4c0d6af6ef0_16 : Rule := ⟨"设计单位", .reference, "按照绿色建筑等级要求", "进行设计"⟩
theorem rule_f4c0d6af6ef0_16 (e : Evidence) :
    review check_f4c0d6af6ef0_16 e = .met ↔ fulfilled check_f4c0d6af6ef0_16 e :=
  met_iff check_f4c0d6af6ef0_16 e
example : tests check_f4c0d6af6ef0_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第二十六条（节选）　在农村进行危旧房屋改造时，对经济困难、家庭成员均为老年人且符合条件的，应当优先安排改造。
行动优先性核对
-/
def check_d20e77ef9e0b_26 : Rule := ⟨"在农村进行危旧房屋改造时，对经济困难、家庭成员均为老年人且符合条件的，", .priority, "优先", "安排改造"⟩
theorem rule_d20e77ef9e0b_26 (e : Evidence) :
    review check_d20e77ef9e0b_26 e = .met ↔ fulfilled check_d20e77ef9e0b_26 e :=
  met_iff check_d20e77ef9e0b_26 e
example : tests check_d20e77ef9e0b_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第十八条（节选）　对品学兼优且专业对口的毕业生，用人单位应当优先安排其上岗。
行动优先性核对
-/
def check_828c7e744b38_18 : Rule := ⟨"对品学兼优且专业对口的毕业生，用人单位", .priority, "优先", "安排其上岗"⟩
theorem rule_828c7e744b38_18 (e : Evidence) :
    review check_828c7e744b38_18 e = .met ↔ fulfilled check_828c7e744b38_18 e :=
  met_iff check_828c7e744b38_18 e
example : tests check_828c7e744b38_18 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第三十八条（节选）　有条件使用再生水的地区，城市环卫、绿化和景观设施用水，应当优先使用再生水，
行动优先性核对
-/
def check_79cf5b887d7a_38 : Rule := ⟨"有条件使用再生水的地区，城市环卫、绿化和景观设施用水，", .priority, "优先", "使用再生水"⟩
theorem rule_79cf5b887d7a_38 (e : Evidence) :
    review check_79cf5b887d7a_38 e = .met ↔ fulfilled check_79cf5b887d7a_38 e :=
  met_iff check_79cf5b887d7a_38 e
example : tests check_79cf5b887d7a_38 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第二十四条（节选）　因见义勇为行为引起纠纷需要法律援助的，可持有关证明向诉讼管辖地的法律援助机构申请，法律援助机构应当依法提供援助。
行动合法性核对
-/
def check_3fee857051a3_24 : Rule := ⟨"因见义勇为行为引起纠纷需要法律援助的，可持有关证明向诉讼管辖地的法律援助机构申请，法律援助机构", .lawful, "依法", "提供援助"⟩
theorem rule_3fee857051a3_24 (e : Evidence) :
    review check_3fee857051a3_24 e = .met ↔ fulfilled check_3fee857051a3_24 e :=
  met_iff check_3fee857051a3_24 e
example : tests check_3fee857051a3_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第二十五条（节选）　有防汛任务的城市人民政府，必须根据流域综合规划和江河的防御洪水方案制定本城市的防御洪水方案。
行动与明示依据核对
-/
def check_b7f3355d82a7_25 : Rule := ⟨"有防汛任务的城市人民政府，", .reference, "根据流域综合规划和江河的防御洪水方案", "制定本城市的防御洪水方案"⟩
theorem rule_b7f3355d82a7_25 (e : Evidence) :
    review check_b7f3355d82a7_25 e = .met ↔ fulfilled check_b7f3355d82a7_25 e :=
  met_iff check_b7f3355d82a7_25 e
example : tests check_b7f3355d82a7_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第三十八条（节选）　修复水毁工程所需用，应当优先列入有关主管年度建设计划。
行动优先性核对
-/
def check_b7f3355d82a7_38 : Rule := ⟨"修复水毁工程所需用，", .priority, "优先", "列入有关主管年度建设计划"⟩
theorem rule_b7f3355d82a7_38 (e : Evidence) :
    review check_b7f3355d82a7_38 e = .met ↔ fulfilled check_b7f3355d82a7_38 e :=
  met_iff check_b7f3355d82a7_38 e
example : tests check_b7f3355d82a7_38 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第十四条（节选）　各级人民政府应当切实保护林业经营者合法权益，
办理程度核对
-/
def check_97747815740f_14 : Rule := ⟨"各级人民政府", .quality, "切实", "保护林业经营者合法权益"⟩
theorem rule_97747815740f_14 (e : Evidence) :
    review check_97747815740f_14 e = .met ↔ fulfilled check_97747815740f_14 e :=
  met_iff check_97747815740f_14 e
example : tests check_97747815740f_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第二十三条（节选）　在建设控制地带新建、改建、扩建建设工程，应当依法进行环境影响评价，
行动合法性核对
-/
def check_37f9f0266aea_23 : Rule := ⟨"在建设控制地带新建、改建、扩建建设工程，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_37f9f0266aea_23 (e : Evidence) :
    review check_37f9f0266aea_23 e = .met ↔ fulfilled check_37f9f0266aea_23 e :=
  met_iff check_37f9f0266aea_23 e
example : tests check_37f9f0266aea_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第三条（节选）　各级人民政府有关部门，应当按照各自的职责做好高速公路路政管理工作。
行动与明示依据核对
-/
def check_b7611b55c640_3 : Rule := ⟨"各级人民政府有关部门，", .reference, "按照各自的职责", "做好高速公路路政管理工作"⟩
theorem rule_b7611b55c640_3 (e : Evidence) :
    review check_b7611b55c640_3 e = .met ↔ fulfilled check_b7611b55c640_3 e :=
  met_iff check_b7611b55c640_3 e
example : tests check_b7611b55c640_3 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第二十一条（节选）　高速公路收费站应当按照统一标准设置公告牌，
行动与明示依据核对
-/
def check_b7611b55c640_21 : Rule := ⟨"高速公路收费站", .reference, "按照统一标准", "设置公告牌"⟩
theorem rule_b7611b55c640_21 (e : Evidence) :
    review check_b7611b55c640_21 e = .met ↔ fulfilled check_b7611b55c640_21 e :=
  met_iff check_b7611b55c640_21 e
example : tests check_b7611b55c640_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第十六条（节选）　合作区内的企业、事业单位，必须严格执行环境保护的法律、法规，
办理程度核对
-/
def check_5f28983519d0_16 : Rule := ⟨"合作区内的企业、事业单位，", .quality, "严格", "执行环境保护的法律、法规"⟩
theorem rule_5f28983519d0_16 (e : Evidence) :
    review check_5f28983519d0_16 e = .met ↔ fulfilled check_5f28983519d0_16 e :=
  met_iff check_5f28983519d0_16 e
example : tests check_5f28983519d0_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
