import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第四十条（节选）　新村聚居点居民管理公约、自主管理委员会的决定与宪法、法律、法规相抵触的，或者侵害新村聚居点居民合法权益的，或者违反公序良俗的，由乡镇人民政府责令限期改正。
限期指令核对
-/
def check_4242d7f52e37_40 : Rule := ⟨"新村聚居点居民管理公约、自主管理委员会的决定与宪法、法律、法规相抵触的，或者侵害新村聚居点居民合法权益的，或者违反公序良俗的", "乡镇人民政府", "", .deadline, "改正"⟩
theorem rule_4242d7f52e37_40 (e : Evidence) :
    review check_4242d7f52e37_40 e = .matched ↔ matched check_4242d7f52e37_40 e :=
  matched_iff check_4242d7f52e37_40 e
example : tests check_4242d7f52e37_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第四十一条（节选）　自主管理委员会不公布应当公布的事项或者公布的事项不真实的，由乡镇人民政府责令限期改正。
限期指令核对
-/
def check_4242d7f52e37_41 : Rule := ⟨"自主管理委员会不公布应当公布的事项或者公布的事项不真实的", "乡镇人民政府", "", .deadline, "改正"⟩
theorem rule_4242d7f52e37_41 (e : Evidence) :
    review check_4242d7f52e37_41 e = .matched ↔ matched check_4242d7f52e37_41 e :=
  matched_iff check_4242d7f52e37_41 e
example : tests check_4242d7f52e37_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第二十二条（节选）　农业生产主体违反本规定第十四条和第十五条规定使用农业投入品的，由县（区）人民政府农业农村主管部门责令停止违法行为；
责令事项核对
-/
def check_93b4615cd526_22 : Rule := ⟨"农业生产主体违反本规定第十四条和第十五条规定使用农业投入品的", "县（区）人民政府农业农村主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_93b4615cd526_22 (e : Evidence) :
    review check_93b4615cd526_22 e = .matched ↔ matched check_93b4615cd526_22 e :=
  matched_iff check_93b4615cd526_22 e
example : tests check_93b4615cd526_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第二十三条（节选）　农药经营者违反本规定第十六条第二款规定，未使用可追溯电子信息码扫描识别设备的，由县（区）人民政府农业农村主管部门责令改正。
责令事项核对
-/
def check_93b4615cd526_23 : Rule := ⟨"农药经营者违反本规定第十六条第二款规定，未使用可追溯电子信息码扫描识别设备的", "县（区）人民政府农业农村主管部门", "", .unmarked, "改正"⟩
theorem rule_93b4615cd526_23 (e : Evidence) :
    review check_93b4615cd526_23 e = .matched ↔ matched check_93b4615cd526_23 e :=
  matched_iff check_93b4615cd526_23 e
example : tests check_93b4615cd526_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
