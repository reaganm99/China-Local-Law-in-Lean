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

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第六条（节选）　各级人民政府应当鼓励和支持入海河流污染防治领域科学技术的研究和应用，提高入海河流污染防治的精细化、智能化水平。
各级职责
-/
def check_81b68c1c9d14_6 : Rule := ⟨.localLevels, "各级人民政府", "鼓励和支持入海河流污染防治领域科学技术的研究和应用，提高入海河流污染防治的精细化、智能化水平", false⟩
theorem rule_81b68c1c9d14_6 (xs : List Entry) :
    review check_81b68c1c9d14_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81b68c1c9d14_6 x :=
  witness _ _
example : tests check_81b68c1c9d14_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第十七条（节选）　各级人民政府应当有计划地采取控源截污、垃圾清理、清淤疏浚、水生态修复等措施进行综合整治，消除乡村黑臭水体。
各级职责
-/
def check_81b68c1c9d14_17 : Rule := ⟨.localLevels, "各级人民政府", "有计划地采取控源截污、垃圾清理、清淤疏浚、水生态修复等措施进行综合整治，消除乡村黑臭水体", false⟩
theorem rule_81b68c1c9d14_17 (xs : List Entry) :
    review check_81b68c1c9d14_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81b68c1c9d14_17 x :=
  witness _ _
example : tests check_81b68c1c9d14_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当将养犬管理工作纳入基层网格化管理体系，协调处理养犬纠纷，做好所辖区域范围内依法文明科学养犬的宣传教育。
乡镇和街道职责
-/
def check_f0827efcffa1_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将养犬管理工作纳入基层网格化管理体系，协调处理养犬纠纷，做好所辖区域范围内依法文明科学养犬的宣传教育", false⟩
theorem rule_f0827efcffa1_6 (xs : List Entry) :
    review check_f0827efcffa1_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0827efcffa1_6 x :=
  witness _ _
example : tests check_f0827efcffa1_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第五条（节选）　居民委员会、村民委员会应当协助城镇排水与污水处理主管部门、镇人民政府、街道办事处做好城镇排水与污水处理相关工作。
村居委员会职责
-/
def check_fad214dbd945_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助城镇排水与污水处理主管部门、镇人民政府、街道办事处做好城镇排水与污水处理相关工作", false⟩
theorem rule_fad214dbd945_5 (xs : List Entry) :
    review check_fad214dbd945_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fad214dbd945_5 x :=
  witness _ _
example : tests check_fad214dbd945_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第二十四条（节选）　任何单位和个人不得占用公共停车场（位）、城市道路或者其他公共场地停放长期闲置不用的车辆。
普遍禁止
-/
def check_8187ee855d7d_24 : Rule := ⟨.publicActors, "任何单位和个人", "占用公共停车场（位）、城市道路或者其他公共场地停放长期闲置不用的车辆", true⟩
theorem rule_8187ee855d7d_24 (xs : List Entry) :
    review check_8187ee855d7d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8187ee855d7d_24 x :=
  witness _ _
example : tests check_8187ee855d7d_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第三十条（节选）　任何单位和个人不得在道路两侧和其他公共区域露天烧烤食品。
普遍禁止
-/
def check_8187ee855d7d_30 : Rule := ⟨.publicActors, "任何单位和个人", "在道路两侧和其他公共区域露天烧烤食品", true⟩
theorem rule_8187ee855d7d_30 (xs : List Entry) :
    review check_8187ee855d7d_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8187ee855d7d_30 x :=
  witness _ _
example : tests check_8187ee855d7d_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照上级人民政府以及有关部门的要求，负责本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_c340d8a07de7_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照上级人民政府以及有关部门的要求，负责本辖区内的文明行为促进工作", false⟩
theorem rule_c340d8a07de7_6 (xs : List Entry) :
    review check_c340d8a07de7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c340d8a07de7_6 x :=
  witness _ _
