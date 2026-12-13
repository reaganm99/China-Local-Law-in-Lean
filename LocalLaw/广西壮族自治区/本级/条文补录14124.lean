import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第四十五条（节选）　违反本条例第二十八条规定，森林防火期内未经批准擅自在森林防火区内野外用火的，由县级人民政府林业主管部门责令停止违法行为，
责令事项核对
-/
def check_5b45c14116b7_45 : Rule := ⟨"违反本条例第二十八条规定，森林防火期内未经批准擅自在森林防火区内野外用火的", "县级人民政府林业主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_5b45c14116b7_45 (e : Evidence) :
    review check_5b45c14116b7_45 e = .matched ↔ matched check_5b45c14116b7_45 e :=
  matched_iff check_5b45c14116b7_45 e
example : tests check_5b45c14116b7_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第七十九条（节选）　违反本条例第五十五条第一款规定，在漓江干流、主要支流、源头、水库保护范围内的水体网箱养殖以及可能造成水域污染的其他规模养殖的，或者在漓江流域的其他水体内从事限制规模外养殖生产的，由渔业行政主管部门责令停止违法行为，
责令事项核对
-/
def check_7f50d9566151_79 : Rule := ⟨"违反本条例第五十五条第一款规定，在漓江干流、主要支流、源头、水库保护范围内的水体网箱养殖以及可能造成水域污染的其他规模养殖的，或者在漓江流域的其他水体内从事限制规模外养殖生产的", "渔业行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_7f50d9566151_79 (e : Evidence) :
    review check_7f50d9566151_79 e = .matched ↔ matched check_7f50d9566151_79 e :=
  matched_iff check_7f50d9566151_79 e
example : tests check_7f50d9566151_79 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第六十三条（节选）　违反本条例第四十二条规定，未安装并联网自动监测设备的，对不正常运行自动监测设备或者存在弄虚作假行为导致自动监测设备不能反映真实排污状况的，由县级以上人民政府生态环境主管部门责令改正，
责令事项核对
-/
def check_bb557d6e4999_63 : Rule := ⟨"违反本条例第四十二条规定，未安装并联网自动监测设备的，对不正常运行自动监测设备或者存在弄虚作假行为导致自动监测设备不能反映真实排污状况的", "县级以上人民政府生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_bb557d6e4999_63 (e : Evidence) :
    review check_bb557d6e4999_63 e = .matched ↔ matched check_bb557d6e4999_63 e :=
  matched_iff check_bb557d6e4999_63 e
example : tests check_bb557d6e4999_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第四十条（节选）　买卖、出租或者以其他任何形式转让矿产资源的，由地质矿产主管部门责令停止违法行为，
责令事项核对
-/
def check_965f39e06827_40 : Rule := ⟨"买卖、出租或者以其他任何形式转让矿产资源的", "地质矿产主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_965f39e06827_40 (e : Evidence) :
    review check_965f39e06827_40 e = .matched ↔ matched check_965f39e06827_40 e :=
  matched_iff check_965f39e06827_40 e
example : tests check_965f39e06827_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第三十九条（节选）　违反本条例第十二条规定，未经批准擅自设立风景名胜区的，由风景名胜区行政主管部门责令改正，
责令事项核对
-/
def check_ad85c9b891b0_39 : Rule := ⟨"违反本条例第十二条规定，未经批准擅自设立风景名胜区的", "风景名胜区行政主管部门", "", .unmarked, "改正"⟩
theorem rule_ad85c9b891b0_39 (e : Evidence) :
    review check_ad85c9b891b0_39 e = .matched ↔ matched check_ad85c9b891b0_39 e :=
  matched_iff check_ad85c9b891b0_39 e
example : tests check_ad85c9b891b0_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
