import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第十七条（节选）　供热经营实行许可制度，
制度运行与推行核对
-/
def check_940757cafb8c_17 : Rule :=
  ⟨"供热经营", .stated, "", .operate, none, "许可制度"⟩
theorem rule_940757cafb8c_17 (e : Evidence) :
    review check_940757cafb8c_17 e = .matched ↔ confirmed check_940757cafb8c_17 e :=
  matched_iff check_940757cafb8c_17 e
example : tests check_940757cafb8c_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第七条（节选）　本市对公园和广场实行名录管理与分类分级管理。
制度运行与推行核对
-/
def check_eabaa9c45c24_7 : Rule :=
  ⟨"本市对公园和广场", .stated, "", .operate, none, "名录管理与分类分级管理"⟩
theorem rule_eabaa9c45c24_7 (e : Evidence) :
    review check_eabaa9c45c24_7 e = .matched ↔ confirmed check_eabaa9c45c24_7 e :=
  matched_iff check_eabaa9c45c24_7 e
example : tests check_eabaa9c45c24_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第八条（节选）　城市市容和环境卫生管理实行责任区和责任人制度。
制度运行与推行核对
-/
def check_aa906319a45d_8 : Rule :=
  ⟨"城市市容和环境卫生管理", .stated, "", .operate, none, "责任区和责任人制度"⟩
theorem rule_aa906319a45d_8 (e : Evidence) :
    review check_aa906319a45d_8 e = .matched ↔ confirmed check_aa906319a45d_8 e :=
  matched_iff check_aa906319a45d_8 e
example : tests check_aa906319a45d_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第二十四条（节选）　本市行政区域内实行非道路移动机械使用申报制度。
制度运行与推行核对
-/
def check_ccb20c851112_24 : Rule :=
  ⟨"本市行政区域内", .stated, "", .operate, none, "非道路移动机械使用申报制度"⟩
theorem rule_ccb20c851112_24 (e : Evidence) :
    review check_ccb20c851112_24 e = .matched ↔ confirmed check_ccb20c851112_24 e :=
  matched_iff check_ccb20c851112_24 e
example : tests check_ccb20c851112_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
