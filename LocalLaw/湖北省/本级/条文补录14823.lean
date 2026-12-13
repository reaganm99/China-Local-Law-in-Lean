import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第三十八条（节选）　任何单位和个人有权对假冒专利、重复侵权等违法行为向专利管理部门和有关部门举报。
并列主体的权利行使
-/
def check_5516b293877e_38 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对假冒专利、重复侵权等违法行为向专利管理部门和有关部门举报"⟩
theorem rule_5516b293877e_38 (e : Evidence) :
    assess check_5516b293877e_38 e = judge check_5516b293877e_38.mode .yes ↔ e.applied check_5516b293877e_38.context = .yes ∧
      (∃ c ∈ check_5516b293877e_38.categories, e.identity c = .yes) ∧ e.observed check_5516b293877e_38.action = .yes :=
  observed_iff check_5516b293877e_38 e
example : tests check_5516b293877e_38 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第五十一条（节选）　任何单位和个人有权对土壤环境保护的决策活动提出意见和建议。
并列主体的权利行使
-/
def check_b306c911ce54_51 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对土壤环境保护的决策活动提出意见和建议"⟩
theorem rule_b306c911ce54_51 (e : Evidence) :
    assess check_b306c911ce54_51 e = judge check_b306c911ce54_51.mode .yes ↔ e.applied check_b306c911ce54_51.context = .yes ∧
      (∃ c ∈ check_b306c911ce54_51.categories, e.identity c = .yes) ∧ e.observed check_b306c911ce54_51.action = .yes :=
  observed_iff check_b306c911ce54_51 e
example : tests check_b306c911ce54_51 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第七十八条（节选）　单位和个人可以对大气污染防治工作提出意见和建议。
并列主体的可选行为
-/
def check_5be3f7717b57_78 : Rule :=
  ⟨"单位和个人", [.unit, .individual], .option, "对大气污染防治工作提出意见和建议"⟩
theorem rule_5be3f7717b57_78 (e : Evidence) :
    assess check_5be3f7717b57_78 e = judge check_5be3f7717b57_78.mode .yes ↔ e.applied check_5be3f7717b57_78.context = .yes ∧
      (∃ c ∈ check_5be3f7717b57_78.categories, e.identity c = .yes) ∧ e.observed check_5be3f7717b57_78.action = .yes :=
  observed_iff check_5be3f7717b57_78 e
example : tests check_5be3f7717b57_78 =
    [.chosen, .chosen, .chosen, .otherCase, .unknown, .otherCase, .unknown, .notChosen, .unknown] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第六十七条（节选）　单位和个人可以对水环境保护的决策活动提出意见和建议。
并列主体的可选行为
-/
def check_11584eabb1f8_67 : Rule :=
  ⟨"单位和个人", [.unit, .individual], .option, "对水环境保护的决策活动提出意见和建议"⟩
theorem rule_11584eabb1f8_67 (e : Evidence) :
    assess check_11584eabb1f8_67 e = judge check_11584eabb1f8_67.mode .yes ↔ e.applied check_11584eabb1f8_67.context = .yes ∧
      (∃ c ∈ check_11584eabb1f8_67.categories, e.identity c = .yes) ∧ e.observed check_11584eabb1f8_67.action = .yes :=
  observed_iff check_11584eabb1f8_67 e
example : tests check_11584eabb1f8_67 =
    [.chosen, .chosen, .chosen, .otherCase, .unknown, .otherCase, .unknown, .notChosen, .unknown] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第六十八条（节选）　任何单位和个人有权对食品安全管理决策活动提出意见和建议。
并列主体的权利行使
-/
def check_73230c315ebb_68 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对食品安全管理决策活动提出意见和建议"⟩
theorem rule_73230c315ebb_68 (e : Evidence) :
    assess check_73230c315ebb_68 e = judge check_73230c315ebb_68.mode .yes ↔ e.applied check_73230c315ebb_68.context = .yes ∧
      (∃ c ∈ check_73230c315ebb_68.categories, e.identity c = .yes) ∧ e.observed check_73230c315ebb_68.action = .yes :=
  observed_iff check_73230c315ebb_68 e
example : tests check_73230c315ebb_68 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
