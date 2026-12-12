import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第二十六条（节选）　违反本条例第十三条、第十四条第一款规定，餐饮经营者未在经营场所醒目位置设置节约餐饮、光盘行动等标识标牌，或者未提示、劝导消费者以光盘为宜进行点餐的，由市、县（区）人民政府市场监管部门责令改正，
责令事项核对
-/
def check_a359bb679691_26 : Rule := ⟨"违反本条例第十三条、第十四条第一款规定，餐饮经营者未在经营场所醒目位置设置节约餐饮、光盘行动等标识标牌，或者未提示、劝导消费者以光盘为宜进行点餐的", "市、县（区）人民政府市场监管部门", "", .unmarked, "改正"⟩
theorem rule_a359bb679691_26 (e : Evidence) :
    review check_a359bb679691_26 e = .matched ↔ matched check_a359bb679691_26 e :=
  matched_iff check_a359bb679691_26 e
example : tests check_a359bb679691_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第三十七条（节选）　违反本条例第十七条第二款规定，未经城市管理行政主管部门同意，擅自设置大型户外广告，影响市容的，由城市管理行政执法部门责令停止违法行为，
责令事项核对
-/
def check_14f988fc7124_37 : Rule := ⟨"违反本条例第十七条第二款规定，未经城市管理行政主管部门同意，擅自设置大型户外广告，影响市容的", "城市管理行政执法部门", "", .unmarked, "停止违法行为"⟩
theorem rule_14f988fc7124_37 (e : Evidence) :
    review check_14f988fc7124_37 e = .matched ↔ matched check_14f988fc7124_37 e :=
  matched_iff check_14f988fc7124_37 e
example : tests check_14f988fc7124_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第四十一条（节选）　违反本条例第十三条第二项规定，在公共场所随地吐痰，乱扔烟头、果皮、纸屑的，由城市管理部门责令纠正违法行为，
责令事项核对
-/
def check_144c768c5c3d_41 : Rule := ⟨"违反本条例第十三条第二项规定，在公共场所随地吐痰，乱扔烟头、果皮、纸屑的", "城市管理部门", "", .unmarked, "纠正违法行为"⟩
theorem rule_144c768c5c3d_41 (e : Evidence) :
    review check_144c768c5c3d_41 e = .matched ↔ matched check_144c768c5c3d_41 e :=
  matched_iff check_144c768c5c3d_41 e
example : tests check_144c768c5c3d_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
