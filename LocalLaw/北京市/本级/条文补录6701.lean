import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第五十三条（节选）　历史河湖水系和水文化遗产的保护，应当记录历史功能、位置、形态、材料等历史信息，
同一记录办理事项核对
-/
def check_dfbd274d6aa0_53 : Rule :=
  ⟨"历史河湖水系和水文化遗产的保护，应当", false, .actRecord, "历史功能、位置、形态、材料等历史信息"⟩
theorem rule_dfbd274d6aa0_53 (e : Evidence) :
    review check_dfbd274d6aa0_53 e = .matched ↔ backed check_dfbd274d6aa0_53 e :=
  matched_iff check_dfbd274d6aa0_53 e
example : tests check_dfbd274d6aa0_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第六十条（节选）　保护责任人对历史文化街区、名镇、名村和传统村落的保护利用应当遵守先保护后利用的原则，
同一记录办理事项核对
-/
def check_dfbd274d6aa0_60 : Rule :=
  ⟨"保护责任人对历史文化街区、名镇、名村和传统村落的保护利用应当", false, .actObserve, "先保护后利用的原则"⟩
theorem rule_dfbd274d6aa0_60 (e : Evidence) :
    review check_dfbd274d6aa0_60 e = .matched ↔ backed check_dfbd274d6aa0_60 e :=
  matched_iff check_dfbd274d6aa0_60 e
example : tests check_dfbd274d6aa0_60 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第十条（节选）　在京仲裁机构应当完善仲裁员选定及指定程序，
同一记录办理事项核对
-/
def check_fa5052356a3c_10 : Rule :=
  ⟨"在京仲裁机构应当", false, .actImprove, "仲裁员选定及指定程序"⟩
theorem rule_fa5052356a3c_10 (e : Evidence) :
    review check_fa5052356a3c_10 e = .matched ↔ backed check_fa5052356a3c_10 e :=
  matched_iff check_fa5052356a3c_10 e
example : tests check_fa5052356a3c_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第五十一条（节选）　城市副中心应当健全完善公共服务供给，
同一记录办理事项核对
-/
def check_a6bfe7439702_51 : Rule :=
  ⟨"城市副中心应当", false, .actStrengthen, "完善公共服务供给"⟩
theorem rule_a6bfe7439702_51 (e : Evidence) :
    review check_a6bfe7439702_51 e = .matched ↔ backed check_a6bfe7439702_51 e :=
  matched_iff check_a6bfe7439702_51 e
example : tests check_a6bfe7439702_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第五条（节选）　继续教育可以采取进修班、研修班、学术讲座、学术交流、考察和有计划、有考核的自学等多种形式进行。
同一记录可选事项核对
-/
def check_fb856ee4d24c_5 : Rule :=
  ⟨"继续教育可以", true, .actTake, "进修班、研修班、学术讲座、学术交流、考察和有计划、有考核的自学等多种形式进行"⟩
theorem rule_fb856ee4d24c_5 (e : Evidence) :
    review check_fb856ee4d24c_5 e = .matched ↔ backed check_fb856ee4d24c_5 e :=
  matched_iff check_fb856ee4d24c_5 e
example : tests check_fb856ee4d24c_5 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第十九条（节选）　市市场监督管理、专利管理部门应当建立企业实施假冒专利、专利侵权违法行为的档案，
同一记录办理事项核对
-/
def check_a8bf81800eda_19 : Rule :=
  ⟨"市市场监督管理、专利管理部门应当", false, .actBuild, "企业实施假冒专利、专利侵权违法行为的档案"⟩
theorem rule_a8bf81800eda_19 (e : Evidence) :
    review check_a8bf81800eda_19 e = .matched ↔ backed check_a8bf81800eda_19 e :=
  matched_iff check_a8bf81800eda_19 e
example : tests check_a8bf81800eda_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第十三条（节选）　乡、民族乡、镇人民代表大会设专职主席，有条件的可以配备专职副主席。
同一记录可选事项核对
-/
def check_e99c62bae113_13 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会设专职主席，有条件的可以", true, .actEquip, "专职副主席"⟩
theorem rule_e99c62bae113_13 (e : Evidence) :
    review check_e99c62bae113_13 e = .matched ↔ backed check_e99c62bae113_13 e :=
  matched_iff check_e99c62bae113_13 e
example : tests check_e99c62bae113_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第十条（节选）　常务委员会会议可以组织本市公民旁听，
同一记录可选事项核对
-/
def check_69b9fa6a7fff_10 : Rule :=
  ⟨"常务委员会会议可以", true, .actOrganize, "本市公民旁听"⟩
theorem rule_69b9fa6a7fff_10 (e : Evidence) :
    review check_69b9fa6a7fff_10 e = .matched ↔ backed check_69b9fa6a7fff_10 e :=
  matched_iff check_69b9fa6a7fff_10 e