example : tests check_c340d8a07de7_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当配合做好旅游文明宣传、秩序维护、安全应急、纠纷处理等相关工作。
乡镇和街道职责
-/
def check_c815a808ddc9_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合做好旅游文明宣传、秩序维护、安全应急、纠纷处理等相关工作", false⟩
theorem rule_c815a808ddc9_4 (xs : List Entry) :
    review check_c815a808ddc9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c815a808ddc9_4 x :=
  witness _ _
example : tests check_c815a808ddc9_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第六条（节选）　任何单位和个人都应当积极参加爱国卫生活动，开展和接受健康教育，爱护公共卫生设施，维护公共环境卫生，遵守社会卫生规范。
普遍义务
-/
def check_56ab34e53f30_6 : Rule := ⟨.publicActors, "任何单位和个人都", "积极参加爱国卫生活动，开展和接受健康教育，爱护公共卫生设施，维护公共环境卫生，遵守社会卫生规范", false⟩
theorem rule_56ab34e53f30_6 (xs : List Entry) :
    review check_56ab34e53f30_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56ab34e53f30_6 x :=
  witness _ _
example : tests check_56ab34e53f30_6 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第二十五条（节选）　乡（镇）人民政府、街道办事处应当按照市、县（区）爱卫会的部署，组织辖区单位和居（村）民开展病媒生物消杀和孳生场所治理活动。
乡镇和街道职责
-/
def check_56ab34e53f30_25 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照市、县（区）爱卫会的部署，组织辖区单位和居（村）民开展病媒生物消杀和孳生场所治理活动", false⟩
theorem rule_56ab34e53f30_25 (xs : List Entry) :
    review check_56ab34e53f30_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56ab34e53f30_25 x :=
  witness _ _
example : tests check_56ab34e53f30_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门做好电力设施保护工作。
乡镇和街道职责
-/
def check_c52397c7c526_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门做好电力设施保护工作", false⟩
theorem rule_c52397c7c526_4 (xs : List Entry) :
    review check_c52397c7c526_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c52397c7c526_4 x :=
  witness _ _
example : tests check_c52397c7c526_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第十一条（节选）　任何单位和个人不得擅自移动、拆除、损毁长城保护标志、警示标志。
普遍禁止
-/
def check_c9e49466a76d_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、拆除、损毁长城保护标志、警示标志", true⟩
theorem rule_c9e49466a76d_11 (xs : List Entry) :
    review check_c9e49466a76d_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9e49466a76d_11 x :=
  witness _ _
example : tests check_c9e49466a76d_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照各自职责做好辖区内餐厨废弃物的相关监督管理工作。
乡镇和街道职责
-/
def check_20ee58507ca0_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照各自职责做好辖区内餐厨废弃物的相关监督管理工作", false⟩
theorem rule_20ee58507ca0_5 (xs : List Entry) :
    review check_20ee58507ca0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20ee58507ca0_5 x :=
  witness _ _
example : tests check_20ee58507ca0_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当履行辖区内饮用水水源地保护的相关职责，组织开展饮用水水源地保护巡查及宣传教育等工作。
乡镇和街道职责
-/
def check_52659eff2075_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "履行辖区内饮用水水源地保护的相关职责，组织开展饮用水水源地保护巡查及宣传教育等工作", false⟩
theorem rule_52659eff2075_4 (xs : List Entry) :
    review check_52659eff2075_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52659eff2075_4 x :=
  witness _ _
example : tests check_52659eff2075_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第十六条（节选）　任何单位和个人不得损毁或者擅自移动饮用水水源保护区隔离防护设施。
普遍禁止
-/
def check_52659eff2075_16 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者擅自移动饮用水水源保护区隔离防护设施", true⟩
theorem rule_52659eff2075_16 (xs : List Entry) :
    review check_52659eff2075_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52659eff2075_16 x :=
  witness _ _
example : tests check_52659eff2075_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
