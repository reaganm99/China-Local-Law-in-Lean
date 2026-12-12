import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第三十二条（节选）　由县级以上地方人民政府教育行政部门、人力资源和社会保障行政部门按规定组织实施。
组织实施主体
-/
def check_605d6b3b40ef_32 : Rule := ⟨"", "县级以上地方人民政府教育行政部门、人力资源和社会保障行政部门按规定组织", .organize, "实施", false, false⟩
theorem rule_605d6b3b40ef_32 (e : Evidence) :
    review check_605d6b3b40ef_32 e = .missing ↔ gap check_605d6b3b40ef_32 e :=
  gap_iff check_605d6b3b40ef_32 e
example : tests check_605d6b3b40ef_32 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第十五条（节选）　省人民代表大会代表的具体名额，由全国人民代表大会常务委员会确定。
决定审批主体
-/
def check_9dd5f7b353fc_15 : Rule := ⟨"省人民代表大会代表的具体名额，", "全国人民代表大会常务委员会", .decide, "确定", false, false⟩
theorem rule_9dd5f7b353fc_15 (e : Evidence) :
    review check_9dd5f7b353fc_15 e = .missing ↔ gap check_9dd5f7b353fc_15 e :=
  gap_iff check_9dd5f7b353fc_15 e
example : tests check_9dd5f7b353fc_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第十七条（节选）　地方各级人民代表大会代表名额中分配给当地驻军的名额，由驻地各该级人民代表大会常务委员会决定。
决定审批主体
-/
def check_9dd5f7b353fc_17 : Rule := ⟨"地方各级人民代表大会代表名额中分配给当地驻军的名额，", "驻地各该级人民代表大会常务委员会", .decide, "决定", false, false⟩
theorem rule_9dd5f7b353fc_17 (e : Evidence) :
    review check_9dd5f7b353fc_17 e = .missing ↔ gap check_9dd5f7b353fc_17 e :=
  gap_iff check_9dd5f7b353fc_17 e
example : tests check_9dd5f7b353fc_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第三条（节选）　县级以上地方人民政府交通行政主管部门主管辖区内的公路工作，高速公路和国道、省道的监督管理职责由省人民政府确定。
决定审批主体
-/
def check_2767d51d3de0_3 : Rule := ⟨"县级以上地方人民政府交通行政主管部门主管辖区内的公路工作，高速公路和国道、省道的监督管理职责", "省人民政府", .decide, "确定", false, false⟩
theorem rule_2767d51d3de0_3 (e : Evidence) :
    review check_2767d51d3de0_3 e = .missing ↔ gap check_2767d51d3de0_3 e :=
  gap_iff check_2767d51d3de0_3 e
example : tests check_2767d51d3de0_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第十条（节选）　公路建设土地的征收、征用、补偿和拆迁安置等，由工程项目所在地人民政府具体实施。
组织实施主体
-/
def check_2767d51d3de0_10 : Rule := ⟨"公路建设土地的征收、征用、补偿和拆迁安置等，", "工程项目所在地人民政府", .organize, "具体实施", false, false⟩
theorem rule_2767d51d3de0_10 (e : Evidence) :
    review check_2767d51d3de0_10 e = .missing ↔ gap check_2767d51d3de0_10 e :=
  gap_iff check_2767d51d3de0_10 e
example : tests check_2767d51d3de0_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第七十一条（节选）　研究处理情况的报告由主任会议决定印发常务委员会会议。
决定审批主体
-/
def check_c8f68368cb0a_71 : Rule := ⟨"研究处理情况的报告", "主任会议", .decide, "决定印发常务委员会会议", false, false⟩
theorem rule_c8f68368cb0a_71 (e : Evidence) :
    review check_c8f68368cb0a_71 e = .missing ↔ gap check_c8f68368cb0a_71 e :=
  gap_iff check_c8f68368cb0a_71 e
example : tests check_c8f68368cb0a_71 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第十条（节选）　省级国土空间总体规划由省人民政府组织编制，
组织实施主体
-/
def check_151546df6503_10 : Rule := ⟨"省级国土空间总体规划", "省人民政府", .organize, "组织编制", false, false⟩
theorem rule_151546df6503_10 (e : Evidence) :
    review check_151546df6503_10 e = .missing ↔ gap check_151546df6503_10 e :=
  gap_iff check_151546df6503_10 e
example : tests check_151546df6503_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第三十条（节选）　无法确定责任主体的，由县级以上地方人民政府组织开展生态修复工作。
组织实施主体
-/
def check_151546df6503_30 : Rule := ⟨"无法确定责任主体的，", "县级以上地方人民政府", .organize, "组织开展生态修复工作", false, false⟩
theorem rule_151546df6503_30 (e : Evidence) :
    review check_151546df6503_30 e = .missing ↔ gap check_151546df6503_30 e :=
  gap_iff check_151546df6503_30 e
example : tests check_151546df6503_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第五十四条（节选）　农村宅基地面积具体标准由省人民政府制定。
制定编制主体
-/
def check_151546df6503_54 : Rule := ⟨"农村宅基地面积具体标准", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_151546df6503_54 (e : Evidence) :
    review check_151546df6503_54 e = .missing ↔ gap check_151546df6503_54 e :=
  gap_iff check_151546df6503_54 e
example : tests check_151546df6503_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第五十六条（节选）　申请宅基地涉及占用农用地的，由县（市、区）人民政府自然资源主管部门拟定农用地转用方案，
制定编制主体
-/
def check_151546df6503_56 : Rule := ⟨"申请宅基地涉及占用农用地的，", "县（市、区）人民政府自然资源主管部门", .prepare, "拟定农用地转用方案", false, false⟩
theorem rule_151546df6503_56 (e : Evidence) :
    review check_151546df6503_56 e = .missing ↔ gap check_151546df6503_56 e :=
  gap_iff check_151546df6503_56 e
example : tests check_151546df6503_56 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第六十条（节选）　使用设区的市市辖区城镇开发边界内土地的，由市人民政府批准。
决定审批主体
-/
def check_151546df6503_60 : Rule := ⟨"使用设区的市市辖区城镇开发边界内土地的，", "市人民政府", .decide, "批准", false, false⟩
theorem rule_151546df6503_60 (e : Evidence) :
    review check_151546df6503_60 e = .missing ↔ gap check_151546df6503_60 e :=
  gap_iff check_151546df6503_60 e
example : tests check_151546df6503_60 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第六十二条（节选）　建设项目施工、地质勘查需要临时使用土地的，按照国家和省有关规定由市（州）、县（市、区）人民政府自然资源主管部门批准。
决定审批主体
-/
def check_151546df6503_62 : Rule := ⟨"建设项目施工、地质勘查需要临时使用土地的，按照国家和省有关规定", "市（州）、县（市、区）人民政府自然资源主管部门", .decide, "批准", false, false⟩
theorem rule_151546df6503_62 (e : Evidence) :
    review check_151546df6503_62 e = .missing ↔ gap check_151546df6503_62 e :=
  gap_iff check_151546df6503_62 e
example : tests check_151546df6503_62 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第六十五条（节选）　省、市（州）人民政府授权本级自然资源主管部门，对下级人民政府土地利用和土地管理等情况进行督察，具体办法由省人民政府制定。
制定编制主体
-/
def check_151546df6503_65 : Rule := ⟨"省、市（州）人民政府授权本级自然资源主管部门，对下级人民政府土地利用和土地管理等情况进行督察，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_151546df6503_65 (e : Evidence) :
    review check_151546df6503_65 e = .missing ↔ gap check_151546df6503_65 e :=
  gap_iff check_151546df6503_65 e
example : tests check_151546df6503_65 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第二十五条（节选）　居民委员会下属各委员会的成员任免由居民委员会决定。
决定审批主体
-/
def check_28a1b24ab163_25 : Rule := ⟨"居民委员会下属各委员会的成员任免", "居民委员会", .decide, "决定", false, false⟩
theorem rule_28a1b24ab163_25 (e : Evidence) :
    review check_28a1b24ab163_25 e = .missing ↔ gap check_28a1b24ab163_25 e :=
  gap_iff check_28a1b24ab163_25 e
example : tests check_28a1b24ab163_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第十一条（节选）　基层工会组织具备《中华人民共和国民法典》规定的法人条件的，由县级以上地方总工会审查，
决定审批主体
-/
def check_77dc3832dd4d_11 : Rule := ⟨"基层工会组织具备《中华人民共和国民法典》规定的法人条件的，", "县级以上地方总工会", .decide, "审查", false, false⟩
theorem rule_77dc3832dd4d_11 (e : Evidence) :
    review check_77dc3832dd4d_11 e = .missing ↔ gap check_77dc3832dd4d_11 e :=
  gap_iff check_77dc3832dd4d_11 e
example : tests check_77dc3832dd4d_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第二十二条（节选）　财政困难县（市、区）教师预算内工资由县（市、区）教育行政部门统一管理，
办理管理主体
-/
def check_76e25cb8a3bc_22 : Rule := ⟨"财政困难县（市、区）教师预算内工资", "县（市、区）教育行政部门", .administer, "统一管理", false, false⟩
theorem rule_76e25cb8a3bc_22 (e : Evidence) :
    review check_76e25cb8a3bc_22 e = .missing ↔ gap check_76e25cb8a3bc_22 e :=
  gap_iff check_76e25cb8a3bc_22 e
example : tests check_76e25cb8a3bc_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第四十四条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_76e25cb8a3bc_44 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_76e25cb8a3bc_44 (e : Evidence) :
    review check_76e25cb8a3bc_44 e = .missing ↔ gap check_76e25cb8a3bc_44 e :=
  gap_iff check_76e25cb8a3bc_44 e
