import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第四十一条（节选）　（三）城市二次供水，是指单位或者个人使用储存、加压等设施，将城市公共供水或者自建设施供水经储存、加压后再供用户的形式。
分项释义同一对象核对
-/
def check_fa176c358cbc_41 : Rule :=
  ⟨"城市二次供水", "单位或者个人使用储存、加压等设施，将城市公共供水或者自建设施供水经储存、加压后再供用户", "形式", none⟩
theorem rule_fa176c358cbc_41 (e : Evidence) :
    positive (review check_fa176c358cbc_41 e) ↔ confirmed check_fa176c358cbc_41 e :=
  positive_iff check_fa176c358cbc_41 e
example : tests check_fa176c358cbc_41 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第二十二条（节选）　本条例所称的职业教育校企合作，是指职业院校与相关企业、行业组织在人才培养与职工培训、科技创新与技术服务、资源共享与共同发展等方面开展的合作。
术语与末尾属类同一对象核对
-/
def check_68c7473b2872_22 : Rule :=
  ⟨"职业教育校企合作", "职业院校与相关企业、行业组织在人才培养与职工培训、科技创新与技术服务、资源共享与共同发展等方面开展", "合作", none⟩
theorem rule_68c7473b2872_22 (e : Evidence) :
    positive (review check_68c7473b2872_22 e) ↔ confirmed check_68c7473b2872_22 e :=
  positive_iff check_68c7473b2872_22 e
example : tests check_68c7473b2872_22 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
