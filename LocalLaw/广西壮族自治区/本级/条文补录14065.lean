import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第十五条（节选）　受理申请的司法行政部门应当自受理之日起五个工作日内进行审查，并将审查意见和全部申请材料报送自治区人民政府司法行政部门。
义务中的两项关联记录
-/
def check_31a6894971ec_15 : Rule :=
  ⟨"受理申请的司法行政部门应当自受理之日起五个工作日内进行审查，并将审查意见和全部申请材料报送自治区人民政府司法行政部门。", .duty, "自受理之日起五个工作日内进行审查", "将审查意见和全部申请材料报送自治区人民政府司法行政部门"⟩
theorem rule_31a6894971ec_15 (e : Evidence)
    (hs : e.scope check_31a6894971ec_15.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_31a6894971ec_15 e = .both ↔
      e.recorded check_31a6894971ec_15.first = .yes ∧ e.recorded check_31a6894971ec_15.second = .yes :=
  complete_iff check_31a6894971ec_15 e hs hm
example : tests check_31a6894971ec_15 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第三十六条（节选）　公共服务机构和公共场所应当创造条件为残疾人提供语音和文字提示、手语、盲文等信息交流服务，并对工作人员进行无障碍服务技能培训。
义务中的两项关联记录
-/
def check_aabcd80cb4c1_36 : Rule :=
  ⟨"公共服务机构和公共场所应当创造条件为残疾人提供语音和文字提示、手语、盲文等信息交流服务，并对工作人员进行无障碍服务技能培训。", .duty, "创造条件为残疾人提供语音和文字提示、手语、盲文等信息交流服务", "对工作人员进行无障碍服务技能培训"⟩
theorem rule_aabcd80cb4c1_36 (e : Evidence)
    (hs : e.scope check_aabcd80cb4c1_36.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_aabcd80cb4c1_36 e = .both ↔
      e.recorded check_aabcd80cb4c1_36.first = .yes ∧ e.recorded check_aabcd80cb4c1_36.second = .yes :=
  complete_iff check_aabcd80cb4c1_36 e hs hm
example : tests check_aabcd80cb4c1_36 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第十七条（节选）　河道主管机关对通航河道进行整治，应当兼顾航运需要，并事先征求交通行政主管部门的意见。
义务中的两项关联记录
-/
def check_43bbf5a33ccd_17 : Rule :=
  ⟨"河道主管机关对通航河道进行整治，应当兼顾航运需要，并事先征求交通行政主管部门的意见。", .duty, "兼顾航运需要", "事先征求交通行政主管部门的意见"⟩
theorem rule_43bbf5a33ccd_17 (e : Evidence)
    (hs : e.scope check_43bbf5a33ccd_17.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_43bbf5a33ccd_17 e = .both ↔
      e.recorded check_43bbf5a33ccd_17.first = .yes ∧ e.recorded check_43bbf5a33ccd_17.second = .yes :=
  complete_iff check_43bbf5a33ccd_17 e hs hm
example : tests check_43bbf5a33ccd_17 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第四条（节选）　沿海县级以上人民政府环境保护行政主管部门作为环境保护工作统一监督管理的部门，应当对本级人民政府管辖海域的海洋环境保护工作实施指导、协调和监督，并负责防治本行政区域内陆源污染物和海岸工程建设项目对海洋环境污染损害的环境保护工作。
义务中的两项关联记录
-/
def check_14f0bb271a82_4 : Rule :=
  ⟨"沿海县级以上人民政府环境保护行政主管部门作为环境保护工作统一监督管理的部门，应当对本级人民政府管辖海域的海洋环境保护工作实施指导、协调和监督，并负责防治本行政区域内陆源污染物和海岸工程建设项目对海洋环境污染损害的环境保护工作。", .duty, "对本级人民政府管辖海域的海洋环境保护工作实施指导、协调和监督", "负责防治本行政区域内陆源污染物和海岸工程建设项目对海洋环境污染损害的环境保护工作"⟩
theorem rule_14f0bb271a82_4 (e : Evidence)
    (hs : e.scope check_14f0bb271a82_4.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_14f0bb271a82_4 e = .both ↔
      e.recorded check_14f0bb271a82_4.first = .yes ∧ e.recorded check_14f0bb271a82_4.second = .yes :=
  complete_iff check_14f0bb271a82_4 e hs hm
example : tests check_14f0bb271a82_4 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第二十六条（节选）　从事港口经营，应当依法取得港口经营许可，并依法办理工商登记。
义务中的两项关联记录
-/
def check_e68db408a5d3_26 : Rule :=
  ⟨"从事港口经营，应当依法取得港口经营许可，并依法办理工商登记。", .duty, "依法取得港口经营许可", "依法办理工商登记"⟩
theorem rule_e68db408a5d3_26 (e : Evidence)
    (hs : e.scope check_e68db408a5d3_26.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_e68db408a5d3_26 e = .both ↔
      e.recorded check_e68db408a5d3_26.first = .yes ∧ e.recorded check_e68db408a5d3_26.second = .yes :=
  complete_iff check_e68db408a5d3_26 e hs hm
example : tests check_e68db408a5d3_26 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第六十二条（节选）　自治区人民政府发展改革部门应当会同有关部门建立信用修复机制，制定信用修复具体办法，明确修复方式和程序，并向社会公布。
义务中的两项关联记录
-/
def check_c7b050c547da_62 : Rule :=
  ⟨"自治区人民政府发展改革部门应当会同有关部门建立信用修复机制，制定信用修复具体办法，明确修复方式和程序，并向社会公布。", .duty, "会同有关部门建立信用修复机制，制定信用修复具体办法，明确修复方式和程序", "向社会公布"⟩
theorem rule_c7b050c547da_62 (e : Evidence)
    (hs : e.scope check_c7b050c547da_62.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_c7b050c547da_62 e = .both ↔
      e.recorded check_c7b050c547da_62.first = .yes ∧ e.recorded check_c7b050c547da_62.second = .yes :=
  complete_iff check_c7b050c547da_62 e hs hm
example : tests check_c7b050c547da_62 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第十二条（节选）　各设区的市、县（市、区）根据科学技术队伍发展情况和业务开展需要，可以建立科协，并依法取得社会团体法人资格。
选项中的两项关联记录
-/
def check_bcadcf823a91_12 : Rule :=
  ⟨"各设区的市、县（市、区）根据科学技术队伍发展情况和业务开展需要，可以建立科协，并依法取得社会团体法人资格。", .option, "建立科协", "依法取得社会团体法人资格"⟩
theorem rule_bcadcf823a91_12 (e : Evidence)
    (hs : e.scope check_bcadcf823a91_12.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_bcadcf823a91_12 e = .optionTaken ↔
      e.recorded check_bcadcf823a91_12.first = .yes ∧ e.recorded check_bcadcf823a91_12.second = .yes :=
  complete_iff check_bcadcf823a91_12 e hs hm
example : tests check_bcadcf823a91_12 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第十二条（节选）　红树林资源保护规划应当根据保护对象和范围、资源状况和生态功能等合理编制，明确红树林资源保护目标任务、保障措施以及保护、修复、利用方式等内容，科学划定保护和利用区域，符合国土空间总体规划、生态环境保护规划要求，并与海洋、交通、能源、水利、农业、文化和旅游等专项规划相协同。
义务中的两项关联记录
-/
def check_22f85990662f_12 : Rule :=
  ⟨"红树林资源保护规划应当根据保护对象和范围、资源状况和生态功能等合理编制，明确红树林资源保护目标任务、保障措施以及保护、修复、利用方式等内容，科学划定保护和利用区域，符合国土空间总体规划、生态环境保护规划要求，并与海洋、交通、能源、水利、农业、文化和旅游等专项规划相协同。", .duty, "根据保护对象和范围、资源状况和生态功能等合理编制，明确红树林资源保护目标任务、保障措施以及保护、修复、利用方式等内容，科学划定保护和利用区域，符合国土空间总体规划、生态环境保护规划要求", "与海洋、交通、能源、水利、农业、文化和旅游等专项规划相协同"⟩
theorem rule_22f85990662f_12 (e : Evidence)
    (hs : e.scope check_22f85990662f_12.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_22f85990662f_12 e = .both ↔
      e.recorded check_22f85990662f_12.first = .yes ∧ e.recorded check_22f85990662f_12.second = .yes :=
  complete_iff check_22f85990662f_12 e hs hm
example : tests check_22f85990662f_12 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第二十一条（节选）　在通航河流上建设永久性拦河闸坝的单位应当同时修建与航道发展规划技术等级相适应的通航建筑物，妥善解决施工期间船舶的安全通航，并承担建设和维护费用。
义务中的两项关联记录
-/
def check_d04208e346a6_21 : Rule :=
  ⟨"在通航河流上建设永久性拦河闸坝的单位应当同时修建与航道发展规划技术等级相适应的通航建筑物，妥善解决施工期间船舶的安全通航，并承担建设和维护费用。", .duty, "同时修建与航道发展规划技术等级相适应的通航建筑物，妥善解决施工期间船舶的安全通航", "承担建设和维护费用"⟩
theorem rule_d04208e346a6_21 (e : Evidence)
    (hs : e.scope check_d04208e346a6_21.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_d04208e346a6_21 e = .both ↔
      e.recorded check_d04208e346a6_21.first = .yes ∧ e.recorded check_d04208e346a6_21.second = .yes :=
  complete_iff check_d04208e346a6_21 e hs hm
example : tests check_d04208e346a6_21 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第十九条（节选）　监督对象应当自处理决定文书送达之日起履行处理决定事项，并在履行期限届满后十五个工作日内将履行结果书面报告财政部门。
义务中的两项关联记录
-/
def check_39c6fad0c7ba_19 : Rule :=
  ⟨"监督对象应当自处理决定文书送达之日起履行处理决定事项，并在履行期限届满后十五个工作日内将履行结果书面报告财政部门。", .duty, "自处理决定文书送达之日起履行处理决定事项", "在履行期限届满后十五个工作日内将履行结果书面报告财政部门"⟩
theorem rule_39c6fad0c7ba_19 (e : Evidence)
    (hs : e.scope check_39c6fad0c7ba_19.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_39c6fad0c7ba_19 e = .both ↔
      e.recorded check_39c6fad0c7ba_19.first = .yes ∧ e.recorded check_39c6fad0c7ba_19.second = .yes :=
  complete_iff check_39c6fad0c7ba_19 e hs hm
example : tests check_39c6fad0c7ba_19 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第十五条（节选）　县级以上人民政府财政部门编制预算草案初步方案，应当听取本级人民代表大会财政经济委员会、常务委员会预算工作委员会的意见和建议，并根据所提的意见和建议完善预算草案初步方案。
义务中的两项关联记录
-/
def check_716111822760_15 : Rule :=
  ⟨"县级以上人民政府财政部门编制预算草案初步方案，应当听取本级人民代表大会财政经济委员会、常务委员会预算工作委员会的意见和建议，并根据所提的意见和建议完善预算草案初步方案。", .duty, "听取本级人民代表大会财政经济委员会、常务委员会预算工作委员会的意见和建议", "根据所提的意见和建议完善预算草案初步方案"⟩
theorem rule_716111822760_15 (e : Evidence)
    (hs : e.scope check_716111822760_15.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_716111822760_15 e = .both ↔
      e.recorded check_716111822760_15.first = .yes ∧ e.recorded check_716111822760_15.second = .yes :=
  complete_iff check_716111822760_15 e hs hm
example : tests check_716111822760_15 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第四十九条（节选）　县级以上人民政府审计机关研究提出下一年度审计监督重点内容和重点项目计划，应当征求本级人民代表大会财政经济委员会、常务委员会预算工作委员会的意见建议，并将年度审计监督重点内容和重点项目计划正式文本抄送本级人民代表大会财政经济委员会、常务委员会预算工作委员会。
义务中的两项关联记录
-/
def check_716111822760_49 : Rule :=
  ⟨"县级以上人民政府审计机关研究提出下一年度审计监督重点内容和重点项目计划，应当征求本级人民代表大会财政经济委员会、常务委员会预算工作委员会的意见建议，并将年度审计监督重点内容和重点项目计划正式文本抄送本级人民代表大会财政经济委员会、常务委员会预算工作委员会。", .duty, "征求本级人民代表大会财政经济委员会、常务委员会预算工作委员会的意见建议", "将年度审计监督重点内容和重点项目计划正式文本抄送本级人民代表大会财政经济委员会、常务委员会预算工作委员会"⟩
theorem rule_716111822760_49 (e : Evidence)
    (hs : e.scope check_716111822760_49.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_716111822760_49 e = .both ↔
      e.recorded check_716111822760_49.first = .yes ∧ e.recorded check_716111822760_49.second = .yes :=
  complete_iff check_716111822760_49 e hs hm
example : tests check_716111822760_49 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第二十六条（节选）　食品摊贩从事经营活动，应当在醒目位置张挂食品摊贩备案卡，并遵守市容环境管理的相关规定。
义务中的两项关联记录
-/
def check_a5651f64cedf_26 : Rule :=
  ⟨"食品摊贩从事经营活动，应当在醒目位置张挂食品摊贩备案卡，并遵守市容环境管理的相关规定。", .duty, "在醒目位置张挂食品摊贩备案卡", "遵守市容环境管理的相关规定"⟩
theorem rule_a5651f64cedf_26 (e : Evidence)
    (hs : e.scope check_a5651f64cedf_26.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_a5651f64cedf_26 e = .both ↔
      e.recorded check_a5651f64cedf_26.first = .yes ∧ e.recorded check_a5651f64cedf_26.second = .yes :=
  complete_iff check_a5651f64cedf_26 e hs hm
example : tests check_a5651f64cedf_26 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
