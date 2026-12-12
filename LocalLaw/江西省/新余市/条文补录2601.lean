import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第二十六条（节选）　颐养之家设施管理者擅自改变政府投资或者资助建设、配置的颐养之家设施功能和用途的，由市、县（区）人民政府民政部门责令限期改正；
限期指令核对
-/
def check_0ea7872f2569_26 : Rule := ⟨"颐养之家设施管理者擅自改变政府投资或者资助建设、配置的颐养之家设施功能和用途的", "市、县（区）人民政府民政部门", "", .deadline, "改正"⟩
theorem rule_0ea7872f2569_26 (e : Evidence) :
    review check_0ea7872f2569_26 e = .matched ↔ matched check_0ea7872f2569_26 e :=
  matched_iff check_0ea7872f2569_26 e
example : tests check_0ea7872f2569_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第十二条（节选）　违反本条例第八条第二款规定的，由住房和城乡建设、自然资源主管部门责令停止违法行为，
责令事项核对
-/
def check_cc1afb0255c4_12 : Rule := ⟨"违反本条例第八条第二款规定的", "住房和城乡建设、自然资源主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_cc1afb0255c4_12 (e : Evidence) :
    review check_cc1afb0255c4_12 e = .matched ↔ matched check_cc1afb0255c4_12 e :=
  matched_iff check_cc1afb0255c4_12 e
example : tests check_cc1afb0255c4_12 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第十三条（节选）　违反本条例第十条第一项规定，造成林木毁坏的，由林业主管部门责令停止违法行为，
责令事项核对
-/
def check_cc1afb0255c4_13 : Rule := ⟨"违反本条例第十条第一项规定，造成林木毁坏的", "林业主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_cc1afb0255c4_13 (e : Evidence) :
    review check_cc1afb0255c4_13 e = .matched ↔ matched check_cc1afb0255c4_13 e :=
  matched_iff check_cc1afb0255c4_13 e
example : tests check_cc1afb0255c4_13 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
