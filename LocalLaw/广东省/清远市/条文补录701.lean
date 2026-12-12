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

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第八条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁传统村落保护标志牌。
普遍禁止
-/
def check_67f62a34b363_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁传统村落保护标志牌", true⟩
theorem rule_67f62a34b363_8 (xs : List Entry) :
    review check_67f62a34b363_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67f62a34b363_8 x :=
  witness _ _
example : tests check_67f62a34b363_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第十四条（节选）　任何单位和个人不得擅自拆除、迁移列入保护名录的传统风貌建筑。
普遍禁止
-/
def check_67f62a34b363_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、迁移列入保护名录的传统风貌建筑", true⟩
theorem rule_67f62a34b363_14 (xs : List Entry) :
    review check_67f62a34b363_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67f62a34b363_14 x :=
  witness _ _
example : tests check_67f62a34b363_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第三十六条（节选）　任何单位和个人不得对网格员、信息员及其近亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害、侵犯隐私等行为。
普遍禁止
-/
def check_8b3dcc4daedd_36 : Rule := ⟨.publicActors, "任何单位和个人", "对网格员、信息员及其近亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害、侵犯隐私等行为", true⟩
theorem rule_8b3dcc4daedd_36 (xs : List Entry) :
    review check_8b3dcc4daedd_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b3dcc4daedd_36 x :=
  witness _ _
example : tests check_8b3dcc4daedd_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第四条（节选）　居民委员会、村民委员会应当协助人民政府及其相关部门做好生活垃圾管理工作，推动将生活垃圾投放、清扫、收集等内容纳入居民公约或者村规民约。
村居委员会职责
-/
def check_6192db53dcf2_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助人民政府及其相关部门做好生活垃圾管理工作，推动将生活垃圾投放、清扫、收集等内容纳入居民公约或者村规民约", false⟩
theorem rule_6192db53dcf2_4 (xs : List Entry) :
    review check_6192db53dcf2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6192db53dcf2_4 x :=
  witness _ _
example : tests check_6192db53dcf2_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第二十二条（节选）　任何单位和个人不得阻挠或者妨碍生活垃圾投放、收集、运输、处理设施设备的建设和正常运行。
普遍禁止
-/
def check_6192db53dcf2_22 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠或者妨碍生活垃圾投放、收集、运输、处理设施设备的建设和正常运行", true⟩
theorem rule_6192db53dcf2_22 (xs : List Entry) :
    review check_6192db53dcf2_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6192db53dcf2_22 x :=
  witness _ _
example : tests check_6192db53dcf2_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当按照县（市、区）精神文明建设指导机构的要求，推进本辖区文明行为促进具体工作落实。
乡镇和街道职责
-/
def check_d5f9d5512713_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县（市、区）精神文明建设指导机构的要求，推进本辖区文明行为促进具体工作落实", false⟩
theorem rule_d5f9d5512713_11 (xs : List Entry) :
    review check_d5f9d5512713_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5f9d5512713_11 x :=
  witness _ _
example : tests check_d5f9d5512713_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当加强气象服务和应急管理能力建设，推动乡镇（街道）气象服务站建设。
乡镇和街道职责
-/
def check_c983fd148268_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强气象服务和应急管理能力建设，推动乡镇（街道）气象服务站建设", false⟩
theorem rule_c983fd148268_8 (xs : List Entry) :
    review check_c983fd148268_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c983fd148268_8 x :=
  witness _ _
example : tests check_c983fd148268_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当指导和支持村民委员会、居民委员会协助做好应急物资的储备工作。
乡镇和街道职责
-/
def check_c983fd148268_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导和支持村民委员会、居民委员会协助做好应急物资的储备工作", false⟩
theorem rule_c983fd148268_10 (xs : List Entry) :
    review check_c983fd148268_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c983fd148268_10 x :=
  witness _ _
example : tests check_c983fd148268_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当明确有关单位、人员负责非物质文化遗产保护工作。
乡镇和街道职责
-/
def check_c8746c05a9b6_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确有关单位、人员负责非物质文化遗产保护工作", false⟩
theorem rule_c8746c05a9b6_4 (xs : List Entry) :
    review check_c8746c05a9b6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8746c05a9b6_4 x :=
  witness _ _
example : tests check_c8746c05a9b6_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第四条（节选）　县级以上人民政府应当将饮用水源水质保护纳入国民经济和社会发展规划、城乡规划、土地利用总体规划，合理安排本行政区域内的供水布局。
县级以上职责
-/
def check_7cddae4f5473_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将饮用水源水质保护纳入国民经济和社会发展规划、城乡规划、土地利用总体规划，合理安排本行政区域内的供水布局", false⟩
theorem rule_7cddae4f5473_4 (xs : List Entry) :
    review check_7cddae4f5473_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7cddae4f5473_4 x :=
  witness _ _
example : tests check_7cddae4f5473_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第十条（节选）　县级以上人民政府应当对在饮用水源水质保护工作中做出显著成绩的单位和个人给予表彰和奖励。
县级以上职责
-/
def check_7cddae4f5473_10 : Rule := ⟨.countyUp, "县级以上人民政府", "对在饮用水源水质保护工作中做出显著成绩的单位和个人给予表彰和奖励", false⟩
theorem rule_7cddae4f5473_10 (xs : List Entry) :
    review check_7cddae4f5473_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7cddae4f5473_10 x :=
  witness _ _
example : tests check_7cddae4f5473_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
