import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第十六条（节选）　在自治州行政区域内的天然水域从事捕捞业的单位和个人应当向县级以上渔业行政主管部门申办捕捞许可证，缴纳渔业资源增殖保护费，并按照许可的作业类型、场所、时限、渔具数量和捕捞限额作业。
并列主体的行为义务
-/
def check_44a28eeead2a_16 : Rule :=
  ⟨"在自治州行政区域内的天然水域从事捕捞业的单位和个人", [.unit, .individual], .duty, "向县级以上渔业行政主管部门申办捕捞许可证，缴纳渔业资源增殖保护费，并按照许可的作业类型、场所、时限、渔具数量和捕捞限额作业"⟩
theorem rule_44a28eeead2a_16 (e : Evidence) :
    assess check_44a28eeead2a_16 e = judge check_44a28eeead2a_16.mode .yes ↔ e.applied check_44a28eeead2a_16.context = .yes ∧
      (∃ c ∈ check_44a28eeead2a_16.categories, e.identity c = .yes) ∧ e.observed check_44a28eeead2a_16.action = .yes :=
  observed_iff check_44a28eeead2a_16 e
example : tests check_44a28eeead2a_16 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第九条（节选）　依法取得的草原使用权和草场承包经营权受法律保护，任何单位和个人不得侵犯。
并列主体的禁止行为
-/
def check_29e59cab8284_9 : Rule :=
  ⟨"依法取得的草原使用权和草场承包经营权受法律保护，任何单位和个人", [.unit, .individual], .ban, "侵犯"⟩
theorem rule_29e59cab8284_9 (e : Evidence) :
    assess check_29e59cab8284_9 e = judge check_29e59cab8284_9.mode .yes ↔ e.applied check_29e59cab8284_9.context = .yes ∧
      (∃ c ∈ check_29e59cab8284_9.categories, e.identity c = .yes) ∧ e.observed check_29e59cab8284_9.action = .yes :=
  observed_iff check_29e59cab8284_9 e
example : tests check_29e59cab8284_9 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