example : tests check_69b9fa6a7fff_10 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第五十七条（节选）　有关部门应当完善具体措施，
同一记录办理事项核对
-/
def check_00d0640f5c72_57 : Rule :=
  ⟨"有关部门应当", false, .actImprove, "具体措施"⟩
theorem rule_00d0640f5c72_57 (e : Evidence) :
    review check_00d0640f5c72_57 e = .matched ↔ backed check_00d0640f5c72_57 e :=
  matched_iff check_00d0640f5c72_57 e
example : tests check_00d0640f5c72_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第二十二条（节选）　遇有突发事件或者可能引发住房租赁市场系统性风险的紧急情况，市、区人民政府及其有关部门依法发布必要的住房租赁管控措施，租赁当事人应当配合执行。
同一记录办理事项核对
-/
def check_22d355d9b812_22 : Rule :=
  ⟨"遇有突发事件或者可能引发住房租赁市场系统性风险的紧急情况，市、区人民政府及其有关部门依法发布必要的住房租赁管控措施，租赁当事人应当", false, .actAssist, "执行"⟩
theorem rule_22d355d9b812_22 (e : Evidence) :
    review check_22d355d9b812_22 e = .matched ↔ backed check_22d355d9b812_22 e :=
  matched_iff check_22d355d9b812_22 e
example : tests check_22d355d9b812_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第四十六条（节选）　市、区中小企业工作主管部门应当建立拖欠中小企业款项快速受理、调解机制。
同一记录办理事项核对
-/
def check_6c2c6488da41_46 : Rule :=
  ⟨"市、区中小企业工作主管部门应当", false, .actBuild, "拖欠中小企业款项快速受理、调解机制"⟩
theorem rule_6c2c6488da41_46 (e : Evidence) :
    review check_6c2c6488da41_46 e = .matched ↔ backed check_6c2c6488da41_46 e :=
  matched_iff check_6c2c6488da41_46 e
example : tests check_6c2c6488da41_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第五条（节选）　私营企业和个体工商户应当遵守诚实守信的商业道德，
同一记录办理事项核对
-/
def check_30c186e41709_5 : Rule :=
  ⟨"私营企业和个体工商户应当", false, .actObserve, "诚实守信的商业道德"⟩
theorem rule_30c186e41709_5 (e : Evidence) :
    review check_30c186e41709_5 e = .matched ↔ backed check_30c186e41709_5 e :=
  matched_iff check_30c186e41709_5 e
example : tests check_30c186e41709_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第二十三条（节选）　在公园出入口、主要园路、建筑物出入口及公共厕所等处应当设置无障碍设施。
同一记录办理事项核对
-/
def check_ddf273c16e37_23 : Rule :=
  ⟨"在公园出入口、主要园路、建筑物出入口及公共厕所等处应当", false, .actSetUp, "无障碍设施"⟩
theorem rule_ddf273c16e37_23 (e : Evidence) :
    review check_ddf273c16e37_23 e = .matched ↔ backed check_ddf273c16e37_23 e :=
  matched_iff check_ddf273c16e37_23 e
example : tests check_ddf273c16e37_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第四十二条（节选）　非游泳区、非滑冰区、防火区、禁烟区应当设置明显的禁止标志。
同一记录办理事项核对
-/
def check_ddf273c16e37_42 : Rule :=
  ⟨"非游泳区、非滑冰区、防火区、禁烟区应当", false, .actSetUp, "明显的禁止标志"⟩
theorem rule_ddf273c16e37_42 (e : Evidence) :
    review check_ddf273c16e37_42 e = .matched ↔ backed check_ddf273c16e37_42 e :=
  matched_iff check_ddf273c16e37_42 e
example : tests check_ddf273c16e37_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第十三条（节选）　养犬应当缴纳管理服务费。
同一记录办理事项核对
-/
def check_c6ae6edc5ea8_13 : Rule :=
  ⟨"养犬应当", false, .actPay, "管理服务费"⟩
theorem rule_c6ae6edc5ea8_13 (e : Evidence) :
    review check_c6ae6edc5ea8_13 e = .matched ↔ backed check_c6ae6edc5ea8_13 e :=
  matched_iff check_c6ae6edc5ea8_13 e
example : tests check_c6ae6edc5ea8_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第四十七条（节选）　企业作出合并或者分立的决议后，应当通知债权人，
同一记录办理事项核对
-/
def check_60370634f57d_47 : Rule :=
  ⟨"企业作出合并或者分立的决议后，应当", false, .actNotify, "债权人"⟩
theorem rule_60370634f57d_47 (e : Evidence) :
    review check_60370634f57d_47 e = .matched ↔ backed check_60370634f57d_47 e :=
  matched_iff check_60370634f57d_47 e
example : tests check_60370634f57d_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第六条（节选）　制定地方性法规应当遵守法制统一原则，
同一记录办理事项核对
-/
def check_8d2ac0144783_6 : Rule :=
  ⟨"制定地方性法规应当", false, .actObserve, "法制统一原则"⟩
