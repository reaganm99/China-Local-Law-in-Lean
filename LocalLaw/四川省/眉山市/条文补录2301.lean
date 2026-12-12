import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第二十二条（节选）　相关建设项目应当符合规划，并依法履行审批手续。
并列依据核对
-/
def check_e94d9ca5beb4_22 : Rule := ⟨"相关建设项目", "符合规划", .legalBasis "依法", "履行审批手续"⟩
theorem rule_e94d9ca5beb4_22 (e : Evidence) :
    review check_e94d9ca5beb4_22 e = .met ↔ fulfilled check_e94d9ca5beb4_22 e :=
  met_iff check_e94d9ca5beb4_22 e
example : tests check_e94d9ca5beb4_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第四十一条（节选）　区县人民政府有关部门、乡镇人民政府、街道办事处应当按照科学选址、合理设计、因地制宜的原则，在中心村、农村社区综合服务中心、文化活动中心、学校、集贸市场、乡村旅游景点等人口集中区域新建、改建公共厕所，并建立管护机制。
并列行为核对
-/
def check_e94d9ca5beb4_41 : Rule := ⟨"区县人民政府有关部门、乡镇人民政府、街道办事处", "按照科学选址、合理设计、因地制宜的原则，在中心村、农村社区综合服务中心、文化活动中心、学校、集贸市场、乡村旅游景点等人口集中区域新建、改建公共厕所", .none, "建立管护机制"⟩
theorem rule_e94d9ca5beb4_41 (e : Evidence) :
    review check_e94d9ca5beb4_41 e = .met ↔ fulfilled check_e94d9ca5beb4_41 e :=
  met_iff check_e94d9ca5beb4_41 e
example : tests check_e94d9ca5beb4_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_6fd0924362eb_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_6fd0924362eb_26 (e : Evidence) :
    review check_6fd0924362eb_26 e = .met ↔ fulfilled check_6fd0924362eb_26 e :=
  met_iff check_6fd0924362eb_26 e
example : tests check_6fd0924362eb_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第三十六条（节选）　申请时应当提供分期建设计划，明确分期建设内容和时限，并载明优先建设的配套基础设施和公共服务设施。
并列行为核对
-/
def check_adfa622165bf_36 : Rule := ⟨"申请时", "提供分期建设计划，明确分期建设内容和时限", .none, "载明优先建设的配套基础设施和公共服务设施"⟩
theorem rule_adfa622165bf_36 (e : Evidence) :
    review check_adfa622165bf_36 e = .met ↔ fulfilled check_adfa622165bf_36 e :=
  met_iff check_adfa622165bf_36 e
example : tests check_adfa622165bf_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第二十五条（节选）　石化、有机化工、电子、装备制造、工业涂装、包装印刷、家具制造等产生含有挥发性有机物废气的企业应当按照有关规定，管控挥发性有机物的无组织排放，建立并实施挥发性有机物泄漏检测与修复制度，
并列行为核对
-/
def check_5ab7482024a3_25 : Rule := ⟨"石化、有机化工、电子、装备制造、工业涂装、包装印刷、家具制造等产生含有挥发性有机物废气的企业", "按照有关规定，管控挥发性有机物的无组织排放，建立", .none, "实施挥发性有机物泄漏检测与修复制度"⟩
theorem rule_5ab7482024a3_25 (e : Evidence) :
    review check_5ab7482024a3_25 e = .met ↔ fulfilled check_5ab7482024a3_25 e :=
  met_iff check_5ab7482024a3_25 e
example : tests check_5ab7482024a3_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第二十一条（节选）　临时占用道路进行装修施工的，应当依法经过批准，并按照市容环境卫生行政主管部门的要求规范设置和管理围挡，
并列行为核对
-/
def check_97d3876da6a5_21 : Rule := ⟨"临时占用道路进行装修施工的，", "依法经过批准", .none, "按照市容环境卫生行政主管部门的要求规范设置和管理围挡"⟩
theorem rule_97d3876da6a5_21 (e : Evidence) :
    review check_97d3876da6a5_21 e = .met ↔ fulfilled check_97d3876da6a5_21 e :=
  met_iff check_97d3876da6a5_21 e
