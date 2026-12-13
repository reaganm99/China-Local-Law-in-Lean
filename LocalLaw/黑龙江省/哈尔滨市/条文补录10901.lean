import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第四条（节选）　文化旅游部门按照职责负责东北抗联文化保护传承的具体工作。
授权范围和办理记录
-/
def check_99afa30fb275_4 : Rule :=
  ⟨"文化旅游部门", .authorization, "按照职责", "负责东北抗联文化保护传承的具体工作"⟩
theorem rule_99afa30fb275_4 (e : Evidence) :
    review check_99afa30fb275_4 e = .recorded ↔ e.scope check_99afa30fb275_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_99afa30fb275_4 e = .yes ∧ e.record check_99afa30fb275_4.action = .yes ∧
      e.follows check_99afa30fb275_4.basis check_99afa30fb275_4.action = .yes :=
  recorded_iff check_99afa30fb275_4 e
example : tests check_99afa30fb275_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第三十一条（节选）　步行街区内不可移动文物、历史建筑的保护，按照《中华人民共和国文物保护法》《黑龙江省文物管理条例》《黑龙江省历史文化建筑保护条例》《哈尔滨市历史文化名城保护条例》等有关法律、法规规定执行。
明示办理依据和办理记录
-/
def check_e068ee31c40a_31 : Rule :=
  ⟨"步行街区内不可移动文物、历史建筑的保护，", .standard, "按照《中华人民共和国文物保护法》《黑龙江省文物管理条例》《黑龙江省历史文化建筑保护条例》《哈尔滨市历史文化名城保护条例》等有关法律、法规规定", "执行"⟩
theorem rule_e068ee31c40a_31 (e : Evidence) :
    review check_e068ee31c40a_31 e = .recorded ↔ e.scope check_e068ee31c40a_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e068ee31c40a_31 e = .yes ∧ e.record check_e068ee31c40a_31.action = .yes ∧
      e.follows check_e068ee31c40a_31.basis check_e068ee31c40a_31.action = .yes :=
  recorded_iff check_e068ee31c40a_31 e
example : tests check_e068ee31c40a_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第七十条（节选）　对地方性法规、规章及规范性文件，制定机关根据维护法制统一的原则和改革发展的需要及时进行清理。
所据情况和办理记录
-/
def check_bfd4409ecff7_70 : Rule :=
  ⟨"对地方性法规、规章及规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "及时进行清理"⟩
theorem rule_bfd4409ecff7_70 (e : Evidence) :
    review check_bfd4409ecff7_70 e = .recorded ↔ e.scope check_bfd4409ecff7_70.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bfd4409ecff7_70 e = .yes ∧ e.record check_bfd4409ecff7_70.action = .yes ∧
      e.follows check_bfd4409ecff7_70.basis check_bfd4409ecff7_70.action = .yes :=
  recorded_iff check_bfd4409ecff7_70 e
example : tests check_bfd4409ecff7_70 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第十条（节选）　旧址的保护范围和建设控制地带，按照依法批准公布的范围执行。
明示办理依据和办理记录
-/
def check_5b477d01b66e_10 : Rule :=
  ⟨"旧址的保护范围和建设控制地带，", .standard, "按照依法批准公布的范围", "执行"⟩
theorem rule_5b477d01b66e_10 (e : Evidence) :
    review check_5b477d01b66e_10 e = .recorded ↔ e.scope check_5b477d01b66e_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5b477d01b66e_10 e = .yes ∧ e.record check_5b477d01b66e_10.action = .yes ∧
      e.follows check_5b477d01b66e_10.basis check_5b477d01b66e_10.action = .yes :=
  recorded_iff check_5b477d01b66e_10 e
example : tests check_5b477d01b66e_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第三条（节选）　区、县（市）人社部门按照职责分工负责辖区内的劳动保障监察工作。
授权范围和办理记录
-/
def check_0827004afcca_3 : Rule :=
  ⟨"区、县（市）人社部门", .authorization, "按照职责分工", "负责辖区内的劳动保障监察工作"⟩