example : tests check_76e25cb8a3bc_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第十一条（节选）　市级、县级文物保护单位的保护措施，由核定公布该文物保护单位的人民政府组织制定。
组织实施主体
-/
def check_3c5f79f45f1b_11 : Rule := ⟨"市级、县级文物保护单位的保护措施，", "核定公布该文物保护单位的人民政府", .organize, "组织制定", false, false⟩
theorem rule_3c5f79f45f1b_11 (e : Evidence) :
    review check_3c5f79f45f1b_11 e = .missing ↔ gap check_3c5f79f45f1b_11 e :=
  gap_iff check_3c5f79f45f1b_11 e
example : tests check_3c5f79f45f1b_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第十八条（节选）　文物保护工程竣工后，由工程设计方案的审批单位组织验收。
组织实施主体
-/
def check_3c5f79f45f1b_18 : Rule := ⟨"文物保护工程竣工后，", "工程设计方案的审批单位", .organize, "组织验收", false, false⟩
theorem rule_3c5f79f45f1b_18 (e : Evidence) :
    review check_3c5f79f45f1b_18 e = .missing ↔ gap check_3c5f79f45f1b_18 e :=
  gap_iff check_3c5f79f45f1b_18 e
example : tests check_3c5f79f45f1b_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第二十条（节选）　宗教活动场所内的文物保护单位，由管理使用该场所的宗教组织负责依法对其进行修缮、保养和安全管理，
办理管理主体
-/
def check_3c5f79f45f1b_20 : Rule := ⟨"宗教活动场所内的文物保护单位，", "管理使用该场所的宗教组织", .administer, "负责依法对其进行修缮、保养和安全管理", false, false⟩
theorem rule_3c5f79f45f1b_20 (e : Evidence) :
    review check_3c5f79f45f1b_20 e = .missing ↔ gap check_3c5f79f45f1b_20 e :=
  gap_iff check_3c5f79f45f1b_20 e
example : tests check_3c5f79f45f1b_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第二十五条（节选）　涉案文物、国有文物收藏单位收藏的文物和考古发掘出土的文物，由省文物行政主管部门组织鉴定。
组织实施主体
-/
def check_3c5f79f45f1b_25 : Rule := ⟨"涉案文物、国有文物收藏单位收藏的文物和考古发掘出土的文物，", "省文物行政主管部门", .organize, "组织鉴定", false, false⟩
theorem rule_3c5f79f45f1b_25 (e : Evidence) :
    review check_3c5f79f45f1b_25 e = .missing ↔ gap check_3c5f79f45f1b_25 e :=
  gap_iff check_3c5f79f45f1b_25 e
example : tests check_3c5f79f45f1b_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第十一条（节选）　经许可的医疗保健机构，由卫生行政部门颁发专项技术服务许可证；
办理管理主体
-/
def check_9d360930a176_11 : Rule := ⟨"经许可的医疗保健机构，", "卫生行政部门", .administer, "颁发专项技术服务许可证", false, false⟩
theorem rule_9d360930a176_11 (e : Evidence) :
    review check_9d360930a176_11 e = .missing ↔ gap check_9d360930a176_11 e :=
  gap_iff check_9d360930a176_11 e
example : tests check_9d360930a176_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第五条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_2d6dc5288e99_5 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_2d6dc5288e99_5 (e : Evidence) :
    review check_2d6dc5288e99_5 e = .missing ↔ gap check_2d6dc5288e99_5 e :=
  gap_iff check_2d6dc5288e99_5 e
example : tests check_2d6dc5288e99_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第二十二条（节选）　非营利性民办学校收费的具体办法，由省人民政府制定；
制定编制主体
-/
def check_2d6dc5288e99_22 : Rule := ⟨"非营利性民办学校收费的具体办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_2d6dc5288e99_22 (e : Evidence) :
    review check_2d6dc5288e99_22 e = .missing ↔ gap check_2d6dc5288e99_22 e :=
  gap_iff check_2d6dc5288e99_22 e
example : tests check_2d6dc5288e99_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第二十四条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_2d6dc5288e99_24 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_2d6dc5288e99_24 (e : Evidence) :
    review check_2d6dc5288e99_24 e = .missing ↔ gap check_2d6dc5288e99_24 e :=
  gap_iff check_2d6dc5288e99_24 e
example : tests check_2d6dc5288e99_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第二十五条（节选）　城市规划、国家重点建设工程、重大区域性经济开发、农业综合开发和大型太阳能、风能、云水等气候资源开发利用项目的气候可行性论证，由各级气象主管机构负责组织。
办理管理主体
-/
def check_d23a15aa40df_25 : Rule := ⟨"城市规划、国家重点建设工程、重大区域性经济开发、农业综合开发和大型太阳能、风能、云水等气候资源开发利用项目的气候可行性论证，", "各级气象主管机构", .administer, "负责组织", false, false⟩
theorem rule_d23a15aa40df_25 (e : Evidence) :
    review check_d23a15aa40df_25 e = .missing ↔ gap check_d23a15aa40df_25 e :=
  gap_iff check_d23a15aa40df_25 e
example : tests check_d23a15aa40df_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第三十五条（节选）　节能专项资金的具体管理办法由省人民政府另行制定。
制定编制主体
-/
def check_085d916a94dc_35 : Rule := ⟨"节能专项资金的具体管理办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_085d916a94dc_35 (e : Evidence) :
    review check_085d916a94dc_35 e = .missing ↔ gap check_085d916a94dc_35 e :=
  gap_iff check_085d916a94dc_35 e
example : tests check_085d916a94dc_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第十六条（节选）　协商不成的，由有关人民政府组织协商解决。
组织实施主体
-/
def check_ab01a316147c_16 : Rule := ⟨"协商不成的，", "有关人民政府", .organize, "组织协商解决", false, false⟩
theorem rule_ab01a316147c_16 (e : Evidence) :
    review check_ab01a316147c_16 e = .missing ↔ gap check_ab01a316147c_16 e :=
  gap_iff check_ab01a316147c_16 e
example : tests check_ab01a316147c_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第十五条（节选）　县级以上防汛指挥机构编制的防御洪水方案，由本级人民政府批准，
决定审批主体
-/
def check_45377f78dd0a_15 : Rule := ⟨"县级以上防汛指挥机构编制的防御洪水方案，", "本级人民政府", .decide, "批准", false, false⟩
theorem rule_45377f78dd0a_15 (e : Evidence) :
    review check_45377f78dd0a_15 e = .missing ↔ gap check_45377f78dd0a_15 e :=
  gap_iff check_45377f78dd0a_15 e
example : tests check_45377f78dd0a_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第二十二条（节选）　本办法实施中的具体问题由四川省人民政府负责解释。
办理管理主体
-/
def check_0e2e798f30d7_22 : Rule := ⟨"本办法实施中的具体问题", "四川省人民政府", .administer, "负责解释", false, false⟩
theorem rule_0e2e798f30d7_22 (e : Evidence) :
    review check_0e2e798f30d7_22 e = .missing ↔ gap check_0e2e798f30d7_22 e :=
  gap_iff check_0e2e798f30d7_22 e
example : tests check_0e2e798f30d7_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第四十六条（节选）　实行政府指导价的中医医疗服务项目收费标准，按照国家相关规定，由市州以上地方人民政府医疗保障主管部门制定。
制定编制主体
-/
def check_269e820c5cf3_46 : Rule := ⟨"实行政府指导价的中医医疗服务项目收费标准，按照国家相关规定，", "市州以上地方人民政府医疗保障主管部门", .prepare, "制定", false, false⟩
theorem rule_269e820c5cf3_46 (e : Evidence) :
    review check_269e820c5cf3_46 e = .missing ↔ gap check_269e820c5cf3_46 e :=
  gap_iff check_269e820c5cf3_46 e
example : tests check_269e820c5cf3_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第四条（节选）　每届乡、民族乡、镇人民代表大会第一次会议由上届人民代表大会主席团负责筹备、召集。
办理管理主体
-/
def check_f551fca05c1d_4 : Rule := ⟨"每届乡、民族乡、镇人民代表大会第一次会议", "上届人民代表大会主席团", .administer, "负责筹备、召集", false, false⟩
theorem rule_f551fca05c1d_4 (e : Evidence) :
    review check_f551fca05c1d_4 e = .missing ↔ gap check_f551fca05c1d_4 e :=
  gap_iff check_f551fca05c1d_4 e
example : tests check_f551fca05c1d_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第十三条（节选）　闭会期间代表提出的建议、批评和意见由省人民代表大会常务委员会代表工作机构受理。
办理管理主体
-/
def check_fd90b509d8b8_13 : Rule := ⟨"闭会期间代表提出的建议、批评和意见", "省人民代表大会常务委员会代表工作机构", .administer, "受理", false, false⟩
theorem rule_fd90b509d8b8_13 (e : Evidence) :
    review check_fd90b509d8b8_13 e = .missing ↔ gap check_fd90b509d8b8_13 e :=
  gap_iff check_fd90b509d8b8_13 e
example : tests check_fd90b509d8b8_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第五十七条（节选）　常务委员会通过的地方性法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_1760ab9b4aa8_57 : Rule := ⟨"常务委员会通过的地方性法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_1760ab9b4aa8_57 (e : Evidence) :
    review check_1760ab9b4aa8_57 e = .missing ↔ gap check_1760ab9b4aa8_57 e :=
  gap_iff check_1760ab9b4aa8_57 e
example : tests check_1760ab9b4aa8_57 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第十四条（节选）　任前法律知识考试办法由省人民代表大会常务委员会主任会议制定。
制定编制主体
-/
def check_18882679a19f_14 : Rule := ⟨"任前法律知识考试办法", "省人民代表大会常务委员会主任会议", .prepare, "制定", false, false⟩
theorem rule_18882679a19f_14 (e : Evidence) :
    review check_18882679a19f_14 e = .missing ↔ gap check_18882679a19f_14 e :=
  gap_iff check_18882679a19f_14 e
