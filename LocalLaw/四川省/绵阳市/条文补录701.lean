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

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当指导村（居）民委员会依法将农村人居环境治理有关内容纳入村规民约、居民公约，建立激励约束机制，组织、引导村（居）民参与农村人居环境治理。
乡镇和街道职责
-/
def check_6b618fdf92f3_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村（居）民委员会依法将农村人居环境治理有关内容纳入村规民约、居民公约，建立激励约束机制，组织、引导村（居）民参与农村人居环境治理", false⟩
theorem rule_6b618fdf92f3_6 (xs : List Entry) :
    review check_6b618fdf92f3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b618fdf92f3_6 x :=
  witness _ _
example : tests check_6b618fdf92f3_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第二十三条（节选）　乡（镇）人民政府、街道办事处应当根据实际需要，规范设置农村生活垃圾投放点。
乡镇和街道职责
-/
def check_6b618fdf92f3_23 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据实际需要，规范设置农村生活垃圾投放点", false⟩
theorem rule_6b618fdf92f3_23 (xs : List Entry) :
    review check_6b618fdf92f3_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b618fdf92f3_23 x :=
  witness _ _
example : tests check_6b618fdf92f3_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第三十条（节选）　乡（镇）人民政府、街道办事处应当推进村民聚居点、村级活动中心、乡村旅游景区等人口集中区域的公共厕所建设并建立管护机制。
乡镇和街道职责
-/
def check_6b618fdf92f3_30 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "推进村民聚居点、村级活动中心、乡村旅游景区等人口集中区域的公共厕所建设并建立管护机制", false⟩
theorem rule_6b618fdf92f3_30 (xs : List Entry) :
    review check_6b618fdf92f3_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b618fdf92f3_30 x :=
  witness _ _
example : tests check_6b618fdf92f3_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第三十四条（节选）　乡（镇）人民政府、街道办事处应当指导村（居）民开展秸秆科学还田，引导村（居）民有序回收、堆放和利用秸秆。
乡镇和街道职责
-/
def check_6b618fdf92f3_34 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村（居）民开展秸秆科学还田，引导村（居）民有序回收、堆放和利用秸秆", false⟩
theorem rule_6b618fdf92f3_34 (xs : List Entry) :
    review check_6b618fdf92f3_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b618fdf92f3_34 x :=
  witness _ _
example : tests check_6b618fdf92f3_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第四十二条（节选）　乡（镇）人民政府、街道办事处应当加强对宣传栏、广告牌、太阳能热水器、空调外机等设施设备设置和安装的指导，保持公共空间安全、有序、美观。
乡镇和街道职责
-/
def check_6b618fdf92f3_42 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对宣传栏、广告牌、太阳能热水器、空调外机等设施设备设置和安装的指导，保持公共空间安全、有序、美观", false⟩
theorem rule_6b618fdf92f3_42 (xs : List Entry) :
    review check_6b618fdf92f3_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b618fdf92f3_42 x :=
  witness _ _
example : tests check_6b618fdf92f3_42 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第四十五条（节选）　乡（镇）人民政府、街道办事处应当开展沟渠、坑塘等小微水体污水治理工作。
乡镇和街道职责
-/
def check_6b618fdf92f3_45 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "开展沟渠、坑塘等小微水体污水治理工作", false⟩
theorem rule_6b618fdf92f3_45 (xs : List Entry) :
    review check_6b618fdf92f3_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b618fdf92f3_45 x :=
  witness _ _
example : tests check_6b618fdf92f3_45 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第四十六条（节选）　乡（镇）人民政府、街道办事处应当定期组织开展重点区域场所病媒生物集中消杀，清除病媒生物孳生环境。
乡镇和街道职责
-/
def check_6b618fdf92f3_46 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "定期组织开展重点区域场所病媒生物集中消杀，清除病媒生物孳生环境", false⟩
theorem rule_6b618fdf92f3_46 (xs : List Entry) :
    review check_6b618fdf92f3_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b618fdf92f3_46 x :=
  witness _ _
example : tests check_6b618fdf92f3_46 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第四十七条（节选）　乡（镇）人民政府、街道办事处应当指导村（居）民委员会建立农村公共区域清扫保洁制度，根据实际和相关规定配备专（兼）职保洁员。
乡镇和街道职责
-/
def check_6b618fdf92f3_47 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村（居）民委员会建立农村公共区域清扫保洁制度，根据实际和相关规定配备专（兼）职保洁员", false⟩
theorem rule_6b618fdf92f3_47 (xs : List Entry) :
    review check_6b618fdf92f3_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b618fdf92f3_47 x :=
  witness _ _
