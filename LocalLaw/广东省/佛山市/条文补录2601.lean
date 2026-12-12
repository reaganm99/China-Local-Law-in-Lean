import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第四十条（节选）　违反本条例第六条规定，物业服务企业未对住宅小区内违法养犬行为予以劝阻、制止，及时处理投诉、举报的，由住房和城乡建设主管部门责令改正。
责令事项核对
-/
def check_f5c7de060190_40 : Rule := ⟨"违反本条例第六条规定，物业服务企业未对住宅小区内违法养犬行为予以劝阻、制止，及时处理投诉、举报的", "住房和城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_f5c7de060190_40 (e : Evidence) :
    review check_f5c7de060190_40 e = .matched ↔ matched check_f5c7de060190_40 e :=
  matched_iff check_f5c7de060190_40 e
example : tests check_f5c7de060190_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第四十二条（节选）　违反本条例第十二条第一款规定，在城市市区范围内饲养烈性犬的，由城市管理和综合执法部门责令改正，
责令事项核对
-/
def check_f5c7de060190_42 : Rule := ⟨"违反本条例第十二条第一款规定，在城市市区范围内饲养烈性犬的", "城市管理和综合执法部门", "", .unmarked, "改正"⟩
theorem rule_f5c7de060190_42 (e : Evidence) :
    review check_f5c7de060190_42 e = .matched ↔ matched check_f5c7de060190_42 e :=
  matched_iff check_f5c7de060190_42 e
example : tests check_f5c7de060190_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第四十三条（节选）　违反本条例第十三条第二款规定，未办理犬只备案或者提供虚假备案信息的，由城市管理和综合执法部门责令改正，
责令事项核对
-/
def check_f5c7de060190_43 : Rule := ⟨"违反本条例第十三条第二款规定，未办理犬只备案或者提供虚假备案信息的", "城市管理和综合执法部门", "", .unmarked, "改正"⟩
theorem rule_f5c7de060190_43 (e : Evidence) :
    review check_f5c7de060190_43 e = .matched ↔ matched check_f5c7de060190_43 e :=
  matched_iff check_f5c7de060190_43 e
example : tests check_f5c7de060190_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第四十七条（节选）　违反本条例第十九条规定，未对烈性犬和三年内有伤人行为记录的犬只实行圈养或者拴养的，或者违反规定携犬外出的，由城市管理和综合执法部门责令改正，
责令事项核对
-/
def check_f5c7de060190_47 : Rule := ⟨"违反本条例第十九条规定，未对烈性犬和三年内有伤人行为记录的犬只实行圈养或者拴养的，或者违反规定携犬外出的", "城市管理和综合执法部门", "", .unmarked, "改正"⟩
theorem rule_f5c7de060190_47 (e : Evidence) :
    review check_f5c7de060190_47 e = .matched ↔ matched check_f5c7de060190_47 e :=
  matched_iff check_f5c7de060190_47 e
example : tests check_f5c7de060190_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第四十九条（节选）　违反本条例第二十一条、第二十二条规定，携带犬只进入犬只禁入区域的，由城市管理和综合执法部门责令改正，
责令事项核对
-/
def check_f5c7de060190_49 : Rule := ⟨"违反本条例第二十一条、第二十二条规定，携带犬只进入犬只禁入区域的", "城市管理和综合执法部门", "", .unmarked, "改正"⟩
theorem rule_f5c7de060190_49 (e : Evidence) :
    review check_f5c7de060190_49 e = .matched ↔ matched check_f5c7de060190_49 e :=
  matched_iff check_f5c7de060190_49 e
example : tests check_f5c7de060190_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第五十一条（节选）　违反本条例第二十八条规定，未将犬只尸体进行无害化处理的，由农业农村主管部门责令改正，
责令事项核对
-/
def check_f5c7de060190_51 : Rule := ⟨"违反本条例第二十八条规定，未将犬只尸体进行无害化处理的", "农业农村主管部门", "", .unmarked, "改正"⟩
theorem rule_f5c7de060190_51 (e : Evidence) :
    review check_f5c7de060190_51 e = .matched ↔ matched check_f5c7de060190_51 e :=
  matched_iff check_f5c7de060190_51 e
example : tests check_f5c7de060190_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第四十九条（节选）　镇人民政府、街道办事处未履行本条例规定的日常巡查、现场保护等职责的，由区人民政府责令改正，
责令事项核对
-/
def check_998ca2410280_49 : Rule := ⟨"镇人民政府、街道办事处未履行本条例规定的日常巡查、现场保护等职责的", "区人民政府", "", .unmarked, "改正"⟩
theorem rule_998ca2410280_49 (e : Evidence) :
    review check_998ca2410280_49 e = .matched ↔ matched check_998ca2410280_49 e :=
  matched_iff check_998ca2410280_49 e
example : tests check_998ca2410280_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
