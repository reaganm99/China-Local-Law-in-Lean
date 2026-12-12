import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第四十九条（节选）　违反本条例第二十八条第一款和第二款规定，设置收购废旧物品的经营场所或者从事影响市容的经营活动的，由城市管理综合执法部门责令限期改正；
限期指令核对
-/
def check_8187ee855d7d_49 : Rule := ⟨"违反本条例第二十八条第一款和第二款规定，设置收购废旧物品的经营场所或者从事影响市容的经营活动的", "城市管理综合执法部门", "", .deadline, "改正"⟩
theorem rule_8187ee855d7d_49 (e : Evidence) :
    review check_8187ee855d7d_49 e = .matched ↔ matched check_8187ee855d7d_49 e :=
  matched_iff check_8187ee855d7d_49 e
example : tests check_8187ee855d7d_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第七十三条（节选）　业主委员会不履行法律、法规规定的职责或者实施超越业主大会赋予的职权、侵害业主合法权益的，由街道办事处、乡（镇）人民政府责令限期改正；
限期指令核对
-/
def check_a896823fe225_73 : Rule := ⟨"业主委员会不履行法律、法规规定的职责或者实施超越业主大会赋予的职权、侵害业主合法权益的", "街道办事处、乡（镇）人民政府", "", .deadline, "改正"⟩
theorem rule_a896823fe225_73 (e : Evidence) :
    review check_a896823fe225_73 e = .matched ↔ matched check_a896823fe225_73 e :=
  matched_iff check_a896823fe225_73 e
example : tests check_a896823fe225_73 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第二十八条（节选）　违反本条例规定，擅自从事餐厨废弃物收集、运输活动的，由市、县级人民政府市容和环境卫生主管部门责令停止违法行为，
责令事项核对
-/
def check_20ee58507ca0_28 : Rule := ⟨"违反本条例规定，擅自从事餐厨废弃物收集、运输活动的", "市、县级人民政府市容和环境卫生主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_20ee58507ca0_28 (e : Evidence) :
    review check_20ee58507ca0_28 e = .matched ↔ matched check_20ee58507ca0_28 e :=
  matched_iff check_20ee58507ca0_28 e
example : tests check_20ee58507ca0_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
