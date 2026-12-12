import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第三十八条（节选）　违反本条例第二十二条第二款规定，物业服务人未按时报送项目负责人基本信息的，由物业管理主管部门责令限期改正；
限期指令核对
-/
def check_f56bef3f9b7c_38 : Rule := ⟨"违反本条例第二十二条第二款规定，物业服务人未按时报送项目负责人基本信息的", "物业管理主管部门", "", .deadline, "改正"⟩
theorem rule_f56bef3f9b7c_38 (e : Evidence) :
    review check_f56bef3f9b7c_38 e = .matched ↔ matched check_f56bef3f9b7c_38 e :=
  matched_iff check_f56bef3f9b7c_38 e
example : tests check_f56bef3f9b7c_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第三十五条（节选）　违反本条例第二十四条第一项、第二项规定的，由市、县（区）人民政府水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_2438e3e147ed_35 : Rule := ⟨"违反本条例第二十四条第一项、第二项规定的", "市、县（区）人民政府水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_2438e3e147ed_35 (e : Evidence) :
    review check_2438e3e147ed_35 e = .matched ↔ matched check_2438e3e147ed_35 e :=
  matched_iff check_2438e3e147ed_35 e
example : tests check_2438e3e147ed_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第二十四条（节选）　违反本条例第十三条第三项规定，毁林开荒、破坏植被，造成林木毁坏的，由县人民政府林业主管部门责令停止违法行为，
责令事项核对
-/
def check_d080b10cadfd_24 : Rule := ⟨"违反本条例第十三条第三项规定，毁林开荒、破坏植被，造成林木毁坏的", "县人民政府林业主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_d080b10cadfd_24 (e : Evidence) :
    review check_d080b10cadfd_24 e = .matched ↔ matched check_d080b10cadfd_24 e :=
  matched_iff check_d080b10cadfd_24 e
example : tests check_d080b10cadfd_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
