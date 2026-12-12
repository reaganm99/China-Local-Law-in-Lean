import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第二十条（节选）　对石油、煤炭、化工、电力、有色金属、建材、矿山开采、钢铁、平板玻璃等企业生产过程中排放粉尘、硫化物和氮氧化物的，应当采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施。
条件履责分支核对
-/
def check_6706978b09b5_20 : Rule := ⟨"对石油、煤炭、化工、电力、有色金属、建材、矿山开采、钢铁、平板玻璃等企业生产过程中排放粉尘、硫化物和氮氧化物的", .caseFact, "", .duty, "采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施"⟩
theorem rule_6706978b09b5_20 (e : Evidence) :
    favorable (review check_6706978b09b5_20 e) ↔ supported check_6706978b09b5_20 e :=
  review_iff check_6706978b09b5_20 e
example : tests check_6706978b09b5_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第二十三条（节选）　经维修或者采用污染控制技术后，大气污染物排放仍不符合国家排放标准的，应当依法强制报废。
条件履责分支核对
-/
def check_6706978b09b5_23 : Rule := ⟨"经维修或者采用污染控制技术后，大气污染物排放仍不符合国家排放标准的", .caseFact, "", .duty, "依法强制报废"⟩
theorem rule_6706978b09b5_23 (e : Evidence) :
    favorable (review check_6706978b09b5_23 e) ↔ supported check_6706978b09b5_23 e :=
  review_iff check_6706978b09b5_23 e
example : tests check_6706978b09b5_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第二十二条（节选）　在山体保护范围内，开采矿产资源或者进行其他工程建设的，应当编制并向有批准权的机关提供包括地质环境监测、地质灾害治理、水土保持、生态修复以及修复期限等内容的修复治理方案。
条件履责分支核对
-/
def check_1f33dbecf7bf_22 : Rule := ⟨"在山体保护范围内，开采矿产资源或者进行其他工程建设的", .caseFact, "", .duty, "编制并向有批准权的机关提供包括地质环境监测、地质灾害治理、水土保持、生态修复以及修复期限等内容的修复治理方案"⟩
theorem rule_1f33dbecf7bf_22 (e : Evidence) :
    favorable (review check_1f33dbecf7bf_22 e) ↔ supported check_1f33dbecf7bf_22 e :=
  review_iff check_1f33dbecf7bf_22 e
example : tests check_1f33dbecf7bf_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
