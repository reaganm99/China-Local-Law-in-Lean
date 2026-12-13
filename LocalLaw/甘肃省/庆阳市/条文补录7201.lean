import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第二十七条（节选）　住宅小区的机动车停放实行统一管理，
制度运行与推行核对
-/
def check_75c11ec3df8f_27 : Rule :=
  ⟨"住宅小区的机动车停放", .stated, "", .operate, none, "统一管理"⟩
theorem rule_75c11ec3df8f_27 (e : Evidence) :
    review check_75c11ec3df8f_27 e = .matched ↔ confirmed check_75c11ec3df8f_27 e :=
  matched_iff check_75c11ec3df8f_27 e
example : tests check_75c11ec3df8f_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第四十五条（节选）　一个物业管理区域由一个物业服务人实施物业管理。
制度运行与推行核对
-/
def check_e39cb1f0f207_45 : Rule :=
  ⟨"一个物业管理区域由一个物业服务人", .stated, "", .implement, none, "物业管理"⟩
theorem rule_e39cb1f0f207_45 (e : Evidence) :
    review check_e39cb1f0f207_45 e = .matched ↔ confirmed check_e39cb1f0f207_45 e :=
  matched_iff check_e39cb1f0f207_45 e
example : tests check_e39cb1f0f207_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
