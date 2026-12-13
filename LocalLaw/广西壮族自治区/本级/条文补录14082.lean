import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第三十五条（节选）　对夫妻共同财产和妇女享有份额的家庭共有财产，未经女方本人同意，其他共有人不得处分。
明示同意或批准门槛核对
-/
def check_33663d30cb0a_35 : Rule :=
  ⟨"对夫妻共同财产和妇女享有份额的家庭共有财产，未经女方本人同意，其他共有人不得", "女方本人", (some .consent), false, "处分"⟩
theorem rule_33663d30cb0a_35 (e : Evidence) :
    review check_33663d30cb0a_35 e = .triggered ↔ triggered check_33663d30cb0a_35 e :=
  triggered_iff check_33663d30cb0a_35 e
example : tests check_33663d30cb0a_35 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第四十五条（节选）　在巴马盘阳河流域生态环境保护范围内，未经批准不得占地建房；
明示同意或批准门槛核对
-/
def check_43f787d9297f_45 : Rule :=
  ⟨"在巴马盘阳河流域生态环境保护范围内，未经批准不得", "", (some .approval), false, "占地建房"⟩
theorem rule_43f787d9297f_45 (e : Evidence) :
    review check_43f787d9297f_45 e = .triggered ↔ triggered check_43f787d9297f_45 e :=
  triggered_iff check_43f787d9297f_45 e
example : tests check_43f787d9297f_45 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
