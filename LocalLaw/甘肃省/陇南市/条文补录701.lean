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

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第十四条（节选）　乡（镇）人民政府和街道办事处应当设立未成年人保护工作站（所）或者配备儿童督导员，及时办理留守儿童相关工作事务。
乡镇和街道职责
-/
def check_6181c52bb955_14 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "设立未成年人保护工作站（所）或者配备儿童督导员，及时办理留守儿童相关工作事务", false⟩
theorem rule_6181c52bb955_14 (xs : List Entry) :
    review check_6181c52bb955_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6181c52bb955_14 x :=
  witness _ _
example : tests check_6181c52bb955_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第二十五条（节选）　任何单位和个人都应当在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_a64400ca802b_25 : Rule := ⟨.publicActors, "任何单位和个人都", "在指定的地点分类投放生活垃圾", false⟩
theorem rule_a64400ca802b_25 (xs : List Entry) :
    review check_a64400ca802b_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a64400ca802b_25 x :=
  witness _ _
example : tests check_a64400ca802b_25 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第四十二条（节选）　各级人民政府应当根据村庄预防、处置突发事件的需要，完善基本设施器材，合理确定应急避难场所。
各级职责
-/
def check_a64400ca802b_42 : Rule := ⟨.localLevels, "各级人民政府", "根据村庄预防、处置突发事件的需要，完善基本设施器材，合理确定应急避难场所", false⟩
theorem rule_a64400ca802b_42 (xs : List Entry) :
    review check_a64400ca802b_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a64400ca802b_42 x :=
  witness _ _
example : tests check_a64400ca802b_42 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当配合相关部门做好辖区内的停车场管理工作，指导、协助村（居）民委员会和业主委员会做好停车的管理或者自治工作。
乡镇和街道职责
-/
def check_0eab1c420efe_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合相关部门做好辖区内的停车场管理工作，指导、协助村（居）民委员会和业主委员会做好停车的管理或者自治工作", false⟩
theorem rule_0eab1c420efe_5 (xs : List Entry) :
    review check_0eab1c420efe_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0eab1c420efe_5 x :=
  witness _ _
example : tests check_0eab1c420efe_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第十七条（节选）　任何单位和个人不得违法施划停车位。
普遍禁止
-/
def check_0eab1c420efe_17 : Rule := ⟨.publicActors, "任何单位和个人", "违法施划停车位", true⟩
theorem rule_0eab1c420efe_17 (xs : List Entry) :
    review check_0eab1c420efe_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0eab1c420efe_17 x :=
  witness _ _
example : tests check_0eab1c420efe_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第二十六条（节选）　村（居）民委员会应当依法协助做好本辖区内饮用水水源地保护工作，在村规民约中规定村（居）民保护饮用水水源地的义务，制定经营、管理制度。
村居委员会职责
-/
def check_83f1837a87aa_26 : Rule := ⟨.committees, "村（居）民委员会", "依法协助做好本辖区内饮用水水源地保护工作，在村规民约中规定村（居）民保护饮用水水源地的义务，制定经营、管理制度", false⟩
theorem rule_83f1837a87aa_26 (xs : List Entry) :
    review check_83f1837a87aa_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_83f1837a87aa_26 x :=
  witness _ _
example : tests check_83f1837a87aa_26 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
