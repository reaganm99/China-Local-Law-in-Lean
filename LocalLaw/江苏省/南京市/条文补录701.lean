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

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第十六条（节选）　任何单位和个人不得擅自迁移或者拆除预先保护对象。
普遍禁止
-/
def check_9c6f3c48c5e0_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自迁移或者拆除预先保护对象", true⟩
theorem rule_9c6f3c48c5e0_16 (xs : List Entry) :
    review check_9c6f3c48c5e0_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c6f3c48c5e0_16 x :=
  witness _ _
example : tests check_9c6f3c48c5e0_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第十七条（节选）　任何单位和个人不得擅自设置、移动、遮挡、涂改或者损毁保护标志。
普遍禁止
-/
def check_9c6f3c48c5e0_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、遮挡、涂改或者损毁保护标志", true⟩
theorem rule_9c6f3c48c5e0_17 (xs : List Entry) :
    review check_9c6f3c48c5e0_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c6f3c48c5e0_17 x :=
  witness _ _
example : tests check_9c6f3c48c5e0_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第二十五条（节选）　任何单位或者个人不得侵占中小学、幼儿园用地。
普遍禁止
-/
def check_2b08650ee011_25 : Rule := ⟨.publicActors, "任何单位或者个人", "侵占中小学、幼儿园用地", true⟩
theorem rule_2b08650ee011_25 (xs : List Entry) :
    review check_2b08650ee011_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b08650ee011_25 x :=
  witness _ _
example : tests check_2b08650ee011_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第五条（节选）　居（村）民委员会应当协助和配合街道办事处（镇人民政府）开展物业管理工作。
村居委员会职责
-/
def check_0d36b2fd5de1_5 : Rule := ⟨.committees, "居（村）民委员会", "协助和配合街道办事处（镇人民政府）开展物业管理工作", false⟩
theorem rule_0d36b2fd5de1_5 (xs : List Entry) :
    review check_0d36b2fd5de1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0d36b2fd5de1_5 x :=
  witness _ _
example : tests check_0d36b2fd5de1_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第四十五条（节选）　任何组织和个人不得借助技术转移侵犯他人的商业秘密。
普遍禁止
-/
def check_69fd8b4c0f87_45 : Rule := ⟨.publicActors, "任何组织和个人", "借助技术转移侵犯他人的商业秘密", true⟩
theorem rule_69fd8b4c0f87_45 (xs : List Entry) :
    review check_69fd8b4c0f87_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_69fd8b4c0f87_45 x :=
  witness _ _
example : tests check_69fd8b4c0f87_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第四条（节选）　各级人民政府应当加强对公路路政管理工作的领导。
各级职责
-/
def check_62b28c224f87_4 : Rule := ⟨.localLevels, "各级人民政府", "加强对公路路政管理工作的领导", false⟩
theorem rule_62b28c224f87_4 (xs : List Entry) :
    review check_62b28c224f87_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62b28c224f87_4 x :=
  witness _ _
example : tests check_62b28c224f87_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第二十二条（节选）　任何单位和个人不得在公路建筑控制区内倾倒垃圾、废土，排放污水。
普遍禁止
-/
def check_62b28c224f87_22 : Rule := ⟨.publicActors, "任何单位和个人", "在公路建筑控制区内倾倒垃圾、废土，排放污水", true⟩
theorem rule_62b28c224f87_22 (xs : List Entry) :
    review check_62b28c224f87_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62b28c224f87_22 x :=
  witness _ _
example : tests check_62b28c224f87_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第六条（节选）　各级人民政府应当建立养犬管理协调工作机制。
各级职责
-/
def check_7856588b0f28_6 : Rule := ⟨.localLevels, "各级人民政府", "建立养犬管理协调工作机制", false⟩
theorem rule_7856588b0f28_6 (xs : List Entry) :
    review check_7856588b0f28_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7856588b0f28_6 x :=
  witness _ _
example : tests check_7856588b0f28_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第四条（节选）　任何组织和个人都应当遵守国土空间规划，服从规划管理。
普遍义务
-/
def check_569a40208a01_4 : Rule := ⟨.publicActors, "任何组织和个人都", "遵守国土空间规划，服从规划管理", false⟩
theorem rule_569a40208a01_4 (xs : List Entry) :
    review check_569a40208a01_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_569a40208a01_4 x :=
  witness _ _
example : tests check_569a40208a01_4 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第十一条（节选）　任何单位和个人不得妨碍国家公祭活动。
普遍禁止
-/
def check_b818cb4a569f_11 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍国家公祭活动", true⟩
theorem rule_b818cb4a569f_11 (xs : List Entry) :
    review check_b818cb4a569f_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b818cb4a569f_11 x :=
  witness _ _
example : tests check_b818cb4a569f_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第二十条（节选）　各级人民政府及其城市管理相关部门应当建立长效机制，加强对城市基础设施、公共服务配套设施的管理和养护。
各级职责
-/
def check_d8a6dd6de064_20 : Rule := ⟨.localLevels, "各级人民政府及其城市管理相关部门", "建立长效机制，加强对城市基础设施、公共服务配套设施的管理和养护", false⟩
theorem rule_d8a6dd6de064_20 (xs : List Entry) :
    review check_d8a6dd6de064_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8a6dd6de064_20 x :=
  witness _ _
