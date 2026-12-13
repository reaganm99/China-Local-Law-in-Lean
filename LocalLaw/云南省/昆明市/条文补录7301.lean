import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第三条（节选）　本条例所称的公共汽车客运，是指利用符合国家或者地方标准的载客汽车，在本市行政区域内按照规定的编码、线路、站点、时间和收费服务标准运载乘客的运营活动。
定义的属类与限定语核对
-/
def check_d63762267307_3 : Rule :=
  ⟨"公共汽车客运", "利用符合国家或者地方标准的载客汽车，在本市行政区域内按照规定的编码、线路、站点、时间和收费服务标准运载乘客", "运营活动", []⟩
theorem rule_d63762267307_3 (e : Evidence) :
    review check_d63762267307_3 e = .matched ↔ fits check_d63762267307_3 e :=
  matched_iff check_d63762267307_3 e
example : tests check_d63762267307_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第四十八条（节选）　本条例所称克扣工资，是指用人单位无本条例第十六条、第二十八条规定的理由扣减劳动者应得工资的行为。
定义的属类与限定语核对
-/
def check_3aa9a383fe68_48 : Rule :=
  ⟨"克扣工资", "用人单位无本条例第十六条、第二十八条规定的理由扣减劳动者应得工资", "行为", []⟩
theorem rule_3aa9a383fe68_48 (e : Evidence) :
    review check_3aa9a383fe68_48 e = .matched ↔ fits check_3aa9a383fe68_48 e :=
  matched_iff check_3aa9a383fe68_48 e
example : tests check_3aa9a383fe68_48 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第三条（节选）　本条例所称志愿服务，是指志愿者组织和志愿者自愿、无偿地服务社会和帮助他人的公益性活动。
定义的属类与限定语核对
-/
def check_1c29325dfb70_3 : Rule :=
  ⟨"志愿服务", "志愿者组织和志愿者自愿、无偿地服务社会和帮助他人", "公益性活动", []⟩
theorem rule_1c29325dfb70_3 (e : Evidence) :
    review check_1c29325dfb70_3 e = .matched ↔ fits check_1c29325dfb70_3 e :=
  matched_iff check_1c29325dfb70_3 e
example : tests check_1c29325dfb70_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