example : tests check_97d3876da6a5_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第二十二条（节选）　进入眉山市开展经营活动的运营企业，应当接受主管部门的监督、管理，并运用技术手段引导注册用户规范停放共享车辆。
并列行为核对
-/
def check_97d3876da6a5_22 : Rule := ⟨"进入眉山市开展经营活动的运营企业，", "接受主管部门的监督、管理", .none, "运用技术手段引导注册用户规范停放共享车辆"⟩
theorem rule_97d3876da6a5_22 (e : Evidence) :
    review check_97d3876da6a5_22 e = .met ↔ fulfilled check_97d3876da6a5_22 e :=
  met_iff check_97d3876da6a5_22 e
example : tests check_97d3876da6a5_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第十五条（节选）　筹备组应当在居民（村民）委员会指导下制定筹备经费开支预算方案报街道办事处（乡、镇人民政府），并在首次业主大会会议上向全体业主公布筹备经费的使用情况。
并列行为核对
-/
def check_f8d46ccd85fa_15 : Rule := ⟨"筹备组", "在居民（村民）委员会指导下制定筹备经费开支预算方案报街道办事处（乡、镇人民政府）", .none, "在首次业主大会会议上向全体业主公布筹备经费的使用情况"⟩
theorem rule_f8d46ccd85fa_15 (e : Evidence) :
    review check_f8d46ccd85fa_15 e = .met ↔ fulfilled check_f8d46ccd85fa_15 e :=
  met_iff check_f8d46ccd85fa_15 e
example : tests check_f8d46ccd85fa_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第五十七条（节选）　市、区县人民政府应当落实补助资金，并制定具体实施办法，
并列行为核对
-/
def check_f8d46ccd85fa_57 : Rule := ⟨"市、区县人民政府", "落实补助资金", .none, "制定具体实施办法"⟩
theorem rule_f8d46ccd85fa_57 (e : Evidence) :
    review check_f8d46ccd85fa_57 e = .met ↔ fulfilled check_f8d46ccd85fa_57 e :=
  met_iff check_f8d46ccd85fa_57 e
example : tests check_f8d46ccd85fa_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第十三条（节选）　在黑龙滩水库建设生活垃圾收集运输设施应当合理布局，并符合有关标准。
并列行为核对
-/
def check_1b8df62c3d2f_13 : Rule := ⟨"在黑龙滩水库建设生活垃圾收集运输设施", "合理布局", .none, "符合有关标准"⟩
theorem rule_1b8df62c3d2f_13 (e : Evidence) :
    review check_1b8df62c3d2f_13 e = .met ↔ fulfilled check_1b8df62c3d2f_13 e :=
  met_iff check_1b8df62c3d2f_13 e
example : tests check_1b8df62c3d2f_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第十六条（节选）　市、仁寿县人民政府应当根据水功能区划和国家饮用水水源保护区划分技术规范等标准，具体划定黑龙滩水库饮用水水源一级保护区、二级保护区和准保护区，并按照规定设立明确的地理界标和明显的警示标志。
并列行为核对
-/
def check_1b8df62c3d2f_16 : Rule := ⟨"市、仁寿县人民政府", "根据水功能区划和国家饮用水水源保护区划分技术规范等标准，具体划定黑龙滩水库饮用水水源一级保护区、二级保护区和准保护区", .none, "按照规定设立明确的地理界标和明显的警示标志"⟩
theorem rule_1b8df62c3d2f_16 (e : Evidence) :
    review check_1b8df62c3d2f_16 e = .met ↔ fulfilled check_1b8df62c3d2f_16 e :=
  met_iff check_1b8df62c3d2f_16 e
example : tests check_1b8df62c3d2f_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第十八条（节选）　仁寿县人民政府、黑龙滩水库管理机构应当在黑龙滩水库入水口建设拦污格栅，拦截来水漂浮物，并负责日常运营维护。
并列行为核对
-/
def check_1b8df62c3d2f_18 : Rule := ⟨"仁寿县人民政府、黑龙滩水库管理机构", "在黑龙滩水库入水口建设拦污格栅，拦截来水漂浮物", .none, "负责日常运营维护"⟩
theorem rule_1b8df62c3d2f_18 (e : Evidence) :
    review check_1b8df62c3d2f_18 e = .met ↔ fulfilled check_1b8df62c3d2f_18 e :=
  met_iff check_1b8df62c3d2f_18 e
example : tests check_1b8df62c3d2f_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
