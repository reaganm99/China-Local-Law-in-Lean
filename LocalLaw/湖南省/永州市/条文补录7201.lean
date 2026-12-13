import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第二条（节选）　公园广场实行名录和分类管理。
制度运行与推行核对
-/
def check_d0707bcd21d7_2 : Rule :=
  ⟨"公园广场", .stated, "", .operate, none, "名录和分类管理"⟩
theorem rule_d0707bcd21d7_2 (e : Evidence) :
    review check_d0707bcd21d7_2 e = .matched ↔ confirmed check_d0707bcd21d7_2 e :=
  matched_iff check_d0707bcd21d7_2 e
example : tests check_d0707bcd21d7_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第二十四条（节选）　历史城区实行交通总量控制和分区交通管理，
制度运行与推行核对
-/
def check_a45f5beba1f6_24 : Rule :=
  ⟨"历史城区", .stated, "", .operate, none, "交通总量控制和分区交通管理"⟩
theorem rule_a45f5beba1f6_24 (e : Evidence) :
    review check_a45f5beba1f6_24 e = .matched ↔ confirmed check_a45f5beba1f6_24 e :=
  matched_iff check_a45f5beba1f6_24 e
example : tests check_a45f5beba1f6_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第十二条（节选）　永州市、宁远县人民政府建立舜帝陵保护工作专家咨询制度，
制度建设动作核对
-/
def check_cf17ff6df55b_12 : Rule :=
  ⟨"永州市、宁远县人民政府", .stated, "", .establish, none, "舜帝陵保护工作专家咨询制度"⟩
theorem rule_cf17ff6df55b_12 (e : Evidence) :
    review check_cf17ff6df55b_12 e = .matched ↔ confirmed check_cf17ff6df55b_12 e :=
  matched_iff check_cf17ff6df55b_12 e
example : tests check_cf17ff6df55b_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
