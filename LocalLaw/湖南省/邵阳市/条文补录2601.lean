import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第二十八条（节选）　违反本条例第十二条第一款规定，建设单位未在规定时间内完成配套绿化建设的，由城市管理部门责令限期改正；
限期指令核对
-/
def check_20e99a3c1324_28 : Rule := ⟨"违反本条例第十二条第一款规定，建设单位未在规定时间内完成配套绿化建设的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_20e99a3c1324_28 (e : Evidence) :
    review check_20e99a3c1324_28 e = .matched ↔ matched check_20e99a3c1324_28 e :=
  matched_iff check_20e99a3c1324_28 e
example : tests check_20e99a3c1324_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第三十条（节选）　违反本条例第二十一条规定，新建各类管线、建（构）筑物等没有避让现有树木、绿地的，由城市管理部门责令改正，
责令事项核对
-/
def check_20e99a3c1324_30 : Rule := ⟨"违反本条例第二十一条规定，新建各类管线、建（构）筑物等没有避让现有树木、绿地的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_20e99a3c1324_30 (e : Evidence) :
    review check_20e99a3c1324_30 e = .matched ↔ matched check_20e99a3c1324_30 e :=
  matched_iff check_20e99a3c1324_30 e
example : tests check_20e99a3c1324_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第三十二条（节选）　违反本条例规定，未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡镇人民政府责令停止建设，
责令事项核对
-/
def check_d61771679628_32 : Rule := ⟨"违反本条例规定，未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "乡镇人民政府", "", .unmarked, "停止建设"⟩
theorem rule_d61771679628_32 (e : Evidence) :
    review check_d61771679628_32 e = .matched ↔ matched check_d61771679628_32 e :=
  matched_iff check_d61771679628_32 e
example : tests check_d61771679628_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第四十四条（节选）　违反本条例第三十条第一款规定进行休闲垂钓的，由县级以上人民政府农业农村主管部门责令停止违法行为，
责令事项核对
-/
def check_35b2af2797c6_44 : Rule := ⟨"违反本条例第三十条第一款规定进行休闲垂钓的", "县级以上人民政府农业农村主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_35b2af2797c6_44 (e : Evidence) :
    review check_35b2af2797c6_44 e = .matched ↔ matched check_35b2af2797c6_44 e :=
  matched_iff check_35b2af2797c6_44 e
example : tests check_35b2af2797c6_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
