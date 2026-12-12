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

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第四十五条（节选）　县级以上人民政府应当制定优惠政策，鼓励社会资金参与可再生能源建筑应用、既有建筑节能改造及绿色建筑等项目。
县级以上职责
-/
def check_0149c14be79d_45 : Rule := ⟨.countyUp, "县级以上人民政府", "制定优惠政策，鼓励社会资金参与可再生能源建筑应用、既有建筑节能改造及绿色建筑等项目", false⟩
theorem rule_0149c14be79d_45 (xs : List Entry) :
    review check_0149c14be79d_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0149c14be79d_45 x :=
  witness _ _
example : tests check_0149c14be79d_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第四十条（节选）　县级以上人民政府有关部门应当定期对民营经济组织的诉求事项进行分析研判，为促进民营经济发展提供决策参考。
县级以上职责
-/
def check_8717252db81a_40 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "定期对民营经济组织的诉求事项进行分析研判，为促进民营经济发展提供决策参考", false⟩
theorem rule_8717252db81a_40 (xs : List Entry) :
    review check_8717252db81a_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8717252db81a_40 x :=
  witness _ _
example : tests check_8717252db81a_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第七条（节选）　任何组织或者个人不得破坏气候资源监测环境、擅自移动或者损毁气候资源监测站点设施和标识。
普遍禁止
-/
def check_d084b077a4f8_7 : Rule := ⟨.publicActors, "任何组织或者个人", "破坏气候资源监测环境、擅自移动或者损毁气候资源监测站点设施和标识", true⟩
theorem rule_d084b077a4f8_7 (xs : List Entry) :
    review check_d084b077a4f8_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d084b077a4f8_7 x :=
  witness _ _
example : tests check_d084b077a4f8_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第十一条（节选）　任何单位或者个人不得违反国家规定发表或者向他人提供涉及国家安全和秘密的气候资源监测场所信息和气候资源监测资料。
普遍禁止
-/
def check_d084b077a4f8_11 : Rule := ⟨.publicActors, "任何单位或者个人", "违反国家规定发表或者向他人提供涉及国家安全和秘密的气候资源监测场所信息和气候资源监测资料", true⟩
theorem rule_d084b077a4f8_11 (xs : List Entry) :
    review check_d084b077a4f8_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d084b077a4f8_11 x :=
  witness _ _
example : tests check_d084b077a4f8_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第六条（节选）　各级人民政府及其有关部门应当采取多种形式，向全社会宣传普及气象灾害防御知识，增强社会公众防御气象灾害意识，提高避险、避灾、自救、互救等应急能力。
各级职责
-/
def check_4b4f544c5e69_6 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "采取多种形式，向全社会宣传普及气象灾害防御知识，增强社会公众防御气象灾害意识，提高避险、避灾、自救、互救等应急能力", false⟩
theorem rule_4b4f544c5e69_6 (xs : List Entry) :
    review check_4b4f544c5e69_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b4f544c5e69_6 x :=
  witness _ _
example : tests check_4b4f544c5e69_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当采取措施，做好本辖区内水土保持工作。
乡镇和街道职责
-/
def check_3fbbf88a4ed3_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "采取措施，做好本辖区内水土保持工作", false⟩
theorem rule_3fbbf88a4ed3_4 (xs : List Entry) :
    review check_3fbbf88a4ed3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fbbf88a4ed3_4 x :=
  witness _ _
example : tests check_3fbbf88a4ed3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第九条（节选）　各级人民政府及有关部门应当加强水污染防治的宣传教育，增强公众水环境保护意识，引导公众参与水环境保护工作。
各级职责
-/
def check_065fd24002b8_9 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "加强水污染防治的宣传教育，增强公众水环境保护意识，引导公众参与水环境保护工作", false⟩
theorem rule_065fd24002b8_9 (xs : List Entry) :
    review check_065fd24002b8_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_065fd24002b8_9 x :=
  witness _ _
example : tests check_065fd24002b8_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第二十三条（节选）　县级以上人民政府及有关部门应当依法对水污染公益诉讼提起人提供查阅、复制相关资料等便利。
县级以上职责
-/
def check_065fd24002b8_23 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "依法对水污染公益诉讼提起人提供查阅、复制相关资料等便利", false⟩
theorem rule_065fd24002b8_23 (xs : List Entry) :
    review check_065fd24002b8_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_065fd24002b8_23 x :=
  witness _ _
example : tests check_065fd24002b8_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第三十条（节选）　县级以上人民政府应当公告饮用水水源保护区的范围，加强饮用水水源地隔离防护设施建设，在饮用水水源保护区的边界设立明确的地理界标、护栏围网和明显的警示标志、宣传标语。
县级以上职责
-/
def check_065fd24002b8_30 : Rule := ⟨.countyUp, "县级以上人民政府", "公告饮用水水源保护区的范围，加强饮用水水源地隔离防护设施建设，在饮用水水源保护区的边界设立明确的地理界标、护栏围网和明显的警示标志、宣传标语", false⟩
theorem rule_065fd24002b8_30 (xs : List Entry) :
    review check_065fd24002b8_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_065fd24002b8_30 x :=
  witness _ _
example : tests check_065fd24002b8_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第三十二条（节选）　县级以上人民政府及生态环境、国土资源、水行政等有关主管部门应当根据地下水水文地质结构、环境状况、水资源禀赋及其使用功能等因素，建立地下水污染防治区划体系，划定地下水污染治理区、防控区和一般保护区。
县级以上职责
-/
def check_065fd24002b8_32 : Rule := ⟨.countyUp, "县级以上人民政府及生态环境、国土资源、水行政等有关主管部门", "根据地下水水文地质结构、环境状况、水资源禀赋及其使用功能等因素，建立地下水污染防治区划体系，划定地下水污染治理区、防控区和一般保护区", false⟩
theorem rule_065fd24002b8_32 (xs : List Entry) :
    review check_065fd24002b8_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_065fd24002b8_32 x :=
  witness _ _
