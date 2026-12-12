import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第二十七条（节选）　实施应急监测和专项调查时，价格主管部门可以指定有关机关、企事业单位以及其他组织作为临时价格监测定点单位。
当时授权分支核对
-/
def check_daec50664faf_27 : Rule := ⟨"实施应急监测和专项调查时", .atEvent, "价格主管部门", .permission, "指定有关机关、企事业单位以及其他组织作为临时价格监测定点单位"⟩
theorem rule_daec50664faf_27 (e : Evidence) :
    favorable (review check_daec50664faf_27 e) ↔ supported check_daec50664faf_27 e :=
  review_iff check_daec50664faf_27 e
example : tests check_daec50664faf_27 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第三十四条（节选）　采用天然气实施供热的，供热单位应当与天然气供应企业签订供用气协议，落实天然气气源。
条件履责分支核对
-/
def check_9ebeece0cf03_34 : Rule := ⟨"采用天然气实施供热的", .caseFact, "供热单位", .duty, "与天然气供应企业签订供用气协议，落实天然气气源"⟩
theorem rule_9ebeece0cf03_34 (e : Evidence) :
    favorable (review check_9ebeece0cf03_34 e) ↔ supported check_9ebeece0cf03_34 e :=
  review_iff check_9ebeece0cf03_34 e
example : tests check_9ebeece0cf03_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第十五条（节选）　老旧街区没有全民健身场地设施或者全民健身场地设施未达到建设标准的，区（市）人民政府应当结合老旧街区改造，补建和完善全民健身场地设施。
条件履责分支核对
-/
def check_ee8c890a4a03_15 : Rule := ⟨"老旧街区没有全民健身场地设施或者全民健身场地设施未达到建设标准的", .caseFact, "区（市）人民政府", .duty, "结合老旧街区改造，补建和完善全民健身场地设施"⟩
theorem rule_ee8c890a4a03_15 (e : Evidence) :
    favorable (review check_ee8c890a4a03_15 e) ↔ supported check_ee8c890a4a03_15 e :=
  review_iff check_ee8c890a4a03_15 e
example : tests check_ee8c890a4a03_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第十三条（节选）　养老服务设施因公共利益需要搬迁、拆除的，应当征求市、区（市）民政部门的意见，并根据养老服务发展专项规划予以重建或者易地建设。
条件履责分支核对
-/
def check_ad080f2d3d6f_13 : Rule := ⟨"养老服务设施因公共利益需要搬迁、拆除的", .caseFact, "", .duty, "征求市、区（市）民政部门的意见，并根据养老服务发展专项规划予以重建或者易地建设"⟩
theorem rule_ad080f2d3d6f_13 (e : Evidence) :
    favorable (review check_ad080f2d3d6f_13 e) ↔ supported check_ad080f2d3d6f_13 e :=
  review_iff check_ad080f2d3d6f_13 e
example : tests check_ad080f2d3d6f_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第二十六条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经一次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_031b63057dbd_26 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议后交付表决"⟩
theorem rule_031b63057dbd_26 (e : Evidence) :
    favorable (review check_031b63057dbd_26 e) ↔ supported check_031b63057dbd_26 e :=
  review_iff check_031b63057dbd_26 e
example : tests check_031b63057dbd_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第四十七条（节选）　人力资源和社会保障行政部门、劳动保障监察机构及劳动保障监察人员违法行使职权，侵犯被监察单位或者劳动者合法权益，造成损失的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_fd76a97fb452_47 : Rule := ⟨"人力资源和社会保障行政部门、劳动保障监察机构及劳动保障监察人员违法行使职权，侵犯被监察单位或者劳动者合法权益，造成损失的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_fd76a97fb452_47 (e : Evidence) :
    favorable (review check_fd76a97fb452_47 e) ↔ supported check_fd76a97fb452_47 e :=
  review_iff check_fd76a97fb452_47 e
example : tests check_fd76a97fb452_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第十二条（节选）　因旧城区改建需要征收房屋，超过百分之五十的被征收人、公有房屋承租人对征收补偿方案是否符合本条例规定有异议的，市或者区（市）人民政府应当组织由被征收人、公有房屋承租人和公众代表参加的听证会听取意见。
条件履责分支核对
-/
def check_a5073362bb07_12 : Rule := ⟨"因旧城区改建需要征收房屋，超过百分之五十的被征收人、公有房屋承租人对征收补偿方案是否符合本条例规定有异议的", .caseFact, "市或者区（市）人民政府", .duty, "组织由被征收人、公有房屋承租人和公众代表参加的听证会听取意见"⟩
theorem rule_a5073362bb07_12 (e : Evidence) :
    favorable (review check_a5073362bb07_12 e) ↔ supported check_a5073362bb07_12 e :=
  review_iff check_a5073362bb07_12 e
