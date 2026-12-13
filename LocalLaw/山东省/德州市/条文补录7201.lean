import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第三十三条（节选）　犬只收容场所应当建立犬只领养制度，
制度建设动作核对
-/
def check_8d0b85326c95_33 : Rule :=
  ⟨"犬只收容场所", .duty, "", .establish, none, "犬只领养制度"⟩
theorem rule_8d0b85326c95_33 (e : Evidence) :
    review check_8d0b85326c95_33 e = .matched ↔ confirmed check_8d0b85326c95_33 e :=
  matched_iff check_8d0b85326c95_33 e
example : tests check_8d0b85326c95_33 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第八条（节选）　生态环境主管部门对本行政区域的扬尘污染防治工作实施统一监督管理，
制度运行与推行核对
-/
def check_0470e0d492b7_8 : Rule :=
  ⟨"生态环境主管部门对本行政区域的扬尘污染防治工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_0470e0d492b7_8 (e : Evidence) :
    review check_0470e0d492b7_8 e = .matched ↔ confirmed check_0470e0d492b7_8 e :=
  matched_iff check_0470e0d492b7_8 e
example : tests check_0470e0d492b7_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
