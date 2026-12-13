import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第三十五条（节选）　市、区县人民政府有关部门及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的，责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_c8d13dc5f9ba_35 : Rule :=
  ⟨"市、区县人民政府有关部门及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的，责令改正，", none, "依法给予处分"⟩
theorem rule_c8d13dc5f9ba_35 (e : Evidence) :
    (review check_c8d13dc5f9ba_35 e = .supervisorBranch ∨ review check_c8d13dc5f9ba_35 e = .otherBranch) ↔
      identified check_c8d13dc5f9ba_35 e :=
  identified_iff check_c8d13dc5f9ba_35 e
example : tests check_c8d13dc5f9ba_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第四十三条（节选）　违反本条例规定，负责建设工程竣工验收备案的部门未查验建设工程档案接收证明书办理备案手续的，由建设行政管理部门提请监察机关对直接负责的主管人员和其他直接责任人员给予行政处分。
处分对象与直接责任核对
-/
def check_9c186aef0df5_43 : Rule :=
  ⟨"违反本条例规定，负责建设工程竣工验收备案的部门未查验建设工程档案接收证明书办理备案手续的，由建设行政管理部门提请监察机关", none, "给予行政处分"⟩
theorem rule_9c186aef0df5_43 (e : Evidence) :
    (review check_9c186aef0df5_43 e = .supervisorBranch ∨ review check_9c186aef0df5_43 e = .otherBranch) ↔
      identified check_9c186aef0df5_43 e :=
  identified_iff check_9c186aef0df5_43 e
example : tests check_9c186aef0df5_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第四十六条（节选）　违反本条例规定，城建档案馆因保管不善，致使城乡建设档案损毁、丢失，或者因汇总建设项目、管线信息资料错误，致使在施工中造成损失的，应当依法承担赔偿责任；由建设行政管理部门对直接负责的主管人员和其他直接责任人员给予行政处分。
处分对象与直接责任核对
-/
def check_9c186aef0df5_46 : Rule :=
  ⟨"违反本条例规定，城建档案馆因保管不善，致使城乡建设档案损毁、丢失，或者因汇总建设项目、管线信息资料错误，致使在施工中造成损失的，应当依法承担赔偿责任；由建设行政管理部门", none, "给予行政处分"⟩
theorem rule_9c186aef0df5_46 (e : Evidence) :
    (review check_9c186aef0df5_46 e = .supervisorBranch ∨ review check_9c186aef0df5_46 e = .otherBranch) ↔
      identified check_9c186aef0df5_46 e :=
  identified_iff check_9c186aef0df5_46 e
example : tests check_9c186aef0df5_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第四十条（节选）　行政管理部门违反本条例规定，仍行使已交由城管执法部门集中行使的行政处罚权的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_48651fa8bb4e_40 : Rule :=
  ⟨"行政管理部门违反本条例规定，仍行使已交由城管执法部门集中行使的行政处罚权的，", none, "依法给予处分"⟩
theorem rule_48651fa8bb4e_40 (e : Evidence) :
    (review check_48651fa8bb4e_40 e = .supervisorBranch ∨ review check_48651fa8bb4e_40 e = .otherBranch) ↔
      identified check_48651fa8bb4e_40 e :=
  identified_iff check_48651fa8bb4e_40 e
example : tests check_48651fa8bb4e_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百零一条（节选）　违反本条例第十条第三款规定，街道办事处、镇人民政府或者开发区管理委员会未在规定期限内组织成立首次业主大会筹备组的，由市、区县人民政府责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_299bd6a0a564_101 : Rule :=
  ⟨"违反本条例第十条第三款规定，街道办事处、镇人民政府或者开发区管理委员会未在规定期限内组织成立首次业主大会筹备组的，由市、区县人民政府责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_299bd6a0a564_101 (e : Evidence) :
    (review check_299bd6a0a564_101 e = .supervisorBranch ∨ review check_299bd6a0a564_101 e = .otherBranch) ↔
      identified check_299bd6a0a564_101 e :=
  identified_iff check_299bd6a0a564_101 e
example : tests check_299bd6a0a564_101 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第四十条（节选）　企业实行股份合作制改建时，将国有资产、集体资产低价折股、低价出售或者无偿分给个人的，由其主管部门责令改正，并对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_76c98eb6d021_40 : Rule :=
  ⟨"企业实行股份合作制改建时，将国有资产、集体资产低价折股、低价出售或者无偿分给个人的，由其主管部门责令改正，并", none, "依法给予处分"⟩
theorem rule_76c98eb6d021_40 (e : Evidence) :
    (review check_76c98eb6d021_40 e = .supervisorBranch ∨ review check_76c98eb6d021_40 e = .otherBranch) ↔
      identified check_76c98eb6d021_40 e :=
  identified_iff check_76c98eb6d021_40 e
example : tests check_76c98eb6d021_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