example : tests check_a5073362bb07_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第二十四条（节选）　征收住宅房屋实行异地房屋补偿的，房屋征收部门应当提供与按照本条例第二十三条规定方法计算的货币补偿金价款相当的房屋供被征收人选择。
条件履责分支核对
-/
def check_a5073362bb07_24 : Rule := ⟨"征收住宅房屋实行异地房屋补偿的", .caseFact, "房屋征收部门", .duty, "提供与按照本条例第二十三条规定方法计算的货币补偿金价款相当的房屋供被征收人选择"⟩
theorem rule_a5073362bb07_24 (e : Evidence) :
    favorable (review check_a5073362bb07_24 e) ↔ supported check_a5073362bb07_24 e :=
  review_iff check_a5073362bb07_24 e
example : tests check_a5073362bb07_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第四十条（节选）　房屋征收决定作出后，房屋征收部门应当到不动产登记机构办理房地产权属注销登记手续，缴销原房地产权属证书；
事后履责分支核对
-/
def check_a5073362bb07_40 : Rule := ⟨"房屋征收决定作出后", .after, "房屋征收部门", .duty, "到不动产登记机构办理房地产权属注销登记手续，缴销原房地产权属证书"⟩
theorem rule_a5073362bb07_40 (e : Evidence) :
    favorable (review check_a5073362bb07_40 e) ↔ supported check_a5073362bb07_40 e :=
  review_iff check_a5073362bb07_40 e
example : tests check_a5073362bb07_40 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第二十三条（节选）　地下空间建设项目的规划条件未明确连通要求的，建设单位可以与相邻设施产权单位,就连通位置、连接通道标高、实施建设主体和建设用地使用权等内容达成协议，将连通方案纳入地下空间建设项目的设计方案，并依法按照程序报批。
条件授权分支核对
-/
def check_6ec6308781b3_23 : Rule := ⟨"地下空间建设项目的规划条件未明确连通要求的", .caseFact, "建设单位", .permission, "与相邻设施产权单位,就连通位置、连接通道标高、实施建设主体和建设用地使用权等内容达成协议，将连通方案纳入地下空间建设项目的设计方案，并依法按照程序报批"⟩
theorem rule_6ec6308781b3_23 (e : Evidence) :
    favorable (review check_6ec6308781b3_23 e) ↔ supported check_6ec6308781b3_23 e :=
  review_iff check_6ec6308781b3_23 e
example : tests check_6ec6308781b3_23 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第二十五条（节选）　以划拨方式提供国有土地使用权的建设项目，建设单位或者个人在报送有关部门批准或者核准前，应当向城乡规划主管部门申请核发选址意见书。
事前履责分支核对
-/
def check_01de1bcc0d36_25 : Rule := ⟨"以划拨方式提供国有土地使用权的建设项目，建设单位或者个人在报送有关部门批准或者核准前", .before, "", .duty, "向城乡规划主管部门申请核发选址意见书"⟩
theorem rule_01de1bcc0d36_25 (e : Evidence) :
    favorable (review check_01de1bcc0d36_25 e) ↔ supported check_01de1bcc0d36_25 e :=
  review_iff check_01de1bcc0d36_25 e
example : tests check_01de1bcc0d36_25 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第七十五条（节选）　建设单位或者个人违反本条例有关规定，虚报、瞒报规划设计指标或者提供虚假资料骗取规划许可的，城乡规划主管部门应当依法撤销该许可。
条件履责分支核对
-/
def check_01de1bcc0d36_75 : Rule := ⟨"建设单位或者个人违反本条例有关规定，虚报、瞒报规划设计指标或者提供虚假资料骗取规划许可的", .caseFact, "城乡规划主管部门", .duty, "依法撤销该许可"⟩
theorem rule_01de1bcc0d36_75 (e : Evidence) :
    favorable (review check_01de1bcc0d36_75 e) ↔ supported check_01de1bcc0d36_75 e :=
  review_iff check_01de1bcc0d36_75 e
