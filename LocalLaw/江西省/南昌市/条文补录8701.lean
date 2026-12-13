import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第四十二条（节选）　乡（镇）人民政府、街道办事处及其工作人员未按照本条例第二十七条规定履行保护责任的，由所在的县（区）人民政府责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1b54e1fab548_42 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处及其工作人员未按照本条例第二十七条规定履行保护责任的，由所在的县（区）人民政府责令改正，", none, "依法给予处分"⟩
theorem rule_1b54e1fab548_42 (e : Evidence) :
    (review check_1b54e1fab548_42 e = .supervisorBranch ∨ review check_1b54e1fab548_42 e = .otherBranch) ↔
      identified check_1b54e1fab548_42 e :=
  identified_iff check_1b54e1fab548_42 e
example : tests check_1b54e1fab548_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第十七条（节选）　违反本规定，将中小学校用地出租、转让、抵押或者移作他用的，由市、区教育主管部门责令限期改正，并对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象与直接责任核对
-/
def check_df496f307854_17 : Rule :=
  ⟨"违反本规定，将中小学校用地出租、转让、抵押或者移作他用的，由市、区教育主管部门责令限期改正，并", none, "依法给予处分"⟩
theorem rule_df496f307854_17 (e : Evidence) :
    (review check_df496f307854_17 e = .supervisorBranch ∨ review check_df496f307854_17 e = .otherBranch) ↔
      identified check_df496f307854_17 e :=
  identified_iff check_df496f307854_17 e
example : tests check_df496f307854_17 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第二十九条（节选）　专项资金征收单位违反本条例规定，擅自扩大征收对象、范围和标准，或者未按照规定使用省财政主管部门统一印制的政府性基金专用票据的，由上级主管部门或者财政主管部门责令改正，对扩大征收的专项资金限期返还，并对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1f655f44a267_29 : Rule :=
  ⟨"专项资金征收单位违反本条例规定，擅自扩大征收对象、范围和标准，或者未按照规定使用省财政主管部门统一印制的政府性基金专用票据的，由上级主管部门或者财政主管部门责令改正，对扩大征收的专项资金限期返还，并", none, "依法给予处分"⟩
theorem rule_1f655f44a267_29 (e : Evidence) :
    (review check_1f655f44a267_29 e = .supervisorBranch ∨ review check_1f655f44a267_29 e = .otherBranch) ↔
      identified check_1f655f44a267_29 e :=
  identified_iff check_1f655f44a267_29 e
example : tests check_1f655f44a267_29 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第三十条（节选）　违反本条例规定，挪用、克扣、截留科学技术计划项目资金的，由资金下达部门责令其限期归还；情节严重的，由所在单位或者主管机关对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_6314b74d9d4b_30 : Rule :=
  ⟨"违反本条例规定，挪用、克扣、截留科学技术计划项目资金的，由资金下达部门责令其限期归还；情节严重的，由所在单位或者主管机关", none, "给予处分"⟩
theorem rule_6314b74d9d4b_30 (e : Evidence) :
    (review check_6314b74d9d4b_30 e = .supervisorBranch ∨ review check_6314b74d9d4b_30 e = .otherBranch) ↔
      identified check_6314b74d9d4b_30 e :=
  identified_iff check_6314b74d9d4b_30 e
example : tests check_6314b74d9d4b_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第三十二条（节选）　违反本条例规定，在科学技术投入活动中弄虚作假的，由所在单位或者主管机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_6314b74d9d4b_32 : Rule :=
  ⟨"违反本条例规定，在科学技术投入活动中弄虚作假的，由所在单位或者主管机关责令改正，", none, "依法给予处分"⟩
theorem rule_6314b74d9d4b_32 (e : Evidence) :
    (review check_6314b74d9d4b_32 e = .supervisorBranch ∨ review check_6314b74d9d4b_32 e = .otherBranch) ↔
      identified check_6314b74d9d4b_32 e :=
  identified_iff check_6314b74d9d4b_32 e
example : tests check_6314b74d9d4b_32 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
