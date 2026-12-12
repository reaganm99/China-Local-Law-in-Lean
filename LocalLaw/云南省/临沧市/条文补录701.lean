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

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第二十六条（节选）　乡（镇）人民政府、街道办事处应当指导村（居）民委员会将倡导嫁娶从简、厚养薄葬，抵制高价彩礼、大操大办、铺张浪费、低俗闹婚，反对封建迷信等纳入村规民约、居民公约。
乡镇和街道职责
-/
def check_3a5fdf284e94_26 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村（居）民委员会将倡导嫁娶从简、厚养薄葬，抵制高价彩礼、大操大办、铺张浪费、低俗闹婚，反对封建迷信等纳入村规民约、居民公约", false⟩
theorem rule_3a5fdf284e94_26 (xs : List Entry) :
    review check_3a5fdf284e94_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a5fdf284e94_26 x :=
  witness _ _
example : tests check_3a5fdf284e94_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助做好辖区内河道采砂日常管理及纠纷调处等工作。
乡镇和街道职责
-/
def check_6d735a5fd9fc_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好辖区内河道采砂日常管理及纠纷调处等工作", false⟩
theorem rule_6d735a5fd9fc_5 (xs : List Entry) :
    review check_6d735a5fd9fc_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d735a5fd9fc_5 x :=
  witness _ _
example : tests check_6d735a5fd9fc_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当配合有关部门做好本辖区内集中式饮用水水源地保护的相关工作。
乡镇和街道职责
-/
def check_4911e91e39dc_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合有关部门做好本辖区内集中式饮用水水源地保护的相关工作", false⟩
theorem rule_4911e91e39dc_7 (xs : List Entry) :
    review check_4911e91e39dc_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4911e91e39dc_7 x :=
  witness _ _
example : tests check_4911e91e39dc_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第十六条（节选）　任何单位和个人不得损毁、涂改或者擅自移动保护区地理界标、警示标志和隔离防护、截污设施。
普遍禁止
-/
def check_4911e91e39dc_16 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动保护区地理界标、警示标志和隔离防护、截污设施", true⟩
theorem rule_4911e91e39dc_16 (xs : List Entry) :
    review check_4911e91e39dc_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4911e91e39dc_16 x :=
  witness _ _
example : tests check_4911e91e39dc_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
