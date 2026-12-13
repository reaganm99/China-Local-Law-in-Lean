import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第十四条（节选）　城市市容和环境卫生管理实行责任区制度。
制度运行与推行核对
-/
def check_bdbdb847ecdf_14 : Rule :=
  ⟨"城市市容和环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_bdbdb847ecdf_14 (e : Evidence) :
    review check_bdbdb847ecdf_14 e = .matched ↔ confirmed check_bdbdb847ecdf_14 e :=
  matched_iff check_bdbdb847ecdf_14 e
example : tests check_bdbdb847ecdf_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第五条（节选）　市生态环境主管部门及其派出机构对大气污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_6f8457095d3f_5 : Rule :=
  ⟨"市生态环境主管部门及其派出机构对大气污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_6f8457095d3f_5 (e : Evidence) :
    review check_6f8457095d3f_5 e = .matched ↔ confirmed check_6f8457095d3f_5 e :=
  matched_iff check_6f8457095d3f_5 e
example : tests check_6f8457095d3f_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第四十五条（节选）　本市实行大气污染防治网格化监督管理制度。
制度运行与推行核对
-/
def check_6f8457095d3f_45 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "大气污染防治网格化监督管理制度"⟩
theorem rule_6f8457095d3f_45 (e : Evidence) :
    review check_6f8457095d3f_45 e = .matched ↔ confirmed check_6f8457095d3f_45 e :=
  matched_iff check_6f8457095d3f_45 e
example : tests check_6f8457095d3f_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
