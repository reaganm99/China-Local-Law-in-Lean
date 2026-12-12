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

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第十八条（节选）　任何单位和个人不得侵占、砍伐或者破坏护堤护岸林木。
普遍禁止
-/
def check_69225fb6b000_18 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、砍伐或者破坏护堤护岸林木", true⟩
theorem rule_69225fb6b000_18 (xs : List Entry) :
    review check_69225fb6b000_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_69225fb6b000_18 x :=
  witness _ _
example : tests check_69225fb6b000_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第七条（节选）　任何单位和个人不得有为他人侵犯专利权、假冒专利提供制造、许诺销售、销售、使用、展示、广告、仓储、运输、隐匿等条件的行为。
普遍禁止
-/
def check_44591fc634ca_7 : Rule := ⟨.publicActors, "任何单位和个人", "有为他人侵犯专利权、假冒专利提供制造、许诺销售、销售、使用、展示、广告、仓储、运输、隐匿等条件的行为", true⟩
theorem rule_44591fc634ca_7 (xs : List Entry) :
    review check_44591fc634ca_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44591fc634ca_7 x :=
  witness _ _
example : tests check_44591fc634ca_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第二十七条（节选）　任何单位和个人不得擅自关闭、拆除、迁移公厕及其附属设施。
普遍禁止
-/
def check_a88d2e34a41d_27 : Rule := ⟨.publicActors, "任何单位和个人", "擅自关闭、拆除、迁移公厕及其附属设施", true⟩
theorem rule_a88d2e34a41d_27 (xs : List Entry) :
    review check_a88d2e34a41d_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a88d2e34a41d_27 x :=
  witness _ _
example : tests check_a88d2e34a41d_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第八条（节选）　任何单位和个人不得擅自改变公园用地性质。
普遍禁止
-/
def check_150ddaea0c1c_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变公园用地性质", true⟩
theorem rule_150ddaea0c1c_8 (xs : List Entry) :
    review check_150ddaea0c1c_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_150ddaea0c1c_8 x :=
  witness _ _
example : tests check_150ddaea0c1c_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第十八条（节选）　任何单位和个人不得在兴隆湖区域内新建工业项目。
普遍禁止
-/
def check_4c9598dcd48e_18 : Rule := ⟨.publicActors, "任何单位和个人", "在兴隆湖区域内新建工业项目", true⟩
theorem rule_4c9598dcd48e_18 (xs : List Entry) :
    review check_4c9598dcd48e_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c9598dcd48e_18 x :=
  witness _ _
example : tests check_4c9598dcd48e_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第二十一条（节选）　任何单位和个人都应当遵守兴隆湖区域内的动植物及湿地保护制度，爱护兴隆湖区域内的乔木、灌木、花草等植物、植被和湿地，保护兴隆湖区域内的野生动物及其栖息地。
普遍义务
-/
def check_4c9598dcd48e_21 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守兴隆湖区域内的动植物及湿地保护制度，爱护兴隆湖区域内的乔木、灌木、花草等植物、植被和湿地，保护兴隆湖区域内的野生动物及其栖息地", false⟩
theorem rule_4c9598dcd48e_21 (xs : List Entry) :
    review check_4c9598dcd48e_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c9598dcd48e_21 x :=
  witness _ _
example : tests check_4c9598dcd48e_21 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第八条（节选）　居民委员会、村民委员会应当发挥各自优势，协助做好养老服务相关工作。
村居委员会职责
-/
def check_f429f881d0e9_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "发挥各自优势，协助做好养老服务相关工作", false⟩
theorem rule_f429f881d0e9_8 (xs : List Entry) :
    review check_f429f881d0e9_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f429f881d0e9_8 x :=
  witness _ _
example : tests check_f429f881d0e9_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第十五条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁历史建筑和历史文化街区保护标志。
普遍禁止
-/
def check_25e98c4a04dc_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁历史建筑和历史文化街区保护标志", true⟩
theorem rule_25e98c4a04dc_15 (xs : List Entry) :
    review check_25e98c4a04dc_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25e98c4a04dc_15 x :=
  witness _ _
example : tests check_25e98c4a04dc_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第二十九条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志牌。
普遍禁止
-/
def check_9df9ff1376d5_29 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志牌", true⟩
theorem rule_9df9ff1376d5_29 (xs : List Entry) :
    review check_9df9ff1376d5_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9df9ff1376d5_29 x :=
  witness _ _