example : tests check_065fd24002b8_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第三十六条（节选）　县级以上人民政府及生态环境、国土资源、水行政等有关主管部门应当在固体废物堆存、垃圾填埋、矿山开采、石油化工生产、农业面源污染严重等地下水污染突出的区域组织开展地下水污染修复工作。
县级以上职责
-/
def check_065fd24002b8_36 : Rule := ⟨.countyUp, "县级以上人民政府及生态环境、国土资源、水行政等有关主管部门", "在固体废物堆存、垃圾填埋、矿山开采、石油化工生产、农业面源污染严重等地下水污染突出的区域组织开展地下水污染修复工作", false⟩
theorem rule_065fd24002b8_36 (xs : List Entry) :
    review check_065fd24002b8_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_065fd24002b8_36 x :=
  witness _ _
example : tests check_065fd24002b8_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第四十六条（节选）　县级以上人民政府应当将污泥处置规划纳入本级人民政府排水和再生水规划，通过政府投资或者其他方式筹集资金，统筹安排建设污泥处理处置设施。
县级以上职责
-/
def check_065fd24002b8_46 : Rule := ⟨.countyUp, "县级以上人民政府", "将污泥处置规划纳入本级人民政府排水和再生水规划，通过政府投资或者其他方式筹集资金，统筹安排建设污泥处理处置设施", false⟩
theorem rule_065fd24002b8_46 (xs : List Entry) :
    review check_065fd24002b8_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_065fd24002b8_46 x :=
  witness _ _
example : tests check_065fd24002b8_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第六十八条（节选）　县级以上人民政府生态环境主管部门应当会同有关部门针对饮用水水源等重要水体，构建风险预警体系，建立可能导致突发水污染事件的风险信息收集、分析和水环境演变态势研判机制，制定风险控制对策。
县级以上职责
-/
def check_065fd24002b8_68 : Rule := ⟨.countyUp, "县级以上人民政府生态环境主管部门", "会同有关部门针对饮用水水源等重要水体，构建风险预警体系，建立可能导致突发水污染事件的风险信息收集、分析和水环境演变态势研判机制，制定风险控制对策", false⟩
theorem rule_065fd24002b8_68 (xs : List Entry) :
    review check_065fd24002b8_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_065fd24002b8_68 x :=
  witness _ _
example : tests check_065fd24002b8_68 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第四十五条（节选）　县级以上人民政府体育部门应当会同有关部门对经营者从事经营性漂流项目加强指导和安全监督管理。
县级以上职责
-/
def check_0b4121f8d584_45 : Rule := ⟨.countyUp, "县级以上人民政府体育部门", "会同有关部门对经营者从事经营性漂流项目加强指导和安全监督管理", false⟩
theorem rule_0b4121f8d584_45 (xs : List Entry) :
    review check_0b4121f8d584_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b4121f8d584_45 x :=
  witness _ _
example : tests check_0b4121f8d584_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第十条（节选）　县级以上人民政府应当对非法排污、设障、捕捞、养殖、采砂、采矿、围垦、侵占水域岸线等活动进行清理整治。
县级以上职责
-/
def check_e26f067e61cc_10 : Rule := ⟨.countyUp, "县级以上人民政府", "对非法排污、设障、捕捞、养殖、采砂、采矿、围垦、侵占水域岸线等活动进行清理整治", false⟩
theorem rule_e26f067e61cc_10 (xs : List Entry) :
    review check_e26f067e61cc_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e26f067e61cc_10 x :=
  witness _ _
example : tests check_e26f067e61cc_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当加强日常巡查，制止违法行为，协助做好河道清淤疏浚及堤防、护岸维修养护等工作。
乡镇和街道职责
-/
def check_e26f067e61cc_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强日常巡查，制止违法行为，协助做好河道清淤疏浚及堤防、护岸维修养护等工作", false⟩
theorem rule_e26f067e61cc_20 (xs : List Entry) :
    review check_e26f067e61cc_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e26f067e61cc_20 x :=
  witness _ _
example : tests check_e26f067e61cc_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协同做好法律援助工作。
乡镇和街道职责
-/
def check_be512f61fbd4_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协同做好法律援助工作", false⟩
theorem rule_be512f61fbd4_4 (xs : List Entry) :
    review check_be512f61fbd4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be512f61fbd4_4 x :=
  witness _ _
example : tests check_be512f61fbd4_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第八条（节选）　县级以上人民政府应当将基础测绘纳入国民经济和社会发展年度计划，所需经费列入同级财政预算。
县级以上职责
-/
def check_67148e06e594_8 : Rule := ⟨.countyUp, "县级以上人民政府", "将基础测绘纳入国民经济和社会发展年度计划，所需经费列入同级财政预算", false⟩
theorem rule_67148e06e594_8 (xs : List Entry) :
    review check_67148e06e594_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67148e06e594_8 x :=
  witness _ _
example : tests check_67148e06e594_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第十七条（节选）　任何单位或者个人不得伪造、变造、转借、转让测绘资质证书。
普遍禁止
-/
def check_67148e06e594_17 : Rule := ⟨.publicActors, "任何单位或者个人", "伪造、变造、转借、转让测绘资质证书", true⟩
theorem rule_67148e06e594_17 (xs : List Entry) :
    review check_67148e06e594_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67148e06e594_17 x :=
  witness _ _
example : tests check_67148e06e594_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第三条（节选）　县级以上人民政府应当建立健全消防工作协调机制，分析研判消防安全形势，协调指导消防工作开展，督促解决消防工作重大问题。
县级以上职责
-/
def check_662daf1c56b6_3 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全消防工作协调机制，分析研判消防安全形势，协调指导消防工作开展，督促解决消防工作重大问题", false⟩
theorem rule_662daf1c56b6_3 (xs : List Entry) :
    review check_662daf1c56b6_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_662daf1c56b6_3 x :=
  witness _ _
