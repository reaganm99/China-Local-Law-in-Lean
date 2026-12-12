import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第三十一条（节选）　专门委员会审议地方性法规案时，应当召开专门委员会全体会议审议，
同一记录办理事项核对
-/
def check_0d01e7fd8e81_31 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "专门委员会全体会议审议"⟩
theorem rule_0d01e7fd8e81_31 (e : Evidence) :
    review check_0d01e7fd8e81_31 e = .matched ↔ backed check_0d01e7fd8e81_31 e :=
  matched_iff check_0d01e7fd8e81_31 e
example : tests check_0d01e7fd8e81_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第五十五条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_0d01e7fd8e81_55 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_0d01e7fd8e81_55 (e : Evidence) :
    review check_0d01e7fd8e81_55 e = .matched ↔ backed check_0d01e7fd8e81_55 e :=
  matched_iff check_0d01e7fd8e81_55 e
example : tests check_0d01e7fd8e81_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第二十一条（节选）　闲置土地和逾期三个月未开工建设的建设项目用地，土地使用权人和建设单位应当实施临时绿化，
同一记录办理事项核对
-/
def check_ff61b9dc1ac9_21 : Rule :=
  ⟨"闲置土地和逾期三个月未开工建设的建设项目用地，土地使用权人和建设单位应当", false, .actApply, "临时绿化"⟩
theorem rule_ff61b9dc1ac9_21 (e : Evidence) :
    review check_ff61b9dc1ac9_21 e = .matched ↔ backed check_ff61b9dc1ac9_21 e :=
  matched_iff check_ff61b9dc1ac9_21 e
example : tests check_ff61b9dc1ac9_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第三十条（节选）　交通运输、生态环境、城乡水务、农业农村、城市管理等主管部门应当建立日常巡查制度，
同一记录办理事项核对
-/
def check_461c8651c8b6_30 : Rule :=
  ⟨"交通运输、生态环境、城乡水务、农业农村、城市管理等主管部门应当", false, .actBuild, "日常巡查制度"⟩
theorem rule_461c8651c8b6_30 (e : Evidence) :
    review check_461c8651c8b6_30 e = .matched ↔ backed check_461c8651c8b6_30 e :=
  matched_iff check_461c8651c8b6_30 e
example : tests check_461c8651c8b6_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第六十五条（节选）　港口、码头、装卸站和船舶修造厂应当配备足够的船舶污染物、废弃物的接收设施。
同一记录办理事项核对
-/
def check_037a28b8c8f0_65 : Rule :=
  ⟨"港口、码头、装卸站和船舶修造厂应当", false, .actEquip, "足够的船舶污染物、废弃物的接收设施"⟩
theorem rule_037a28b8c8f0_65 (e : Evidence) :
    review check_037a28b8c8f0_65 e = .matched ↔ backed check_037a28b8c8f0_65 e :=
  matched_iff check_037a28b8c8f0_65 e
example : tests check_037a28b8c8f0_65 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第二十四条（节选）　市、县（市、区）人民政府水行政主管部门应当建立完善重点用水单位名录，
同一记录办理事项核对
-/
def check_3cd031aac6db_24 : Rule :=
  ⟨"市、县（市、区）人民政府水行政主管部门应当", false, .actBuild, "完善重点用水单位名录"⟩
theorem rule_3cd031aac6db_24 (e : Evidence) :
    review check_3cd031aac6db_24 e = .matched ↔ backed check_3cd031aac6db_24 e :=
  matched_iff check_3cd031aac6db_24 e
example : tests check_3cd031aac6db_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
