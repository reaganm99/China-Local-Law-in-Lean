import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第六条（节选）　公共体育场所发展规划，由县级以上体育行政部门会同有关部门共同编制。
明列事项的承办核对
-/
def check_c19d20ccd193_6 : Rule :=
  ⟨"公共体育场所发展规划", .matter, "县级以上体育行政部门会同有关部门共同编制"⟩
theorem rule_c19d20ccd193_6 (e : Evidence) :
    review check_c19d20ccd193_6 e = .recorded ↔ e.scope check_c19d20ccd193_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c19d20ccd193_6 e = .yes ∧ e.office check_c19d20ccd193_6.handling = .yes ∧
      e.action check_c19d20ccd193_6.handling = .yes :=
  recorded_iff check_c19d20ccd193_6 e
example : tests check_c19d20ccd193_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第二十五条（节选）　本条例应用中的问题，由黑龙江省对外贸易经济合作主管部门会同台湾事务主管部门负责解释。
明列事项的承办核对
-/
def check_8c060a090c18_25 : Rule :=
  ⟨"本条例应用中的问题", .matter, "黑龙江省对外贸易经济合作主管部门会同台湾事务主管部门负责解释"⟩
theorem rule_8c060a090c18_25 (e : Evidence) :
    review check_8c060a090c18_25 e = .recorded ↔ e.scope check_8c060a090c18_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8c060a090c18_25 e = .yes ∧ e.office check_8c060a090c18_25.handling = .yes ∧
      e.action check_8c060a090c18_25.handling = .yes :=
  recorded_iff check_8c060a090c18_25 e
example : tests check_8c060a090c18_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第二十三条（节选）　居民委员会的办公用房，由当地人民政府统筹解决。
明列事项的承办核对
-/
def check_caba268d0afc_23 : Rule :=
  ⟨"居民委员会的办公用房", .matter, "当地人民政府统筹解决"⟩
theorem rule_caba268d0afc_23 (e : Evidence) :
    review check_caba268d0afc_23 e = .recorded ↔ e.scope check_caba268d0afc_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_caba268d0afc_23 e = .yes ∧ e.office check_caba268d0afc_23.handling = .yes ∧
      e.action check_caba268d0afc_23.handling = .yes :=
  recorded_iff check_caba268d0afc_23 e
example : tests check_caba268d0afc_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第十一条（节选）　经认定具备教师资格的人员，由认定部门授予国家统一印制的教师资格证书。
明列事项的承办核对
-/
def check_34ed1c097421_11 : Rule :=
  ⟨"经认定具备教师资格的人员", .matter, "认定部门授予国家统一印制的教师资格证书"⟩
theorem rule_34ed1c097421_11 (e : Evidence) :
    review check_34ed1c097421_11 e = .recorded ↔ e.scope check_34ed1c097421_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_34ed1c097421_11 e = .yes ∧ e.office check_34ed1c097421_11.handling = .yes ∧
      e.action check_34ed1c097421_11.handling = .yes :=
  recorded_iff check_34ed1c097421_11 e
example : tests check_34ed1c097421_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第二十七条（节选）　两个或者两个以上国有资产投资主体投资的企业事业单位，由对主要投资主体有审计管辖权的审计机关进行审计监督。
明列事项的承办核对
-/
def check_b8b5bce993c6_27 : Rule :=
  ⟨"两个或者两个以上国有资产投资主体投资的企业事业单位", .matter, "对主要投资主体有审计管辖权的审计机关进行审计监督"⟩
theorem rule_b8b5bce993c6_27 (e : Evidence) :
    review check_b8b5bce993c6_27 e = .recorded ↔ e.scope check_b8b5bce993c6_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b8b5bce993c6_27 e = .yes ∧ e.office check_b8b5bce993c6_27.handling = .yes ∧
      e.action check_b8b5bce993c6_27.handling = .yes :=
  recorded_iff check_b8b5bce993c6_27 e
example : tests check_b8b5bce993c6_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
