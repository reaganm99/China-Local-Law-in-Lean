import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第四十六条（节选）　违反本条例第四十二条规定，互联网租赁非机动车经营管理者未及时整理违规停放车辆，未及时清理占用道路、广场、绿地等公共场所的车辆，未及时回收故障、破损车辆的，由城市管理部门责令限期改正；
限期指令核对
-/
def check_1bd7a1e7e2e0_46 : Rule := ⟨"违反本条例第四十二条规定，互联网租赁非机动车经营管理者未及时整理违规停放车辆，未及时清理占用道路、广场、绿地等公共场所的车辆，未及时回收故障、破损车辆的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_1bd7a1e7e2e0_46 (e : Evidence) :
    review check_1bd7a1e7e2e0_46 e = .matched ↔ matched check_1bd7a1e7e2e0_46 e :=
  matched_iff check_1bd7a1e7e2e0_46 e
example : tests check_1bd7a1e7e2e0_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第二十五条（节选）　违反本条例第十二条第一项规定的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_20a4169b798d_25 : Rule := ⟨"违反本条例第十二条第一项规定的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_20a4169b798d_25 (e : Evidence) :
    review check_20a4169b798d_25 e = .matched ↔ matched check_20a4169b798d_25 e :=
  matched_iff check_20a4169b798d_25 e
example : tests check_20a4169b798d_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
