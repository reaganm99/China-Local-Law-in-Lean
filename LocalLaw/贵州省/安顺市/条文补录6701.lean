import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第十八条（节选）　需要建设发展成旅游景区的亚鲁王非物质文化遗产的遗迹、遗址、山体等场所，应当接受所在地人民政府非物质文化遗产主管部门及有关部门的指导和管理，
同一记录办理事项核对
-/
def check_4ffdf117a502_18 : Rule :=
  ⟨"需要建设发展成旅游景区的亚鲁王非物质文化遗产的遗迹、遗址、山体等场所，应当", false, .actUndergo, "所在地人民政府非物质文化遗产主管部门及有关部门的指导和管理"⟩
theorem rule_4ffdf117a502_18 (e : Evidence) :
    review check_4ffdf117a502_18 e = .matched ↔ backed check_4ffdf117a502_18 e :=
  matched_iff check_4ffdf117a502_18 e
example : tests check_4ffdf117a502_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第六十五条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_f014f29b09b3_65 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_f014f29b09b3_65 (e : Evidence) :
    review check_f014f29b09b3_65 e = .matched ↔ backed check_f014f29b09b3_65 e :=
  matched_iff check_f014f29b09b3_65 e
example : tests check_f014f29b09b3_65 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第三十条（节选）　县级以上精神文明建设工作指导机构和人民政府有关主管部门，应当建立不文明行为举报、投诉、查处机制，
同一记录办理事项核对
-/
def check_edc6d03ca419_30 : Rule :=
  ⟨"县级以上精神文明建设工作指导机构和人民政府有关主管部门，应当", false, .actBuild, "不文明行为举报、投诉、查处机制"⟩
theorem rule_edc6d03ca419_30 (e : Evidence) :
    review check_edc6d03ca419_30 e = .matched ↔ backed check_edc6d03ca419_30 e :=
  matched_iff check_edc6d03ca419_30 e
example : tests check_edc6d03ca419_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第二十八条（节选）　为了公共利益的需要，修建村寨内的水、电、路、村民休闲广场等基础设施或者公共场所，确需征收房屋的，在征得房屋所有权人和宅基地使用权人同意并依法安置、补偿后，可以实施征收。
同一记录可选事项核对
-/
def check_e20c5a812fd7_28 : Rule :=
  ⟨"为了公共利益的需要，修建村寨内的水、电、路、村民休闲广场等基础设施或者公共场所，确需征收房屋的，在征得房屋所有权人和宅基地使用权人同意并依法安置、补偿后，可以", true, .actApply, "征收"⟩
theorem rule_e20c5a812fd7_28 (e : Evidence) :
    review check_e20c5a812fd7_28 e = .matched ↔ backed check_e20c5a812fd7_28 e :=
  matched_iff check_e20c5a812fd7_28 e
example : tests check_e20c5a812fd7_28 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