example : tests check_6b618fdf92f3_47 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第四条（节选）　各级人民政府应当将历史建筑和历史文化街区的保护纳入国土空间规划。
各级职责
-/
def check_08d775fd3901_4 : Rule := ⟨.localLevels, "各级人民政府", "将历史建筑和历史文化街区的保护纳入国土空间规划", false⟩
theorem rule_08d775fd3901_4 (xs : List Entry) :
    review check_08d775fd3901_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08d775fd3901_4 x :=
  witness _ _
example : tests check_08d775fd3901_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第十六条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_08d775fd3901_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_08d775fd3901_16 (xs : List Entry) :
    review check_08d775fd3901_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08d775fd3901_16 x :=
  witness _ _
example : tests check_08d775fd3901_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第三十一条（节选）　任何单位或者个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_08d775fd3901_31 : Rule := ⟨.publicActors, "任何单位或者个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_08d775fd3901_31 (xs : List Entry) :
    review check_08d775fd3901_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08d775fd3901_31 x :=
  witness _ _
example : tests check_08d775fd3901_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第二十条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标识。
普遍禁止
-/
def check_c2bddb678f07_20 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标识", true⟩
theorem rule_c2bddb678f07_20 (xs : List Entry) :
    review check_c2bddb678f07_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2bddb678f07_20 x :=
  witness _ _
example : tests check_c2bddb678f07_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第二十九条（节选）　任何单位和个人不得将废弃汽车长期停放在城区道路、公共绿地、市政桥梁下、空置场地、居民小区等公共区域。
普遍禁止
-/
def check_cf3157517ad5_29 : Rule := ⟨.publicActors, "任何单位和个人", "将废弃汽车长期停放在城区道路、公共绿地、市政桥梁下、空置场地、居民小区等公共区域", true⟩
theorem rule_cf3157517ad5_29 (xs : List Entry) :
    review check_cf3157517ad5_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf3157517ad5_29 x :=
  witness _ _
example : tests check_cf3157517ad5_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第六条（节选）　村（居）民委员会应当加强文明行为宣传和引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_b44bda08991f_6 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传和引导，协助做好文明行为促进工作", false⟩
theorem rule_b44bda08991f_6 (xs : List Entry) :
    review check_b44bda08991f_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b44bda08991f_6 x :=
  witness _ _
example : tests check_b44bda08991f_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第二十三条（节选）　任何单位和个人不得损坏或者擅自移动、涂改、遮挡海绵城市设施警示标识标牌。
普遍禁止
-/
def check_660871b695af_23 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动、涂改、遮挡海绵城市设施警示标识标牌", true⟩
theorem rule_660871b695af_23 (xs : List Entry) :
    review check_660871b695af_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_660871b695af_23 x :=
  witness _ _
example : tests check_660871b695af_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依法履行社区治理职责。
乡镇和街道职责
-/
def check_e431ec3760cc_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法履行社区治理职责", false⟩
theorem rule_e431ec3760cc_4 (xs : List Entry) :
    review check_e431ec3760cc_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e431ec3760cc_4 x :=
  witness _ _
example : tests check_e431ec3760cc_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当指导、支持和帮助居民委员会培育社区社会组织、组建社区志愿服务队伍、协助培养社会工作者、发展社区慈善，支持、监督社会工作者和服务机构开展专业服务。
乡镇和街道职责
-/
def check_e431ec3760cc_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导、支持和帮助居民委员会培育社区社会组织、组建社区志愿服务队伍、协助培养社会工作者、发展社区慈善，支持、监督社会工作者和服务机构开展专业服务", false⟩
theorem rule_e431ec3760cc_6 (xs : List Entry) :
    review check_e431ec3760cc_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e431ec3760cc_6 x :=
  witness _ _
example : tests check_e431ec3760cc_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第十四条（节选）　乡镇人民政府、街道办事处应当按照地域面积、人口分布、产业布局、社会发展等因素，科学划分网格，合理配置工作力量，提升网格化治理效能。
乡镇和街道职责
-/
def check_e431ec3760cc_14 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照地域面积、人口分布、产业布局、社会发展等因素，科学划分网格，合理配置工作力量，提升网格化治理效能", false⟩
theorem rule_e431ec3760cc_14 (xs : List Entry) :
    review check_e431ec3760cc_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e431ec3760cc_14 x :=
  witness _ _
example : tests check_e431ec3760cc_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当建立健全基层突发事件应对机制，加强社区应急避难场所建设。
乡镇和街道职责
-/
def check_e431ec3760cc_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全基层突发事件应对机制，加强社区应急避难场所建设", false⟩
theorem rule_e431ec3760cc_18 (xs : List Entry) :
    review check_e431ec3760cc_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e431ec3760cc_18 x :=
  witness _ _
example : tests check_e431ec3760cc_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
