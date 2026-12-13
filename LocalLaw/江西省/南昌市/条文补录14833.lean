import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第二十三条（节选）　城市水土保持实行水行政主管部门与群众监督相结合的制度。
制度运行与推行核对
-/
def check_57e9a59c4355_23 : Rule :=
  ⟨"城市水土保持", .stated, "", .operate, none, "水行政主管部门与群众监督相结合的制度"⟩
theorem rule_57e9a59c4355_23 (e : Evidence) :
    review check_57e9a59c4355_23 e = .matched ↔ confirmed check_57e9a59c4355_23 e :=
  matched_iff check_57e9a59c4355_23 e
example : tests check_57e9a59c4355_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第三条（节选）　殡葬工作实行统一管理。
制度运行与推行核对
-/
def check_0929beb286f5_3 : Rule :=
  ⟨"殡葬工作", .stated, "", .operate, none, "统一管理"⟩
theorem rule_0929beb286f5_3 (e : Evidence) :
    review check_0929beb286f5_3 e = .matched ↔ confirmed check_0929beb286f5_3 e :=
  matched_iff check_0929beb286f5_3 e
example : tests check_0929beb286f5_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
