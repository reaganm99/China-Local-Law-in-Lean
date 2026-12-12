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

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第六条（节选）　任何单位和个人不得侵占、破坏学校体育场地、设备和器材。
普遍禁止
-/
def check_72f7661f52a4_6 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、破坏学校体育场地、设备和器材", true⟩
theorem rule_72f7661f52a4_6 (xs : List Entry) :
    review check_72f7661f52a4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72f7661f52a4_6 x :=
  witness _ _
example : tests check_72f7661f52a4_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处应当设立养老综合服务机构，在社区（村）配置相应的养老服务机构或者设施。
乡镇和街道职责
-/
def check_314241a8136c_15 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "设立养老综合服务机构，在社区（村）配置相应的养老服务机构或者设施", false⟩
theorem rule_314241a8136c_15 (xs : List Entry) :
    review check_314241a8136c_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_314241a8136c_15 x :=
  witness _ _
example : tests check_314241a8136c_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第二十一条（节选）　乡（镇）人民政府、街道办事处应当组织或者委托有关单位和组织采取上门探视、电话询访等方式，定期对重点独居老年人的生活状况进行巡访，及时发现、防范和处置意外风险。
乡镇和街道职责
-/
def check_314241a8136c_21 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织或者委托有关单位和组织采取上门探视、电话询访等方式，定期对重点独居老年人的生活状况进行巡访，及时发现、防范和处置意外风险", false⟩
theorem rule_314241a8136c_21 (xs : List Entry) :
    review check_314241a8136c_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_314241a8136c_21 x :=
  witness _ _
example : tests check_314241a8136c_21 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第二十二条（节选）　乡（镇）人民政府、街道办事处应当根据分散供养老年人的意愿，协助其与供养人签订供养协议，并督促供养人履行义务。
乡镇和街道职责
-/
def check_314241a8136c_22 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据分散供养老年人的意愿，协助其与供养人签订供养协议，并督促供养人履行义务", false⟩
theorem rule_314241a8136c_22 (xs : List Entry) :
    review check_314241a8136c_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_314241a8136c_22 x :=
  witness _ _
example : tests check_314241a8136c_22 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第五条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划，服从规划管理。
普遍义务
-/
def check_56aa018d56cd_5 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守经依法批准并公布的城乡规划，服从规划管理", false⟩
theorem rule_56aa018d56cd_5 (xs : List Entry) :
    review check_56aa018d56cd_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56aa018d56cd_5 x :=
  witness _ _
example : tests check_56aa018d56cd_5 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第三十九条（节选）　任何单位和个人不得擅自占用、拆除、移动城市市容和环境卫生设施。
普遍禁止
-/
def check_b2c1eed80d09_39 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用、拆除、移动城市市容和环境卫生设施", true⟩
theorem rule_b2c1eed80d09_39 (xs : List Entry) :
    review check_b2c1eed80d09_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2c1eed80d09_39 x :=
  witness _ _
example : tests check_b2c1eed80d09_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第三十三条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥。
普遍禁止
-/
def check_b731d81dfe0d_33 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥", true⟩
theorem rule_b731d81dfe0d_33 (xs : List Entry) :
    review check_b731d81dfe0d_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b731d81dfe0d_33 x :=
  witness _ _
example : tests check_b731d81dfe0d_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第四十九条（节选）　任何单位和个人应当配合人民政府及其有关部门采取的污染天气应急响应措施。
普遍义务
-/
def check_2de1d706e95b_49 : Rule := ⟨.publicActors, "任何单位和个人", "配合人民政府及其有关部门采取的污染天气应急响应措施", false⟩
theorem rule_2de1d706e95b_49 (xs : List Entry) :
    review check_2de1d706e95b_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2de1d706e95b_49 x :=
  witness _ _
example : tests check_2de1d706e95b_49 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当明确安全生产监督管理工作机构，配备专职安全生产监督管理人员，监督检查管理区域内生产经营单位安全生产状况，指导村（居）民委员会做好安全生产工作。
乡镇和街道职责
-/
def check_805215e0c397_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确安全生产监督管理工作机构，配备专职安全生产监督管理人员，监督检查管理区域内生产经营单位安全生产状况，指导村（居）民委员会做好安全生产工作", false⟩
theorem rule_805215e0c397_4 (xs : List Entry) :
    review check_805215e0c397_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_805215e0c397_4 x :=
  witness _ _
