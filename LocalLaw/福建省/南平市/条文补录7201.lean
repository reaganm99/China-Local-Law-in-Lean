import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第十六条（节选）　对科技特派员实行动态管理。
制度运行与推行核对
-/
def check_1337f75b0e61_16 : Rule :=
  ⟨"对科技特派员", .stated, "", .operate, none, "动态管理"⟩
theorem rule_1337f75b0e61_16 (e : Evidence) :
    review check_1337f75b0e61_16 e = .matched ↔ confirmed check_1337f75b0e61_16 e :=
  matched_iff check_1337f75b0e61_16 e
example : tests check_1337f75b0e61_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第九条（节选）　市容和环境卫生实行责任区制度，
制度运行与推行核对
-/
def check_0d5594b6f57e_9 : Rule :=
  ⟨"市容和环境卫生", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_0d5594b6f57e_9 (e : Evidence) :
    review check_0d5594b6f57e_9 e = .matched ↔ confirmed check_0d5594b6f57e_9 e :=
  matched_iff check_0d5594b6f57e_9 e
example : tests check_0d5594b6f57e_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第十条（节选）　本市行政区域内的朱子文化遗存实施名录管理。
制度运行与推行核对
-/
def check_e2baa7a7ae66_10 : Rule :=
  ⟨"本市行政区域内的朱子文化遗存", .stated, "", .implement, none, "名录管理"⟩
theorem rule_e2baa7a7ae66_10 (e : Evidence) :
    review check_e2baa7a7ae66_10 e = .matched ↔ confirmed check_e2baa7a7ae66_10 e :=
  matched_iff check_e2baa7a7ae66_10 e
example : tests check_e2baa7a7ae66_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第六条（节选）　饮用水水源保护实行环境目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_a11bec652210_6 : Rule :=
  ⟨"饮用水水源保护", .stated, "", .operate, none, "环境目标责任制和考核评价制度"⟩
theorem rule_a11bec652210_6 (e : Evidence) :
    review check_a11bec652210_6 e = .matched ↔ confirmed check_a11bec652210_6 e :=
  matched_iff check_a11bec652210_6 e
example : tests check_a11bec652210_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第十二条（节选）　饮用水水源实行保护区制度，
制度运行与推行核对
-/
def check_a11bec652210_12 : Rule :=
  ⟨"饮用水水源", .stated, "", .operate, none, "保护区制度"⟩
theorem rule_a11bec652210_12 (e : Evidence) :
    review check_a11bec652210_12 e = .matched ↔ confirmed check_a11bec652210_12 e :=
  matched_iff check_a11bec652210_12 e
example : tests check_a11bec652210_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