example : tests check_662daf1c56b6_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当在各自的职责范围内依法做好消防工作。
县级以上职责
-/
def check_662daf1c56b6_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "在各自的职责范围内依法做好消防工作", false⟩
theorem rule_662daf1c56b6_4 (xs : List Entry) :
    review check_662daf1c56b6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_662daf1c56b6_4 x :=
  witness _ _
example : tests check_662daf1c56b6_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第十一条（节选）　各级人民政府应当制定主要负责人、分管消防工作的负责人和其他负责人消防安全重点工作任务清单。
各级职责
-/
def check_662daf1c56b6_11 : Rule := ⟨.localLevels, "各级人民政府", "制定主要负责人、分管消防工作的负责人和其他负责人消防安全重点工作任务清单", false⟩
theorem rule_662daf1c56b6_11 (xs : List Entry) :
    review check_662daf1c56b6_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_662daf1c56b6_11 x :=
  witness _ _
example : tests check_662daf1c56b6_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当履行法律、法规规定的消防工作职责，明确机构或者人员负责消防工作。
乡镇和街道职责
-/
def check_662daf1c56b6_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "履行法律、法规规定的消防工作职责，明确机构或者人员负责消防工作", false⟩
theorem rule_662daf1c56b6_13 (xs : List Entry) :
    review check_662daf1c56b6_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_662daf1c56b6_13 x :=
  witness _ _
example : tests check_662daf1c56b6_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第四条（节选）　县级以上人民政府应当加强对湿地保护工作的领导，将湿地保护纳入国民经济和社会发展规划，所需经费纳入同级财政预算，并逐步建立湿地生态补偿机制。
县级以上职责
-/
def check_e9596a42e5c3_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对湿地保护工作的领导，将湿地保护纳入国民经济和社会发展规划，所需经费纳入同级财政预算，并逐步建立湿地生态补偿机制", false⟩
theorem rule_e9596a42e5c3_4 (xs : List Entry) :
    review check_e9596a42e5c3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9596a42e5c3_4 x :=
  witness _ _
example : tests check_e9596a42e5c3_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第十三条（节选）　任何单位和个人不得擅自移动或者破坏湿地保护标志和设施。
普遍禁止
-/
def check_e9596a42e5c3_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏湿地保护标志和设施", true⟩
theorem rule_e9596a42e5c3_13 (xs : List Entry) :
    review check_e9596a42e5c3_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9596a42e5c3_13 x :=
  witness _ _
example : tests check_e9596a42e5c3_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第二十四条（节选）　各级人民政府以及有关部门应当利用文化设施、传媒手段和文学艺术等形式，普及生态文明知识和行为规范。
各级职责
-/
def check_7dcdcdea39ef_24 : Rule := ⟨.localLevels, "各级人民政府以及有关部门", "利用文化设施、传媒手段和文学艺术等形式，普及生态文明知识和行为规范", false⟩
theorem rule_7dcdcdea39ef_24 (xs : List Entry) :
    review check_7dcdcdea39ef_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7dcdcdea39ef_24 x :=
  witness _ _
example : tests check_7dcdcdea39ef_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门应当制定水资源开发利用总量、用水效率控制和水功能区限制纳污基准。
县级以上职责
-/
def check_7dcdcdea39ef_28 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "制定水资源开发利用总量、用水效率控制和水功能区限制纳污基准", false⟩
theorem rule_7dcdcdea39ef_28 (xs : List Entry) :
    review check_7dcdcdea39ef_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7dcdcdea39ef_28 x :=
  witness _ _
example : tests check_7dcdcdea39ef_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第四十一条（节选）　县级以上人民政府应当每年向上一级人民政府报告节能减排目标任务和资源产出率指标完成情况和节能减排措施落实情况。
县级以上职责
-/
def check_7dcdcdea39ef_41 : Rule := ⟨.countyUp, "县级以上人民政府", "每年向上一级人民政府报告节能减排目标任务和资源产出率指标完成情况和节能减排措施落实情况", false⟩
theorem rule_7dcdcdea39ef_41 (xs : List Entry) :
    review check_7dcdcdea39ef_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7dcdcdea39ef_41 x :=
  witness _ _
example : tests check_7dcdcdea39ef_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第四十七条（节选）　县级以上人民政府商务部门应当引导企业之间建立绿色供应链。
县级以上职责
-/
def check_7dcdcdea39ef_47 : Rule := ⟨.countyUp, "县级以上人民政府商务部门", "引导企业之间建立绿色供应链", false⟩
theorem rule_7dcdcdea39ef_47 (xs : List Entry) :
    review check_7dcdcdea39ef_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7dcdcdea39ef_47 x :=
  witness _ _
example : tests check_7dcdcdea39ef_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第九条（节选）　县级以上人民政府应当每年向本级人民政府负有生态环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人下达生态环境保护目标任务，并对目标完成情况进行考核评价，考核结果向社会公开。
县级以上职责
-/
def check_99ecb89ee271_9 : Rule := ⟨.countyUp, "县级以上人民政府", "每年向本级人民政府负有生态环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人下达生态环境保护目标任务，并对目标完成情况进行考核评价，考核结果向社会公开", false⟩
theorem rule_99ecb89ee271_9 (xs : List Entry) :
    review check_99ecb89ee271_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_99ecb89ee271_9 x :=
  witness _ _
example : tests check_99ecb89ee271_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当建立健全生态环境治理机制，配合相关部门做好生态环境保护工作。
乡镇和街道职责
-/
def check_99ecb89ee271_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全生态环境治理机制，配合相关部门做好生态环境保护工作", false⟩
theorem rule_99ecb89ee271_12 (xs : List Entry) :
    review check_99ecb89ee271_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_99ecb89ee271_12 x :=
  witness _ _
