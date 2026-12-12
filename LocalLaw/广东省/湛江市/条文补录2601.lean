import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第五十九条（节选）　市、县（市、区）人民政府和相关部门及其工作人员违反本条例相关规定，未依法履行职责或者侵犯市场主体合法权益的，由相关部门责令改正；
责令事项核对
-/
def check_5f37970b3d5d_59 : Rule := ⟨"市、县（市、区）人民政府和相关部门及其工作人员违反本条例相关规定，未依法履行职责或者侵犯市场主体合法权益的", "相关部门", "", .unmarked, "改正"⟩
theorem rule_5f37970b3d5d_59 (e : Evidence) :
    review check_5f37970b3d5d_59 e = .matched ↔ matched check_5f37970b3d5d_59 e :=
  matched_iff check_5f37970b3d5d_59 e
example : tests check_5f37970b3d5d_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第四十六条（节选）　建设单位、物业服务人违反本条例第二十九条规定，未履行承接查验义务的，由物业所在地县（市、区）人民政府住房城乡建设主管部门责令限期改正。
限期指令核对
-/
def check_fe565ba2ea69_46 : Rule := ⟨"建设单位、物业服务人违反本条例第二十九条规定，未履行承接查验义务的", "物业所在地县（市、区）人民政府住房城乡建设主管部门", "", .deadline, "改正"⟩
theorem rule_fe565ba2ea69_46 (e : Evidence) :
    review check_fe565ba2ea69_46 e = .matched ↔ matched check_fe565ba2ea69_46 e :=
  matched_iff check_fe565ba2ea69_46 e
example : tests check_fe565ba2ea69_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
