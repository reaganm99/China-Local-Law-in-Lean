import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第三十一条（节选）　违反本条例第十九条的规定，擅自砍伐树木的，由综合行政执法部门责令停止侵害，
责令事项核对
-/
def check_5beb8b9688e2_31 : Rule := ⟨"违反本条例第十九条的规定，擅自砍伐树木的", "综合行政执法部门", "", .unmarked, "停止侵害"⟩
theorem rule_5beb8b9688e2_31 (e : Evidence) :
    review check_5beb8b9688e2_31 e = .matched ↔ matched check_5beb8b9688e2_31 e :=
  matched_iff check_5beb8b9688e2_31 e
example : tests check_5beb8b9688e2_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第三十三条（节选）　违反本条例第二十五条的规定，擅自改变城市绿地用途的，由综合行政执法部门责令限期改正，
限期指令核对
-/
def check_5beb8b9688e2_33 : Rule := ⟨"违反本条例第二十五条的规定，擅自改变城市绿地用途的", "综合行政执法部门", "", .deadline, "改正"⟩
theorem rule_5beb8b9688e2_33 (e : Evidence) :
    review check_5beb8b9688e2_33 e = .matched ↔ matched check_5beb8b9688e2_33 e :=
  matched_iff check_5beb8b9688e2_33 e
example : tests check_5beb8b9688e2_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第四十三条（节选）　违反本条例第三十条规定，没有建设批准文件，在涠洲岛擅自卸载钢筋、砖等建筑材料的，由涠洲岛保护管理机构责令限期改正；
限期指令核对
-/
def check_f3bf2095b7ad_43 : Rule := ⟨"违反本条例第三十条规定，没有建设批准文件，在涠洲岛擅自卸载钢筋、砖等建筑材料的", "涠洲岛保护管理机构", "", .deadline, "改正"⟩
theorem rule_f3bf2095b7ad_43 (e : Evidence) :
    review check_f3bf2095b7ad_43 e = .matched ↔ matched check_f3bf2095b7ad_43 e :=
  matched_iff check_f3bf2095b7ad_43 e
example : tests check_f3bf2095b7ad_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第二十三条（节选）　违反本条例第十三条规定，为非法开采矿产资源提供销售、加工、运输、仓储等协助行为的，或者为非法开采矿产资源及其协助行为提供土地、经营场所、设施、工具、水电等条件的，由相关行政主管部门依法责令停止违法行为。
责令事项核对
-/
def check_acc68d3d4573_23 : Rule := ⟨"违反本条例第十三条规定，为非法开采矿产资源提供销售、加工、运输、仓储等协助行为的，或者为非法开采矿产资源及其协助行为提供土地、经营场所、设施、工具、水电等条件的", "相关行政主管部门", "依法", .unmarked, "停止违法行为"⟩
theorem rule_acc68d3d4573_23 (e : Evidence) :
    review check_acc68d3d4573_23 e = .matched ↔ matched check_acc68d3d4573_23 e :=
  matched_iff check_acc68d3d4573_23 e
example : tests check_acc68d3d4573_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
