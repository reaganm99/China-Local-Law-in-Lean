import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第三十八条（节选）　县(市、区)人民政府，市、县(市、区)有关主管部门、乡(镇)人民政府、街道办事处有下列行为之一的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_082a4fa46c50_38 : Rule :=
  ⟨"县(市、区)人民政府，市、县(市、区)有关主管部门、乡(镇)人民政府、街道办事处有下列行为之一的，由其上级行政机关或者监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_082a4fa46c50_38 (e : Evidence) :
    (review check_082a4fa46c50_38 e = .supervisorBranch ∨ review check_082a4fa46c50_38 e = .otherBranch) ↔
      identified check_082a4fa46c50_38 e :=
  identified_iff check_082a4fa46c50_38 e
example : tests check_082a4fa46c50_38 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第四十九条（节选）　有关单位及工作人员不履行平安建设职责的，或者在平安建设工作中玩忽职守、滥用职权、徇私舞弊的，由相关机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_12f1d109c61f_49 : Rule :=
  ⟨"有关单位及工作人员不履行平安建设职责的，或者在平安建设工作中玩忽职守、滥用职权、徇私舞弊的，由相关机关", none, "依法给予处分"⟩
theorem rule_12f1d109c61f_49 (e : Evidence) :
    (review check_12f1d109c61f_49 e = .supervisorBranch ∨ review check_12f1d109c61f_49 e = .otherBranch) ↔
      identified check_12f1d109c61f_49 e :=
  identified_iff check_12f1d109c61f_49 e
example : tests check_12f1d109c61f_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
