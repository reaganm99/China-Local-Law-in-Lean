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

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第二十五条（节选）　任何单位或者个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_58af7047817d_25 : Rule := ⟨.publicActors, "任何单位或者个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_58af7047817d_25 (xs : List Entry) :
    review check_58af7047817d_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58af7047817d_25 x :=
  witness _ _
example : tests check_58af7047817d_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第三十条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_58af7047817d_30 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_58af7047817d_30 (xs : List Entry) :
    review check_58af7047817d_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58af7047817d_30 x :=
  witness _ _
example : tests check_58af7047817d_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第七条（节选）　居（村）民委员会应当指导和协助业主大会成立、业主委员会选举和换届、物业管理委员会成立，协助指导和监督业主大会、业主委员会、物业管理委员会和物业服务企业依法履行职责，协助调解物业纠纷，协助和配合街道办事处（乡镇人民政府）开展物业管理其他相关工作。
村居委员会职责
-/
def check_fc821af5943a_7 : Rule := ⟨.committees, "居（村）民委员会", "指导和协助业主大会成立、业主委员会选举和换届、物业管理委员会成立，协助指导和监督业主大会、业主委员会、物业管理委员会和物业服务企业依法履行职责，协助调解物业纠纷，协助和配合街道办事处（乡镇人民政府）开展物业管理其他相关工作", false⟩
theorem rule_fc821af5943a_7 (xs : List Entry) :
    review check_fc821af5943a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc821af5943a_7 x :=
  witness _ _
example : tests check_fc821af5943a_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第二十三条（节选）　任何单位和个人不得擅自实施迁移、拆除以及其他影响城市照明设施正常运行的行为。
普遍禁止
-/
def check_ba2e2f132241_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自实施迁移、拆除以及其他影响城市照明设施正常运行的行为", true⟩
theorem rule_ba2e2f132241_23 (xs : List Entry) :
    review check_ba2e2f132241_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba2e2f132241_23 x :=
  witness _ _
example : tests check_ba2e2f132241_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第二十一条（节选）　任何单位和个人都不得擅自改变城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被。
普遍禁止
-/
def check_cf94f0279985_21 : Rule := ⟨.publicActors, "任何单位和个人都", "擅自改变城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被", true⟩
theorem rule_cf94f0279985_21 (xs : List Entry) :
    review check_cf94f0279985_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf94f0279985_21 x :=
  witness _ _
example : tests check_cf94f0279985_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本辖区内居家养老服务工作，加强居家养老服务设施的运营管理，落实居家养老服务政策，确定专人负责居家养老服务日常工作，监督、指导村民委员会、居民委员会、企业事业单位、社会组织和个人依法开展居家养老服务工作。
乡镇和街道职责
-/
def check_6008dd937911_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内居家养老服务工作，加强居家养老服务设施的运营管理，落实居家养老服务政策，确定专人负责居家养老服务日常工作，监督、指导村民委员会、居民委员会、企业事业单位、社会组织和个人依法开展居家养老服务工作", false⟩
theorem rule_6008dd937911_4 (xs : List Entry) :
    review check_6008dd937911_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6008dd937911_4 x :=
  witness _ _
example : tests check_6008dd937911_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当加强农村养老服务设施建设。
乡镇和街道职责
-/
def check_6008dd937911_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强农村养老服务设施建设", false⟩
theorem rule_6008dd937911_12 (xs : List Entry) :
    review check_6008dd937911_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6008dd937911_12 x :=
  witness _ _
example : tests check_6008dd937911_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当建立健全居家老年人信息统计、探访关爱服务机制，及时掌握本辖区内居家老年人生活状况、家庭赡养责任落实等情况，提供相应援助，定期向高龄、独居、空巢、留守、失能、残疾、计划生育特殊家庭等特殊困难老年人开展探访关爱服务。
乡镇和街道职责
-/
def check_6008dd937911_16 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全居家老年人信息统计、探访关爱服务机制，及时掌握本辖区内居家老年人生活状况、家庭赡养责任落实等情况，提供相应援助，定期向高龄、独居、空巢、留守、失能、残疾、计划生育特殊家庭等特殊困难老年人开展探访关爱服务", false⟩
theorem rule_6008dd937911_16 (xs : List Entry) :
    review check_6008dd937911_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6008dd937911_16 x :=
  witness _ _
example : tests check_6008dd937911_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责和精神文明建设工作要求，做好文明行为促进工作。
乡镇和街道职责
-/
def check_6f4199595f01_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责和精神文明建设工作要求，做好文明行为促进工作", false⟩
theorem rule_6f4199595f01_5 (xs : List Entry) :
    review check_6f4199595f01_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f4199595f01_5 x :=
  witness _ _
example : tests check_6f4199595f01_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合有关部门做好本行政区域内促进旅游业发展相关工作。
乡镇和街道职责
-/
def check_a488190405c7_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合有关部门做好本行政区域内促进旅游业发展相关工作", false⟩
theorem rule_a488190405c7_4 (xs : List Entry) :
    review check_a488190405c7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a488190405c7_4 x :=
  witness _ _
example : tests check_a488190405c7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当组织群众做好湿地保护相关工作，开展日常巡查，实行湿地管护网格化，村（居）民委员会予以协助。
乡镇和街道职责
-/
def check_3268dfc660fc_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织群众做好湿地保护相关工作，开展日常巡查，实行湿地管护网格化，村（居）民委员会予以协助", false⟩
theorem rule_3268dfc660fc_3 (xs : List Entry) :
    review check_3268dfc660fc_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3268dfc660fc_3 x :=
  witness _ _
example : tests check_3268dfc660fc_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第十四条（节选）　任何单位和个人不得擅自改变、移动或者破坏湿地保护标志。
普遍禁止
-/
def check_3268dfc660fc_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变、移动或者破坏湿地保护标志", true⟩
theorem rule_3268dfc660fc_14 (xs : List Entry) :
    review check_3268dfc660fc_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3268dfc660fc_14 x :=
  witness _ _
example : tests check_3268dfc660fc_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
