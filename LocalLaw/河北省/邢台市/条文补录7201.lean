import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第三条（节选）　本市养犬实行分区域管理，
制度运行与推行核对
-/
def check_b4d157941a6c_3 : Rule :=
  ⟨"本市养犬", .stated, "", .operate, none, "分区域管理"⟩
theorem rule_b4d157941a6c_3 (e : Evidence) :
    review check_b4d157941a6c_3 e = .matched ↔ confirmed check_b4d157941a6c_3 e :=
  matched_iff check_b4d157941a6c_3 e
example : tests check_b4d157941a6c_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第十三条（节选）　重点管理区养犬实行登记、年检制度，
制度运行与推行核对
-/
def check_b4d157941a6c_13 : Rule :=
  ⟨"重点管理区养犬", .stated, "", .operate, none, "登记、年检制度"⟩
theorem rule_b4d157941a6c_13 (e : Evidence) :
    review check_b4d157941a6c_13 e = .matched ↔ confirmed check_b4d157941a6c_13 e :=
  matched_iff check_b4d157941a6c_13 e
example : tests check_b4d157941a6c_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第八条（节选）　本市实行城市市容和环境卫生责任区制度。
制度运行与推行核对
-/
def check_b29cbe1416e3_8 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "城市市容和环境卫生责任区制度"⟩
theorem rule_b29cbe1416e3_8 (e : Evidence) :
    review check_b29cbe1416e3_8 e = .matched ↔ confirmed check_b29cbe1416e3_8 e :=
  matched_iff check_b29cbe1416e3_8 e
example : tests check_b29cbe1416e3_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第二十五条（节选）　城镇公共供水实行特许经营制度。
制度运行与推行核对
-/
def check_70730fdfe497_25 : Rule :=
  ⟨"城镇公共供水", .stated, "", .operate, none, "特许经营制度"⟩
theorem rule_70730fdfe497_25 (e : Evidence) :
    review check_70730fdfe497_25 e = .matched ↔ confirmed check_70730fdfe497_25 e :=
  matched_iff check_70730fdfe497_25 e
example : tests check_70730fdfe497_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
