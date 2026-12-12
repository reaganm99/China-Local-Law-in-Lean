import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第三十九条（节选）　违反第二十四条第一款规定，未经许可从事生活垃圾经营性收集、运输或者处置活动的，由城市管理行政执法部门责令停止违法行为，
责令事项核对
-/
def check_d3ef94b8b963_39 : Rule := ⟨"违反第二十四条第一款规定，未经许可从事生活垃圾经营性收集、运输或者处置活动的", "城市管理行政执法部门", "", .unmarked, "停止违法行为"⟩
theorem rule_d3ef94b8b963_39 (e : Evidence) :
    review check_d3ef94b8b963_39 e = .matched ↔ matched check_d3ef94b8b963_39 e :=
  matched_iff check_d3ef94b8b963_39 e
example : tests check_d3ef94b8b963_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第二十八条（节选）　违反本条例规定，公民、法人和其他组织在申报非物质文化遗产代表性项目、代表性传承人过程中弄虚作假的，由市、县、区人民政府文化行政主管部门责令改正；
责令事项核对
-/
def check_c1217b4f2188_28 : Rule := ⟨"违反本条例规定，公民、法人和其他组织在申报非物质文化遗产代表性项目、代表性传承人过程中弄虚作假的", "市、县、区人民政府文化行政主管部门", "", .unmarked, "改正"⟩
theorem rule_c1217b4f2188_28 (e : Evidence) :
    review check_c1217b4f2188_28 e = .matched ↔ matched check_c1217b4f2188_28 e :=
  matched_iff check_c1217b4f2188_28 e
example : tests check_c1217b4f2188_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
