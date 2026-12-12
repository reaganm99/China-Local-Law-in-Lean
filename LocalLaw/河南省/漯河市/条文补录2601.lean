import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第三十六条（节选）　违反本条例规定，开发建设单位未取得建设工程规划许可证或者未按照建设工程规划许可证的规定配套建设幼儿园的，由本级人民政府确定的有关执法部门责令停止建设；
责令事项核对
-/
def check_582952536ed1_36 : Rule := ⟨"违反本条例规定，开发建设单位未取得建设工程规划许可证或者未按照建设工程规划许可证的规定配套建设幼儿园的", "本级人民政府确定的有关执法部门", "", .unmarked, "停止建设"⟩
theorem rule_582952536ed1_36 (e : Evidence) :
    review check_582952536ed1_36 e = .matched ↔ matched check_582952536ed1_36 e :=
  matched_iff check_582952536ed1_36 e
example : tests check_582952536ed1_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第三十七条（节选）　违反本条例第二十八条规定，开发建设单位未与住宅建设项目同步建设幼儿园的，由本级人民政府确定的有关执法部门依法责令限期改正；
限期指令核对
-/
def check_582952536ed1_37 : Rule := ⟨"违反本条例第二十八条规定，开发建设单位未与住宅建设项目同步建设幼儿园的", "本级人民政府确定的有关执法部门", "依法", .deadline, "改正"⟩
theorem rule_582952536ed1_37 (e : Evidence) :
    review check_582952536ed1_37 e = .matched ↔ matched check_582952536ed1_37 e :=
  matched_iff check_582952536ed1_37 e
example : tests check_582952536ed1_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第六十条（节选）　违反本条例第四十四条规定，临时建筑物、构筑物超期未拆除或者出租、转让的，由市、县人民政府确定的有关行政执法部门责令限期改正；
限期指令核对
-/
def check_a828623c4362_60 : Rule := ⟨"违反本条例第四十四条规定，临时建筑物、构筑物超期未拆除或者出租、转让的", "市、县人民政府确定的有关行政执法部门", "", .deadline, "改正"⟩
theorem rule_a828623c4362_60 (e : Evidence) :
    review check_a828623c4362_60 e = .matched ↔ matched check_a828623c4362_60 e :=
  matched_iff check_a828623c4362_60 e
example : tests check_a828623c4362_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第三十六条（节选）　违反本条例第二十三条规定，未取得许可从事城市生活垃圾经营性收集、运输、处理的，由环境卫生主管部门责令停止违法行为，
责令事项核对
-/
def check_7c1199979800_36 : Rule := ⟨"违反本条例第二十三条规定，未取得许可从事城市生活垃圾经营性收集、运输、处理的", "环境卫生主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_7c1199979800_36 (e : Evidence) :
    review check_7c1199979800_36 e = .matched ↔ matched check_7c1199979800_36 e :=
  matched_iff check_7c1199979800_36 e
example : tests check_7c1199979800_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第二十二条（节选）　违反本条例第十一条第二款、第二十一条第二款规定的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_d63706766b0d_22 : Rule := ⟨"违反本条例第十一条第二款、第二十一条第二款规定的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_d63706766b0d_22 (e : Evidence) :
    review check_d63706766b0d_22 e = .matched ↔ matched check_d63706766b0d_22 e :=
  matched_iff check_d63706766b0d_22 e
example : tests check_d63706766b0d_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第四十四条（节选）　违反本条例第二十六条规定，物业服务人未在物业管理区域显著位置公示有关信息的，由市、县、区物业管理主管部门责令限期改正；
限期指令核对
-/
def check_4a578a5cf8b0_44 : Rule := ⟨"违反本条例第二十六条规定，物业服务人未在物业管理区域显著位置公示有关信息的", "市、县、区物业管理主管部门", "", .deadline, "改正"⟩
theorem rule_4a578a5cf8b0_44 (e : Evidence) :
    review check_4a578a5cf8b0_44 e = .matched ↔ matched check_4a578a5cf8b0_44 e :=
  matched_iff check_4a578a5cf8b0_44 e
example : tests check_4a578a5cf8b0_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