theorem rule_0827004afcca_3 (e : Evidence) :
    review check_0827004afcca_3 e = .recorded ↔ e.scope check_0827004afcca_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0827004afcca_3 e = .yes ∧ e.record check_0827004afcca_3.action = .yes ∧
      e.follows check_0827004afcca_3.basis check_0827004afcca_3.action = .yes :=
  recorded_iff check_0827004afcca_3 e
example : tests check_0827004afcca_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第五条（节选）　住房和城乡建设、城市管理等行政主管部门，按照各自职责权限，负责做好历史文化名城保护、管理和利用的相关工作。
授权范围和办理记录
-/
def check_826390397154_5 : Rule :=
  ⟨"住房和城乡建设、城市管理等行政主管部门，", .authorization, "按照各自职责权限", "负责做好历史文化名城保护、管理和利用的相关工作"⟩
theorem rule_826390397154_5 (e : Evidence) :
    review check_826390397154_5 e = .recorded ↔ e.scope check_826390397154_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_826390397154_5 e = .yes ∧ e.record check_826390397154_5.action = .yes ∧
      e.follows check_826390397154_5.basis check_826390397154_5.action = .yes :=
  recorded_iff check_826390397154_5 e
example : tests check_826390397154_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第二十六条（节选）　城市照明以道路照明为主，景观照明和业态照明为辅，按照经济实用、节约能源、保护环境和美观和谐的原则设置照明设施。
明示办理依据和办理记录
-/
def check_3dc8d3147aba_26 : Rule :=
  ⟨"城市照明以道路照明为主，景观照明和业态照明为辅，", .standard, "按照经济实用、节约能源、保护环境和美观和谐的原则", "设置照明设施"⟩
theorem rule_3dc8d3147aba_26 (e : Evidence) :
    review check_3dc8d3147aba_26 e = .recorded ↔ e.scope check_3dc8d3147aba_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3dc8d3147aba_26 e = .yes ∧ e.record check_3dc8d3147aba_26.action = .yes ∧
      e.follows check_3dc8d3147aba_26.basis check_3dc8d3147aba_26.action = .yes :=
  recorded_iff check_3dc8d3147aba_26 e
example : tests check_3dc8d3147aba_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《哈尔滨市寒冷季节室外劳动保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c210072971559
原文节选
第二条（节选）　国家机关、事业单位、社会团体安排与其建立劳动合同关系的劳动者从事寒冷季节室外劳动的，依照本规定执行。
明示办理依据和办理记录
-/
def check_9922a33d71d1_2 : Rule :=
  ⟨"国家机关、事业单位、社会团体安排与其建立劳动合同关系的劳动者从事寒冷季节室外劳动的，", .standard, "依照本规定", "执行"⟩
theorem rule_9922a33d71d1_2 (e : Evidence) :
    review check_9922a33d71d1_2 e = .recorded ↔ e.scope check_9922a33d71d1_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9922a33d71d1_2 e = .yes ∧ e.record check_9922a33d71d1_2.action = .yes ∧
      e.follows check_9922a33d71d1_2.basis check_9922a33d71d1_2.action = .yes :=
  recorded_iff check_9922a33d71d1_2 e
example : tests check_9922a33d71d1_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第十二条（节选）　遗址保护区划的具体范围，按照遗址保护规划确定的范围执行。
明示办理依据和办理记录
-/
def check_0413cc6581f6_12 : Rule :=
  ⟨"遗址保护区划的具体范围，", .standard, "按照遗址保护规划确定的范围", "执行"⟩
theorem rule_0413cc6581f6_12 (e : Evidence) :
    review check_0413cc6581f6_12 e = .recorded ↔ e.scope check_0413cc6581f6_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0413cc6581f6_12 e = .yes ∧ e.record check_0413cc6581f6_12.action = .yes ∧
      e.follows check_0413cc6581f6_12.basis check_0413cc6581f6_12.action = .yes :=
  recorded_iff check_0413cc6581f6_12 e
example : tests check_0413cc6581f6_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