theorem rule_8d2ac0144783_6 (e : Evidence) :
    review check_8d2ac0144783_6 e = .matched ↔ backed check_8d2ac0144783_6 e :=
  matched_iff check_8d2ac0144783_6 e
example : tests check_8d2ac0144783_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第二十八条（节选）　司法行政部门应当建立健全司法鉴定监督检查制度，
同一记录办理事项核对
-/
def check_366595abd7c7_28 : Rule :=
  ⟨"司法行政部门应当", false, .actBuildAndImprove, "司法鉴定监督检查制度"⟩
theorem rule_366595abd7c7_28 (e : Evidence) :
    review check_366595abd7c7_28 e = .matched ↔ backed check_366595abd7c7_28 e :=
  matched_iff check_366595abd7c7_28 e
example : tests check_366595abd7c7_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第七条（节选）　常务委员会应当采取组织视察、调研，
同一记录办理事项核对
-/
def check_40a96db71e92_7 : Rule :=
  ⟨"常务委员会应当", false, .actTake, "组织视察、调研"⟩
theorem rule_40a96db71e92_7 (e : Evidence) :
    review check_40a96db71e92_7 e = .matched ↔ backed check_40a96db71e92_7 e :=
  matched_iff check_40a96db71e92_7 e
example : tests check_40a96db71e92_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第四十一条（节选）　常务委员会听取执法检查报告，由执法检查组组长或者组长委托的副组长报告，法律、法规或者相关法律制度实施机关应当提交书面报告。
同一记录办理事项核对
-/
def check_40a96db71e92_41 : Rule :=
  ⟨"常务委员会听取执法检查报告，由执法检查组组长或者组长委托的副组长报告，法律、法规或者相关法律制度实施机关应当", false, .actSubmit, "书面报告"⟩
theorem rule_40a96db71e92_41 (e : Evidence) :
    review check_40a96db71e92_41 e = .matched ↔ backed check_40a96db71e92_41 e :=
  matched_iff check_40a96db71e92_41 e
example : tests check_40a96db71e92_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第二十三条（节选）　图书馆应当采取阅览、外借、流动借阅等多种方式为读者提供服务，
同一记录办理事项核对
-/
def check_f4d13b260f20_23 : Rule :=
  ⟨"图书馆应当", false, .actTake, "阅览、外借、流动借阅等多种方式为读者提供服务"⟩
theorem rule_f4d13b260f20_23 (e : Evidence) :
    review check_f4d13b260f20_23 e = .matched ↔ backed check_f4d13b260f20_23 e :=
  matched_iff check_f4d13b260f20_23 e
example : tests check_f4d13b260f20_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第三十四条（节选）　土壤中污染物含量超过建设用地土壤污染风险管控标准筛选值的，土壤污染责任人、土地使用权人应当采取防止污染扩散等风险防范措施。
同一记录办理事项核对
-/
def check_d51425112e1d_34 : Rule :=
  ⟨"土壤中污染物含量超过建设用地土壤污染风险管控标准筛选值的，土壤污染责任人、土地使用权人应当", false, .actTake, "防止污染扩散等风险防范措施"⟩
theorem rule_d51425112e1d_34 (e : Evidence) :
    review check_d51425112e1d_34 e = .matched ↔ backed check_d51425112e1d_34 e :=
  matched_iff check_d51425112e1d_34 e
example : tests check_d51425112e1d_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第十四条（节选）　编制控制性详细规划应当落实城市总体规划、分区规划要求，
同一记录办理事项核对
-/
def check_491eeed24ef3_14 : Rule :=
  ⟨"编制控制性详细规划应当", false, .actImplement, "城市总体规划、分区规划要求"⟩
theorem rule_491eeed24ef3_14 (e : Evidence) :
    review check_491eeed24ef3_14 e = .matched ↔ backed check_491eeed24ef3_14 e :=
  matched_iff check_491eeed24ef3_14 e
example : tests check_491eeed24ef3_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第五十二条（节选）　无审批手续、审批手续不全或者现状与原审批不符的建筑，区人民政府应当组织有关部门进行调查、认定，
同一记录办理事项核对
-/
def check_491eeed24ef3_52 : Rule :=
  ⟨"无审批手续、审批手续不全或者现状与原审批不符的建筑，区人民政府应当", false, .actOrganize, "有关部门进行调查、认定"⟩
theorem rule_491eeed24ef3_52 (e : Evidence) :
    review check_491eeed24ef3_52 e = .matched ↔ backed check_491eeed24ef3_52 e :=
  matched_iff check_491eeed24ef3_52 e
example : tests check_491eeed24ef3_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第二十二条（节选）　市和区农业行政主管部门，应当建立基本农田肥力监测网点，
同一记录办理事项核对
-/
def check_afff081e271e_22 : Rule :=
  ⟨"市和区农业行政主管部门，应当", false, .actBuild, "基本农田肥力监测网点"⟩
