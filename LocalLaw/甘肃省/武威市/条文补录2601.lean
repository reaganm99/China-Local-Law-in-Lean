import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第三十九条（节选）　违反本条例第二十条第三款规定，建设单位未在规定时间内完成附属绿地建设的，由城市绿化行政主管部门责令限期改正；
限期指令核对
-/
def check_4ab6886f219c_39 : Rule := ⟨"违反本条例第二十条第三款规定，建设单位未在规定时间内完成附属绿地建设的", "城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_4ab6886f219c_39 (e : Evidence) :
    review check_4ab6886f219c_39 e = .matched ↔ matched check_4ab6886f219c_39 e :=
  matched_iff check_4ab6886f219c_39 e
example : tests check_4ab6886f219c_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第四十六条（节选）　违反本条例第三十九条规定，有条件使用非常规水源而未使用的，由市、县（区）人民政府水行政主管部门责令限期改正；
限期指令核对
-/
def check_4e54edfe860c_46 : Rule := ⟨"违反本条例第三十九条规定，有条件使用非常规水源而未使用的", "市、县（区）人民政府水行政主管部门", "", .deadline, "改正"⟩
theorem rule_4e54edfe860c_46 (e : Evidence) :
    review check_4e54edfe860c_46 e = .matched ↔ matched check_4e54edfe860c_46 e :=
  matched_iff check_4e54edfe860c_46 e
example : tests check_4e54edfe860c_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第三十八条（节选）　违反本条例第十一条规定，在沙化土地上砍挖灌木、药材及其他固沙植物的，由相关部门责令停止违法行为，
责令事项核对
-/
def check_39c0eee88c4c_38 : Rule := ⟨"违反本条例第十一条规定，在沙化土地上砍挖灌木、药材及其他固沙植物的", "相关部门", "", .unmarked, "停止违法行为"⟩
theorem rule_39c0eee88c4c_38 (e : Evidence) :
    review check_39c0eee88c4c_38 e = .matched ↔ matched check_39c0eee88c4c_38 e :=
  matched_iff check_39c0eee88c4c_38 e
example : tests check_39c0eee88c4c_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