example : tests check_d8a6dd6de064_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第十一条（节选）　村（居）民委员会应当有适当数量的女性成员。
村居委员会职责
-/
def check_b4f23f7b5c93_11 : Rule := ⟨.committees, "村（居）民委员会", "有适当数量的女性成员", false⟩
theorem rule_b4f23f7b5c93_11 (xs : List Entry) :
    review check_b4f23f7b5c93_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4f23f7b5c93_11 x :=
  witness _ _
example : tests check_b4f23f7b5c93_11 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第四十一条（节选）　居民委员会、村民委员会应当按照镇人民政府、街道办事处的统一部署，协助做好与居民利益相关的安全生产工作，明确安全生产网格管理区域、管理人员和管理职责，及时报告区域内安全生产违法行为和事故隐患，协助做好安全生产监督检查和事故善后处理。
村居委员会职责
-/
def check_6ccc1caf355f_41 : Rule := ⟨.committees, "居民委员会、村民委员会", "按照镇人民政府、街道办事处的统一部署，协助做好与居民利益相关的安全生产工作，明确安全生产网格管理区域、管理人员和管理职责，及时报告区域内安全生产违法行为和事故隐患，协助做好安全生产监督检查和事故善后处理", false⟩
theorem rule_6ccc1caf355f_41 (xs : List Entry) :
    review check_6ccc1caf355f_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ccc1caf355f_41 x :=
  witness _ _
example : tests check_6ccc1caf355f_41 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第三十六条（节选）　任何单位或者个人不得违反安全警示规定组织或者实施登山、涉水、穿越等风险性较高的旅游活动。
普遍禁止
-/
def check_f4392cc579cb_36 : Rule := ⟨.publicActors, "任何单位或者个人", "违反安全警示规定组织或者实施登山、涉水、穿越等风险性较高的旅游活动", true⟩
theorem rule_f4392cc579cb_36 (xs : List Entry) :
    review check_f4392cc579cb_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4392cc579cb_36 x :=
  witness _ _
example : tests check_f4392cc579cb_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第二十三条（节选）　各级人民政府及各部门应当将其制发的已公开现行文件及时送同级综合档案馆。
各级职责
-/
def check_9e9aaedc9ae2_23 : Rule := ⟨.localLevels, "各级人民政府及各部门", "将其制发的已公开现行文件及时送同级综合档案馆", false⟩
theorem rule_9e9aaedc9ae2_23 (xs : List Entry) :
    review check_9e9aaedc9ae2_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e9aaedc9ae2_23 x :=
  witness _ _
example : tests check_9e9aaedc9ae2_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第三条（节选）　各级人民政府应当根据实际需要设立森林消防指挥部，负责统一组织和综合协调辖区内森林消防工作。
各级职责
-/
def check_70f6535ed6b5_3 : Rule := ⟨.localLevels, "各级人民政府", "根据实际需要设立森林消防指挥部，负责统一组织和综合协调辖区内森林消防工作", false⟩
theorem rule_70f6535ed6b5_3 (xs : List Entry) :
    review check_70f6535ed6b5_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70f6535ed6b5_3 x :=
  witness _ _
example : tests check_70f6535ed6b5_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第四条（节选）　居民委员会、村民委员会应当依法协助政府以及有关行政主管部门开展残疾人保障有关工作，及时收集、了解、反映残疾人的需求，组织残疾人开展文化体育等活动。
村居委员会职责
-/
def check_b6dd69a2af10_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "依法协助政府以及有关行政主管部门开展残疾人保障有关工作，及时收集、了解、反映残疾人的需求，组织残疾人开展文化体育等活动", false⟩
theorem rule_b6dd69a2af10_4 (xs : List Entry) :
    review check_b6dd69a2af10_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b6dd69a2af10_4 x :=
  witness _ _
example : tests check_b6dd69a2af10_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第十条（节选）　任何单位和个人都不得危害水库安全。
普遍禁止
-/
def check_92795730f937_10 : Rule := ⟨.publicActors, "任何单位和个人都", "危害水库安全", true⟩
theorem rule_92795730f937_10 (xs : List Entry) :
    review check_92795730f937_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92795730f937_10 x :=
  witness _ _
example : tests check_92795730f937_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第二十五条（节选）　任何单位和个人不得利用雨水排放口排放工业废水和生活污水。
普遍禁止
-/
def check_ef787242ea2c_25 : Rule := ⟨.publicActors, "任何单位和个人", "利用雨水排放口排放工业废水和生活污水", true⟩
theorem rule_ef787242ea2c_25 (xs : List Entry) :
    review check_ef787242ea2c_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef787242ea2c_25 x :=
  witness _ _
example : tests check_ef787242ea2c_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第二十条（节选）　任何单位和个人不得擅自要求政府专职消防救援队承担法定职责范围以外的其他职责。
普遍禁止
-/
def check_46663b52e1c9_20 : Rule := ⟨.publicActors, "任何单位和个人", "擅自要求政府专职消防救援队承担法定职责范围以外的其他职责", true⟩
theorem rule_46663b52e1c9_20 (xs : List Entry) :
    review check_46663b52e1c9_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_46663b52e1c9_20 x :=
  witness _ _
