import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第四十四条（节选）　学校违反本条例规定的，由市、县（市、区）教育主管部门按照管理权限责令改正；
责令改正事项核对
-/
def check_538ab0144956_44 : Rule :=
  ⟨"学校违反本条例规定的", "市、县（市、区）教育主管部门按照管理权限", "改正", .unspecified⟩
theorem rule_538ab0144956_44 (e : Evidence) :
    review check_538ab0144956_44 e = .matched ↔ confirmed check_538ab0144956_44 e :=
  matched_iff check_538ab0144956_44 e
example : tests check_538ab0144956_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第三十三条（节选）　居民住宅小区建设单位未按照规定建设、移交配建幼儿园，或者改变配建幼儿园土地用途的，由县级以上人民政府自然资源和规划、住房和城乡建设、教育行政等有关部门按照职责分工责令限期改正，
责令限期改正事项核对
-/
def check_cf6832bcf45d_33 : Rule :=
  ⟨"居民住宅小区建设单位未按照规定建设、移交配建幼儿园，或者改变配建幼儿园土地用途的", "县级以上人民政府自然资源和规划、住房和城乡建设、教育行政等有关部门按照职责分工", "改正", .deadline⟩
theorem rule_cf6832bcf45d_33 (e : Evidence) :
    review check_cf6832bcf45d_33 e = .matched ↔ confirmed check_cf6832bcf45d_33 e :=
  matched_iff check_cf6832bcf45d_33 e
example : tests check_cf6832bcf45d_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第四十六条（节选）　虽经相关审批部门批准，但未按照要求实施的，由市、县级水行政主管部门责令限期改正，
责令限期改正事项核对
-/
def check_9f9076951686_46 : Rule :=
  ⟨"虽经相关审批部门批准，但未按照要求实施的", "市、县级水行政主管部门", "改正", .deadline⟩
theorem rule_9f9076951686_46 (e : Evidence) :
    review check_9f9076951686_46 e = .matched ↔ confirmed check_9f9076951686_46 e :=
  matched_iff check_9f9076951686_46 e
example : tests check_9f9076951686_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
