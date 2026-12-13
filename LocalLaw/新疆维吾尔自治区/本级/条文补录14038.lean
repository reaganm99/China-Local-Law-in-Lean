import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第四十条（节选）　农业机械化主管部门、其他有关主管部门及其工作人员违反本条例规定，有下列情形之一的，由有关主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_1feeab2ab626_40 : Rule :=
  ⟨"农业机械化主管部门、其他有关主管部门及其工作人员违反本条例规定，有下列情形之一的，由有关主管部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_1feeab2ab626_40 (e : Evidence) :
    (review check_1feeab2ab626_40 e = .supervisorBranch ∨ review check_1feeab2ab626_40 e = .otherBranch) ↔
      identified check_1feeab2ab626_40 e :=
  identified_iff check_1feeab2ab626_40 e
example : tests check_1feeab2ab626_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第四十三条（节选）　违反本条例规定，在制定政策、审批、核准或者备案投资项目、开发利用资源、安排财政支出时，违反发展规划限制性、禁止性规定的，由发展规划批准机关责令组织实施发展规划的责任单位改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_5d7268523e8a_43 : Rule :=
  ⟨"违反本条例规定，在制定政策、审批、核准或者备案投资项目、开发利用资源、安排财政支出时，违反发展规划限制性、禁止性规定的，由发展规划批准机关责令组织实施发展规划的责任单位改正；情节严重的，", none, "依法给予行政处分"⟩
theorem rule_5d7268523e8a_43 (e : Evidence) :
    (review check_5d7268523e8a_43 e = .supervisorBranch ∨ review check_5d7268523e8a_43 e = .otherBranch) ↔
      identified check_5d7268523e8a_43 e :=
  identified_iff check_5d7268523e8a_43 e
example : tests check_5d7268523e8a_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第四十六条（节选）　工商行政管理部门和其他市场行政监督管理部门的执法人员有下列行为之一的，由各行政执法部门或者上级主管机关责令改正，并依照有关规定对直接负责的主管人员和其他直接责任人给予行政处分；
处分对象与直接责任核对
-/
def check_d1a373923578_46 : Rule :=
  ⟨"工商行政管理部门和其他市场行政监督管理部门的执法人员有下列行为之一的，由各行政执法部门或者上级主管机关责令改正，并依照有关规定", none, "给予行政处分"⟩
theorem rule_d1a373923578_46 (e : Evidence) :
    (review check_d1a373923578_46 e = .supervisorBranch ∨ review check_d1a373923578_46 e = .otherBranch) ↔
      identified check_d1a373923578_46 e :=
  identified_iff check_d1a373923578_46 e
example : tests check_d1a373923578_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第六十二条（节选）　各级人民政府、县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门有下列行为之一的，由其上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_651d17aa03ad_62 : Rule :=
  ⟨"各级人民政府、县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门有下列行为之一的，由其上级主管部门或者监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_651d17aa03ad_62 (e : Evidence) :
    (review check_651d17aa03ad_62 e = .supervisorBranch ∨ review check_651d17aa03ad_62 e = .otherBranch) ↔
      identified check_651d17aa03ad_62 e :=
  identified_iff check_651d17aa03ad_62 e
example : tests check_651d17aa03ad_62 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第二十六条（节选）　天山自然遗产地的有关行政机关违反本条例规定，有下列行为之一的，由县级以上人民政府根据管理权限和程序予以通报批评、责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_9ad033b7f82c_26 : Rule :=
  ⟨"天山自然遗产地的有关行政机关违反本条例规定，有下列行为之一的，由县级以上人民政府根据管理权限和程序予以通报批评、责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_9ad033b7f82c_26 (e : Evidence) :
    (review check_9ad033b7f82c_26 e = .supervisorBranch ∨ review check_9ad033b7f82c_26 e = .otherBranch) ↔
      identified check_9ad033b7f82c_26 e :=
  identified_iff check_9ad033b7f82c_26 e
example : tests check_9ad033b7f82c_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第二十七条（节选）　天山自然遗产管理机构及其工作人员违反本条例规定，有下列行为之一的，由本级人民政府责令改正；情节严重的，根据法定权限和程序，对直接负责的主管人员和其他直接责任人员给予处分：
处分对象与直接责任核对
-/
def check_9ad033b7f82c_27 : Rule :=
  ⟨"天山自然遗产管理机构及其工作人员违反本条例规定，有下列行为之一的，由本级人民政府责令改正；情节严重的，根据法定权限和程序，", none, "给予处分"⟩
theorem rule_9ad033b7f82c_27 (e : Evidence) :
    (review check_9ad033b7f82c_27 e = .supervisorBranch ∨ review check_9ad033b7f82c_27 e = .otherBranch) ↔
      identified check_9ad033b7f82c_27 e :=
  identified_iff check_9ad033b7f82c_27 e
example : tests check_9ad033b7f82c_27 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第五十六条（节选）　县级以上人民政府有关部门在各自职责范围内，对下列行为依法依规进行查处，并对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_161f631e2ab9_56 : Rule :=
  ⟨"县级以上人民政府有关部门在各自职责范围内，对下列行为依法依规进行查处，并", none, "依法给予处分"⟩
