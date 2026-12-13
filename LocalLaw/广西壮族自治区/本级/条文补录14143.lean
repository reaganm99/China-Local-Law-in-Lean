import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第三条（节选）　本条例所称体育场地是指专门供人们进行体育锻炼或者观赏运动竞技的场地；
术语与末尾属类同一对象核对
-/
def check_ad8573023733_3 : Rule :=
  ⟨"体育场地", "专门供人们进行体育锻炼或者观赏运动竞技", "场地", none⟩
theorem rule_ad8573023733_3 (e : Evidence) :
    positive (review check_ad8573023733_3 e) ↔ confirmed check_ad8573023733_3 e :=
  positive_iff check_ad8573023733_3 e
example : tests check_ad8573023733_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第三条（节选）　本条例所称合同格式条款是指提供格式条款的一方（以下称为合同提供方）为了重复使用而预先拟定，并在订立合同时未与对方协商的条款。
术语与末尾属类同一对象核对
-/
def check_27510068e21b_3 : Rule :=
  ⟨"合同格式条款", "提供格式条款的一方（以下称为合同提供方）为了重复使用而预先拟定，并在订立合同时未与对方协商", "条款", none⟩
theorem rule_27510068e21b_3 (e : Evidence) :
    positive (review check_27510068e21b_3 e) ↔ confirmed check_27510068e21b_3 e :=
  positive_iff check_27510068e21b_3 e
example : tests check_27510068e21b_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第二条（节选）　土地监察，是指自然资源行政主管部门依法对单位和个人在本行政区域内执行和遵守土地法律、法规情况进行监督检查，并对土地违法行为进行查处的行政执法活动。
术语与末尾属类同一对象核对
-/
def check_0955e979829f_2 : Rule :=
  ⟨"土地监察", "自然资源行政主管部门依法对单位和个人在本行政区域内执行和遵守土地法律、法规情况进行监督检查，并对土地违法行为进行查处", "行政执法活动", none⟩
theorem rule_0955e979829f_2 (e : Evidence) :
    positive (review check_0955e979829f_2 e) ↔ confirmed check_0955e979829f_2 e :=
  positive_iff check_0955e979829f_2 e
example : tests check_0955e979829f_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第三条（节选）　本条例所称城市管理综合执法，是指设区的市、县（市、区）人民政府城市管理综合执法部门依法集中行使有关行政主管部门在城市管理领域的行政处罚权以及与行政处罚权相关行政强制权的行为。
术语与末尾属类同一对象核对
-/
def check_168518b7c9d2_3 : Rule :=
  ⟨"城市管理综合执法", "设区的市、县（市、区）人民政府城市管理综合执法部门依法集中行使有关行政主管部门在城市管理领域的行政处罚权以及与行政处罚权相关行政强制权", "行为", none⟩
theorem rule_168518b7c9d2_3 (e : Evidence) :
    positive (review check_168518b7c9d2_3 e) ↔ confirmed check_168518b7c9d2_3 e :=
  positive_iff check_168518b7c9d2_3 e
example : tests check_168518b7c9d2_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第三条（节选）　（一）数据，是指任何以电子或者其他方式对信息的记录，包括公共数据和非公共数据。
释义及其明列示例核对
-/
def check_78b8edc354ce_3 : Rule :=
  ⟨"数据", "任何以电子或者其他方式对信息", "记录", some "公共数据和非公共数据"⟩
theorem rule_78b8edc354ce_3 (e : Evidence) :
    positive (review check_78b8edc354ce_3 e) ↔ confirmed check_78b8edc354ce_3 e :=
  positive_iff check_78b8edc354ce_3 e
example : tests check_78b8edc354ce_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第三十七条（节选）　公共数据开放，是指政务部门、公共服务组织依法向其他自然人、法人和非法人组织提供公共数据的公共服务行为。
术语与末尾属类同一对象核对
-/
def check_78b8edc354ce_37 : Rule :=
  ⟨"公共数据开放", "政务部门、公共服务组织依法向其他自然人、法人和非法人组织提供公共数据", "公共服务行为", none⟩
theorem rule_78b8edc354ce_37 (e : Evidence) :
    positive (review check_78b8edc354ce_37 e) ↔ confirmed check_78b8edc354ce_37 e :=
  positive_iff check_78b8edc354ce_37 e
example : tests check_78b8edc354ce_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第六十八条（节选）　（四）城市市区，是指城市规划区的建成区域。
分项释义同一对象核对
-/
def check_bb557d6e4999_68 : Rule :=
  ⟨"城市市区", "城市规划区", "建成区域", none⟩
theorem rule_bb557d6e4999_68 (e : Evidence) :
    positive (review check_bb557d6e4999_68 e) ↔ confirmed check_bb557d6e4999_68 e :=
  positive_iff check_bb557d6e4999_68 e
example : tests check_bb557d6e4999_68 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