example : tests check_01de1bcc0d36_75 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第十八条（节选）　因工程建设需要迁移、改动地下管线的，建设单位应当与有关单位协商实施方案，签订协议明确费用、期限等事项。
条件履责分支核对
-/
def check_73108cbece54_18 : Rule := ⟨"因工程建设需要迁移、改动地下管线的", .caseFact, "建设单位", .duty, "与有关单位协商实施方案，签订协议明确费用、期限等事项"⟩
theorem rule_73108cbece54_18 (e : Evidence) :
    favorable (review check_73108cbece54_18 e) ↔ supported check_73108cbece54_18 e :=
  review_iff check_73108cbece54_18 e
example : tests check_73108cbece54_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第二十四条（节选）　地下管线工程施工完成后，建设单位应当采用管道视频、声纳成像法等技术手段检测管道安装质量，确保达到国家有关标准、规范要求。
事后履责分支核对
-/
def check_73108cbece54_24 : Rule := ⟨"地下管线工程施工完成后", .after, "建设单位", .duty, "采用管道视频、声纳成像法等技术手段检测管道安装质量，确保达到国家有关标准、规范要求"⟩
theorem rule_73108cbece54_24 (e : Evidence) :
    favorable (review check_73108cbece54_24 e) ↔ supported check_73108cbece54_24 e :=
  review_iff check_73108cbece54_24 e
example : tests check_73108cbece54_24 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第四十四条（节选）　老城区在地铁建设、大型河道治理、旧城成片改造时，具备条件的，应当推行综合管廊建设。
条件履责分支核对
-/
def check_73108cbece54_44 : Rule := ⟨"老城区在地铁建设、大型河道治理、旧城成片改造时，具备条件的", .caseFact, "", .duty, "推行综合管廊建设"⟩
theorem rule_73108cbece54_44 (e : Evidence) :
    favorable (review check_73108cbece54_44 e) ↔ supported check_73108cbece54_44 e :=
  review_iff check_73108cbece54_44 e
example : tests check_73108cbece54_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第十六条（节选）　房地产开发企业需要依法进行勘察、设计招标的，应当完成国家规定的项目审批手续，落实资金或者资金来源，并具备所需的勘察设计基础资料；
条件履责分支核对
-/
def check_3758a3a7b6e2_16 : Rule := ⟨"房地产开发企业需要依法进行勘察、设计招标的", .caseFact, "", .duty, "完成国家规定的项目审批手续，落实资金或者资金来源，并具备所需的勘察设计基础资料"⟩
theorem rule_3758a3a7b6e2_16 (e : Evidence) :
    favorable (review check_3758a3a7b6e2_16 e) ↔ supported check_3758a3a7b6e2_16 e :=
  review_iff check_3758a3a7b6e2_16 e
example : tests check_3758a3a7b6e2_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第三十二条（节选）　综合行政执法部门与有关行政管理部门对行政执法、职责划分等事项产生争议的，应当先予协同处置，主动协商解决；
条件履责分支核对
-/
def check_606dcbaa7d03_32 : Rule := ⟨"综合行政执法部门与有关行政管理部门对行政执法、职责划分等事项产生争议的", .caseFact, "", .duty, "先予协同处置，主动协商解决"⟩
theorem rule_606dcbaa7d03_32 (e : Evidence) :
    favorable (review check_606dcbaa7d03_32 e) ↔ supported check_606dcbaa7d03_32 e :=
  review_iff check_606dcbaa7d03_32 e
example : tests check_606dcbaa7d03_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第二十三条（节选）　室外公共停车场、停车位，具备条件的，应当配植庇荫乔木、绿化隔离带，铺设植草地坪。
条件履责分支核对
-/
def check_12abdb80a507_23 : Rule := ⟨"室外公共停车场、停车位，具备条件的", .caseFact, "", .duty, "配植庇荫乔木、绿化隔离带，铺设植草地坪"⟩
theorem rule_12abdb80a507_23 (e : Evidence) :
    favorable (review check_12abdb80a507_23 e) ↔ supported check_12abdb80a507_23 e :=
  review_iff check_12abdb80a507_23 e
