import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第七十五条（节选）　各级人民政府及有关部门在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_442e73224606_75 : Rule :=
  ⟨"各级人民政府及有关部门在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_442e73224606_75 (e : Evidence) :
    (review check_442e73224606_75 e = .supervisorBranch ∨ review check_442e73224606_75 e = .otherBranch) ↔
      identified check_442e73224606_75 e :=
  identified_iff check_442e73224606_75 e
example : tests check_442e73224606_75 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第二十七条（节选）　违反本条例规定，未经批准擅自变更或者调整可可西里自然遗产地规划的，予以通报批评、责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a5cdea476cfb_27 : Rule :=
  ⟨"违反本条例规定，未经批准擅自变更或者调整可可西里自然遗产地规划的，予以通报批评、责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_a5cdea476cfb_27 (e : Evidence) :
    (review check_a5cdea476cfb_27 e = .supervisorBranch ∨ review check_a5cdea476cfb_27 e = .otherBranch) ↔
      identified check_a5cdea476cfb_27 e :=
  identified_iff check_a5cdea476cfb_27 e
example : tests check_a5cdea476cfb_27 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第五十一条（节选）　市、县级人民政府及房屋征收部门的工作人员在房屋征收与补偿工作中不履行法定职责的，或者滥用职权、玩忽职守、徇私舞弊的，由上级人民政府或者本级人民政府责令改正，通报批评；造成损失的，依法承担赔偿责任；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_4379b9a28128_51 : Rule :=
  ⟨"市、县级人民政府及房屋征收部门的工作人员在房屋征收与补偿工作中不履行法定职责的，或者滥用职权、玩忽职守、徇私舞弊的，由上级人民政府或者本级人民政府责令改正，通报批评；造成损失的，依法承担赔偿责任；", none, "依法给予处分"⟩
theorem rule_4379b9a28128_51 (e : Evidence) :
    (review check_4379b9a28128_51 e = .supervisorBranch ∨ review check_4379b9a28128_51 e = .otherBranch) ↔
      identified check_4379b9a28128_51 e :=
  identified_iff check_4379b9a28128_51 e
example : tests check_4379b9a28128_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第四十八条（节选）　水行政管理部门或者其他有关部门以及水工程管理单位及其工作人员，违反本办法规定，对符合法定条件的取水单位和个人，未在规定期限内办理许可审批手续的；擅自减免或者违反规定收缴水资源费的，由有关部门对直接负责的主管人员和其他直接责任人员予以处分。
处分对象与直接责任核对
-/
def check_df3cae04d503_48 : Rule :=
  ⟨"水行政管理部门或者其他有关部门以及水工程管理单位及其工作人员，违反本办法规定，对符合法定条件的取水单位和个人，未在规定期限内办理许可审批手续的；擅自减免或者违反规定收缴水资源费的，由有关部门", none, "予以处分"⟩
theorem rule_df3cae04d503_48 (e : Evidence) :
    (review check_df3cae04d503_48 e = .supervisorBranch ∨ review check_df3cae04d503_48 e = .otherBranch) ↔
      identified check_df3cae04d503_48 e :=
  identified_iff check_df3cae04d503_48 e
example : tests check_df3cae04d503_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第二十一条（节选）　各级红十字会及其工作人员有下列情形之一的，由同级人民政府审计、民政等部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_47495c5b81e5_21 : Rule :=
  ⟨"各级红十字会及其工作人员有下列情形之一的，由同级人民政府审计、民政等部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_47495c5b81e5_21 (e : Evidence) :
    (review check_47495c5b81e5_21 e = .supervisorBranch ∨ review check_47495c5b81e5_21 e = .otherBranch) ↔
      identified check_47495c5b81e5_21 e :=
  identified_iff check_47495c5b81e5_21 e
example : tests check_47495c5b81e5_21 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第五十四条（节选）　负责审批政府投资项目的机关违反本办法规定，对不符合强制性节能标准的项目予以批准建设的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_c7cf16e358ea_54 : Rule :=
  ⟨"负责审批政府投资项目的机关违反本办法规定，对不符合强制性节能标准的项目予以批准建设的，", none, "依法给予处分"⟩
theorem rule_c7cf16e358ea_54 (e : Evidence) :
    (review check_c7cf16e358ea_54 e = .supervisorBranch ∨ review check_c7cf16e358ea_54 e = .otherBranch) ↔
      identified check_c7cf16e358ea_54 e :=
  identified_iff check_c7cf16e358ea_54 e
example : tests check_c7cf16e358ea_54 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第四十九条（节选）　县级以上人民政府发展改革主管部门和其他有关主管部门及其工作人员在循环经济发展工作中玩忽职守、滥用职权、徇私舞弊的，由本级人民政府或者上一级人民政府有关主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a8790f13aa39_49 : Rule :=
  ⟨"县级以上人民政府发展改革主管部门和其他有关主管部门及其工作人员在循环经济发展工作中玩忽职守、滥用职权、徇私舞弊的，由本级人民政府或者上一级人民政府有关主管部门责令改正，", none, "依法给予处分"⟩
