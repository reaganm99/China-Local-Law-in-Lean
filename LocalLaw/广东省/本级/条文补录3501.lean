import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第二十三条（节选）　在东江、西江、北江、韩江流域干流及其三角洲河道管理范围内新建、改建、扩建排污口，应当经流域管理机构同意，
必经手续要求
-/
def check_7ddfa9096da2_23 : Rule := ⟨"在东江、西江、北江、韩江流域干流及其三角洲河道管理范围内新建、改建、扩建排污口，", .duty, "流域管理机构同意", .consent, ""⟩
theorem rule_7ddfa9096da2_23 (e : Evidence) :
    review check_7ddfa9096da2_23 e = .satisfied ↔ completed check_7ddfa9096da2_23 e :=
  completed_iff check_7ddfa9096da2_23 e
example : tests check_7ddfa9096da2_23 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第九条（节选）　具备施工条件的公路建设项目，由公路建设项目法人按照国家和省的有关规定向有管辖权的交通主管部门提出施工申请，经批准后方可施工。
事前手续条件分支
-/
def check_98c9515980b5_9 : Rule := ⟨"具备施工条件的公路建设项目，由公路建设项目法人按照国家和省的有关规定向有管辖权的交通主管部门提出施工申请，", .prerequisite, "批准", .approval, "施工"⟩
theorem rule_98c9515980b5_9 (e : Evidence) :
    review check_98c9515980b5_9 e = .satisfied ↔ completed check_98c9515980b5_9 e :=
  completed_iff check_98c9515980b5_9 e
example : tests check_98c9515980b5_9 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第十三条（节选）　拖拉机、联合收割机应当经负责农业机械安全监督管理的机构登记后，方可使用。
事前手续条件分支
-/
def check_4180d4cc159d_13 : Rule := ⟨"拖拉机、联合收割机", .prerequisite, "负责农业机械安全监督管理的机构登记", .registration, "使用"⟩
theorem rule_4180d4cc159d_13 (e : Evidence) :
    review check_4180d4cc159d_13 e = .satisfied ↔ completed check_4180d4cc159d_13 e :=
  completed_iff check_4180d4cc159d_13 e
example : tests check_4180d4cc159d_13 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .satisfied, .pending, .pending] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第十五条（节选）　任何一方未经对方和有权调处的人民政府同意，不得修改协议内容和界线图。
未办手续禁止分支
-/
def check_b7e614c390f1_15 : Rule := ⟨"任何一方", .prohibition, "对方和有权调处的人民政府同意", .consent, "修改协议内容和界线图"⟩
theorem rule_b7e614c390f1_15 (e : Evidence) :
    review check_b7e614c390f1_15 e = .satisfied ↔ completed check_b7e614c390f1_15 e :=
  completed_iff check_b7e614c390f1_15 e
example : tests check_b7e614c390f1_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第十八条（节选）　租赁期间，承租人改建、扩建或者改变房屋用途或者结构的，必须经出租人同意。
必经手续要求
-/
def check_82befb60cb79_18 : Rule := ⟨"租赁期间，承租人改建、扩建或者改变房屋用途或者结构的，", .duty, "出租人同意", .consent, ""⟩
theorem rule_82befb60cb79_18 (e : Evidence) :
    review check_82befb60cb79_18 e = .satisfied ↔ completed check_82befb60cb79_18 e :=
  completed_iff check_82befb60cb79_18 e
example : tests check_82befb60cb79_18 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第二十条（节选）　在特殊情况下，根据社会公共利益的需要，对台湾同胞投资者的投资实行征收的，须经省人民政府批准，
必经手续要求
-/
def check_96c1fcec6903_20 : Rule := ⟨"在特殊情况下，根据社会公共利益的需要，对台湾同胞投资者的投资实行征收的，", .duty, "省人民政府批准", .approval, ""⟩
theorem rule_96c1fcec6903_20 (e : Evidence) :
    review check_96c1fcec6903_20 e = .satisfied ↔ completed check_96c1fcec6903_20 e :=
  completed_iff check_96c1fcec6903_20 e
example : tests check_96c1fcec6903_20 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第十八条（节选）　公民、法人和其他组织使用、管理不可移动文物，必须接受文物行政主管部门的指导和监督，遵守不改变文物原状的原则，保持文物的完整性和真实性，未经文物行政主管部门同意，不得擅自进行装饰、装修。
未办手续禁止分支
-/
def check_796684305ebc_18 : Rule := ⟨"公民、法人和其他组织使用、管理不可移动文物，必须接受文物行政主管部门的指导和监督，遵守不改变文物原状的原则，保持文物的完整性和真实性，", .prohibition, "文物行政主管部门同意", .consent, "擅自进行装饰、装修"⟩
theorem rule_796684305ebc_18 (e : Evidence) :
    review check_796684305ebc_18 e = .satisfied ↔ completed check_796684305ebc_18 e :=
  completed_iff check_796684305ebc_18 e
example : tests check_796684305ebc_18 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第十八条（节选）　施工图设计文件中涉及公共安全、公共利益和工程建设强制性标准的内容发生变更的，应当重新送施工图设计文件审查单位或者依法按有关规定审查，经审查合格后方可用于工程施工。
事前手续条件分支
-/
def check_fd2496bc8ea2_18 : Rule := ⟨"施工图设计文件中涉及公共安全、公共利益和工程建设强制性标准的内容发生变更的，应当重新送施工图设计文件审查单位或者依法按有关规定审查，", .prerequisite, "审查合格", .qualification, "用于工程施工"⟩
theorem rule_fd2496bc8ea2_18 (e : Evidence) :
    review check_fd2496bc8ea2_18 e = .satisfied ↔ completed check_fd2496bc8ea2_18 e :=
  completed_iff check_fd2496bc8ea2_18 e
example : tests check_fd2496bc8ea2_18 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第十一条（节选）　通过租赁、拍卖、承包、股份合作等形式依法取得水利工程经营权的单位和个人，未经水行政主管部门批准，不得改变工程原设计的主要功能。
未办手续禁止分支
-/
def check_986893156eb5_11 : Rule := ⟨"通过租赁、拍卖、承包、股份合作等形式依法取得水利工程经营权的单位和个人，", .prohibition, "水行政主管部门批准", .approval, "改变工程原设计的主要功能"⟩
theorem rule_986893156eb5_11 (e : Evidence) :
    review check_986893156eb5_11 e = .satisfied ↔ completed check_986893156eb5_11 e :=
  completed_iff check_986893156eb5_11 e
example : tests check_986893156eb5_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第十三条（节选）　在河口从事其他开发利用滩涂的活动和建设，应当经有管辖权的水行政主管部门会同有关部门审查同意。
必经手续要求
-/
def check_1097b28602ee_13 : Rule := ⟨"在河口从事其他开发利用滩涂的活动和建设，", .duty, "有管辖权的水行政主管部门会同有关部门审查同意", .examinationConsent, ""⟩
theorem rule_1097b28602ee_13 (e : Evidence) :
    review check_1097b28602ee_13 e = .satisfied ↔ completed check_1097b28602ee_13 e :=
  completed_iff check_1097b28602ee_13 e
example : tests check_1097b28602ee_13 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
