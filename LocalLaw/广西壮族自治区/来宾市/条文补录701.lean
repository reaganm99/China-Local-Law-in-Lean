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

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第三十三条（节选）　任何单位和个人不得向应予免费或者处于免费时段的道路停车泊位停放者收取费用。
普遍禁止
-/
def check_e272a4ac54cd_33 : Rule := ⟨.publicActors, "任何单位和个人", "向应予免费或者处于免费时段的道路停车泊位停放者收取费用", true⟩
theorem rule_e272a4ac54cd_33 (xs : List Entry) :
    review check_e272a4ac54cd_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e272a4ac54cd_33 x :=
  witness _ _
example : tests check_e272a4ac54cd_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第六条（节选）　乡（镇）人民政府和街道办事处应当协助县人民政府文化（文物）行政部门做好本行政区域内忻城土司文化遗产的保护工作。
乡镇和街道职责
-/
def check_d6eb366b492e_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "协助县人民政府文化（文物）行政部门做好本行政区域内忻城土司文化遗产的保护工作", false⟩
theorem rule_d6eb366b492e_6 (xs : List Entry) :
    review check_d6eb366b492e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6eb366b492e_6 x :=
  witness _ _
example : tests check_d6eb366b492e_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当将高层建筑消防安全管理纳入网格化管理范围，指导、支持和帮助社区居民委员会、村民委员会开展针对高层建筑的群众性消防安全工作。
乡镇和街道职责
-/
def check_414f7201db68_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将高层建筑消防安全管理纳入网格化管理范围，指导、支持和帮助社区居民委员会、村民委员会开展针对高层建筑的群众性消防安全工作", false⟩
theorem rule_414f7201db68_6 (xs : List Entry) :
    review check_414f7201db68_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_414f7201db68_6 x :=
  witness _ _
example : tests check_414f7201db68_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第九条（节选）　村民委员会、居民委员会应当对社区内的高层建筑确定消防安全管理人，组织制定防火安全公约，进行防火安全检查。
村居委员会职责
-/
def check_414f7201db68_9 : Rule := ⟨.committees, "村民委员会、居民委员会", "对社区内的高层建筑确定消防安全管理人，组织制定防火安全公约，进行防火安全检查", false⟩
theorem rule_414f7201db68_9 (xs : List Entry) :
    review check_414f7201db68_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_414f7201db68_9 x :=
  witness _ _
example : tests check_414f7201db68_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
