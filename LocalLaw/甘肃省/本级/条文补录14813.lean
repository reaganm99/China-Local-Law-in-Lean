import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第三十九条（节选）　电动自行车、残疾人机动轮椅车实行登记制度。
制度运行与推行核对
-/
def check_00d78b626194_39 : Rule :=
  ⟨"电动自行车、残疾人机动轮椅车", .stated, "", .operate, none, "登记制度"⟩
theorem rule_00d78b626194_39 (e : Evidence) :
    review check_00d78b626194_39 e = .matched ↔ confirmed check_00d78b626194_39 e :=
  matched_iff check_00d78b626194_39 e
example : tests check_00d78b626194_39 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
