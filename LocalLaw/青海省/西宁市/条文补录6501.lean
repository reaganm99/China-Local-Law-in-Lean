import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第四十一条（节选）　市人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_7e740532c39c_41 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_7e740532c39c_41 (e : Evidence) :
    review check_7e740532c39c_41 e = .matched ↔ confirmed check_7e740532c39c_41 e :=
  matched_iff check_7e740532c39c_41 e
example : tests check_7e740532c39c_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第十五条（节选）　划拨或者承包给单位和个人的林地使用权，由所在区（县）人民政府登记机构发放林权证。
明示承办与办理环节
-/
def check_313ea1f1c963_15 : Rule :=
  ⟨"划拨或者承包给单位和个人的林地使用权，", false, .government, "所在区（县）人民政府", .operation, "登记机构发放林权证"⟩
theorem rule_313ea1f1c963_15 (e : Evidence) :
    review check_313ea1f1c963_15 e = .matched ↔ confirmed check_313ea1f1c963_15 e :=
  matched_iff check_313ea1f1c963_15 e
example : tests check_313ea1f1c963_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第二十一条（节选）　林地使用权和林木所有权可依法进行流转，承包方在流转时，应当征求南北山绿化主管部门意见后，由区（县）人民政府办理权属变更登记手续。
明示承办与办理环节
-/
def check_313ea1f1c963_21 : Rule :=
  ⟨"林地使用权和林木所有权可依法进行流转，承包方在流转时，应当征求南北山绿化主管部门意见后，", false, .government, "区（县）人民政府", .operation, "办理权属变更登记手续"⟩
theorem rule_313ea1f1c963_21 (e : Evidence) :
    review check_313ea1f1c963_21 e = .matched ↔ confirmed check_313ea1f1c963_21 e :=
  matched_iff check_313ea1f1c963_21 e
example : tests check_313ea1f1c963_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第四十三条（节选）　违反本条例第二十七条规定，擅自占用和临时占用城市园林绿地的，由园林绿化行政主管部门责令限期退还，
明示承办与办理环节
-/
def check_1afd785b7837_43 : Rule :=
  ⟨"违反本条例第二十七条规定，擅自占用和临时占用城市园林绿地的，", false, .department, "园林绿化行政主管部门", .order, "责令限期退还"⟩
theorem rule_1afd785b7837_43 (e : Evidence) :
    review check_1afd785b7837_43 e = .matched ↔ confirmed check_1afd785b7837_43 e :=
  matched_iff check_1afd785b7837_43 e
example : tests check_1afd785b7837_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第二十六条（节选）　本条例应用中的具体问题，由西宁市人民政府负责解释。
明示承办与办理环节
-/
def check_a064dd8dea17_26 : Rule :=
  ⟨"本条例应用中的具体问题，", false, .government, "西宁市人民政府", .response, "负责解释"⟩
theorem rule_a064dd8dea17_26 (e : Evidence) :
    review check_a064dd8dea17_26 e = .matched ↔ confirmed check_a064dd8dea17_26 e :=
  matched_iff check_a064dd8dea17_26 e
example : tests check_a064dd8dea17_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第八条（节选）　市、县人民政府住房保障房产主管部门应当会同有关部门，根据本地区经济和社会发展规划、国土空间总体规划、年度建设用地计划以及房地产市场供求情况等，编制本地区房地产开发规划和年度计划，报同级人民政府批准后，由人民政府住房保障房产主管部门组织实施。
明示承办与办理环节
-/
def check_9fb75a0608cc_8 : Rule :=
  ⟨"市、县人民政府住房保障房产主管部门应当会同有关部门，根据本地区经济和社会发展规划、国土空间总体规划、年度建设用地计划以及房地产市场供求情况等，编制本地区房地产开发规划和年度计划，报同级人民政府批准后，", false, .department, "人民政府住房保障房产主管部门", .operation, "组织实施"⟩
