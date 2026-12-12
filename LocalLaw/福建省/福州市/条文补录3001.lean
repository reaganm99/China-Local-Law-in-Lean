import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第二十三条（节选）　承办单位对于代表联名提出的建议、批评和意见，应当分别答复每位代表；
说明与告知内容核对
-/
def check_a35e949f4005_23 : Rule := ⟨"承办单位对于代表联名提出的建议、批评和意见，", .explain, some "分别", "答复", "每位代表", []⟩
theorem rule_a35e949f4005_23 (e : Evidence) :
    review check_a35e949f4005_23 e = .unmet ↔ deficient check_a35e949f4005_23 e :=
  gap_iff check_a35e949f4005_23 e
example : tests check_a35e949f4005_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第十八条（节选）　法规案应当包括法规草案文本及其说明、主要立法参阅资料。
明确事项核对
-/
def check_9a18f0e06cd7_18 : Rule := ⟨"法规案", .specify, none, "包括", "法规草案文本及其说明、主要立法参阅资料", []⟩
theorem rule_9a18f0e06cd7_18 (e : Evidence) :
    review check_9a18f0e06cd7_18 e = .unmet ↔ deficient check_9a18f0e06cd7_18 e :=
  gap_iff check_9a18f0e06cd7_18 e
example : tests check_9a18f0e06cd7_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第三十条（节选）　议案在交付表决前，提案人要求撤回的，应当说明理由。
说明与告知内容核对
-/
def check_89354d4785b3_30 : Rule := ⟨"议案在交付表决前，提案人要求撤回的，", .explain, none, "说明", "理由", []⟩
theorem rule_89354d4785b3_30 (e : Evidence) :
    review check_89354d4785b3_30 e = .unmet ↔ deficient check_89354d4785b3_30 e :=
  gap_iff check_89354d4785b3_30 e
example : tests check_89354d4785b3_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第四十七条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_89354d4785b3_47 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_89354d4785b3_47 (e : Evidence) :
    review check_89354d4785b3_47 e = .unmet ↔ deficient check_89354d4785b3_47 e :=
  gap_iff check_89354d4785b3_47 e
example : tests check_89354d4785b3_47 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第五十五条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_89354d4785b3_55 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_89354d4785b3_55 (e : Evidence) :
    review check_89354d4785b3_55 e = .unmet ↔ deficient check_89354d4785b3_55 e :=
  gap_iff check_89354d4785b3_55 e
example : tests check_89354d4785b3_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第十七条（节选）　保护牌应当标明树木编号、树种名称、学名、科属、树龄、保护等级、认定单位、挂牌单位、挂牌时间、养护责任人、联系电话和电子信息码等内容。
明示记载内容核对
-/
def check_b3096f3b2d62_17 : Rule := ⟨"保护牌", .record, none, "标明", "树木编号、树种名称、学名、科属、树龄、保护等级、认定单位、挂牌单位、挂牌时间、养护责任人、联系电话和电子信息码等内容", []⟩
theorem rule_b3096f3b2d62_17 (e : Evidence) :
    review check_b3096f3b2d62_17 e = .unmet ↔ deficient check_b3096f3b2d62_17 e :=
  gap_iff check_b3096f3b2d62_17 e
example : tests check_b3096f3b2d62_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第十一条（节选）　户外广告设置详细规划应当明确户外广告数量、位置、形式、规格、商业广告与公益广告的空间配比等内容。
明确事项核对
-/
def check_b3f0046e0a4e_11 : Rule := ⟨"户外广告设置详细规划", .specify, none, "明确", "户外广告数量、位置、形式、规格、商业广告与公益广告的空间配比等内容", []⟩
theorem rule_b3f0046e0a4e_11 (e : Evidence) :
    review check_b3f0046e0a4e_11 e = .unmet ↔ deficient check_b3f0046e0a4e_11 e :=
  gap_iff check_b3f0046e0a4e_11 e
example : tests check_b3f0046e0a4e_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第十四条（节选）　蔬菜基地保护责任书的内容应当包括面积、范围、基础设施、权利与义务和奖惩等事项。
明确事项核对
-/
def check_32a5609c54be_14 : Rule := ⟨"蔬菜基地保护责任书的内容", .specify, none, "包括", "面积、范围、基础设施、权利与义务和奖惩等事项", []⟩
theorem rule_32a5609c54be_14 (e : Evidence) :
    review check_32a5609c54be_14 e = .unmet ↔ deficient check_32a5609c54be_14 e :=
  gap_iff check_32a5609c54be_14 e
example : tests check_32a5609c54be_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
