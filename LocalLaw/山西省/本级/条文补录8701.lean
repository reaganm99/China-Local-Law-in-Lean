import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第二十二条（节选）　违反本条例规定，未经批准改变公共体育设施性质用途或者减少其面积的，由县级以上人民政府责令改正、限期恢复原状并通报批评;情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_abbdf6758f1d_22 : Rule :=
  ⟨"违反本条例规定，未经批准改变公共体育设施性质用途或者减少其面积的，由县级以上人民政府责令改正、限期恢复原状并通报批评;情节严重的，", none, "依法给予行政处分"⟩
theorem rule_abbdf6758f1d_22 (e : Evidence) :
    (review check_abbdf6758f1d_22 e = .supervisorBranch ∨ review check_abbdf6758f1d_22 e = .otherBranch) ↔
      identified check_abbdf6758f1d_22 e :=
  identified_iff check_abbdf6758f1d_22 e
example : tests check_abbdf6758f1d_22 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第二十三条（节选）　违反本条例规定，未经批准改变学校体育设施性质用途或者减少面积的，由县级以上人民政府教育和体育行政部门依照各自的职责责令改正，限期恢复原状;情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_abbdf6758f1d_23 : Rule :=
  ⟨"违反本条例规定，未经批准改变学校体育设施性质用途或者减少面积的，由县级以上人民政府教育和体育行政部门依照各自的职责责令改正，限期恢复原状;情节严重的，", none, "依法给予行政处分"⟩
theorem rule_abbdf6758f1d_23 (e : Evidence) :
    (review check_abbdf6758f1d_23 e = .supervisorBranch ∨ review check_abbdf6758f1d_23 e = .otherBranch) ↔
      identified check_abbdf6758f1d_23 e :=
  identified_iff check_abbdf6758f1d_23 e
example : tests check_abbdf6758f1d_23 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第二十八条（节选）　违反本条例规定，向农民专业合作社收取费用的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_ea300d78147b_28 : Rule :=
  ⟨"违反本条例规定，向农民专业合作社收取费用的，", none, "依法给予处分"⟩
theorem rule_ea300d78147b_28 (e : Evidence) :
    (review check_ea300d78147b_28 e = .supervisorBranch ∨ review check_ea300d78147b_28 e = .otherBranch) ↔
      identified check_ea300d78147b_28 e :=
  identified_iff check_ea300d78147b_28 e
example : tests check_ea300d78147b_28 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第五十一条（节选）　违反本条例第十九条第一款规定的，由上级人民政府责令改正、通报批评；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_19d203796cb7_51 : Rule :=
  ⟨"违反本条例第十九条第一款规定的，由上级人民政府责令改正、通报批评；", none, "依法给予处分"⟩
theorem rule_19d203796cb7_51 (e : Evidence) :
    (review check_19d203796cb7_51 e = .supervisorBranch ∨ review check_19d203796cb7_51 e = .otherBranch) ↔
      identified check_19d203796cb7_51 e :=
  identified_iff check_19d203796cb7_51 e
example : tests check_19d203796cb7_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第三十四条（节选）　违反本条例规定，擅自变更土地整治项目设计的，由确定项目的主管部门责令限期改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_eda67111f45a_34 : Rule :=
  ⟨"违反本条例规定，擅自变更土地整治项目设计的，由确定项目的主管部门责令限期改正；", none, "依法给予处分"⟩
theorem rule_eda67111f45a_34 (e : Evidence) :
    (review check_eda67111f45a_34 e = .supervisorBranch ∨ review check_eda67111f45a_34 e = .otherBranch) ↔
      identified check_eda67111f45a_34 e :=
  identified_iff check_eda67111f45a_34 e
example : tests check_eda67111f45a_34 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第三十条（节选）　违反本条例规定，公共就业服务机构未依法提供就业服务的，由县级以上人民政府人力资源和社会保障行政部门责令限期改正;逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_6a0607183667_30 : Rule :=
  ⟨"违反本条例规定，公共就业服务机构未依法提供就业服务的，由县级以上人民政府人力资源和社会保障行政部门责令限期改正;逾期未改正的，", none, "依法给予处分"⟩
theorem rule_6a0607183667_30 (e : Evidence) :
    (review check_6a0607183667_30 e = .supervisorBranch ∨ review check_6a0607183667_30 e = .otherBranch) ↔
      identified check_6a0607183667_30 e :=
  identified_iff check_6a0607183667_30 e
example : tests check_6a0607183667_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第三十六条（节选）　县级以上人民政府有关部门及其工作人员对开发区管理机构上报的事项未及时办理，或者干扰开发区管理机构正常行使管理职权，影响工作的，由上级行政机关或者有关部门责令改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ce976d69f611_36 : Rule :=
  ⟨"县级以上人民政府有关部门及其工作人员对开发区管理机构上报的事项未及时办理，或者干扰开发区管理机构正常行使管理职权，影响工作的，由上级行政机关或者有关部门责令改正、通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_ce976d69f611_36 (e : Evidence) :
    (review check_ce976d69f611_36 e = .supervisorBranch ∨ review check_ce976d69f611_36 e = .otherBranch) ↔
      identified check_ce976d69f611_36 e :=
  identified_iff check_ce976d69f611_36 e
example : tests check_ce976d69f611_36 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第四十条（节选）　法律援助机构未按照补贴标准，向法律援助人员支付补贴的，由县级以上人民政府司法行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_5b0efa5aada2_40 : Rule :=
  ⟨"法律援助机构未按照补贴标准，向法律援助人员支付补贴的，由县级以上人民政府司法行政部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_5b0efa5aada2_40 (e : Evidence) :
    (review check_5b0efa5aada2_40 e = .supervisorBranch ∨ review check_5b0efa5aada2_40 e = .otherBranch) ↔
      identified check_5b0efa5aada2_40 e :=
  identified_iff check_5b0efa5aada2_40 e
example : tests check_5b0efa5aada2_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第二十二条（节选）　公务用餐承办方在公务活动中违反本规定造成明显餐饮浪费的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d1ab33cc2c2b_22 : Rule :=
  ⟨"公务用餐承办方在公务活动中违反本规定造成明显餐饮浪费的，", none, "依法给予处分"⟩
theorem rule_d1ab33cc2c2b_22 (e : Evidence) :
    (review check_d1ab33cc2c2b_22 e = .supervisorBranch ∨ review check_d1ab33cc2c2b_22 e = .otherBranch) ↔
      identified check_d1ab33cc2c2b_22 e :=
  identified_iff check_d1ab33cc2c2b_22 e
example : tests check_d1ab33cc2c2b_22 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
