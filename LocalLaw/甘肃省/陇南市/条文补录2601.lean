import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第三十五条（节选）　违反本条例第十三条规定，未按照建设工程规划许可证的规定进行建设的，由市、县（区）自然资源部门责令停止建设；
责令事项核对
-/
def check_0eab1c420efe_35 : Rule := ⟨"违反本条例第十三条规定，未按照建设工程规划许可证的规定进行建设的", "市、县（区）自然资源部门", "", .unmarked, "停止建设"⟩
theorem rule_0eab1c420efe_35 (e : Evidence) :
    review check_0eab1c420efe_35 e = .matched ↔ matched check_0eab1c420efe_35 e :=
  matched_iff check_0eab1c420efe_35 e
example : tests check_0eab1c420efe_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第三十六条（节选）　违反本条例第十五条第二款规定，未按照建设工程有关规定验收的，由市、县（区）住建部门责令改正，
责令事项核对
-/
def check_0eab1c420efe_36 : Rule := ⟨"违反本条例第十五条第二款规定，未按照建设工程有关规定验收的", "市、县（区）住建部门", "", .unmarked, "改正"⟩
theorem rule_0eab1c420efe_36 (e : Evidence) :
    review check_0eab1c420efe_36 e = .matched ↔ matched check_0eab1c420efe_36 e :=
  matched_iff check_0eab1c420efe_36 e
example : tests check_0eab1c420efe_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
