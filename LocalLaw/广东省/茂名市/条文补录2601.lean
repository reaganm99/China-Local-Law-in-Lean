import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第二十条（节选）　新业态经营场所的经营者未履行本条例规定的消防安全责任的，由有关部门责令改正，
责令事项核对
-/
def check_070dc95d1ae0_20 : Rule := ⟨"新业态经营场所的经营者未履行本条例规定的消防安全责任的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_070dc95d1ae0_20 (e : Evidence) :
    review check_070dc95d1ae0_20 e = .matched ↔ matched check_070dc95d1ae0_20 e :=
  matched_iff check_070dc95d1ae0_20 e
example : tests check_070dc95d1ae0_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第五十二条（节选）　违反本条例第三十条规定，建设工程未经验线，或者验线不合格擅自开工的，由自然资源主管部门责令停止建设，
责令事项核对
-/
def check_666a5303770d_52 : Rule := ⟨"违反本条例第三十条规定，建设工程未经验线，或者验线不合格擅自开工的", "自然资源主管部门", "", .unmarked, "停止建设"⟩
theorem rule_666a5303770d_52 (e : Evidence) :
    review check_666a5303770d_52 e = .matched ↔ matched check_666a5303770d_52 e :=
  matched_iff check_666a5303770d_52 e
example : tests check_666a5303770d_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第五十三条（节选）　违反本条例第三十三条第一项、第二项规定，未取得乡村建设规划许可，或者未按照乡村建设规划许可证进行建设的，由镇人民政府责令停止建设，
责令事项核对
-/
def check_666a5303770d_53 : Rule := ⟨"违反本条例第三十三条第一项、第二项规定，未取得乡村建设规划许可，或者未按照乡村建设规划许可证进行建设的", "镇人民政府", "", .unmarked, "停止建设"⟩
theorem rule_666a5303770d_53 (e : Evidence) :
    review check_666a5303770d_53 e = .matched ↔ matched check_666a5303770d_53 e :=
  matched_iff check_666a5303770d_53 e
example : tests check_666a5303770d_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
