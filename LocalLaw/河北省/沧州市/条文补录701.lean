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

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照职责分工做好地下水相关管理和监督工作。
乡镇和街道职责
-/
def check_f5e44d2c5062_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责分工做好地下水相关管理和监督工作", false⟩
theorem rule_f5e44d2c5062_4 (xs : List Entry) :
    review check_f5e44d2c5062_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5e44d2c5062_4 x :=
  witness _ _
example : tests check_f5e44d2c5062_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第十七条（节选）　任何单位或者个人不得擅自从事填埋沟渠、填埋坑塘或者非因防洪需要的河道硬化、截弯取直等影响排水功能的行为。
普遍禁止
-/
def check_f9432a4443f3_17 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自从事填埋沟渠、填埋坑塘或者非因防洪需要的河道硬化、截弯取直等影响排水功能的行为", true⟩
theorem rule_f9432a4443f3_17 (xs : List Entry) :
    review check_f9432a4443f3_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9432a4443f3_17 x :=
  witness _ _
example : tests check_f9432a4443f3_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当按照上级人民政府及有关部门的要求，负责本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_70fe7d2fcdf7_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照上级人民政府及有关部门的要求，负责本辖区内的文明行为促进工作", false⟩
theorem rule_70fe7d2fcdf7_7 (xs : List Entry) :
    review check_70fe7d2fcdf7_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70fe7d2fcdf7_7 x :=
  witness _ _
example : tests check_70fe7d2fcdf7_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第四条（节选）　村（居）民委员会应当协助乡（镇）人民政府、街道办事处开展爱国卫生日常工作，组织动员本辖区单位和个人参加爱国卫生活动。
村居委员会职责
-/
def check_bb1eab8ac1fa_4 : Rule := ⟨.committees, "村（居）民委员会", "协助乡（镇）人民政府、街道办事处开展爱国卫生日常工作，组织动员本辖区单位和个人参加爱国卫生活动", false⟩
theorem rule_bb1eab8ac1fa_4 (xs : List Entry) :
    review check_bb1eab8ac1fa_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb1eab8ac1fa_4 x :=
  witness _ _
example : tests check_bb1eab8ac1fa_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当落实餐厨垃圾污染环境防治相关要求，负责本行政区域内餐厨垃圾与其他生活垃圾分类的日常管理工作，依法行使餐厨垃圾分类管理行政执法权，组织、督促本行政区域内的单位和个人做好餐厨垃圾管理相关工作。
乡镇和街道职责
-/
def check_5d81d5b50af1_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实餐厨垃圾污染环境防治相关要求，负责本行政区域内餐厨垃圾与其他生活垃圾分类的日常管理工作，依法行使餐厨垃圾分类管理行政执法权，组织、督促本行政区域内的单位和个人做好餐厨垃圾管理相关工作", false⟩
theorem rule_5d81d5b50af1_6 (xs : List Entry) :
    review check_5d81d5b50af1_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d81d5b50af1_6 x :=
  witness _ _
example : tests check_5d81d5b50af1_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
