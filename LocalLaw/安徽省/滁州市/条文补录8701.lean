import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第三十八条（节选）　违反本条例规定，市和县（市、区）物业管理行政主管部门、街道办事处、乡镇人民政府或者其他有关主管部门及其工作人员有滥用职权、徇私舞弊、玩忽职守行为的，由有关行政机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_a25b383dc692_38 : Rule :=
  ⟨"违反本条例规定，市和县（市、区）物业管理行政主管部门、街道办事处、乡镇人民政府或者其他有关主管部门及其工作人员有滥用职权、徇私舞弊、玩忽职守行为的，由有关行政机关责令改正；", none, "依法给予处分"⟩
theorem rule_a25b383dc692_38 (e : Evidence) :
    (review check_a25b383dc692_38 e = .supervisorBranch ∨ review check_a25b383dc692_38 e = .otherBranch) ↔
      identified check_a25b383dc692_38 e :=
  identified_iff check_a25b383dc692_38 e
example : tests check_a25b383dc692_38 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第二十二条（节选）　有关管理部门及其工作人员违反本条例规定，在餐厨垃圾管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_c34574dd3030_22 : Rule :=
  ⟨"有关管理部门及其工作人员违反本条例规定，在餐厨垃圾管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_c34574dd3030_22 (e : Evidence) :
    (review check_c34574dd3030_22 e = .supervisorBranch ∨ review check_c34574dd3030_22 e = .otherBranch) ↔
      identified check_c34574dd3030_22 e :=
  identified_iff check_c34574dd3030_22 e
example : tests check_c34574dd3030_22 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
