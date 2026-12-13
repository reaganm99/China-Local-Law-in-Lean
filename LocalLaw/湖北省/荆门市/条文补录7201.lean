import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第二条（节选）　本市实行城市化管理区域内建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理，
制度运行与推行核对
-/
def check_7d02ce5c07da_2 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "城市化管理区域内建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理"⟩
theorem rule_7d02ce5c07da_2 (e : Evidence) :
    review check_7d02ce5c07da_2 e = .matched ↔ confirmed check_7d02ce5c07da_2 e :=
  matched_iff check_7d02ce5c07da_2 e
example : tests check_7d02ce5c07da_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第四十六条（节选）　生态环境主管部门对噪声、油烟排放实施统一监督管理。
制度运行与推行核对
-/
def check_0369012b6af4_46 : Rule :=
  ⟨"生态环境主管部门对噪声、油烟排放", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_0369012b6af4_46 (e : Evidence) :
    review check_0369012b6af4_46 e = .matched ↔ confirmed check_0369012b6af4_46 e :=
  matched_iff check_0369012b6af4_46 e
example : tests check_0369012b6af4_46 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第二十条（节选）　沮漳河流域实行水污染物排放标准和重点水污染物排放总量控制、排污许可管理制度。
制度运行与推行核对
-/
def check_ba0116bd5c90_20 : Rule :=
  ⟨"沮漳河流域", .stated, "", .operate, none, "水污染物排放标准和重点水污染物排放总量控制、排污许可管理制度"⟩
theorem rule_ba0116bd5c90_20 (e : Evidence) :
    review check_ba0116bd5c90_20 e = .matched ↔ confirmed check_ba0116bd5c90_20 e :=
  matched_iff check_ba0116bd5c90_20 e
example : tests check_ba0116bd5c90_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第四十四条（节选）　漳河水库岛屿实行分类管理制度。
制度运行与推行核对
-/
def check_ba0116bd5c90_44 : Rule :=
  ⟨"漳河水库岛屿", .stated, "", .operate, none, "分类管理制度"⟩
theorem rule_ba0116bd5c90_44 (e : Evidence) :
    review check_ba0116bd5c90_44 e = .matched ↔ confirmed check_ba0116bd5c90_44 e :=
  matched_iff check_ba0116bd5c90_44 e
example : tests check_ba0116bd5c90_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
