import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第二十三条（节选）　违反本条例第十条规定，餐饮经营者未主动对消费者进行防止食品浪费提示提醒的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_68630ddc37b0_23 : Rule := ⟨"违反本条例第十条规定，餐饮经营者未主动对消费者进行防止食品浪费提示提醒的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_68630ddc37b0_23 (e : Evidence) :
    review check_68630ddc37b0_23 e = .matched ↔ matched check_68630ddc37b0_23 e :=
  matched_iff check_68630ddc37b0_23 e
example : tests check_68630ddc37b0_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第二十三条（节选）　违反本条例第十一条第一款、第十九条规定，未制定或未严格落实古建筑维修、利用方案的，由古建筑所在地的文物主管部门责令限期改正。
限期指令核对
-/
def check_3fbcb742542d_23 : Rule := ⟨"违反本条例第十一条第一款、第十九条规定，未制定或未严格落实古建筑维修、利用方案的", "古建筑所在地的文物主管部门", "", .deadline, "改正"⟩
theorem rule_3fbcb742542d_23 (e : Evidence) :
    review check_3fbcb742542d_23 e = .matched ↔ matched check_3fbcb742542d_23 e :=
  matched_iff check_3fbcb742542d_23 e
example : tests check_3fbcb742542d_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
