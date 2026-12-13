import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第十六条（节选）　历史城区、历史文化街区、历史建筑实行保护责任人制度。
制度运行与推行核对
-/
def check_5233eeaf1b03_16 : Rule :=
  ⟨"历史城区、历史文化街区、历史建筑", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_5233eeaf1b03_16 (e : Evidence) :
    review check_5233eeaf1b03_16 e = .matched ↔ confirmed check_5233eeaf1b03_16 e :=
  matched_iff check_5233eeaf1b03_16 e
example : tests check_5233eeaf1b03_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第七条（节选）　城市管理主管部门建立完善市容和环境卫生考评制度，
制度建立和完善分项核对
-/
def check_b6387b71898a_7 : Rule :=
  ⟨"城市管理主管部门", .stated, "", .establish, (some .improve), "市容和环境卫生考评制度"⟩
theorem rule_b6387b71898a_7 (e : Evidence) :
    review check_b6387b71898a_7 e = .matched ↔ confirmed check_b6387b71898a_7 e :=
  matched_iff check_b6387b71898a_7 e
example : tests check_b6387b71898a_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第十条（节选）　本市实行市容和环境卫生责任区制度。
制度运行与推行核对
-/
def check_b6387b71898a_10 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容和环境卫生责任区制度"⟩
theorem rule_b6387b71898a_10 (e : Evidence) :
    review check_b6387b71898a_10 e = .matched ↔ confirmed check_b6387b71898a_10 e :=
  matched_iff check_b6387b71898a_10 e
example : tests check_b6387b71898a_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第五条（节选）　市、县（市、区）文物行政主管部门对本行政区域内的海丝史迹保护实施监督管理。
制度运行与推行核对
-/
def check_65606d3832da_5 : Rule :=
  ⟨"市、县（市、区）文物行政主管部门对本行政区域内的海丝史迹保护", .stated, "", .implement, none, "监督管理"⟩
theorem rule_65606d3832da_5 (e : Evidence) :
    review check_65606d3832da_5 e = .matched ↔ confirmed check_65606d3832da_5 e :=
  matched_iff check_65606d3832da_5 e
example : tests check_65606d3832da_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
