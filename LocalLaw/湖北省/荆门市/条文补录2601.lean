import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第四十二条（节选）　违反本条例第三十条规定，未将畜禽养殖废弃物资源化利用情况记入养殖记录，或者未保证养殖记录内容完整、真实的，由县级以上农业农村部门责令限期改正；
限期指令核对
-/
def check_ac4e1145cbad_42 : Rule := ⟨"违反本条例第三十条规定，未将畜禽养殖废弃物资源化利用情况记入养殖记录，或者未保证养殖记录内容完整、真实的", "县级以上农业农村部门", "", .deadline, "改正"⟩
theorem rule_ac4e1145cbad_42 (e : Evidence) :
    review check_ac4e1145cbad_42 e = .matched ↔ matched check_ac4e1145cbad_42 e :=
  matched_iff check_ac4e1145cbad_42 e
example : tests check_ac4e1145cbad_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第六十五条（节选）　违反本条例第四十二条第一款第二项、第三项规定，在饮用水水源一级保护区内停靠船舶或者设置与供水、保护水源无关的浮动设施的，由交通运输主管部门责令改正；
责令事项核对
-/
def check_ba0116bd5c90_65 : Rule := ⟨"违反本条例第四十二条第一款第二项、第三项规定，在饮用水水源一级保护区内停靠船舶或者设置与供水、保护水源无关的浮动设施的", "交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_ba0116bd5c90_65 (e : Evidence) :
    review check_ba0116bd5c90_65 e = .matched ↔ matched check_ba0116bd5c90_65 e :=
  matched_iff check_ba0116bd5c90_65 e
example : tests check_ba0116bd5c90_65 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
