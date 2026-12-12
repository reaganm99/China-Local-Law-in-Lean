import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第二十九条（节选）　实行市场调节价的，由业主依法与物业服务企业协商确定。
依法办理主体核对
-/
def check_abd2098a1b60_29 : Rule := ⟨"实行市场调节价的，", "业主", .assigned, "与物业服务企业协商确定"⟩
theorem rule_abd2098a1b60_29 (e : Evidence) :
    review check_abd2098a1b60_29 e = .confirmed ↔ verified check_abd2098a1b60_29 e :=
  verified_iff check_abd2098a1b60_29 e
example : tests check_abd2098a1b60_29 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第十九条（节选）　文化和旅游主管部门及其他有关部门、非物质文化遗产相关行业组织应当依法为非物质文化遗产代表性项目保护单位、代表性传承人在知识产权保护方面提供指导、咨询等服务。
依法履行事项核对
-/
def check_32ac79206290_19 : Rule := ⟨"", "文化和旅游主管部门及其他有关部门、非物质文化遗产相关行业组织", .duty, "为非物质文化遗产代表性项目保护单位、代表性传承人在知识产权保护方面提供指导、咨询等服务"⟩
theorem rule_32ac79206290_19 (e : Evidence) :
    review check_32ac79206290_19 e = .confirmed ↔ verified check_32ac79206290_19 e :=
  verified_iff check_32ac79206290_19 e
example : tests check_32ac79206290_19 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
