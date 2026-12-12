import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第二十四条（节选）　违反本条例第十三条规定，未经城乡规划主管部门批准擅自进行建筑物立面改造的，由县级以上地方人民政府城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_086cb1fe16be_24 : Rule := ⟨"违反本条例第十三条规定，未经城乡规划主管部门批准擅自进行建筑物立面改造的", "县级以上地方人民政府城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_086cb1fe16be_24 (e : Evidence) :
    review check_086cb1fe16be_24 e = .matched ↔ matched check_086cb1fe16be_24 e :=
  matched_iff check_086cb1fe16be_24 e
example : tests check_086cb1fe16be_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第二十五条（节选）　违反本条例第十五条第二款规定，建设单位或者个人未委托具有相应资质的测绘单位现场放线或者测绘的，由城乡规划主管部门责令改正，
责令事项核对
-/
def check_086cb1fe16be_25 : Rule := ⟨"违反本条例第十五条第二款规定，建设单位或者个人未委托具有相应资质的测绘单位现场放线或者测绘的", "城乡规划主管部门", "", .unmarked, "改正"⟩
theorem rule_086cb1fe16be_25 (e : Evidence) :
    review check_086cb1fe16be_25 e = .matched ↔ matched check_086cb1fe16be_25 e :=
  matched_iff check_086cb1fe16be_25 e
example : tests check_086cb1fe16be_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第三十一条（节选）　违反本条例第十一条第二款规定，建设单位未经批准擅自降低配套绿化用地占新建建设工程项目用地面积的比例进行建设的，由城市绿化行政主管部门责令限期改正，
限期指令核对
-/
def check_745aa61d92a0_31 : Rule := ⟨"违反本条例第十一条第二款规定，建设单位未经批准擅自降低配套绿化用地占新建建设工程项目用地面积的比例进行建设的", "城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_745aa61d92a0_31 (e : Evidence) :
    review check_745aa61d92a0_31 e = .matched ↔ matched check_745aa61d92a0_31 e :=
  matched_iff check_745aa61d92a0_31 e
example : tests check_745aa61d92a0_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第二十四条（节选）　违反本条例第八条第二款规定，维修单位不如实上传排气污染控制装置维修信息的，由生态环境主管部门责令限期改正，
限期指令核对
-/
def check_8c644459e7ab_24 : Rule := ⟨"违反本条例第八条第二款规定，维修单位不如实上传排气污染控制装置维修信息的", "生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_8c644459e7ab_24 (e : Evidence) :
    review check_8c644459e7ab_24 e = .matched ↔ matched check_8c644459e7ab_24 e :=
  matched_iff check_8c644459e7ab_24 e
example : tests check_8c644459e7ab_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第二十九条（节选）　违反本条例第二十条规定，使用排放不合格的非道路移动机械的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_8c644459e7ab_29 : Rule := ⟨"违反本条例第二十条规定，使用排放不合格的非道路移动机械的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_8c644459e7ab_29 (e : Evidence) :
    review check_8c644459e7ab_29 e = .matched ↔ matched check_8c644459e7ab_29 e :=
  matched_iff check_8c644459e7ab_29 e
example : tests check_8c644459e7ab_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第三十条（节选）　违反本条例第二十一条第二款规定，干扰和破坏非道路移动机械排气污染控制装置正常使用的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_8c644459e7ab_30 : Rule := ⟨"违反本条例第二十一条第二款规定，干扰和破坏非道路移动机械排气污染控制装置正常使用的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_8c644459e7ab_30 (e : Evidence) :
    review check_8c644459e7ab_30 e = .matched ↔ matched check_8c644459e7ab_30 e :=
  matched_iff check_8c644459e7ab_30 e
example : tests check_8c644459e7ab_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
