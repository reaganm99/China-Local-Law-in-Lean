import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第九条（节选）　省人力资源社会保障部门应当会同有关部门编制省级社会保障卡居民服务一卡通应用项目清单；
会同办理
-/
def check_a0f37e75dc86_9 : Rule := ⟨.joint, "省人力资源社会保障部门", "会同有关部门", "编制省级社会保障卡居民服务一卡通应用项目清单"⟩
theorem rule_a0f37e75dc86_9 (e : Evidence) :
    review check_a0f37e75dc86_9 e = .complete ↔ fulfilled check_a0f37e75dc86_9 e :=
  complete_iff check_a0f37e75dc86_9 e
example : tests check_a0f37e75dc86_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第十八条（节选）　转让经营性公路收费权的，转让方应当书面告知签订原投资经营协议或者转让协议的交通运输主管部门。
书面方式
-/
def check_1fe930c4113d_18 : Rule := ⟨.written, "转让经营性公路收费权的，转让方", "书面", "告知签订原投资经营协议或者转让协议的交通运输主管部门"⟩
theorem rule_1fe930c4113d_18 (e : Evidence) :
    review check_1fe930c4113d_18 e = .complete ↔ fulfilled check_1fe930c4113d_18 e :=
  complete_iff check_1fe930c4113d_18 e
example : tests check_1fe930c4113d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第四十二条（节选）　需要关闭公路的情形消除后，公安机关应当及时开通高速公路和其他封闭式收费公路，
及时办理
-/
def check_1fe930c4113d_42 : Rule := ⟨.time, "需要关闭公路的情形消除后，公安机关", "及时", "开通高速公路和其他封闭式收费公路"⟩
theorem rule_1fe930c4113d_42 (e : Evidence) :
    review check_1fe930c4113d_42 e = .complete ↔ fulfilled check_1fe930c4113d_42 e :=
  complete_iff check_1fe930c4113d_42 e
example : tests check_1fe930c4113d_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第二十二条（节选）　教育督导机构应当按照国家有关规定实施学校校（园）长任期结束综合督导。
依指定依据办理
-/
def check_762e8b9b192b_22 : Rule := ⟨.basis, "教育督导机构", "按照国家有关规定", "实施学校校（园）长任期结束综合督导"⟩
theorem rule_762e8b9b192b_22 (e : Evidence) :
    review check_762e8b9b192b_22 e = .complete ↔ fulfilled check_762e8b9b192b_22 e :=
  complete_iff check_762e8b9b192b_22 e
example : tests check_762e8b9b192b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第三十二条（节选）　财政部门应当会同数据等有关部门建立健全数据资产管理制度，
会同办理
-/
def check_6b8312be9606_32 : Rule := ⟨.joint, "财政部门", "会同数据等有关部门", "建立健全数据资产管理制度"⟩
theorem rule_6b8312be9606_32 (e : Evidence) :
    review check_6b8312be9606_32 e = .complete ↔ fulfilled check_6b8312be9606_32 e :=
  complete_iff check_6b8312be9606_32 e
example : tests check_6b8312be9606_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第三十五条（节选）　数据主管部门应当会同有关部门对公共数据运营机构运营情况实施监督管理。
会同办理
-/
def check_6b8312be9606_35 : Rule := ⟨.joint, "数据主管部门", "会同有关部门", "对公共数据运营机构运营情况实施监督管理"⟩
theorem rule_6b8312be9606_35 (e : Evidence) :
    review check_6b8312be9606_35 e = .complete ↔ fulfilled check_6b8312be9606_35 e :=
  complete_iff check_6b8312be9606_35 e
example : tests check_6b8312be9606_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第六十二条（节选）　省有关部门应当按照国家规定制定重要数据目录，
依指定依据办理
-/
def check_6b8312be9606_62 : Rule := ⟨.basis, "省有关部门", "按照国家规定", "制定重要数据目录"⟩
theorem rule_6b8312be9606_62 (e : Evidence) :
    review check_6b8312be9606_62 e = .complete ↔ fulfilled check_6b8312be9606_62 e :=
  complete_iff check_6b8312be9606_62 e
example : tests check_6b8312be9606_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第三十二条（节选）　文物销售单位销售的文物应当按照国家有关规定作出记录，
依指定依据办理
-/
def check_42e7901bd425_32 : Rule := ⟨.basis, "文物销售单位销售的文物", "按照国家有关规定", "作出记录"⟩
theorem rule_42e7901bd425_32 (e : Evidence) :
    review check_42e7901bd425_32 e = .complete ↔ fulfilled check_42e7901bd425_32 e :=
  complete_iff check_42e7901bd425_32 e
example : tests check_42e7901bd425_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第二十四条（节选）　学校对有不良行为或者轻微违法行为的学生，应当如实告知其父母、其他监护人或者有关部门，
如实提供
-/
def check_46d6ebc11c89_24 : Rule := ⟨.truthful, "学校对有不良行为或者轻微违法行为的学生，", "如实", "告知其父母、其他监护人或者有关部门"⟩
theorem rule_46d6ebc11c89_24 (e : Evidence) :
    review check_46d6ebc11c89_24 e = .complete ↔ fulfilled check_46d6ebc11c89_24 e :=
  complete_iff check_46d6ebc11c89_24 e
example : tests check_46d6ebc11c89_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第三十九条（节选）　对可能危及未成年人人身安全的设施，经营管理单位应当定期进行维护，
周期办理
-/
def check_46d6ebc11c89_39 : Rule := ⟨.period, "对可能危及未成年人人身安全的设施，经营管理单位", "定期", "进行维护"⟩
theorem rule_46d6ebc11c89_39 (e : Evidence) :
    review check_46d6ebc11c89_39 e = .complete ↔ fulfilled check_46d6ebc11c89_39 e :=
  complete_iff check_46d6ebc11c89_39 e
example : tests check_46d6ebc11c89_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第五十条（节选）　对弃儿、孤儿和流浪乞讨等生活无着的未成年人，民政部门应当及时通知其父母、其他监护人或者流出地民政部门接回；
及时办理
-/
def check_46d6ebc11c89_50 : Rule := ⟨.time, "对弃儿、孤儿和流浪乞讨等生活无着的未成年人，民政部门", "及时", "通知其父母、其他监护人或者流出地民政部门接回"⟩
theorem rule_46d6ebc11c89_50 (e : Evidence) :
    review check_46d6ebc11c89_50 e = .complete ↔ fulfilled check_46d6ebc11c89_50 e :=
  complete_iff check_46d6ebc11c89_50 e
example : tests check_46d6ebc11c89_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第十九条（节选）　在本省使用的重点管理非道路移动机械应当按照国家和省有关规定进行信息编码登记、变更及注销，
依指定依据办理
-/
def check_8efdf5b0b9d4_19 : Rule := ⟨.basis, "在本省使用的重点管理非道路移动机械", "按照国家和省有关规定", "进行信息编码登记、变更及注销"⟩
theorem rule_8efdf5b0b9d4_19 (e : Evidence) :
    review check_8efdf5b0b9d4_19 e = .complete ↔ fulfilled check_8efdf5b0b9d4_19 e :=
  complete_iff check_8efdf5b0b9d4_19 e
example : tests check_8efdf5b0b9d4_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第二十九条（节选）　在用机动车定期排放检验不合格的，机动车排放检验机构应当书面通知送检人到汽车排放性能维护（维修）站进行维修，
书面方式
-/
def check_8efdf5b0b9d4_29 : Rule := ⟨.written, "在用机动车定期排放检验不合格的，机动车排放检验机构", "书面", "通知送检人到汽车排放性能维护（维修）站进行维修"⟩
theorem rule_8efdf5b0b9d4_29 (e : Evidence) :
    review check_8efdf5b0b9d4_29 e = .complete ↔ fulfilled check_8efdf5b0b9d4_29 e :=
  complete_iff check_8efdf5b0b9d4_29 e
example : tests check_8efdf5b0b9d4_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第四十四条（节选）　生态环境等有关部门依法对机动车和非道路移动机械排气污染防治情况进行监督检查时，被检查的单位和个人应当如实反映情况，
如实提供
-/
def check_8efdf5b0b9d4_44 : Rule := ⟨.truthful, "生态环境等有关部门依法对机动车和非道路移动机械排气污染防治情况进行监督检查时，被检查的单位和个人", "如实", "反映情况"⟩
theorem rule_8efdf5b0b9d4_44 (e : Evidence) :
    review check_8efdf5b0b9d4_44 e = .complete ↔ fulfilled check_8efdf5b0b9d4_44 e :=
  complete_iff check_8efdf5b0b9d4_44 e
example : tests check_8efdf5b0b9d4_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第十七条（节选）　在质量保证期内，因维修质量原因造成机动车故障、损坏、无法正常使用的，机动车维修经营者应当及时无偿返修，
及时办理
-/
def check_dfc0bd9a91ff_17 : Rule := ⟨.time, "在质量保证期内，因维修质量原因造成机动车故障、损坏、无法正常使用的，机动车维修经营者", "及时", "无偿返修"⟩
theorem rule_dfc0bd9a91ff_17 (e : Evidence) :
    review check_dfc0bd9a91ff_17 e = .complete ↔ fulfilled check_dfc0bd9a91ff_17 e :=
  complete_iff check_dfc0bd9a91ff_17 e
