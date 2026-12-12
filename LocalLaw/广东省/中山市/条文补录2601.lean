import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第四十条（节选）　违反本条例第十二条规定，供水设施使用的材料、设备不符合有关标准和卫生规范的，由市供水主管部门责令限期改正，
限期指令核对
-/
def check_16538e860a12_40 : Rule := ⟨"违反本条例第十二条规定，供水设施使用的材料、设备不符合有关标准和卫生规范的", "市供水主管部门", "", .deadline, "改正"⟩
theorem rule_16538e860a12_40 (e : Evidence) :
    review check_16538e860a12_40 e = .matched ↔ matched check_16538e860a12_40 e :=
  matched_iff check_16538e860a12_40 e
example : tests check_16538e860a12_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第四十六条（节选）　违反本条例第三十四条规定，擅自填堵或者覆盖内河涌的，由市水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_a0789d8a85d8_46 : Rule := ⟨"违反本条例第三十四条规定，擅自填堵或者覆盖内河涌的", "市水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_a0789d8a85d8_46 (e : Evidence) :
    review check_a0789d8a85d8_46 e = .matched ↔ matched check_a0789d8a85d8_46 e :=
  matched_iff check_a0789d8a85d8_46 e
example : tests check_a0789d8a85d8_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