theorem rule_afff081e271e_22 (e : Evidence) :
    review check_afff081e271e_22 e = .matched ↔ backed check_afff081e271e_22 e :=
  matched_iff check_afff081e271e_22 e
example : tests check_afff081e271e_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第三十九条（节选）　本市对外商投资企业进行检查应当落实行政执法公示制度，
同一记录办理事项核对
-/
def check_2139762f0f55_39 : Rule :=
  ⟨"本市对外商投资企业进行检查应当", false, .actImplement, "行政执法公示制度"⟩
theorem rule_2139762f0f55_39 (e : Evidence) :
    review check_2139762f0f55_39 e = .matched ↔ backed check_2139762f0f55_39 e :=
  matched_iff check_2139762f0f55_39 e
example : tests check_2139762f0f55_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第三条（节选）　大型活动的安全工作应当遵循安全第一、预防为主的方针。
同一记录办理事项核对
-/
def check_6975d7e377d9_3 : Rule :=
  ⟨"大型活动的安全工作应当", false, .actFollow, "安全第一、预防为主的方针"⟩
theorem rule_6975d7e377d9_3 (e : Evidence) :
    review check_6975d7e377d9_3 e = .matched ↔ backed check_6975d7e377d9_3 e :=
  matched_iff check_6975d7e377d9_3 e
example : tests check_6975d7e377d9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第八十四条（节选）　建筑垃圾资源化处置场、渣土消纳场、燃煤电厂贮灰场和垃圾填埋场应当实施分区作业，
同一记录办理事项核对
-/
def check_070b03337fb1_84 : Rule :=
  ⟨"建筑垃圾资源化处置场、渣土消纳场、燃煤电厂贮灰场和垃圾填埋场应当", false, .actApply, "分区作业"⟩
theorem rule_070b03337fb1_84 (e : Evidence) :
    review check_070b03337fb1_84 e = .matched ↔ backed check_070b03337fb1_84 e :=
  matched_iff check_070b03337fb1_84 e
example : tests check_070b03337fb1_84 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第十八条（节选）　各级人民政府应当安排学前教育专项经费，
同一记录办理事项核对
-/
def check_6d5ae69b36cc_18 : Rule :=
  ⟨"各级人民政府应当", false, .actArrange, "学前教育专项经费"⟩
theorem rule_6d5ae69b36cc_18 (e : Evidence) :
    review check_6d5ae69b36cc_18 e = .matched ↔ backed check_6d5ae69b36cc_18 e :=
  matched_iff check_6d5ae69b36cc_18 e
example : tests check_6d5ae69b36cc_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第九条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_c2c574d595ee_9 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_c2c574d595ee_9 (e : Evidence) :
    review check_c2c574d595ee_9 e = .matched ↔ backed check_c2c574d595ee_9 e :=
  matched_iff check_c2c574d595ee_9 e
example : tests check_c2c574d595ee_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第二十一条（节选）　馆藏文物应当设立专库保管，
同一记录办理事项核对
-/
def check_d7fd767c9e16_21 : Rule :=
  ⟨"馆藏文物应当", false, .actCreate, "专库保管"⟩
theorem rule_d7fd767c9e16_21 (e : Evidence) :
    review check_d7fd767c9e16_21 e = .matched ↔ backed check_d7fd767c9e16_21 e :=
  matched_iff check_d7fd767c9e16_21 e
example : tests check_d7fd767c9e16_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第二十九条（节选）　集体所有的和个人所有的以及其他不属于国家所有的档案，档案的所有者有权公布，但必须遵守国家的有关规定，
同一记录办理事项核对
-/
def check_0a6927abf77a_29 : Rule :=
  ⟨"集体所有的和个人所有的以及其他不属于国家所有的档案，档案的所有者有权公布，但必须", false, .actObserve, "国家的有关规定"⟩
theorem rule_0a6927abf77a_29 (e : Evidence) :
    review check_0a6927abf77a_29 e = .matched ↔ backed check_0a6927abf77a_29 e :=
  matched_iff check_0a6927abf77a_29 e
example : tests check_0a6927abf77a_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第十一条（节选）　在水库从事渔业生产活动，必须遵守保护水利工程设施和水源保护的规定，
同一记录办理事项核对
-/
def check_a9d6f84a4a88_11 : Rule :=
  ⟨"在水库从事渔业生产活动，必须", false, .actObserve, "保护水利工程设施和水源保护的规定"⟩
theorem rule_a9d6f84a4a88_11 (e : Evidence) :
    review check_a9d6f84a4a88_11 e = .matched ↔ backed check_a9d6f84a4a88_11 e :=
  matched_iff check_a9d6f84a4a88_11 e
example : tests check_a9d6f84a4a88_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第二条（节选）　在本市行政区域内从事矿产资源开采活动的矿山企业、其他经济组织及个体采矿（以下统称矿山企业），必须遵守《矿山安全法》、《实施条例》和本办法。
同一记录办理事项核对
-/
def check_290ebfbcc630_2 : Rule :=
  ⟨"在本市行政区域内从事矿产资源开采活动的矿山企业、其他经济组织及个体采矿（以下统称矿山企业），必须", false, .actObserve, "《矿山安全法》、《实施条例》和本办法"⟩
