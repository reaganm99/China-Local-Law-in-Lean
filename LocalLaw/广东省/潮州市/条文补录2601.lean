import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第二十七条（节选）　违反本条例第十七条规定，在禁止开垦坡度以上陡坡地开垦种植农作物，或者在禁止开垦、开发的植物保护带内开垦、开发的，由县（区）水务主管部门责令停止违法行为，
责令事项核对
-/
def check_fcdadaa00a97_27 : Rule := ⟨"违反本条例第十七条规定，在禁止开垦坡度以上陡坡地开垦种植农作物，或者在禁止开垦、开发的植物保护带内开垦、开发的", "县（区）水务主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_fcdadaa00a97_27 (e : Evidence) :
    review check_fcdadaa00a97_27 e = .matched ↔ matched check_fcdadaa00a97_27 e :=
  matched_iff check_fcdadaa00a97_27 e
example : tests check_fcdadaa00a97_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第二十二条（节选）　违反本条例第十一条第三款规定，擅自移动、破坏古茶树保护设施的，由市、县（区）人民政府林业主管部门责令恢复原状。
责令事项核对
-/
def check_c1244ccf90f3_22 : Rule := ⟨"违反本条例第十一条第三款规定，擅自移动、破坏古茶树保护设施的", "市、县（区）人民政府林业主管部门", "", .unmarked, "恢复原状"⟩
theorem rule_c1244ccf90f3_22 (e : Evidence) :
    review check_c1244ccf90f3_22 e = .matched ↔ matched check_c1244ccf90f3_22 e :=
  matched_iff check_c1244ccf90f3_22 e
example : tests check_c1244ccf90f3_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第四十三条（节选）　违反本条例第十一条第三项规定的，由市、县（区）人民政府卫生健康主管部门责令改正，
责令事项核对
-/
def check_16a035487d98_43 : Rule := ⟨"违反本条例第十一条第三项规定的", "市、县（区）人民政府卫生健康主管部门", "", .unmarked, "改正"⟩
theorem rule_16a035487d98_43 (e : Evidence) :
    review check_16a035487d98_43 e = .matched ↔ matched check_16a035487d98_43 e :=
  matched_iff check_16a035487d98_43 e
example : tests check_16a035487d98_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第四十五条（节选）　违反本条例第二十条第一项规定在城市建成区内饲养烈性犬只的，由有关部门责令改正；
责令事项核对
-/
def check_16a035487d98_45 : Rule := ⟨"违反本条例第二十条第一项规定在城市建成区内饲养烈性犬只的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_16a035487d98_45 (e : Evidence) :
    review check_16a035487d98_45 e = .matched ↔ matched check_16a035487d98_45 e :=
  matched_iff check_16a035487d98_45 e
example : tests check_16a035487d98_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
