import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第三十六条（节选）　违反本条例规定，开发建设单位配套建设的中小学校、幼儿园未按照建设工程规划许可证的规定进行建设的，由城乡规划行政主管部门责令停止建设；
责令事项核对
-/
def check_bc5d833a08e2_36 : Rule := ⟨"违反本条例规定，开发建设单位配套建设的中小学校、幼儿园未按照建设工程规划许可证的规定进行建设的", "城乡规划行政主管部门", "", .unmarked, "停止建设"⟩
theorem rule_bc5d833a08e2_36 (e : Evidence) :
    review check_bc5d833a08e2_36 e = .matched ↔ matched check_bc5d833a08e2_36 e :=
  matched_iff check_bc5d833a08e2_36 e
example : tests check_bc5d833a08e2_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第四十六条（节选）　违反本条例第十八条规定，建设单位未按照要求对绿地平面图进行公示的，由市、县（市）城市绿化行政主管部门责令限期改正。
限期指令核对
-/
def check_bb090d543ca6_46 : Rule := ⟨"违反本条例第十八条规定，建设单位未按照要求对绿地平面图进行公示的", "市、县（市）城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_bb090d543ca6_46 (e : Evidence) :
    review check_bb090d543ca6_46 e = .matched ↔ matched check_bb090d543ca6_46 e :=
  matched_iff check_bb090d543ca6_46 e
example : tests check_bb090d543ca6_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第三十六条（节选）　违反本条例第二十八条规定，在城市建成区内的，由城市管理部门责令改正，
责令事项核对
-/
def check_91996095d3f3_36 : Rule := ⟨"违反本条例第二十八条规定，在城市建成区内的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_91996095d3f3_36 (e : Evidence) :
    review check_91996095d3f3_36 e = .matched ↔ matched check_91996095d3f3_36 e :=
  matched_iff check_91996095d3f3_36 e
example : tests check_91996095d3f3_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第四十条（节选）　违反本条例第二十条第二款规定，建设单位未按照等效等量原则先行建设替代工程或者采取其他补偿措施的，由水行政主管部门责令限期改正；
限期指令核对
-/
def check_1804721f0bae_40 : Rule := ⟨"违反本条例第二十条第二款规定，建设单位未按照等效等量原则先行建设替代工程或者采取其他补偿措施的", "水行政主管部门", "", .deadline, "改正"⟩
theorem rule_1804721f0bae_40 (e : Evidence) :
    review check_1804721f0bae_40 e = .matched ↔ matched check_1804721f0bae_40 e :=
  matched_iff check_1804721f0bae_40 e
example : tests check_1804721f0bae_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