example : tests check_99ecb89ee271_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第六十一条（节选）　县级以上人民政府及有关部门应当为环境公益诉讼提起人提供查阅、复制相关资料等便利条件。
县级以上职责
-/
def check_99ecb89ee271_61 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "为环境公益诉讼提起人提供查阅、复制相关资料等便利条件", false⟩
theorem rule_99ecb89ee271_61 (xs : List Entry) :
    review check_99ecb89ee271_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_99ecb89ee271_61 x :=
  witness _ _
example : tests check_99ecb89ee271_61 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第二十二条（节选）　县级以上人民政府卫生行政部门和其他有关行政部门应当加强对农村简易供水和分散式供水的卫生监督、指导和服务。
县级以上职责
-/
def check_801b24a25628_22 : Rule := ⟨.countyUp, "县级以上人民政府卫生行政部门和其他有关行政部门", "加强对农村简易供水和分散式供水的卫生监督、指导和服务", false⟩
theorem rule_801b24a25628_22 (xs : List Entry) :
    review check_801b24a25628_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_801b24a25628_22 x :=
  witness _ _
example : tests check_801b24a25628_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当加强畜禽定点屠宰的宣传教育，按照职责做好辖区内畜禽屠宰活动的监督管理工作。
乡镇和街道职责
-/
def check_a05095de9da9_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强畜禽定点屠宰的宣传教育，按照职责做好辖区内畜禽屠宰活动的监督管理工作", false⟩
theorem rule_a05095de9da9_5 (xs : List Entry) :
    review check_a05095de9da9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a05095de9da9_5 x :=
  witness _ _
example : tests check_a05095de9da9_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第十六条（节选）　县级以上人民政府管道保护主管部门应当建立用地后续补偿机制。
县级以上职责
-/
def check_6e85c9b5517a_16 : Rule := ⟨.countyUp, "县级以上人民政府管道保护主管部门", "建立用地后续补偿机制", false⟩
theorem rule_6e85c9b5517a_16 (xs : List Entry) :
    review check_6e85c9b5517a_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e85c9b5517a_16 x :=
  witness _ _
example : tests check_6e85c9b5517a_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第二十七条（节选）　县级以上人民政府自然资源主管部门应当保障矿业权人依法通过出让、租赁、作价出资等方式使用土地。
县级以上职责
-/
def check_7d8b127ab40a_27 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "保障矿业权人依法通过出让、租赁、作价出资等方式使用土地", false⟩
theorem rule_7d8b127ab40a_27 (xs : List Entry) :
    review check_7d8b127ab40a_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d8b127ab40a_27 x :=
  witness _ _
example : tests check_7d8b127ab40a_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第三十九条（节选）　县级以上人民政府自然资源主管部门应当会同财政等有关部门对矿区生态修复费用的提取、使用情况进行监督检查。
县级以上职责
-/
def check_7d8b127ab40a_39 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "会同财政等有关部门对矿区生态修复费用的提取、使用情况进行监督检查", false⟩
theorem rule_7d8b127ab40a_39 (xs : List Entry) :
    review check_7d8b127ab40a_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d8b127ab40a_39 x :=
  witness _ _
example : tests check_7d8b127ab40a_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第九条（节选）　任何单位和个人不得非法收集、使用、加工、保存、传输、买卖、提供或者公开社会信用信息。
普遍禁止
-/
def check_12718b360098_9 : Rule := ⟨.publicActors, "任何单位和个人", "非法收集、使用、加工、保存、传输、买卖、提供或者公开社会信用信息", true⟩
theorem rule_12718b360098_9 (xs : List Entry) :
    review check_12718b360098_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12718b360098_9 x :=
  witness _ _
example : tests check_12718b360098_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第五条（节选）　县级以上人民政府应当建立社会科学普及工作联席会议制度，统筹协调本行政区域内的社会科学普及工作，研究解决社会科学普及工作中的重要问题。
县级以上职责
-/
def check_fe6b11dfd193_5 : Rule := ⟨.countyUp, "县级以上人民政府", "建立社会科学普及工作联席会议制度，统筹协调本行政区域内的社会科学普及工作，研究解决社会科学普及工作中的重要问题", false⟩
theorem rule_fe6b11dfd193_5 (xs : List Entry) :
    review check_fe6b11dfd193_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe6b11dfd193_5 x :=
  witness _ _
example : tests check_fe6b11dfd193_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第六条（节选）　县级以上人民政府教育、人力资源社会保障主管部门应当将普及社会科学知识作为素质教育和继续教育的重要内容，组织、指导教育机构和职业培训机构开展社会科学普及活动。
县级以上职责
-/
def check_fe6b11dfd193_6 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源社会保障主管部门", "将普及社会科学知识作为素质教育和继续教育的重要内容，组织、指导教育机构和职业培训机构开展社会科学普及活动", false⟩
theorem rule_fe6b11dfd193_6 (xs : List Entry) :
    review check_fe6b11dfd193_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe6b11dfd193_6 x :=
  witness _ _
example : tests check_fe6b11dfd193_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第四十五条（节选）　任何组织和个人不得虚报、冒领、贪污、挪用、截留财政性科学技术资金。
普遍禁止
-/
def check_48c96caf5639_45 : Rule := ⟨.publicActors, "任何组织和个人", "虚报、冒领、贪污、挪用、截留财政性科学技术资金", true⟩
theorem rule_48c96caf5639_45 (xs : List Entry) :
    review check_48c96caf5639_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48c96caf5639_45 x :=
  witness _ _
example : tests check_48c96caf5639_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第三条（节选）　县级以上人民政府应当将粮食安全保障工作纳入对本级人民政府有关部门和下一级人民政府的目标绩效考核。
县级以上职责
-/
def check_4955515a8833_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将粮食安全保障工作纳入对本级人民政府有关部门和下一级人民政府的目标绩效考核", false⟩
theorem rule_4955515a8833_3 (xs : List Entry) :
    review check_4955515a8833_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4955515a8833_3 x :=
  witness _ _