example : tests check_dfc0bd9a91ff_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第十一条（节选）　核电厂的选址、设计、建造、运行和退役应当按照国家规定办理相关手续，
依指定依据办理
-/
def check_933d4736365f_11 : Rule := ⟨.basis, "核电厂的选址、设计、建造、运行和退役", "按照国家规定", "办理相关手续"⟩
theorem rule_933d4736365f_11 (e : Evidence) :
    review check_933d4736365f_11 e = .complete ↔ fulfilled check_933d4736365f_11 e :=
  complete_iff check_933d4736365f_11 e
example : tests check_933d4736365f_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第二十三条（节选）　机关、团体、企业事业单位和其他组织应当定期对本单位保管的保管期限届满的档案进行鉴定，
周期办理
-/
def check_65364a9ef3d4_23 : Rule := ⟨.period, "机关、团体、企业事业单位和其他组织", "定期", "对本单位保管的保管期限届满的档案进行鉴定"⟩
theorem rule_65364a9ef3d4_23 (e : Evidence) :
    review check_65364a9ef3d4_23 e = .complete ↔ fulfilled check_65364a9ef3d4_23 e :=
  complete_iff check_65364a9ef3d4_23 e
example : tests check_65364a9ef3d4_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第二十七条（节选）　机关、团体、企业事业单位和其他组织以及公民根据经济建设、国防建设、教学科研和其他工作的需要，利用档案馆未开放的档案，应当按照国家有关规定履行相关手续。
依指定依据办理
-/
def check_65364a9ef3d4_27 : Rule := ⟨.basis, "机关、团体、企业事业单位和其他组织以及公民根据经济建设、国防建设、教学科研和其他工作的需要，利用档案馆未开放的档案，", "按照国家有关规定", "履行相关手续"⟩
theorem rule_65364a9ef3d4_27 (e : Evidence) :
    review check_65364a9ef3d4_27 e = .complete ↔ fulfilled check_65364a9ef3d4_27 e :=
  complete_iff check_65364a9ef3d4_27 e
example : tests check_65364a9ef3d4_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第二十六条（节选）　检验检测机构发现被检对象不符合法定要求或者强制性标准，可能存在严重危害环境或者公共安全情形的，应当立即向有关检验检测监督管理部门报告，
立即办理
-/
def check_b8e7e3acf88d_26 : Rule := ⟨.time, "检验检测机构发现被检对象不符合法定要求或者强制性标准，可能存在严重危害环境或者公共安全情形的，", "立即", "向有关检验检测监督管理部门报告"⟩
theorem rule_b8e7e3acf88d_26 (e : Evidence) :
    review check_b8e7e3acf88d_26 e = .complete ↔ fulfilled check_b8e7e3acf88d_26 e :=
  complete_iff check_b8e7e3acf88d_26 e
example : tests check_b8e7e3acf88d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第二十九条（节选）　市场监管部门应当会同其他检验检测监督管理部门建立检验检测联合监管、信息共享机制，
会同办理
-/
def check_b8e7e3acf88d_29 : Rule := ⟨.joint, "市场监管部门", "会同其他检验检测监督管理部门", "建立检验检测联合监管、信息共享机制"⟩
theorem rule_b8e7e3acf88d_29 (e : Evidence) :
    review check_b8e7e3acf88d_29 e = .complete ↔ fulfilled check_b8e7e3acf88d_29 e :=
  complete_iff check_b8e7e3acf88d_29 e
example : tests check_b8e7e3acf88d_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第四十六条（节选）　媒体应当免费刊播相关公益节目。
免费办理
-/
def check_fa87354493a0_46 : Rule := ⟨.free, "媒体", "免费", "刊播相关公益节目"⟩
theorem rule_fa87354493a0_46 (e : Evidence) :
    review check_fa87354493a0_46 e = .complete ↔ fulfilled check_fa87354493a0_46 e :=
  complete_iff check_fa87354493a0_46 e
example : tests check_fa87354493a0_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第十七条（节选）　医疗卫生机构、殡仪馆、殡仪服务站发现身份不明、非正常死亡或者不能确定死亡性质的逝者，应当及时告知公安机关。
及时办理
-/
def check_13b1277af2ef_17 : Rule := ⟨.time, "医疗卫生机构、殡仪馆、殡仪服务站发现身份不明、非正常死亡或者不能确定死亡性质的逝者，", "及时", "告知公安机关"⟩
theorem rule_13b1277af2ef_17 (e : Evidence) :
    review check_13b1277af2ef_17 e = .complete ↔ fulfilled check_13b1277af2ef_17 e :=
  complete_iff check_13b1277af2ef_17 e
example : tests check_13b1277af2ef_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第三十二条（节选）　省发展改革部门应当会同民政、财政、市场监督管理部门制定殡葬服务收费管理办法，
会同办理
-/
def check_13b1277af2ef_32 : Rule := ⟨.joint, "省发展改革部门", "会同民政、财政、市场监督管理部门", "制定殡葬服务收费管理办法"⟩
theorem rule_13b1277af2ef_32 (e : Evidence) :
    review check_13b1277af2ef_32 e = .complete ↔ fulfilled check_13b1277af2ef_32 e :=
  complete_iff check_13b1277af2ef_32 e
example : tests check_13b1277af2ef_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第四十四条（节选）　殡仪馆、公墓、骨灰堂的运营管理单位应当每年向县（市、区）民政部门报送年度工作报告。
逐年办理
-/
def check_13b1277af2ef_44 : Rule := ⟨.period, "殡仪馆、公墓、骨灰堂的运营管理单位", "每年", "向县（市、区）民政部门报送年度工作报告"⟩
theorem rule_13b1277af2ef_44 (e : Evidence) :
    review check_13b1277af2ef_44 e = .complete ↔ fulfilled check_13b1277af2ef_44 e :=
  complete_iff check_13b1277af2ef_44 e
example : tests check_13b1277af2ef_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第二十九条（节选）　设区的市、县（市）人民政府城乡规划主管部门审批运输机场净空保护区域内的建设项目，应当书面征求运输机场所在地地区民用航空管理机构的意见。
书面方式
-/
def check_7995fee0d640_29 : Rule := ⟨.written, "设区的市、县（市）人民政府城乡规划主管部门审批运输机场净空保护区域内的建设项目，", "书面", "征求运输机场所在地地区民用航空管理机构的意见"⟩
theorem rule_7995fee0d640_29 (e : Evidence) :
    review check_7995fee0d640_29 e = .complete ↔ fulfilled check_7995fee0d640_29 e :=
  complete_iff check_7995fee0d640_29 e
example : tests check_7995fee0d640_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第三十三条（节选）　民用航空无线电专用频率受到干扰时，机场管理机构和地区民用航空管理机构应当立即采取排查措施，
立即办理
-/
def check_7995fee0d640_33 : Rule := ⟨.time, "民用航空无线电专用频率受到干扰时，机场管理机构和地区民用航空管理机构", "立即", "采取排查措施"⟩
theorem rule_7995fee0d640_33 (e : Evidence) :
    review check_7995fee0d640_33 e = .complete ↔ fulfilled check_7995fee0d640_33 e :=
  complete_iff check_7995fee0d640_33 e
example : tests check_7995fee0d640_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第三十八条（节选）　按照国家投资项目管理规定实行审批制、核准制的通用机场建设项目，其项目法人应当按照国家规定编制有关申请文件，
依指定依据办理
-/
def check_7995fee0d640_38 : Rule := ⟨.basis, "按照国家投资项目管理规定实行审批制、核准制的通用机场建设项目，其项目法人", "按照国家规定", "编制有关申请文件"⟩
theorem rule_7995fee0d640_38 (e : Evidence) :
    review check_7995fee0d640_38 e = .complete ↔ fulfilled check_7995fee0d640_38 e :=
  complete_iff check_7995fee0d640_38 e
example : tests check_7995fee0d640_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第六十四条（节选）　对于虚假或者失实的报道，相关新闻媒体应当及时澄清、消除影响。
及时办理
-/
def check_4db926376db4_64 : Rule := ⟨.time, "对于虚假或者失实的报道，相关新闻媒体", "及时", "澄清、消除影响"⟩
theorem rule_4db926376db4_64 (e : Evidence) :
    review check_4db926376db4_64 e = .complete ↔ fulfilled check_4db926376db4_64 e :=
  complete_iff check_4db926376db4_64 e
example : tests check_4db926376db4_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第二十四条（节选）　水上搜救中心接到水上险情报告，应当立即核实险情。
立即办理
-/
def check_87c1b1e47fd8_24 : Rule := ⟨.time, "水上搜救中心接到水上险情报告，", "立即", "核实险情"⟩
theorem rule_87c1b1e47fd8_24 (e : Evidence) :
    review check_87c1b1e47fd8_24 e = .complete ↔ fulfilled check_87c1b1e47fd8_24 e :=
  complete_iff check_87c1b1e47fd8_24 e
example : tests check_87c1b1e47fd8_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第二十七条（节选）　接到水上搜寻救助指令的船舶、设施、航空器、单位和人员应当立即执行指令，
立即办理
-/
def check_87c1b1e47fd8_27 : Rule := ⟨.time, "接到水上搜寻救助指令的船舶、设施、航空器、单位和人员", "立即", "执行指令"⟩
theorem rule_87c1b1e47fd8_27 (e : Evidence) :
    review check_87c1b1e47fd8_27 e = .complete ↔ fulfilled check_87c1b1e47fd8_27 e :=
  complete_iff check_87c1b1e47fd8_27 e
