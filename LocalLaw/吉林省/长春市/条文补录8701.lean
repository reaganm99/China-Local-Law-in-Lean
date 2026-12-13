import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第六十条（节选）　市、县（市）区、乡（镇）人民政府和有关部门、村民委员会在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d99aee4c0f45_60 : Rule :=
  ⟨"市、县（市）区、乡（镇）人民政府和有关部门、村民委员会在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律、法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_d99aee4c0f45_60 (e : Evidence) :
    (review check_d99aee4c0f45_60 e = .supervisorBranch ∨ review check_d99aee4c0f45_60 e = .otherBranch) ↔
      identified check_d99aee4c0f45_60 e :=
  identified_iff check_d99aee4c0f45_60 e
example : tests check_d99aee4c0f45_60 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第三十七条（节选）　体育行政部门及其工作人员，未依照本条例规定履行职责或者对违法行为不查处的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_a12901c45cbf_37 : Rule :=
  ⟨"体育行政部门及其工作人员，未依照本条例规定履行职责或者对违法行为不查处的，由有关部门", none, "依法给予行政处分"⟩
theorem rule_a12901c45cbf_37 (e : Evidence) :
    (review check_a12901c45cbf_37 e = .supervisorBranch ∨ review check_a12901c45cbf_37 e = .otherBranch) ↔
      identified check_a12901c45cbf_37 e :=
  identified_iff check_a12901c45cbf_37 e
example : tests check_a12901c45cbf_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第五十二条（节选）　市、县（市）区人民政府及其工作人员在无疫区建设和管理中，未依法履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_415d0b1a74dd_52 : Rule :=
  ⟨"市、县（市）区人民政府及其工作人员在无疫区建设和管理中，未依法履行职责的，", none, "依法给予处分"⟩
theorem rule_415d0b1a74dd_52 (e : Evidence) :
    (review check_415d0b1a74dd_52 e = .supervisorBranch ∨ review check_415d0b1a74dd_52 e = .otherBranch) ↔
      identified check_415d0b1a74dd_52 e :=
  identified_iff check_415d0b1a74dd_52 e
example : tests check_415d0b1a74dd_52 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第八十条（节选）　违反本条例规定，滥用职权阻挠、限制、压制科学技术研究开发活动，或者利用职权打压、排挤、刁难科学技术人员的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_61cff7ee9619_80 : Rule :=
  ⟨"违反本条例规定，滥用职权阻挠、限制、压制科学技术研究开发活动，或者利用职权打压、排挤、刁难科学技术人员的，", none, "依法给予处分"⟩
theorem rule_61cff7ee9619_80 (e : Evidence) :
    (review check_61cff7ee9619_80 e = .supervisorBranch ∨ review check_61cff7ee9619_80 e = .otherBranch) ↔
      identified check_61cff7ee9619_80 e :=
  identified_iff check_61cff7ee9619_80 e
example : tests check_61cff7ee9619_80 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第四十九条（节选）　市、县（市）区、乡（镇）人民政府，市、县（市）区人民政府统计机构或者有关部门及其负责人有本条例第八条所列违法行为之一的，由上级人民政府、本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处分。
处分对象及实施权限核对
-/
def check_b878de13e74a_49 : Rule :=
  ⟨"市、县（市）区、乡（镇）人民政府，市、县（市）区人民政府统计机构或者有关部门及其负责人有本条例第八条所列违法行为之一的，由上级人民政府、本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；", some "由有权机关", "依法给予处分"⟩
theorem rule_b878de13e74a_49 (e : Evidence) :
    (review check_b878de13e74a_49 e = .supervisorBranch ∨ review check_b878de13e74a_49 e = .otherBranch) ↔
      identified check_b878de13e74a_49 e :=
  identified_iff check_b878de13e74a_49 e
example : tests check_b878de13e74a_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第四十七条（节选）　市、县（市）区人民政府有关部门违反本条例规定，擅自将职责职权清单以外的工作事项交由街道办事处承担的，由本级人民政府予以纠正、通报批评；情节较重的，由有关机关对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_f05c7bb461dc_47 : Rule :=
  ⟨"市、县（市）区人民政府有关部门违反本条例规定，擅自将职责职权清单以外的工作事项交由街道办事处承担的，由本级人民政府予以纠正、通报批评；情节较重的，由有关机关", none, "依法给予处分"⟩
theorem rule_f05c7bb461dc_47 (e : Evidence) :
    (review check_f05c7bb461dc_47 e = .supervisorBranch ∨ review check_f05c7bb461dc_47 e = .otherBranch) ↔
      identified check_f05c7bb461dc_47 e :=
  identified_iff check_f05c7bb461dc_47 e
example : tests check_f05c7bb461dc_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
