import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第三十二条（节选）　违反本条例第二十条规定，擅自将投入使用的停车场停止使用或者改变用途的，由城市管理执法部门责令限期改正；
限期指令核对
-/
def check_eda5b6702c72_32 : Rule := ⟨"违反本条例第二十条规定，擅自将投入使用的停车场停止使用或者改变用途的", "城市管理执法部门", "", .deadline, "改正"⟩
theorem rule_eda5b6702c72_32 (e : Evidence) :
    review check_eda5b6702c72_32 e = .matched ↔ matched check_eda5b6702c72_32 e :=
  matched_iff check_eda5b6702c72_32 e
example : tests check_eda5b6702c72_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第六十三条（节选）　建设单位或者个人未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由镇（乡）人民政府责令停止建设，
责令事项核对
-/
def check_1e8de67a4b4a_63 : Rule := ⟨"建设单位或者个人未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "镇（乡）人民政府", "", .unmarked, "停止建设"⟩
theorem rule_1e8de67a4b4a_63 (e : Evidence) :
    review check_1e8de67a4b4a_63 e = .matched ↔ matched check_1e8de67a4b4a_63 e :=
  matched_iff check_1e8de67a4b4a_63 e
example : tests check_1e8de67a4b4a_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
