import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第四十七条（节选）　供水用水主管部门及其他有关部门有下列情形之一的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人依法给予处分：
处分对象与直接责任核对
-/
def check_eebe28fada6e_47 : Rule :=
  ⟨"供水用水主管部门及其他有关部门有下列情形之一的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_eebe28fada6e_47 (e : Evidence) :
    (review check_eebe28fada6e_47 e = .supervisorBranch ∨ review check_eebe28fada6e_47 e = .otherBranch) ↔
      identified check_eebe28fada6e_47 e :=
  identified_iff check_eebe28fada6e_47 e
example : tests check_eebe28fada6e_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第七条（节选）　市人民政府有关部门和区（市）县人民政府不履行本条例规定职责的，依法对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_97356cbeecd9_7 : Rule :=
  ⟨"市人民政府有关部门和区（市）县人民政府不履行本条例规定职责的，依法", none, "给予处分"⟩
theorem rule_97356cbeecd9_7 (e : Evidence) :
    (review check_97356cbeecd9_7 e = .supervisorBranch ∨ review check_97356cbeecd9_7 e = .otherBranch) ↔
      identified check_97356cbeecd9_7 e :=
  identified_iff check_97356cbeecd9_7 e
example : tests check_97356cbeecd9_7 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第三十二条（节选）　政府有关部门不履行本规定规定的职责的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_074fdcd7c4ad_32 : Rule :=
  ⟨"政府有关部门不履行本规定规定的职责的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_074fdcd7c4ad_32 (e : Evidence) :
    (review check_074fdcd7c4ad_32 e = .supervisorBranch ∨ review check_074fdcd7c4ad_32 e = .otherBranch) ↔
      identified check_074fdcd7c4ad_32 e :=
  identified_iff check_074fdcd7c4ad_32 e
example : tests check_074fdcd7c4ad_32 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第三十九条（节选）　市人民政府生态环境主管部门及其派出机构、市及有关区（市）县人民政府农业农村主管部门及有关部门，未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_2ee7efad73e6_39 : Rule :=
  ⟨"市人民政府生态环境主管部门及其派出机构、市及有关区（市）县人民政府农业农村主管部门及有关部门，未依照本条例规定履行职责的，", none, "依法给予处分"⟩
theorem rule_2ee7efad73e6_39 (e : Evidence) :
    (review check_2ee7efad73e6_39 e = .supervisorBranch ∨ review check_2ee7efad73e6_39 e = .otherBranch) ↔
      identified check_2ee7efad73e6_39 e :=
  identified_iff check_2ee7efad73e6_39 e
example : tests check_2ee7efad73e6_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
