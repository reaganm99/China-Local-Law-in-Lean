import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第三十三条（节选）　仲裁机构或者境内外仲裁机构在本市设立的独立核算的分支机构、业务机构，设在南沙先行启动区的，按照国家有关规定减按百分之十五的税率征收企业所得税。
单类引用要求核对
-/
def check_30f6a0731878_33 : Rule :=
  ⟨"仲裁机构或者境内外仲裁机构在本市设立的独立核算的分支机构、业务机构，设在南沙先行启动区的，", "按照国家有关规定", .national, none, "减按百分之十五的税率征收企业所得税"⟩
theorem rule_30f6a0731878_33 (e : Evidence) :
    review check_30f6a0731878_33 e = .conforms ↔ aligned check_30f6a0731878_33 e :=
  aligned_iff check_30f6a0731878_33 e
example : tests check_30f6a0731878_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第二十五条（节选）　知识城国有土地使用权出让、租赁收益全额留存知识城管委会，按照国家规定扣除、计提有关费用和政策性资金后，主要用于知识城土地开发和基础设施建设。
单类引用要求核对
-/
def check_49c462488d24_25 : Rule :=
  ⟨"知识城国有土地使用权出让、租赁收益全额留存知识城管委会，", "按照国家规定", .national, none, "扣除、计提有关费用和政策性资金后，主要用于知识城土地开发和基础设施建设"⟩
theorem rule_49c462488d24_25 (e : Evidence) :
    review check_49c462488d24_25 e = .conforms ↔ aligned check_49c462488d24_25 e :=
  aligned_iff check_49c462488d24_25 e
example : tests check_49c462488d24_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第四十五条（节选）　知识城管委会应当协调海关等部门对回国或者来华在知识城工作的高层次留学人才和海外科技专家携带进境自用物品以及科研、教学物品，按照国家规定提供通关便利并落实税收优惠。
单类引用要求核对
-/
def check_49c462488d24_45 : Rule :=
  ⟨"知识城管委会应当协调海关等部门对回国或者来华在知识城工作的高层次留学人才和海外科技专家携带进境自用物品以及科研、教学物品，", "按照国家规定", .national, none, "提供通关便利并落实税收优惠"⟩
theorem rule_49c462488d24_45 (e : Evidence) :
    review check_49c462488d24_45 e = .conforms ↔ aligned check_49c462488d24_45 e :=
  aligned_iff check_49c462488d24_45 e
example : tests check_49c462488d24_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第三十五条（节选）　供水成本和费用由供水单位按照国家有关规定核算，并接受发展改革、市场监督等有关行政管理部门的审核和监督。
单类引用要求核对
-/
def check_4e2181b9fd90_35 : Rule :=
  ⟨"供水成本和费用由供水单位", "按照国家有关规定", .national, none, "核算，并接受发展改革、市场监督等有关行政管理部门的审核和监督"⟩
theorem rule_4e2181b9fd90_35 (e : Evidence) :
    review check_4e2181b9fd90_35 e = .conforms ↔ aligned check_4e2181b9fd90_35 e :=
  aligned_iff check_4e2181b9fd90_35 e
example : tests check_4e2181b9fd90_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第二十七条（节选）　经处理仍无法收回的，申请人民法院按照国家有关规定强制执行。
单类引用要求核对
-/
def check_b0f3d1000090_27 : Rule :=
  ⟨"经处理仍无法收回的，申请人民法院", "按照国家有关规定", .national, none, "强制执行"⟩
theorem rule_b0f3d1000090_27 (e : Evidence) :
    review check_b0f3d1000090_27 e = .conforms ↔ aligned check_b0f3d1000090_27 e :=
  aligned_iff check_b0f3d1000090_27 e
example : tests check_b0f3d1000090_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第二十条（节选）　房地产中介服务收费应当按照国家规定明码标价。
单类引用要求核对
-/
def check_b8ecd6139c28_20 : Rule :=
  ⟨"房地产中介服务收费应当", "按照国家规定", .national, none, "明码标价"⟩
