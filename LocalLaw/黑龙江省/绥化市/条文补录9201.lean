import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第四十条（节选）　本条例所称二次供水，是指单位或者个人使用储存、加压等设施，将城市公共供水或者自建设施供水经储存、加压后再供用户的形式。
术语与末尾属类同一对象核对
-/
def check_d8e0969f6ada_40 : Rule :=
  ⟨"二次供水", "单位或者个人使用储存、加压等设施，将城市公共供水或者自建设施供水经储存、加压后再供用户", "形式", none⟩
theorem rule_d8e0969f6ada_40 (e : Evidence) :
    positive (review check_d8e0969f6ada_40 e) ↔ confirmed check_d8e0969f6ada_40 e :=
  positive_iff check_d8e0969f6ada_40 e
example : tests check_d8e0969f6ada_40 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第四十三条（节选）　（四）道路路内停车位是指在城市道路路内用交通标志、标线设置的供机动车停放的区域。
分项释义同一对象核对
-/
def check_ccd3b0747a7a_43 : Rule :=
  ⟨"道路路内停车位", "在城市道路路内用交通标志、标线设置的供机动车停放", "区域", none⟩
theorem rule_ccd3b0747a7a_43 (e : Evidence) :
    positive (review check_ccd3b0747a7a_43 e) ↔ confirmed check_ccd3b0747a7a_43 e :=
  positive_iff check_ccd3b0747a7a_43 e
example : tests check_ccd3b0747a7a_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
