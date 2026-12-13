import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第八条（节选）　市革命旧址保护委员会建立督察制度，
制度建设动作核对
-/
def check_424ec1f04578_8 : Rule :=
  ⟨"市革命旧址保护委员会", .stated, "", .establish, none, "督察制度"⟩
theorem rule_424ec1f04578_8 (e : Evidence) :
    review check_424ec1f04578_8 e = .matched ↔ confirmed check_424ec1f04578_8 e :=
  matched_iff check_424ec1f04578_8 e
example : tests check_424ec1f04578_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第十二条（节选）　本市行政区域内的革命旧址实行名录管理。
制度运行与推行核对
-/
def check_424ec1f04578_12 : Rule :=
  ⟨"本市行政区域内的革命旧址", .stated, "", .operate, none, "名录管理"⟩
theorem rule_424ec1f04578_12 (e : Evidence) :
    review check_424ec1f04578_12 e = .matched ↔ confirmed check_424ec1f04578_12 e :=
  matched_iff check_424ec1f04578_12 e
example : tests check_424ec1f04578_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
