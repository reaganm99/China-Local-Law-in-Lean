import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第三十一条（节选）　违反本条例第二十三条规定，车辆未经准许进入公园广场或者经准许进入公园广场后不按指定路线行驶、不按指定地点停放的，由城市管理执法主管部门责令改正；
责令事项核对
-/
def check_fdcc39418e9d_31 : Rule := ⟨"违反本条例第二十三条规定，车辆未经准许进入公园广场或者经准许进入公园广场后不按指定路线行驶、不按指定地点停放的", "城市管理执法主管部门", "", .unmarked, "改正"⟩
theorem rule_fdcc39418e9d_31 (e : Evidence) :
    review check_fdcc39418e9d_31 e = .matched ↔ matched check_fdcc39418e9d_31 e :=
  matched_iff check_fdcc39418e9d_31 e
example : tests check_fdcc39418e9d_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文节选
第十九条（节选）　违反本规定第九条第二款规定，未取得服务许可证从事餐厨垃圾经营性收集、运输或者处置活动的，由城市管理执法主管部门责令停止违法行为，
责令事项核对
-/
def check_fc52fb5af7e9_19 : Rule := ⟨"违反本规定第九条第二款规定，未取得服务许可证从事餐厨垃圾经营性收集、运输或者处置活动的", "城市管理执法主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_fc52fb5af7e9_19 (e : Evidence) :
    review check_fc52fb5af7e9_19 e = .matched ↔ matched check_fc52fb5af7e9_19 e :=
  matched_iff check_fc52fb5af7e9_19 e
example : tests check_fc52fb5af7e9_19 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
