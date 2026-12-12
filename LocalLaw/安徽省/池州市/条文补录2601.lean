import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第二十三条（节选）　违反本条例第十四条第一款第五项规定，使用单位未保持住宅电梯紧急报警装置二十四小时有效应答紧急呼救的，由市场监督管理部门责令限期改正；
限期指令核对
-/
def check_2f5904455293_23 : Rule := ⟨"违反本条例第十四条第一款第五项规定，使用单位未保持住宅电梯紧急报警装置二十四小时有效应答紧急呼救的", "市场监督管理部门", "", .deadline, "改正"⟩
theorem rule_2f5904455293_23 (e : Evidence) :
    review check_2f5904455293_23 e = .matched ↔ matched check_2f5904455293_23 e :=
  matched_iff check_2f5904455293_23 e
example : tests check_2f5904455293_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文节选
第十七条（节选）　违反本条例第十条第四款规定，擅自捡拾、挖掘、采伐疫木及其剩余物的，由林业行政主管部门责令改正，
责令事项核对
-/
def check_18ad8f5e61a1_17 : Rule := ⟨"违反本条例第十条第四款规定，擅自捡拾、挖掘、采伐疫木及其剩余物的", "林业行政主管部门", "", .unmarked, "改正"⟩
theorem rule_18ad8f5e61a1_17 (e : Evidence) :
    review check_18ad8f5e61a1_17 e = .matched ↔ matched check_18ad8f5e61a1_17 e :=
  matched_iff check_18ad8f5e61a1_17 e
example : tests check_18ad8f5e61a1_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第三十一条（节选）　违反本条例第二十三条规定，海绵城市建设项目运营维护单位未履行日常巡查、维修和养护责任，造成设施不能正常运行的，由城市管理行政主管部门责令限期改正，
限期指令核对
-/
def check_6f9b970f7a58_31 : Rule := ⟨"违反本条例第二十三条规定，海绵城市建设项目运营维护单位未履行日常巡查、维修和养护责任，造成设施不能正常运行的", "城市管理行政主管部门", "", .deadline, "改正"⟩
theorem rule_6f9b970f7a58_31 (e : Evidence) :
    review check_6f9b970f7a58_31 e = .matched ↔ matched check_6f9b970f7a58_31 e :=
  matched_iff check_6f9b970f7a58_31 e
example : tests check_6f9b970f7a58_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