theorem rule_290ebfbcc630_2 (e : Evidence) :
    review check_290ebfbcc630_2 e = .matched ↔ backed check_290ebfbcc630_2 e :=
  matched_iff check_290ebfbcc630_2 e
example : tests check_290ebfbcc630_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第七条（节选）　大型矿山企业和矿点较多的区人民政府管理矿山企业的主管部门，应当建立专业矿山抢险救护队，
同一记录办理事项核对
-/
def check_290ebfbcc630_7 : Rule :=
  ⟨"大型矿山企业和矿点较多的区人民政府管理矿山企业的主管部门，应当", false, .actBuild, "专业矿山抢险救护队"⟩
theorem rule_290ebfbcc630_7 (e : Evidence) :
    review check_290ebfbcc630_7 e = .matched ↔ backed check_290ebfbcc630_7 e :=
  matched_iff check_290ebfbcc630_7 e
example : tests check_290ebfbcc630_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第四十七条（节选）　突发事件发生后，发生地乡镇人民政府、街道办事处应当组织进行人员疏散、引导救援等工作，
同一记录办理事项核对
-/
def check_c747a087ce4a_47 : Rule :=
  ⟨"突发事件发生后，发生地乡镇人民政府、街道办事处应当", false, .actOrganize, "进行人员疏散、引导救援等工作"⟩
theorem rule_c747a087ce4a_47 (e : Evidence) :
    review check_c747a087ce4a_47 e = .matched ↔ backed check_c747a087ce4a_47 e :=
  matched_iff check_c747a087ce4a_47 e
example : tests check_c747a087ce4a_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第五条（节选）　红十字会会员应当遵守《中华人民共和国红十字会法》和本办法，
同一记录办理事项核对
-/
def check_660db7bdec4b_5 : Rule :=
  ⟨"红十字会会员应当", false, .actObserve, "《中华人民共和国红十字会法》和本办法"⟩
theorem rule_660db7bdec4b_5 (e : Evidence) :
    review check_660db7bdec4b_5 e = .matched ↔ backed check_660db7bdec4b_5 e :=
  matched_iff check_660db7bdec4b_5 e
example : tests check_660db7bdec4b_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第二十一条（节选）　本市依法征收的教育费附加，应当安排一定比例用于发展职业教育。
同一记录办理事项核对
-/
def check_27499f068498_21 : Rule :=
  ⟨"本市依法征收的教育费附加，应当", false, .actArrange, "一定比例用于发展职业教育"⟩
theorem rule_27499f068498_21 (e : Evidence) :
    review check_27499f068498_21 e = .matched ↔ backed check_27499f068498_21 e :=
  matched_iff check_27499f068498_21 e
example : tests check_27499f068498_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第二十二条（节选）　兼并企业以及转让国有企业产权的企业，应当安排专项资金，
同一记录办理事项核对
-/
def check_27499f068498_22 : Rule :=
  ⟨"兼并企业以及转让国有企业产权的企业，应当", false, .actArrange, "专项资金"⟩
theorem rule_27499f068498_22 (e : Evidence) :
    review check_27499f068498_22 e = .matched ↔ backed check_27499f068498_22 e :=
  matched_iff check_27499f068498_22 e
example : tests check_27499f068498_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第八条（节选）　对山洪可能诱发山体滑坡、崩塌和泥石流地区以及其他山洪易发区，还应当划定重点防治区，
同一记录办理事项核对
-/
def check_48a8b1488034_8 : Rule :=
  ⟨"对山洪可能诱发山体滑坡、崩塌和泥石流地区以及其他山洪易发区，还应当", false, .actDemarcate, "重点防治区"⟩
theorem rule_48a8b1488034_8 (e : Evidence) :
    review check_48a8b1488034_8 e = .matched ↔ backed check_48a8b1488034_8 e :=
  matched_iff check_48a8b1488034_8 e
example : tests check_48a8b1488034_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第十三条（节选）　抗震加固改造方案应当明确具体实施抗震加固改造项目管理人，
同一记录办理事项核对
-/
def check_a031177a6e8e_13 : Rule :=
  ⟨"抗震加固改造方案应当", false, .actSpecify, "具体实施抗震加固改造项目管理人"⟩
theorem rule_a031177a6e8e_13 (e : Evidence) :
    review check_a031177a6e8e_13 e = .matched ↔ backed check_a031177a6e8e_13 e :=
  matched_iff check_a031177a6e8e_13 e
example : tests check_a031177a6e8e_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第三十条（节选）　清真饮食、副食经营单位和食品生产、加工企业应当配备一定比例的有清真饮食习惯的少数民族职工和管理人员，
同一记录办理事项核对
-/
def check_3a418b23f3a3_30 : Rule :=
  ⟨"清真饮食、副食经营单位和食品生产、加工企业应当", false, .actEquip, "一定比例的有清真饮食习惯的少数民族职工和管理人员"⟩
