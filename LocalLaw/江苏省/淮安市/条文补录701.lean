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

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第六条（节选）　村（居）民委员会应当建立激励机制，通过积分兑换、星级评定等方式，倡导文明行为，提升村（居）民文明素质。
村居委员会职责
-/
def check_cea68238e033_6 : Rule := ⟨.committees, "村（居）民委员会", "建立激励机制，通过积分兑换、星级评定等方式，倡导文明行为，提升村（居）民文明素质", false⟩
theorem rule_cea68238e033_6 (xs : List Entry) :
    review check_cea68238e033_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cea68238e033_6 x :=
  witness _ _
example : tests check_cea68238e033_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第二十七条（节选）　任何单位和个人不得买卖、加工、随意弃置病死犬只尸体。
普遍禁止
-/
def check_325438a1a8eb_27 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、加工、随意弃置病死犬只尸体", true⟩
theorem rule_325438a1a8eb_27 (xs : List Entry) :
    review check_325438a1a8eb_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_325438a1a8eb_27 x :=
  witness _ _
example : tests check_325438a1a8eb_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第三十五条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_3abed9de5f4e_35 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_3abed9de5f4e_35 (xs : List Entry) :
    review check_3abed9de5f4e_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3abed9de5f4e_35 x :=
  witness _ _
example : tests check_3abed9de5f4e_35 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府和精神文明建设指导委员会工作机构要求，做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_da58e444018b_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府和精神文明建设指导委员会工作机构要求，做好本辖区内的文明行为促进工作", false⟩
theorem rule_da58e444018b_6 (xs : List Entry) :
    review check_da58e444018b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da58e444018b_6 x :=
  witness _ _
example : tests check_da58e444018b_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第十八条（节选）　任何单位和个人不得损毁、擅自移动保护标志和保护界桩。
普遍禁止
-/
def check_0cf3cf18efbb_18 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自移动保护标志和保护界桩", true⟩
theorem rule_0cf3cf18efbb_18 (xs : List Entry) :
    review check_0cf3cf18efbb_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0cf3cf18efbb_18 x :=
  witness _ _
example : tests check_0cf3cf18efbb_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
