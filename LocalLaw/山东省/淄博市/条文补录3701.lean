import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第五十九条（节选）　职工董事、职工监事不履行职责或者有严重过错，经五分之一以上的职工代表联名提议或者经过职工代表大会民主评议，全体职工代表过半数同意或者评议不称职的，应当予以罢免；
条件履责分支核对
-/
def check_450c1c9ee4cc_59 : Rule := ⟨"职工董事、职工监事不履行职责或者有严重过错，经五分之一以上的职工代表联名提议或者经过职工代表大会民主评议，全体职工代表过半数同意或者评议不称职的", .caseFact, "", .duty, "予以罢免"⟩
theorem rule_450c1c9ee4cc_59 (e : Evidence) :
    favorable (review check_450c1c9ee4cc_59 e) ↔ supported check_450c1c9ee4cc_59 e :=
  review_iff check_450c1c9ee4cc_59 e
example : tests check_450c1c9ee4cc_59 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第十二条（节选）　建设信息网络基础设施，需要在建筑物上附挂线路或者设置小型无线设备等通信设施的，应当保障建筑物产权人或者其他权利人的合法权益。
条件履责分支核对
-/
def check_a29dac7b1305_12 : Rule := ⟨"建设信息网络基础设施，需要在建筑物上附挂线路或者设置小型无线设备等通信设施的", .caseFact, "", .duty, "保障建筑物产权人或者其他权利人的合法权益"⟩
theorem rule_a29dac7b1305_12 (e : Evidence) :
    favorable (review check_a29dac7b1305_12 e) ↔ supported check_a29dac7b1305_12 e :=
  review_iff check_a29dac7b1305_12 e
example : tests check_a29dac7b1305_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第十五条（节选）　建设项目绿化工程设计方案，按照基本建设程序审批时，应当有城市绿化行政主管部门参加审查。
当时履责分支核对
-/
def check_367c357a3d58_15 : Rule := ⟨"建设项目绿化工程设计方案，按照基本建设程序审批时", .atEvent, "", .duty, "有城市绿化行政主管部门参加审查"⟩
theorem rule_367c357a3d58_15 (e : Evidence) :
    favorable (review check_367c357a3d58_15 e) ↔ supported check_367c357a3d58_15 e :=
  review_iff check_367c357a3d58_15 e
example : tests check_367c357a3d58_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第十三条（节选）　用于房地产开发的国有建设用地使用权出让或者划拨前，市、区县人民政府应当组织发展改革、财政、自然资源和规划、住房城乡建设、水利、文化和旅游、信息通信等部门以及供水、供电、供气、供暖、通信、有线电视等专业经营单位，确定开发项目用地的道路、供水、供电、供气、供暖、通信、有线电视等城市配套基础设施的建设内容、建设主体、建设时序，作为国有建设用地使用权出让或者划拨的依据。
事前履责分支核对
-/
def check_a18af50f8859_13 : Rule := ⟨"用于房地产开发的国有建设用地使用权出让或者划拨前", .before, "市、区县人民政府", .duty, "组织发展改革、财政、自然资源和规划、住房城乡建设、水利、文化和旅游、信息通信等部门以及供水、供电、供气、供暖、通信、有线电视等专业经营单位，确定开发项目用地的道路、供水、供电、供气、供暖、通信、有线电视等城市配套基础设施的建设内容、建设主体、建设时序，作为国有建设用地使用权出让或者划拨的依据"⟩
theorem rule_a18af50f8859_13 (e : Evidence) :
    favorable (review check_a18af50f8859_13 e) ↔ supported check_a18af50f8859_13 e :=
  review_iff check_a18af50f8859_13 e
example : tests check_a18af50f8859_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第十六条（节选）　水土保持方案实施过程中，水土保持措施需要作出重大变更的，应当经原审批部门批准。
条件履责分支核对
-/
def check_24f50eb6686a_16 : Rule := ⟨"水土保持方案实施过程中，水土保持措施需要作出重大变更的", .caseFact, "", .duty, "经原审批部门批准"⟩
theorem rule_24f50eb6686a_16 (e : Evidence) :
    favorable (review check_24f50eb6686a_16 e) ↔ supported check_24f50eb6686a_16 e :=
  review_iff check_24f50eb6686a_16 e
