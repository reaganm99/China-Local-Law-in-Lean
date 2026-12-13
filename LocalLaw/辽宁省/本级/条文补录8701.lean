import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第五十一条（节选）　各级人民政府及其有关部门在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_eb0bbe4c8b6d_51 : Rule :=
  ⟨"各级人民政府及其有关部门在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_eb0bbe4c8b6d_51 (e : Evidence) :
    (review check_eb0bbe4c8b6d_51 e = .supervisorBranch ∨ review check_eb0bbe4c8b6d_51 e = .otherBranch) ↔
      identified check_eb0bbe4c8b6d_51 e :=
  identified_iff check_eb0bbe4c8b6d_51 e
example : tests check_eb0bbe4c8b6d_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第四十四条（节选）　公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7dddee3249dd_44 : Rule :=
  ⟨"公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_7dddee3249dd_44 (e : Evidence) :
    (review check_7dddee3249dd_44 e = .supervisorBranch ∨ review check_7dddee3249dd_44 e = .otherBranch) ↔
      identified check_7dddee3249dd_44 e :=
  identified_iff check_7dddee3249dd_44 e
example : tests check_7dddee3249dd_44 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第三十六条（节选）　各级机关和有关单位及其工作人员违反本条例的规定，侵害企业和企业经营者合法权益的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_53e4e1419acc_36 : Rule :=
  ⟨"各级机关和有关单位及其工作人员违反本条例的规定，侵害企业和企业经营者合法权益的，由有权机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_53e4e1419acc_36 (e : Evidence) :
    (review check_53e4e1419acc_36 e = .supervisorBranch ∨ review check_53e4e1419acc_36 e = .otherBranch) ↔
      identified check_53e4e1419acc_36 e :=
  identified_iff check_53e4e1419acc_36 e
example : tests check_53e4e1419acc_36 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第三十八条（节选）　各级机关和有关单位及其工作人员索取、收受企业财物，或者谋取其他利益，截留、挪用、私分有关财物的，依法予以追缴；对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_53e4e1419acc_38 : Rule :=
  ⟨"各级机关和有关单位及其工作人员索取、收受企业财物，或者谋取其他利益，截留、挪用、私分有关财物的，依法予以追缴；", none, "依法给予处分"⟩
theorem rule_53e4e1419acc_38 (e : Evidence) :
    (review check_53e4e1419acc_38 e = .supervisorBranch ∨ review check_53e4e1419acc_38 e = .otherBranch) ↔
      identified check_53e4e1419acc_38 e :=
  identified_iff check_53e4e1419acc_38 e
example : tests check_53e4e1419acc_38 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第三十七条（节选）　违反本条例第二十二条规定，新建、改建、扩建居民住宅区未按规定规划和建设全民健身设施，或者擅自改变居民住宅区内公共体育设施使用功能的，由县级以上人民政府体育行政部门会同有关部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_8524f5f043c9_37 : Rule :=
  ⟨"违反本条例第二十二条规定，新建、改建、扩建居民住宅区未按规定规划和建设全民健身设施，或者擅自改变居民住宅区内公共体育设施使用功能的，由县级以上人民政府体育行政部门会同有关部门责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_8524f5f043c9_37 (e : Evidence) :
    (review check_8524f5f043c9_37 e = .supervisorBranch ∨ review check_8524f5f043c9_37 e = .otherBranch) ↔
      identified check_8524f5f043c9_37 e :=
  identified_iff check_8524f5f043c9_37 e
example : tests check_8524f5f043c9_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第六十三条（节选）　违反本条例规定，生态环境主管部门或者其他负有固体废物污染环境防治监督管理职责的部门及其工作人员，在固体废物污染环境防治工作中，滥用职权、玩忽职守、徇私舞弊的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_4ccffeecb6d9_63 : Rule :=
  ⟨"违反本条例规定，生态环境主管部门或者其他负有固体废物污染环境防治监督管理职责的部门及其工作人员，在固体废物污染环境防治工作中，滥用职权、玩忽职守、徇私舞弊的，由本级人民政府或者上级人民政府有关部门责令改正，", none, "依法给予处分"⟩
theorem rule_4ccffeecb6d9_63 (e : Evidence) :
    (review check_4ccffeecb6d9_63 e = .supervisorBranch ∨ review check_4ccffeecb6d9_63 e = .otherBranch) ↔
      identified check_4ccffeecb6d9_63 e :=
  identified_iff check_4ccffeecb6d9_63 e
example : tests check_4ccffeecb6d9_63 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第四十九条（节选）　违反本办法规定，未经规划条件核实或者经核实不符合规划条件的建设工程，办理房屋产权登记手续的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_13dc0411ae5a_49 : Rule :=
  ⟨"违反本办法规定，未经规划条件核实或者经核实不符合规划条件的建设工程，办理房屋产权登记手续的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_13dc0411ae5a_49 (e : Evidence) :
    (review check_13dc0411ae5a_49 e = .supervisorBranch ∨ review check_13dc0411ae5a_49 e = .otherBranch) ↔
      identified check_13dc0411ae5a_49 e :=
  identified_iff check_13dc0411ae5a_49 e
example : tests check_13dc0411ae5a_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第五十条（节选）　违反本办法第三十四条规定，城乡规划主管部门违法核发规划许可证的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_13dc0411ae5a_50 : Rule :=
  ⟨"违反本办法第三十四条规定，城乡规划主管部门违法核发规划许可证的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_13dc0411ae5a_50 (e : Evidence) :
    (review check_13dc0411ae5a_50 e = .supervisorBranch ∨ review check_13dc0411ae5a_50 e = .otherBranch) ↔
      identified check_13dc0411ae5a_50 e :=
  identified_iff check_13dc0411ae5a_50 e
example : tests check_13dc0411ae5a_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第五十四条（节选）　职业学校、职业培训机构违反国家有关规定向学生收取费用的，由教育、人力资源社会保障行政部门或者其他有关部门责令退还所收费用；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_b0b24fbeb586_54 : Rule :=
  ⟨"职业学校、职业培训机构违反国家有关规定向学生收取费用的，由教育、人力资源社会保障行政部门或者其他有关部门责令退还所收费用；", none, "依法给予处分"⟩
theorem rule_b0b24fbeb586_54 (e : Evidence) :
    (review check_b0b24fbeb586_54 e = .supervisorBranch ∨ review check_b0b24fbeb586_54 e = .otherBranch) ↔
      identified check_b0b24fbeb586_54 e :=
  identified_iff check_b0b24fbeb586_54 e
example : tests check_b0b24fbeb586_54 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第八十四条（节选）　乡镇人民政府、街道办事处不按照本条例规定履行职责的，对其直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7eb974fe22eb_84 : Rule :=
  ⟨"乡镇人民政府、街道办事处不按照本条例规定履行职责的，", none, "依法给予处分"⟩
theorem rule_7eb974fe22eb_84 (e : Evidence) :
    (review check_7eb974fe22eb_84 e = .supervisorBranch ∨ review check_7eb974fe22eb_84 e = .otherBranch) ↔
      identified check_7eb974fe22eb_84 e :=
  identified_iff check_7eb974fe22eb_84 e
example : tests check_7eb974fe22eb_84 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
