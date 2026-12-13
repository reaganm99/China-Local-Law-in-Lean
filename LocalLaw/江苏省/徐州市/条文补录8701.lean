import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第二十四条（节选）　国有山林经营管理单位未依法履行山林保护职责的，由上级主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_3c4888a1fbf9_24 : Rule :=
  ⟨"国有山林经营管理单位未依法履行山林保护职责的，由上级主管部门", none, "依法给予行政处分"⟩
theorem rule_3c4888a1fbf9_24 (e : Evidence) :
    (review check_3c4888a1fbf9_24 e = .supervisorBranch ∨ review check_3c4888a1fbf9_24 e = .otherBranch) ↔
      identified check_3c4888a1fbf9_24 e :=
  identified_iff check_3c4888a1fbf9_24 e
example : tests check_3c4888a1fbf9_24 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第三十三条（节选）　非法向村集体经济组织收费、摊派、集资或者平调资产的，上级机关应当予以制止，并予通报；已经收取的钱物，由上级机关责令限期归还，情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_430f518651dd_33 : Rule :=
  ⟨"非法向村集体经济组织收费、摊派、集资或者平调资产的，上级机关应当予以制止，并予通报；已经收取的钱物，由上级机关责令限期归还，情节严重的，", none, "依法给予处分"⟩
theorem rule_430f518651dd_33 (e : Evidence) :
    (review check_430f518651dd_33 e = .supervisorBranch ∨ review check_430f518651dd_33 e = .otherBranch) ↔
      identified check_430f518651dd_33 e :=
  identified_iff check_430f518651dd_33 e
example : tests check_430f518651dd_33 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
