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

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第三十七条（节选）　县级以上人民政府应当建立保障性住房物业费补偿机制，制定并落实补贴政策。
县级以上职责
-/
def check_e2d60c21cc54_37 : Rule := ⟨.countyUp, "县级以上人民政府", "建立保障性住房物业费补偿机制，制定并落实补贴政策", false⟩
theorem rule_e2d60c21cc54_37 (xs : List Entry) :
    review check_e2d60c21cc54_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2d60c21cc54_37 x :=
  witness _ _
example : tests check_e2d60c21cc54_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第十四条（节选）　任何单位和个人不得违反设计方案移植、更换城区重点绿地范围内的植被。
普遍禁止
-/
def check_b0a44e93ee50_14 : Rule := ⟨.publicActors, "任何单位和个人", "违反设计方案移植、更换城区重点绿地范围内的植被", true⟩
theorem rule_b0a44e93ee50_14 (xs : List Entry) :
    review check_b0a44e93ee50_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b0a44e93ee50_14 x :=
  witness _ _
example : tests check_b0a44e93ee50_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第六条（节选）　县级以上人民政府应当将水环境质量状况、饮用水水源地保护、水功能区水质、地表水考核断面水质、重点水污染物总量控制、生态流量等纳入目标考核内容。
县级以上职责
-/
def check_5322ac292f95_6 : Rule := ⟨.countyUp, "县级以上人民政府", "将水环境质量状况、饮用水水源地保护、水功能区水质、地表水考核断面水质、重点水污染物总量控制、生态流量等纳入目标考核内容", false⟩
theorem rule_5322ac292f95_6 (xs : List Entry) :
    review check_5322ac292f95_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5322ac292f95_6 x :=
  witness _ _
example : tests check_5322ac292f95_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第二十二条（节选）　任何单位和个人不得损坏或者擅自移动海绵城市设施的警示标识标牌。
普遍禁止
-/
def check_1c53010df2f2_22 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动海绵城市设施的警示标识标牌", true⟩
theorem rule_1c53010df2f2_22 (xs : List Entry) :
    review check_1c53010df2f2_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c53010df2f2_22 x :=
  witness _ _
example : tests check_1c53010df2f2_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第十三条（节选）　任何单位或者个人不得伪造、变造、挪用或者使用伪造、变造的电动自行车号牌、行驶证。
普遍禁止
-/
def check_86e94c4effaf_13 : Rule := ⟨.publicActors, "任何单位或者个人", "伪造、变造、挪用或者使用伪造、变造的电动自行车号牌、行驶证", true⟩
theorem rule_86e94c4effaf_13 (xs : List Entry) :
    review check_86e94c4effaf_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86e94c4effaf_13 x :=
  witness _ _
example : tests check_86e94c4effaf_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当会同县级人民政府文化主管等相关部门做好非物质文化遗产保护工作。
乡镇和街道职责
-/
def check_66c0ca4d7260_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "会同县级人民政府文化主管等相关部门做好非物质文化遗产保护工作", false⟩
theorem rule_66c0ca4d7260_5 (xs : List Entry) :
    review check_66c0ca4d7260_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66c0ca4d7260_5 x :=
  witness _ _
example : tests check_66c0ca4d7260_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第十七条（节选）　任何单位和个人不得冒用非物质文化遗产代表性项目的代表性传承人、保护单位的名义开展活动。
普遍禁止
-/
def check_66c0ca4d7260_17 : Rule := ⟨.publicActors, "任何单位和个人", "冒用非物质文化遗产代表性项目的代表性传承人、保护单位的名义开展活动", true⟩
theorem rule_66c0ca4d7260_17 (xs : List Entry) :
    review check_66c0ca4d7260_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66c0ca4d7260_17 x :=
  witness _ _
example : tests check_66c0ca4d7260_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第十九条（节选）　县级以上人民政府应当按照有关规定对高龄或者经济困难的代表性传承人发放生活补贴。
县级以上职责
-/
def check_66c0ca4d7260_19 : Rule := ⟨.countyUp, "县级以上人民政府", "按照有关规定对高龄或者经济困难的代表性传承人发放生活补贴", false⟩
theorem rule_66c0ca4d7260_19 (xs : List Entry) :
    review check_66c0ca4d7260_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66c0ca4d7260_19 x :=
  witness _ _
example : tests check_66c0ca4d7260_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