example : tests check_46663b52e1c9_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第四十九条（节选）　村（居）民委员会应当对独居老人、留守儿童、残疾人等特殊人群加强消防安全帮扶。
村居委员会职责
-/
def check_46663b52e1c9_49 : Rule := ⟨.committees, "村（居）民委员会", "对独居老人、留守儿童、残疾人等特殊人群加强消防安全帮扶", false⟩
theorem rule_46663b52e1c9_49 (xs : List Entry) :
    review check_46663b52e1c9_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_46663b52e1c9_49 x :=
  witness _ _
example : tests check_46663b52e1c9_49 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第十八条（节选）　任何单位和个人不得擅自设立、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_917950f65257_18 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设立、移动、涂改或者损毁保护标志", true⟩
theorem rule_917950f65257_18 (xs : List Entry) :
    review check_917950f65257_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_917950f65257_18 x :=
  witness _ _
example : tests check_917950f65257_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第十六条（节选）　任何单位或者个人不得擅自关闭、闲置、拆除生活垃圾收集、储存、转运、处置设施或者改变其用途。
普遍禁止
-/
def check_ed9d801dc2e4_16 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自关闭、闲置、拆除生活垃圾收集、储存、转运、处置设施或者改变其用途", true⟩
theorem rule_ed9d801dc2e4_16 (xs : List Entry) :
    review check_ed9d801dc2e4_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed9d801dc2e4_16 x :=
  witness _ _
example : tests check_ed9d801dc2e4_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第四十九条（节选）　村（居）民委员会应当指导、监督业主委员会或者物业管理委员会、物业服务企业参与社区治理活动。
村居委员会职责
-/
def check_5567adcc145b_49 : Rule := ⟨.committees, "村（居）民委员会", "指导、监督业主委员会或者物业管理委员会、物业服务企业参与社区治理活动", false⟩
theorem rule_5567adcc145b_49 (xs : List Entry) :
    review check_5567adcc145b_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5567adcc145b_49 x :=
  witness _ _
example : tests check_5567adcc145b_49 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第五十六条（节选）　村（居）民委员会应当依法完善居民公约、乡规民约、市民公约、业主公约等行为准则，促进自治、法治、德治相结合。
村居委员会职责
-/
def check_5567adcc145b_56 : Rule := ⟨.committees, "村（居）民委员会", "依法完善居民公约、乡规民约、市民公约、业主公约等行为准则，促进自治、法治、德治相结合", false⟩
theorem rule_5567adcc145b_56 (xs : List Entry) :
    review check_5567adcc145b_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5567adcc145b_56 x :=
  witness _ _
example : tests check_5567adcc145b_56 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第六十四条（节选）　任何组织和个人不得利用数据共享开放从事违法犯罪活动。
普遍禁止
-/
def check_5567adcc145b_64 : Rule := ⟨.publicActors, "任何组织和个人", "利用数据共享开放从事违法犯罪活动", true⟩
theorem rule_5567adcc145b_64 (xs : List Entry) :
    review check_5567adcc145b_64 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5567adcc145b_64 x :=
  witness _ _
example : tests check_5567adcc145b_64 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第二十七条（节选）　任何单位和个人不得损坏、侵占科普设施。
普遍禁止
-/
def check_f49981c16bb1_27 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、侵占科普设施", true⟩
theorem rule_f49981c16bb1_27 (xs : List Entry) :
    review check_f49981c16bb1_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f49981c16bb1_27 x :=
  witness _ _
example : tests check_f49981c16bb1_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第四条（节选）　任何组织和个人不得强迫、欺骗、利诱他人捐献或者擅自改变其确定的捐献用途。
普遍禁止
-/
def check_54df3155a453_4 : Rule := ⟨.publicActors, "任何组织和个人", "强迫、欺骗、利诱他人捐献或者擅自改变其确定的捐献用途", true⟩
theorem rule_54df3155a453_4 (xs : List Entry) :
    review check_54df3155a453_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54df3155a453_4 x :=
  witness _ _
example : tests check_54df3155a453_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第二十六条（节选）　任何单位和个人不得擅自移动、损毁、掩盖界桩和标识牌。
普遍禁止
-/
def check_44474dc3f795_26 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁、掩盖界桩和标识牌", true⟩
theorem rule_44474dc3f795_26 (xs : List Entry) :
    review check_44474dc3f795_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44474dc3f795_26 x :=
  witness _ _
example : tests check_44474dc3f795_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第二十四条（节选）　任何单位和个人不得对建议、控告、举报人打击报复。
普遍禁止
-/
def check_05ec6cf29c2d_24 : Rule := ⟨.publicActors, "任何单位和个人", "对建议、控告、举报人打击报复", true⟩
theorem rule_05ec6cf29c2d_24 (xs : List Entry) :
    review check_05ec6cf29c2d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05ec6cf29c2d_24 x :=
  witness _ _
example : tests check_05ec6cf29c2d_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
