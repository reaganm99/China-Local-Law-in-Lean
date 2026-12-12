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

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第七条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织功能和优势，协助做好养老服务工作。
村居委员会职责
-/
def check_43f60a68e5f4_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织功能和优势，协助做好养老服务工作", false⟩
theorem rule_43f60a68e5f4_7 (xs : List Entry) :
    review check_43f60a68e5f4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43f60a68e5f4_7 x :=
  witness _ _
example : tests check_43f60a68e5f4_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第十条（节选）　任何单位和个人不得侵占、损坏、擅自拆除养老服务设施或者改变其用途。
普遍禁止
-/
def check_43f60a68e5f4_10 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损坏、擅自拆除养老服务设施或者改变其用途", true⟩
theorem rule_43f60a68e5f4_10 (xs : List Entry) :
    review check_43f60a68e5f4_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43f60a68e5f4_10 x :=
  witness _ _
example : tests check_43f60a68e5f4_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处应当指导、支持集体经济组织、村民委员会或者村民小组，利用集体建设用地和闲置的农民房屋、校舍、厂房、公共设施等资源建设养老服务设施。
乡镇和街道职责
-/
def check_43f60a68e5f4_29 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导、支持集体经济组织、村民委员会或者村民小组，利用集体建设用地和闲置的农民房屋、校舍、厂房、公共设施等资源建设养老服务设施", false⟩
theorem rule_43f60a68e5f4_29 (xs : List Entry) :
    review check_43f60a68e5f4_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43f60a68e5f4_29 x :=
  witness _ _
example : tests check_43f60a68e5f4_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助、配合有关部门做好地下水相关管理和监督工作。
乡镇和街道职责
-/
def check_c03a27a1bde6_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助、配合有关部门做好地下水相关管理和监督工作", false⟩
theorem rule_c03a27a1bde6_4 (xs : List Entry) :
    review check_c03a27a1bde6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c03a27a1bde6_4 x :=
  witness _ _
example : tests check_c03a27a1bde6_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照上级人民政府及有关部门的要求，负责本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_a072fd6734b9_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照上级人民政府及有关部门的要求，负责本辖区内的文明行为促进工作", false⟩
theorem rule_a072fd6734b9_6 (xs : List Entry) :
    review check_a072fd6734b9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a072fd6734b9_6 x :=
  witness _ _
example : tests check_a072fd6734b9_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第二十一条（节选）　任何单位和个人不得擅自移动或者损毁海绵城市设施警示标识标牌和监测预警装置。
普遍禁止
-/
def check_a9f786702985_21 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损毁海绵城市设施警示标识标牌和监测预警装置", true⟩
theorem rule_a9f786702985_21 (xs : List Entry) :
    review check_a9f786702985_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9f786702985_21 x :=
  witness _ _
example : tests check_a9f786702985_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当建立健全爱国卫生工作监督检查制度，开展考核评价与督查，并设立爱国卫生组织或者指定专（兼）职人员负责本辖区的爱国卫生工作。
乡镇和街道职责
-/
def check_2373aea15ba2_8 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立健全爱国卫生工作监督检查制度，开展考核评价与督查，并设立爱国卫生组织或者指定专（兼）职人员负责本辖区的爱国卫生工作", false⟩
theorem rule_2373aea15ba2_8 (xs : List Entry) :
    review check_2373aea15ba2_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2373aea15ba2_8 x :=
  witness _ _
example : tests check_2373aea15ba2_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门做好电梯安全监督管理工作。
乡镇和街道职责
-/
def check_3c3275fb22f5_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门做好电梯安全监督管理工作", false⟩
theorem rule_3c3275fb22f5_4 (xs : List Entry) :
    review check_3c3275fb22f5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3c3275fb22f5_4 x :=
  witness _ _
example : tests check_3c3275fb22f5_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第九条（节选）　任何单位和个人不得擅自破坏、拆卸、中断电梯运行监测装置或者非法对电梯实施远程控制。
普遍禁止
-/
def check_3c3275fb22f5_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自破坏、拆卸、中断电梯运行监测装置或者非法对电梯实施远程控制", true⟩
theorem rule_3c3275fb22f5_9 (xs : List Entry) :
    review check_3c3275fb22f5_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3c3275fb22f5_9 x :=
  witness _ _
example : tests check_3c3275fb22f5_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内节约用水的相关工作。
乡镇和街道职责
-/
def check_3c866d3e024b_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内节约用水的相关工作", false⟩
theorem rule_3c866d3e024b_4 (xs : List Entry) :
    review check_3c866d3e024b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3c866d3e024b_4 x :=
  witness _ _
example : tests check_3c866d3e024b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当协助文化主管部门做好辖区内非物质文化遗产保护、保存工作。
乡镇和街道职责
-/
def check_21ca395ce06e_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助文化主管部门做好辖区内非物质文化遗产保护、保存工作", false⟩
theorem rule_21ca395ce06e_7 (xs : List Entry) :
    review check_21ca395ce06e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21ca395ce06e_7 x :=
  witness _ _
example : tests check_21ca395ce06e_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