theorem rule_a8790f13aa39_49 (e : Evidence) :
    (review check_a8790f13aa39_49 e = .supervisorBranch ∨ review check_a8790f13aa39_49 e = .otherBranch) ↔
      identified check_a8790f13aa39_49 e :=
  identified_iff check_a8790f13aa39_49 e
example : tests check_a8790f13aa39_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第六十一条（节选）　违反本条例规定，各级人民政府及县级以上人民政府有关部门未履行消防安全责任的，由上级人民政府或者有关主管部门予以通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_355d2b53d59e_61 : Rule :=
  ⟨"违反本条例规定，各级人民政府及县级以上人民政府有关部门未履行消防安全责任的，由上级人民政府或者有关主管部门予以通报批评；", none, "依法给予处分"⟩
theorem rule_355d2b53d59e_61 (e : Evidence) :
    (review check_355d2b53d59e_61 e = .supervisorBranch ∨ review check_355d2b53d59e_61 e = .otherBranch) ↔
      identified check_355d2b53d59e_61 e :=
  identified_iff check_355d2b53d59e_61 e
example : tests check_355d2b53d59e_61 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第三十五条（节选）　违反本条例规定，擅自变更或者调整电信行业发展规划的，予以通报批评、责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_78c568db1442_35 : Rule :=
  ⟨"违反本条例规定，擅自变更或者调整电信行业发展规划的，予以通报批评、责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_78c568db1442_35 (e : Evidence) :
    (review check_78c568db1442_35 e = .supervisorBranch ∨ review check_78c568db1442_35 e = .otherBranch) ↔
      identified check_78c568db1442_35 e :=
  identified_iff check_78c568db1442_35 e
example : tests check_78c568db1442_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第三十九条（节选）　违反本条例规定，省电信管理机构及其他相关部门的工作人员在电信设施建设与保护工作中未履行法定职责，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_78c568db1442_39 : Rule :=
  ⟨"违反本条例规定，省电信管理机构及其他相关部门的工作人员在电信设施建设与保护工作中未履行法定职责，有下列行为之一的，", none, "依法给予处分"⟩
theorem rule_78c568db1442_39 (e : Evidence) :
    (review check_78c568db1442_39 e = .supervisorBranch ∨ review check_78c568db1442_39 e = .otherBranch) ↔
      identified check_78c568db1442_39 e :=
  identified_iff check_78c568db1442_39 e
example : tests check_78c568db1442_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第三十一条（节选）　负有行政许可监督管理职责的机关，未依法履行监督职责或者监督不力，造成严重后果的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_3b67ee5ada2f_31 : Rule :=
  ⟨"负有行政许可监督管理职责的机关，未依法履行监督职责或者监督不力，造成严重后果的，由其上级行政机关或者监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_3b67ee5ada2f_31 (e : Evidence) :
    (review check_3b67ee5ada2f_31 e = .supervisorBranch ∨ review check_3b67ee5ada2f_31 e = .otherBranch) ↔
      identified check_3b67ee5ada2f_31 e :=
  identified_iff check_3b67ee5ada2f_31 e
example : tests check_3b67ee5ada2f_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第五十条（节选）　违反本条例规定，未按照国家规定建设应急避难场所、设置应急避难场所指示标识的，或者未制定地震应急预案的，由县级以上地震工作主管部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_53400582515a_50 : Rule :=
  ⟨"违反本条例规定，未按照国家规定建设应急避难场所、设置应急避难场所指示标识的，或者未制定地震应急预案的，由县级以上地震工作主管部门责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_53400582515a_50 (e : Evidence) :
    (review check_53400582515a_50 e = .supervisorBranch ∨ review check_53400582515a_50 e = .otherBranch) ↔
      identified check_53400582515a_50 e :=
  identified_iff check_53400582515a_50 e
example : tests check_53400582515a_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第五十二条（节选）　违反本条例规定，未经批准擅自变更或者调整高原美丽城镇建设规划的，由上级人民政府责令改正，通报批评；并对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_c25e3eea7ada_52 : Rule :=
  ⟨"违反本条例规定，未经批准擅自变更或者调整高原美丽城镇建设规划的，由上级人民政府责令改正，通报批评；并", none, "依法给予处分"⟩
theorem rule_c25e3eea7ada_52 (e : Evidence) :
    (review check_c25e3eea7ada_52 e = .supervisorBranch ∨ review check_c25e3eea7ada_52 e = .otherBranch) ↔
      identified check_c25e3eea7ada_52 e :=
  identified_iff check_c25e3eea7ada_52 e
example : tests check_c25e3eea7ada_52 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