theorem rule_3a418b23f3a3_30 (e : Evidence) :
    review check_3a418b23f3a3_30 e = .matched ↔ backed check_3a418b23f3a3_30 e :=
  matched_iff check_3a418b23f3a3_30 e
example : tests check_3a418b23f3a3_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第二十八条（节选）　政府性资金参与投资建设的新建大型公共建筑应当申请绿色建筑标识，
同一记录办理事项核对
-/
def check_869b4067cc8c_28 : Rule :=
  ⟨"政府性资金参与投资建设的新建大型公共建筑应当", false, .actApplyFor, "绿色建筑标识"⟩
theorem rule_869b4067cc8c_28 (e : Evidence) :
    review check_869b4067cc8c_28 e = .matched ↔ backed check_869b4067cc8c_28 e :=
  matched_iff check_869b4067cc8c_28 e
example : tests check_869b4067cc8c_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第八条（节选）　建设单位应当落实法律法规规定的建设单位责任，
同一记录办理事项核对
-/
def check_635dcb8af2d1_8 : Rule :=
  ⟨"建设单位应当", false, .actImplement, "法律法规规定的建设单位责任"⟩
theorem rule_635dcb8af2d1_8 (e : Evidence) :
    review check_635dcb8af2d1_8 e = .matched ↔ backed check_635dcb8af2d1_8 e :=
  matched_iff check_635dcb8af2d1_8 e
example : tests check_635dcb8af2d1_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第五十九条（节选）　建设单位应当设立工程质量管理部门负责工程质量管理工作，
同一记录办理事项核对
-/
def check_635dcb8af2d1_59 : Rule :=
  ⟨"建设单位应当", false, .actCreate, "工程质量管理部门负责工程质量管理工作"⟩
theorem rule_635dcb8af2d1_59 (e : Evidence) :
    review check_635dcb8af2d1_59 e = .matched ↔ backed check_635dcb8af2d1_59 e :=
  matched_iff check_635dcb8af2d1_59 e
example : tests check_635dcb8af2d1_59 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第四条（节选）　开展志愿服务，应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_1c2eccfbe339_4 : Rule :=
  ⟨"开展志愿服务，应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_1c2eccfbe339_4 (e : Evidence) :
    review check_1c2eccfbe339_4 e = .matched ↔ backed check_1c2eccfbe339_4 e :=
  matched_iff check_1c2eccfbe339_4 e
example : tests check_1c2eccfbe339_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第八条（节选）　城市管理部门和街道办事处、乡镇人民政府应当采取多种方式向社会公众宣传户外广告设施、牌匾标识和标语宣传品的管理要求，
同一记录办理事项核对
-/
def check_a7be32fafc73_8 : Rule :=
  ⟨"城市管理部门和街道办事处、乡镇人民政府应当", false, .actTake, "多种方式向社会公众宣传户外广告设施、牌匾标识和标语宣传品的管理要求"⟩
theorem rule_a7be32fafc73_8 (e : Evidence) :
    review check_a7be32fafc73_8 e = .matched ↔ backed check_a7be32fafc73_8 e :=
  matched_iff check_a7be32fafc73_8 e
example : tests check_a7be32fafc73_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第十一条（节选）　街区户外广告设施设置规划应当明确街区内商业户外广告设施的禁止设置区域、限制设置区域、允许设置区域，
同一记录办理事项核对
-/
def check_a7be32fafc73_11 : Rule :=
  ⟨"街区户外广告设施设置规划应当", false, .actSpecify, "街区内商业户外广告设施的禁止设置区域、限制设置区域、允许设置区域"⟩
theorem rule_a7be32fafc73_11 (e : Evidence) :
    review check_a7be32fafc73_11 e = .matched ↔ backed check_a7be32fafc73_11 e :=
  matched_iff check_a7be32fafc73_11 e
example : tests check_a7be32fafc73_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第四条（节选）　技术交易当事人在技术交易活动中应当遵守相关法律、法规，
同一记录办理事项核对
-/
def check_c045ca4c6261_4 : Rule :=
  ⟨"技术交易当事人在技术交易活动中应当", false, .actObserve, "相关法律、法规"⟩
theorem rule_c045ca4c6261_4 (e : Evidence) :
    review check_c045ca4c6261_4 e = .matched ↔ backed check_c045ca4c6261_4 e :=
  matched_iff check_c045ca4c6261_4 e
example : tests check_c045ca4c6261_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第五十三条（节选）　知识产权等部门应当执行数据知识产权保护规则，
同一记录办理事项核对
-/
def check_38d40b066a52_53 : Rule :=
  ⟨"知识产权等部门应当", false, .actExecute, "数据知识产权保护规则"⟩
