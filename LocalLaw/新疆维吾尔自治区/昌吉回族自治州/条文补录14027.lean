import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第七条（节选）　任何单位和个人对损害、破坏城乡容貌和环境卫生治理的行为，有权进行劝导、制止、投诉或者举报。
并列主体的权利行使
-/
def check_9c2b5acbd204_7 : Rule :=
  ⟨"任何单位和个人对损害、破坏城乡容貌和环境卫生治理的行为，", [.unit, .individual], .right, "进行劝导、制止、投诉或者举报"⟩
theorem rule_9c2b5acbd204_7 (e : Evidence) :
    assess check_9c2b5acbd204_7 e = judge check_9c2b5acbd204_7.mode .yes ↔ e.applied check_9c2b5acbd204_7.context = .yes ∧
      (∃ c ∈ check_9c2b5acbd204_7.categories, e.identity c = .yes) ∧ e.observed check_9c2b5acbd204_7.action = .yes :=
  observed_iff check_9c2b5acbd204_7 e
example : tests check_9c2b5acbd204_7 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第三十三条（节选）　任何单位和个人不得擅自在建筑物、构筑物、围墙、树木、立杆上等张贴、喷涂、刻画各类信息。
并列主体的禁止行为
-/
def check_9c2b5acbd204_33 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自在建筑物、构筑物、围墙、树木、立杆上等张贴、喷涂、刻画各类信息"⟩
theorem rule_9c2b5acbd204_33 (e : Evidence) :
    assess check_9c2b5acbd204_33 e = judge check_9c2b5acbd204_33.mode .yes ↔ e.applied check_9c2b5acbd204_33.context = .yes ∧
      (∃ c ∈ check_9c2b5acbd204_33.categories, e.identity c = .yes) ∧ e.observed check_9c2b5acbd204_33.action = .yes :=
  observed_iff check_9c2b5acbd204_33 e
example : tests check_9c2b5acbd204_33 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
