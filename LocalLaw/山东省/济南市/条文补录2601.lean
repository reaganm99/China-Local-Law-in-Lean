import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第四十五条（节选）　违反本条例第二十三条第一项规定，在重点渗漏带内的河流底部、边坡做防渗处理的，由水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_c423a8a4710f_45 : Rule := ⟨"违反本条例第二十三条第一项规定，在重点渗漏带内的河流底部、边坡做防渗处理的", "水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_c423a8a4710f_45 (e : Evidence) :
    review check_c423a8a4710f_45 e = .matched ↔ matched check_c423a8a4710f_45 e :=
  matched_iff check_c423a8a4710f_45 e
example : tests check_c423a8a4710f_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第二十七条（节选）　烟草制品零售经营者出借、转让、涂改烟草专卖零售许可证，或者拒绝、阻碍烟草专卖行政主管部门检查，或者经营假冒伪劣、非法进口卷烟的，由烟草专卖行政主管部门责令限期改正，
限期指令核对
-/
def check_9a2180065b06_27 : Rule := ⟨"烟草制品零售经营者出借、转让、涂改烟草专卖零售许可证，或者拒绝、阻碍烟草专卖行政主管部门检查，或者经营假冒伪劣、非法进口卷烟的", "烟草专卖行政主管部门", "", .deadline, "改正"⟩
theorem rule_9a2180065b06_27 (e : Evidence) :
    review check_9a2180065b06_27 e = .matched ↔ matched check_9a2180065b06_27 e :=
  matched_iff check_9a2180065b06_27 e
example : tests check_9a2180065b06_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第五十二条（节选）　违反本条例第三十条第二项至第五项规定，第三十四条第一项、第二项、第四项、第五项规定之一的，由综合行政执法部门责令限期改正，
限期指令核对
-/
def check_5792722dfe78_52 : Rule := ⟨"违反本条例第三十条第二项至第五项规定，第三十四条第一项、第二项、第四项、第五项规定之一的", "综合行政执法部门", "", .deadline, "改正"⟩
theorem rule_5792722dfe78_52 (e : Evidence) :
    review check_5792722dfe78_52 e = .matched ↔ matched check_5792722dfe78_52 e :=
  matched_iff check_5792722dfe78_52 e
example : tests check_5792722dfe78_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第六十三条（节选）　违反本条例第四十七条、第五十一条第三项规定，电力供应企业未实施规范公示或者未提供相应查询服务，对用户投诉、咨询推诿塞责，不及时处理的，由电力行政主管部门责令改正；
责令事项核对
-/
def check_65a54c721f6f_63 : Rule := ⟨"违反本条例第四十七条、第五十一条第三项规定，电力供应企业未实施规范公示或者未提供相应查询服务，对用户投诉、咨询推诿塞责，不及时处理的", "电力行政主管部门", "", .unmarked, "改正"⟩
theorem rule_65a54c721f6f_63 (e : Evidence) :
    review check_65a54c721f6f_63 e = .matched ↔ matched check_65a54c721f6f_63 e :=
  matched_iff check_65a54c721f6f_63 e
example : tests check_65a54c721f6f_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第六十四条（节选）　违反本条例第二十八条规定，擅自向外转供电的，由电力行政主管部门责令改正，
责令事项核对
-/
def check_65a54c721f6f_64 : Rule := ⟨"违反本条例第二十八条规定，擅自向外转供电的", "电力行政主管部门", "", .unmarked, "改正"⟩
theorem rule_65a54c721f6f_64 (e : Evidence) :
    review check_65a54c721f6f_64 e = .matched ↔ matched check_65a54c721f6f_64 e :=
  matched_iff check_65a54c721f6f_64 e
example : tests check_65a54c721f6f_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
