import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第二十二条（节选）　城市绿化管理实行绿化责任人制度。
制度运行与推行核对
-/
def check_4ab6886f219c_22 : Rule :=
  ⟨"城市绿化管理", .stated, "", .operate, none, "绿化责任人制度"⟩
theorem rule_4ab6886f219c_22 (e : Evidence) :
    review check_4ab6886f219c_22 e = .matched ↔ confirmed check_4ab6886f219c_22 e :=
  matched_iff check_4ab6886f219c_22 e
example : tests check_4ab6886f219c_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第九条（节选）　电动车依法实行登记管理制度。
制度运行与推行核对
-/
def check_c4522fdc9e03_9 : Rule :=
  ⟨"电动车", .stated, "依法", .operate, none, "登记管理制度"⟩
theorem rule_c4522fdc9e03_9 (e : Evidence) :
    review check_c4522fdc9e03_9 e = .matched ↔ confirmed check_c4522fdc9e03_9 e :=
  matched_iff check_c4522fdc9e03_9 e
example : tests check_c4522fdc9e03_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
