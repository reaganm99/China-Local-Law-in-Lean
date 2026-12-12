import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第二十二条（节选）　违反本条例规定，在水系水体从事水产养殖的，由农业农村主管部门责令改正，
责令事项核对
-/
def check_235a1e614333_22 : Rule := ⟨"违反本条例规定，在水系水体从事水产养殖的", "农业农村主管部门", "", .unmarked, "改正"⟩
theorem rule_235a1e614333_22 (e : Evidence) :
    review check_235a1e614333_22 e = .matched ↔ matched check_235a1e614333_22 e :=
  matched_iff check_235a1e614333_22 e
example : tests check_235a1e614333_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第二十三条（节选）　违反本条例规定，在水系保护范围内洗刷车辆、洗涤物品的，由拉鲁湿地管理机构责令停止违法行为，
责令事项核对
-/
def check_235a1e614333_23 : Rule := ⟨"违反本条例规定，在水系保护范围内洗刷车辆、洗涤物品的", "拉鲁湿地管理机构", "", .unmarked, "停止违法行为"⟩
theorem rule_235a1e614333_23 (e : Evidence) :
    review check_235a1e614333_23 e = .matched ↔ matched check_235a1e614333_23 e :=
  matched_iff check_235a1e614333_23 e
example : tests check_235a1e614333_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第四十一条（节选）　违反本条例规定，公用企事业单位、行业协会商会以及中介服务机构损害营商环境的，由有关部门责令改正，
责令事项核对
-/
def check_d487ee24f5d7_41 : Rule := ⟨"违反本条例规定，公用企事业单位、行业协会商会以及中介服务机构损害营商环境的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_d487ee24f5d7_41 (e : Evidence) :
    review check_d487ee24f5d7_41 e = .matched ↔ matched check_d487ee24f5d7_41 e :=
  matched_iff check_d487ee24f5d7_41 e
example : tests check_d487ee24f5d7_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第十七条（节选）　违反本条例规定，在南北山绿化规划区域内的幼林地砍柴、毁苗、放牧造成林木毁坏的，由林业和草原主管部门责令停止违法行为，
责令事项核对
-/
def check_3a6084630615_17 : Rule := ⟨"违反本条例规定，在南北山绿化规划区域内的幼林地砍柴、毁苗、放牧造成林木毁坏的", "林业和草原主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_3a6084630615_17 (e : Evidence) :
    review check_3a6084630615_17 e = .matched ↔ matched check_3a6084630615_17 e :=
  matched_iff check_3a6084630615_17 e
example : tests check_3a6084630615_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第二十九条（节选）　市、县（区）、乡（镇）人民政府（街道办事处）及相关责任单位，违反本条例规定的，由上级人民政府或上级主管部门责令整改；
责令事项核对
-/
def check_726544264685_29 : Rule := ⟨"市、县（区）、乡（镇）人民政府（街道办事处）及相关责任单位，违反本条例规定的", "上级人民政府或上级主管部门", "", .unmarked, "整改"⟩
theorem rule_726544264685_29 (e : Evidence) :
    review check_726544264685_29 e = .matched ↔ matched check_726544264685_29 e :=
  matched_iff check_726544264685_29 e
example : tests check_726544264685_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第七十条（节选）　未取得乡村建设规划许可证擅自建设或者未按照乡村建设规划许可证的规定建设的，由乡、镇人民政府责令停止建设，
责令事项核对
-/
def check_e7117aa80d4e_70 : Rule := ⟨"未取得乡村建设规划许可证擅自建设或者未按照乡村建设规划许可证的规定建设的", "乡、镇人民政府", "", .unmarked, "停止建设"⟩
theorem rule_e7117aa80d4e_70 (e : Evidence) :
    review check_e7117aa80d4e_70 e = .matched ↔ matched check_e7117aa80d4e_70 e :=
  matched_iff check_e7117aa80d4e_70 e
example : tests check_e7117aa80d4e_70 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第三十七条（节选）　违反本条例第二十七条第一款规定的，由老城区保护机构责令改正。
责令事项核对
-/
def check_f03be32c6508_37 : Rule := ⟨"违反本条例第二十七条第一款规定的", "老城区保护机构", "", .unmarked, "改正"⟩
theorem rule_f03be32c6508_37 (e : Evidence) :
    review check_f03be32c6508_37 e = .matched ↔ matched check_f03be32c6508_37 e :=
  matched_iff check_f03be32c6508_37 e
example : tests check_f03be32c6508_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