example : tests check_87c1b1e47fd8_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第三十一条（节选）　决定终止水上搜寻救助行动的，水上搜救中心应当及时向参加水上搜寻救助行动的船舶、设施、航空器、单位和人员通报。
及时办理
-/
def check_87c1b1e47fd8_31 : Rule := ⟨.time, "决定终止水上搜寻救助行动的，水上搜救中心", "及时", "向参加水上搜寻救助行动的船舶、设施、航空器、单位和人员通报"⟩
theorem rule_87c1b1e47fd8_31 (e : Evidence) :
    review check_87c1b1e47fd8_31 e = .complete ↔ fulfilled check_87c1b1e47fd8_31 e :=
  complete_iff check_87c1b1e47fd8_31 e
example : tests check_87c1b1e47fd8_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第十九条（节选）　对被鉴定为病险水库的，地方各级人民政府应当及时采取除险加固等措施，
及时办理
-/
def check_d62f180aa3a4_19 : Rule := ⟨.time, "对被鉴定为病险水库的，地方各级人民政府", "及时", "采取除险加固等措施"⟩
theorem rule_d62f180aa3a4_19 (e : Evidence) :
    review check_d62f180aa3a4_19 e = .complete ↔ fulfilled check_d62f180aa3a4_19 e :=
  complete_iff check_d62f180aa3a4_19 e
example : tests check_d62f180aa3a4_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第十八条（节选）　水行政主管部门依法发布水文情报预报，环境保护行政主管部门依法发布水环境状况信息，应当按照国家规定加强协调配合。
依指定依据办理
-/
def check_ea3356327426_18 : Rule := ⟨.basis, "水行政主管部门依法发布水文情报预报，环境保护行政主管部门依法发布水环境状况信息，", "按照国家规定", "加强协调配合"⟩
theorem rule_ea3356327426_18 (e : Evidence) :
    review check_ea3356327426_18 e = .complete ↔ fulfilled check_ea3356327426_18 e :=
  complete_iff check_ea3356327426_18 e
example : tests check_ea3356327426_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第三十一条（节选）　水文监测人员在河道、公路、桥梁上进行水文监测时，应当按照国家有关规定设置警示标志，
依指定依据办理
-/
def check_ea3356327426_31 : Rule := ⟨.basis, "水文监测人员在河道、公路、桥梁上进行水文监测时，", "按照国家有关规定", "设置警示标志"⟩
theorem rule_ea3356327426_31 (e : Evidence) :
    review check_ea3356327426_31 e = .complete ↔ fulfilled check_ea3356327426_31 e :=
  complete_iff check_ea3356327426_31 e
example : tests check_ea3356327426_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第六十四条（节选）　化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、危险废物填埋场、垃圾填埋场等的运营、管理单位，应当按照国家和省有关规定采取措施，
依指定依据办理
-/
def check_68c7c935e7ba_64 : Rule := ⟨.basis, "化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、危险废物填埋场、垃圾填埋场等的运营、管理单位，", "按照国家和省有关规定", "采取措施"⟩
theorem rule_68c7c935e7ba_64 (e : Evidence) :
    review check_68c7c935e7ba_64 e = .complete ↔ fulfilled check_68c7c935e7ba_64 e :=
  complete_iff check_68c7c935e7ba_64 e
example : tests check_68c7c935e7ba_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第四十一条（节选）　利用水利工程供水改善水环境，应当按照省人民政府的规定缴纳水费。
依指定依据办理
-/
def check_2ec49ccdef84_41 : Rule := ⟨.basis, "利用水利工程供水改善水环境，", "按照省人民政府的规定", "缴纳水费"⟩
theorem rule_2ec49ccdef84_41 (e : Evidence) :
    review check_2ec49ccdef84_41 e = .complete ↔ fulfilled check_2ec49ccdef84_41 e :=
  complete_iff check_2ec49ccdef84_41 e
example : tests check_2ec49ccdef84_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第二十八条（节选）　桥梁施工期间，建设单位、施工单位应当按照国家有关规定采取相应措施，
依指定依据办理
-/
def check_cea0c0e1bcaa_28 : Rule := ⟨.basis, "桥梁施工期间，建设单位、施工单位", "按照国家有关规定", "采取相应措施"⟩
theorem rule_cea0c0e1bcaa_28 (e : Evidence) :
    review check_cea0c0e1bcaa_28 e = .complete ↔ fulfilled check_cea0c0e1bcaa_28 e :=
  complete_iff check_cea0c0e1bcaa_28 e
example : tests check_cea0c0e1bcaa_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第三十五条（节选）　水路交通运输经营人应当按照统计法律、法规的规定报送统计信息。
依指定依据办理
-/
def check_cea0c0e1bcaa_35 : Rule := ⟨.basis, "水路交通运输经营人", "按照统计法律、法规的规定", "报送统计信息"⟩
theorem rule_cea0c0e1bcaa_35 (e : Evidence) :
    review check_cea0c0e1bcaa_35 e = .complete ↔ fulfilled check_cea0c0e1bcaa_35 e :=
  complete_iff check_cea0c0e1bcaa_35 e
example : tests check_cea0c0e1bcaa_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第十二条（节选）　水行政主管部门应当按照河道分级管理权限制定河道管理名录，
依指定依据办理
-/
def check_8acff79b0580_12 : Rule := ⟨.basis, "水行政主管部门", "按照河道分级管理权限", "制定河道管理名录"⟩
theorem rule_8acff79b0580_12 (e : Evidence) :
    review check_8acff79b0580_12 e = .complete ↔ fulfilled check_8acff79b0580_12 e :=
  complete_iff check_8acff79b0580_12 e
example : tests check_8acff79b0580_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第四十四条（节选）　从事河道采砂的单位或者个人应当按照河道采砂许可证规定的要求进行采砂作业，
依指定依据办理
-/
def check_8acff79b0580_44 : Rule := ⟨.basis, "从事河道采砂的单位或者个人", "按照河道采砂许可证规定的要求", "进行采砂作业"⟩
theorem rule_8acff79b0580_44 (e : Evidence) :
    review check_8acff79b0580_44 e = .complete ↔ fulfilled check_8acff79b0580_44 e :=
  complete_iff check_8acff79b0580_44 e
example : tests check_8acff79b0580_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第十四条（节选）　省司法行政部门应当会同有关部门建立健全法律服务资源依法跨区域流动机制。
会同办理
-/
def check_32614bfcebe5_14 : Rule := ⟨.joint, "省司法行政部门", "会同有关部门", "建立健全法律服务资源依法跨区域流动机制"⟩
theorem rule_32614bfcebe5_14 (e : Evidence) :
    review check_32614bfcebe5_14 e = .complete ↔ fulfilled check_32614bfcebe5_14 e :=
  complete_iff check_32614bfcebe5_14 e
example : tests check_32614bfcebe5_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第三十二条（节选）　法律帮助通知书直接送达现场值班律师的，值班律师应当及时报告法律援助机构。
及时办理
-/
def check_32614bfcebe5_32 : Rule := ⟨.time, "法律帮助通知书直接送达现场值班律师的，值班律师", "及时", "报告法律援助机构"⟩
theorem rule_32614bfcebe5_32 (e : Evidence) :
    review check_32614bfcebe5_32 e = .complete ↔ fulfilled check_32614bfcebe5_32 e :=
  complete_iff check_32614bfcebe5_32 e
example : tests check_32614bfcebe5_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第二十八条（节选）　有关部门和单位应当按照国家和省有关规定向地图编制单位提供编制地图所需的现势资料和信息。
依指定依据办理
-/
def check_c6c452e0011e_28 : Rule := ⟨.basis, "有关部门和单位", "按照国家和省有关规定", "向地图编制单位提供编制地图所需的现势资料和信息"⟩
theorem rule_c6c452e0011e_28 (e : Evidence) :
    review check_c6c452e0011e_28 e = .complete ↔ fulfilled check_c6c452e0011e_28 e :=
  complete_iff check_c6c452e0011e_28 e
example : tests check_c6c452e0011e_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第五十三条（节选）　测绘地理信息主管部门组织开展测绘成果质量监督检查，应当每年按比例随机抽检测绘地理信息项目质量，
逐年办理
-/
def check_c6c452e0011e_53 : Rule := ⟨.period, "测绘地理信息主管部门组织开展测绘成果质量监督检查，", "每年", "按比例随机抽检测绘地理信息项目质量"⟩
theorem rule_c6c452e0011e_53 (e : Evidence) :
    review check_c6c452e0011e_53 e = .complete ↔ fulfilled check_c6c452e0011e_53 e :=
  complete_iff check_c6c452e0011e_53 e
example : tests check_c6c452e0011e_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第六条（节选）　沿海县级以上地方人民政府应当每年向本级人民代表大会及其常务委员会报告本地区海洋生态环境状况和海洋生态环境保护目标完成情况。
逐年办理
-/
def check_aed9ba28e3b9_6 : Rule := ⟨.period, "沿海县级以上地方人民政府", "每年", "向本级人民代表大会及其常务委员会报告本地区海洋生态环境状况和海洋生态环境保护目标完成情况"⟩
theorem rule_aed9ba28e3b9_6 (e : Evidence) :
    review check_aed9ba28e3b9_6 e = .complete ↔ fulfilled check_aed9ba28e3b9_6 e :=
  complete_iff check_aed9ba28e3b9_6 e
