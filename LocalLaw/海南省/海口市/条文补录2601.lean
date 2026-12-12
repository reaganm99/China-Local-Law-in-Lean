import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第五十条（节选）　在历史文化名城保护范围内，未办理建设工程规划许可证或者未按照建设工程规划许可证的规定进行施工建设的，由综合行政执法部门责令停止建设；
责令事项核对
-/
def check_606fdc3be4c2_50 : Rule := ⟨"在历史文化名城保护范围内，未办理建设工程规划许可证或者未按照建设工程规划许可证的规定进行施工建设的", "综合行政执法部门", "", .unmarked, "停止建设"⟩
theorem rule_606fdc3be4c2_50 (e : Evidence) :
    review check_606fdc3be4c2_50 e = .matched ↔ matched check_606fdc3be4c2_50 e :=
  matched_iff check_606fdc3be4c2_50 e
example : tests check_606fdc3be4c2_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第七十八条（节选）　违反本条例规定，未取得乡村建设规划许可证擅自进行建设或者未按照乡村建设规划许可证进行建设的，由主城区以外的镇人民政府责令停止建设，
责令事项核对
-/
def check_bfbbf9ab7d58_78 : Rule := ⟨"违反本条例规定，未取得乡村建设规划许可证擅自进行建设或者未按照乡村建设规划许可证进行建设的", "主城区以外的镇人民政府", "", .unmarked, "停止建设"⟩
theorem rule_bfbbf9ab7d58_78 (e : Evidence) :
    review check_bfbbf9ab7d58_78 e = .matched ↔ matched check_bfbbf9ab7d58_78 e :=
  matched_iff check_bfbbf9ab7d58_78 e
example : tests check_bfbbf9ab7d58_78 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第十七条（节选）　违反本办法规定，擅自占用城市黄线范围内的土地或者改变其用途的，由土地行政主管部门责令限期恢复原状，
限期指令核对
-/
def check_4d59b310d134_17 : Rule := ⟨"违反本办法规定，擅自占用城市黄线范围内的土地或者改变其用途的", "土地行政主管部门", "", .deadline, "恢复原状"⟩
theorem rule_4d59b310d134_17 (e : Evidence) :
    review check_4d59b310d134_17 e = .matched ↔ matched check_4d59b310d134_17 e :=
  matched_iff check_4d59b310d134_17 e
example : tests check_4d59b310d134_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第四十三条（节选）　违反本条例第二十七条、第二十八条规定，擅自砍伐树木的，由综合行政执法部门责令停止侵害，
责令事项核对
-/
def check_3b0caa63b752_43 : Rule := ⟨"违反本条例第二十七条、第二十八条规定，擅自砍伐树木的", "综合行政执法部门", "", .unmarked, "停止侵害"⟩
theorem rule_3b0caa63b752_43 (e : Evidence) :
    review check_3b0caa63b752_43 e = .matched ↔ matched check_3b0caa63b752_43 e :=
  matched_iff check_3b0caa63b752_43 e
example : tests check_3b0caa63b752_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第三十五条（节选）　违反本办法第十七条第一款规定，未在规定的地点分类投放生活垃圾的，由综合行政执法部门责令改正；
责令事项核对
-/
def check_3275fa3ccb9d_35 : Rule := ⟨"违反本办法第十七条第一款规定，未在规定的地点分类投放生活垃圾的", "综合行政执法部门", "", .unmarked, "改正"⟩
theorem rule_3275fa3ccb9d_35 (e : Evidence) :
    review check_3275fa3ccb9d_35 e = .matched ↔ matched check_3275fa3ccb9d_35 e :=
  matched_iff check_3275fa3ccb9d_35 e
example : tests check_3275fa3ccb9d_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
