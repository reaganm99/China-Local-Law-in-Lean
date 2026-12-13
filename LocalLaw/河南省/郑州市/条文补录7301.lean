import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第二条（节选）　本条例所称农村财务管理是指村民委员会和村民小组的财务管理。
定义的属类与限定语核对
-/
def check_ca8aee5d1914_2 : Rule :=
  ⟨"农村财务管理", "村民委员会和村民小组", "财务管理", []⟩
theorem rule_ca8aee5d1914_2 (e : Evidence) :
    review check_ca8aee5d1914_2 e = .matched ↔ fits check_ca8aee5d1914_2 e :=
  matched_iff check_ca8aee5d1914_2 e
example : tests check_ca8aee5d1914_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第三条（节选）　本条例所称城市公共汽车客运，是指在市、县（市）、上街区人民政府确定的范围内，利用公共汽车（含电车）等交通工具，按照规定的路线、编号、站点、时间、收费标准运营，为公众提供基本出行服务的活动。
定义的属类与限定语核对
-/
def check_30f08d120002_3 : Rule :=
  ⟨"城市公共汽车客运", "在市、县（市）、上街区人民政府确定的范围内，利用公共汽车（含电车）等交通工具，按照规定的路线、编号、站点、时间、收费标准运营，为公众提供基本出行服务", "活动", []⟩
theorem rule_30f08d120002_3 (e : Evidence) :
    review check_30f08d120002_3 e = .matched ↔ fits check_30f08d120002_3 e :=
  matched_iff check_30f08d120002_3 e
example : tests check_30f08d120002_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第五十条（节选）　本条例所称绿线，是指城市各类绿地范围的控制线。
定义的属类与限定语核对
-/
def check_69f5f8104f3f_50 : Rule :=
  ⟨"绿线", "城市各类绿地范围", "控制线", []⟩
theorem rule_69f5f8104f3f_50 (e : Evidence) :
    review check_69f5f8104f3f_50 e = .matched ↔ fits check_69f5f8104f3f_50 e :=
  matched_iff check_69f5f8104f3f_50 e
example : tests check_69f5f8104f3f_50 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第二条（节选）　本条例所称教育督导，是指市、县（市、区）人民政府依法对本辖区内中等以下（含中等，下同）教育工作及其相关工作进行监督、检查、评估、指导的活动。
定义的属类与限定语核对
-/
def check_e4da6c259e93_2 : Rule :=
  ⟨"教育督导", "市、县（市、区）人民政府依法对本辖区内中等以下（含中等，下同）教育工作及其相关工作进行监督、检查、评估、指导", "活动", []⟩
theorem rule_e4da6c259e93_2 (e : Evidence) :
    review check_e4da6c259e93_2 e = .matched ↔ fits check_e4da6c259e93_2 e :=
  matched_iff check_e4da6c259e93_2 e
example : tests check_e4da6c259e93_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，践行社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_e743afd45c70_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，践行社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_e743afd45c70_3 (e : Evidence) :
    review check_e743afd45c70_3 e = .matched ↔ fits check_e743afd45c70_3 e :=
  matched_iff check_e743afd45c70_3 e
example : tests check_e743afd45c70_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第二条（节选）　本条例所称涉案物品价格鉴证，是指涉案物品价格鉴证机构接受司法机关、行政执法机关、仲裁机构的委托，对其办理的各类案件的涉案物品价值的价格进行评估、鉴定和认证的活动。
定义的属类与限定语核对
-/
def check_0db41c3d6b38_2 : Rule :=
  ⟨"涉案物品价格鉴证", "涉案物品价格鉴证机构接受司法机关、行政执法机关、仲裁机构的委托，对其办理的各类案件的涉案物品价值的价格进行评估、鉴定和认证", "活动", []⟩
theorem rule_0db41c3d6b38_2 (e : Evidence) :
    review check_0db41c3d6b38_2 e = .matched ↔ fits check_0db41c3d6b38_2 e :=
  matched_iff check_0db41c3d6b38_2 e
example : tests check_0db41c3d6b38_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第二条（节选）　本条例所称预防职务犯罪，是指对可能发生的国家工作人员贪污贿赂犯罪，国家机关工作人员渎职犯罪和利用职权侵犯公民人身权利、民主权利犯罪等职务犯罪进行防范的活动。
定义的属类与限定语核对
-/
def check_16219c7d61df_2 : Rule :=
  ⟨"预防职务犯罪", "对可能发生的国家工作人员贪污贿赂犯罪，国家机关工作人员渎职犯罪和利用职权侵犯公民人身权利、民主权利犯罪等职务犯罪进行防范", "活动", []⟩
theorem rule_16219c7d61df_2 (e : Evidence) :
    review check_16219c7d61df_2 e = .matched ↔ fits check_16219c7d61df_2 e :=
  matched_iff check_16219c7d61df_2 e
example : tests check_16219c7d61df_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