theorem rule_b8ecd6139c28_20 (e : Evidence) :
    review check_b8ecd6139c28_20 e = .conforms ↔ aligned check_b8ecd6139c28_20 e :=
  aligned_iff check_b8ecd6139c28_20 e
example : tests check_b8ecd6139c28_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第五条（节选）　流溪河流域内区人民政府及其有关行政管理部门，依照法律、法规的规定负责本辖区内流溪河流域保护和管理的有关工作。
两类引用要求核对
-/
def check_d74ff28c1361_5 : Rule :=
  ⟨"流溪河流域内区人民政府及其有关行政管理部门，", "依照法律、法规的规定", .laws, (some .regulations), "负责本辖区内流溪河流域保护和管理的有关工作"⟩
theorem rule_d74ff28c1361_5 (e : Evidence) :
    review check_d74ff28c1361_5 e = .conforms ↔ aligned check_d74ff28c1361_5 e :=
  aligned_iff check_d74ff28c1361_5 e
example : tests check_d74ff28c1361_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第十八条（节选）　国家公园、湿地自然保护区、水产种质资源保护区、海洋特别保护区、饮用水水源保护区的设立，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_67d15eb20b3b_18 : Rule :=
  ⟨"国家公园、湿地自然保护区、水产种质资源保护区、海洋特别保护区、饮用水水源保护区的设立，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_67d15eb20b3b_18 (e : Evidence) :
    review check_67d15eb20b3b_18 e = .conforms ↔ aligned check_67d15eb20b3b_18 e :=
  aligned_iff check_67d15eb20b3b_18 e
example : tests check_67d15eb20b3b_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第十条（节选）　屠宰厂（场）依据国家的有关规定设立。
单类引用要求核对
-/
def check_03f283a6cda7_10 : Rule :=
  ⟨"屠宰厂（场）", "依据国家的有关规定", .national, none, "设立"⟩
theorem rule_03f283a6cda7_10 (e : Evidence) :
    review check_03f283a6cda7_10 e = .conforms ↔ aligned check_03f283a6cda7_10 e :=
  aligned_iff check_03f283a6cda7_10 e
example : tests check_03f283a6cda7_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第十四条（节选）　对限期改造、拆除、迁出应当给予补偿的，按照国家的有关规定执行。
单类引用要求核对
-/
def check_3eb914793bf4_14 : Rule :=
  ⟨"对限期改造、拆除、迁出应当给予补偿的，", "按照国家的有关规定", .national, none, "执行"⟩
theorem rule_3eb914793bf4_14 (e : Evidence) :
    review check_3eb914793bf4_14 e = .conforms ↔ aligned check_3eb914793bf4_14 e :=
  aligned_iff check_3eb914793bf4_14 e
example : tests check_3eb914793bf4_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第十六条（节选）　收费标准依照有关法律、法规规定执行。
两类引用要求核对
-/
def check_3eb914793bf4_16 : Rule :=
  ⟨"收费标准", "依照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_3eb914793bf4_16 (e : Evidence) :
    review check_3eb914793bf4_16 e = .conforms ↔ aligned check_3eb914793bf4_16 e :=
  aligned_iff check_3eb914793bf4_16 e
example : tests check_3eb914793bf4_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文节选
第一条（节选）　为了防止城市环境污染，减少噪声、火灾和人身伤亡事故，保障人民生命财产的安全，根据有关法律、法规的规定，结合我市实际，制定本规定。
两类引用要求核对
-/
def check_3476dca8e565_1 : Rule :=
  ⟨"为了防止城市环境污染，减少噪声、火灾和人身伤亡事故，保障人民生命财产的安全，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合我市实际，制定本规定"⟩
theorem rule_3476dca8e565_1 (e : Evidence) :
    review check_3476dca8e565_1 e = .conforms ↔ aligned check_3476dca8e565_1 e :=
  aligned_iff check_3476dca8e565_1 e
example : tests check_3476dca8e565_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
