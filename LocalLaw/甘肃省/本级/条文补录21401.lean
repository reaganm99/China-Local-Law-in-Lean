import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第二十五条（节选）　敦煌莫高窟保护管理机构对敦煌莫高窟文物和科学保护技术的研究成果，以及由其提供资料制作的出版物、音像制品等，享有法律、法规规定的知识产权。
特定人享有权益或待遇的条件
-/
def check_5c4892e7d977_25 : Rule :=
  ⟨"敦煌莫高窟保护管理机构对敦煌莫高窟文物和科学保护技术的研究成果，以及由其提供资料制作的出版物、音像制品等，", "本分句依上下文确定的适用主体", "", "法律、法规规定的知识产权", .right⟩
theorem rule_5c4892e7d977_25 (e : Evidence) :
    review check_5c4892e7d977_25 e = outcome check_5c4892e7d977_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c4892e7d977_25.context = .yes ∧ e.party check_5c4892e7d977_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c4892e7d977_25.action = .yes ∧ qualification check_5c4892e7d977_25 e = .yes :=
  review_iff check_5c4892e7d977_25 e
example : tests check_5c4892e7d977_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第二十二条（节选）　见义勇为人员依法享有医疗保障、误工补贴、生活补助、伤残抚恤等优待。
特定人享有权益或待遇的条件
-/
def check_17d1838a5481_22 : Rule :=
  ⟨"见义勇为人员依法", "本分句依上下文确定的适用主体", "", "医疗保障、误工补贴、生活补助、伤残抚恤等优待", .right⟩
theorem rule_17d1838a5481_22 (e : Evidence) :
    review check_17d1838a5481_22 e = outcome check_17d1838a5481_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_17d1838a5481_22.context = .yes ∧ e.party check_17d1838a5481_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17d1838a5481_22.action = .yes ∧ qualification check_17d1838a5481_22 e = .yes :=
  review_iff check_17d1838a5481_22 e
example : tests check_17d1838a5481_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第十五条（节选）　对扰乱、冲击和破坏者，负责维持秩序的人民警察有权依照集会游行示威法和本办法的有关规定，采取有效措施予以制止。
特定人享有权益或待遇的条件
-/
def check_2076942d25df_15 : Rule :=
  ⟨"对扰乱、冲击和破坏者，负责维持秩序的人民警察", "本分句依上下文确定的适用主体", "", "依照集会游行示威法和本办法的有关规定，采取有效措施予以制止", .right⟩
theorem rule_2076942d25df_15 (e : Evidence) :
    review check_2076942d25df_15 e = outcome check_2076942d25df_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2076942d25df_15.context = .yes ∧ e.party check_2076942d25df_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2076942d25df_15.action = .yes ∧ qualification check_2076942d25df_15 e = .yes :=
  review_iff check_2076942d25df_15 e
example : tests check_2076942d25df_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第四十四条（节选）　信用主体对与其相关的社会信用信息采集、归集、共享以及其信用报告载明的信息来源和变动理由享有知情权。
特定人享有权益或待遇的条件
-/
def check_8569de9331d4_44 : Rule :=
  ⟨"信用主体对与其相关的社会信用信息采集、归集、共享以及其信用报告载明的信息来源和变动理由", "本分句依上下文确定的适用主体", "", "知情权", .right⟩
theorem rule_8569de9331d4_44 (e : Evidence) :
    review check_8569de9331d4_44 e = outcome check_8569de9331d4_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_8569de9331d4_44.context = .yes ∧ e.party check_8569de9331d4_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8569de9331d4_44.action = .yes ∧ qualification check_8569de9331d4_44 e = .yes :=
  review_iff check_8569de9331d4_44 e
example : tests check_8569de9331d4_44 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第十四条（节选）　老年人对个人的财产依法享有占有、使用、收益和处分的权利。
特定人享有权益或待遇的条件
-/
def check_7f384622ee36_14 : Rule :=
  ⟨"老年人对个人的财产依法", "本分句依上下文确定的适用主体", "", "占有、使用、收益和处分的权利", .right⟩
theorem rule_7f384622ee36_14 (e : Evidence) :
    review check_7f384622ee36_14 e = outcome check_7f384622ee36_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f384622ee36_14.context = .yes ∧ e.party check_7f384622ee36_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f384622ee36_14.action = .yes ∧ qualification check_7f384622ee36_14 e = .yes :=
  review_iff check_7f384622ee36_14 e
example : tests check_7f384622ee36_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