example : tests check_12abdb80a507_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第二十九条（节选）　不能联合进行的，应当实现信息共享，简化检查内容，避免重复检查。
条件履责分支核对
-/
def check_05729b110018_29 : Rule := ⟨"不能联合进行的", .caseFact, "", .duty, "实现信息共享，简化检查内容，避免重复检查"⟩
theorem rule_05729b110018_29 (e : Evidence) :
    favorable (review check_05729b110018_29 e) ↔ supported check_05729b110018_29 e :=
  review_iff check_05729b110018_29 e
example : tests check_05729b110018_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第十七条（节选）　巡游车经营者需要暂停或者终止经营的，应当提前三十日向交通运输主管部门提出申请，按照规定办理相关手续。
条件履责分支核对
-/
def check_ad6801cd932a_17 : Rule := ⟨"巡游车经营者需要暂停或者终止经营的", .caseFact, "", .duty, "提前三十日向交通运输主管部门提出申请，按照规定办理相关手续"⟩
theorem rule_ad6801cd932a_17 (e : Evidence) :
    favorable (review check_ad6801cd932a_17 e) ↔ supported check_ad6801cd932a_17 e :=
  review_iff check_ad6801cd932a_17 e
example : tests check_ad6801cd932a_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第二十四条（节选）　教育督导机构要求被督导单位组织自评的，督导小组应当审核被督导单位的自评报告。
条件履责分支核对
-/
def check_b1ab4f580d0f_24 : Rule := ⟨"教育督导机构要求被督导单位组织自评的", .caseFact, "督导小组", .duty, "审核被督导单位的自评报告"⟩
theorem rule_b1ab4f580d0f_24 (e : Evidence) :
    favorable (review check_b1ab4f580d0f_24 e) ↔ supported check_b1ab4f580d0f_24 e :=
  review_iff check_b1ab4f580d0f_24 e
example : tests check_b1ab4f580d0f_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第十二条（节选）　新建民用建筑和对既有民用建筑进行节能改造，具备集中供热条件的，应当安装供热系统调控装置、用热计量装置、室内温度调控装置。
条件履责分支核对
-/
def check_f571ba7bf12b_12 : Rule := ⟨"新建民用建筑和对既有民用建筑进行节能改造，具备集中供热条件的", .caseFact, "", .duty, "安装供热系统调控装置、用热计量装置、室内温度调控装置"⟩
theorem rule_f571ba7bf12b_12 (e : Evidence) :
    favorable (review check_f571ba7bf12b_12 e) ↔ supported check_f571ba7bf12b_12 e :=
  review_iff check_f571ba7bf12b_12 e
example : tests check_f571ba7bf12b_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第六十九条（节选）　业主或者业主大会决定对物业实施自行管理的，应当在居（村）民委员会指导下制定自行管理方案，明确管理的事项、标准、费用和期限等内容，并将有关自行管理情况定期在物业管理区域内公示。
条件履责分支核对
-/
def check_8eaa158c8689_69 : Rule := ⟨"业主或者业主大会决定对物业实施自行管理的", .caseFact, "", .duty, "在居（村）民委员会指导下制定自行管理方案，明确管理的事项、标准、费用和期限等内容，并将有关自行管理情况定期在物业管理区域内公示"⟩
theorem rule_8eaa158c8689_69 (e : Evidence) :
    favorable (review check_8eaa158c8689_69 e) ↔ supported check_8eaa158c8689_69 e :=
  review_iff check_8eaa158c8689_69 e
example : tests check_8eaa158c8689_69 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第十三条（节选）　价格主管部门所属的价格认定机构在税务机关实施税款征收、纳税评估、税款核定、税务稽查、税收保全或者强制执行过程中，因价格不明或者有争议向其提出价格认定请求时，应当依法予以协助。
当时履责分支核对
-/
def check_d320533aa587_13 : Rule := ⟨"价格主管部门所属的价格认定机构在税务机关实施税款征收、纳税评估、税款核定、税务稽查、税收保全或者强制执行过程中，因价格不明或者有争议向其提出价格认定请求时", .atEvent, "", .duty, "依法予以协助"⟩
theorem rule_d320533aa587_13 (e : Evidence) :
    favorable (review check_d320533aa587_13 e) ↔ supported check_d320533aa587_13 e :=
  review_iff check_d320533aa587_13 e