example : tests check_805215e0c397_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第五条（节选）　居民委员会、村民委员会应当协助做好文明行为促进工作。
村居委员会职责
-/
def check_7299504fe63b_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助做好文明行为促进工作", false⟩
theorem rule_7299504fe63b_5 (xs : List Entry) :
    review check_7299504fe63b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7299504fe63b_5 x :=
  witness _ _
example : tests check_7299504fe63b_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第十一条（节选）　乡（镇）人民政府和街道办事处应当建立综合档案室，指定专人负责管理，并对所属单位及村民委员会、社区居民委员会的档案工作，实行监督、检查和指导。
乡镇和街道职责
-/
def check_89fe06818301_11 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "建立综合档案室，指定专人负责管理，并对所属单位及村民委员会、社区居民委员会的档案工作，实行监督、检查和指导", false⟩
theorem rule_89fe06818301_11 (xs : List Entry) :
    review check_89fe06818301_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89fe06818301_11 x :=
  witness _ _
example : tests check_89fe06818301_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当指导村（居）民委员会的残疾人权益保障工作。
乡镇和街道职责
-/
def check_dce70bc5af7f_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村（居）民委员会的残疾人权益保障工作", false⟩
theorem rule_dce70bc5af7f_3 (xs : List Entry) :
    review check_dce70bc5af7f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dce70bc5af7f_3 x :=
  witness _ _
example : tests check_dce70bc5af7f_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第十五条（节选）　任何单位和个人不得擅自从医院将遗体运出进行土葬。
普遍禁止
-/
def check_966939bbf22f_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自从医院将遗体运出进行土葬", true⟩
theorem rule_966939bbf22f_15 (xs : List Entry) :
    review check_966939bbf22f_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_966939bbf22f_15 x :=
  witness _ _
example : tests check_966939bbf22f_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第三十三条（节选）　任何单位和个人不得阻挠燃气管道和设施的抢险、抢修。
普遍禁止
-/
def check_e1db376a4822_33 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠燃气管道和设施的抢险、抢修", true⟩
theorem rule_e1db376a4822_33 (xs : List Entry) :
    review check_e1db376a4822_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1db376a4822_33 x :=
  witness _ _
example : tests check_e1db376a4822_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第九条（节选）　村（居）民委员会应当有专（兼）职的爱国卫生工作人员，组织本区域的单位和个人参加爱国卫生工作和活动。
村居委员会职责
-/
def check_52a38d29d67c_9 : Rule := ⟨.committees, "村（居）民委员会", "有专（兼）职的爱国卫生工作人员，组织本区域的单位和个人参加爱国卫生工作和活动", false⟩
theorem rule_52a38d29d67c_9 (xs : List Entry) :
    review check_52a38d29d67c_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52a38d29d67c_9 x :=
  witness _ _
example : tests check_52a38d29d67c_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第五条（节选）　村（居）民委员会应当协助乡（镇）人民政府、街道办事处做好本辖区内的生活垃圾管理工作。
村居委员会职责
-/
def check_8e05d4791ce3_5 : Rule := ⟨.committees, "村（居）民委员会", "协助乡（镇）人民政府、街道办事处做好本辖区内的生活垃圾管理工作", false⟩
theorem rule_8e05d4791ce3_5 (xs : List Entry) :
    review check_8e05d4791ce3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e05d4791ce3_5 x :=
  witness _ _
example : tests check_8e05d4791ce3_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第十四条（节选）　任何单位和个人不得冒用或者使用伪造的生猪定点屠宰证书和生猪定点屠宰标志牌。
普遍禁止
-/
def check_a2b58e7ec9d4_14 : Rule := ⟨.publicActors, "任何单位和个人", "冒用或者使用伪造的生猪定点屠宰证书和生猪定点屠宰标志牌", true⟩
theorem rule_a2b58e7ec9d4_14 (xs : List Entry) :
    review check_a2b58e7ec9d4_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2b58e7ec9d4_14 x :=
  witness _ _
