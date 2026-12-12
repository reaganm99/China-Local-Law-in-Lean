import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第四十七条（节选）　本市各级人民政府应当采取监测监控、普查调查、建档管理、疏通堵点、适时补水等措施，保障自然水体不断流、不干枯，维护良好的水环境和水生态。
各级职责
-/
def check_7b43cc60864e_47 : Rule := ⟨.localLevels, "本市各级人民政府", "采取监测监控、普查调查、建档管理、疏通堵点、适时补水等措施，保障自然水体不断流、不干枯，维护良好的水环境和水生态", false⟩
theorem rule_7b43cc60864e_47 (xs : List Entry) :
    review check_7b43cc60864e_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b43cc60864e_47 x :=
  witness _ _
example : tests check_7b43cc60864e_47 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第三条（节选）　各级人民政府应当把民办教育纳入当地经济、社会发展规划，积极鼓励、大力支持、正确引导、依法管理。
各级职责
-/
def check_03b79c1e8901_3 : Rule := ⟨.localLevels, "各级人民政府", "把民办教育纳入当地经济、社会发展规划，积极鼓励、大力支持、正确引导、依法管理", false⟩
theorem rule_03b79c1e8901_3 (xs : List Entry) :
    review check_03b79c1e8901_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_03b79c1e8901_3 x :=
  witness _ _
example : tests check_03b79c1e8901_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第十条（节选）　任何单位和个人不得截留和挪用农业技术推广基金。
普遍禁止
-/
def check_10ebe3a58610_10 : Rule := ⟨.publicActors, "任何单位和个人", "截留和挪用农业技术推广基金", true⟩
theorem rule_10ebe3a58610_10 (xs : List Entry) :
    review check_10ebe3a58610_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_10ebe3a58610_10 x :=
  witness _ _
example : tests check_10ebe3a58610_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助做好古树名木保护管理的相关工作。
乡镇和街道职责
-/
def check_b3096f3b2d62_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好古树名木保护管理的相关工作", false⟩
theorem rule_b3096f3b2d62_5 (xs : List Entry) :
    review check_b3096f3b2d62_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3096f3b2d62_5 x :=
  witness _ _
example : tests check_b3096f3b2d62_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第三条（节选）　任何单位和个人不得侵占、破坏、浪费温泉。
普遍禁止
-/
def check_dd06532b5e90_3 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、破坏、浪费温泉", true⟩
theorem rule_dd06532b5e90_3 (xs : List Entry) :
    review check_dd06532b5e90_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd06532b5e90_3 x :=
  witness _ _
example : tests check_dd06532b5e90_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第四条（节选）　各级人民政府应当加强三坊七巷、朱紫坊、上下杭、烟台山、鼓岭等历史文化名城保护项目的保护工作，严格控制历史文化名城保护名录项目保护范围内各类建设活动，保护自然景观和人文景观。
各级职责
-/
def check_563a7d952d40_4 : Rule := ⟨.localLevels, "各级人民政府", "加强三坊七巷、朱紫坊、上下杭、烟台山、鼓岭等历史文化名城保护项目的保护工作，严格控制历史文化名城保护名录项目保护范围内各类建设活动，保护自然景观和人文景观", false⟩
theorem rule_563a7d952d40_4 (xs : List Entry) :
    review check_563a7d952d40_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_563a7d952d40_4 x :=
  witness _ _
example : tests check_563a7d952d40_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第八条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划。
普遍义务
-/
def check_563a7d952d40_8 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守经依法批准并公布的城乡规划", false⟩
theorem rule_563a7d952d40_8 (xs : List Entry) :
    review check_563a7d952d40_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_563a7d952d40_8 x :=
  witness _ _
example : tests check_563a7d952d40_8 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当将养犬管理纳入基层社会治理，配合有关部门做好辖区内养犬网格化管理工作。
乡镇和街道职责
-/
def check_a9d12d9a9870_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将养犬管理纳入基层社会治理，配合有关部门做好辖区内养犬网格化管理工作", false⟩
theorem rule_a9d12d9a9870_7 (xs : List Entry) :
    review check_a9d12d9a9870_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9d12d9a9870_7 x :=
  witness _ _
example : tests check_a9d12d9a9870_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第七条（节选）　任何单位和个人不得擅自移动、损毁城市内河界桩和河长公示牌。
普遍禁止
-/
def check_4b6be2c98b9b_7 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁城市内河界桩和河长公示牌", true⟩
theorem rule_4b6be2c98b9b_7 (xs : List Entry) :
    review check_4b6be2c98b9b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b6be2c98b9b_7 x :=
  witness _ _
