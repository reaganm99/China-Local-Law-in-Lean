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

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照属地管理原则做好出租房安全管理工作。
乡镇和街道职责
-/
def check_f4fe4f2bf951_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照属地管理原则做好出租房安全管理工作", false⟩
theorem rule_f4fe4f2bf951_6 (xs : List Entry) :
    review check_f4fe4f2bf951_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4fe4f2bf951_6 x :=
  witness _ _
example : tests check_f4fe4f2bf951_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第二十五条（节选）　任何单位和个人不得擅自拆除、移动停放点（亭、棚）的公共设施或者遮蔽涂改停车场标志标线。
普遍禁止
-/
def check_c6fdfacb15a4_25 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、移动停放点（亭、棚）的公共设施或者遮蔽涂改停车场标志标线", true⟩
theorem rule_c6fdfacb15a4_25 (xs : List Entry) :
    review check_c6fdfacb15a4_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6fdfacb15a4_25 x :=
  witness _ _
example : tests check_c6fdfacb15a4_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第三十九条（节选）　任何单位和个人不得擅自拆除、迁移环境卫生设施。
普遍禁止
-/
def check_c6fdfacb15a4_39 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、迁移环境卫生设施", true⟩
theorem rule_c6fdfacb15a4_39 (xs : List Entry) :
    review check_c6fdfacb15a4_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6fdfacb15a4_39 x :=
  witness _ _
example : tests check_c6fdfacb15a4_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配合上级人民政府及有关部门开展民宿经营活动的监督管理，督促民宿经营者规范经营。
乡镇和街道职责
-/
def check_1a0c1522651b_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合上级人民政府及有关部门开展民宿经营活动的监督管理，督促民宿经营者规范经营", false⟩
theorem rule_1a0c1522651b_5 (xs : List Entry) :
    review check_1a0c1522651b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1a0c1522651b_5 x :=
  witness _ _
example : tests check_1a0c1522651b_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当建立民宿档案，定期报送县（市、区）人民政府文化和旅游主管部门。
乡镇和街道职责
-/
def check_1a0c1522651b_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立民宿档案，定期报送县（市、区）人民政府文化和旅游主管部门", false⟩
theorem rule_1a0c1522651b_13 (xs : List Entry) :
    review check_1a0c1522651b_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1a0c1522651b_13 x :=
  witness _ _
example : tests check_1a0c1522651b_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第五条（节选）　村（居）民委员会应当配合做好生态公益林保护和管理相关工作。
村居委员会职责
-/
def check_f5e18b26812c_5 : Rule := ⟨.committees, "村（居）民委员会", "配合做好生态公益林保护和管理相关工作", false⟩
theorem rule_f5e18b26812c_5 (xs : List Entry) :
    review check_f5e18b26812c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5e18b26812c_5 x :=
  witness _ _
example : tests check_f5e18b26812c_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第九条（节选）　各级人民政府、有关部门应当加强红色文化资源保护利用的宣传教育，开展主题宣传教育活动，增强全社会依法保护利用红色文化资源的意识，推动红色文化资源保护利用。
各级职责
-/
def check_baf2b0814e43_9 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "加强红色文化资源保护利用的宣传教育，开展主题宣传教育活动，增强全社会依法保护利用红色文化资源的意识，推动红色文化资源保护利用", false⟩
theorem rule_baf2b0814e43_9 (xs : List Entry) :
    review check_baf2b0814e43_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_baf2b0814e43_9 x :=
  witness _ _
example : tests check_baf2b0814e43_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