theorem rule_38d40b066a52_53 (e : Evidence) :
    review check_38d40b066a52_53 e = .matched ↔ backed check_38d40b066a52_53 e :=
  matched_iff check_38d40b066a52_53 e
example : tests check_38d40b066a52_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第十五条（节选）　在本市行政区域内居住、工作、生活、学习、旅游及从事其他活动的个人，应当遵守文明行为规范和文明行为公约、守则，
同一记录办理事项核对
-/
def check_f169fc7964b5_15 : Rule :=
  ⟨"在本市行政区域内居住、工作、生活、学习、旅游及从事其他活动的个人，应当", false, .actObserve, "文明行为规范和文明行为公约、守则"⟩
theorem rule_f169fc7964b5_15 (e : Evidence) :
    review check_f169fc7964b5_15 e = .matched ↔ backed check_f169fc7964b5_15 e :=
  matched_iff check_f169fc7964b5_15 e
example : tests check_f169fc7964b5_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第三十六条（节选）　景区允许使用扩音设备的，应当划定使用区域和时间，
同一记录办理事项核对
-/
def check_4c578a87a59e_36 : Rule :=
  ⟨"景区允许使用扩音设备的，应当", false, .actDemarcate, "使用区域和时间"⟩
theorem rule_4c578a87a59e_36 (e : Evidence) :
    review check_4c578a87a59e_36 e = .matched ↔ backed check_4c578a87a59e_36 e :=
  matched_iff check_4c578a87a59e_36 e
example : tests check_4c578a87a59e_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第十八条（节选）　学校应当建立学生体质监测制度，
同一记录办理事项核对
-/
def check_1885527c062b_18 : Rule :=
  ⟨"学校应当", false, .actBuild, "学生体质监测制度"⟩
theorem rule_1885527c062b_18 (e : Evidence) :
    review check_1885527c062b_18 e = .matched ↔ backed check_1885527c062b_18 e :=
  matched_iff check_1885527c062b_18 e
example : tests check_1885527c062b_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第三十六条（节选）　以未成年人为服务对象的在线教育网络产品和服务提供者应当遵守内容审核规定，
同一记录办理事项核对
-/
def check_1885527c062b_36 : Rule :=
  ⟨"以未成年人为服务对象的在线教育网络产品和服务提供者应当", false, .actObserve, "内容审核规定"⟩
theorem rule_1885527c062b_36 (e : Evidence) :
    review check_1885527c062b_36 e = .matched ↔ backed check_1885527c062b_36 e :=
  matched_iff check_1885527c062b_36 e
example : tests check_1885527c062b_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第十九条（节选）　机动车排放检验机构对具备远程排放管理功能的重型柴油车、重型燃气车进行定期检验时，应当检查远程排放管理车载终端的联网情况，
同一记录办理事项核对
-/
def check_bb673a918136_19 : Rule :=
  ⟨"机动车排放检验机构对具备远程排放管理功能的重型柴油车、重型燃气车进行定期检验时，应当", false, .actInspect, "远程排放管理车载终端的联网情况"⟩
theorem rule_bb673a918136_19 (e : Evidence) :
    review check_bb673a918136_19 e = .matched ↔ backed check_bb673a918136_19 e :=
  matched_iff check_bb673a918136_19 e
example : tests check_bb673a918136_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第十四条（节选）　殡仪服务人员应当遵守职业道德，
同一记录办理事项核对
-/
def check_fcc798a40ffb_14 : Rule :=
  ⟨"殡仪服务人员应当", false, .actObserve, "职业道德"⟩
theorem rule_fcc798a40ffb_14 (e : Evidence) :
    review check_fcc798a40ffb_14 e = .matched ↔ backed check_fcc798a40ffb_14 e :=
  matched_iff check_fcc798a40ffb_14 e
example : tests check_fcc798a40ffb_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第十一条（节选）　市、有关区人民政府及其有关部门应当落实海河流域综合规划等国家规划要求，
同一记录办理事项核对
-/
def check_a1d28a3cc3d7_11 : Rule :=
  ⟨"市、有关区人民政府及其有关部门应当", false, .actImplement, "海河流域综合规划等国家规划要求"⟩
theorem rule_a1d28a3cc3d7_11 (e : Evidence) :
    review check_a1d28a3cc3d7_11 e = .matched ↔ backed check_a1d28a3cc3d7_11 e :=
  matched_iff check_a1d28a3cc3d7_11 e
example : tests check_a1d28a3cc3d7_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第三十三条（节选）　各责任单位应当落实河湖环境卫生责任，
同一记录办理事项核对
-/
def check_67ba9cb96090_33 : Rule :=
  ⟨"各责任单位应当", false, .actImplement, "河湖环境卫生责任"⟩
theorem rule_67ba9cb96090_33 (e : Evidence) :
    review check_67ba9cb96090_33 e = .matched ↔ backed check_67ba9cb96090_33 e :=
  matched_iff check_67ba9cb96090_33 e