example : tests check_18882679a19f_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第六条（节选）　省人民代表大会常务委员会讨论、决定重大事项和省人民政府重大决策出台前向省人民代表大会常务委员会报告事项的年度工作计划草案由省人民代表大会常务委员会主任会议决定，
决定审批主体
-/
def check_efa39aeb7dc5_6 : Rule := ⟨"省人民代表大会常务委员会讨论、决定重大事项和省人民政府重大决策出台前向省人民代表大会常务委员会报告事项的年度工作计划草案", "省人民代表大会常务委员会主任会议", .decide, "决定", false, false⟩
theorem rule_efa39aeb7dc5_6 (e : Evidence) :
    review check_efa39aeb7dc5_6 e = .missing ↔ gap check_efa39aeb7dc5_6 e :=
  gap_iff check_efa39aeb7dc5_6 e
example : tests check_efa39aeb7dc5_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第八条（节选）　常务委员会会议议程草案由主任会议拟定，
制定编制主体
-/
def check_ccd1be703674_8 : Rule := ⟨"常务委员会会议议程草案", "主任会议", .prepare, "拟定", false, false⟩
theorem rule_ccd1be703674_8 (e : Evidence) :
    review check_ccd1be703674_8 e = .missing ↔ gap check_ccd1be703674_8 e :=
  gap_iff check_ccd1be703674_8 e
example : tests check_ccd1be703674_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第二十六条（节选）　地方性法规案由法制委员会提出审议结果的报告和草案修改稿、草案表决稿。
制定编制主体
-/
def check_ccd1be703674_26 : Rule := ⟨"地方性法规案", "法制委员会", .prepare, "提出审议结果的报告和草案修改稿、草案表决稿", false, false⟩
theorem rule_ccd1be703674_26 (e : Evidence) :
    review check_ccd1be703674_26 e = .missing ↔ gap check_ccd1be703674_26 e :=
  gap_iff check_ccd1be703674_26 e
example : tests check_ccd1be703674_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第三条（节选）　会议召开的日期由省人民代表大会常务委员会决定，
决定审批主体
-/
def check_9e9f764b8b56_3 : Rule := ⟨"会议召开的日期", "省人民代表大会常务委员会", .decide, "决定", false, false⟩
theorem rule_9e9f764b8b56_3 (e : Evidence) :
    review check_9e9f764b8b56_3 e = .missing ↔ gap check_9e9f764b8b56_3 e :=
  gap_iff check_9e9f764b8b56_3 e
example : tests check_9e9f764b8b56_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第七十六条（节选）　本规则由四川省人民代表大会常务委员会负责解释。
办理管理主体
-/
def check_9e9f764b8b56_76 : Rule := ⟨"本规则", "四川省人民代表大会常务委员会", .administer, "负责解释", false, false⟩
theorem rule_9e9f764b8b56_76 (e : Evidence) :
    review check_9e9f764b8b56_76 e = .missing ↔ gap check_9e9f764b8b56_76 e :=
  gap_iff check_9e9f764b8b56_76 e
example : tests check_9e9f764b8b56_76 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第十九条（节选）　行政性、事业性收费由各级物价部门负责管理和监督。
办理管理主体
-/
def check_b18bf3acba7a_19 : Rule := ⟨"行政性、事业性收费", "各级物价部门", .administer, "负责管理和监督", false, false⟩
theorem rule_b18bf3acba7a_19 (e : Evidence) :
    review check_b18bf3acba7a_19 e = .missing ↔ gap check_b18bf3acba7a_19 e :=
  gap_iff check_b18bf3acba7a_19 e
example : tests check_b18bf3acba7a_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第二十三条（节选）　收费许可管理办法由省人民政府制定。
制定编制主体
-/
def check_b18bf3acba7a_23 : Rule := ⟨"收费许可管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_b18bf3acba7a_23 (e : Evidence) :
    review check_b18bf3acba7a_23 e = .missing ↔ gap check_b18bf3acba7a_23 e :=
  gap_iff check_b18bf3acba7a_23 e
example : tests check_b18bf3acba7a_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第八条（节选）　罚款按执法机关行政隶属关系全部上交同级财政，执法机关所需办案经费由财政部门核定拨付。
决定审批主体
-/
def check_7cfa0f38d60f_8 : Rule := ⟨"罚款按执法机关行政隶属关系全部上交同级财政，执法机关所需办案经费", "财政部门", .decide, "核定拨付", false, false⟩
theorem rule_7cfa0f38d60f_8 (e : Evidence) :
    review check_7cfa0f38d60f_8 e = .missing ↔ gap check_7cfa0f38d60f_8 e :=
  gap_iff check_7cfa0f38d60f_8 e
example : tests check_7cfa0f38d60f_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第十九条（节选）　严格限制公墓墓位、墓穴的使用年限，具体期限由省人民政府规定。
制定编制主体
-/
def check_1c5f20a953df_19 : Rule := ⟨"严格限制公墓墓位、墓穴的使用年限，具体期限", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_1c5f20a953df_19 (e : Evidence) :
    review check_1c5f20a953df_19 e = .missing ↔ gap check_1c5f20a953df_19 e :=
  gap_iff check_1c5f20a953df_19 e
example : tests check_1c5f20a953df_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第十九条（节选）　国家拨款用于农村机电提灌设施建设和更新改造的资金，由农业机械主管部门统筹规划使用，
组织实施主体
-/
def check_b6471b7a2ca4_19 : Rule := ⟨"国家拨款用于农村机电提灌设施建设和更新改造的资金，", "农业机械主管部门", .organize, "统筹规划使用", false, false⟩
theorem rule_b6471b7a2ca4_19 (e : Evidence) :
    review check_b6471b7a2ca4_19 e = .missing ↔ gap check_b6471b7a2ca4_19 e :=
  gap_iff check_b6471b7a2ca4_19 e
example : tests check_b6471b7a2ca4_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第十四条（节选）　捐赠的公益事业工程项目竣工后，由项目所在地县级以上地方人民政府侨务行政主管部门颁发华侨捐赠兴办公益事业项目确认证书，
办理管理主体
-/
def check_98f9dab39c31_14 : Rule := ⟨"捐赠的公益事业工程项目竣工后，", "项目所在地县级以上地方人民政府侨务行政主管部门", .administer, "颁发华侨捐赠兴办公益事业项目确认证书", false, false⟩
theorem rule_98f9dab39c31_14 (e : Evidence) :
    review check_98f9dab39c31_14 e = .missing ↔ gap check_98f9dab39c31_14 e :=
  gap_iff check_98f9dab39c31_14 e
example : tests check_98f9dab39c31_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第十八条（节选）　养护规范由省绿化委员会发布。
公告发布主体
-/
def check_b4d576b45b1a_18 : Rule := ⟨"养护规范", "省绿化委员会", .publish, "发布", false, false⟩
theorem rule_b4d576b45b1a_18 (e : Evidence) :
    review check_b4d576b45b1a_18 e = .missing ↔ gap check_b4d576b45b1a_18 e :=
  gap_iff check_b4d576b45b1a_18 e
example : tests check_b4d576b45b1a_18 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第十五条（节选）　国家珍贵古籍名录由省人民政府文化主管部门组织申报。
组织实施主体
-/
def check_6e8a1f28d88d_15 : Rule := ⟨"国家珍贵古籍名录", "省人民政府文化主管部门", .organize, "组织申报", false, false⟩
theorem rule_6e8a1f28d88d_15 (e : Evidence) :
    review check_6e8a1f28d88d_15 e = .missing ↔ gap check_6e8a1f28d88d_15 e :=
  gap_iff check_6e8a1f28d88d_15 e
example : tests check_6e8a1f28d88d_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第十六条（节选）　省古籍重点保护单位、省古籍保护单位由省人民政府批准公布。
决定审批主体
-/
def check_6e8a1f28d88d_16 : Rule := ⟨"省古籍重点保护单位、省古籍保护单位", "省人民政府", .decide, "批准公布", false, false⟩
theorem rule_6e8a1f28d88d_16 (e : Evidence) :
    review check_6e8a1f28d88d_16 e = .missing ↔ gap check_6e8a1f28d88d_16 e :=
  gap_iff check_6e8a1f28d88d_16 e
example : tests check_6e8a1f28d88d_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第二十二条（节选）　国家和省投资的重大建设项目的开标和评标地点由省人民政府确定。
决定审批主体
-/
def check_14484e8f536d_22 : Rule := ⟨"国家和省投资的重大建设项目的开标和评标地点", "省人民政府", .decide, "确定", false, false⟩
theorem rule_14484e8f536d_22 (e : Evidence) :
    review check_14484e8f536d_22 e = .missing ↔ gap check_14484e8f536d_22 e :=
  gap_iff check_14484e8f536d_22 e
example : tests check_14484e8f536d_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第五十条（节选）　两个以上行政主管部门对同一违法行为都有处罚权的，由先受理的机关处理。
办理管理主体
-/
def check_14484e8f536d_50 : Rule := ⟨"两个以上行政主管部门对同一违法行为都有处罚权的，", "先受理的机关", .administer, "处理", false, false⟩
theorem rule_14484e8f536d_50 (e : Evidence) :
    review check_14484e8f536d_50 e = .missing ↔ gap check_14484e8f536d_50 e :=
  gap_iff check_14484e8f536d_50 e
example : tests check_14484e8f536d_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第三十五条（节选）　对由房屋征收部门提供周转用房过渡的被征收人，
办理管理主体
-/
def check_22082081f069_35 : Rule := ⟨"对", "房屋征收部门", .administer, "提供周转用房过渡的被征收人", false, false⟩
theorem rule_22082081f069_35 (e : Evidence) :
    review check_22082081f069_35 e = .missing ↔ gap check_22082081f069_35 e :=
  gap_iff check_22082081f069_35 e