example : tests check_aed9ba28e3b9_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第九条（节选）　在经营场所内，消费者人身、财产安全遇到危险的，经营者应当及时给予必要的救助。
及时办理
-/
def check_5105daa0642a_9 : Rule := ⟨.time, "在经营场所内，消费者人身、财产安全遇到危险的，经营者", "及时", "给予必要的救助"⟩
theorem rule_5105daa0642a_9 (e : Evidence) :
    review check_5105daa0642a_9 e = .complete ↔ fulfilled check_5105daa0642a_9 e :=
  complete_iff check_5105daa0642a_9 e
example : tests check_5105daa0642a_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第十七条（节选）　在发生或者可能发生信息泄露、丢失时，应当立即采取补救措施，
立即办理
-/
def check_5105daa0642a_17 : Rule := ⟨.time, "在发生或者可能发生信息泄露、丢失时，", "立即", "采取补救措施"⟩
theorem rule_5105daa0642a_17 (e : Evidence) :
    review check_5105daa0642a_17 e = .complete ↔ fulfilled check_5105daa0642a_17 e :=
  complete_iff check_5105daa0642a_17 e
example : tests check_5105daa0642a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第四十二条（节选）　住宅区的物业服务企业对管理区域内的消防安全违法行为应当及时采取合理措施予以制止、向有关部门报告并协助处理。
及时办理
-/
def check_01a9c73ee46d_42 : Rule := ⟨.time, "住宅区的物业服务企业对管理区域内的消防安全违法行为", "及时", "采取合理措施予以制止、向有关部门报告并协助处理"⟩
theorem rule_01a9c73ee46d_42 (e : Evidence) :
    review check_01a9c73ee46d_42 e = .complete ↔ fulfilled check_01a9c73ee46d_42 e :=
  complete_iff check_01a9c73ee46d_42 e
example : tests check_01a9c73ee46d_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第五十六条（节选）　广播、电视、报刊、互联网等媒体应当定期安排时段或者版面发布消防安全公益信息，
周期办理
-/
def check_01a9c73ee46d_56 : Rule := ⟨.period, "广播、电视、报刊、互联网等媒体", "定期", "安排时段或者版面发布消防安全公益信息"⟩
theorem rule_01a9c73ee46d_56 (e : Evidence) :
    review check_01a9c73ee46d_56 e = .complete ↔ fulfilled check_01a9c73ee46d_56 e :=
  complete_iff check_01a9c73ee46d_56 e
example : tests check_01a9c73ee46d_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第六十五条（节选）　人员密集场所发生火灾，该场所的现场工作人员应当立即组织、引导在场人员疏散。
立即办理
-/
def check_01a9c73ee46d_65 : Rule := ⟨.time, "人员密集场所发生火灾，该场所的现场工作人员", "立即", "组织、引导在场人员疏散"⟩
theorem rule_01a9c73ee46d_65 (e : Evidence) :
    review check_01a9c73ee46d_65 e = .complete ↔ fulfilled check_01a9c73ee46d_65 e :=
  complete_iff check_01a9c73ee46d_65 e
example : tests check_01a9c73ee46d_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第八条（节选）　水行政主管部门应当会同有关部门按照湖泊保护规划划定湖泊的具体保护范围，
会同办理
-/
def check_d6e230d5e98c_8 : Rule := ⟨.joint, "水行政主管部门", "会同有关部门", "按照湖泊保护规划划定湖泊的具体保护范围"⟩
theorem rule_d6e230d5e98c_8 (e : Evidence) :
    review check_d6e230d5e98c_8 e = .complete ↔ fulfilled check_d6e230d5e98c_8 e :=
  complete_iff check_d6e230d5e98c_8 e
example : tests check_d6e230d5e98c_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第十五条（节选）　施工结束后，应当及时平整湖底，
及时办理
-/
def check_d6e230d5e98c_15 : Rule := ⟨.time, "施工结束后，", "及时", "平整湖底"⟩
theorem rule_d6e230d5e98c_15 (e : Evidence) :
    review check_d6e230d5e98c_15 e = .complete ↔ fulfilled check_d6e230d5e98c_15 e :=
  complete_iff check_d6e230d5e98c_15 e
example : tests check_d6e230d5e98c_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第三十二条（节选）　发生污染事故或者其他突发事件，造成或者可能造成湿地污染的，有关单位和个人应当立即采取必要的处置措施，
立即办理
-/
def check_76bd6ac33b75_32 : Rule := ⟨.time, "发生污染事故或者其他突发事件，造成或者可能造成湿地污染的，有关单位和个人", "立即", "采取必要的处置措施"⟩
theorem rule_76bd6ac33b75_32 (e : Evidence) :
    review check_76bd6ac33b75_32 e = .complete ↔ fulfilled check_76bd6ac33b75_32 e :=
  complete_iff check_76bd6ac33b75_32 e
example : tests check_76bd6ac33b75_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第十四条（节选）　燃气场站工程、市政中高压燃气管道工程的初步设计文件应当按照省政府确定的项目管理权限报燃气主管部门审查批准。
依指定依据办理
-/
def check_bd58f25bb91e_14 : Rule := ⟨.basis, "燃气场站工程、市政中高压燃气管道工程的初步设计文件", "按照省政府确定的项目管理权限", "报燃气主管部门审查批准"⟩
theorem rule_bd58f25bb91e_14 (e : Evidence) :
    review check_bd58f25bb91e_14 e = .complete ↔ fulfilled check_bd58f25bb91e_14 e :=
  complete_iff check_bd58f25bb91e_14 e
example : tests check_bd58f25bb91e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第五十二条（节选）　燃气事故发生后，燃气经营者应当立即启动本单位燃气安全事故应急预案，
立即办理
-/
def check_bd58f25bb91e_52 : Rule := ⟨.time, "燃气事故发生后，燃气经营者", "立即", "启动本单位燃气安全事故应急预案"⟩
theorem rule_bd58f25bb91e_52 (e : Evidence) :
    review check_bd58f25bb91e_52 e = .complete ↔ fulfilled check_bd58f25bb91e_52 e :=
  complete_iff check_bd58f25bb91e_52 e
example : tests check_bd58f25bb91e_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第三十二条（节选）　学校、医院等单位应当定期开展烟草烟雾危害和控制吸烟的宣传教育活动。
周期办理
-/
def check_2229c3ad0e74_32 : Rule := ⟨.period, "学校、医院等单位", "定期", "开展烟草烟雾危害和控制吸烟的宣传教育活动"⟩
theorem rule_2229c3ad0e74_32 (e : Evidence) :
    review check_2229c3ad0e74_32 e = .complete ↔ fulfilled check_2229c3ad0e74_32 e :=
  complete_iff check_2229c3ad0e74_32 e
example : tests check_2229c3ad0e74_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第五十条（节选）　爱卫办应当向社会公布监督考核结果。
社会公开
-/
def check_2229c3ad0e74_50 : Rule := ⟨.publicNotice, "爱卫办", "向社会", "公布监督考核结果"⟩
theorem rule_2229c3ad0e74_50 (e : Evidence) :
    review check_2229c3ad0e74_50 e = .complete ↔ fulfilled check_2229c3ad0e74_50 e :=
  complete_iff check_2229c3ad0e74_50 e
example : tests check_2229c3ad0e74_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第二十六条（节选）　住宅小区的业主大会、业主委员会作出的决定，应当书面告知社区居（村）民委员会。
书面方式
-/
def check_4ba1afce5484_26 : Rule := ⟨.written, "住宅小区的业主大会、业主委员会作出的决定，", "书面", "告知社区居（村）民委员会"⟩
theorem rule_4ba1afce5484_26 (e : Evidence) :
    review check_4ba1afce5484_26 e = .complete ↔ fulfilled check_4ba1afce5484_26 e :=
  complete_iff check_4ba1afce5484_26 e
example : tests check_4ba1afce5484_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第八条（节选）　开发区等各类园区的管理机构（以下称园区管理机构）应当按照国家和省有关规定建立园区生态环境保护责任制度，
依指定依据办理
-/
def check_494db03361b4_8 : Rule := ⟨.basis, "开发区等各类园区的管理机构（以下称园区管理机构）", "按照国家和省有关规定", "建立园区生态环境保护责任制度"⟩
theorem rule_494db03361b4_8 (e : Evidence) :
    review check_494db03361b4_8 e = .complete ↔ fulfilled check_494db03361b4_8 e :=
  complete_iff check_494db03361b4_8 e
example : tests check_494db03361b4_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第二十八条（节选）　县级以上地方人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况；
逐年办理
-/
def check_494db03361b4_28 : Rule := ⟨.period, "县级以上地方人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况"⟩
theorem rule_494db03361b4_28 (e : Evidence) :
    review check_494db03361b4_28 e = .complete ↔ fulfilled check_494db03361b4_28 e :=
  complete_iff check_494db03361b4_28 e
