import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第十四条（节选）　任何组织和个人不得冒用代表性项目保护单位的名义开展活动。
并列主体的禁止行为
-/
def check_dd80a416f643_14 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .ban, "冒用代表性项目保护单位的名义开展活动"⟩
theorem rule_dd80a416f643_14 (e : Evidence) :
    assess check_dd80a416f643_14 e = judge check_dd80a416f643_14.mode .yes ↔ e.applied check_dd80a416f643_14.context = .yes ∧
      (∃ c ∈ check_dd80a416f643_14.categories, e.identity c = .yes) ∧ e.observed check_dd80a416f643_14.action = .yes :=
  observed_iff check_dd80a416f643_14 e
example : tests check_dd80a416f643_14 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第十五条（节选）　任何组织和个人不得冒用代表性传承人的名义开展活动。
并列主体的禁止行为
-/
def check_dd80a416f643_15 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .ban, "冒用代表性传承人的名义开展活动"⟩
theorem rule_dd80a416f643_15 (e : Evidence) :
    assess check_dd80a416f643_15 e = judge check_dd80a416f643_15.mode .yes ↔ e.applied check_dd80a416f643_15.context = .yes ∧
      (∃ c ∈ check_dd80a416f643_15.categories, e.identity c = .yes) ∧ e.observed check_dd80a416f643_15.action = .yes :=
  observed_iff check_dd80a416f643_15 e
example : tests check_dd80a416f643_15 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
