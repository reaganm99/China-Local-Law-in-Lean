import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第三十三条（节选）　区、县（市）教育行政部门、街道办事处或者乡镇人民政府违反本条例第十三条规定，未采取措施组织适龄儿童、少年入学或者防止辍学的，由市教育行政部门或者区、县（市）人民政府责令限期改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_2f77d31f0e78_33 : Rule :=
  ⟨"区、县（市）教育行政部门、街道办事处或者乡镇人民政府违反本条例第十三条规定，未采取措施组织适龄儿童、少年入学或者防止辍学的，由市教育行政部门或者区、县（市）人民政府责令限期改正、通报批评；情节严重的，", none, "依法给予行政处分"⟩
theorem rule_2f77d31f0e78_33 (e : Evidence) :
    (review check_2f77d31f0e78_33 e = .supervisorBranch ∨ review check_2f77d31f0e78_33 e = .otherBranch) ↔
      identified check_2f77d31f0e78_33 e :=
  identified_iff check_2f77d31f0e78_33 e
example : tests check_2f77d31f0e78_33 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第四十条（节选）　违反本条例的规定，管理中心向他人提供担保的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_6ea5e7686920_40 : Rule :=
  ⟨"违反本条例的规定，管理中心向他人提供担保的，", none, "依法给予行政处分"⟩
theorem rule_6ea5e7686920_40 (e : Evidence) :
    (review check_6ea5e7686920_40 e = .supervisorBranch ∨ review check_6ea5e7686920_40 e = .otherBranch) ↔
      identified check_6ea5e7686920_40 e :=
  identified_iff check_6ea5e7686920_40 e
example : tests check_6ea5e7686920_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第二十二条（节选）　违反本条例第十条规定，新建、改建、扩建居民住宅区未按照规定规划、建设公共体育设施的，或者违反本条例第十二条规定，擅自改变居民住宅区内公共体育设施的用途和功能的，由市或者区、县（市）体育主管部门会同有关部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e2642e249346_22 : Rule :=
  ⟨"违反本条例第十条规定，新建、改建、扩建居民住宅区未按照规定规划、建设公共体育设施的，或者违反本条例第十二条规定，擅自改变居民住宅区内公共体育设施的用途和功能的，由市或者区、县（市）体育主管部门会同有关部门责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_e2642e249346_22 (e : Evidence) :
    (review check_e2642e249346_22 e = .supervisorBranch ∨ review check_e2642e249346_22 e = .otherBranch) ↔
      identified check_e2642e249346_22 e :=
  identified_iff check_e2642e249346_22 e
example : tests check_e2642e249346_22 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第三十九条（节选）　市和区、县（市）人民政府以及有关主管部门在数字经济促进工作中不依法履行职责的，依照法律、法规的规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_290cf068bc0e_39 : Rule :=
  ⟨"市和区、县（市）人民政府以及有关主管部门在数字经济促进工作中不依法履行职责的，依照法律、法规的规定追究责任，", none, "依法给予处分"⟩
theorem rule_290cf068bc0e_39 (e : Evidence) :
    (review check_290cf068bc0e_39 e = .supervisorBranch ∨ review check_290cf068bc0e_39 e = .otherBranch) ↔
      identified check_290cf068bc0e_39 e :=
  identified_iff check_290cf068bc0e_39 e
example : tests check_290cf068bc0e_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第五十八条（节选）　违反本条例规定，滥用职权阻挠、限制、压制科学技术研究开发活动，或者利用职权打压、排挤、刁难科学技术人员的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_c66ead70a2b7_58 : Rule :=
  ⟨"违反本条例规定，滥用职权阻挠、限制、压制科学技术研究开发活动，或者利用职权打压、排挤、刁难科学技术人员的，", none, "依法给予处分"⟩
theorem rule_c66ead70a2b7_58 (e : Evidence) :
    (review check_c66ead70a2b7_58 e = .supervisorBranch ∨ review check_c66ead70a2b7_58 e = .otherBranch) ↔
      identified check_c66ead70a2b7_58 e :=
  identified_iff check_c66ead70a2b7_58 e
example : tests check_c66ead70a2b7_58 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