example : tests check_4955515a8833_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第十四条（节选）　县级以上人民政府粮食行政管理部门应当会同财政部门、农业发展银行，按照有关规定及时制定并下达政府储备粮的收购、储存、轮换、动用计划，农业发展银行按照国家有关规定提供信贷资金。
县级以上职责
-/
def check_4955515a8833_14 : Rule := ⟨.countyUp, "县级以上人民政府粮食行政管理部门", "会同财政部门、农业发展银行，按照有关规定及时制定并下达政府储备粮的收购、储存、轮换、动用计划，农业发展银行按照国家有关规定提供信贷资金", false⟩
theorem rule_4955515a8833_14 (xs : List Entry) :
    review check_4955515a8833_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4955515a8833_14 x :=
  witness _ _
example : tests check_4955515a8833_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第十五条（节选）　县级以上人民政府应当按照核定规模，组织落实本级政府储备粮。
县级以上职责
-/
def check_4955515a8833_15 : Rule := ⟨.countyUp, "县级以上人民政府", "按照核定规模，组织落实本级政府储备粮", false⟩
theorem rule_4955515a8833_15 (xs : List Entry) :
    review check_4955515a8833_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4955515a8833_15 x :=
  witness _ _
example : tests check_4955515a8833_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第二十一条（节选）　县级以上人民政府粮食、农业等有关部门应当采取措施，鼓励和引导粮油仓储企业和农户推广运用先进储粮技术，改善粮油仓储企业和农户储粮条件。
县级以上职责
-/
def check_4955515a8833_21 : Rule := ⟨.countyUp, "县级以上人民政府粮食、农业等有关部门", "采取措施，鼓励和引导粮油仓储企业和农户推广运用先进储粮技术，改善粮油仓储企业和农户储粮条件", false⟩
theorem rule_4955515a8833_21 (xs : List Entry) :
    review check_4955515a8833_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4955515a8833_21 x :=
  witness _ _
example : tests check_4955515a8833_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处应当全面了解本辖区内登记在册精神障碍患者及其家庭的基本情况，解决精神障碍患者社区康复和生活中的困难，促进社区康复服务与精神卫生医疗机构康复服务、社区卫生服务的有效衔接。
乡镇和街道职责
-/
def check_5022c4c628c6_27 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "全面了解本辖区内登记在册精神障碍患者及其家庭的基本情况，解决精神障碍患者社区康复和生活中的困难，促进社区康复服务与精神卫生医疗机构康复服务、社区卫生服务的有效衔接", false⟩
theorem rule_5022c4c628c6_27 (xs : List Entry) :
    review check_5022c4c628c6_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5022c4c628c6_27 x :=
  witness _ _
example : tests check_5022c4c628c6_27 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第三十二条（节选）　县级以上人民政府卫生健康主管部门应当按照国家有关规定，做好严重精神障碍发病报告管理工作。
县级以上职责
-/
def check_5022c4c628c6_32 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "按照国家有关规定，做好严重精神障碍发病报告管理工作", false⟩
theorem rule_5022c4c628c6_32 (xs : List Entry) :
    review check_5022c4c628c6_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5022c4c628c6_32 x :=
  witness _ _
example : tests check_5022c4c628c6_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第十条（节选）　各级人民政府、政府统计机构应当加强统计法律法规宣传教育工作，普及统计知识，增强全社会支持、配合统计工作的意识。
各级职责
-/
def check_5cb2b48239ab_10 : Rule := ⟨.localLevels, "各级人民政府、政府统计机构", "加强统计法律法规宣传教育工作，普及统计知识，增强全社会支持、配合统计工作的意识", false⟩
theorem rule_5cb2b48239ab_10 (xs : List Entry) :
    review check_5cb2b48239ab_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5cb2b48239ab_10 x :=
  witness _ _
example : tests check_5cb2b48239ab_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第三十八条（节选）　县级以上人民政府统计机构应当健全统计弄虚作假等统计违法行为举报制度，向社会公开举报电话、通信地址、电子邮箱等，为公众监督统计工作提供便利。
县级以上职责
-/
def check_5cb2b48239ab_38 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "健全统计弄虚作假等统计违法行为举报制度，向社会公开举报电话、通信地址、电子邮箱等，为公众监督统计工作提供便利", false⟩
theorem rule_5cb2b48239ab_38 (xs : List Entry) :
    review check_5cb2b48239ab_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5cb2b48239ab_38 x :=
  witness _ _
example : tests check_5cb2b48239ab_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第三十一条（节选）　县级以上人民政府应当对执行老年人优惠乘车规定的城市公共汽车客运经营者予以补偿。
县级以上职责
-/
def check_cf0eaed83d48_31 : Rule := ⟨.countyUp, "县级以上人民政府", "对执行老年人优惠乘车规定的城市公共汽车客运经营者予以补偿", false⟩
theorem rule_cf0eaed83d48_31 (xs : List Entry) :
    review check_cf0eaed83d48_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf0eaed83d48_31 x :=
  witness _ _
example : tests check_cf0eaed83d48_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第三十六条（节选）　乡镇人民政府和街道办事处应当培育和扶持基层老年人协会、老年人体育协会等老年人组织，促进老年人参与社会发展。
乡镇和街道职责
-/
def check_cf0eaed83d48_36 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "培育和扶持基层老年人协会、老年人体育协会等老年人组织，促进老年人参与社会发展", false⟩
theorem rule_cf0eaed83d48_36 (xs : List Entry) :
    review check_cf0eaed83d48_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf0eaed83d48_36 x :=
  witness _ _
example : tests check_cf0eaed83d48_36 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第四条（节选）　县级以上人民政府应当将发展职业教育纳入国民经济和社会发展规划，与促进就业创业和推动发展方式转变、产业结构调整、技术优化升级等整体部署、统筹实施。
县级以上职责
-/
def check_9955a6bf07c3_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将发展职业教育纳入国民经济和社会发展规划，与促进就业创业和推动发展方式转变、产业结构调整、技术优化升级等整体部署、统筹实施", false⟩
theorem rule_9955a6bf07c3_4 (xs : List Entry) :
    review check_9955a6bf07c3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9955a6bf07c3_4 x :=
  witness _ _
