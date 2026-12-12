import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第十条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_e00c3f7fa86a_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_e00c3f7fa86a_10 (xs : List Entry) :
    review check_e00c3f7fa86a_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e00c3f7fa86a_10 x :=
  witness _ _
example : tests check_e00c3f7fa86a_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在职责范围内，做好优化营商环境工作。
乡镇和街道职责
-/
def check_8c9207a71c16_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在职责范围内，做好优化营商环境工作", false⟩
theorem rule_8c9207a71c16_4 (xs : List Entry) :
    review check_8c9207a71c16_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c9207a71c16_4 x :=
  witness _ _
example : tests check_8c9207a71c16_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第十三条（节选）　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_0a4f9a15755d_13 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_0a4f9a15755d_13 (xs : List Entry) :
    review check_0a4f9a15755d_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a4f9a15755d_13 x :=
  witness _ _
example : tests check_0a4f9a15755d_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当加强日常巡查，协助做好徽州文书档案收集、保护、利用及其监督管理工作，并按照规定向国家综合档案馆移交徽州文书档案。
乡镇和街道职责
-/
def check_29a86f92f04e_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强日常巡查，协助做好徽州文书档案收集、保护、利用及其监督管理工作，并按照规定向国家综合档案馆移交徽州文书档案", false⟩
theorem rule_29a86f92f04e_6 (xs : List Entry) :
    review check_29a86f92f04e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29a86f92f04e_6 x :=
  witness _ _
example : tests check_29a86f92f04e_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当按照县（区）人民政府确定的职责和精神文明建设工作机构要求，做好文明行为促进工作。
乡镇和街道职责
-/
def check_96bf4bd3dc1d_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县（区）人民政府确定的职责和精神文明建设工作机构要求，做好文明行为促进工作", false⟩
theorem rule_96bf4bd3dc1d_7 (xs : List Entry) :
    review check_96bf4bd3dc1d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_96bf4bd3dc1d_7 x :=
  witness _ _
example : tests check_96bf4bd3dc1d_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文节选
第九条（节选）　村（居）民委员会应当协助做好松材线虫病防治工作。
村居委员会职责
-/
def check_664bf67f0ee1_9 : Rule := ⟨.committees, "村（居）民委员会", "协助做好松材线虫病防治工作", false⟩
theorem rule_664bf67f0ee1_9 (xs : List Entry) :
    review check_664bf67f0ee1_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_664bf67f0ee1_9 x :=
  witness _ _
example : tests check_664bf67f0ee1_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
