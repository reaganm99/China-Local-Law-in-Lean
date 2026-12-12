import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第三十二条（节选）　违反本条例第二十一条的规定，超过承诺期限，不自行拆除原宅基地上建筑物的，由乡镇人民政府责令限期改正；
限期指令核对
-/
def check_22518f8f11f9_32 : Rule := ⟨"违反本条例第二十一条的规定，超过承诺期限，不自行拆除原宅基地上建筑物的", "乡镇人民政府", "", .deadline, "改正"⟩
theorem rule_22518f8f11f9_32 (e : Evidence) :
    review check_22518f8f11f9_32 e = .matched ↔ matched check_22518f8f11f9_32 e :=
  matched_iff check_22518f8f11f9_32 e
example : tests check_22518f8f11f9_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第二十八条（节选）　在共用楼道内为电动车充电的，由城市管理和综合执法主管部门责令改正；
责令事项核对
-/
def check_9c19719dea49_28 : Rule := ⟨"在共用楼道内为电动车充电的", "城市管理和综合执法主管部门", "", .unmarked, "改正"⟩
theorem rule_9c19719dea49_28 (e : Evidence) :
    review check_9c19719dea49_28 e = .matched ↔ matched check_9c19719dea49_28 e :=
  matched_iff check_9c19719dea49_28 e
example : tests check_9c19719dea49_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第四十七条（节选）　违反本条例第三十二条第一款规定进行休闲垂钓的，由县级以上人民政府农业农村主管部门责令停止违法行为，
责令事项核对
-/
def check_3903067399c5_47 : Rule := ⟨"违反本条例第三十二条第一款规定进行休闲垂钓的", "县级以上人民政府农业农村主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_3903067399c5_47 (e : Evidence) :
    review check_3903067399c5_47 e = .matched ↔ matched check_3903067399c5_47 e :=
  matched_iff check_3903067399c5_47 e
example : tests check_3903067399c5_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
