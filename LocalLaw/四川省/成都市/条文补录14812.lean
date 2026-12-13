import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第六条（节选）　公园实行分级、分类管理。
制度运行与推行核对
-/
def check_150ddaea0c1c_6 : Rule :=
  ⟨"公园", .stated, "", .operate, none, "分级、分类管理"⟩
theorem rule_150ddaea0c1c_6 (e : Evidence) :
    review check_150ddaea0c1c_6 e = .matched ↔ confirmed check_150ddaea0c1c_6 e :=
  matched_iff check_150ddaea0c1c_6 e
example : tests check_150ddaea0c1c_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第四十一条（节选）　本市对建筑垃圾运输企业实行记分管理。
制度运行与推行核对
-/
def check_56daf865b7ca_41 : Rule :=
  ⟨"本市对建筑垃圾运输企业", .stated, "", .operate, none, "记分管理"⟩
theorem rule_56daf865b7ca_41 (e : Evidence) :
    review check_56daf865b7ca_41 e = .matched ↔ confirmed check_56daf865b7ca_41 e :=
  matched_iff check_56daf865b7ca_41 e
example : tests check_56daf865b7ca_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
