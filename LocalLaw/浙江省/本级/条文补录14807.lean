import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第二十三条（节选）　国土空间专项规划实行清单管理。
制度运行与推行核对
-/
def check_60cad60d0f0b_23 : Rule :=
  ⟨"国土空间专项规划", .stated, "", .operate, none, "清单管理"⟩
theorem rule_60cad60d0f0b_23 (e : Evidence) :
    review check_60cad60d0f0b_23 e = .matched ↔ confirmed check_60cad60d0f0b_23 e :=
  matched_iff check_60cad60d0f0b_23 e
example : tests check_60cad60d0f0b_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第七条（节选）　本省对家政服务机构及其指派或者居间介绍的家政服务人员实行机构码和人员码管理制度。
制度运行与推行核对
-/
def check_78ffd45f68da_7 : Rule :=
  ⟨"本省对家政服务机构及其指派或者居间介绍的家政服务人员", .stated, "", .operate, none, "机构码和人员码管理制度"⟩
theorem rule_78ffd45f68da_7 (e : Evidence) :
    review check_78ffd45f68da_7 e = .matched ↔ confirmed check_78ffd45f68da_7 e :=
  matched_iff check_78ffd45f68da_7 e
example : tests check_78ffd45f68da_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
