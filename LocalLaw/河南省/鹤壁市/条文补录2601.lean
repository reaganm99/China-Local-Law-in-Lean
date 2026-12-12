import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第四十九条（节选）　违反本条例第二十八条第二款规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_1b642e31db52_49 : Rule := ⟨"违反本条例第二十八条第二款规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_1b642e31db52_49 (e : Evidence) :
    review check_1b642e31db52_49 e = .matched ↔ matched check_1b642e31db52_49 e :=
  matched_iff check_1b642e31db52_49 e
example : tests check_1b642e31db52_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第三十九条（节选）　违反本条例第二十八条规定，安装空调外机等户外设施，设置店铺门面、招牌、广告灯箱等不符合浚县古城特色风貌的，由浚县人民政府城市管理主管部门责令限期改正，
限期指令核对
-/
def check_a41118621cb2_39 : Rule := ⟨"违反本条例第二十八条规定，安装空调外机等户外设施，设置店铺门面、招牌、广告灯箱等不符合浚县古城特色风貌的", "浚县人民政府城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_a41118621cb2_39 (e : Evidence) :
    review check_a41118621cb2_39 e = .matched ↔ matched check_a41118621cb2_39 e :=
  matched_iff check_a41118621cb2_39 e
example : tests check_a41118621cb2_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
