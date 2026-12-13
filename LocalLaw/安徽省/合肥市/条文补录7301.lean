import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第三条（节选）　本条例所称基本农田保护区，是指为对基本农田实行特殊保护而依据土地利用总体规划和依照法定程序确定的特定保护区域。
定义的属类与限定语核对
-/
def check_3f953737490f_3 : Rule :=
  ⟨"基本农田保护区", "为对基本农田实行特殊保护而依据土地利用总体规划和依照法定程序确定", "特定保护区域", []⟩
theorem rule_3f953737490f_3 (e : Evidence) :
    review check_3f953737490f_3 e = .matched ↔ fits check_3f953737490f_3 e :=
  matched_iff check_3f953737490f_3 e
example : tests check_3f953737490f_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第三条（节选）　本条例所称居家养老服务，是指以家庭为基础，城乡社区为依托，家庭提供基础服务，政府提供基本公共服务，企业事业单位和其他组织提供专业化服务，群众性自治组织和志愿者提供公益和互助服务，满足居家老年人养老需求的服务。
定义的属类与限定语核对
-/
def check_de787ca0874e_3 : Rule :=
  ⟨"居家养老服务", "以家庭为基础，城乡社区为依托，家庭提供基础服务，政府提供基本公共服务，企业事业单位和其他组织提供专业化服务，群众性自治组织和志愿者提供公益和互助服务，满足居家老年人养老需求", "服务", []⟩
theorem rule_de787ca0874e_3 (e : Evidence) :
    review check_de787ca0874e_3 e = .matched ↔ fits check_de787ca0874e_3 e :=
  matched_iff check_de787ca0874e_3 e
example : tests check_de787ca0874e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第四条（节选）　本条例所称志愿服务，是指志愿者和志愿服务组织自愿、无偿地帮助他人、服务社会、保护自然的公益性行为。
定义的属类与限定语核对
-/
def check_badc40058ed6_4 : Rule :=
  ⟨"志愿服务", "志愿者和志愿服务组织自愿、无偿地帮助他人、服务社会、保护自然", "公益性行为", []⟩
theorem rule_badc40058ed6_4 (e : Evidence) :
    review check_badc40058ed6_4 e = .matched ↔ fits check_badc40058ed6_4 e :=
  matched_iff check_badc40058ed6_4 e
example : tests check_badc40058ed6_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第三条（节选）　本条例所称绿色建筑，是指在建筑全寿命期限内，最大限度地节能、节水、节地、节材，保护环境和减少污染，为人们提供健康、适用、安全、高效的使用空间，与自然和谐共生的民用建筑。
定义的属类与限定语核对
-/
def check_70211215ceab_3 : Rule :=
  ⟨"绿色建筑", "在建筑全寿命期限内，最大限度地节能、节水、节地、节材，保护环境和减少污染，为人们提供健康、适用、安全、高效的使用空间，与自然和谐共生", "民用建筑", []⟩
theorem rule_70211215ceab_3 (e : Evidence) :
    review check_70211215ceab_3 e = .matched ↔ fits check_70211215ceab_3 e :=
  matched_iff check_70211215ceab_3 e
example : tests check_70211215ceab_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第六十七条（节选）　本条例所称高架道路是指与地面保持一定空间的道路和列入高架道路交通管理的地面连接道路。
定义的属类与限定语核对
-/
def check_c8b59d605363_67 : Rule :=
  ⟨"高架道路", "与地面保持一定空间的道路和列入高架道路交通管理", "地面连接道路", []⟩
theorem rule_c8b59d605363_67 (e : Evidence) :
    review check_c8b59d605363_67 e = .matched ↔ fits check_c8b59d605363_67 e :=
  matched_iff check_c8b59d605363_67 e
example : tests check_c8b59d605363_67 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
