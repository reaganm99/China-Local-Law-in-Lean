import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第九条（节选）　编制绿地系统规划草案应当予以公示，并采取论证会、听证会或者其他方式征求专家和社会公众的意见。
同案两步履行核对
-/
def check_841d63c6c2e1_9 : Rule :=
  ⟨"编制绿地系统规划草案应当", "予以公示", "并", "采取论证会、听证会或者其他方式征求专家和社会公众的意见", .must⟩
theorem rule_841d63c6c2e1_9 (e : Evidence) :
    review check_841d63c6c2e1_9 e = .met ↔ complete check_841d63c6c2e1_9 e :=
  met_iff check_841d63c6c2e1_9 e
example : tests check_841d63c6c2e1_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第三十二条（节选）　参加森林火灾扑救的单位和个人，应当服从森林防火指挥机构的统一指挥，做好森林火灾扑救的有关工作。
并列行动分别核对
-/
def check_0fb1064fbee3_32 : Rule :=
  ⟨"参加森林火灾扑救的单位和个人，应当", "服从森林防火指挥机构的统一指挥", "", "做好森林火灾扑救的有关工作", .must⟩
theorem rule_0fb1064fbee3_32 (e : Evidence) :
    review check_0fb1064fbee3_32 e = .met ↔ complete check_0fb1064fbee3_32 e :=
  met_iff check_0fb1064fbee3_32 e
example : tests check_0fb1064fbee3_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