example : tests check_9df9ff1376d5_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第十六条（节选）　任何单位和个人不得在报纸、期刊、图书、广播、电视、音像制品、电子出版物、官方网络平台及其他公开场合宣传、使用非标准的地名。
普遍禁止
-/
def check_9d4a7a2729ee_16 : Rule := ⟨.publicActors, "任何单位和个人", "在报纸、期刊、图书、广播、电视、音像制品、电子出版物、官方网络平台及其他公开场合宣传、使用非标准的地名", true⟩
theorem rule_9d4a7a2729ee_16 (xs : List Entry) :
    review check_9d4a7a2729ee_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d4a7a2729ee_16 x :=
  witness _ _
example : tests check_9d4a7a2729ee_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第三十三条（节选）　任何单位和个人不得缩小居住区公共配套设施的建设规模、降低建设标准、改变其使用性质。
普遍禁止
-/
def check_e8fa2328d344_33 : Rule := ⟨.publicActors, "任何单位和个人", "缩小居住区公共配套设施的建设规模、降低建设标准、改变其使用性质", true⟩
theorem rule_e8fa2328d344_33 (xs : List Entry) :
    review check_e8fa2328d344_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8fa2328d344_33 x :=
  witness _ _
example : tests check_e8fa2328d344_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第二十七条（节选）　任何单位或者个人不得擅自改变河流生态廊道的功能和走向。
普遍禁止
-/
def check_9bd4cf5abcf3_27 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自改变河流生态廊道的功能和走向", true⟩
theorem rule_9bd4cf5abcf3_27 (xs : List Entry) :
    review check_9bd4cf5abcf3_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9bd4cf5abcf3_27 x :=
  witness _ _
example : tests check_9bd4cf5abcf3_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第五十四条（节选）　任何单位和个人不得损毁或者擅自移动。
普遍禁止
-/
def check_41d7b33bcc53_54 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者擅自移动", true⟩
theorem rule_41d7b33bcc53_54 (xs : List Entry) :
    review check_41d7b33bcc53_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41d7b33bcc53_54 x :=
  witness _ _
example : tests check_41d7b33bcc53_54 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第三十二条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、遗撒污泥。
普遍禁止
-/
def check_c61c57343173_32 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、遗撒污泥", true⟩
theorem rule_c61c57343173_32 (xs : List Entry) :
    review check_c61c57343173_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c61c57343173_32 x :=
  witness _ _
example : tests check_c61c57343173_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第八条（节选）　任何单位和个人都应当增强环境保护意识，遵守大气污染防治法律法规，自觉履行大气环境保护义务，践行绿色、低碳生产生活方式，积极参与保护大气环境的活动。
普遍义务
-/
def check_e5d34c41c2db_8 : Rule := ⟨.publicActors, "任何单位和个人都", "增强环境保护意识，遵守大气污染防治法律法规，自觉履行大气环境保护义务，践行绿色、低碳生产生活方式，积极参与保护大气环境的活动", false⟩
theorem rule_e5d34c41c2db_8 (xs : List Entry) :
    review check_e5d34c41c2db_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5d34c41c2db_8 x :=
  witness _ _
example : tests check_e5d34c41c2db_8 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第十三条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁大遗址保护标志。
普遍禁止
-/
def check_0dc2fec6ae05_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁大遗址保护标志", true⟩
theorem rule_0dc2fec6ae05_13 (xs : List Entry) :
    review check_0dc2fec6ae05_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0dc2fec6ae05_13 x :=
  witness _ _
example : tests check_0dc2fec6ae05_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第四条（节选）　任何组织和个人不得擅自设立宗教活动场所。
普遍禁止
-/
def check_6703b884312d_4 : Rule := ⟨.publicActors, "任何组织和个人", "擅自设立宗教活动场所", true⟩
theorem rule_6703b884312d_4 (xs : List Entry) :
    review check_6703b884312d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6703b884312d_4 x :=
  witness _ _
example : tests check_6703b884312d_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第十五条（节选）　任何组织和个人不得挪用或侵占宗教活动场所的合法财产。
普遍禁止
-/
def check_6703b884312d_15 : Rule := ⟨.publicActors, "任何组织和个人", "挪用或侵占宗教活动场所的合法财产", true⟩
theorem rule_6703b884312d_15 (xs : List Entry) :
    review check_6703b884312d_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6703b884312d_15 x :=
  witness _ _
