import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第十条（节选）　一般不可移动文物，是指尚未核定公布为文物保护单位的不可移动文物。
术语与末尾属类同一对象核对
-/
def check_43395950b01d_10 : Rule :=
  ⟨"一般不可移动文物", "尚未核定公布为文物保护单位", "不可移动文物", none⟩
theorem rule_43395950b01d_10 (e : Evidence) :
    positive (review check_43395950b01d_10 e) ↔ confirmed check_43395950b01d_10 e :=
  positive_iff check_43395950b01d_10 e
example : tests check_43395950b01d_10 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第四十六条（节选）　本条例所称民房，是指城市、镇规划区内，独立拥有土地使用权属证明的居民个人（家庭）投资，仅供其本人（家庭）居住生活的低层建筑，包括围墙、大门、楼梯等附属构筑物或者设施。
释义及其明列示例核对
-/
def check_bfe44ea86808_46 : Rule :=
  ⟨"民房", "城市、镇规划区内，独立拥有土地使用权属证明的居民个人（家庭）投资，仅供其本人（家庭）居住生活", "低层建筑", some "围墙、大门、楼梯等附属构筑物或者设施"⟩
theorem rule_bfe44ea86808_46 (e : Evidence) :
    positive (review check_bfe44ea86808_46 e) ↔ confirmed check_bfe44ea86808_46 e :=
  positive_iff check_bfe44ea86808_46 e
example : tests check_bfe44ea86808_46 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第二条（节选）　本条例所称汤河水库饮用水水源，是指位于汤河水库饮用水水源保护区、准保护区内用于城乡集中式供水的地表水水源。
术语与末尾属类同一对象核对
-/
def check_474d8c5b5e06_2 : Rule :=
  ⟨"汤河水库饮用水水源", "位于汤河水库饮用水水源保护区、准保护区内用于城乡集中式供水", "地表水水源", none⟩
theorem rule_474d8c5b5e06_2 (e : Evidence) :
    positive (review check_474d8c5b5e06_2 e) ↔ confirmed check_474d8c5b5e06_2 e :=
  positive_iff check_474d8c5b5e06_2 e
example : tests check_474d8c5b5e06_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