theorem rule_9fb75a0608cc_8 (e : Evidence) :
    review check_9fb75a0608cc_8 e = .matched ↔ confirmed check_9fb75a0608cc_8 e :=
  matched_iff check_9fb75a0608cc_8 e
example : tests check_9fb75a0608cc_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第五十三条（节选）　违反本条例第三十一条规定，不缴纳垃圾处理费的，由市容环境卫生行政主管部门责令限期缴纳，
明示承办与办理环节
-/
def check_c1b654bc03ab_53 : Rule :=
  ⟨"违反本条例第三十一条规定，不缴纳垃圾处理费的，", false, .department, "市容环境卫生行政主管部门", .order, "责令限期缴纳"⟩
theorem rule_c1b654bc03ab_53 (e : Evidence) :
    review check_c1b654bc03ab_53 e = .matched ↔ confirmed check_c1b654bc03ab_53 e :=
  matched_iff check_c1b654bc03ab_53 e
example : tests check_c1b654bc03ab_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第五十九条（节选）　本条例应用中的具体问题由西宁市人民政府负责解释。
明示承办与办理环节
-/
def check_c1b654bc03ab_59 : Rule :=
  ⟨"本条例应用中的具体问题", false, .government, "西宁市人民政府", .response, "负责解释"⟩
theorem rule_c1b654bc03ab_59 (e : Evidence) :
    review check_c1b654bc03ab_59 e = .matched ↔ confirmed check_c1b654bc03ab_59 e :=
  matched_iff check_c1b654bc03ab_59 e
example : tests check_c1b654bc03ab_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第三十条（节选）　本条例应用中的具体问题由西宁市人民政府负责解释。
明示承办与办理环节
-/
def check_c66e1fa99fdb_30 : Rule :=
  ⟨"本条例应用中的具体问题", false, .government, "西宁市人民政府", .response, "负责解释"⟩
theorem rule_c66e1fa99fdb_30 (e : Evidence) :
    review check_c66e1fa99fdb_30 e = .matched ↔ confirmed check_c66e1fa99fdb_30 e :=
  matched_iff check_c66e1fa99fdb_30 e
example : tests check_c66e1fa99fdb_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第三十一条（节选）　文化旅游、市场监督、行业组织主管部门应当指导、推动旅游市场行业组织制定本市团队旅游线路等旅游产品参考价格，并由旅游行业组织向社会公布。
明示承办与办理环节
-/
def check_282bce5024c0_31 : Rule :=
  ⟨"文化旅游、市场监督、行业组织主管部门应当指导、推动旅游市场行业组织制定本市团队旅游线路等旅游产品参考价格，并", false, .organization, "旅游行业组织", .publication, "向社会公布"⟩
theorem rule_282bce5024c0_31 (e : Evidence) :
    review check_282bce5024c0_31 e = .matched ↔ confirmed check_282bce5024c0_31 e :=
  matched_iff check_282bce5024c0_31 e
example : tests check_282bce5024c0_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第九条（节选）　诉求由12345热线工作机构统一受理，
明示承办与办理环节
-/
def check_2940e00c9d87_9 : Rule :=
  ⟨"诉求", false, .agency, "12345热线工作机构", .operation, "统一受理"⟩
theorem rule_2940e00c9d87_9 (e : Evidence) :
    review check_2940e00c9d87_9 e = .matched ↔ confirmed check_2940e00c9d87_9 e :=
  matched_iff check_2940e00c9d87_9 e
example : tests check_2940e00c9d87_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
原文节选
第三十八条（节选）　本条例的具体应用问题由西宁市人民政府负责解释。
明示承办与办理环节
-/
def check_bafad276c53f_38 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "西宁市人民政府", .response, "负责解释"⟩
theorem rule_bafad276c53f_38 (e : Evidence) :
    review check_bafad276c53f_38 e = .matched ↔ confirmed check_bafad276c53f_38 e :=
  matched_iff check_bafad276c53f_38 e
example : tests check_bafad276c53f_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
