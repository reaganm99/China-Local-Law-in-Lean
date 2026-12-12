import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第四十七条（节选）　违反本条例第十一条规定，地下管线工程建设单位未取得建设工程规划许可证进行建设或者未按照建设工程规划许可证的规定进行建设的，由县级以上人民政府自然资源和规划主管部门责令停止建设，
责令事项核对
-/
def check_cb9c55c4cc90_47 : Rule := ⟨"违反本条例第十一条规定，地下管线工程建设单位未取得建设工程规划许可证进行建设或者未按照建设工程规划许可证的规定进行建设的", "县级以上人民政府自然资源和规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_cb9c55c4cc90_47 (e : Evidence) :
    review check_cb9c55c4cc90_47 e = .matched ↔ matched check_cb9c55c4cc90_47 e :=
  matched_iff check_cb9c55c4cc90_47 e
example : tests check_cb9c55c4cc90_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第五十条（节选）　违反本条例第二十二条第一项规定，地下管线工程施工单位未按照工程设计图纸或者施工技术标准施工的，由县级以上人民政府住房和城乡建设主管部门责令改正，
责令事项核对
-/
def check_cb9c55c4cc90_50 : Rule := ⟨"违反本条例第二十二条第一项规定，地下管线工程施工单位未按照工程设计图纸或者施工技术标准施工的", "县级以上人民政府住房和城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_cb9c55c4cc90_50 (e : Evidence) :
    review check_cb9c55c4cc90_50 e = .matched ↔ matched check_cb9c55c4cc90_50 e :=
  matched_iff check_cb9c55c4cc90_50 e
example : tests check_cb9c55c4cc90_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第二十四条（节选）　修复治理责任主体未予修复治理或者修复治理未达到验收要求的，由自然资源和规划部门责令限期改正；
限期指令核对
-/
def check_01a0ac92ed24_24 : Rule := ⟨"修复治理责任主体未予修复治理或者修复治理未达到验收要求的", "自然资源和规划部门", "", .deadline, "改正"⟩
theorem rule_01a0ac92ed24_24 (e : Evidence) :
    review check_01a0ac92ed24_24 e = .matched ↔ matched check_01a0ac92ed24_24 e :=
  matched_iff check_01a0ac92ed24_24 e
example : tests check_01a0ac92ed24_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第四十六条（节选）　违反本条例第二十条第一款规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由县级以上人民政府城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_c261f9d6802e_46 : Rule := ⟨"违反本条例第二十条第一款规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "县级以上人民政府城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_c261f9d6802e_46 (e : Evidence) :
    review check_c261f9d6802e_46 e = .matched ↔ matched check_c261f9d6802e_46 e :=
  matched_iff check_c261f9d6802e_46 e
example : tests check_c261f9d6802e_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
