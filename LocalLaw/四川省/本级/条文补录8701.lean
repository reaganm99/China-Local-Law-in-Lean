import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第四十九条（节选）　交通行政主管部门及其公路管理机构违反本办法规定，未依法履行公路管理职责的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_2767d51d3de0_49 : Rule :=
  ⟨"交通行政主管部门及其公路管理机构违反本办法规定，未依法履行公路管理职责的，由其上级行政机关或者监察机关责令改正，", none, "依法给予行政处分"⟩
theorem rule_2767d51d3de0_49 (e : Evidence) :
    (review check_2767d51d3de0_49 e = .supervisorBranch ∨ review check_2767d51d3de0_49 e = .otherBranch) ↔
      identified check_2767d51d3de0_49 e :=
  identified_iff check_2767d51d3de0_49 e
example : tests check_2767d51d3de0_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第三十二条（节选）　违反本实施办法规定，侵占、挤占农业技术推广机构资产的，由有权机关追回相关资产，并对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_ad07597c7608_32 : Rule :=
  ⟨"违反本实施办法规定，侵占、挤占农业技术推广机构资产的，由有权机关追回相关资产，并", none, "依法给予处分"⟩
theorem rule_ad07597c7608_32 (e : Evidence) :
    (review check_ad07597c7608_32 e = .supervisorBranch ∨ review check_ad07597c7608_32 e = .otherBranch) ↔
      identified check_ad07597c7608_32 e :=
  identified_iff check_ad07597c7608_32 e
example : tests check_ad07597c7608_32 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第三十三条（节选）　违反本实施办法规定，截留或者挪用用于农业技术推广的资金的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_ad07597c7608_33 : Rule :=
  ⟨"违反本实施办法规定，截留或者挪用用于农业技术推广的资金的，", none, "依法给予处分"⟩
theorem rule_ad07597c7608_33 (e : Evidence) :
    (review check_ad07597c7608_33 e = .supervisorBranch ∨ review check_ad07597c7608_33 e = .otherBranch) ↔
      identified check_ad07597c7608_33 e :=
  identified_iff check_ad07597c7608_33 e
example : tests check_ad07597c7608_33 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第五十条（节选）　违反本实施办法规定，有下列行为之一的，由县级以上地方人民政府有关主管部门责令改正，并依法对直接负责的主管人员和其他直接责任人员给予处分；
处分对象与直接责任核对
-/
def check_37f5db8a9828_50 : Rule :=
  ⟨"违反本实施办法规定，有下列行为之一的，由县级以上地方人民政府有关主管部门责令改正，并依法", none, "给予处分"⟩
theorem rule_37f5db8a9828_50 (e : Evidence) :
    (review check_37f5db8a9828_50 e = .supervisorBranch ∨ review check_37f5db8a9828_50 e = .otherBranch) ↔
      identified check_37f5db8a9828_50 e :=
  identified_iff check_37f5db8a9828_50 e
example : tests check_37f5db8a9828_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第四十一条（节选）　负责审批政府投资项目的机关违反本办法规定，对不符合强制性节能标准的项目予以批准建设的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_085d916a94dc_41 : Rule :=
  ⟨"负责审批政府投资项目的机关违反本办法规定，对不符合强制性节能标准的项目予以批准建设的，", none, "依法给予处分"⟩
theorem rule_085d916a94dc_41 (e : Evidence) :
    (review check_085d916a94dc_41 e = .supervisorBranch ∨ review check_085d916a94dc_41 e = .otherBranch) ↔
      identified check_085d916a94dc_41 e :=
  identified_iff check_085d916a94dc_41 e
example : tests check_085d916a94dc_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第四十条（节选）　交通运输主管部门或者有关部门违反本条例规定，不履行执法协作职责造成严重后果的，由本级人民政府责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_97e1d47f77c0_40 : Rule :=
  ⟨"交通运输主管部门或者有关部门违反本条例规定，不履行执法协作职责造成严重后果的，由本级人民政府责令改正；", none, "依法给予处分"⟩
theorem rule_97e1d47f77c0_40 (e : Evidence) :
    (review check_97e1d47f77c0_40 e = .supervisorBranch ∨ review check_97e1d47f77c0_40 e = .otherBranch) ↔
      identified check_97e1d47f77c0_40 e :=
  identified_iff check_97e1d47f77c0_40 e
example : tests check_97e1d47f77c0_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第五十七条（节选）　违反本条例第三十四条规定，虚构或者伪造扶贫开发项目的，由县级以上地方人民政府扶贫开发项目管理部门取消该项目，并配合财政部门追回已拨付项目资金，对直接负责的主管人员和其他直接责任人员由有关部门依法给予处分；
处分对象及实施权限核对
-/
def check_e3cbfb10407a_57 : Rule :=
  ⟨"违反本条例第三十四条规定，虚构或者伪造扶贫开发项目的，由县级以上地方人民政府扶贫开发项目管理部门取消该项目，并配合财政部门追回已拨付项目资金，", some "由有关部门", "依法给予处分"⟩
theorem rule_e3cbfb10407a_57 (e : Evidence) :
    (review check_e3cbfb10407a_57 e = .supervisorBranch ∨ review check_e3cbfb10407a_57 e = .otherBranch) ↔
      identified check_e3cbfb10407a_57 e :=
  identified_iff check_e3cbfb10407a_57 e
example : tests check_e3cbfb10407a_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第六十六条（节选）　地方各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_bc2c28dcaf05_66 : Rule :=
  ⟨"地方各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门未依照本条例规定履行职责的，", none, "依法给予处分"⟩