example : tests check_6703b884312d_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第十条（节选）　乡(镇)人民政府、街道办事处应当做好本辖区内的就业失业人员登记和统计、就业岗位信息收集和发布、就业政策宣传等就业促进工作。
乡镇和街道职责
-/
def check_b038cac912cf_10 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "做好本辖区内的就业失业人员登记和统计、就业岗位信息收集和发布、就业政策宣传等就业促进工作", false⟩
theorem rule_b038cac912cf_10 (xs : List Entry) :
    review check_b038cac912cf_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b038cac912cf_10 x :=
  witness _ _
example : tests check_b038cac912cf_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第四十二条（节选）　任何单位和个人不得损坏农村生活垃圾收集、清运、处置设施。
普遍禁止
-/
def check_20990d653258_42 : Rule := ⟨.publicActors, "任何单位和个人", "损坏农村生活垃圾收集、清运、处置设施", true⟩
theorem rule_20990d653258_42 (xs : List Entry) :
    review check_20990d653258_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20990d653258_42 x :=
  witness _ _
example : tests check_20990d653258_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第四十七条（节选）　任何单位和个人不得擅自关闭、拆除、迁移环境卫生设施。
普遍禁止
-/
def check_20990d653258_47 : Rule := ⟨.publicActors, "任何单位和个人", "擅自关闭、拆除、迁移环境卫生设施", true⟩
theorem rule_20990d653258_47 (xs : List Entry) :
    review check_20990d653258_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20990d653258_47 x :=
  witness _ _
example : tests check_20990d653258_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第四十四条（节选）　任何单位和个人不得将污水管与雨水管连接。
普遍禁止
-/
def check_9d62371b0773_44 : Rule := ⟨.publicActors, "任何单位和个人", "将污水管与雨水管连接", true⟩
theorem rule_9d62371b0773_44 (xs : List Entry) :
    review check_9d62371b0773_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d62371b0773_44 x :=
  witness _ _
example : tests check_9d62371b0773_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第二十四条（节选）　各级人民政府、志愿服务工作委员会和有关部门应当对表现突出的志愿者组织和志愿者，以及其他对志愿服务有突出贡献的组织和个人给予表彰和奖励。
各级职责
-/
def check_f8cb3d6c8e7b_24 : Rule := ⟨.localLevels, "各级人民政府、志愿服务工作委员会和有关部门", "对表现突出的志愿者组织和志愿者，以及其他对志愿服务有突出贡献的组织和个人给予表彰和奖励", false⟩
theorem rule_f8cb3d6c8e7b_24 (xs : List Entry) :
    review check_f8cb3d6c8e7b_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8cb3d6c8e7b_24 x :=
  witness _ _
example : tests check_f8cb3d6c8e7b_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第十八条（节选）　任何单位和个人都应当自觉遵守法律法规和社会文明行为规范，参与文明行为促进活动。
普遍义务
-/
def check_fb6b8ec3676f_18 : Rule := ⟨.publicActors, "任何单位和个人都", "自觉遵守法律法规和社会文明行为规范，参与文明行为促进活动", false⟩
theorem rule_fb6b8ec3676f_18 (xs : List Entry) :
    review check_fb6b8ec3676f_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fb6b8ec3676f_18 x :=
  witness _ _
example : tests check_fb6b8ec3676f_18 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第九条（节选）　任何单位或者个人都不得擅自勘探发掘。
普遍禁止
-/
def check_188a14e6b874_9 : Rule := ⟨.publicActors, "任何单位或者个人都", "擅自勘探发掘", true⟩
theorem rule_188a14e6b874_9 (xs : List Entry) :
    review check_188a14e6b874_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_188a14e6b874_9 x :=
  witness _ _
example : tests check_188a14e6b874_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第六条（节选）　村（居）民委员会应当在镇人民政府、街道办事处指导下开展群众性消防工作。
村居委员会职责
-/
def check_1fe73089caaf_6 : Rule := ⟨.committees, "村（居）民委员会", "在镇人民政府、街道办事处指导下开展群众性消防工作", false⟩
theorem rule_1fe73089caaf_6 (xs : List Entry) :
    review check_1fe73089caaf_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fe73089caaf_6 x :=
  witness _ _
example : tests check_1fe73089caaf_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第二十一条（节选）　任何单位和个人不得在人员密集场所门窗、通道等位置设置影响逃生和灭火救援的障碍物。
普遍禁止
-/
def check_1fe73089caaf_21 : Rule := ⟨.publicActors, "任何单位和个人", "在人员密集场所门窗、通道等位置设置影响逃生和灭火救援的障碍物", true⟩
theorem rule_1fe73089caaf_21 (xs : List Entry) :
    review check_1fe73089caaf_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fe73089caaf_21 x :=
  witness _ _
