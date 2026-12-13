import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第二十五条（节选）　任何单位和个人不得冒用非物质文化遗产代表性项目的代表性传承人、保护责任单位的名义开展活动。
并列主体的禁止行为
-/
def check_5ec0b2def8e8_25 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "冒用非物质文化遗产代表性项目的代表性传承人、保护责任单位的名义开展活动"⟩
theorem rule_5ec0b2def8e8_25 (e : Evidence) :
    assess check_5ec0b2def8e8_25 e = judge check_5ec0b2def8e8_25.mode .yes ↔ e.applied check_5ec0b2def8e8_25.context = .yes ∧
      (∃ c ∈ check_5ec0b2def8e8_25.categories, e.identity c = .yes) ∧ e.observed check_5ec0b2def8e8_25.action = .yes :=
  observed_iff check_5ec0b2def8e8_25 e
example : tests check_5ec0b2def8e8_25 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第二十一条（节选）　从事经营活动的单位和个人，应当按照相关规定对污水、污泥和垃圾进行处理。
并列主体的行为义务
-/
def check_1d9ccb0f1607_21 : Rule :=
  ⟨"从事经营活动的单位和个人，", [.unit, .individual], .duty, "按照相关规定对污水、污泥和垃圾进行处理"⟩
theorem rule_1d9ccb0f1607_21 (e : Evidence) :
    assess check_1d9ccb0f1607_21 e = judge check_1d9ccb0f1607_21.mode .yes ↔ e.applied check_1d9ccb0f1607_21.context = .yes ∧
      (∃ c ∈ check_1d9ccb0f1607_21.categories, e.identity c = .yes) ∧ e.observed check_1d9ccb0f1607_21.action = .yes :=
  observed_iff check_1d9ccb0f1607_21 e
example : tests check_1d9ccb0f1607_21 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
