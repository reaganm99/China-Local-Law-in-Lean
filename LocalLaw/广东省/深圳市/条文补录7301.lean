import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第三条（节选）　本条例所称的义工，是指出于奉献、友爱、互助和社会责任，经过登记，自愿、无偿地以自己的时间、技能等资源开展社会服务和公益活动的人员。
定义的属类与限定语核对
-/
def check_859ead5dff3e_3 : Rule :=
  ⟨"义工", "出于奉献、友爱、互助和社会责任，经过登记，自愿、无偿地以自己的时间、技能等资源开展社会服务和公益活动", "人员", []⟩
theorem rule_859ead5dff3e_3 (e : Evidence) :
    review check_859ead5dff3e_3 e = .matched ↔ fits check_859ead5dff3e_3 e :=
  matched_iff check_859ead5dff3e_3 e
example : tests check_859ead5dff3e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第三条（节选）　本条例所称听证，是指常委会及其有关部门在依法履行职责过程中，对有关事项作出决定前，按照本条例规定的程序，以听证会的形式收集信息、听取意见的活动。
定义的属类与限定语核对
-/
def check_4c4d338f2d56_3 : Rule :=
  ⟨"听证", "常委会及其有关部门在依法履行职责过程中，对有关事项作出决定前，按照本条例规定的程序，以听证会的形式收集信息、听取意见", "活动", []⟩
theorem rule_4c4d338f2d56_3 (e : Evidence) :
    review check_4c4d338f2d56_3 e = .matched ↔ fits check_4c4d338f2d56_3 e :=
  matched_iff check_4c4d338f2d56_3 e
example : tests check_4c4d338f2d56_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第十一条（节选）　本条例所称陈述人，是指参加听证会或者以其他形式提供与听证事项有关事实的人。
定义的属类与限定语核对
-/
def check_4c4d338f2d56_11 : Rule :=
  ⟨"陈述人", "参加听证会或者以其他形式提供与听证事项有关事实", "人", []⟩
theorem rule_4c4d338f2d56_11 (e : Evidence) :
    review check_4c4d338f2d56_11 e = .matched ↔ fits check_4c4d338f2d56_11 e :=
  matched_iff check_4c4d338f2d56_11 e
example : tests check_4c4d338f2d56_11 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第三条（节选）　本条例所称法律援助，是指由市、区人民政府设立的法律援助机构组织法律援助人员，依法为符合本条例规定条件的当事人提供无偿或者辅助性法律服务的活动。
定义的属类与限定语核对
-/
def check_f5ff2b8418a7_3 : Rule :=
  ⟨"法律援助", "由市、区人民政府设立的法律援助机构组织法律援助人员，依法为符合本条例规定条件的当事人提供无偿或者辅助性法律服务", "活动", []⟩
theorem rule_f5ff2b8418a7_3 (e : Evidence) :
    review check_f5ff2b8418a7_3 e = .matched ↔ fits check_f5ff2b8418a7_3 e :=
  matched_iff check_f5ff2b8418a7_3 e
example : tests check_f5ff2b8418a7_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第三条（节选）　本条例所称的价格鉴证，是指价格鉴证机构接受委托机关的委托，对价格不明或者价格难以确定的涉案物品，进行价格鉴定和认证的行为。
定义的属类与限定语核对
-/
def check_ea2de79a9e9e_3 : Rule :=
  ⟨"价格鉴证", "价格鉴证机构接受委托机关的委托，对价格不明或者价格难以确定的涉案物品，进行价格鉴定和认证", "行为", []⟩
theorem rule_ea2de79a9e9e_3 (e : Evidence) :
    review check_ea2de79a9e9e_3 e = .matched ↔ fits check_ea2de79a9e9e_3 e :=
  matched_iff check_ea2de79a9e9e_3 e
example : tests check_ea2de79a9e9e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第二条（节选）　本规定所称茅洲河流域，是指茅洲河干流及其支流形成的集水区域。
定义的属类与限定语核对
-/
def check_2a2904070819_2 : Rule :=
  ⟨"茅洲河流域", "茅洲河干流及其支流形成", "集水区域", []⟩
theorem rule_2a2904070819_2 (e : Evidence) :
    review check_2a2904070819_2 e = .matched ↔ fits check_2a2904070819_2 e :=
  matched_iff check_2a2904070819_2 e
example : tests check_2a2904070819_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
