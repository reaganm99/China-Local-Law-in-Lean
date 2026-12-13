import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第五十二条（节选）　违反本条例第二十条第一款规定，侵占、毁损、拆除或者擅自移动地震监测设施的，或者危害地震观测环境的，由县级以上人民政府地震工作主管部门责令停止违法行为，
责令事项核对
-/
def check_1bc0869c33b6_52 : Rule := ⟨"违反本条例第二十条第一款规定，侵占、毁损、拆除或者擅自移动地震监测设施的，或者危害地震观测环境的", "县级以上人民政府地震工作主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_1bc0869c33b6_52 (e : Evidence) :
    review check_1bc0869c33b6_52 e = .matched ↔ matched check_1bc0869c33b6_52 e :=
  matched_iff check_1bc0869c33b6_52 e
example : tests check_1bc0869c33b6_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