example : tests check_22082081f069_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第二十一条（节选）　查处非法占用土地案件依法没收的建筑物和其他设施，由国土资源行政主管部门依法处理。
办理管理主体
-/
def check_adafe324f6f5_21 : Rule := ⟨"查处非法占用土地案件依法没收的建筑物和其他设施，", "国土资源行政主管部门", .administer, "处理", true, false⟩
theorem rule_adafe324f6f5_21 (e : Evidence) :
    review check_adafe324f6f5_21 e = .missing ↔ gap check_adafe324f6f5_21 e :=
  gap_iff check_adafe324f6f5_21 e
example : tests check_adafe324f6f5_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第十五条（节选）　省级志书由省人民政府组织审查验收。
组织实施主体
-/
def check_aae3b2e48026_15 : Rule := ⟨"省级志书", "省人民政府", .organize, "组织审查验收", false, false⟩
theorem rule_aae3b2e48026_15 (e : Evidence) :
    review check_aae3b2e48026_15 e = .missing ↔ gap check_aae3b2e48026_15 e :=
  gap_iff check_aae3b2e48026_15 e
example : tests check_aae3b2e48026_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第十一条（节选）　地质遗迹由省级以上地质矿产行政主管部门认定。
决定审批主体
-/
def check_875e9e82cd67_11 : Rule := ⟨"地质遗迹", "省级以上地质矿产行政主管部门", .decide, "认定", false, false⟩
theorem rule_875e9e82cd67_11 (e : Evidence) :
    review check_875e9e82cd67_11 e = .missing ↔ gap check_875e9e82cd67_11 e :=
  gap_iff check_875e9e82cd67_11 e
example : tests check_875e9e82cd67_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第十六条（节选）　城镇道路、桥梁、地下通道、公共广场、公共水域等公共区域的容貌和环境卫生，由城市环境卫生主管部门负责。
办理管理主体
-/
def check_3b3cf57934b0_16 : Rule := ⟨"城镇道路、桥梁、地下通道、公共广场、公共水域等公共区域的容貌和环境卫生，", "城市环境卫生主管部门", .administer, "负责", false, false⟩
theorem rule_3b3cf57934b0_16 (e : Evidence) :
    review check_3b3cf57934b0_16 e = .missing ↔ gap check_3b3cf57934b0_16 e :=
  gap_iff check_3b3cf57934b0_16 e
example : tests check_3b3cf57934b0_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第十一条（节选）　设区的市的城市总体规划，由市人民政府报省人民政府审批。
决定审批主体
-/
def check_8797dac80494_11 : Rule := ⟨"设区的市的城市总体规划，", "市人民政府报省人民政府", .decide, "审批", false, false⟩
theorem rule_8797dac80494_11 (e : Evidence) :
    review check_8797dac80494_11 e = .missing ↔ gap check_8797dac80494_11 e :=
  gap_iff check_8797dac80494_11 e
example : tests check_8797dac80494_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第十二条（节选）　成都市所辖县人民政府所在地镇的城市总体规划，由县人民政府报成都市人民政府审批，
决定审批主体
-/
def check_8797dac80494_12 : Rule := ⟨"成都市所辖县人民政府所在地镇的城市总体规划，", "县人民政府报成都市人民政府", .decide, "审批", false, false⟩
theorem rule_8797dac80494_12 (e : Evidence) :
    review check_8797dac80494_12 e = .missing ↔ gap check_8797dac80494_12 e :=
  gap_iff check_8797dac80494_12 e
example : tests check_8797dac80494_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第二十七条（节选）　二次供水具体管理办法由省人民政府住房城乡建设主管部门制定。
制定编制主体
-/
def check_c9d1e62c7bd2_27 : Rule := ⟨"二次供水具体管理办法", "省人民政府住房城乡建设主管部门", .prepare, "制定", false, false⟩
theorem rule_c9d1e62c7bd2_27 (e : Evidence) :
    review check_c9d1e62c7bd2_27 e = .missing ↔ gap check_c9d1e62c7bd2_27 e :=
  gap_iff check_c9d1e62c7bd2_27 e
example : tests check_c9d1e62c7bd2_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第四十五条（节选）　公用性用水费用由当地人民政府承担。
办理管理主体
-/
def check_c9d1e62c7bd2_45 : Rule := ⟨"公用性用水费用", "当地人民政府", .administer, "承担", false, false⟩
theorem rule_c9d1e62c7bd2_45 (e : Evidence) :
    review check_c9d1e62c7bd2_45 e = .missing ↔ gap check_c9d1e62c7bd2_45 e :=
  gap_iff check_c9d1e62c7bd2_45 e
example : tests check_c9d1e62c7bd2_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第十七条（节选）　设市城市的园林绿化规划由同级城市人民政府审批，
决定审批主体
-/
def check_69c6da57150c_17 : Rule := ⟨"设市城市的园林绿化规划", "同级城市人民政府", .decide, "审批", false, false⟩
theorem rule_69c6da57150c_17 (e : Evidence) :
    review check_69c6da57150c_17 e = .missing ↔ gap check_69c6da57150c_17 e :=
  gap_iff check_69c6da57150c_17 e
example : tests check_69c6da57150c_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第三十八条（节选）　供应中水可实行计量收费，中水水费标准由规划建设中水设施的市、县级人民政府规定。
制定编制主体
-/
def check_54a1352e089c_38 : Rule := ⟨"供应中水可实行计量收费，中水水费标准", "规划建设中水设施的市、县级人民政府", .prepare, "规定", false, false⟩
theorem rule_54a1352e089c_38 (e : Evidence) :
    review check_54a1352e089c_38 e = .missing ↔ gap check_54a1352e089c_38 e :=
  gap_iff check_54a1352e089c_38 e
example : tests check_54a1352e089c_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第十九条（节选）　对享受放宽标准取得的执业资格实行分别管理，具体办法由省人民政府司法行政部门制定。
制定编制主体
-/
def check_fa60f12b1b44_19 : Rule := ⟨"对享受放宽标准取得的执业资格实行分别管理，具体办法", "省人民政府司法行政部门", .prepare, "制定", false, false⟩
theorem rule_fa60f12b1b44_19 (e : Evidence) :
    review check_fa60f12b1b44_19 e = .missing ↔ gap check_fa60f12b1b44_19 e :=
  gap_iff check_fa60f12b1b44_19 e
example : tests check_fa60f12b1b44_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第四十七条（节选）　设立大熊猫国家公园保护基金，具体管理办法由省人民政府制定。
制定编制主体
-/
def check_a918762fe453_47 : Rule := ⟨"设立大熊猫国家公园保护基金，具体管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_a918762fe453_47 (e : Evidence) :
    review check_a918762fe453_47 e = .missing ↔ gap check_a918762fe453_47 e :=
  gap_iff check_a918762fe453_47 e
example : tests check_a918762fe453_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第十二条（节选）　实施统筹的具体办法，由省人民政府另行制定。
制定编制主体
-/
def check_de1a15ab58c6_12 : Rule := ⟨"实施统筹的具体办法，", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_de1a15ab58c6_12 (e : Evidence) :
    review check_de1a15ab58c6_12 e = .missing ↔ gap check_de1a15ab58c6_12 e :=
  gap_iff check_de1a15ab58c6_12 e
example : tests check_de1a15ab58c6_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第三十六条（节选）　失业保险经办机构未在规定期限内确认失业人员享受失业保险待遇资格和期限的，由劳动保障行政部门责令限期改正；
责令改正主体
-/
def check_de1a15ab58c6_36 : Rule := ⟨"失业保险经办机构未在规定期限内确认失业人员享受失业保险待遇资格和期限的，", "劳动保障行政部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_de1a15ab58c6_36 (e : Evidence) :
    review check_de1a15ab58c6_36 e = .missing ↔ gap check_de1a15ab58c6_36 e :=
  gap_iff check_de1a15ab58c6_36 e
example : tests check_de1a15ab58c6_36 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第十五条（节选）　地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员的宪法宣誓仪式，由任命机关组织。
组织实施主体
-/
def check_26a56d2cdbd4_15 : Rule := ⟨"地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员的宪法宣誓仪式，", "任命机关", .organize, "组织", false, false⟩
theorem rule_26a56d2cdbd4_15 (e : Evidence) :
    review check_26a56d2cdbd4_15 e = .missing ↔ gap check_26a56d2cdbd4_15 e :=
  gap_iff check_26a56d2cdbd4_15 e
example : tests check_26a56d2cdbd4_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第二十三条（节选）　个人挂靠单位对外经营，其聘用的人员发生工伤的，由被挂靠单位承担工伤保险责任。
办理管理主体
-/
def check_0b3ea3538ae3_23 : Rule := ⟨"个人挂靠单位对外经营，其聘用的人员发生工伤的，", "被挂靠单位", .administer, "承担工伤保险责任", false, false⟩
theorem rule_0b3ea3538ae3_23 (e : Evidence) :
    review check_0b3ea3538ae3_23 e = .missing ↔ gap check_0b3ea3538ae3_23 e :=
  gap_iff check_0b3ea3538ae3_23 e
example : tests check_0b3ea3538ae3_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第二十九条（节选）　未参加工伤保险的由用人单位承担。
办理管理主体
-/
def check_0b3ea3538ae3_29 : Rule := ⟨"未参加工伤保险的", "用人单位", .administer, "承担", false, false⟩
theorem rule_0b3ea3538ae3_29 (e : Evidence) :
    review check_0b3ea3538ae3_29 e = .missing ↔ gap check_0b3ea3538ae3_29 e :=
  gap_iff check_0b3ea3538ae3_29 e