theorem rule_161f631e2ab9_56 (e : Evidence) :
    (review check_161f631e2ab9_56 e = .supervisorBranch ∨ review check_161f631e2ab9_56 e = .otherBranch) ↔
      identified check_161f631e2ab9_56 e :=
  identified_iff check_161f631e2ab9_56 e
example : tests check_161f631e2ab9_56 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第三十五条（节选）　国家机关及其工作人员有下列行为之一的，由上级机关或者其所在单位对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_1a0bd231b1a7_35 : Rule :=
  ⟨"国家机关及其工作人员有下列行为之一的，由上级机关或者其所在单位", none, "依法给予处分"⟩
theorem rule_1a0bd231b1a7_35 (e : Evidence) :
    (review check_1a0bd231b1a7_35 e = .supervisorBranch ∨ review check_1a0bd231b1a7_35 e = .otherBranch) ↔
      identified check_1a0bd231b1a7_35 e :=
  identified_iff check_1a0bd231b1a7_35 e
example : tests check_1a0bd231b1a7_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第三十七条（节选）　各级人民政府有关部门、单位及其工作人员，有下列行为之一的，其主管部门或者所在单位对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_1bb28c7ffae0_37 : Rule :=
  ⟨"各级人民政府有关部门、单位及其工作人员，有下列行为之一的，其主管部门或者所在单位", none, "依法给予处分"⟩
theorem rule_1bb28c7ffae0_37 (e : Evidence) :
    (review check_1bb28c7ffae0_37 e = .supervisorBranch ∨ review check_1bb28c7ffae0_37 e = .otherBranch) ↔
      identified check_1bb28c7ffae0_37 e :=
  identified_iff check_1bb28c7ffae0_37 e
example : tests check_1bb28c7ffae0_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第五十八条（节选）　有关人民政府或者城乡规划行政主管部门有下列行为之一的，由上级人民政府、城乡规划行政主管部门或者监察机关责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_751548831eca_58 : Rule :=
  ⟨"有关人民政府或者城乡规划行政主管部门有下列行为之一的，由上级人民政府、城乡规划行政主管部门或者监察机关责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_751548831eca_58 (e : Evidence) :
    (review check_751548831eca_58 e = .supervisorBranch ∨ review check_751548831eca_58 e = .otherBranch) ↔
      identified check_751548831eca_58 e :=
  identified_iff check_751548831eca_58 e
example : tests check_751548831eca_58 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第五十四条（节选）　县级以上人民政府有关部门、公共就业服务机构有下列情形之一的，由其所在单位或者上级主管部门责令限期改正；对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_b55d1ba6d076_54 : Rule :=
  ⟨"县级以上人民政府有关部门、公共就业服务机构有下列情形之一的，由其所在单位或者上级主管部门责令限期改正；", none, "依法给予处分"⟩
theorem rule_b55d1ba6d076_54 (e : Evidence) :
    (review check_b55d1ba6d076_54 e = .supervisorBranch ∨ review check_b55d1ba6d076_54 e = .otherBranch) ↔
      identified check_b55d1ba6d076_54 e :=
  identified_iff check_b55d1ba6d076_54 e
example : tests check_b55d1ba6d076_54 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第四十三条（节选）　档案馆和机关、团体、企业事业单位以及其他组织有下列行为之一的，由县级以上档案主管部门和有关部门予以通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_0a95932082e7_43 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织有下列行为之一的，由县级以上档案主管部门和有关部门予以通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_0a95932082e7_43 (e : Evidence) :
    (review check_0a95932082e7_43 e = .supervisorBranch ∨ review check_0a95932082e7_43 e = .otherBranch) ↔
      identified check_0a95932082e7_43 e :=
  identified_iff check_0a95932082e7_43 e
example : tests check_0a95932082e7_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第三十六条（节选）　违反本办法规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_8e3612cdba1d_36 : Rule :=
  ⟨"违反本办法规定，有下列情形之一的，", none, "依法给予行政处分"⟩
theorem rule_8e3612cdba1d_36 (e : Evidence) :
    (review check_8e3612cdba1d_36 e = .supervisorBranch ∨ review check_8e3612cdba1d_36 e = .otherBranch) ↔
      identified check_8e3612cdba1d_36 e :=
  identified_iff check_8e3612cdba1d_36 e
example : tests check_8e3612cdba1d_36 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第四十一条（节选）　县级以上气象主管机构及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者有关主管部门对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_23e9330b4222_41 : Rule :=
  ⟨"县级以上气象主管机构及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者有关主管部门", none, "依法给予处分"⟩
theorem rule_23e9330b4222_41 (e : Evidence) :
    (review check_23e9330b4222_41 e = .supervisorBranch ∨ review check_23e9330b4222_41 e = .otherBranch) ↔
      identified check_23e9330b4222_41 e :=
  identified_iff check_23e9330b4222_41 e
example : tests check_23e9330b4222_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第十六条（节选）　市场监督管理部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_5b2bb085cd4e_16 : Rule :=
  ⟨"市场监督管理部门有下列行为之一的，", none, "依法给予处分"⟩
theorem rule_5b2bb085cd4e_16 (e : Evidence) :
    (review check_5b2bb085cd4e_16 e = .supervisorBranch ∨ review check_5b2bb085cd4e_16 e = .otherBranch) ↔
      identified check_5b2bb085cd4e_16 e :=
  identified_iff check_5b2bb085cd4e_16 e
example : tests check_5b2bb085cd4e_16 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