example : tests check_9955a6bf07c3_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第十八条（节选）　县级以上人民政府人力资源社会保障行政部门和有关部门应当建立失业登记、职业培训、职业介绍、职业指导为一体的服务机制。
县级以上职责
-/
def check_9955a6bf07c3_18 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障行政部门和有关部门", "建立失业登记、职业培训、职业介绍、职业指导为一体的服务机制", false⟩
theorem rule_9955a6bf07c3_18 (xs : List Entry) :
    review check_9955a6bf07c3_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9955a6bf07c3_18 x :=
  witness _ _
example : tests check_9955a6bf07c3_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第二十四条（节选）　县级以上人民政府应当建立健全职业教育教师培养培训体系，将职业教育教师的培养培训工作纳入教师队伍建设规划。
县级以上职责
-/
def check_9955a6bf07c3_24 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全职业教育教师培养培训体系，将职业教育教师的培养培训工作纳入教师队伍建设规划", false⟩
theorem rule_9955a6bf07c3_24 (xs : List Entry) :
    review check_9955a6bf07c3_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9955a6bf07c3_24 x :=
  witness _ _
example : tests check_9955a6bf07c3_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第三十二条（节选）　各级人民政府应当创造公平就业环境。
各级职责
-/
def check_9955a6bf07c3_32 : Rule := ⟨.localLevels, "各级人民政府", "创造公平就业环境", false⟩
theorem rule_9955a6bf07c3_32 (xs : List Entry) :
    review check_9955a6bf07c3_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9955a6bf07c3_32 x :=
  witness _ _
example : tests check_9955a6bf07c3_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第四十一条（节选）　县级以上人民政府应当健全完善职业教育经费绩效管理制度、审计监督公告制度、预决算公开制度。
县级以上职责
-/
def check_9955a6bf07c3_41 : Rule := ⟨.countyUp, "县级以上人民政府", "健全完善职业教育经费绩效管理制度、审计监督公告制度、预决算公开制度", false⟩
theorem rule_9955a6bf07c3_41 (xs : List Entry) :
    review check_9955a6bf07c3_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9955a6bf07c3_41 x :=
  witness _ _
example : tests check_9955a6bf07c3_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第五条（节选）　县级以上人民政府应当将自然灾害防治工作纳入国民经济和社会发展规划，将自然灾害防治工作所需经费列入本级财政预算，定期研究解决自然灾害防治工作中的重大问题。
县级以上职责
-/
def check_46c6e8b741f1_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将自然灾害防治工作纳入国民经济和社会发展规划，将自然灾害防治工作所需经费列入本级财政预算，定期研究解决自然灾害防治工作中的重大问题", false⟩
theorem rule_46c6e8b741f1_5 (xs : List Entry) :
    review check_46c6e8b741f1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_46c6e8b741f1_5 x :=
  witness _ _
example : tests check_46c6e8b741f1_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门应当在自然灾害应急预案中确定应急响应级别。
县级以上职责
-/
def check_46c6e8b741f1_45 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "在自然灾害应急预案中确定应急响应级别", false⟩
theorem rule_46c6e8b741f1_45 (xs : List Entry) :
    review check_46c6e8b741f1_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_46c6e8b741f1_45 x :=
  witness _ _
example : tests check_46c6e8b741f1_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第六条（节选）　县级以上人民政府水行政主管部门应当建立举报制度，向社会公布举报方式，接到举报后及时调查处理，并向举报人反馈处理结果。
县级以上职责
-/
def check_ee156d4894e9_6 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "建立举报制度，向社会公布举报方式，接到举报后及时调查处理，并向举报人反馈处理结果", false⟩
theorem rule_ee156d4894e9_6 (xs : List Entry) :
    review check_ee156d4894e9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee156d4894e9_6 x :=
  witness _ _
example : tests check_ee156d4894e9_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第十条（节选）　县级以上人民政府水行政主管部门应当依据本行政区域年度用水总量和强度控制指标，制定年度用水计划并组织实施。
县级以上职责
-/
def check_ee156d4894e9_10 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "依据本行政区域年度用水总量和强度控制指标，制定年度用水计划并组织实施", false⟩
theorem rule_ee156d4894e9_10 (xs : List Entry) :
    review check_ee156d4894e9_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee156d4894e9_10 x :=
  witness _ _
example : tests check_ee156d4894e9_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第二十六条（节选）　县级以上人民政府应当培育和发展节约用水服务机构，通过项目资助、购买服务等方式，支持节约用水服务机构开展节约用水活动。
县级以上职责
-/
def check_ee156d4894e9_26 : Rule := ⟨.countyUp, "县级以上人民政府", "培育和发展节约用水服务机构，通过项目资助、购买服务等方式，支持节约用水服务机构开展节约用水活动", false⟩
theorem rule_ee156d4894e9_26 (xs : List Entry) :
    review check_ee156d4894e9_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee156d4894e9_26 x :=
  witness _ _
example : tests check_ee156d4894e9_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第三十条（节选）　县级以上人民政府价格主管部门应当动态调整和评估居民生活用水阶梯价格，并采取召开听证会、论证会等方式，充分听取居民和有关方面的意见。
县级以上职责
-/
def check_ee156d4894e9_30 : Rule := ⟨.countyUp, "县级以上人民政府价格主管部门", "动态调整和评估居民生活用水阶梯价格，并采取召开听证会、论证会等方式，充分听取居民和有关方面的意见", false⟩
theorem rule_ee156d4894e9_30 (xs : List Entry) :
    review check_ee156d4894e9_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee156d4894e9_30 x :=
  witness _ _
