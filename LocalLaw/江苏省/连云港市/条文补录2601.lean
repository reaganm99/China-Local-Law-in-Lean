import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第三十六条（节选）　违反本条例第九条第三项规定，在禁止吸烟的场所和区域内吸烟的，由有关部门、机构责令改正，
责令事项核对
-/
def check_f27d0c44ca15_36 : Rule := ⟨"违反本条例第九条第三项规定，在禁止吸烟的场所和区域内吸烟的", "有关部门、机构", "", .unmarked, "改正"⟩
theorem rule_f27d0c44ca15_36 (e : Evidence) :
    review check_f27d0c44ca15_36 e = .matched ↔ matched check_f27d0c44ca15_36 e :=
  matched_iff check_f27d0c44ca15_36 e
example : tests check_f27d0c44ca15_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第五十三条（节选）　旅游经营者违反本条例第三十九条第一款规定，未正确使用质量等级标识的，或者未按照相应的等级提供服务的，由旅游主管部门责令改正，
责令事项核对
-/
def check_1f5b34e1be37_53 : Rule := ⟨"旅游经营者违反本条例第三十九条第一款规定，未正确使用质量等级标识的，或者未按照相应的等级提供服务的", "旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_1f5b34e1be37_53 (e : Evidence) :
    review check_1f5b34e1be37_53 e = .matched ↔ matched check_1f5b34e1be37_53 e :=
  matched_iff check_1f5b34e1be37_53 e
example : tests check_1f5b34e1be37_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第四十四条（节选）　违反本条例第三十六条第三款规定，建设项目不符合无障碍设施工程建设标准的，由住房和城乡建设、交通运输等相关行政部门责令改正，
责令事项核对
-/
def check_7040f54ed273_44 : Rule := ⟨"违反本条例第三十六条第三款规定，建设项目不符合无障碍设施工程建设标准的", "住房和城乡建设、交通运输等相关行政部门", "", .unmarked, "改正"⟩
theorem rule_7040f54ed273_44 (e : Evidence) :
    review check_7040f54ed273_44 e = .matched ↔ matched check_7040f54ed273_44 e :=
  matched_iff check_7040f54ed273_44 e
example : tests check_7040f54ed273_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第四十一条（节选）　生活垃圾收集、运输单位违反本条例第二十七条第五项规定，将已分类投放的生活垃圾混合收集、混合运输的，由环境卫生主管部门责令改正，
责令事项核对
-/
def check_27144837d422_41 : Rule := ⟨"生活垃圾收集、运输单位违反本条例第二十七条第五项规定，将已分类投放的生活垃圾混合收集、混合运输的", "环境卫生主管部门", "", .unmarked, "改正"⟩
theorem rule_27144837d422_41 (e : Evidence) :
    review check_27144837d422_41 e = .matched ↔ matched check_27144837d422_41 e :=
  matched_iff check_27144837d422_41 e
example : tests check_27144837d422_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