example : tests check_0b3ea3538ae3_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第三十条（节选）　未依法参加工伤保险的，工伤职工依法应该享受的工伤保险待遇全部由用人单位支付。
办理管理主体
-/
def check_0b3ea3538ae3_30 : Rule := ⟨"未依法参加工伤保险的，工伤职工依法应该享受的工伤保险待遇全部", "用人单位", .administer, "支付", false, false⟩
theorem rule_0b3ea3538ae3_30 (e : Evidence) :
    review check_0b3ea3538ae3_30 e = .missing ↔ gap check_0b3ea3538ae3_30 e :=
  gap_iff check_0b3ea3538ae3_30 e
example : tests check_0b3ea3538ae3_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第三十四条（节选）　未参加工伤保险的，由用人单位支付一次性工伤医疗补助金和一次性伤残就业补助金。
办理管理主体
-/
def check_0b3ea3538ae3_34 : Rule := ⟨"未参加工伤保险的，", "用人单位", .administer, "支付一次性工伤医疗补助金和一次性伤残就业补助金", false, false⟩
theorem rule_0b3ea3538ae3_34 (e : Evidence) :
    review check_0b3ea3538ae3_34 e = .missing ↔ gap check_0b3ea3538ae3_34 e :=
  gap_iff check_0b3ea3538ae3_34 e
example : tests check_0b3ea3538ae3_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第三十六条（节选）　一次性支付供养亲属抚恤金的具体标准，由省人民政府规定。
制定编制主体
-/
def check_0b3ea3538ae3_36 : Rule := ⟨"一次性支付供养亲属抚恤金的具体标准，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_0b3ea3538ae3_36 (e : Evidence) :
    review check_0b3ea3538ae3_36 e = .missing ↔ gap check_0b3ea3538ae3_36 e :=
  gap_iff check_0b3ea3538ae3_36 e
example : tests check_0b3ea3538ae3_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第四十二条（节选）　用人单位未足额缴纳工伤保险费造成工伤职工工伤保险待遇降低的，由用人单位承担待遇补差责任。
办理管理主体
-/
def check_0b3ea3538ae3_42 : Rule := ⟨"用人单位未足额缴纳工伤保险费造成工伤职工工伤保险待遇降低的，", "用人单位", .administer, "承担待遇补差责任", false, false⟩
theorem rule_0b3ea3538ae3_42 (e : Evidence) :
    review check_0b3ea3538ae3_42 e = .missing ↔ gap check_0b3ea3538ae3_42 e :=
  gap_iff check_0b3ea3538ae3_42 e
example : tests check_0b3ea3538ae3_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第十条（节选）　机关、学校、团体、企业、事业单位设立有线广播电视站，由县级以上人民政府广播电视行政部门审核同意，
决定审批主体
-/
def check_e334d9eded5e_10 : Rule := ⟨"机关、学校、团体、企业、事业单位设立有线广播电视站，", "县级以上人民政府广播电视行政部门", .decide, "审核同意", false, false⟩
theorem rule_e334d9eded5e_10 (e : Evidence) :
    review check_e334d9eded5e_10 e = .missing ↔ gap check_e334d9eded5e_10 e :=
  gap_iff check_e334d9eded5e_10 e
example : tests check_e334d9eded5e_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第十四条（节选）　建立有线电视频道，设立网上播出前端和经营广播电视节目传送业务等，由县级以上人民政府广播电视行政部门逐级上报省广播电视行政部门批准。
决定审批主体
-/
def check_e334d9eded5e_14 : Rule := ⟨"建立有线电视频道，设立网上播出前端和经营广播电视节目传送业务等，", "县级以上人民政府广播电视行政部门逐级上报省广播电视行政部门", .decide, "批准", false, false⟩
theorem rule_e334d9eded5e_14 (e : Evidence) :
    review check_e334d9eded5e_14 e = .missing ↔ gap check_e334d9eded5e_14 e :=
  gap_iff check_e334d9eded5e_14 e
example : tests check_e334d9eded5e_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第二十四条（节选）　广播电视节目由广播电台、电视台、有线广播电视台以及国家或省广播电视行政部门批准设立的广播电视节目制作经营单位制作。
决定审批主体
-/
def check_e334d9eded5e_24 : Rule := ⟨"广播电视节目", "广播电台、电视台、有线广播电视台以及国家或省广播电视行政部门", .decide, "批准设立的广播电视节目制作经营单位制作", false, false⟩
theorem rule_e334d9eded5e_24 (e : Evidence) :
    review check_e334d9eded5e_24 e = .missing ↔ gap check_e334d9eded5e_24 e :=
  gap_iff check_e334d9eded5e_24 e
example : tests check_e334d9eded5e_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第十六条（节选）　建设工程招标信息，由建设单位和建设工程招标投标管理机构发布。
公告发布主体
-/
def check_c7d575a98049_16 : Rule := ⟨"建设工程招标信息，", "建设单位和建设工程招标投标管理机构", .publish, "发布", false, false⟩
theorem rule_c7d575a98049_16 (e : Evidence) :
    review check_c7d575a98049_16 e = .missing ↔ gap check_c7d575a98049_16 e :=
  gap_iff check_c7d575a98049_16 e
example : tests check_c7d575a98049_16 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第四十一条（节选）　因不可抗力造成的质量缺陷，维修费用由建设单位承担。
办理管理主体
-/
def check_c7d575a98049_41 : Rule := ⟨"因不可抗力造成的质量缺陷，维修费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_c7d575a98049_41 (e : Evidence) :
    review check_c7d575a98049_41 e = .missing ↔ gap check_c7d575a98049_41 e :=
  gap_iff check_c7d575a98049_41 e
example : tests check_c7d575a98049_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第八条（节选）　省级开发区的设立，由市（州）人民政府向省人民政府提出申请，
制定编制主体
-/
def check_5a1f24bec953_8 : Rule := ⟨"省级开发区的设立，", "市（州）人民政府向省人民政府", .prepare, "提出申请", false, false⟩
theorem rule_5a1f24bec953_8 (e : Evidence) :
    review check_5a1f24bec953_8 e = .missing ↔ gap check_5a1f24bec953_8 e :=
  gap_iff check_5a1f24bec953_8 e
example : tests check_5a1f24bec953_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第二十五条（节选）　役前教育的时间、内容、方式以及相关保障等由省人民政府征兵办公室规定。
制定编制主体
-/
def check_426e0aff018a_25 : Rule := ⟨"役前教育的时间、内容、方式以及相关保障等", "省人民政府征兵办公室", .prepare, "规定", false, false⟩
theorem rule_426e0aff018a_25 (e : Evidence) :
    review check_426e0aff018a_25 e = .missing ↔ gap check_426e0aff018a_25 e :=
  gap_iff check_426e0aff018a_25 e
example : tests check_426e0aff018a_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第三十条（节选）　新兵运输工作由县级以上地方人民政府征兵办公室负责协调并组织实施。
办理管理主体
-/
def check_426e0aff018a_30 : Rule := ⟨"新兵运输工作", "县级以上地方人民政府征兵办公室", .administer, "负责协调并组织实施", false, false⟩
theorem rule_426e0aff018a_30 (e : Evidence) :
    review check_426e0aff018a_30 e = .missing ↔ gap check_426e0aff018a_30 e :=
  gap_iff check_426e0aff018a_30 e
example : tests check_426e0aff018a_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第十一条（节选）　因涉密、场地限制不能进入政务服务中心办理的，由同级人民政府决定。
决定审批主体
-/
def check_30b9508c6962_11 : Rule := ⟨"因涉密、场地限制不能进入政务服务中心办理的，", "同级人民政府", .decide, "决定", false, false⟩
theorem rule_30b9508c6962_11 (e : Evidence) :
    review check_30b9508c6962_11 e = .missing ↔ gap check_30b9508c6962_11 e :=
  gap_iff check_30b9508c6962_11 e
example : tests check_30b9508c6962_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第二十三条（节选）　政务服务事项依法需要政务服务部门组织进行现场检验、检查、检测、评估、论证的，由政务服务内设机构组织开展。
组织实施主体
-/
def check_30b9508c6962_23 : Rule := ⟨"政务服务事项依法需要政务服务部门组织进行现场检验、检查、检测、评估、论证的，", "政务服务内设机构", .organize, "组织开展", false, false⟩
theorem rule_30b9508c6962_23 (e : Evidence) :
    review check_30b9508c6962_23 e = .missing ↔ gap check_30b9508c6962_23 e :=
  gap_iff check_30b9508c6962_23 e
example : tests check_30b9508c6962_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第二十五条（节选）　一个政务服务事项涉及两个以上部门的，由政务服务管理机构协调相关政务服务部门按照统一受理、提前介入、同步审查的原则实行并联审批。
组织实施主体
-/
def check_30b9508c6962_25 : Rule := ⟨"一个政务服务事项涉及两个以上部门的，", "政务服务管理机构", .organize, "协调相关政务服务部门按照统一受理、提前介入、同步审查的原则实行并联审批", false, false⟩
theorem rule_30b9508c6962_25 (e : Evidence) :
    review check_30b9508c6962_25 e = .missing ↔ gap check_30b9508c6962_25 e :=
  gap_iff check_30b9508c6962_25 e
example : tests check_30b9508c6962_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第二十七条（节选）　村镇集中供水设施，以总表结算的，总表及总表水源侧的供水设施由供水单位负责管理，
办理管理主体
-/
def check_1bf635de57c3_27 : Rule := ⟨"村镇集中供水设施，以总表结算的，总表及总表水源侧的供水设施", "供水单位", .administer, "负责管理", false, false⟩
theorem rule_1bf635de57c3_27 (e : Evidence) :
    review check_1bf635de57c3_27 e = .missing ↔ gap check_1bf635de57c3_27 e :=
  gap_iff check_1bf635de57c3_27 e
example : tests check_1bf635de57c3_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第八条（节选）　村镇规划由乡级人民政府负责组织编制。
办理管理主体
-/
def check_2ae89507143a_8 : Rule := ⟨"村镇规划", "乡级人民政府", .administer, "负责组织编制", false, false⟩
theorem rule_2ae89507143a_8 (e : Evidence) :
    review check_2ae89507143a_8 e = .missing ↔ gap check_2ae89507143a_8 e :=
  gap_iff check_2ae89507143a_8 e