example : tests check_a2b58e7ec9d4_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第五条（节选）　乡（镇）人民政府和街道办事处应当确定专门人员负责本辖区内的老年人权益保障工作。
乡镇和街道职责
-/
def check_5e3c948f57b0_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "确定专门人员负责本辖区内的老年人权益保障工作", false⟩
theorem rule_5e3c948f57b0_5 (xs : List Entry) :
    review check_5e3c948f57b0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5e3c948f57b0_5 x :=
  witness _ _
example : tests check_5e3c948f57b0_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第二十九条（节选）　乡（镇）人民政府、街道办事处应当组织村（居）民委员会开展以居家和社区养老为重点的多种形式服务。
乡镇和街道职责
-/
def check_5e3c948f57b0_29 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织村（居）民委员会开展以居家和社区养老为重点的多种形式服务", false⟩
theorem rule_5e3c948f57b0_29 (xs : List Entry) :
    review check_5e3c948f57b0_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5e3c948f57b0_29 x :=
  witness _ _
example : tests check_5e3c948f57b0_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第四十条（节选）　乡（镇）人民政府、街道办事处应当整合社区服务资源，通过城乡社区综合养老服务平台，促进服务与需求的信息对接，方便老年人就近获取多样化的社区综合服务。
乡镇和街道职责
-/
def check_5e3c948f57b0_40 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "整合社区服务资源，通过城乡社区综合养老服务平台，促进服务与需求的信息对接，方便老年人就近获取多样化的社区综合服务", false⟩
theorem rule_5e3c948f57b0_40 (xs : List Entry) :
    review check_5e3c948f57b0_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5e3c948f57b0_40 x :=
  witness _ _
example : tests check_5e3c948f57b0_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第四十七条（节选）　村（居）民委员会应当组织志愿者或者购买服务为失独老年人、独生子女伤残的老年人、无子女老年人和经济困难老年人进行生活帮扶、心理咨询、心理疏导和精神慰藉。
村居委员会职责
-/
def check_5e3c948f57b0_47 : Rule := ⟨.committees, "村（居）民委员会", "组织志愿者或者购买服务为失独老年人、独生子女伤残的老年人、无子女老年人和经济困难老年人进行生活帮扶、心理咨询、心理疏导和精神慰藉", false⟩
theorem rule_5e3c948f57b0_47 (xs : List Entry) :
    review check_5e3c948f57b0_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5e3c948f57b0_47 x :=
  witness _ _
example : tests check_5e3c948f57b0_47 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第三条（节选）　本市各级人民政府应当加强道路交通安全的宣传、教育，提高公民的道路交通安全意识和交通文明素质。
各级职责
-/
def check_fbea430a187b_3 : Rule := ⟨.localLevels, "本市各级人民政府", "加强道路交通安全的宣传、教育，提高公民的道路交通安全意识和交通文明素质", false⟩
theorem rule_fbea430a187b_3 (xs : List Entry) :
    review check_fbea430a187b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fbea430a187b_3 x :=
  witness _ _
example : tests check_fbea430a187b_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第五条（节选）　乡、镇人民政府和街道办事处应当做好辖区内的非物质文化遗产保护及其相关工作。
乡镇和街道职责
-/
def check_7574ffbe1e09_5 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "做好辖区内的非物质文化遗产保护及其相关工作", false⟩
theorem rule_7574ffbe1e09_5 (xs : List Entry) :
    review check_7574ffbe1e09_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7574ffbe1e09_5 x :=
  witness _ _
example : tests check_7574ffbe1e09_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第十三条（节选）　任何单位和个人不得冒用保护责任单位、代表性传承人的名义开展活动。
普遍禁止
-/
def check_7574ffbe1e09_13 : Rule := ⟨.publicActors, "任何单位和个人", "冒用保护责任单位、代表性传承人的名义开展活动", true⟩
theorem rule_7574ffbe1e09_13 (xs : List Entry) :
    review check_7574ffbe1e09_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7574ffbe1e09_13 x :=
  witness _ _
example : tests check_7574ffbe1e09_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