example : tests check_d320533aa587_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第十一条（节选）　不一致的，轨道交通管理机构应当与城乡规划主管部门提出意见，报市人民政府决定。
条件履责分支核对
-/
def check_b80a31a8a63a_11 : Rule := ⟨"不一致的", .caseFact, "轨道交通管理机构", .duty, "与城乡规划主管部门提出意见，报市人民政府决定"⟩
theorem rule_b80a31a8a63a_11 (e : Evidence) :
    favorable (review check_b80a31a8a63a_11 e) ↔ supported check_b80a31a8a63a_11 e :=
  review_iff check_b80a31a8a63a_11 e
example : tests check_b80a31a8a63a_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第四十七条（节选）　因发生故障或者存在安全隐患，轨道交通经营单位暂停或者部分暂停线路运营的，应当向市交通运输行政主管部门和轨道交通管理机构报告并及时向社会公告。
条件履责分支核对
-/
def check_b80a31a8a63a_47 : Rule := ⟨"因发生故障或者存在安全隐患，轨道交通经营单位暂停或者部分暂停线路运营的", .caseFact, "", .duty, "向市交通运输行政主管部门和轨道交通管理机构报告并及时向社会公告"⟩
theorem rule_b80a31a8a63a_47 (e : Evidence) :
    favorable (review check_b80a31a8a63a_47 e) ↔ supported check_b80a31a8a63a_47 e :=
  review_iff check_b80a31a8a63a_47 e
example : tests check_b80a31a8a63a_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第四十一条（节选）　单位和个人有违反本条例规定行为的，相关部门应当按照国家、省规定记入其信用档案。
条件履责分支核对
-/
def check_c24146af72c0_41 : Rule := ⟨"单位和个人有违反本条例规定行为的", .caseFact, "相关部门", .duty, "按照国家、省规定记入其信用档案"⟩
theorem rule_c24146af72c0_41 (e : Evidence) :
    favorable (review check_c24146af72c0_41 e) ↔ supported check_c24146af72c0_41 e :=
  review_iff check_c24146af72c0_41 e
example : tests check_c24146af72c0_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第二十六条（节选）　市人民政府对区（市）政府报送备案的预算，认为有同法律、行政法规相抵触或者有其他不适当之处，需要撤销批准预算的决议的，应当提请市人民代表大会常务委员会审议决定。
条件履责分支核对
-/
def check_b6efe121ab1a_26 : Rule := ⟨"市人民政府对区（市）政府报送备案的预算，认为有同法律、行政法规相抵触或者有其他不适当之处，需要撤销批准预算的决议的", .caseFact, "", .duty, "提请市人民代表大会常务委员会审议决定"⟩
theorem rule_b6efe121ab1a_26 (e : Evidence) :
    favorable (review check_b6efe121ab1a_26 e) ↔ supported check_b6efe121ab1a_26 e :=
  review_iff check_b6efe121ab1a_26 e
example : tests check_b6efe121ab1a_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第三十九条（节选）　不同预算级次间的预算资金调剂、部门的预算资金与本部门以外预算资金间调剂，按照有关规定需要向市人民政府报告或者报市人民政府批准的，应当同时报送市人民代表大会常务委员会预算工作机构。
条件履责分支核对
-/
def check_b6efe121ab1a_39 : Rule := ⟨"不同预算级次间的预算资金调剂、部门的预算资金与本部门以外预算资金间调剂，按照有关规定需要向市人民政府报告或者报市人民政府批准的", .caseFact, "", .duty, "同时报送市人民代表大会常务委员会预算工作机构"⟩
theorem rule_b6efe121ab1a_39 (e : Evidence) :
    favorable (review check_b6efe121ab1a_39 e) ↔ supported check_b6efe121ab1a_39 e :=
  review_iff check_b6efe121ab1a_39 e
example : tests check_b6efe121ab1a_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第十九条（节选）　预算执行中，需调整预算事项的，预算部门应当重新提报绩效目标，待依法审核、批复后执行。
条件履责分支核对
-/
def check_a4cb8e30f921_19 : Rule := ⟨"预算执行中，需调整预算事项的", .caseFact, "预算部门", .duty, "重新提报绩效目标，待依法审核、批复后执行"⟩
theorem rule_a4cb8e30f921_19 (e : Evidence) :
    favorable (review check_a4cb8e30f921_19 e) ↔ supported check_a4cb8e30f921_19 e :=
  review_iff check_a4cb8e30f921_19 e
example : tests check_a4cb8e30f921_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
