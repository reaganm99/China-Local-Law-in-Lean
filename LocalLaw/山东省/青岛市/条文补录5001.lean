import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第二条（节选）　本市行政区域内的专利管理、专利纠纷的行政处理和调解以及专利违法行为的查处等专利保护活动,适用本规定。
地域与主事项核对
-/
def check_46af0c27b3cf_2 : Rule := ⟨"本市行政区域内", "的专利管理、专利纠纷的行政处理和调解以及专利违法行为的查处等专利保护活动,", none⟩
theorem rule_46af0c27b3cf_2 (e : Evidence) :
    matched (review check_46af0c27b3cf_2 e) ↔ (e check_46af0c27b3cf_2).withinArea "本市行政区域内" = .yes ∧
      (e check_46af0c27b3cf_2).excluded = .no ∧
      ((e check_46af0c27b3cf_2).primary "的专利管理、专利纠纷的行政处理和调解以及专利违法行为的查处等专利保护活动," = .yes ∨ extensionFact check_46af0c27b3cf_2 (e check_46af0c27b3cf_2) = .yes) :=
  review_iff check_46af0c27b3cf_2 e
example : tests check_46af0c27b3cf_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第二条（节选）　本市行政区域内中小企业发展促进工作适用本条例。
地域与主事项核对
-/
def check_a7b60cb15b17_2 : Rule := ⟨"本市行政区域内", "中小企业发展促进工作", none⟩
theorem rule_a7b60cb15b17_2 (e : Evidence) :
    matched (review check_a7b60cb15b17_2 e) ↔ (e check_a7b60cb15b17_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a7b60cb15b17_2).excluded = .no ∧
      ((e check_a7b60cb15b17_2).primary "中小企业发展促进工作" = .yes ∨ extensionFact check_a7b60cb15b17_2 (e check_a7b60cb15b17_2) = .yes) :=
  review_iff check_a7b60cb15b17_2 e
example : tests check_a7b60cb15b17_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第二条（节选）　本市行政区域内普通中小学校、中等职业学校、特殊教育学校（以下统称中小学校）的规划建设和校舍场地管理适用本办法。
地域与主事项核对
-/
def check_ac34d7313b31_2 : Rule := ⟨"本市行政区域内", "普通中小学校、中等职业学校、特殊教育学校（以下统称中小学校）的规划建设和校舍场地管理", none⟩
theorem rule_ac34d7313b31_2 (e : Evidence) :
    matched (review check_ac34d7313b31_2 e) ↔ (e check_ac34d7313b31_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ac34d7313b31_2).excluded = .no ∧
      ((e check_ac34d7313b31_2).primary "普通中小学校、中等职业学校、特殊教育学校（以下统称中小学校）的规划建设和校舍场地管理" = .yes ∨ extensionFact check_ac34d7313b31_2 (e check_ac34d7313b31_2) = .yes) :=
  review_iff check_ac34d7313b31_2 e
example : tests check_ac34d7313b31_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第二条（节选）　本市行政区域内的价格行为适用本条例。
地域与主事项核对
-/
def check_236e3f1c5b66_2 : Rule := ⟨"本市行政区域内", "的价格行为", none⟩
theorem rule_236e3f1c5b66_2 (e : Evidence) :
    matched (review check_236e3f1c5b66_2 e) ↔ (e check_236e3f1c5b66_2).withinArea "本市行政区域内" = .yes ∧
      (e check_236e3f1c5b66_2).excluded = .no ∧
      ((e check_236e3f1c5b66_2).primary "的价格行为" = .yes ∨ extensionFact check_236e3f1c5b66_2 (e check_236e3f1c5b66_2) = .yes) :=
  review_iff check_236e3f1c5b66_2 e
example : tests check_236e3f1c5b66_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第三条（节选）　本市行政区域内价格监测适用本条例。
地域与主事项核对
-/
def check_daec50664faf_3 : Rule := ⟨"本市行政区域内", "价格监测", none⟩
theorem rule_daec50664faf_3 (e : Evidence) :
    matched (review check_daec50664faf_3 e) ↔ (e check_daec50664faf_3).withinArea "本市行政区域内" = .yes ∧
      (e check_daec50664faf_3).excluded = .no ∧
      ((e check_daec50664faf_3).primary "价格监测" = .yes ∨ extensionFact check_daec50664faf_3 (e check_daec50664faf_3) = .yes) :=
  review_iff check_daec50664faf_3 e