example : tests check_2ae89507143a_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第十五条（节选）　村镇总体规划和集镇建设规划，须经乡级人民代表大会审议同意，由乡级人民政府报县级人民政府批准；
决定审批主体
-/
def check_2ae89507143a_15 : Rule := ⟨"村镇总体规划和集镇建设规划，须经乡级人民代表大会审议同意，", "乡级人民政府报县级人民政府", .decide, "批准", false, false⟩
theorem rule_2ae89507143a_15 (e : Evidence) :
    review check_2ae89507143a_15 e = .missing ↔ gap check_2ae89507143a_15 e :=
  gap_iff check_2ae89507143a_15 e
example : tests check_2ae89507143a_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第十条（节选）　因工程项目建设导致林木种质资源受到威胁，需要抢救性收集、保护的，所产生的相关费用由项目建设单位承担。
办理管理主体
-/
def check_87c33af3c91a_10 : Rule := ⟨"因工程项目建设导致林木种质资源受到威胁，需要抢救性收集、保护的，所产生的相关费用", "项目建设单位", .administer, "承担", false, false⟩
theorem rule_87c33af3c91a_10 (e : Evidence) :
    review check_87c33af3c91a_10 e = .missing ↔ gap check_87c33af3c91a_10 e :=
  gap_iff check_87c33af3c91a_10 e
example : tests check_87c33af3c91a_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第八条（节选）　具体办法由省人民政府林业草原主管部门制定。
制定编制主体
-/
def check_ff6dbec764d2_8 : Rule := ⟨"具体办法", "省人民政府林业草原主管部门", .prepare, "制定", false, false⟩
theorem rule_ff6dbec764d2_8 (e : Evidence) :
    review check_ff6dbec764d2_8 e = .missing ↔ gap check_ff6dbec764d2_8 e :=
  gap_iff check_ff6dbec764d2_8 e
example : tests check_ff6dbec764d2_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第九条（节选）　较大森林火灾信息由省人民政府林业行政主管部门发布。
公告发布主体
-/
def check_b96fa3783d71_9 : Rule := ⟨"较大森林火灾信息", "省人民政府林业行政主管部门", .publish, "发布", false, false⟩
theorem rule_b96fa3783d71_9 (e : Evidence) :
    review check_b96fa3783d71_9 e = .missing ↔ gap check_b96fa3783d71_9 e :=
  gap_iff check_b96fa3783d71_9 e
example : tests check_b96fa3783d71_9 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第十一条（节选）　医学教学、科研等单位需要利用遗体进行教学、科研的，由死者亲属和使用遗体的单位到县（市、区）以上民政部门办理手续。
办理管理主体
-/
def check_9ebfc8ee6000_11 : Rule := ⟨"医学教学、科研等单位需要利用遗体进行教学、科研的，", "死者亲属和使用遗体的单位到县（市、区）以上民政部门", .administer, "办理手续", false, false⟩
theorem rule_9ebfc8ee6000_11 (e : Evidence) :
    review check_9ebfc8ee6000_11 e = .missing ↔ gap check_9ebfc8ee6000_11 e :=
  gap_iff check_9ebfc8ee6000_11 e
example : tests check_9ebfc8ee6000_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第十九条（节选）　对逾期拒不迁葬的或无主坟墓由建设单位处理。
办理管理主体
-/
def check_9ebfc8ee6000_19 : Rule := ⟨"对逾期拒不迁葬的或无主坟墓", "建设单位", .administer, "处理", false, false⟩
theorem rule_9ebfc8ee6000_19 (e : Evidence) :
    review check_9ebfc8ee6000_19 e = .missing ↔ gap check_9ebfc8ee6000_19 e :=
  gap_iff check_9ebfc8ee6000_19 e
example : tests check_9ebfc8ee6000_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第十一条（节选）　水资源分配由省人民政府水行政主管部门负责。
办理管理主体
-/
def check_1ef748246169_11 : Rule := ⟨"水资源分配", "省人民政府水行政主管部门", .administer, "负责", false, false⟩
theorem rule_1ef748246169_11 (e : Evidence) :
    review check_1ef748246169_11 e = .missing ↔ gap check_1ef748246169_11 e :=
  gap_iff check_1ef748246169_11 e
example : tests check_1ef748246169_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第十八条（节选）　水利工程建设按照管理权限，实行分级负责，具体办法由省人民政府制定。
制定编制主体
-/
def check_1ef748246169_18 : Rule := ⟨"水利工程建设按照管理权限，实行分级负责，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_1ef748246169_18 (e : Evidence) :
    review check_1ef748246169_18 e = .missing ↔ gap check_1ef748246169_18 e :=
  gap_iff check_1ef748246169_18 e
example : tests check_1ef748246169_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第二十一条（节选）　水利工程验收合格后，由县级以上地方人民政府水行政主管部门组织造册存档。
组织实施主体
-/
def check_1ef748246169_21 : Rule := ⟨"水利工程验收合格后，", "县级以上地方人民政府水行政主管部门", .organize, "组织造册存档", false, false⟩
theorem rule_1ef748246169_21 (e : Evidence) :
    review check_1ef748246169_21 e = .missing ↔ gap check_1ef748246169_21 e :=
  gap_iff check_1ef748246169_21 e
example : tests check_1ef748246169_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第二十四条（节选）　补偿办法由省人民政府制定。
制定编制主体
-/
def check_1ef748246169_24 : Rule := ⟨"补偿办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_1ef748246169_24 (e : Evidence) :
    review check_1ef748246169_24 e = .missing ↔ gap check_1ef748246169_24 e :=
  gap_iff check_1ef748246169_24 e
example : tests check_1ef748246169_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第十条（节选）　国家重要水文测站的设立、调整由省人民政府水行政主管部门报国务院水行政主管部门批准；
决定审批主体
-/
def check_4a58e0a5b1a2_10 : Rule := ⟨"国家重要水文测站的设立、调整", "省人民政府水行政主管部门报国务院水行政主管部门", .decide, "批准", false, false⟩
theorem rule_4a58e0a5b1a2_10 (e : Evidence) :
    review check_4a58e0a5b1a2_10 e = .missing ↔ gap check_4a58e0a5b1a2_10 e :=
  gap_iff check_4a58e0a5b1a2_10 e
example : tests check_4a58e0a5b1a2_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第八条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_faf4e3e98b56_8 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_faf4e3e98b56_8 (e : Evidence) :
    review check_faf4e3e98b56_8 e = .missing ↔ gap check_faf4e3e98b56_8 e :=
  gap_iff check_faf4e3e98b56_8 e
example : tests check_faf4e3e98b56_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第十条（节选）　排污权有偿使用和交易具体办法由省人民政府制定。
制定编制主体
-/
def check_faf4e3e98b56_10 : Rule := ⟨"排污权有偿使用和交易具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_faf4e3e98b56_10 (e : Evidence) :
    review check_faf4e3e98b56_10 e = .missing ↔ gap check_faf4e3e98b56_10 e :=
  gap_iff check_faf4e3e98b56_10 e
example : tests check_faf4e3e98b56_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第七条（节选）　其他港口名录由省人民政府交通行政主管部门确定并公布。
决定审批主体
-/
def check_23adc7135764_7 : Rule := ⟨"其他港口名录", "省人民政府交通行政主管部门", .decide, "确定并公布", false, false⟩
theorem rule_23adc7135764_7 (e : Evidence) :
    review check_23adc7135764_7 e = .missing ↔ gap check_23adc7135764_7 e :=
  gap_iff check_23adc7135764_7 e
example : tests check_23adc7135764_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第十七条（节选）　港口岸线实行有偿和有期限使用，具体办法由省人民政府另行制定。
制定编制主体
-/
def check_23adc7135764_17 : Rule := ⟨"港口岸线实行有偿和有期限使用，具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_23adc7135764_17 (e : Evidence) :
    review check_23adc7135764_17 e = .missing ↔ gap check_23adc7135764_17 e :=
  gap_iff check_23adc7135764_17 e
example : tests check_23adc7135764_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第六十二条（节选）　已交付业主的物业未达到该物业买卖合同约定的交付条件，整改期间的物业费由建设单位承担。
办理管理主体
-/
def check_c3961b007c34_62 : Rule := ⟨"已交付业主的物业未达到该物业买卖合同约定的交付条件，整改期间的物业费", "建设单位", .administer, "承担", false, false⟩
theorem rule_c3961b007c34_62 (e : Evidence) :
    review check_c3961b007c34_62 e = .missing ↔ gap check_c3961b007c34_62 e :=
  gap_iff check_c3961b007c34_62 e
example : tests check_c3961b007c34_62 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第九条（节选）　市（州）现代农业园区发展规划由市（州）人民政府批准，
决定审批主体
-/
def check_2bb447e90871_9 : Rule := ⟨"市（州）现代农业园区发展规划", "市（州）人民政府", .decide, "批准", false, false⟩
theorem rule_2bb447e90871_9 (e : Evidence) :
    review check_2bb447e90871_9 e = .missing ↔ gap check_2bb447e90871_9 e :=
  gap_iff check_2bb447e90871_9 e
example : tests check_2bb447e90871_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第三十条（节选）　各级现代农业园区，由同级人民政府农业农村主管部门牵头组织实施创建、考评，
组织实施主体
-/
def check_2bb447e90871_30 : Rule := ⟨"各级现代农业园区，", "同级人民政府农业农村主管部门", .organize, "牵头组织实施创建、考评", false, false⟩
theorem rule_2bb447e90871_30 (e : Evidence) :
    review check_2bb447e90871_30 e = .missing ↔ gap check_2bb447e90871_30 e :=
  gap_iff check_2bb447e90871_30 e
