import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第四十条（节选）　任何组织和个人不得占用道路、桥梁、人行天桥、地下通道、住宅小区等公共场所交易犬只。
并列主体的禁止行为
-/
def check_3ff74e0b5e16_40 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .ban, "占用道路、桥梁、人行天桥、地下通道、住宅小区等公共场所交易犬只"⟩
theorem rule_3ff74e0b5e16_40 (e : Evidence) :
    assess check_3ff74e0b5e16_40 e = judge check_3ff74e0b5e16_40.mode .yes ↔ e.applied check_3ff74e0b5e16_40.context = .yes ∧
      (∃ c ∈ check_3ff74e0b5e16_40.categories, e.identity c = .yes) ∧ e.observed check_3ff74e0b5e16_40.action = .yes :=
  observed_iff check_3ff74e0b5e16_40 e
example : tests check_3ff74e0b5e16_40 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第十六条（节选）　任何单位和个人不得擅自移动、破坏古树名木的标牌和保护设施。
并列主体的禁止行为
-/
def check_c4951651c347_16 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自移动、破坏古树名木的标牌和保护设施"⟩
theorem rule_c4951651c347_16 (e : Evidence) :
    assess check_c4951651c347_16 e = judge check_c4951651c347_16.mode .yes ↔ e.applied check_c4951651c347_16.context = .yes ∧
      (∃ c ∈ check_c4951651c347_16.categories, e.identity c = .yes) ∧ e.observed check_c4951651c347_16.action = .yes :=
  observed_iff check_c4951651c347_16 e
example : tests check_c4951651c347_16 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第七条（节选）　任何单位或者个人对违反机动车停车设施规划建设和停放管理的行为，都有权劝阻、制止或者向有关部门举报。
并列主体的权利行使
-/
def check_2801b7164ddf_7 : Rule :=
  ⟨"任何单位或者个人对违反机动车停车设施规划建设和停放管理的行为，都", [.unit, .individual], .right, "劝阻、制止或者向有关部门举报"⟩
theorem rule_2801b7164ddf_7 (e : Evidence) :
    assess check_2801b7164ddf_7 e = judge check_2801b7164ddf_7.mode .yes ↔ e.applied check_2801b7164ddf_7.context = .yes ∧
      (∃ c ∈ check_2801b7164ddf_7.categories, e.identity c = .yes) ∧ e.observed check_2801b7164ddf_7.action = .yes :=
  observed_iff check_2801b7164ddf_7 e
example : tests check_2801b7164ddf_7 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第十二条（节选）　任何单位和个人不得擅自移动、损毁、涂改保护标识、标志牌。
并列主体的禁止行为
-/
def check_0ad06c494d1c_12 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自移动、损毁、涂改保护标识、标志牌"⟩
theorem rule_0ad06c494d1c_12 (e : Evidence) :
    assess check_0ad06c494d1c_12 e = judge check_0ad06c494d1c_12.mode .yes ↔ e.applied check_0ad06c494d1c_12.context = .yes ∧
      (∃ c ∈ check_0ad06c494d1c_12.categories, e.identity c = .yes) ∧ e.observed check_0ad06c494d1c_12.action = .yes :=
  observed_iff check_0ad06c494d1c_12 e
example : tests check_0ad06c494d1c_12 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
