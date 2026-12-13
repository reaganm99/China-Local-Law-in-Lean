import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第十条（节选）　单位和个人可以按程序提出某项非物质文化遗产列入代表性项目名录的建议。
并列主体的可选行为
-/
def check_c2540e3171f2_10 : Rule :=
  ⟨"单位和个人", [.unit, .individual], .option, "按程序提出某项非物质文化遗产列入代表性项目名录的建议"⟩
theorem rule_c2540e3171f2_10 (e : Evidence) :
    assess check_c2540e3171f2_10 e = judge check_c2540e3171f2_10.mode .yes ↔ e.applied check_c2540e3171f2_10.context = .yes ∧
      (∃ c ∈ check_c2540e3171f2_10.categories, e.identity c = .yes) ∧ e.observed check_c2540e3171f2_10.action = .yes :=
  observed_iff check_c2540e3171f2_10 e
example : tests check_c2540e3171f2_10 =
    [.chosen, .chosen, .chosen, .otherCase, .unknown, .otherCase, .unknown, .notChosen, .unknown] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第十二条（节选）　任何单位和个人不得冒用保护责任单位的名义开展活动。
并列主体的禁止行为
-/
def check_c2540e3171f2_12 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "冒用保护责任单位的名义开展活动"⟩
theorem rule_c2540e3171f2_12 (e : Evidence) :
    assess check_c2540e3171f2_12 e = judge check_c2540e3171f2_12.mode .yes ↔ e.applied check_c2540e3171f2_12.context = .yes ∧
      (∃ c ∈ check_c2540e3171f2_12.categories, e.identity c = .yes) ∧ e.observed check_c2540e3171f2_12.action = .yes :=
  observed_iff check_c2540e3171f2_12 e
example : tests check_c2540e3171f2_12 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第十八条（节选）　任何单位和个人不得冒用代表性传承人的名义开展活动。
并列主体的禁止行为
-/
def check_c2540e3171f2_18 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "冒用代表性传承人的名义开展活动"⟩
theorem rule_c2540e3171f2_18 (e : Evidence) :
    assess check_c2540e3171f2_18 e = judge check_c2540e3171f2_18.mode .yes ↔ e.applied check_c2540e3171f2_18.context = .yes ∧
      (∃ c ∈ check_c2540e3171f2_18.categories, e.identity c = .yes) ∧ e.observed check_c2540e3171f2_18.action = .yes :=
  observed_iff check_c2540e3171f2_18 e
example : tests check_c2540e3171f2_18 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