example : tests check_daec50664faf_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第二条（节选）　本市行政区域内国道、省道、县道、乡道的路政管理适用本条例。
地域与主事项核对
-/
def check_f40cfcc2e551_2 : Rule := ⟨"本市行政区域内", "国道、省道、县道、乡道的路政管理", none⟩
theorem rule_f40cfcc2e551_2 (e : Evidence) :
    matched (review check_f40cfcc2e551_2 e) ↔ (e check_f40cfcc2e551_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f40cfcc2e551_2).excluded = .no ∧
      ((e check_f40cfcc2e551_2).primary "国道、省道、县道、乡道的路政管理" = .yes ∨ extensionFact check_f40cfcc2e551_2 (e check_f40cfcc2e551_2) = .yes) :=
  review_iff check_f40cfcc2e551_2 e
example : tests check_f40cfcc2e551_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第二条（节选）　本条例适用于本市行政区域内城市供水、用水和相关活动。
地域与主事项核对
-/
def check_4b925ffb6665_2 : Rule := ⟨"本市行政区域内", "城市供水、用水和相关活动", none⟩
theorem rule_4b925ffb6665_2 (e : Evidence) :
    matched (review check_4b925ffb6665_2 e) ↔ (e check_4b925ffb6665_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4b925ffb6665_2).excluded = .no ∧
      ((e check_4b925ffb6665_2).primary "城市供水、用水和相关活动" = .yes ∨ extensionFact check_4b925ffb6665_2 (e check_4b925ffb6665_2) = .yes) :=
  review_iff check_4b925ffb6665_2 e
example : tests check_4b925ffb6665_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第二条（节选）　本市行政区域内大气污染防治及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_1f8d1c09cb9c_2 : Rule := ⟨"本市行政区域内", "大气污染防治", (some "及其监督管理活动")⟩
theorem rule_1f8d1c09cb9c_2 (e : Evidence) :
    matched (review check_1f8d1c09cb9c_2 e) ↔ (e check_1f8d1c09cb9c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1f8d1c09cb9c_2).excluded = .no ∧
      ((e check_1f8d1c09cb9c_2).primary "大气污染防治" = .yes ∨ extensionFact check_1f8d1c09cb9c_2 (e check_1f8d1c09cb9c_2) = .yes) :=
  review_iff check_1f8d1c09cb9c_2 e
example : tests check_1f8d1c09cb9c_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第二条（节选）　本市行政区域内烟草专卖品的生产、经营、存储、运输及相关管理活动,适用本办法。
地域与主事项核对
-/
def check_0c68bfe09d54_2 : Rule := ⟨"本市行政区域内", "烟草专卖品的生产、经营、存储、运输及相关管理活动,", none⟩
theorem rule_0c68bfe09d54_2 (e : Evidence) :
    matched (review check_0c68bfe09d54_2 e) ↔ (e check_0c68bfe09d54_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0c68bfe09d54_2).excluded = .no ∧
      ((e check_0c68bfe09d54_2).primary "烟草专卖品的生产、经营、存储、运输及相关管理活动," = .yes ∨ extensionFact check_0c68bfe09d54_2 (e check_0c68bfe09d54_2) = .yes) :=
  review_iff check_0c68bfe09d54_2 e
example : tests check_0c68bfe09d54_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第二条（节选）　本市行政区域内控制吸烟工作适用本条例。
地域与主事项核对
-/
def check_21266bedeb7d_2 : Rule := ⟨"本市行政区域内", "控制吸烟工作", none⟩
theorem rule_21266bedeb7d_2 (e : Evidence) :
    matched (review check_21266bedeb7d_2 e) ↔ (e check_21266bedeb7d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_21266bedeb7d_2).excluded = .no ∧
      ((e check_21266bedeb7d_2).primary "控制吸烟工作" = .yes ∨ extensionFact check_21266bedeb7d_2 (e check_21266bedeb7d_2) = .yes) :=
  review_iff check_21266bedeb7d_2 e
example : tests check_21266bedeb7d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第二条（节选）　本市行政区域内的教育督导活动，适用本条例。
地域与主事项核对
-/
def check_b1ab4f580d0f_2 : Rule := ⟨"本市行政区域内", "的教育督导活动", none⟩
theorem rule_b1ab4f580d0f_2 (e : Evidence) :
    matched (review check_b1ab4f580d0f_2 e) ↔ (e check_b1ab4f580d0f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b1ab4f580d0f_2).excluded = .no ∧
      ((e check_b1ab4f580d0f_2).primary "的教育督导活动" = .yes ∨ extensionFact check_b1ab4f580d0f_2 (e check_b1ab4f580d0f_2) = .yes) :=
  review_iff check_b1ab4f580d0f_2 e
