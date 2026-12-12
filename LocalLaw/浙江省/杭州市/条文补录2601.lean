import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第四十二条（节选）　违反本条例第十八条第二款规定，管线建设单位未配合主体建设工程建设单位收集、整理或者归档工程竣工档案的，由建设主管部门责令限期改正；
限期指令核对
-/
def check_1173fc86e5ae_42 : Rule := ⟨"违反本条例第十八条第二款规定，管线建设单位未配合主体建设工程建设单位收集、整理或者归档工程竣工档案的", "建设主管部门", "", .deadline, "改正"⟩
theorem rule_1173fc86e5ae_42 (e : Evidence) :
    review check_1173fc86e5ae_42 e = .matched ↔ matched check_1173fc86e5ae_42 e :=
  matched_iff check_1173fc86e5ae_42 e
example : tests check_1173fc86e5ae_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第四十五条（节选）　违反本条例第三十七条规定，管线产权单位未按照规定向全市城市地下管线数据管理系统提交管线数据的，由建设主管部门责令限期改正；
限期指令核对
-/
def check_1173fc86e5ae_45 : Rule := ⟨"违反本条例第三十七条规定，管线产权单位未按照规定向全市城市地下管线数据管理系统提交管线数据的", "建设主管部门", "", .deadline, "改正"⟩
theorem rule_1173fc86e5ae_45 (e : Evidence) :
    review check_1173fc86e5ae_45 e = .matched ↔ matched check_1173fc86e5ae_45 e :=
  matched_iff check_1173fc86e5ae_45 e
example : tests check_1173fc86e5ae_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第五十条（节选）　对未经许可从事学前教育的，由所在地教育行政部门责令限期改正；
限期指令核对
-/
def check_6414920be96c_50 : Rule := ⟨"对未经许可从事学前教育的", "所在地教育行政部门", "", .deadline, "改正"⟩
theorem rule_6414920be96c_50 (e : Evidence) :
    review check_6414920be96c_50 e = .matched ↔ matched check_6414920be96c_50 e :=
  matched_iff check_6414920be96c_50 e
example : tests check_6414920be96c_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第四十一条（节选）　违反本条例第二十二条规定，燃气经营者拒绝提供地下燃气设施情况的，由燃气主管部门责令改正，
责令事项核对
-/
def check_3538b5e4481e_41 : Rule := ⟨"违反本条例第二十二条规定，燃气经营者拒绝提供地下燃气设施情况的", "燃气主管部门", "", .unmarked, "改正"⟩
theorem rule_3538b5e4481e_41 (e : Evidence) :
    review check_3538b5e4481e_41 e = .matched ↔ matched check_3538b5e4481e_41 e :=
  matched_iff check_3538b5e4481e_41 e
example : tests check_3538b5e4481e_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第四十二条（节选）　违反本条例第二十三条第一款规定，建设单位未及时书面通知燃气经营者的，由燃气主管部门责令改正，
责令事项核对
-/
def check_3538b5e4481e_42 : Rule := ⟨"违反本条例第二十三条第一款规定，建设单位未及时书面通知燃气经营者的", "燃气主管部门", "", .unmarked, "改正"⟩
theorem rule_3538b5e4481e_42 (e : Evidence) :
    review check_3538b5e4481e_42 e = .matched ↔ matched check_3538b5e4481e_42 e :=
  matched_iff check_3538b5e4481e_42 e
example : tests check_3538b5e4481e_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第七十八条（节选）　业主委员会未依照本条例规定向业主公开相关信息的，或者未按照规定在本市物业管理信息网络系统填报、更新相关信息的，由所在地的街道办事处、乡镇人民政府责令限期改正。
限期指令核对
-/
def check_2b7f3803d975_78 : Rule := ⟨"业主委员会未依照本条例规定向业主公开相关信息的，或者未按照规定在本市物业管理信息网络系统填报、更新相关信息的", "所在地的街道办事处、乡镇人民政府", "", .deadline, "改正"⟩
theorem rule_2b7f3803d975_78 (e : Evidence) :
    review check_2b7f3803d975_78 e = .matched ↔ matched check_2b7f3803d975_78 e :=
  matched_iff check_2b7f3803d975_78 e
example : tests check_2b7f3803d975_78 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第三十一条（节选）　违反本条例规定，杭州老字号市场主体未按照规定使用杭州老字号标识、证书、牌匾的，由区、县（市）商务主管部门责令限期改正；
限期指令核对
-/
def check_c161619ed6b6_31 : Rule := ⟨"违反本条例规定，杭州老字号市场主体未按照规定使用杭州老字号标识、证书、牌匾的", "区、县（市）商务主管部门", "", .deadline, "改正"⟩
theorem rule_c161619ed6b6_31 (e : Evidence) :
    review check_c161619ed6b6_31 e = .matched ↔ matched check_c161619ed6b6_31 e :=
  matched_iff check_c161619ed6b6_31 e
example : tests check_c161619ed6b6_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
