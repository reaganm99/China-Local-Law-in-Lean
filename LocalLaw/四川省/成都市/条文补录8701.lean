import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第七十一条（节选）　对玩忽职守、滥用职权、徇私舞弊、收受贿赂、私吞（分）财物、私自使用所扣物品或者拒不履行法定职责的，由有权机关按照有关规定对直接负责的主管人员和其他直接责任人员，依法给予行政处分；
处分对象与直接责任核对
-/
def check_20990d653258_71 : Rule :=
  ⟨"对玩忽职守、滥用职权、徇私舞弊、收受贿赂、私吞（分）财物、私自使用所扣物品或者拒不履行法定职责的，由有权机关按照有关规定", none, "依法给予行政处分"⟩
theorem rule_20990d653258_71 (e : Evidence) :
    (review check_20990d653258_71 e = .supervisorBranch ∨ review check_20990d653258_71 e = .otherBranch) ↔
      identified check_20990d653258_71 e :=
  identified_iff check_20990d653258_71 e
example : tests check_20990d653258_71 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第四十二条（节选）　行政机关及其工作人员，在灌区保护、日常监管、违法行为查处等工作中玩忽职守、滥用职权、徇私舞弊的，由所在单位或者上级主管部门、监察机关依据职权责令改正，通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_54ccddac04ca_42 : Rule :=
  ⟨"行政机关及其工作人员，在灌区保护、日常监管、违法行为查处等工作中玩忽职守、滥用职权、徇私舞弊的，由所在单位或者上级主管部门、监察机关依据职权责令改正，通报批评，并", none, "依法给予处分"⟩
theorem rule_54ccddac04ca_42 (e : Evidence) :
    (review check_54ccddac04ca_42 e = .supervisorBranch ∨ review check_54ccddac04ca_42 e = .otherBranch) ↔
      identified check_54ccddac04ca_42 e :=
  identified_iff check_54ccddac04ca_42 e
example : tests check_54ccddac04ca_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