example : tests check_ee156d4894e9_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第八条（节选）　县级以上人民政府应当每年向上一级人民政府报告节能目标任务完成情况和节能措施落实情况。
县级以上职责
-/
def check_ff441e9bcb99_8 : Rule := ⟨.countyUp, "县级以上人民政府", "每年向上一级人民政府报告节能目标任务完成情况和节能措施落实情况", false⟩
theorem rule_ff441e9bcb99_8 (xs : List Entry) :
    review check_ff441e9bcb99_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff441e9bcb99_8 x :=
  witness _ _
example : tests check_ff441e9bcb99_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第十三条（节选）　县级以上人民政府统计部门应当向同级节能主管部门和有关部门提供能源统计资料。
县级以上职责
-/
def check_ff441e9bcb99_13 : Rule := ⟨.countyUp, "县级以上人民政府统计部门", "向同级节能主管部门和有关部门提供能源统计资料", false⟩
theorem rule_ff441e9bcb99_13 (xs : List Entry) :
    review check_ff441e9bcb99_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff441e9bcb99_13 x :=
  witness _ _
example : tests check_ff441e9bcb99_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当加强本行政区域内茶树种植、茶叶加工等活动的指导、服务、监督，落实茶叶质量安全属地管理的责任。
乡镇和街道职责
-/
def check_4d625032bfb3_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强本行政区域内茶树种植、茶叶加工等活动的指导、服务、监督，落实茶叶质量安全属地管理的责任", false⟩
theorem rule_4d625032bfb3_5 (xs : List Entry) :
    review check_4d625032bfb3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d625032bfb3_5 x :=
  witness _ _
example : tests check_4d625032bfb3_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第三十四条（节选）　县级以上人民政府交通运输、市场监督管理行政主管部门应当支持在主要交通干线、公共场所推广公用品牌，开设品牌茶叶专卖店，开展品牌茶叶宣传推介活动等。
县级以上职责
-/
def check_4d625032bfb3_34 : Rule := ⟨.countyUp, "县级以上人民政府交通运输、市场监督管理行政主管部门", "支持在主要交通干线、公共场所推广公用品牌，开设品牌茶叶专卖店，开展品牌茶叶宣传推介活动等", false⟩
theorem rule_4d625032bfb3_34 (xs : List Entry) :
    review check_4d625032bfb3_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d625032bfb3_34 x :=
  witness _ _
example : tests check_4d625032bfb3_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第四十七条（节选）　县级以上人民政府及其农业农村、商务等有关行政主管部门应当建立茶叶信息发布制度，通过大数据平台，为茶叶生产加工者和经营者提供信息。
县级以上职责
-/
def check_4d625032bfb3_47 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、商务等有关行政主管部门", "建立茶叶信息发布制度，通过大数据平台，为茶叶生产加工者和经营者提供信息", false⟩
theorem rule_4d625032bfb3_47 (xs : List Entry) :
    review check_4d625032bfb3_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d625032bfb3_47 x :=
  witness _ _
example : tests check_4d625032bfb3_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第九条（节选）　各级人民政府应当对提供邮政普遍服务的邮政设施建设给予支持，重点扶持农村边远地区和少数民族聚居地区邮政设施建设。
各级职责
-/
def check_9f258ebe6e1e_9 : Rule := ⟨.localLevels, "各级人民政府", "对提供邮政普遍服务的邮政设施建设给予支持，重点扶持农村边远地区和少数民族聚居地区邮政设施建设", false⟩
theorem rule_9f258ebe6e1e_9 (xs : List Entry) :
    review check_9f258ebe6e1e_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f258ebe6e1e_9 x :=
  witness _ _
example : tests check_9f258ebe6e1e_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第十九条（节选）　任何组织和个人不得以野生动物收容救护为名私自占有、买卖野生动物及其制品。
普遍禁止
-/
def check_e5c89c2fbe26_19 : Rule := ⟨.publicActors, "任何组织和个人", "以野生动物收容救护为名私自占有、买卖野生动物及其制品", true⟩
theorem rule_e5c89c2fbe26_19 (xs : List Entry) :
    review check_e5c89c2fbe26_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5c89c2fbe26_19 x :=
  witness _ _
example : tests check_e5c89c2fbe26_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第三十三条（节选）　县级以上人民政府野生动物保护主管部门应当会同有关部门按照国家有关规定加强对野外放生活动的规范、引导和宣传。
县级以上职责
-/
def check_e5c89c2fbe26_33 : Rule := ⟨.countyUp, "县级以上人民政府野生动物保护主管部门", "会同有关部门按照国家有关规定加强对野外放生活动的规范、引导和宣传", false⟩
theorem rule_e5c89c2fbe26_33 (xs : List Entry) :
    review check_e5c89c2fbe26_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5c89c2fbe26_33 x :=
  witness _ _
example : tests check_e5c89c2fbe26_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第三十一条（节选）　县级以上人民政府文化和旅游主管部门应当指导文化旅游企业开发红色文创旅游产品，推出经典旅游线路，开展品牌塑造和营销推介，开发长征文化体验游和研学旅行。
县级以上职责
-/
def check_19b0f537fac5_31 : Rule := ⟨.countyUp, "县级以上人民政府文化和旅游主管部门", "指导文化旅游企业开发红色文创旅游产品，推出经典旅游线路，开展品牌塑造和营销推介，开发长征文化体验游和研学旅行", false⟩
theorem rule_19b0f537fac5_31 (xs : List Entry) :
    review check_19b0f537fac5_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19b0f537fac5_31 x :=
  witness _ _
example : tests check_19b0f537fac5_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第七条（节选）　县级以上人民政府防震减灾工作主管部门或者机构应当指导、协助、督促有关单位做好防震减灾知识宣传教育和地震应急避险、救援演练等工作。
县级以上职责
-/
def check_b1002372d816_7 : Rule := ⟨.countyUp, "县级以上人民政府防震减灾工作主管部门或者机构", "指导、协助、督促有关单位做好防震减灾知识宣传教育和地震应急避险、救援演练等工作", false⟩
theorem rule_b1002372d816_7 (xs : List Entry) :
    review check_b1002372d816_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1002372d816_7 x :=
  witness _ _