example : tests check_494db03361b4_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第五十四条（节选）　省发展改革部门应当会同财政、生态环境等部门制定完善排污权有偿使用价格政策。
会同办理
-/
def check_494db03361b4_54 : Rule := ⟨.joint, "省发展改革部门", "会同财政、生态环境等部门", "制定完善排污权有偿使用价格政策"⟩
theorem rule_494db03361b4_54 (e : Evidence) :
    review check_494db03361b4_54 e = .complete ↔ fulfilled check_494db03361b4_54 e :=
  complete_iff check_494db03361b4_54 e
example : tests check_494db03361b4_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第五十九条（节选）　建筑工地、物料堆放场所、码头、矿山和绿化施工、预拌混凝土生产等管理单位或者企业应当按照法律、法规和有关规定做好扬尘污染防治工作。
依指定依据办理
-/
def check_494db03361b4_59 : Rule := ⟨.basis, "建筑工地、物料堆放场所、码头、矿山和绿化施工、预拌混凝土生产等管理单位或者企业", "按照法律、法规和有关规定", "做好扬尘污染防治工作"⟩
theorem rule_494db03361b4_59 (e : Evidence) :
    review check_494db03361b4_59 e = .complete ↔ fulfilled check_494db03361b4_59 e :=
  complete_iff check_494db03361b4_59 e
example : tests check_494db03361b4_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第六十五条（节选）　省生态环境主管部门应当会同有关部门研究建立新污染物调查、监测、筛查、评估、管控制度和标准。
会同办理
-/
def check_494db03361b4_65 : Rule := ⟨.joint, "省生态环境主管部门", "会同有关部门", "研究建立新污染物调查、监测、筛查、评估、管控制度和标准"⟩
theorem rule_494db03361b4_65 (e : Evidence) :
    review check_494db03361b4_65 e = .complete ↔ fulfilled check_494db03361b4_65 e :=
  complete_iff check_494db03361b4_65 e
example : tests check_494db03361b4_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第二十条（节选）　省生态环境主管部门应当会同有关部门编制生物多样性红色名录、生态环境质量指示物种清单等；
会同办理
-/
def check_022ee3b00685_20 : Rule := ⟨.joint, "省生态环境主管部门", "会同有关部门", "编制生物多样性红色名录、生态环境质量指示物种清单等"⟩
theorem rule_022ee3b00685_20 (e : Evidence) :
    review check_022ee3b00685_20 e = .complete ↔ fulfilled check_022ee3b00685_20 e :=
  complete_iff check_022ee3b00685_20 e
example : tests check_022ee3b00685_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第二十七条（节选）　有关部门和单位应当及时组织调查、鉴定；
及时办理
-/
def check_022ee3b00685_27 : Rule := ⟨.time, "有关部门和单位", "及时", "组织调查、鉴定"⟩
theorem rule_022ee3b00685_27 (e : Evidence) :
    review check_022ee3b00685_27 e = .complete ↔ fulfilled check_022ee3b00685_27 e :=
  complete_iff check_022ee3b00685_27 e
example : tests check_022ee3b00685_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第二十八条（节选）　农业农村、林业等部门应当会同有关部门加强对野生动物放生活动的规范和引导。
会同办理
-/
def check_022ee3b00685_28 : Rule := ⟨.joint, "农业农村、林业等部门", "会同有关部门", "加强对野生动物放生活动的规范和引导"⟩
theorem rule_022ee3b00685_28 (e : Evidence) :
    review check_022ee3b00685_28 e = .complete ↔ fulfilled check_022ee3b00685_28 e :=
  complete_iff check_022ee3b00685_28 e
example : tests check_022ee3b00685_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第十八条（节选）　架空电力线路走廊通过林地或者涉及非林地林木时，需要砍伐、清除林木的，应当按照有关法律、法规规定办理占用林地、林木采伐手续。
依指定依据办理
-/
def check_f19cabe5c762_18 : Rule := ⟨.basis, "架空电力线路走廊通过林地或者涉及非林地林木时，需要砍伐、清除林木的，", "按照有关法律、法规规定", "办理占用林地、林木采伐手续"⟩
theorem rule_f19cabe5c762_18 (e : Evidence) :
    review check_f19cabe5c762_18 e = .complete ↔ fulfilled check_f19cabe5c762_18 e :=
  complete_iff check_f19cabe5c762_18 e
example : tests check_f19cabe5c762_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第二十六条（节选）　可再生能源发电应当按照国家规定实行保障性收购制度。
依指定依据办理
-/
def check_f19cabe5c762_26 : Rule := ⟨.basis, "可再生能源发电", "按照国家规定", "实行保障性收购制度"⟩
theorem rule_f19cabe5c762_26 (e : Evidence) :
    review check_f19cabe5c762_26 e = .complete ↔ fulfilled check_f19cabe5c762_26 e :=
  complete_iff check_f19cabe5c762_26 e
example : tests check_f19cabe5c762_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第三十九条（节选）　社会保险经办机构、社会保险费征收机构、社会保险基金财政专户管理机构应当定期进行内部检查和评估，
周期办理
-/
def check_c4ffbea6240c_39 : Rule := ⟨.period, "社会保险经办机构、社会保险费征收机构、社会保险基金财政专户管理机构", "定期", "进行内部检查和评估"⟩
theorem rule_c4ffbea6240c_39 (e : Evidence) :
    review check_c4ffbea6240c_39 e = .complete ↔ fulfilled check_c4ffbea6240c_39 e :=
  complete_iff check_c4ffbea6240c_39 e
example : tests check_c4ffbea6240c_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第五十条（节选）　社会保险行政部门应当向社会公开社会保险基金违法违规问题举报方式，
社会公开
-/
def check_c4ffbea6240c_50 : Rule := ⟨.publicNotice, "社会保险行政部门", "向社会", "公开社会保险基金违法违规问题举报方式"⟩
theorem rule_c4ffbea6240c_50 (e : Evidence) :
    review check_c4ffbea6240c_50 e = .complete ↔ fulfilled check_c4ffbea6240c_50 e :=
  complete_iff check_c4ffbea6240c_50 e
example : tests check_c4ffbea6240c_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第十二条（节选）　税务机关在征缴过程中发现缴费单位申报不实的，应当及时将缴费单位实际的职工工资总额、职工工资收入提供给社会保险经办机构，
及时办理
-/
def check_5503d16dbad6_12 : Rule := ⟨.time, "税务机关在征缴过程中发现缴费单位申报不实的，", "及时", "将缴费单位实际的职工工资总额、职工工资收入提供给社会保险经办机构"⟩
theorem rule_5503d16dbad6_12 (e : Evidence) :
    review check_5503d16dbad6_12 e = .complete ↔ fulfilled check_5503d16dbad6_12 e :=
  complete_iff check_5503d16dbad6_12 e
example : tests check_5503d16dbad6_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第四十一条（节选）　失信信息公示期限届满，公共信用信息工作机构、行业领域信用管理部门应当及时停止公示；
及时办理
-/
def check_1e7b9c7ee0a1_41 : Rule := ⟨.time, "失信信息公示期限届满，公共信用信息工作机构、行业领域信用管理部门", "及时", "停止公示"⟩
theorem rule_1e7b9c7ee0a1_41 (e : Evidence) :
    review check_1e7b9c7ee0a1_41 e = .complete ↔ fulfilled check_1e7b9c7ee0a1_41 e :=
  complete_iff check_1e7b9c7ee0a1_41 e
example : tests check_1e7b9c7ee0a1_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第二十九条（节选）　公安机关应当按照国家有关规定对涉嫌吸毒的人员进行必要的检测，
依指定依据办理
-/
def check_e3534dd3b7ce_29 : Rule := ⟨.basis, "公安机关", "按照国家有关规定", "对涉嫌吸毒的人员进行必要的检测"⟩
theorem rule_e3534dd3b7ce_29 (e : Evidence) :
    review check_e3534dd3b7ce_29 e = .complete ↔ fulfilled check_e3534dd3b7ce_29 e :=
  complete_iff check_e3534dd3b7ce_29 e
example : tests check_e3534dd3b7ce_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第二十条（节选）　列入国家非主要农作物登记目录的品种，在推广前应当按照国家有关规定进行登记；
依指定依据办理
-/
def check_29db3561825c_20 : Rule := ⟨.basis, "列入国家非主要农作物登记目录的品种，在推广前", "按照国家有关规定", "进行登记"⟩
theorem rule_29db3561825c_20 (e : Evidence) :
    review check_29db3561825c_20 e = .complete ↔ fulfilled check_29db3561825c_20 e :=
  complete_iff check_29db3561825c_20 e
example : tests check_29db3561825c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第四十二条（节选）　发现疑似严重精神障碍患者的，应当及时报告县级精神卫生防治机构，
及时办理
-/
def check_ac36e71ba5c1_42 : Rule := ⟨.time, "发现疑似严重精神障碍患者的，", "及时", "报告县级精神卫生防治机构"⟩
theorem rule_ac36e71ba5c1_42 (e : Evidence) :
    review check_ac36e71ba5c1_42 e = .complete ↔ fulfilled check_ac36e71ba5c1_42 e :=
  complete_iff check_ac36e71ba5c1_42 e