theorem rule_bc2c28dcaf05_66 (e : Evidence) :
    (review check_bc2c28dcaf05_66 e = .supervisorBranch ∨ review check_bc2c28dcaf05_66 e = .otherBranch) ↔
      identified check_bc2c28dcaf05_66 e :=
  identified_iff check_bc2c28dcaf05_66 e
example : tests check_bc2c28dcaf05_66 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第五十七条（节选）　违反本条例规定，公共就业创业服务管理机构和基层公共就业创业服务平台未依法提供就业创业服务的，由人力资源社会保障行政部门责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d6911ad3f3a7_57 : Rule :=
  ⟨"违反本条例规定，公共就业创业服务管理机构和基层公共就业创业服务平台未依法提供就业创业服务的，由人力资源社会保障行政部门责令限期改正；逾期未改正的，", none, "依法给予处分"⟩
theorem rule_d6911ad3f3a7_57 (e : Evidence) :
    (review check_d6911ad3f3a7_57 e = .supervisorBranch ∨ review check_d6911ad3f3a7_57 e = .otherBranch) ↔
      identified check_d6911ad3f3a7_57 e :=
  identified_iff check_d6911ad3f3a7_57 e
example : tests check_d6911ad3f3a7_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第四十七条（节选）　县级以上地方人民政府水行政主管部门或者水利工程管理单位及其工作人员徇私舞弊、玩忽职守、滥用职权或者不履行管理职责的，由有关人民政府、上级主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1ef748246169_47 : Rule :=
  ⟨"县级以上地方人民政府水行政主管部门或者水利工程管理单位及其工作人员徇私舞弊、玩忽职守、滥用职权或者不履行管理职责的，由有关人民政府、上级主管部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_1ef748246169_47 (e : Evidence) :
    (review check_1ef748246169_47 e = .supervisorBranch ∨ review check_1ef748246169_47 e = .otherBranch) ↔
      identified check_1ef748246169_47 e :=
  identified_iff check_1ef748246169_47 e
example : tests check_1ef748246169_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第五十二条（节选）　县级以上地方各级人民政府及其有关主管部门，未执行经批准的水资源相关规划，或者未按照规定开展规划水资源论证便批准实施相关规划的，以及实施其他违反水资源保护相关规定行为的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_f870708159c4_52 : Rule :=
  ⟨"县级以上地方各级人民政府及其有关主管部门，未执行经批准的水资源相关规划，或者未按照规定开展规划水资源论证便批准实施相关规划的，以及实施其他违反水资源保护相关规定行为的，由有权机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_f870708159c4_52 (e : Evidence) :
    (review check_f870708159c4_52 e = .supervisorBranch ∨ review check_f870708159c4_52 e = .otherBranch) ↔
      identified check_f870708159c4_52 e :=
  identified_iff check_f870708159c4_52 e
example : tests check_f870708159c4_52 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第三十四条（节选）　地方各级人民政府及其有关部门工作人员在现代农业园区建设和管理工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_2bb447e90871_34 : Rule :=
  ⟨"地方各级人民政府及其有关部门工作人员在现代农业园区建设和管理工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_2bb447e90871_34 (e : Evidence) :
    (review check_2bb447e90871_34 e = .supervisorBranch ∨ review check_2bb447e90871_34 e = .otherBranch) ↔
      identified check_2bb447e90871_34 e :=
  identified_iff check_2bb447e90871_34 e
example : tests check_2bb447e90871_34 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第三十七条（节选）　各级人民政府有关部门未按规定向同级人民政府统计机构提供行政登记资料的，由本级人民政府、上级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分。
处分对象及实施权限核对
-/
def check_931a7814ace7_37 : Rule :=
  ⟨"各级人民政府有关部门未按规定向同级人民政府统计机构提供行政登记资料的，由本级人民政府、上级人民政府统计机构责令改正，予以通报；", some "由任免机关或者监察机关", "依法给予处分"⟩
theorem rule_931a7814ace7_37 (e : Evidence) :
    (review check_931a7814ace7_37 e = .supervisorBranch ∨ review check_931a7814ace7_37 e = .otherBranch) ↔
      identified check_931a7814ace7_37 e :=
  identified_iff check_931a7814ace7_37 e
example : tests check_931a7814ace7_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第六十五条（节选）　违反本条例第十三条规定，未按照要求建设专用地震监测台网的，由县级以上地方人民政府防震减灾工作主管部门或者机构责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_e6dde9287e30_65 : Rule :=
  ⟨"违反本条例第十三条规定，未按照要求建设专用地震监测台网的，由县级以上地方人民政府防震减灾工作主管部门或者机构责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_e6dde9287e30_65 (e : Evidence) :
    (review check_e6dde9287e30_65 e = .supervisorBranch ∨ review check_e6dde9287e30_65 e = .otherBranch) ↔
      identified check_e6dde9287e30_65 e :=
  identified_iff check_e6dde9287e30_65 e
example : tests check_e6dde9287e30_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第六十六条（节选）　违反本条例第十五条规定，未设立强震动监测设施的，由县级以上地方人民政府防震减灾工作主管部门或者机构责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_e6dde9287e30_66 : Rule :=
  ⟨"违反本条例第十五条规定，未设立强震动监测设施的，由县级以上地方人民政府防震减灾工作主管部门或者机构责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_e6dde9287e30_66 (e : Evidence) :
    (review check_e6dde9287e30_66 e = .supervisorBranch ∨ review check_e6dde9287e30_66 e = .otherBranch) ↔
      identified check_e6dde9287e30_66 e :=
  identified_iff check_e6dde9287e30_66 e
example : tests check_e6dde9287e30_66 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
