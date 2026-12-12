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

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当将相关政务服务事项进驻便民服务中心，提供综合服务。
乡镇和街道职责
-/
def check_cb71a0211777_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将相关政务服务事项进驻便民服务中心，提供综合服务", false⟩
theorem rule_cb71a0211777_3 (xs : List Entry) :
    review check_cb71a0211777_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb71a0211777_3 x :=
  witness _ _
example : tests check_cb71a0211777_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第十三条（节选）　任何单位和个人不得损毁、擅自移动饮用水水源保护区、准保护区的地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_b61346a612a5_13 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自移动饮用水水源保护区、准保护区的地理界标、警示标志和隔离防护设施", true⟩
theorem rule_b61346a612a5_13 (xs : List Entry) :
    review check_b61346a612a5_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b61346a612a5_13 x :=
  witness _ _
example : tests check_b61346a612a5_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照市、区（市）精神文明建设指导委员会的部署，做好本行政区域（辖区）的文明行为促进工作。
乡镇和街道职责
-/
def check_5847a1d72e0f_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照市、区（市）精神文明建设指导委员会的部署，做好本行政区域（辖区）的文明行为促进工作", false⟩
theorem rule_5847a1d72e0f_5 (xs : List Entry) :
    review check_5847a1d72e0f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5847a1d72e0f_5 x :=
  witness _ _
example : tests check_5847a1d72e0f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照市、区（市）人民政府及有关部门、管委会的要求，组织开展本辖区内烟花爆竹销售、燃放管理工作。
乡镇和街道职责
-/
def check_da7cffb11d15_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照市、区（市）人民政府及有关部门、管委会的要求，组织开展本辖区内烟花爆竹销售、燃放管理工作", false⟩
theorem rule_da7cffb11d15_4 (xs : List Entry) :
    review check_da7cffb11d15_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da7cffb11d15_4 x :=
  witness _ _
example : tests check_da7cffb11d15_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
