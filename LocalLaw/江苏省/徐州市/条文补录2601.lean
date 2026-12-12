import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第二十七条（节选）　违反本条例第十五条规定，擅自命名、更名的，由有审批权的行政机关责令限期改正；
限期指令核对
-/
def check_9d4a8e95732d_27 : Rule := ⟨"违反本条例第十五条规定，擅自命名、更名的", "有审批权的行政机关", "", .deadline, "改正"⟩
theorem rule_9d4a8e95732d_27 (e : Evidence) :
    review check_9d4a8e95732d_27 e = .matched ↔ matched check_9d4a8e95732d_27 e :=
  matched_iff check_9d4a8e95732d_27 e
example : tests check_9d4a8e95732d_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第四十七条（节选）　违反本条例规定，建设单位未查明地下供水管网情况而施工的，由城乡供水主管部门责令改正。
责令事项核对
-/
def check_150bbff7aa16_47 : Rule := ⟨"违反本条例规定，建设单位未查明地下供水管网情况而施工的", "城乡供水主管部门", "", .unmarked, "改正"⟩
theorem rule_150bbff7aa16_47 (e : Evidence) :
    review check_150bbff7aa16_47 e = .matched ↔ matched check_150bbff7aa16_47 e :=
  matched_iff check_150bbff7aa16_47 e
example : tests check_150bbff7aa16_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第四十九条（节选）　建设单位或者个人未在施工现场醒目位置设置符合规定的建设工程规划许可公示牌的，由自然资源和规划主管部门责令限期改正。
限期指令核对
-/
def check_759c76a728db_49 : Rule := ⟨"建设单位或者个人未在施工现场醒目位置设置符合规定的建设工程规划许可公示牌的", "自然资源和规划主管部门", "", .deadline, "改正"⟩
theorem rule_759c76a728db_49 (e : Evidence) :
    review check_759c76a728db_49 e = .matched ↔ matched check_759c76a728db_49 e :=
  matched_iff check_759c76a728db_49 e
example : tests check_759c76a728db_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第五十条（节选）　违反本条例第三十二条规定，建设单位未按照规划预留地下连通工程接口的，或者未按照规划履行后续地下空间建设项目连通义务的，由自然资源和规划主管部门责令限期改正，
限期指令核对
-/
def check_54790fd5b64a_50 : Rule := ⟨"违反本条例第三十二条规定，建设单位未按照规划预留地下连通工程接口的，或者未按照规划履行后续地下空间建设项目连通义务的", "自然资源和规划主管部门", "", .deadline, "改正"⟩
theorem rule_54790fd5b64a_50 (e : Evidence) :
    review check_54790fd5b64a_50 e = .matched ↔ matched check_54790fd5b64a_50 e :=
  matched_iff check_54790fd5b64a_50 e
example : tests check_54790fd5b64a_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第二十四条（节选）　违反本条例，未经批准擅自举办学前教育机构的，由教育行政部门责令限期改正，
限期指令核对
-/
def check_1c57a82d2139_24 : Rule := ⟨"违反本条例，未经批准擅自举办学前教育机构的", "教育行政部门", "", .deadline, "改正"⟩
theorem rule_1c57a82d2139_24 (e : Evidence) :
    review check_1c57a82d2139_24 e = .matched ↔ matched check_1c57a82d2139_24 e :=
  matched_iff check_1c57a82d2139_24 e
example : tests check_1c57a82d2139_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第二十五条（节选）　违反本条例，未经批准擅自变更学前教育机构的，由教育行政部门责令限期改正，
限期指令核对
-/
def check_1c57a82d2139_25 : Rule := ⟨"违反本条例，未经批准擅自变更学前教育机构的", "教育行政部门", "", .deadline, "改正"⟩
theorem rule_1c57a82d2139_25 (e : Evidence) :
    review check_1c57a82d2139_25 e = .matched ↔ matched check_1c57a82d2139_25 e :=
  matched_iff check_1c57a82d2139_25 e
example : tests check_1c57a82d2139_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第三十条（节选）　采供血机构、医疗机构未按照规定核销或者报销临床用血费用的，由卫生健康行政部门责令改正。
责令事项核对
-/
def check_5990905d99be_30 : Rule := ⟨"采供血机构、医疗机构未按照规定核销或者报销临床用血费用的", "卫生健康行政部门", "", .unmarked, "改正"⟩
theorem rule_5990905d99be_30 (e : Evidence) :
    review check_5990905d99be_30 e = .matched ↔ matched check_5990905d99be_30 e :=
  matched_iff check_5990905d99be_30 e
example : tests check_5990905d99be_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第四十二条（节选）　电梯使用单位违反本条例第十条第一款、第二款规定，未配置具有运行参数采集功能和图像采集功能的电梯安全运行监控系统并保持正常运行的，由特种设备安全监督管理部门责令限期改正；
限期指令核对
-/
def check_5df0436db855_42 : Rule := ⟨"电梯使用单位违反本条例第十条第一款、第二款规定，未配置具有运行参数采集功能和图像采集功能的电梯安全运行监控系统并保持正常运行的", "特种设备安全监督管理部门", "", .deadline, "改正"⟩
theorem rule_5df0436db855_42 (e : Evidence) :
    review check_5df0436db855_42 e = .matched ↔ matched check_5df0436db855_42 e :=
  matched_iff check_5df0436db855_42 e
example : tests check_5df0436db855_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第十九条（节选）　违反本条例，未经批准擅自举办老年教育机构的，由县级以上教育行政部门责令限期改正，
限期指令核对
-/
def check_b254fc823888_19 : Rule := ⟨"违反本条例，未经批准擅自举办老年教育机构的", "县级以上教育行政部门", "", .deadline, "改正"⟩
theorem rule_b254fc823888_19 (e : Evidence) :
    review check_b254fc823888_19 e = .matched ↔ matched check_b254fc823888_19 e :=
  matched_iff check_b254fc823888_19 e
example : tests check_b254fc823888_19 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
