import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第十六条（节选）　用人单位未按期与劳动者签订劳动合同的，由劳动保障行政部门责令限期改正；
限期指令核对
-/
def check_2b221d147d5a_16 : Rule := ⟨"用人单位未按期与劳动者签订劳动合同的", "劳动保障行政部门", "", .deadline, "改正"⟩
theorem rule_2b221d147d5a_16 (e : Evidence) :
    review check_2b221d147d5a_16 e = .matched ↔ matched check_2b221d147d5a_16 e :=
  matched_iff check_2b221d147d5a_16 e
example : tests check_2b221d147d5a_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第二十五条（节选）　违反本条例规定，市卫生计生主管部门应当组织编制医疗卫生设施规划而未组织编制的，或者未按照法定程序编制、修改医疗卫生设施规划的，由市人民政府责令改正，
责令事项核对
-/
def check_4aac768808f1_25 : Rule := ⟨"违反本条例规定，市卫生计生主管部门应当组织编制医疗卫生设施规划而未组织编制的，或者未按照法定程序编制、修改医疗卫生设施规划的", "市人民政府", "", .unmarked, "改正"⟩
theorem rule_4aac768808f1_25 (e : Evidence) :
    review check_4aac768808f1_25 e = .matched ↔ matched check_4aac768808f1_25 e :=
  matched_iff check_4aac768808f1_25 e
example : tests check_4aac768808f1_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第三十六条（节选）　违反本条例第十一条第四款规定，非法转让、出租、炒买炒卖墓（格）位的，由民政部门责令限期改正，
限期指令核对
-/
def check_e2dbbb55ca39_36 : Rule := ⟨"违反本条例第十一条第四款规定，非法转让、出租、炒买炒卖墓（格）位的", "民政部门", "", .deadline, "改正"⟩
theorem rule_e2dbbb55ca39_36 (e : Evidence) :
    review check_e2dbbb55ca39_36 e = .matched ↔ matched check_e2dbbb55ca39_36 e :=
  matched_iff check_e2dbbb55ca39_36 e
example : tests check_e2dbbb55ca39_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第三十九条（节选）　违反本条例第二十条第一款规定，非法接运遗体的，由民政部门责令停止违法行为，
责令事项核对
-/
def check_e2dbbb55ca39_39 : Rule := ⟨"违反本条例第二十条第一款规定，非法接运遗体的", "民政部门", "", .unmarked, "停止违法行为"⟩
theorem rule_e2dbbb55ca39_39 (e : Evidence) :
    review check_e2dbbb55ca39_39 e = .matched ↔ matched check_e2dbbb55ca39_39 e :=
  matched_iff check_e2dbbb55ca39_39 e
example : tests check_e2dbbb55ca39_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
