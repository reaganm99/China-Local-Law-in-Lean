import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第四十九条（节选）　违反本条例规定，未经批准从事环境卫生经营性清扫、收集、运输或者处置活动的，由城市管理行政主管部门责令停止违法行为，
责令事项核对
-/
def check_8a8b041c14cb_49 : Rule := ⟨"违反本条例规定，未经批准从事环境卫生经营性清扫、收集、运输或者处置活动的", "城市管理行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_8a8b041c14cb_49 (e : Evidence) :
    review check_8a8b041c14cb_49 e = .matched ↔ matched check_8a8b041c14cb_49 e :=
  matched_iff check_8a8b041c14cb_49 e
example : tests check_8a8b041c14cb_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第二十条（节选）　有本条例第九条第二项行为的，由物业管理行政主管部门责令改正。
责令事项核对
-/
def check_a34fb5399ec2_20 : Rule := ⟨"有本条例第九条第二项行为的", "物业管理行政主管部门", "", .unmarked, "改正"⟩
theorem rule_a34fb5399ec2_20 (e : Evidence) :
    review check_a34fb5399ec2_20 e = .matched ↔ matched check_a34fb5399ec2_20 e :=
  matched_iff check_a34fb5399ec2_20 e
example : tests check_a34fb5399ec2_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