example : tests check_ac36e71ba5c1_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第十四条（节选）　建立红十字会基层组织，应当按照有关规定报经批准，
依指定依据办理
-/
def check_b65dfe32da79_14 : Rule := ⟨.basis, "建立红十字会基层组织，", "按照有关规定", "报经批准"⟩
theorem rule_b65dfe32da79_14 (e : Evidence) :
    review check_b65dfe32da79_14 e = .complete ↔ fulfilled check_b65dfe32da79_14 e :=
  complete_iff check_b65dfe32da79_14 e
example : tests check_b65dfe32da79_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第五十二条（节选）　县级以上地方红十字会对按照捐赠协议接受的捐赠财产，应当及时主动向捐赠人反馈管理、使用情况。
及时办理
-/
def check_b65dfe32da79_52 : Rule := ⟨.time, "县级以上地方红十字会对按照捐赠协议接受的捐赠财产，", "及时", "主动向捐赠人反馈管理、使用情况"⟩
theorem rule_b65dfe32da79_52 (e : Evidence) :
    review check_b65dfe32da79_52 e = .complete ↔ fulfilled check_b65dfe32da79_52 e :=
  complete_iff check_b65dfe32da79_52 e
example : tests check_b65dfe32da79_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第五十三条（节选）　接受投诉、举报的部门应当及时调查处理，
及时办理
-/
def check_b65dfe32da79_53 : Rule := ⟨.time, "接受投诉、举报的部门", "及时", "调查处理"⟩
theorem rule_b65dfe32da79_53 (e : Evidence) :
    review check_b65dfe32da79_53 e = .complete ↔ fulfilled check_b65dfe32da79_53 e :=
  complete_iff check_b65dfe32da79_53 e
example : tests check_b65dfe32da79_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第十九条（节选）　对年久失修、濒临毁坏的具有较大政治影响和历史价值的不可移动红色物质资源，县级以上地方人民政府应当及时组织开展抢救性保护。
及时办理
-/
def check_0b778cd6cc46_19 : Rule := ⟨.time, "对年久失修、濒临毁坏的具有较大政治影响和历史价值的不可移动红色物质资源，县级以上地方人民政府", "及时", "组织开展抢救性保护"⟩
theorem rule_0b778cd6cc46_19 (e : Evidence) :
    review check_0b778cd6cc46_19 e = .complete ↔ fulfilled check_0b778cd6cc46_19 e :=
  complete_iff check_0b778cd6cc46_19 e
example : tests check_0b778cd6cc46_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第二十条（节选）　对无法实施原址保护，需要实施异地保护或者拆除的，应当按照国家和省有关规定履行报批手续。
依指定依据办理
-/
def check_0b778cd6cc46_20 : Rule := ⟨.basis, "对无法实施原址保护，需要实施异地保护或者拆除的，", "按照国家和省有关规定", "履行报批手续"⟩
theorem rule_0b778cd6cc46_20 (e : Evidence) :
    review check_0b778cd6cc46_20 e = .complete ↔ fulfilled check_0b778cd6cc46_20 e :=
  complete_iff check_0b778cd6cc46_20 e
example : tests check_0b778cd6cc46_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第二十三条（节选）　政府统计机构应当及时向本级人民政府及其有关部门提供统计资料。
及时办理
-/
def check_b2af5621c42d_23 : Rule := ⟨.time, "政府统计机构", "及时", "向本级人民政府及其有关部门提供统计资料"⟩
theorem rule_b2af5621c42d_23 (e : Evidence) :
    review check_b2af5621c42d_23 e = .complete ↔ fulfilled check_b2af5621c42d_23 e :=
  complete_iff check_b2af5621c42d_23 e
example : tests check_b2af5621c42d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第四十四条（节选）　省建设主管部门应当及时公布获得绿色建筑标识的项目。
及时办理
-/
def check_8714c60de370_44 : Rule := ⟨.time, "省建设主管部门", "及时", "公布获得绿色建筑标识的项目"⟩
theorem rule_8714c60de370_44 (e : Evidence) :
    review check_8714c60de370_44 e = .complete ↔ fulfilled check_8714c60de370_44 e :=
  complete_iff check_8714c60de370_44 e
example : tests check_8714c60de370_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第二十条（节选）　对遭受污染的耕地，县级以上地方人民政府环境保护行政主管部门应当会同农业行政主管部门提出治理方案，
会同办理
-/
def check_997d26a5c758_20 : Rule := ⟨.joint, "对遭受污染的耕地，县级以上地方人民政府环境保护行政主管部门", "会同农业行政主管部门", "提出治理方案"⟩
theorem rule_997d26a5c758_20 (e : Evidence) :
    review check_997d26a5c758_20 e = .complete ↔ fulfilled check_997d26a5c758_20 e :=
  complete_iff check_997d26a5c758_20 e
example : tests check_997d26a5c758_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第十九条（节选）　发生职业病危害事故的用人单位，应当及时进行职业病危害现状评价。
及时办理
-/
def check_c8722aaca1a0_19 : Rule := ⟨.time, "发生职业病危害事故的用人单位，", "及时", "进行职业病危害现状评价"⟩
theorem rule_c8722aaca1a0_19 (e : Evidence) :
    review check_c8722aaca1a0_19 e = .complete ↔ fulfilled check_c8722aaca1a0_19 e :=
  complete_iff check_c8722aaca1a0_19 e
example : tests check_c8722aaca1a0_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第四十一条（节选）　省人民政府节能主管部门应当会同有关部门组织实施节能示范项目、重点节能工程，
会同办理
-/
def check_aab5993d91c1_41 : Rule := ⟨.joint, "省人民政府节能主管部门", "会同有关部门", "组织实施节能示范项目、重点节能工程"⟩
theorem rule_aab5993d91c1_41 (e : Evidence) :
    review check_aab5993d91c1_41 e = .complete ↔ fulfilled check_aab5993d91c1_41 e :=
  complete_iff check_aab5993d91c1_41 e
example : tests check_aab5993d91c1_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第二十四条（节选）　行政机关认为行政管理事项不属于自己管辖的，应当及时移送有管辖权的行政机关，
及时办理
-/
def check_9058c6e11002_24 : Rule := ⟨.time, "行政机关认为行政管理事项不属于自己管辖的，", "及时", "移送有管辖权的行政机关"⟩
theorem rule_9058c6e11002_24 (e : Evidence) :
    review check_9058c6e11002_24 e = .complete ↔ fulfilled check_9058c6e11002_24 e :=
  complete_iff check_9058c6e11002_24 e
example : tests check_9058c6e11002_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百零一条（节选）　行政机关进行审查时，发现行政确认事项直接关系他人利益的，应当及时告知利害关系人。
及时办理
-/
def check_9058c6e11002_101 : Rule := ⟨.time, "行政机关进行审查时，发现行政确认事项直接关系他人利益的，", "及时", "告知利害关系人"⟩
theorem rule_9058c6e11002_101 (e : Evidence) :
    review check_9058c6e11002_101 e = .complete ↔ fulfilled check_9058c6e11002_101 e :=
  complete_iff check_9058c6e11002_101 e
example : tests check_9058c6e11002_101 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第三十五条（节选）　对财会监督中发现的财税法律、法规、政策执行中的重大问题以及财政、财务、会计活动中的其他重大问题，财政部门、有关部门应当及时向本级人民政府和上级主管部门报告，
及时办理
-/
def check_4f7a9ca15ba2_35 : Rule := ⟨.time, "对财会监督中发现的财税法律、法规、政策执行中的重大问题以及财政、财务、会计活动中的其他重大问题，财政部门、有关部门", "及时", "向本级人民政府和上级主管部门报告"⟩
theorem rule_4f7a9ca15ba2_35 (e : Evidence) :
    review check_4f7a9ca15ba2_35 e = .complete ↔ fulfilled check_4f7a9ca15ba2_35 e :=
  complete_iff check_4f7a9ca15ba2_35 e
example : tests check_4f7a9ca15ba2_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第八条（节选）　省人民政府、沿线地区县级以上地方人民政府应当定期向同级人民代表大会或者其常务委员会报告通榆河水污染防治工作。
周期办理
-/
def check_0da37261e464_8 : Rule := ⟨.period, "省人民政府、沿线地区县级以上地方人民政府", "定期", "向同级人民代表大会或者其常务委员会报告通榆河水污染防治工作"⟩
theorem rule_0da37261e464_8 (e : Evidence) :
    review check_0da37261e464_8 e = .complete ↔ fulfilled check_0da37261e464_8 e :=
  complete_iff check_0da37261e464_8 e
example : tests check_0da37261e464_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第十二条（节选）　省住房城乡建设、生态环境、水行政、农业农村、交通运输等部门应当定期对通榆河水污染防治有关规划或者方案执行情况进行检查，
周期办理
-/
def check_0da37261e464_12 : Rule := ⟨.period, "省住房城乡建设、生态环境、水行政、农业农村、交通运输等部门", "定期", "对通榆河水污染防治有关规划或者方案执行情况进行检查"⟩
theorem rule_0da37261e464_12 (e : Evidence) :
    review check_0da37261e464_12 e = .complete ↔ fulfilled check_0da37261e464_12 e :=
  complete_iff check_0da37261e464_12 e