example : tests check_2bb447e90871_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第二十条（节选）　具体建设项目生态环境影响评价简化的形式和内容，由建设单位报有审批权的生态环境主管部门确认。
决定审批主体
-/
def check_138321ee86d2_20 : Rule := ⟨"具体建设项目生态环境影响评价简化的形式和内容，", "建设单位报有审批权的生态环境主管部门", .decide, "确认", false, false⟩
theorem rule_138321ee86d2_20 (e : Evidence) :
    review check_138321ee86d2_20 e = .missing ↔ gap check_138321ee86d2_20 e :=
  gap_iff check_138321ee86d2_20 e
example : tests check_138321ee86d2_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第二十九条（节选）　协商不一致的，由电力管理部门协调处理。
组织实施主体
-/
def check_3d0f2a230e2c_29 : Rule := ⟨"协商不一致的，", "电力管理部门", .organize, "协调处理", false, false⟩
theorem rule_3d0f2a230e2c_29 (e : Evidence) :
    review check_3d0f2a230e2c_29 e = .missing ↔ gap check_3d0f2a230e2c_29 e :=
  gap_iff check_3d0f2a230e2c_29 e
example : tests check_3d0f2a230e2c_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第十三条（节选）　边探边采的具体办法，由省地质矿产行政主管部门规定。
制定编制主体
-/
def check_0f49f4e0d995_13 : Rule := ⟨"边探边采的具体办法，", "省地质矿产行政主管部门", .prepare, "规定", false, false⟩
theorem rule_0f49f4e0d995_13 (e : Evidence) :
    review check_0f49f4e0d995_13 e = .missing ↔ gap check_0f49f4e0d995_13 e :=
  gap_iff check_0f49f4e0d995_13 e
example : tests check_0f49f4e0d995_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第三十二条（节选）　协商不成的，由有关登记管理机关共同的上一级登记管理机关依法裁决。
决定审批主体
-/
def check_0f49f4e0d995_32 : Rule := ⟨"协商不成的，", "有关登记管理机关共同的上一级登记管理机关", .decide, "裁决", true, false⟩
theorem rule_0f49f4e0d995_32 (e : Evidence) :
    review check_0f49f4e0d995_32 e = .missing ↔ gap check_0f49f4e0d995_32 e :=
  gap_iff check_0f49f4e0d995_32 e
example : tests check_0f49f4e0d995_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第十四条（节选）　用于绿化的自留山，由县级以上人民政府登记造册，
办理管理主体
-/
def check_1da57659e7a6_14 : Rule := ⟨"用于绿化的自留山，", "县级以上人民政府", .administer, "登记造册", false, false⟩
theorem rule_1da57659e7a6_14 (e : Evidence) :
    review check_1da57659e7a6_14 e = .missing ↔ gap check_1da57659e7a6_14 e :=
  gap_iff check_1da57659e7a6_14 e
example : tests check_1da57659e7a6_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第十六条（节选）　城市市区的绿化管理，由城市建设（园林）主管部门负责。
办理管理主体
-/
def check_1da57659e7a6_16 : Rule := ⟨"城市市区的绿化管理，", "城市建设（园林）主管部门", .administer, "负责", false, false⟩
theorem rule_1da57659e7a6_16 (e : Evidence) :
    review check_1da57659e7a6_16 e = .missing ↔ gap check_1da57659e7a6_16 e :=
  gap_iff check_1da57659e7a6_16 e
example : tests check_1da57659e7a6_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第十七条（节选）　铁路沿线两侧的绿化，由铁路部门负责。
办理管理主体
-/
def check_1da57659e7a6_17 : Rule := ⟨"铁路沿线两侧的绿化，", "铁路部门", .administer, "负责", false, false⟩
theorem rule_1da57659e7a6_17 (e : Evidence) :
    review check_1da57659e7a6_17 e = .missing ↔ gap check_1da57659e7a6_17 e :=
  gap_iff check_1da57659e7a6_17 e
example : tests check_1da57659e7a6_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第九条（节选）　城镇街道和农村群众自防和自救消防组织形式，由居民委员会、村民委员会确定。
决定审批主体
-/
def check_98b3c83a6de2_9 : Rule := ⟨"城镇街道和农村群众自防和自救消防组织形式，", "居民委员会、村民委员会", .decide, "确定", false, false⟩
theorem rule_98b3c83a6de2_9 (e : Evidence) :
    review check_98b3c83a6de2_9 e = .missing ↔ gap check_98b3c83a6de2_9 e :=
  gap_iff check_98b3c83a6de2_9 e
example : tests check_98b3c83a6de2_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第四十九条（节选）　具体办法由市（州）人民政府制定。
制定编制主体
-/
def check_8a406e4094cf_49 : Rule := ⟨"具体办法", "市（州）人民政府", .prepare, "制定", false, false⟩
theorem rule_8a406e4094cf_49 (e : Evidence) :
    review check_8a406e4094cf_49 e = .missing ↔ gap check_8a406e4094cf_49 e :=
  gap_iff check_8a406e4094cf_49 e
example : tests check_8a406e4094cf_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第五十八条（节选）　经济困难的失能、半失能老年人家庭进行无障碍设施改造的，可给予一定资金补助，具体标准由县级以上地方人民政府制定。
制定编制主体
-/
def check_8a406e4094cf_58 : Rule := ⟨"经济困难的失能、半失能老年人家庭进行无障碍设施改造的，可给予一定资金补助，具体标准", "县级以上地方人民政府", .prepare, "制定", false, false⟩
theorem rule_8a406e4094cf_58 (e : Evidence) :
    review check_8a406e4094cf_58 e = .missing ↔ gap check_8a406e4094cf_58 e :=
  gap_iff check_8a406e4094cf_58 e
example : tests check_8a406e4094cf_58 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第十四条（节选）　高等职业学校教育由专科、本科及以上教育层次的高等职业学校和普通高等学校实施。
组织实施主体
-/
def check_3198c03cb11b_14 : Rule := ⟨"高等职业学校教育", "专科、本科及以上教育层次的高等职业学校和普通高等学校", .organize, "实施", false, false⟩
theorem rule_3198c03cb11b_14 (e : Evidence) :
    review check_3198c03cb11b_14 e = .missing ↔ gap check_3198c03cb11b_14 e :=
  gap_iff check_3198c03cb11b_14 e
example : tests check_3198c03cb11b_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第十条（节选）　现状技术等级一至七级的航道按照国家有关规定确定并公布，等外级航道由省人民政府交通运输主管部门确定并公布。
决定审批主体
-/
def check_ffaa3a4b6ce0_10 : Rule := ⟨"现状技术等级一至七级的航道按照国家有关规定确定并公布，等外级航道", "省人民政府交通运输主管部门", .decide, "确定并公布", false, false⟩
theorem rule_ffaa3a4b6ce0_10 (e : Evidence) :
    review check_ffaa3a4b6ce0_10 e = .missing ↔ gap check_ffaa3a4b6ce0_10 e :=
  gap_iff check_ffaa3a4b6ce0_10 e
example : tests check_ffaa3a4b6ce0_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第二十条（节选）　航道维护尺度由市（州）航道机构确定并公布。
决定审批主体
-/
def check_ffaa3a4b6ce0_20 : Rule := ⟨"航道维护尺度", "市（州）航道机构", .decide, "确定并公布", false, false⟩
theorem rule_ffaa3a4b6ce0_20 (e : Evidence) :
    review check_ffaa3a4b6ce0_20 e = .missing ↔ gap check_ffaa3a4b6ce0_20 e :=
  gap_iff check_ffaa3a4b6ce0_20 e
example : tests check_ffaa3a4b6ce0_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第十八条（节选）　行政执法监督机关对行政规范性文件的监督，实行备案审查等制度，具体办法由省人民政府规定。
制定编制主体
-/
def check_1f564556526d_18 : Rule := ⟨"行政执法监督机关对行政规范性文件的监督，实行备案审查等制度，具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_1f564556526d_18 (e : Evidence) :
    review check_1f564556526d_18 e = .missing ↔ gap check_1f564556526d_18 e :=
  gap_iff check_1f564556526d_18 e
example : tests check_1f564556526d_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第二十三条（节选）　租用专用信箱的收费标准由省物价部门核定。
决定审批主体
-/
def check_128215ca4c03_23 : Rule := ⟨"租用专用信箱的收费标准", "省物价部门", .decide, "核定", false, false⟩
theorem rule_128215ca4c03_23 (e : Evidence) :
    review check_128215ca4c03_23 e = .missing ↔ gap check_128215ca4c03_23 e :=
  gap_iff check_128215ca4c03_23 e
example : tests check_128215ca4c03_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第十六条（节选）　渠首工程岁修由省都江堰水利工程管理单位组织完成。
组织实施主体
-/
def check_5cd03b01ac95_16 : Rule := ⟨"渠首工程岁修", "省都江堰水利工程管理单位", .organize, "组织完成", false, false⟩
theorem rule_5cd03b01ac95_16 (e : Evidence) :
    review check_5cd03b01ac95_16 e = .missing ↔ gap check_5cd03b01ac95_16 e :=
  gap_iff check_5cd03b01ac95_16 e
example : tests check_5cd03b01ac95_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第十七条（节选）　支渠分水枢纽以下的，由市、县（市、区）人民政府水行政主管部门制定方案，
制定编制主体
-/
def check_5cd03b01ac95_17 : Rule := ⟨"支渠分水枢纽以下的，", "市、县（市、区）人民政府水行政主管部门", .prepare, "制定方案", false, false⟩
theorem rule_5cd03b01ac95_17 (e : Evidence) :
    review check_5cd03b01ac95_17 e = .missing ↔ gap check_5cd03b01ac95_17 e :=
  gap_iff check_5cd03b01ac95_17 e