example : tests check_4b6be2c98b9b_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第十四条（节选）　任何单位和个人不得侵占、毁损或者移动、改变环境空气质量监测站点。
普遍禁止
-/
def check_d6b2df6b6a33_14 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、毁损或者移动、改变环境空气质量监测站点", true⟩
theorem rule_d6b2df6b6a33_14 (xs : List Entry) :
    review check_d6b2df6b6a33_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6b2df6b6a33_14 x :=
  witness _ _
example : tests check_d6b2df6b6a33_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第十四条（节选）　任何单位或者个人不得擅自设置建筑垃圾消纳场。
普遍禁止
-/
def check_f4ed72f05a64_14 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自设置建筑垃圾消纳场", true⟩
theorem rule_f4ed72f05a64_14 (xs : List Entry) :
    review check_f4ed72f05a64_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4ed72f05a64_14 x :=
  witness _ _
example : tests check_f4ed72f05a64_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处应当根据实际，按照方便居民和利于保洁的原则，组织小区物业企业或者村民委员会、居民委员会设置装修垃圾临时堆放点或者收集容器。
乡镇和街道职责
-/
def check_f4ed72f05a64_18 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据实际，按照方便居民和利于保洁的原则，组织小区物业企业或者村民委员会、居民委员会设置装修垃圾临时堆放点或者收集容器", false⟩
theorem rule_f4ed72f05a64_18 (xs : List Entry) :
    review check_f4ed72f05a64_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4ed72f05a64_18 x :=
  witness _ _
example : tests check_f4ed72f05a64_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当按照职责做好辖区内摩崖石刻保护工作。
乡镇和街道职责
-/
def check_f727615c6232_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责做好辖区内摩崖石刻保护工作", false⟩
theorem rule_f727615c6232_7 (xs : List Entry) :
    review check_f727615c6232_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f727615c6232_7 x :=
  witness _ _
example : tests check_f727615c6232_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第二十一条（节选）　任何单位和个人不得擅自移动、拆除、刻划、损毁摩崖石刻保护标志。
普遍禁止
-/
def check_f727615c6232_21 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、拆除、刻划、损毁摩崖石刻保护标志", true⟩
theorem rule_f727615c6232_21 (xs : List Entry) :
    review check_f727615c6232_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f727615c6232_21 x :=
  witness _ _
example : tests check_f727615c6232_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入工作日程，做好文明行为促进工作。
乡镇和街道职责
-/
def check_f90cb62a7e56_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作纳入工作日程，做好文明行为促进工作", false⟩
theorem rule_f90cb62a7e56_7 (xs : List Entry) :
    review check_f90cb62a7e56_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f90cb62a7e56_7 x :=
  witness _ _
example : tests check_f90cb62a7e56_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第十八条（节选）　任何单位和个人不得生产经营纸屋、冥具等封建迷信的丧葬用品。
普遍禁止
-/
def check_76ae26ece708_18 : Rule := ⟨.publicActors, "任何单位和个人", "生产经营纸屋、冥具等封建迷信的丧葬用品", true⟩
theorem rule_76ae26ece708_18 (xs : List Entry) :
    review check_76ae26ece708_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76ae26ece708_18 x :=
  witness _ _
example : tests check_76ae26ece708_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内重点单位气象灾害防御管理工作。
乡镇和街道职责
-/
def check_f0340ce2a788_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内重点单位气象灾害防御管理工作", false⟩
theorem rule_f0340ce2a788_3 (xs : List Entry) :
    review check_f0340ce2a788_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0340ce2a788_3 x :=
  witness _ _
example : tests check_f0340ce2a788_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第十七条（节选）　任何单位和个人不得移动或者破坏。
普遍禁止
-/
def check_2a1923a44b40_17 : Rule := ⟨.publicActors, "任何单位和个人", "移动或者破坏", true⟩
theorem rule_2a1923a44b40_17 (xs : List Entry) :
    review check_2a1923a44b40_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a1923a44b40_17 x :=
  witness _ _
example : tests check_2a1923a44b40_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第二十五条（节选）　任何单位和个人不得占用消防车登高操作场地。
普遍禁止
-/
def check_31bbeea1599a_25 : Rule := ⟨.publicActors, "任何单位和个人", "占用消防车登高操作场地", true⟩
theorem rule_31bbeea1599a_25 (xs : List Entry) :
    review check_31bbeea1599a_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31bbeea1599a_25 x :=
  witness _ _