example : tests check_0da37261e464_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第二十六条（节选）　沿线地区生态环境、水行政主管部门发现通榆河以及主要供水河道水体异常，可能影响供水安全的，应当立即向有关地方人民政府报告，
立即办理
-/
def check_0da37261e464_26 : Rule := ⟨.time, "沿线地区生态环境、水行政主管部门发现通榆河以及主要供水河道水体异常，可能影响供水安全的，", "立即", "向有关地方人民政府报告"⟩
theorem rule_0da37261e464_26 (e : Evidence) :
    review check_0da37261e464_26 e = .complete ↔ fulfilled check_0da37261e464_26 e :=
  complete_iff check_0da37261e464_26 e
example : tests check_0da37261e464_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第十四条（节选）　网络预约出租汽车经营者、道路旅客运输企业、道路危险货物运输企业以及拥有重型载货汽车或者牵引车的其他道路货物运输企业，应当按照国家和省有关规定对驾驶人和营运车辆运行过程进行实时监控和管理，
依指定依据办理
-/
def check_ea992f929534_14 : Rule := ⟨.basis, "网络预约出租汽车经营者、道路旅客运输企业、道路危险货物运输企业以及拥有重型载货汽车或者牵引车的其他道路货物运输企业，", "按照国家和省有关规定", "对驾驶人和营运车辆运行过程进行实时监控和管理"⟩
theorem rule_ea992f929534_14 (e : Evidence) :
    review check_ea992f929534_14 e = .complete ↔ fulfilled check_ea992f929534_14 e :=
  complete_iff check_ea992f929534_14 e
example : tests check_ea992f929534_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第十六条（节选）　道路以及道路交通安全设施的养护、管理单位应当按照有关技术规范等规定实施养护、管理，
依指定依据办理
-/
def check_ea992f929534_16 : Rule := ⟨.basis, "道路以及道路交通安全设施的养护、管理单位", "按照有关技术规范等规定", "实施养护、管理"⟩
theorem rule_ea992f929534_16 (e : Evidence) :
    review check_ea992f929534_16 e = .complete ↔ fulfilled check_ea992f929534_16 e :=
  complete_iff check_ea992f929534_16 e
example : tests check_ea992f929534_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第六十二条（节选）　发生较大、重大、特别重大道路交通事故，当地人民政府应当立即组织公安、交通运输、卫生健康、应急、消防救援等部门和机构，
立即办理
-/
def check_ea992f929534_62 : Rule := ⟨.time, "发生较大、重大、特别重大道路交通事故，当地人民政府", "立即", "组织公安、交通运输、卫生健康、应急、消防救援等部门和机构"⟩
theorem rule_ea992f929534_62 (e : Evidence) :
    review check_ea992f929534_62 e = .complete ↔ fulfilled check_ea992f929534_62 e :=
  complete_iff check_ea992f929534_62 e
example : tests check_ea992f929534_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第六十六条（节选）　发生道路交通事故造成车辆损坏或者在道路上散落物品，妨碍其他车辆正常通行的，当事人应当及时清除障碍；
及时办理
-/
def check_ea992f929534_66 : Rule := ⟨.time, "发生道路交通事故造成车辆损坏或者在道路上散落物品，妨碍其他车辆正常通行的，当事人", "及时", "清除障碍"⟩
theorem rule_ea992f929534_66 (e : Evidence) :
    review check_ea992f929534_66 e = .complete ↔ fulfilled check_ea992f929534_66 e :=
  complete_iff check_ea992f929534_66 e
example : tests check_ea992f929534_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第七十七条（节选）　公安机关交通管理部门应当会同社会信用综合管理等部门加强道路交通安全领域信用管理，
会同办理
-/
def check_ea992f929534_77 : Rule := ⟨.joint, "公安机关交通管理部门", "会同社会信用综合管理等部门", "加强道路交通安全领域信用管理"⟩
theorem rule_ea992f929534_77 (e : Evidence) :
    review check_ea992f929534_77 e = .complete ↔ fulfilled check_ea992f929534_77 e :=
  complete_iff check_ea992f929534_77 e
example : tests check_ea992f929534_77 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第二十一条（节选）　为班车客运定制服务提供网络信息服务的网络平台应当按照国家和省有关规定对接入的客运经营者、车辆、驾驶人员进行核验，
依指定依据办理
-/
def check_11c787d5efb1_21 : Rule := ⟨.basis, "为班车客运定制服务提供网络信息服务的网络平台", "按照国家和省有关规定", "对接入的客运经营者、车辆、驾驶人员进行核验"⟩
theorem rule_11c787d5efb1_21 (e : Evidence) :
    review check_11c787d5efb1_21 e = .complete ↔ fulfilled check_11c787d5efb1_21 e :=
  complete_iff check_11c787d5efb1_21 e
example : tests check_11c787d5efb1_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第六十五条（节选）　对危险货物运输负有安全监督管理职责的相关部门应当按照国家和省有关规定对危险货物运输进行监督检查。
依指定依据办理
-/
def check_11c787d5efb1_65 : Rule := ⟨.basis, "对危险货物运输负有安全监督管理职责的相关部门", "按照国家和省有关规定", "对危险货物运输进行监督检查"⟩
theorem rule_11c787d5efb1_65 (e : Evidence) :
    review check_11c787d5efb1_65 e = .complete ↔ fulfilled check_11c787d5efb1_65 e :=
  complete_iff check_11c787d5efb1_65 e
example : tests check_11c787d5efb1_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第十六条（节选）　单位和个人发现伤病、受困、搁浅、迷途的野生动物，应当及时报告当地野生动物保护主管部门或者野生动物救护机构，
及时办理
-/
def check_cb938474e9d3_16 : Rule := ⟨.time, "单位和个人发现伤病、受困、搁浅、迷途的野生动物，", "及时", "报告当地野生动物保护主管部门或者野生动物救护机构"⟩
theorem rule_cb938474e9d3_16 (e : Evidence) :
    review check_cb938474e9d3_16 e = .complete ↔ fulfilled check_cb938474e9d3_16 e :=
  complete_iff check_cb938474e9d3_16 e
example : tests check_cb938474e9d3_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第十九条（节选）　铁路建设工程竣工，应当按照有关规定组织验收，
依指定依据办理
-/
def check_3dd2126df802_19 : Rule := ⟨.basis, "铁路建设工程竣工，", "按照有关规定", "组织验收"⟩
theorem rule_3dd2126df802_19 (e : Evidence) :
    review check_3dd2126df802_19 e = .complete ↔ fulfilled check_3dd2126df802_19 e :=
  complete_iff check_3dd2126df802_19 e
example : tests check_3dd2126df802_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第二十条（节选）　地方铁路管理部门应当按照国家规定开展铁路建设安全监督管理工作，
依指定依据办理
-/
def check_3dd2126df802_20 : Rule := ⟨.basis, "地方铁路管理部门", "按照国家规定", "开展铁路建设安全监督管理工作"⟩
theorem rule_3dd2126df802_20 (e : Evidence) :
    review check_3dd2126df802_20 e = .complete ↔ fulfilled check_3dd2126df802_20 e :=
  complete_iff check_3dd2126df802_20 e
example : tests check_3dd2126df802_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第八条（节选）　沿江地区县级以上人民政府应当定期向上级人民政府和同级人民代表大会或者其常务委员会报告水污染防治、水质保护工作以及水质变化情况。
周期办理
-/
def check_d9f6219c5c9a_8 : Rule := ⟨.period, "沿江地区县级以上人民政府", "定期", "向上级人民政府和同级人民代表大会或者其常务委员会报告水污染防治、水质保护工作以及水质变化情况"⟩
theorem rule_d9f6219c5c9a_8 (e : Evidence) :
    review check_d9f6219c5c9a_8 e = .complete ↔ fulfilled check_d9f6219c5c9a_8 e :=
  complete_iff check_d9f6219c5c9a_8 e
example : tests check_d9f6219c5c9a_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第四十七条（节选）　船舶发生可能造成水域污染的险情，港口、船舶、码头、装卸站以及有关作业单位等应当立即启动相应的应急预案，
立即办理
-/
def check_f7c43b52ef60_47 : Rule := ⟨.time, "船舶发生可能造成水域污染的险情，港口、船舶、码头、装卸站以及有关作业单位等", "立即", "启动相应的应急预案"⟩
theorem rule_f7c43b52ef60_47 (e : Evidence) :
    review check_f7c43b52ef60_47 e = .complete ↔ fulfilled check_f7c43b52ef60_47 e :=
  complete_iff check_f7c43b52ef60_47 e
example : tests check_f7c43b52ef60_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第二十条（节选）　防洪工程设施建设应当按照国家有关规定实行招标、投标，
依指定依据办理
-/
def check_3744af96fb70_20 : Rule := ⟨.basis, "防洪工程设施建设", "按照国家有关规定", "实行招标、投标"⟩
theorem rule_3744af96fb70_20 (e : Evidence) :
    review check_3744af96fb70_20 e = .complete ↔ fulfilled check_3744af96fb70_20 e :=
  complete_iff check_3744af96fb70_20 e
example : tests check_3744af96fb70_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第十一条（节选）　对在防震减灾工作中做出突出贡献的单位和个人，应当按照国家有关规定给予表彰和奖励。
依指定依据办理
-/
def check_63d1cbdae674_11 : Rule := ⟨.basis, "对在防震减灾工作中做出突出贡献的单位和个人，", "按照国家有关规定", "给予表彰和奖励"⟩
theorem rule_63d1cbdae674_11 (e : Evidence) :
    review check_63d1cbdae674_11 e = .complete ↔ fulfilled check_63d1cbdae674_11 e :=
  complete_iff check_63d1cbdae674_11 e
