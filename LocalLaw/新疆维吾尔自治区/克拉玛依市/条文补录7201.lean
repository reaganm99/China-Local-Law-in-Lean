import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第七条（节选）　公园广场实行名录管理制度。
制度运行与推行核对
-/
def check_1ef173631a3d_7 : Rule :=
  ⟨"公园广场", .stated, "", .operate, none, "名录管理制度"⟩
theorem rule_1ef173631a3d_7 (e : Evidence) :
    review check_1ef173631a3d_7 e = .matched ↔ confirmed check_1ef173631a3d_7 e :=
  matched_iff check_1ef173631a3d_7 e
example : tests check_1ef173631a3d_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第二十一条（节选）　本市实行守信激励和失信惩戒制度，
制度运行与推行核对
-/
def check_7d8aeb5944ad_21 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "守信激励和失信惩戒制度"⟩
theorem rule_7d8aeb5944ad_21 (e : Evidence) :
    review check_7d8aeb5944ad_21 e = .matched ↔ confirmed check_7d8aeb5944ad_21 e :=
  matched_iff check_7d8aeb5944ad_21 e
example : tests check_7d8aeb5944ad_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