example : tests check_31bbeea1599a_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好湿地保护的相关工作，村（居）民委员会予以协助。
乡镇和街道职责
-/
def check_39f63e2f1184_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好湿地保护的相关工作，村（居）民委员会予以协助", false⟩
theorem rule_39f63e2f1184_4 (xs : List Entry) :
    review check_39f63e2f1184_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39f63e2f1184_4 x :=
  witness _ _
example : tests check_39f63e2f1184_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第二十条（节选）　任何单位和个人不得毁坏湿地监测设施。
普遍禁止
-/
def check_39f63e2f1184_20 : Rule := ⟨.publicActors, "任何单位和个人", "毁坏湿地监测设施", true⟩
theorem rule_39f63e2f1184_20 (xs : List Entry) :
    review check_39f63e2f1184_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39f63e2f1184_20 x :=
  witness _ _
example : tests check_39f63e2f1184_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第三十条（节选）　任何单位和个人不得擅自移动或者破坏湿地保护标志。
普遍禁止
-/
def check_39f63e2f1184_30 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏湿地保护标志", true⟩
theorem rule_39f63e2f1184_30 (xs : List Entry) :
    review check_39f63e2f1184_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39f63e2f1184_30 x :=
  witness _ _
example : tests check_39f63e2f1184_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文节选
第五条（节选）　乡（镇）人民政府和街道办事处应当将烟花爆竹燃放管理纳入社会综合治理工作，加强组织协调和指导监督。
乡镇和街道职责
-/
def check_4e10b88741b1_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "将烟花爆竹燃放管理纳入社会综合治理工作，加强组织协调和指导监督", false⟩
theorem rule_4e10b88741b1_5 (xs : List Entry) :
    review check_4e10b88741b1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4e10b88741b1_5 x :=
  witness _ _
example : tests check_4e10b88741b1_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第八条（节选）　任何组织和个人不得侵占、哄抢、破坏或者非法查封，扣押、冻结、没收私营企业的合法财产。
普遍禁止
-/
def check_25865606be1a_8 : Rule := ⟨.publicActors, "任何组织和个人", "侵占、哄抢、破坏或者非法查封，扣押、冻结、没收私营企业的合法财产", true⟩
theorem rule_25865606be1a_8 (xs : List Entry) :
    review check_25865606be1a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25865606be1a_8 x :=
  witness _ _
example : tests check_25865606be1a_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第四条（节选）　乡(镇)人民政府和街道办事处应当配备专职或者兼职统计人员。
乡镇和街道职责
-/
def check_92a800910462_4 : Rule := ⟨.townAndStreet, "乡(镇)人民政府和街道办事处", "配备专职或者兼职统计人员", false⟩
theorem rule_92a800910462_4 (xs : List Entry) :
    review check_92a800910462_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92a800910462_4 x :=
  witness _ _
example : tests check_92a800910462_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照职责做好本辖区内老年教育相关工作。
乡镇和街道职责
-/
def check_d7bf4fdee09a_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责做好本辖区内老年教育相关工作", false⟩
theorem rule_d7bf4fdee09a_4 (xs : List Entry) :
    review check_d7bf4fdee09a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7bf4fdee09a_4 x :=
  witness _ _
example : tests check_d7bf4fdee09a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第十五条（节选）　任何单位和个人均不得征用或占用长期保护区的蔬菜基地。
普遍禁止
-/
def check_32a5609c54be_15 : Rule := ⟨.publicActors, "任何单位和个人均", "征用或占用长期保护区的蔬菜基地", true⟩
theorem rule_32a5609c54be_15 (xs : List Entry) :
    review check_32a5609c54be_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32a5609c54be_15 x :=
  witness _ _
example : tests check_32a5609c54be_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助做好非物质文化遗产的保护工作。
乡镇和街道职责
-/
def check_f3a21e21da68_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好非物质文化遗产的保护工作", false⟩
theorem rule_f3a21e21da68_4 (xs : List Entry) :
    review check_f3a21e21da68_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3a21e21da68_4 x :=
  witness _ _
example : tests check_f3a21e21da68_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第二十三条（节选）　任何单位和个人不得围占风景名胜区内的景物向游客收费。
普遍禁止
-/
def check_f0449ff03fe0_23 : Rule := ⟨.publicActors, "任何单位和个人", "围占风景名胜区内的景物向游客收费", true⟩
theorem rule_f0449ff03fe0_23 (xs : List Entry) :
    review check_f0449ff03fe0_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0449ff03fe0_23 x :=
  witness _ _
example : tests check_f0449ff03fe0_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
