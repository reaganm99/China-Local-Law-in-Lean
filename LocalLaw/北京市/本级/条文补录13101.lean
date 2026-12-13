import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第十二条（节选）　公民、法人或者其他组织对违反预算法等有关法律法规以及本办法的行为，有权向常务委员会或者其他有关国家机关进行检举、控告。
并列主体的权利行使
-/
def check_c1a93b6a9d2c_12 : Rule :=
  ⟨"公民、法人或者其他组织对违反预算法等有关法律法规以及本办法的行为，", [.citizen, .legalPerson, .otherOrganization], .right, "向常务委员会或者其他有关国家机关进行检举、控告"⟩
theorem rule_c1a93b6a9d2c_12 (e : Evidence) :
    assess check_c1a93b6a9d2c_12 e = judge check_c1a93b6a9d2c_12.mode .yes ↔ e.applied check_c1a93b6a9d2c_12.context = .yes ∧
      (∃ c ∈ check_c1a93b6a9d2c_12.categories, e.identity c = .yes) ∧ e.observed check_c1a93b6a9d2c_12.action = .yes :=
  observed_iff check_c1a93b6a9d2c_12 e
example : tests check_c1a93b6a9d2c_12 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第三十二条（节选）　任何单位或者个人不得违反法律、法规以及本条例的规定收回或者限制特许经营者的特许经营权。
并列主体的禁止行为
-/
def check_fa34ceb6e8d4_32 : Rule :=
  ⟨"任何单位或者个人", [.unit, .individual], .ban, "违反法律、法规以及本条例的规定收回或者限制特许经营者的特许经营权"⟩
theorem rule_fa34ceb6e8d4_32 (e : Evidence) :
    assess check_fa34ceb6e8d4_32 e = judge check_fa34ceb6e8d4_32.mode .yes ↔ e.applied check_fa34ceb6e8d4_32.context = .yes ∧
      (∃ c ∈ check_fa34ceb6e8d4_32.categories, e.identity c = .yes) ∧ e.observed check_fa34ceb6e8d4_32.action = .yes :=
  observed_iff check_fa34ceb6e8d4_32 e
example : tests check_fa34ceb6e8d4_32 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