example : tests check_67ba9cb96090_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第三十三条（节选）　建设工程的建设、设计、施工、监理等单位，应当遵守本市禁止和限制使用建筑材料目录的要求。
同一记录办理事项核对
-/
def check_e9ae54ac125c_33 : Rule :=
  ⟨"建设工程的建设、设计、施工、监理等单位，应当", false, .actObserve, "本市禁止和限制使用建筑材料目录的要求"⟩
theorem rule_e9ae54ac125c_33 (e : Evidence) :
    review check_e9ae54ac125c_33 e = .matched ↔ backed check_e9ae54ac125c_33 e :=
  matched_iff check_e9ae54ac125c_33 e
example : tests check_e9ae54ac125c_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第三十三条（节选）　湿地所在地乡镇人民政府和街道办事处应当建立巡查制度，
同一记录办理事项核对
-/
def check_89753a224609_33 : Rule :=
  ⟨"湿地所在地乡镇人民政府和街道办事处应当", false, .actBuild, "巡查制度"⟩
theorem rule_89753a224609_33 (e : Evidence) :
    review check_89753a224609_33 e = .matched ↔ backed check_89753a224609_33 e :=
  matched_iff check_89753a224609_33 e
example : tests check_89753a224609_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第二十四条（节选）　前期物业服务合同期限届满前六个月，街道办事处、乡镇人民政府应当组织业主成立业主大会，
同一记录办理事项核对
-/
def check_f6387d871123_24 : Rule :=
  ⟨"前期物业服务合同期限届满前六个月，街道办事处、乡镇人民政府应当", false, .actOrganize, "业主成立业主大会"⟩
theorem rule_f6387d871123_24 (e : Evidence) :
    review check_f6387d871123_24 e = .matched ↔ backed check_f6387d871123_24 e :=
  matched_iff check_f6387d871123_24 e
example : tests check_f6387d871123_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第六条（节选）　矿产资源总体规划中应当划定禁止开采区、限制开采区和允许开采区，
同一记录办理事项核对
-/
def check_d3a0e77d33e0_6 : Rule :=
  ⟨"矿产资源总体规划中应当", false, .actDemarcate, "禁止开采区、限制开采区和允许开采区"⟩
theorem rule_d3a0e77d33e0_6 (e : Evidence) :
    review check_d3a0e77d33e0_6 e = .matched ↔ backed check_d3a0e77d33e0_6 e :=
  matched_iff check_d3a0e77d33e0_6 e
example : tests check_d3a0e77d33e0_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第二十一条（节选）　从事煤炭开采的矿山企业，除必须遵守《中华人民共和国煤炭法》和《中华人民共和国矿产资源法》外，
同一记录办理事项核对
-/
def check_d3a0e77d33e0_21 : Rule :=
  ⟨"从事煤炭开采的矿山企业，除必须", false, .actObserve, "《中华人民共和国煤炭法》和《中华人民共和国矿产资源法》外"⟩
theorem rule_d3a0e77d33e0_21 (e : Evidence) :
    review check_d3a0e77d33e0_21 e = .matched ↔ backed check_d3a0e77d33e0_21 e :=
  matched_iff check_d3a0e77d33e0_21 e
example : tests check_d3a0e77d33e0_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第二十七条（节选）　探矿权人和采矿权人应当接受地质矿产行政主管部门的检查、监督和指导，
同一记录办理事项核对
-/
def check_d3a0e77d33e0_27 : Rule :=
  ⟨"探矿权人和采矿权人应当", false, .actUndergo, "地质矿产行政主管部门的检查、监督和指导"⟩
theorem rule_d3a0e77d33e0_27 (e : Evidence) :
    review check_d3a0e77d33e0_27 e = .matched ↔ backed check_d3a0e77d33e0_27 e :=
  matched_iff check_d3a0e77d33e0_27 e
example : tests check_d3a0e77d33e0_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第二十四条（节选）　公共绿地建设工程竣工后，市或者区园林绿化部门应当组织验收，
同一记录办理事项核对
-/
def check_0073d439641f_24 : Rule :=
  ⟨"公共绿地建设工程竣工后，市或者区园林绿化部门应当", false, .actOrganize, "验收"⟩
theorem rule_0073d439641f_24 (e : Evidence) :
    review check_0073d439641f_24 e = .matched ↔ backed check_0073d439641f_24 e :=
  matched_iff check_0073d439641f_24 e
example : tests check_0073d439641f_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第七条（节选）　本市应当完善道路运输标准体系和安全服务管理规范，
同一记录办理事项核对
-/
def check_80728dd05c7f_7 : Rule :=
  ⟨"本市应当", false, .actImprove, "道路运输标准体系和安全服务管理规范"⟩
theorem rule_80728dd05c7f_7 (e : Evidence) :
    review check_80728dd05c7f_7 e = .matched ↔ backed check_80728dd05c7f_7 e :=
  matched_iff check_80728dd05c7f_7 e
example : tests check_80728dd05c7f_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
