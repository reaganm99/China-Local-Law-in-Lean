import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第二十六条（节选）　用人单位未按照规定为劳动者办理档案和社会保险关系转移手续的，由劳动保障主管部门责令改正。
责令事项核对
-/
def check_5978dd261ea6_26 : Rule := ⟨"用人单位未按照规定为劳动者办理档案和社会保险关系转移手续的", "劳动保障主管部门", "", .unmarked, "改正"⟩
theorem rule_5978dd261ea6_26 (e : Evidence) :
    review check_5978dd261ea6_26 e = .matched ↔ matched check_5978dd261ea6_26 e :=
  matched_iff check_5978dd261ea6_26 e
example : tests check_5978dd261ea6_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第三十一条（节选）　用人单位设立劳务派遣单位向本单位或者所属单位派遣劳动者的，由劳动保障主管部门责令改正；
责令事项核对
-/
def check_5978dd261ea6_31 : Rule := ⟨"用人单位设立劳务派遣单位向本单位或者所属单位派遣劳动者的", "劳动保障主管部门", "", .unmarked, "改正"⟩
theorem rule_5978dd261ea6_31 (e : Evidence) :
    review check_5978dd261ea6_31 e = .matched ↔ matched check_5978dd261ea6_31 e :=
  matched_iff check_5978dd261ea6_31 e
example : tests check_5978dd261ea6_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第四十二条（节选）　违反本条例第二十七条第二款规定，建设单位未取得建设工程竣工规划核实文件，组织竣工验收的，由城乡规划主管部门责令改正，
责令事项核对
-/
def check_134f0ac6503e_42 : Rule := ⟨"违反本条例第二十七条第二款规定，建设单位未取得建设工程竣工规划核实文件，组织竣工验收的", "城乡规划主管部门", "", .unmarked, "改正"⟩
theorem rule_134f0ac6503e_42 (e : Evidence) :
    review check_134f0ac6503e_42 e = .matched ↔ matched check_134f0ac6503e_42 e :=
  matched_iff check_134f0ac6503e_42 e
example : tests check_134f0ac6503e_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第四十一条（节选）　违反本办法第三十一条第二款规定，使用排放黑烟等明显可见污染物的非道路移动机械的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_660c78b131a2_41 : Rule := ⟨"违反本办法第三十一条第二款规定，使用排放黑烟等明显可见污染物的非道路移动机械的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_660c78b131a2_41 (e : Evidence) :
    review check_660c78b131a2_41 e = .matched ↔ matched check_660c78b131a2_41 e :=
  matched_iff check_660c78b131a2_41 e
example : tests check_660c78b131a2_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第三十四条（节选）　开发建设单位违反本条例第七条第一款第二项或者第四项规定，未交存首期维修资金的，由综合行政执法部门责令限期改正；
限期指令核对
-/
def check_cc57744a5e67_34 : Rule := ⟨"开发建设单位违反本条例第七条第一款第二项或者第四项规定，未交存首期维修资金的", "综合行政执法部门", "", .deadline, "改正"⟩
theorem rule_cc57744a5e67_34 (e : Evidence) :
    review check_cc57744a5e67_34 e = .matched ↔ matched check_cc57744a5e67_34 e :=
  matched_iff check_cc57744a5e67_34 e
example : tests check_cc57744a5e67_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第二十九条（节选）　违反本办法第十条第二款的规定，擅自将公益性公墓改变为经营性公墓的，由民政部门责令限期改正，
限期指令核对
-/
def check_db227fe0cec8_29 : Rule := ⟨"违反本办法第十条第二款的规定，擅自将公益性公墓改变为经营性公墓的", "民政部门", "", .deadline, "改正"⟩
theorem rule_db227fe0cec8_29 (e : Evidence) :
    review check_db227fe0cec8_29 e = .matched ↔ matched check_db227fe0cec8_29 e :=
  matched_iff check_db227fe0cec8_29 e
example : tests check_db227fe0cec8_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第四十一条（节选）　违反本条例规定，房地产开发企业未在销售现场公示所销售房屋使用的节能材料以及措施、能源消耗指标和保护要求、保温工程保修期等信息，或者未在买卖合同和住宅质量保证书、住宅使用说明书中予以载明的，由综合行政执法部门责令限期改正，
限期指令核对
-/
def check_83ead596ad44_41 : Rule := ⟨"违反本条例规定，房地产开发企业未在销售现场公示所销售房屋使用的节能材料以及措施、能源消耗指标和保护要求、保温工程保修期等信息，或者未在买卖合同和住宅质量保证书、住宅使用说明书中予以载明的", "综合行政执法部门", "", .deadline, "改正"⟩
theorem rule_83ead596ad44_41 (e : Evidence) :
    review check_83ead596ad44_41 e = .matched ↔ matched check_83ead596ad44_41 e :=
  matched_iff check_83ead596ad44_41 e
example : tests check_83ead596ad44_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
