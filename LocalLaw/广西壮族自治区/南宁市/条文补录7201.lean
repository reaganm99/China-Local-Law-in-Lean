import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第十三条（节选）　巡游车客运经营权实行无偿使用制度。
制度运行与推行核对
-/
def check_402b60b11e76_13 : Rule :=
  ⟨"巡游车客运经营权", .stated, "", .operate, none, "无偿使用制度"⟩
theorem rule_402b60b11e76_13 (e : Evidence) :
    review check_402b60b11e76_13 e = .matched ↔ confirmed check_402b60b11e76_13 e :=
  matched_iff check_402b60b11e76_13 e
example : tests check_402b60b11e76_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第二十一条（节选）　城市用水实行总量控制和定额管理相结合的管理制度。
制度运行与推行核对
-/
def check_517714ca337b_21 : Rule :=
  ⟨"城市用水", .stated, "", .operate, none, "总量控制和定额管理相结合的管理制度"⟩
theorem rule_517714ca337b_21 (e : Evidence) :
    review check_517714ca337b_21 e = .matched ↔ confirmed check_517714ca337b_21 e :=
  matched_iff check_517714ca337b_21 e
example : tests check_517714ca337b_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第十六条（节选）　本市建立献血者筛查和屏蔽制度。
制度建设动作核对
-/
def check_5e714a29ce6d_16 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "献血者筛查和屏蔽制度"⟩
theorem rule_5e714a29ce6d_16 (e : Evidence) :
    review check_5e714a29ce6d_16 e = .matched ↔ confirmed check_5e714a29ce6d_16 e :=
  matched_iff check_5e714a29ce6d_16 e
example : tests check_5e714a29ce6d_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第五条（节选）　环境保护行政主管部门对流域水污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_04302eb74247_5 : Rule :=
  ⟨"环境保护行政主管部门对流域水污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_04302eb74247_5 (e : Evidence) :
    review check_04302eb74247_5 e = .matched ↔ confirmed check_04302eb74247_5 e :=
  matched_iff check_04302eb74247_5 e
example : tests check_04302eb74247_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
