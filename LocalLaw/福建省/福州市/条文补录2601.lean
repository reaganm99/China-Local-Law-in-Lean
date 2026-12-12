import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第六十三条（节选）　违反本条例第二十条第一项、第二项、第三项规定，阻碍行洪的，由水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_7b43cc60864e_63 : Rule := ⟨"违反本条例第二十条第一项、第二项、第三项规定，阻碍行洪的", "水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_7b43cc60864e_63 (e : Evidence) :
    review check_7b43cc60864e_63 e = .matched ↔ matched check_7b43cc60864e_63 e :=
  matched_iff check_7b43cc60864e_63 e
example : tests check_7b43cc60864e_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第三十二条（节选）　违反本规定第二十九条第一款规定，民办学校未按规定申请终止或者组织清算的，由教育行政部门责令改正。
责令事项核对
-/
def check_03b79c1e8901_32 : Rule := ⟨"违反本规定第二十九条第一款规定，民办学校未按规定申请终止或者组织清算的", "教育行政部门", "", .unmarked, "改正"⟩
theorem rule_03b79c1e8901_32 (e : Evidence) :
    review check_03b79c1e8901_32 e = .matched ↔ matched check_03b79c1e8901_32 e :=
  matched_iff check_03b79c1e8901_32 e
example : tests check_03b79c1e8901_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第三十六条（节选）　违反本办法第二十六条第一款规定，在禁止的区域内使用高排放非道路移动机械的，由市生态环境主管部门或其派出机构责令改正，
责令事项核对
-/
def check_d6b2df6b6a33_36 : Rule := ⟨"违反本办法第二十六条第一款规定，在禁止的区域内使用高排放非道路移动机械的", "市生态环境主管部门或其派出机构", "", .unmarked, "改正"⟩
theorem rule_d6b2df6b6a33_36 (e : Evidence) :
    review check_d6b2df6b6a33_36 e = .matched ↔ matched check_d6b2df6b6a33_36 e :=
  matched_iff check_d6b2df6b6a33_36 e
example : tests check_d6b2df6b6a33_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第三十七条（节选）　违反本办法第二十七条第一款规定，机动车所有者或者使用者拆除、闲置或者擅自更改污染控制装置的，由市生态环境主管部门或其派出机构责令改正，
责令事项核对
-/
def check_d6b2df6b6a33_37 : Rule := ⟨"违反本办法第二十七条第一款规定，机动车所有者或者使用者拆除、闲置或者擅自更改污染控制装置的", "市生态环境主管部门或其派出机构", "", .unmarked, "改正"⟩
theorem rule_d6b2df6b6a33_37 (e : Evidence) :
    review check_d6b2df6b6a33_37 e = .matched ↔ matched check_d6b2df6b6a33_37 e :=
  matched_iff check_d6b2df6b6a33_37 e
example : tests check_d6b2df6b6a33_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第三十三条（节选）　志愿服务组织及其工作人员在记录志愿服务或者出具志愿服务证明时弄虚作假的，由有关主管部门责令改正，
责令事项核对
-/
def check_7493a0f21be0_33 : Rule := ⟨"志愿服务组织及其工作人员在记录志愿服务或者出具志愿服务证明时弄虚作假的", "有关主管部门", "", .unmarked, "改正"⟩
theorem rule_7493a0f21be0_33 (e : Evidence) :
    review check_7493a0f21be0_33 e = .matched ↔ matched check_7493a0f21be0_33 e :=
  matched_iff check_7493a0f21be0_33 e
example : tests check_7493a0f21be0_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第二十一条（节选）　违反本办法第六条第一款的规定，食用农产品生产基地建设不符合无公害产地环境标准的，由批准设立基地的行政主管部门责令限期改正，
限期指令核对
-/
def check_f6bc89bb9f93_21 : Rule := ⟨"违反本办法第六条第一款的规定，食用农产品生产基地建设不符合无公害产地环境标准的", "批准设立基地的行政主管部门", "", .deadline, "改正"⟩
theorem rule_f6bc89bb9f93_21 (e : Evidence) :
    review check_f6bc89bb9f93_21 e = .matched ↔ matched check_f6bc89bb9f93_21 e :=
  matched_iff check_f6bc89bb9f93_21 e
example : tests check_f6bc89bb9f93_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
