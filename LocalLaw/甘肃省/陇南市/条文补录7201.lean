import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第四条（节选）　本市养犬实行严格管理区和一般管理区分区管理。
制度运行与推行核对
-/
def check_e400bf82e349_4 : Rule :=
  ⟨"本市养犬", .stated, "", .operate, none, "严格管理区和一般管理区分区管理"⟩
theorem rule_e400bf82e349_4 (e : Evidence) :
    review check_e400bf82e349_4 e = .matched ↔ confirmed check_e400bf82e349_4 e :=
  matched_iff check_e400bf82e349_4 e
example : tests check_e400bf82e349_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第二十三条（节选）　养犬登记实行年审制度。
制度运行与推行核对
-/
def check_e400bf82e349_23 : Rule :=
  ⟨"养犬登记", .stated, "", .operate, none, "年审制度"⟩
theorem rule_e400bf82e349_23 (e : Evidence) :
    review check_e400bf82e349_23 e = .matched ↔ confirmed check_e400bf82e349_23 e :=
  matched_iff check_e400bf82e349_23 e
example : tests check_e400bf82e349_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第二十九条（节选）　城乡环境卫生综合治理实行责任区制度。
制度运行与推行核对
-/
def check_f6fb202c9c35_29 : Rule :=
  ⟨"城乡环境卫生综合治理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_f6fb202c9c35_29 (e : Evidence) :
    review check_f6fb202c9c35_29 e = .matched ↔ confirmed check_f6fb202c9c35_29 e :=
  matched_iff check_f6fb202c9c35_29 e
example : tests check_f6fb202c9c35_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第三十六条（节选）　市、县（区）实行饮用水水源地水环境保护目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_83f1837a87aa_36 : Rule :=
  ⟨"市、县（区）", .stated, "", .operate, none, "饮用水水源地水环境保护目标责任制和考核评价制度"⟩
theorem rule_83f1837a87aa_36 (e : Evidence) :
    review check_83f1837a87aa_36 e = .matched ↔ confirmed check_83f1837a87aa_36 e :=
  matched_iff check_83f1837a87aa_36 e
example : tests check_83f1837a87aa_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