example : tests check_1fe73089caaf_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第四十五条（节选）　任何单位或者个人不得销售、安装、使用不合格或者国家明令淘汰的燃气燃烧器具或者烟道、燃气连接管等配套设施、设备。
普遍禁止
-/
def check_4188d2d5268c_45 : Rule := ⟨.publicActors, "任何单位或者个人", "销售、安装、使用不合格或者国家明令淘汰的燃气燃烧器具或者烟道、燃气连接管等配套设施、设备", true⟩
theorem rule_4188d2d5268c_45 (xs : List Entry) :
    review check_4188d2d5268c_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4188d2d5268c_45 x :=
  witness _ _
example : tests check_4188d2d5268c_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第三十七条（节选）　任何单位和个人不得擅自关闭、拆除、迁移环境卫生设施。
普遍禁止
-/
def check_ab30fc61aa5b_37 : Rule := ⟨.publicActors, "任何单位和个人", "擅自关闭、拆除、迁移环境卫生设施", true⟩
theorem rule_ab30fc61aa5b_37 (xs : List Entry) :
    review check_ab30fc61aa5b_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab30fc61aa5b_37 x :=
  witness _ _
example : tests check_ab30fc61aa5b_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第七条（节选）　居（村）民委员会应当配合街道办事处、镇人民政府做好生活垃圾源头减量和分类投放的组织、动员、宣传、指导工作。
村居委员会职责
-/
def check_2a90d6335968_7 : Rule := ⟨.committees, "居（村）民委员会", "配合街道办事处、镇人民政府做好生活垃圾源头减量和分类投放的组织、动员、宣传、指导工作", false⟩
theorem rule_2a90d6335968_7 (xs : List Entry) :
    review check_2a90d6335968_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a90d6335968_7 x :=
  witness _ _
example : tests check_2a90d6335968_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第十四条（节选）　居（村）民委员会应当引导居民遵守生活垃圾管理有关规定，鼓励居民开展社区绿化活动，养成绿色生活方式。
村居委员会职责
-/
def check_67152250d4cb_14 : Rule := ⟨.committees, "居（村）民委员会", "引导居民遵守生活垃圾管理有关规定，鼓励居民开展社区绿化活动，养成绿色生活方式", false⟩
theorem rule_67152250d4cb_14 (xs : List Entry) :
    review check_67152250d4cb_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67152250d4cb_14 x :=
  witness _ _
example : tests check_67152250d4cb_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第二十条（节选）　居（村）民委员会应当在党组织领导下，组织居民依法完善居民公约、村规民约、村民自治章程，并报街道办事处或者镇人民政府备案。
村居委员会职责
-/
def check_67152250d4cb_20 : Rule := ⟨.committees, "居（村）民委员会", "在党组织领导下，组织居民依法完善居民公约、村规民约、村民自治章程，并报街道办事处或者镇人民政府备案", false⟩
theorem rule_67152250d4cb_20 (xs : List Entry) :
    review check_67152250d4cb_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67152250d4cb_20 x :=
  witness _ _
example : tests check_67152250d4cb_20 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第十一条（节选）　任何单位和个人不得挪用、截留职业教育经费。
普遍禁止
-/
def check_76cf1a8fa0d1_11 : Rule := ⟨.publicActors, "任何单位和个人", "挪用、截留职业教育经费", true⟩
theorem rule_76cf1a8fa0d1_11 (xs : List Entry) :
    review check_76cf1a8fa0d1_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76cf1a8fa0d1_11 x :=
  witness _ _
example : tests check_76cf1a8fa0d1_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第三十三条（节选）　村（居）民委员会应当结合当地实际，在村规民约或者居民公约中规定村（居）民保护饮用水水源的义务，落实保护措施。
村居委员会职责
-/
def check_316db6803b46_33 : Rule := ⟨.committees, "村（居）民委员会", "结合当地实际，在村规民约或者居民公约中规定村（居）民保护饮用水水源的义务，落实保护措施", false⟩
theorem rule_316db6803b46_33 (xs : List Entry) :
    review check_316db6803b46_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_316db6803b46_33 x :=
  witness _ _
example : tests check_316db6803b46_33 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
