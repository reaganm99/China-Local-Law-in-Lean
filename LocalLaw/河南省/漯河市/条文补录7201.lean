import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第十条（节选）　城市市容和环境卫生实行责任区制度。
制度运行与推行核对
-/
def check_b10c271d7b12_10 : Rule :=
  ⟨"城市市容和环境卫生", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_b10c271d7b12_10 (e : Evidence) :
    review check_b10c271d7b12_10 e = .matched ↔ confirmed check_b10c271d7b12_10 e :=
  matched_iff check_b10c271d7b12_10 e
example : tests check_b10c271d7b12_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第五条（节选）　生态环境主管部门对本行政区域内扬尘污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_da13e6aa35ea_5 : Rule :=
  ⟨"生态环境主管部门对本行政区域内扬尘污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_da13e6aa35ea_5 (e : Evidence) :
    review check_da13e6aa35ea_5 e = .matched ↔ confirmed check_da13e6aa35ea_5 e :=
  matched_iff check_da13e6aa35ea_5 e
example : tests check_da13e6aa35ea_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
