import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第四十三条（节选）　综合执法部门安排城市管理执法协管人员从事行政处罚、行政强制工作，或者不制止城市管理执法协管人员从事行政处罚、行政强制工作的，由同级人民政府或者上级行政管理部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d98fb19957b8_43 : Rule :=
  ⟨"综合执法部门安排城市管理执法协管人员从事行政处罚、行政强制工作，或者不制止城市管理执法协管人员从事行政处罚、行政强制工作的，由同级人民政府或者上级行政管理部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_d98fb19957b8_43 (e : Evidence) :
    (review check_d98fb19957b8_43 e = .supervisorBranch ∨ review check_d98fb19957b8_43 e = .otherBranch) ↔
      identified check_d98fb19957b8_43 e :=
  identified_iff check_d98fb19957b8_43 e
example : tests check_d98fb19957b8_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第十九条（节选）　市、区民政、规划、土地、住建、发改、财政和国资管理等行政主管部门未按照本办法规定履行社区居委会服务场所建设保障职责的，由市、区人民政府或者有关机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_55762765ede7_19 : Rule :=
  ⟨"市、区民政、规划、土地、住建、发改、财政和国资管理等行政主管部门未按照本办法规定履行社区居委会服务场所建设保障职责的，由市、区人民政府或者有关机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_55762765ede7_19 (e : Evidence) :
    (review check_55762765ede7_19 e = .supervisorBranch ∨ review check_55762765ede7_19 e = .otherBranch) ↔
      identified check_55762765ede7_19 e :=
  identified_iff check_55762765ede7_19 e
example : tests check_55762765ede7_19 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
