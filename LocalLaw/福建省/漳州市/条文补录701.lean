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

/- 《“漳州110”发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当组织、协调辖区内公安派出所、司法所、人民法庭、基层群众性自治组织和各类调解组织等矛盾纠纷化解力量，参与矛盾纠纷预防和化解工作。
乡镇和街道职责
-/
def check_9710be20c4a0_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织、协调辖区内公安派出所、司法所、人民法庭、基层群众性自治组织和各类调解组织等矛盾纠纷化解力量，参与矛盾纠纷预防和化解工作", false⟩
theorem rule_9710be20c4a0_13 (xs : List Entry) :
    review check_9710be20c4a0_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9710be20c4a0_13 x :=
  witness _ _
example : tests check_9710be20c4a0_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照职责组织开展农用地土壤污染防治相关工作，加强巡查并将农用地土壤污染防治纳入网格化管理。
乡镇和街道职责
-/
def check_14f6752e9731_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责组织开展农用地土壤污染防治相关工作，加强巡查并将农用地土壤污染防治纳入网格化管理", false⟩
theorem rule_14f6752e9731_4 (xs : List Entry) :
    review check_14f6752e9731_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14f6752e9731_4 x :=
  witness _ _
example : tests check_14f6752e9731_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第三十条（节选）　本市各级人民政府应当引导公民采取文明低碳方式举办婚庆、庆典、丧葬和祭祀活动，减少大气污染物排放。
各级职责
-/
def check_63f46cd41419_30 : Rule := ⟨.localLevels, "本市各级人民政府", "引导公民采取文明低碳方式举办婚庆、庆典、丧葬和祭祀活动，减少大气污染物排放", false⟩
theorem rule_63f46cd41419_30 (xs : List Entry) :
    review check_63f46cd41419_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_63f46cd41419_30 x :=
  witness _ _
example : tests check_63f46cd41419_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第二十一条（节选）　任何单位或者个人不得擅自设置建筑垃圾消纳场。
普遍禁止
-/
def check_06ea1a0f2454_21 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自设置建筑垃圾消纳场", true⟩
theorem rule_06ea1a0f2454_21 (xs : List Entry) :
    review check_06ea1a0f2454_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06ea1a0f2454_21 x :=
  witness _ _
example : tests check_06ea1a0f2454_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第八条（节选）　任何单位和个人不得干扰、阻碍生活垃圾处理设施的建设。
普遍禁止
-/
def check_cbaa54626751_8 : Rule := ⟨.publicActors, "任何单位和个人", "干扰、阻碍生活垃圾处理设施的建设", true⟩
theorem rule_cbaa54626751_8 (xs : List Entry) :
    review check_cbaa54626751_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cbaa54626751_8 x :=
  witness _ _
example : tests check_cbaa54626751_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第二十三条（节选）　任何单位和个人不得随意处置生活垃圾。
普遍禁止
-/
def check_cbaa54626751_23 : Rule := ⟨.publicActors, "任何单位和个人", "随意处置生活垃圾", true⟩
theorem rule_cbaa54626751_23 (xs : List Entry) :
    review check_cbaa54626751_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cbaa54626751_23 x :=
  witness _ _
example : tests check_cbaa54626751_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第五条（节选）　村（居）民委员会应当协助做好饮用水水源保护的宣传动员和日常巡查工作，在村规民约中规定村（居）民保护饮用水水源的责任和义务。
村居委员会职责
-/
def check_2b80cc9487a2_5 : Rule := ⟨.committees, "村（居）民委员会", "协助做好饮用水水源保护的宣传动员和日常巡查工作，在村规民约中规定村（居）民保护饮用水水源的责任和义务", false⟩
theorem rule_2b80cc9487a2_5 (xs : List Entry) :
    review check_2b80cc9487a2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b80cc9487a2_5 x :=
  witness _ _
example : tests check_2b80cc9487a2_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