example : tests check_b1ab4f580d0f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第二条（节选）　本市行政区域内机动车驾驶员培训以及相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_9b9ed1827e16_2 : Rule := ⟨"本市行政区域内", "机动车驾驶员培训", (some "以及相关管理活动")⟩
theorem rule_9b9ed1827e16_2 (e : Evidence) :
    matched (review check_9b9ed1827e16_2 e) ↔ (e check_9b9ed1827e16_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9b9ed1827e16_2).excluded = .no ∧
      ((e check_9b9ed1827e16_2).primary "机动车驾驶员培训" = .yes ∨ extensionFact check_9b9ed1827e16_2 (e check_9b9ed1827e16_2) = .yes) :=
  review_iff check_9b9ed1827e16_2 e
example : tests check_9b9ed1827e16_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第二条（节选）　本市行政区域内的森林防火适用本条例。
地域与主事项核对
-/
def check_2dab0be2905e_2 : Rule := ⟨"本市行政区域内", "的森林防火", none⟩
theorem rule_2dab0be2905e_2 (e : Evidence) :
    matched (review check_2dab0be2905e_2 e) ↔ (e check_2dab0be2905e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2dab0be2905e_2).excluded = .no ∧
      ((e check_2dab0be2905e_2).primary "的森林防火" = .yes ∨ extensionFact check_2dab0be2905e_2 (e check_2dab0be2905e_2) = .yes) :=
  review_iff check_2dab0be2905e_2 e
example : tests check_2dab0be2905e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第二条（节选）　本市行政区域内河道的整治、利用、保护及其监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_a4849ce809c9_2 : Rule := ⟨"本市行政区域内", "河道的整治、利用、保护", (some "及其监督管理")⟩
theorem rule_a4849ce809c9_2 (e : Evidence) :
    matched (review check_a4849ce809c9_2 e) ↔ (e check_a4849ce809c9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a4849ce809c9_2).excluded = .no ∧
      ((e check_a4849ce809c9_2).primary "河道的整治、利用、保护" = .yes ∨ extensionFact check_a4849ce809c9_2 (e check_a4849ce809c9_2) = .yes) :=
  review_iff check_a4849ce809c9_2 e
example : tests check_a4849ce809c9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第二条（节选）　本市行政区域内的科技创新以及相关活动适用本条例。
地域与主事项核对
-/
def check_ab0717cf7995_2 : Rule := ⟨"本市行政区域内", "的科技创新以及相关活动", none⟩
theorem rule_ab0717cf7995_2 (e : Evidence) :
    matched (review check_ab0717cf7995_2 e) ↔ (e check_ab0717cf7995_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ab0717cf7995_2).excluded = .no ∧
      ((e check_ab0717cf7995_2).primary "的科技创新以及相关活动" = .yes ∨ extensionFact check_ab0717cf7995_2 (e check_ab0717cf7995_2) = .yes) :=
  review_iff check_ab0717cf7995_2 e
example : tests check_ab0717cf7995_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第二条（节选）　本市行政区域内轨道交通规划、建设、运营以及相关管理活动,适用本条例。
地域与主事项核对
-/
def check_b80a31a8a63a_2 : Rule := ⟨"本市行政区域内", "轨道交通规划、建设、运营以及相关管理活动,", none⟩
theorem rule_b80a31a8a63a_2 (e : Evidence) :
    matched (review check_b80a31a8a63a_2 e) ↔ (e check_b80a31a8a63a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b80a31a8a63a_2).excluded = .no ∧
      ((e check_b80a31a8a63a_2).primary "轨道交通规划、建设、运营以及相关管理活动," = .yes ∨ extensionFact check_b80a31a8a63a_2 (e check_b80a31a8a63a_2) = .yes) :=
  review_iff check_b80a31a8a63a_2 e
example : tests check_b80a31a8a63a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第二条（节选）　本市行政区域内各级政府的预算绩效管理活动适用本条例。
地域与主事项核对
-/
def check_a4cb8e30f921_2 : Rule := ⟨"本市行政区域内", "各级政府的预算绩效管理活动", none⟩
theorem rule_a4cb8e30f921_2 (e : Evidence) :
    matched (review check_a4cb8e30f921_2 e) ↔ (e check_a4cb8e30f921_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a4cb8e30f921_2).excluded = .no ∧
      ((e check_a4cb8e30f921_2).primary "各级政府的预算绩效管理活动" = .yes ∨ extensionFact check_a4cb8e30f921_2 (e check_a4cb8e30f921_2) = .yes) :=
  review_iff check_a4cb8e30f921_2 e
example : tests check_a4cb8e30f921_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
