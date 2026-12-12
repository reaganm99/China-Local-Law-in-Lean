import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第四十三条（节选）　学校违反本条例规定，未履行安全教育和管理职责的，由学校主管部门责令限期改正；
限期指令核对
-/
def check_f3cca04da104_43 : Rule := ⟨"学校违反本条例规定，未履行安全教育和管理职责的", "学校主管部门", "", .deadline, "改正"⟩
theorem rule_f3cca04da104_43 (e : Evidence) :
    review check_f3cca04da104_43 e = .matched ↔ matched check_f3cca04da104_43 e :=
  matched_iff check_f3cca04da104_43 e
example : tests check_f3cca04da104_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第三十六条（节选）　违反本条例第二十八条规定，开发建设单位未与首期住宅建设项目同步建设中小学校、幼儿园的，由自然资源和规划主管部门责令限期改正，
限期指令核对
-/
def check_ac034c418a84_36 : Rule := ⟨"违反本条例第二十八条规定，开发建设单位未与首期住宅建设项目同步建设中小学校、幼儿园的", "自然资源和规划主管部门", "", .deadline, "改正"⟩
theorem rule_ac034c418a84_36 (e : Evidence) :
    review check_ac034c418a84_36 e = .matched ↔ matched check_ac034c418a84_36 e :=
  matched_iff check_ac034c418a84_36 e
example : tests check_ac034c418a84_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第四十二条（节选）　违反本条例规定，建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证确定的内容进行建设的，由自然资源和规划主管部门责令停止建设；
责令事项核对
-/
def check_ad3f4c51018f_42 : Rule := ⟨"违反本条例规定，建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证确定的内容进行建设的", "自然资源和规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_ad3f4c51018f_42 (e : Evidence) :
    review check_ad3f4c51018f_42 e = .matched ↔ matched check_ad3f4c51018f_42 e :=
  matched_iff check_ad3f4c51018f_42 e
example : tests check_ad3f4c51018f_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
