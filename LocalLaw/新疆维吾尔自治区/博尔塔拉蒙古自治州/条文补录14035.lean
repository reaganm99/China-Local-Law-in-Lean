import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第十六条（节选）　依法取得草原承包经营权或者使用权的组织和个人，应当严格遵守赛里木湖景区功能区划规定，严格按照载畜量标准使用草原。
并列主体的行为义务
-/
def check_3f5eb158991d_16 : Rule :=
  ⟨"依法取得草原承包经营权或者使用权的组织和个人，", [.organization, .individual], .duty, "严格遵守赛里木湖景区功能区划规定，严格按照载畜量标准使用草原"⟩
theorem rule_3f5eb158991d_16 (e : Evidence) :
    assess check_3f5eb158991d_16 e = judge check_3f5eb158991d_16.mode .yes ↔ e.applied check_3f5eb158991d_16.context = .yes ∧
      (∃ c ∈ check_3f5eb158991d_16.categories, e.identity c = .yes) ∧ e.observed check_3f5eb158991d_16.action = .yes :=
  observed_iff check_3f5eb158991d_16 e
example : tests check_3f5eb158991d_16 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
