import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第八条（节选）　对价格违法行为，任何单位和个人都有权向价格监督检查机构举报或投诉。
并列主体的权利行使
-/
def check_36cc2c82e290_8 : Rule :=
  ⟨"对价格违法行为，任何单位和个人都", [.unit, .individual], .right, "向价格监督检查机构举报或投诉"⟩
theorem rule_36cc2c82e290_8 (e : Evidence) :
    assess check_36cc2c82e290_8 e = judge check_36cc2c82e290_8.mode .yes ↔ e.applied check_36cc2c82e290_8.context = .yes ∧
      (∃ c ∈ check_36cc2c82e290_8.categories, e.identity c = .yes) ∧ e.observed check_36cc2c82e290_8.action = .yes :=
  observed_iff check_36cc2c82e290_8 e
example : tests check_36cc2c82e290_8 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第七条（节选）　任何单位和个人对违反本办法的行为，都有权劝阻、制止、检举和揭发。
并列主体的权利行使
-/
def check_64bafba1d763_7 : Rule :=
  ⟨"任何单位和个人对违反本办法的行为，都", [.unit, .individual], .right, "劝阻、制止、检举和揭发"⟩
theorem rule_64bafba1d763_7 (e : Evidence) :
    assess check_64bafba1d763_7 e = judge check_64bafba1d763_7.mode .yes ↔ e.applied check_64bafba1d763_7.context = .yes ∧
      (∃ c ∈ check_64bafba1d763_7.categories, e.identity c = .yes) ∧ e.observed check_64bafba1d763_7.action = .yes :=
  observed_iff check_64bafba1d763_7 e
example : tests check_64bafba1d763_7 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第二十二条（节选）　任何单位和个人有权制止或者向爱国卫生运动委员会举报违反本条例的行为。
并列主体的权利行使
-/
def check_7c426a115fcb_22 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "制止或者向爱国卫生运动委员会举报违反本条例的行为"⟩
theorem rule_7c426a115fcb_22 (e : Evidence) :
    assess check_7c426a115fcb_22 e = judge check_7c426a115fcb_22.mode .yes ↔ e.applied check_7c426a115fcb_22.context = .yes ∧
      (∃ c ∈ check_7c426a115fcb_22.categories, e.identity c = .yes) ∧ e.observed check_7c426a115fcb_22.action = .yes :=
  observed_iff check_7c426a115fcb_22 e
example : tests check_7c426a115fcb_22 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