example : tests check_b1002372d816_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第九条（节选）　县级以上人民政府防震减灾工作主管部门或者机构应当加强地震监测工作和地震预测研究，建立多学科地震监测系统，推广先进的科学研究成果，逐步提高地震监测和预测水平。
县级以上职责
-/
def check_b1002372d816_9 : Rule := ⟨.countyUp, "县级以上人民政府防震减灾工作主管部门或者机构", "加强地震监测工作和地震预测研究，建立多学科地震监测系统，推广先进的科学研究成果，逐步提高地震监测和预测水平", false⟩
theorem rule_b1002372d816_9 (xs : List Entry) :
    review check_b1002372d816_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1002372d816_9 x :=
  witness _ _
example : tests check_b1002372d816_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第十条（节选）　县级以上人民政府应当支持地震监测台网的建设，并提供必要的建设用地、通信、交通、水、电等条件，保障台网正常运行。
县级以上职责
-/
def check_b1002372d816_10 : Rule := ⟨.countyUp, "县级以上人民政府", "支持地震监测台网的建设，并提供必要的建设用地、通信、交通、水、电等条件，保障台网正常运行", false⟩
theorem rule_b1002372d816_10 (xs : List Entry) :
    review check_b1002372d816_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1002372d816_10 x :=
  witness _ _
example : tests check_b1002372d816_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第十四条（节选）　县级以上人民政府防震减灾工作主管部门或者机构应当将地震监测信息及时报送上一级防震减灾工作主管部门或者机构。
县级以上职责
-/
def check_b1002372d816_14 : Rule := ⟨.countyUp, "县级以上人民政府防震减灾工作主管部门或者机构", "将地震监测信息及时报送上一级防震减灾工作主管部门或者机构", false⟩
theorem rule_b1002372d816_14 (xs : List Entry) :
    review check_b1002372d816_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1002372d816_14 x :=
  witness _ _
example : tests check_b1002372d816_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第八条（节选）　任何单位和个人不得侵占、挪用非物质文化遗产保护资金。
普遍禁止
-/
def check_7fb59c48724e_8 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、挪用非物质文化遗产保护资金", true⟩
theorem rule_7fb59c48724e_8 (xs : List Entry) :
    review check_7fb59c48724e_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7fb59c48724e_8 x :=
  witness _ _
example : tests check_7fb59c48724e_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第十三条（节选）　县级以上人民政府应当按照规定将政府债务纳入本级预算，建立债务风险评估和预警机制、应急处置机制和责任追究制度。
县级以上职责
-/
def check_143ab9313683_13 : Rule := ⟨.countyUp, "县级以上人民政府", "按照规定将政府债务纳入本级预算，建立债务风险评估和预警机制、应急处置机制和责任追究制度", false⟩
theorem rule_143ab9313683_13 (xs : List Entry) :
    review check_143ab9313683_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_143ab9313683_13 x :=
  witness _ _
example : tests check_143ab9313683_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第二十六条（节选）　县级以上人民政府财政、税务、金融、统计、国资、人社等部门应当定期向本级人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构报送预算执行情况、国库资金运行情况等相关资料，共同建立预算执行的分析制度。
县级以上职责
-/
def check_143ab9313683_26 : Rule := ⟨.countyUp, "县级以上人民政府财政、税务、金融、统计、国资、人社等部门", "定期向本级人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构报送预算执行情况、国库资金运行情况等相关资料，共同建立预算执行的分析制度", false⟩
theorem rule_143ab9313683_26 (xs : List Entry) :
    review check_143ab9313683_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_143ab9313683_26 x :=
  witness _ _
example : tests check_143ab9313683_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第四十四条（节选）　乡镇人民政府、街道办事处应当及时将备案情况通报所在地市场监督管理部门和城市管理部门。
乡镇和街道职责
-/
def check_fe71c29d6ed8_44 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "及时将备案情况通报所在地市场监督管理部门和城市管理部门", false⟩
theorem rule_fe71c29d6ed8_44 (xs : List Entry) :
    review check_fe71c29d6ed8_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe71c29d6ed8_44 x :=
  witness _ _
example : tests check_fe71c29d6ed8_44 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第四条（节选）　县级以上人民政府有关职能部门应当按照各自职责依法做好食盐管理相关工作。
县级以上职责
-/
def check_573fc46674df_4 : Rule := ⟨.countyUp, "县级以上人民政府有关职能部门", "按照各自职责依法做好食盐管理相关工作", false⟩
theorem rule_573fc46674df_4 (xs : List Entry) :
    review check_573fc46674df_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_573fc46674df_4 x :=
  witness _ _
example : tests check_573fc46674df_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第二十条（节选）　县级以上人民政府盐业主管部门应当会同有关部门制定食盐供应应急预案，发生突发事件时协调、保障食盐供应。
县级以上职责
-/
def check_573fc46674df_20 : Rule := ⟨.countyUp, "县级以上人民政府盐业主管部门", "会同有关部门制定食盐供应应急预案，发生突发事件时协调、保障食盐供应", false⟩
theorem rule_573fc46674df_20 (xs : List Entry) :
    review check_573fc46674df_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_573fc46674df_20 x :=
  witness _ _
example : tests check_573fc46674df_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第二十二条（节选）　任何单位和个人不得擅自改变工程用途，调整用水蓄水性质。
普遍禁止
-/
def check_707974229dac_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变工程用途，调整用水蓄水性质", true⟩
theorem rule_707974229dac_22 (xs : List Entry) :
    review check_707974229dac_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_707974229dac_22 x :=
  witness _ _
example : tests check_707974229dac_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