example : tests check_5cd03b01ac95_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第五条（节选）　野生植物保护所需的保护、资源调查和管理经费，由省、市（州）、县（市、区）财政安排，
办理管理主体
-/
def check_8672e15a2269_5 : Rule := ⟨"野生植物保护所需的保护、资源调查和管理经费，", "省、市（州）、县（市、区）财政", .administer, "安排", false, false⟩
theorem rule_8672e15a2269_5 (e : Evidence) :
    review check_8672e15a2269_5 e = .missing ↔ gap check_8672e15a2269_5 e :=
  gap_iff check_8672e15a2269_5 e
example : tests check_8672e15a2269_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第七条（节选）　主伐林区的森林采伐实行指标控制，控制指标由省林业行政主管部门制订。
制定编制主体
-/
def check_7a3dcbde77b3_7 : Rule := ⟨"主伐林区的森林采伐实行指标控制，控制指标", "省林业行政主管部门", .prepare, "制订", false, false⟩
theorem rule_7a3dcbde77b3_7 (e : Evidence) :
    review check_7a3dcbde77b3_7 e = .missing ↔ gap check_7a3dcbde77b3_7 e :=
  gap_iff check_7a3dcbde77b3_7 e
example : tests check_7a3dcbde77b3_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第十二条（节选）　难以退耕的和二十五度以下的坡耕地，由乡（镇）人民政府组织群众，
组织实施主体
-/
def check_7a3dcbde77b3_12 : Rule := ⟨"难以退耕的和二十五度以下的坡耕地，", "乡（镇）人民政府", .organize, "组织群众", false, false⟩
theorem rule_7a3dcbde77b3_12 (e : Evidence) :
    review check_7a3dcbde77b3_12 e = .missing ↔ gap check_7a3dcbde77b3_12 e :=
  gap_iff check_7a3dcbde77b3_12 e
example : tests check_7a3dcbde77b3_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第十九条（节选）　长江水源涵养保护工作，由各级人民政府负责组织，
办理管理主体
-/
def check_7a3dcbde77b3_19 : Rule := ⟨"长江水源涵养保护工作，", "各级人民政府", .administer, "负责组织", false, false⟩
theorem rule_7a3dcbde77b3_19 (e : Evidence) :
    review check_7a3dcbde77b3_19 e = .missing ↔ gap check_7a3dcbde77b3_19 e :=
  gap_iff check_7a3dcbde77b3_19 e
example : tests check_7a3dcbde77b3_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第二十七条（节选）　长江防护林体系建设的专项资金，由林业行政主管部门统一管理。
办理管理主体
-/
def check_e5ac3e7d973e_27 : Rule := ⟨"长江防护林体系建设的专项资金，", "林业行政主管部门", .administer, "统一管理", false, false⟩
theorem rule_e5ac3e7d973e_27 (e : Evidence) :
    review check_e5ac3e7d973e_27 e = .missing ↔ gap check_e5ac3e7d973e_27 e :=
  gap_iff check_e5ac3e7d973e_27 e
example : tests check_e5ac3e7d973e_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第三十二条（节选）　租赁、拍卖国有宜林荒山使用权造林的，由荒山所在地的县级以上人民政府依法决定。
决定审批主体
-/
def check_e5ac3e7d973e_32 : Rule := ⟨"租赁、拍卖国有宜林荒山使用权造林的，", "荒山所在地的县级以上人民政府", .decide, "决定", true, false⟩
theorem rule_e5ac3e7d973e_32 (e : Evidence) :
    review check_e5ac3e7d973e_32 e = .missing ↔ gap check_e5ac3e7d973e_32 e :=
  gap_iff check_e5ac3e7d973e_32 e
example : tests check_e5ac3e7d973e_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第十八条（节选）　专用地震监测台网、强震动监测设施的建设资金和运行经费由建设单位承担。
办理管理主体
-/
def check_e6dde9287e30_18 : Rule := ⟨"专用地震监测台网、强震动监测设施的建设资金和运行经费", "建设单位", .administer, "承担", false, false⟩
theorem rule_e6dde9287e30_18 (e : Evidence) :
    review check_e6dde9287e30_18 e = .missing ↔ gap check_e6dde9287e30_18 e :=
  gap_iff check_e6dde9287e30_18 e
example : tests check_e6dde9287e30_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第二十四条（节选）　本省行政区域内的地震长期预报、地震中期预报、地震短期预报和临震预报，由省人民政府发布。
公告发布主体
-/
def check_e6dde9287e30_24 : Rule := ⟨"本省行政区域内的地震长期预报、地震中期预报、地震短期预报和临震预报，", "省人民政府", .publish, "发布", false, false⟩
theorem rule_e6dde9287e30_24 (e : Evidence) :
    review check_e6dde9287e30_24 e = .missing ↔ gap check_e6dde9287e30_24 e :=
  gap_iff check_e6dde9287e30_24 e
example : tests check_e6dde9287e30_24 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第二十八条（节选）　确定省地震重点监视防御区由省防震减灾工作主管部门提出意见，
制定编制主体
-/
def check_e6dde9287e30_28 : Rule := ⟨"确定省地震重点监视防御区", "省防震减灾工作主管部门", .prepare, "提出意见", false, false⟩
theorem rule_e6dde9287e30_28 (e : Evidence) :
    review check_e6dde9287e30_28 e = .missing ↔ gap check_e6dde9287e30_28 e :=
  gap_iff check_e6dde9287e30_28 e
example : tests check_e6dde9287e30_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第二十一条（节选）　专家遴选和管理办法由省人民政府文化主管部门制定。
制定编制主体
-/
def check_250e377c926c_21 : Rule := ⟨"专家遴选和管理办法", "省人民政府文化主管部门", .prepare, "制定", false, false⟩
theorem rule_250e377c926c_21 (e : Evidence) :
    review check_250e377c926c_21 e = .missing ↔ gap check_250e377c926c_21 e :=
  gap_iff check_250e377c926c_21 e
example : tests check_250e377c926c_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第十六条（节选）　国家级风景名胜区规划由省人民政府林业草原主管部门组织编制；
组织实施主体
-/
def check_176ca4b79cef_16 : Rule := ⟨"国家级风景名胜区规划", "省人民政府林业草原主管部门", .organize, "组织编制", false, false⟩
theorem rule_176ca4b79cef_16 (e : Evidence) :
    review check_176ca4b79cef_16 e = .missing ↔ gap check_176ca4b79cef_16 e :=
  gap_iff check_176ca4b79cef_16 e
example : tests check_176ca4b79cef_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第十二条（节选）　饮用水水源保护区的划定和调整，由有关市（州）、县（市、区）人民政府提出方案，
制定编制主体
-/
def check_9a7ad601dfb4_12 : Rule := ⟨"饮用水水源保护区的划定和调整，", "有关市（州）、县（市、区）人民政府", .prepare, "提出方案", false, false⟩
theorem rule_9a7ad601dfb4_12 (e : Evidence) :
    review check_9a7ad601dfb4_12 e = .missing ↔ gap check_9a7ad601dfb4_12 e :=
  gap_iff check_9a7ad601dfb4_12 e
example : tests check_9a7ad601dfb4_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第二十六条（节选）　高速公路车辆通行费收费标准根据道路技术状况、运营服务质量等情况调整，具体办法由省人民政府制定。
制定编制主体
-/
def check_e5669cdbddaf_26 : Rule := ⟨"高速公路车辆通行费收费标准根据道路技术状况、运营服务质量等情况调整，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_e5669cdbddaf_26 (e : Evidence) :
    review check_e5669cdbddaf_26 e = .missing ↔ gap check_e5669cdbddaf_26 e :=
  gap_iff check_e5669cdbddaf_26 e
example : tests check_e5669cdbddaf_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第二十七条（节选）　高速公路实行全省联网收费，统一清分和结算，具体办法由省人民政府交通运输主管部门制定。
制定编制主体
-/
def check_e5669cdbddaf_27 : Rule := ⟨"高速公路实行全省联网收费，统一清分和结算，具体办法", "省人民政府交通运输主管部门", .prepare, "制定", false, false⟩
theorem rule_e5669cdbddaf_27 (e : Evidence) :
    review check_e5669cdbddaf_27 e = .missing ↔ gap check_e5669cdbddaf_27 e :=
  gap_iff check_e5669cdbddaf_27 e
example : tests check_e5669cdbddaf_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第三十三条（节选）　高速公路清障救援由高速公路经营者组织实施，
组织实施主体
-/
def check_e5669cdbddaf_33 : Rule := ⟨"高速公路清障救援", "高速公路经营者组织", .organize, "实施", false, false⟩
theorem rule_e5669cdbddaf_33 (e : Evidence) :
    review check_e5669cdbddaf_33 e = .missing ↔ gap check_e5669cdbddaf_33 e :=
  gap_iff check_e5669cdbddaf_33 e
example : tests check_e5669cdbddaf_33 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第二条（节选）　三江新区范围由省人民政府依法确定。
决定审批主体
-/
def check_0f9fd624a703_2 : Rule := ⟨"三江新区范围", "省人民政府", .decide, "确定", true, false⟩
theorem rule_0f9fd624a703_2 (e : Evidence) :
    review check_0f9fd624a703_2 e = .missing ↔ gap check_0f9fd624a703_2 e :=
  gap_iff check_0f9fd624a703_2 e
example : tests check_0f9fd624a703_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第二条（节选）　东部新区范围由省人民政府依法确定。
决定审批主体
-/
def check_422eb1c415b2_2 : Rule := ⟨"东部新区范围", "省人民政府", .decide, "确定", true, false⟩
theorem rule_422eb1c415b2_2 (e : Evidence) :
    review check_422eb1c415b2_2 e = .missing ↔ gap check_422eb1c415b2_2 e :=
  gap_iff check_422eb1c415b2_2 e
example : tests check_422eb1c415b2_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
