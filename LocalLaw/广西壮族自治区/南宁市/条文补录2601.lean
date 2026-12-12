import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第五十四条（节选）　违反本条例第三十六条规定，不设置巡游车专用候客通道或者不实行免费开放的，由交通运输主管部门责令限期改正，
限期指令核对
-/
def check_402b60b11e76_54 : Rule := ⟨"违反本条例第三十六条规定，不设置巡游车专用候客通道或者不实行免费开放的", "交通运输主管部门", "", .deadline, "改正"⟩
theorem rule_402b60b11e76_54 (e : Evidence) :
    review check_402b60b11e76_54 e = .matched ↔ matched check_402b60b11e76_54 e :=
  matched_iff check_402b60b11e76_54 e
example : tests check_402b60b11e76_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第五十五条（节选）　违反本条例第四十五条第一款规定，出租汽车企业未建立、落实投诉受理制度的，由交通运输主管部门责令限期改正，
限期指令核对
-/
def check_402b60b11e76_55 : Rule := ⟨"违反本条例第四十五条第一款规定，出租汽车企业未建立、落实投诉受理制度的", "交通运输主管部门", "", .deadline, "改正"⟩
theorem rule_402b60b11e76_55 (e : Evidence) :
    review check_402b60b11e76_55 e = .matched ↔ matched check_402b60b11e76_55 e :=
  matched_iff check_402b60b11e76_55 e
example : tests check_402b60b11e76_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第二十二条（节选）　违反本条例第九条第二款规定，从事机动车排气污染控制装置维修业务的维修企业，不如实上传车辆排气污染控制装置维修信息的，由生态环境主管部门责令限期改正，
限期指令核对
-/
def check_3e0acf13b01c_22 : Rule := ⟨"违反本条例第九条第二款规定，从事机动车排气污染控制装置维修业务的维修企业，不如实上传车辆排气污染控制装置维修信息的", "生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_3e0acf13b01c_22 (e : Evidence) :
    review check_3e0acf13b01c_22 e = .matched ↔ matched check_3e0acf13b01c_22 e :=
  matched_iff check_3e0acf13b01c_22 e
example : tests check_3e0acf13b01c_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第二十七条（节选）　违反本条例第十八条第二款规定，使用超过国家标准排放大气污染物或者排放黑烟等可见污染物的非道路移动机械的，由生态环境主管部门责令限期改正，
限期指令核对
-/
def check_3e0acf13b01c_27 : Rule := ⟨"违反本条例第十八条第二款规定，使用超过国家标准排放大气污染物或者排放黑烟等可见污染物的非道路移动机械的", "生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_3e0acf13b01c_27 (e : Evidence) :
    review check_3e0acf13b01c_27 e = .matched ↔ matched check_3e0acf13b01c_27 e :=
  matched_iff check_3e0acf13b01c_27 e
example : tests check_3e0acf13b01c_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第十三条（节选）　违反本规定第七条规定，城乡容貌和环境卫生责任区的责任人未及时清理违法小广告的，由查处机关责令限期改正；
限期指令核对
-/
def check_cdbf14db2846_13 : Rule := ⟨"违反本规定第七条规定，城乡容貌和环境卫生责任区的责任人未及时清理违法小广告的", "查处机关", "", .deadline, "改正"⟩
theorem rule_cdbf14db2846_13 (e : Evidence) :
    review check_cdbf14db2846_13 e = .matched ↔ matched check_cdbf14db2846_13 e :=
  matched_iff check_cdbf14db2846_13 e
example : tests check_cdbf14db2846_13 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第三十一条（节选）　违反本条例第十二条规定，不按照环境保护行政主管部门的批复意见采取水污染防治措施的，由环境保护行政主管部门责令限期改正；
限期指令核对
-/
def check_04302eb74247_31 : Rule := ⟨"违反本条例第十二条规定，不按照环境保护行政主管部门的批复意见采取水污染防治措施的", "环境保护行政主管部门", "", .deadline, "改正"⟩
theorem rule_04302eb74247_31 (e : Evidence) :
    review check_04302eb74247_31 e = .matched ↔ matched check_04302eb74247_31 e :=
  matched_iff check_04302eb74247_31 e
example : tests check_04302eb74247_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第四十四条（节选）　违反本条例第三十四条第二款规定，不规范使用地理标志专用标志的，由横州市市场监督管理部门责令改正；
责令事项核对
-/
def check_849bde8cc364_44 : Rule := ⟨"违反本条例第三十四条第二款规定，不规范使用地理标志专用标志的", "横州市市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_849bde8cc364_44 (e : Evidence) :
    review check_849bde8cc364_44 e = .matched ↔ matched check_849bde8cc364_44 e :=
  matched_iff check_849bde8cc364_44 e
example : tests check_849bde8cc364_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