example : tests check_24f50eb6686a_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第二十三条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设经营活动，损坏水土保持设施、地貌植被，使原有水土保持功能丧失或者降低的，应当缴纳水土保持补偿费。
条件履责分支核对
-/
def check_24f50eb6686a_23 : Rule := ⟨"在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设经营活动，损坏水土保持设施、地貌植被，使原有水土保持功能丧失或者降低的", .caseFact, "", .duty, "缴纳水土保持补偿费"⟩
theorem rule_24f50eb6686a_23 (e : Evidence) :
    favorable (review check_24f50eb6686a_23 e) ↔ supported check_24f50eb6686a_23 e :=
  review_iff check_24f50eb6686a_23 e
example : tests check_24f50eb6686a_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第七条（节选）　油气企业进行石油、天然气资源勘探、开采前，应当持国务院地质矿产主管部门颁发的勘查、采矿许可证和有关资料，到当地油区管理部门备案。
事前履责分支核对
-/
def check_cf3ea7570375_7 : Rule := ⟨"油气企业进行石油、天然气资源勘探、开采前", .before, "", .duty, "持国务院地质矿产主管部门颁发的勘查、采矿许可证和有关资料，到当地油区管理部门备案"⟩
theorem rule_cf3ea7570375_7 (e : Evidence) :
    favorable (review check_cf3ea7570375_7 e) ↔ supported check_cf3ea7570375_7 e :=
  review_iff check_cf3ea7570375_7 e
example : tests check_cf3ea7570375_7 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第十二条（节选）　取得烟草专卖零售许可证的单位和个人停业的，应当到发证机关办理停业手续，交回烟草专卖零售许可证。
条件履责分支核对
-/
def check_15b5ac0d291c_12 : Rule := ⟨"取得烟草专卖零售许可证的单位和个人停业的", .caseFact, "", .duty, "到发证机关办理停业手续，交回烟草专卖零售许可证"⟩
theorem rule_15b5ac0d291c_12 (e : Evidence) :
    favorable (review check_15b5ac0d291c_12 e) ↔ supported check_15b5ac0d291c_12 e :=
  review_iff check_15b5ac0d291c_12 e
example : tests check_15b5ac0d291c_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第二十条（节选）　单位和个人举报涉烟违法行为，经查证属实的，烟草专卖行政主管部门应当予以奖励。
条件履责分支核对
-/
def check_15b5ac0d291c_20 : Rule := ⟨"单位和个人举报涉烟违法行为，经查证属实的", .caseFact, "烟草专卖行政主管部门", .duty, "予以奖励"⟩
theorem rule_15b5ac0d291c_20 (e : Evidence) :
    favorable (review check_15b5ac0d291c_20 e) ↔ supported check_15b5ac0d291c_20 e :=
  review_iff check_15b5ac0d291c_20 e
example : tests check_15b5ac0d291c_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第三十条（节选）　调解不成的，应当及时审理，依法作出裁判。
条件履责分支核对
-/
def check_20d9fd2edc59_30 : Rule := ⟨"调解不成的", .caseFact, "", .duty, "及时审理，依法作出裁判"⟩
theorem rule_20d9fd2edc59_30 (e : Evidence) :
    favorable (review check_20d9fd2edc59_30 e) ↔ supported check_20d9fd2edc59_30 e :=
  review_iff check_20d9fd2edc59_30 e
example : tests check_20d9fd2edc59_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第十六条（节选）　在水库管理、保护范围内从事开发利用活动的，应当服从萌山水库岸线利用管理规划，符合水污染防治、防洪安全和水资源保护的总体要求。
条件履责分支核对
-/
def check_8036a5a74981_16 : Rule := ⟨"在水库管理、保护范围内从事开发利用活动的", .caseFact, "", .duty, "服从萌山水库岸线利用管理规划，符合水污染防治、防洪安全和水资源保护的总体要求"⟩
theorem rule_8036a5a74981_16 (e : Evidence) :
    favorable (review check_8036a5a74981_16 e) ↔ supported check_8036a5a74981_16 e :=
  review_iff check_8036a5a74981_16 e
example : tests check_8036a5a74981_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
