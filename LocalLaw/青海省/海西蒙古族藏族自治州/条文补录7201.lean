import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第二十四条（节选）　本州实行饮用水水源保护区制度。
制度运行与推行核对
-/
def check_0c97cf09bbbb_24 : Rule :=
  ⟨"本州", .stated, "", .operate, none, "饮用水水源保护区制度"⟩
theorem rule_0c97cf09bbbb_24 (e : Evidence) :
    review check_0c97cf09bbbb_24 e = .matched ↔ confirmed check_0c97cf09bbbb_24 e :=
  matched_iff check_0c97cf09bbbb_24 e
example : tests check_0c97cf09bbbb_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第二十六条（节选）　用水实行超定额累进加价制度。
制度运行与推行核对
-/
def check_0c97cf09bbbb_26 : Rule :=
  ⟨"用水", .stated, "", .operate, none, "超定额累进加价制度"⟩
theorem rule_0c97cf09bbbb_26 (e : Evidence) :
    review check_0c97cf09bbbb_26 e = .matched ↔ confirmed check_0c97cf09bbbb_26 e :=
  matched_iff check_0c97cf09bbbb_26 e
example : tests check_0c97cf09bbbb_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
