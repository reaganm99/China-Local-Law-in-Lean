import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第五十五条（节选）　违反本条例规定，各级人民政府及有关部门、街道办事处及其工作人员未履行公共文化服务保障和促进职责的，由其上级机关或者监察机关责令限期改正；逾期未改正的，予以通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_41fc1e2ce7db_55 : Rule :=
  ⟨"违反本条例规定，各级人民政府及有关部门、街道办事处及其工作人员未履行公共文化服务保障和促进职责的，由其上级机关或者监察机关责令限期改正；逾期未改正的，予以通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_41fc1e2ce7db_55 (e : Evidence) :
    (review check_41fc1e2ce7db_55 e = .supervisorBranch ∨ review check_41fc1e2ce7db_55 e = .otherBranch) ↔
      identified check_41fc1e2ce7db_55 e :=
  identified_iff check_41fc1e2ce7db_55 e
example : tests check_41fc1e2ce7db_55 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第九十四条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门在大气污染防治工作中，有下列行为之一的，由任免机关或者监察机关按照管理权限，对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_9a0d228dba15_94 : Rule :=
  ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门在大气污染防治工作中，有下列行为之一的，由任免机关或者监察机关按照管理权限，", none, "依法给予行政处分"⟩
theorem rule_9a0d228dba15_94 (e : Evidence) :
    (review check_9a0d228dba15_94 e = .supervisorBranch ∨ review check_9a0d228dba15_94 e = .otherBranch) ↔
      identified check_9a0d228dba15_94 e :=
  identified_iff check_9a0d228dba15_94 e
example : tests check_9a0d228dba15_94 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第二十七条（节选）　社会保险经办机构及其工作人员有下列行为之一的，由人力资源和社会保障行政部门责令改正；给失业保险基金、参保单位或者个人造成损失的，依法承担相应赔偿责任；对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_e62550966361_27 : Rule :=
  ⟨"社会保险经办机构及其工作人员有下列行为之一的，由人力资源和社会保障行政部门责令改正；给失业保险基金、参保单位或者个人造成损失的，依法承担相应赔偿责任；", none, "依法给予处分"⟩
theorem rule_e62550966361_27 (e : Evidence) :
    (review check_e62550966361_27 e = .supervisorBranch ∨ review check_e62550966361_27 e = .otherBranch) ↔
      identified check_e62550966361_27 e :=
  identified_iff check_e62550966361_27 e
example : tests check_e62550966361_27 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第三十七条（节选）　国家农业技术推广机构及其工作人员未依照本办法规定履行职责的，由主管机关责令限期改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_dbe5e9489fa4_37 : Rule :=
  ⟨"国家农业技术推广机构及其工作人员未依照本办法规定履行职责的，由主管机关责令限期改正，通报批评；", none, "依法给予处分"⟩
theorem rule_dbe5e9489fa4_37 (e : Evidence) :
    (review check_dbe5e9489fa4_37 e = .supervisorBranch ∨ review check_dbe5e9489fa4_37 e = .otherBranch) ↔
      identified check_dbe5e9489fa4_37 e :=
  identified_iff check_dbe5e9489fa4_37 e
example : tests check_dbe5e9489fa4_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第五十四条（节选）　学校未按照规定履行预防未成年人犯罪职责的，由教育行政等部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7748fcb17c58_54 : Rule :=
  ⟨"学校未按照规定履行预防未成年人犯罪职责的，由教育行政等部门责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_7748fcb17c58_54 (e : Evidence) :
    (review check_7748fcb17c58_54 e = .supervisorBranch ∨ review check_7748fcb17c58_54 e = .otherBranch) ↔
      identified check_7748fcb17c58_54 e :=
  identified_iff check_7748fcb17c58_54 e
example : tests check_7748fcb17c58_54 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