example : tests check_63d1cbdae674_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第十四条（节选）　大型水库、油田等重大建设工程，应当按照国家有关规定建设专用地震监测台网；
依指定依据办理
-/
def check_63d1cbdae674_14 : Rule := ⟨.basis, "大型水库、油田等重大建设工程，", "按照国家有关规定", "建设专用地震监测台网"⟩
theorem rule_63d1cbdae674_14 (e : Evidence) :
    review check_63d1cbdae674_14 e = .complete ↔ fulfilled check_63d1cbdae674_14 e :=
  complete_iff check_63d1cbdae674_14 e
example : tests check_63d1cbdae674_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第三十六条（节选）　县级以上地方人民政府及其有关部门，以及地震发生后可能产生严重后果或者影响的单位，应当每年组织地震应急演练，
逐年办理
-/
def check_63d1cbdae674_36 : Rule := ⟨.period, "县级以上地方人民政府及其有关部门，以及地震发生后可能产生严重后果或者影响的单位，", "每年", "组织地震应急演练"⟩
theorem rule_63d1cbdae674_36 (e : Evidence) :
    review check_63d1cbdae674_36 e = .complete ↔ fulfilled check_63d1cbdae674_36 e :=
  complete_iff check_63d1cbdae674_36 e
example : tests check_63d1cbdae674_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第四十九条（节选）　用人单位与职工方应当定期对集体合同的履行情况进行检查，
周期办理
-/
def check_7456336c1af2_49 : Rule := ⟨.period, "用人单位与职工方", "定期", "对集体合同的履行情况进行检查"⟩
theorem rule_7456336c1af2_49 (e : Evidence) :
    review check_7456336c1af2_49 e = .complete ↔ fulfilled check_7456336c1af2_49 e :=
  complete_iff check_7456336c1af2_49 e
example : tests check_7456336c1af2_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第十三条（节选）　对通过调查或者其他途径发现的濒临消失的非物质文化遗产项目，文化主管部门应当及时记录和收集有关资料、实物，
及时办理
-/
def check_3790a84de09f_13 : Rule := ⟨.time, "对通过调查或者其他途径发现的濒临消失的非物质文化遗产项目，文化主管部门", "及时", "记录和收集有关资料、实物"⟩
theorem rule_3790a84de09f_13 (e : Evidence) :
    review check_3790a84de09f_13 e = .complete ↔ fulfilled check_3790a84de09f_13 e :=
  complete_iff check_3790a84de09f_13 e
example : tests check_3790a84de09f_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第四十三条（节选）　列入非物质文化遗产代表性名录的传统工艺、制作技艺和艺术表现方法以及其他技艺，属于国家秘密的，应当按照保密法律、法规的规定确定密级、保密期限和知悉范围，
依指定依据办理
-/
def check_3790a84de09f_43 : Rule := ⟨.basis, "列入非物质文化遗产代表性名录的传统工艺、制作技艺和艺术表现方法以及其他技艺，属于国家秘密的，", "按照保密法律、法规的规定", "确定密级、保密期限和知悉范围"⟩
theorem rule_3790a84de09f_43 (e : Evidence) :
    review check_3790a84de09f_43 e = .complete ↔ fulfilled check_3790a84de09f_43 e :=
  complete_iff check_3790a84de09f_43 e
example : tests check_3790a84de09f_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第十七条（节选）　无主财物、依法没收的非法财物以及违法所得、国有资源（资产）的处理、处置收入，应当及时上缴国库。
及时办理
-/
def check_77baf3d05e85_17 : Rule := ⟨.time, "无主财物、依法没收的非法财物以及违法所得、国有资源（资产）的处理、处置收入，", "及时", "上缴国库"⟩
theorem rule_77baf3d05e85_17 (e : Evidence) :
    review check_77baf3d05e85_17 e = .complete ↔ fulfilled check_77baf3d05e85_17 e :=
  complete_iff check_77baf3d05e85_17 e
example : tests check_77baf3d05e85_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第四十四条（节选）　人民调解组织应当按照有关规定配备专职人民调解员。
依指定依据办理
-/
def check_bfddedf5b047_44 : Rule := ⟨.basis, "人民调解组织", "按照有关规定", "配备专职人民调解员"⟩
theorem rule_bfddedf5b047_44 (e : Evidence) :
    review check_bfddedf5b047_44 e = .complete ↔ fulfilled check_bfddedf5b047_44 e :=
  complete_iff check_bfddedf5b047_44 e
example : tests check_bfddedf5b047_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第四十六条（节选）　司法行政机关应当定期组织或者会同相关部门和单位开展人民调解、行政调解、商事调解、民商事仲裁等相关业务培训，
周期办理
-/
def check_bfddedf5b047_46 : Rule := ⟨.period, "司法行政机关", "定期", "组织或者会同相关部门和单位开展人民调解、行政调解、商事调解、民商事仲裁等相关业务培训"⟩
theorem rule_bfddedf5b047_46 (e : Evidence) :
    review check_bfddedf5b047_46 e = .complete ↔ fulfilled check_bfddedf5b047_46 e :=
  complete_iff check_bfddedf5b047_46 e
example : tests check_bfddedf5b047_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第十一条（节选）　发现未成年人心理或者行为异常的，应当及时了解情况并进行教育、引导和劝诫，
及时办理
-/
def check_e484e80ff537_11 : Rule := ⟨.time, "发现未成年人心理或者行为异常的，", "及时", "了解情况并进行教育、引导和劝诫"⟩
theorem rule_e484e80ff537_11 (e : Evidence) :
    review check_e484e80ff537_11 e = .complete ↔ fulfilled check_e484e80ff537_11 e :=
  complete_iff check_e484e80ff537_11 e
example : tests check_e484e80ff537_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第二十二条（节选）　学校发现未成年学生有不良行为的，应当及时制止和纠正，
及时办理
-/
def check_e484e80ff537_22 : Rule := ⟨.time, "学校发现未成年学生有不良行为的，", "及时", "制止和纠正"⟩
theorem rule_e484e80ff537_22 (e : Evidence) :
    review check_e484e80ff537_22 e = .complete ↔ fulfilled check_e484e80ff537_22 e :=
  complete_iff check_e484e80ff537_22 e
example : tests check_e484e80ff537_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第四十九条（节选）　相关主管部门应当及时处理并书面反馈。
及时办理
-/
def check_e484e80ff537_49 : Rule := ⟨.time, "相关主管部门", "及时", "处理并书面反馈"⟩
theorem rule_e484e80ff537_49 (e : Evidence) :
    review check_e484e80ff537_49 e = .complete ↔ fulfilled check_e484e80ff537_49 e :=
  complete_iff check_e484e80ff537_49 e
example : tests check_e484e80ff537_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第二十四条（节选）　发生食品安全事故的，举办者和承办者应当及时向所在地乡镇人民政府、街道办事处报告。
及时办理
-/
def check_62d68ff1a1b0_24 : Rule := ⟨.time, "发生食品安全事故的，举办者和承办者", "及时", "向所在地乡镇人民政府、街道办事处报告"⟩
theorem rule_62d68ff1a1b0_24 (e : Evidence) :
    review check_62d68ff1a1b0_24 e = .complete ↔ fulfilled check_62d68ff1a1b0_24 e :=
  complete_iff check_62d68ff1a1b0_24 e
example : tests check_62d68ff1a1b0_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第十条（节选）　高速公路应当根据国家有关规定建设气象灾害监测与预警设施。
依指定依据办理
-/
def check_c88e4faede7c_10 : Rule := ⟨.basis, "高速公路", "根据国家有关规定", "建设气象灾害监测与预警设施"⟩
theorem rule_c88e4faede7c_10 (e : Evidence) :
    review check_c88e4faede7c_10 e = .complete ↔ fulfilled check_c88e4faede7c_10 e :=
  complete_iff check_c88e4faede7c_10 e
example : tests check_c88e4faede7c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第四十条（节选）　需要关闭高速公路的情况消除后，有关部门应当及时开通高速公路，
及时办理
-/
def check_c88e4faede7c_40 : Rule := ⟨.time, "需要关闭高速公路的情况消除后，有关部门", "及时", "开通高速公路"⟩
theorem rule_c88e4faede7c_40 (e : Evidence) :
    review check_c88e4faede7c_40 e = .complete ↔ fulfilled check_c88e4faede7c_40 e :=
  complete_iff check_c88e4faede7c_40 e
example : tests check_c88e4faede7c_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第五条（节选）　接到高速公路灭火与应急救援指令后，国家综合性消防救援队、政府专职消防救援队、高速公路消防救援队应当立即赶赴现场，
立即办理
-/
def check_aef4f1b806b2_5 : Rule := ⟨.time, "接到高速公路灭火与应急救援指令后，国家综合性消防救援队、政府专职消防救援队、高速公路消防救援队", "立即", "赶赴现场"⟩
theorem rule_aef4f1b806b2_5 (e : Evidence) :
    review check_aef4f1b806b2_5 e = .complete ↔ fulfilled check_aef4f1b806b2_5 e :=
  complete_iff check_aef4f1b806b2_5 e
example : tests check_aef4f1b806b2_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
