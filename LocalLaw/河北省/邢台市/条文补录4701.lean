import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第十九条（节选）　县级人民政府住房城乡建设部门应当对传统建筑设置保护标志，建立传统建筑档案，根据传统建筑的结构形式、艺术特征、历史特征、建设年代及稀有程度等价值因素，突出保护重点，实行分类保护。
层级履行核对
-/
def check_4c5890a747ac_19 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "住房城乡建设部门"), false, .duty, "对传统建筑设置保护标志，建立传统建筑档案，根据传统建筑的结构形式、艺术特征、历史特征、建设年代及稀有程度等价值因素，突出保护重点，实行分类保护"⟩
theorem rule_4c5890a747ac_19 (e : Evidence) :
    review check_4c5890a747ac_19 e = .differentLevel ↔
    (e check_4c5890a747ac_19).area = .yes ∧ ∃ k, (e check_4c5890a747ac_19).category = some k ∧
      k ∉ check_4c5890a747ac_19.named := other_level_iff check_4c5890a747ac_19 e
example : tests check_4c5890a747ac_19 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第二十二条（节选）　市、县级人民政府住房城乡建设部门应当发现并培育本地传统建筑工匠，建立传统建筑工匠名录，给予经费补助、技能培训等必要的扶持，提升传统建筑工匠技能。
层级履行核对
-/
def check_4c5890a747ac_22 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "住房城乡建设部门"), false, .duty, "发现并培育本地传统建筑工匠，建立传统建筑工匠名录，给予经费补助、技能培训等必要的扶持，提升传统建筑工匠技能"⟩
theorem rule_4c5890a747ac_22 (e : Evidence) :
    review check_4c5890a747ac_22 e = .differentLevel ↔
    (e check_4c5890a747ac_22).area = .yes ∧ ∃ k, (e check_4c5890a747ac_22).category = some k ∧
      k ∉ check_4c5890a747ac_22.named := other_level_iff check_4c5890a747ac_22 e
example : tests check_4c5890a747ac_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第七条（节选）　市、县级人民政府应当建立历史文化名城保护资金多渠道筹集机制，通过简化审批手续，制定优惠政策等方式，稳定市场预期，鼓励和支持各类经营主体持续投入历史文化名城保护工作。
层级履行核对
-/
def check_30d470be526d_7 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立历史文化名城保护资金多渠道筹集机制，通过简化审批手续，制定优惠政策等方式，稳定市场预期，鼓励和支持各类经营主体持续投入历史文化名城保护工作"⟩
theorem rule_30d470be526d_7 (e : Evidence) :
    review check_30d470be526d_7 e = .differentLevel ↔
    (e check_30d470be526d_7).area = .yes ∧ ∃ k, (e check_30d470be526d_7).category = some k ∧
      k ∉ check_30d470be526d_7.named := other_level_iff check_30d470be526d_7 e
example : tests check_30d470be526d_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第十二条（节选）　市、县级人民政府应当全面系统整理历史文化名城保护对象的各类档案资料，建立包含各类保护对象地理信息、地名信息、历史文化信息等内容的历史文化名城保护信息系统，实现数据高效归集、共享，为日常监管和公众查询提供便利。
层级履行核对
-/
def check_30d470be526d_12 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "全面系统整理历史文化名城保护对象的各类档案资料，建立包含各类保护对象地理信息、地名信息、历史文化信息等内容的历史文化名城保护信息系统，实现数据高效归集、共享，为日常监管和公众查询提供便利"⟩
theorem rule_30d470be526d_12 (e : Evidence) :
    review check_30d470be526d_12 e = .differentLevel ↔
    (e check_30d470be526d_12).area = .yes ∧ ∃ k, (e check_30d470be526d_12).category = some k ∧
      k ∉ check_30d470be526d_12.named := other_level_iff check_30d470be526d_12 e
example : tests check_30d470be526d_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第十条（节选）　市、县级人民政府应当制定并公布可回收目录，合理布局再生资源回收网络，制定低价值可回收垃圾回收利用优惠政策，鼓励企业参与低价值可回收垃圾的回收利用。
层级履行核对
-/
def check_46c7c08395e7_10 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定并公布可回收目录，合理布局再生资源回收网络，制定低价值可回收垃圾回收利用优惠政策，鼓励企业参与低价值可回收垃圾的回收利用"⟩
theorem rule_46c7c08395e7_10 (e : Evidence) :
    review check_46c7c08395e7_10 e = .differentLevel ↔
    (e check_46c7c08395e7_10).area = .yes ∧ ∃ k, (e check_46c7c08395e7_10).category = some k ∧
      k ∉ check_46c7c08395e7_10.named := other_level_iff check_46c7c08395e7_10 e
example : tests check_46c7c08395e7_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第二十七条（节选）　市、县级人民政府环境保护行政主管部门应当对生活垃圾集中转运、处置设施的污染物排放情况进行监管，及时督促整改不符合规定的行为。
层级履行核对
-/
def check_46c7c08395e7_27 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "环境保护行政主管部门"), false, .duty, "对生活垃圾集中转运、处置设施的污染物排放情况进行监管，及时督促整改不符合规定的行为"⟩
theorem rule_46c7c08395e7_27 (e : Evidence) :
    review check_46c7c08395e7_27 e = .differentLevel ↔
    (e check_46c7c08395e7_27).area = .yes ∧ ∃ k, (e check_46c7c08395e7_27).category = some k ∧
      k ∉ check_46c7c08395e7_27.named := other_level_iff check_46c7c08395e7_27 e
example : tests check_46c7c08395e7_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第五条（节选）　市、县级人民政府应当安排供热政策性补贴资金，用于延长采暖供热期限和供热单位成本与价格倒挂亏损。
层级履行核对
-/
def check_80c65d310abd_5 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "安排供热政策性补贴资金，用于延长采暖供热期限和供热单位成本与价格倒挂亏损"⟩
theorem rule_80c65d310abd_5 (e : Evidence) :
    review check_80c65d310abd_5 e = .differentLevel ↔
    (e check_80c65d310abd_5).area = .yes ∧ ∃ k, (e check_80c65d310abd_5).category = some k ∧
      k ∉ check_80c65d310abd_5.named := other_level_iff check_80c65d310abd_5 e
example : tests check_80c65d310abd_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第十九条（节选）　市、县级人民政府应当推广地下综合管廊建设。
层级履行核对
-/
def check_b29cbe1416e3_19 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "推广地下综合管廊建设"⟩
theorem rule_b29cbe1416e3_19 (e : Evidence) :
    review check_b29cbe1416e3_19 e = .differentLevel ↔
    (e check_b29cbe1416e3_19).area = .yes ∧ ∃ k, (e check_b29cbe1416e3_19).category = some k ∧
      k ∉ check_b29cbe1416e3_19.named := other_level_iff check_b29cbe1416e3_19 e
example : tests check_b29cbe1416e3_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第二十八条（节选）　市、县级人民政府应当建立与城市空间承载能力、公众出行需求相适应的互联网租赁自行车投放机制，合理设定投放总量，科学施划配套的停车点位。
层级履行核对
-/
def check_b29cbe1416e3_28 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立与城市空间承载能力、公众出行需求相适应的互联网租赁自行车投放机制，合理设定投放总量，科学施划配套的停车点位"⟩
theorem rule_b29cbe1416e3_28 (e : Evidence) :
    review check_b29cbe1416e3_28 e = .differentLevel ↔
    (e check_b29cbe1416e3_28).area = .yes ∧ ∃ k, (e check_b29cbe1416e3_28).category = some k ∧
      k ∉ check_b29cbe1416e3_28.named := other_level_iff check_b29cbe1416e3_28 e
example : tests check_b29cbe1416e3_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第三十四条（节选）　市、县级人民政府应当积极推行以法治为基础，政府推动、全民参与、因地制宜的城市生活垃圾分类制度，加强城市生活垃圾分类投放、收集、转运、处理设施设备的建设和有效衔接，逐步实现城市生活垃圾减量化、资源化和无害化处理。
层级履行核对
-/
def check_b29cbe1416e3_34 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "积极推行以法治为基础，政府推动、全民参与、因地制宜的城市生活垃圾分类制度，加强城市生活垃圾分类投放、收集、转运、处理设施设备的建设和有效衔接，逐步实现城市生活垃圾减量化、资源化和无害化处理"⟩
theorem rule_b29cbe1416e3_34 (e : Evidence) :
    review check_b29cbe1416e3_34 e = .differentLevel ↔
    (e check_b29cbe1416e3_34).area = .yes ∧ ∃ k, (e check_b29cbe1416e3_34).category = some k ∧
      k ∉ check_b29cbe1416e3_34.named := other_level_iff check_b29cbe1416e3_34 e
example : tests check_b29cbe1416e3_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第十二条（节选）　市、县级人民政府应当多渠道筹集建设资金，按照城镇供水规划和实际需要，建设和改造城镇公共供水设施，提高城镇供水能力。
层级履行核对
-/
def check_70730fdfe497_12 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "多渠道筹集建设资金，按照城镇供水规划和实际需要，建设和改造城镇公共供水设施，提高城镇供水能力"⟩
theorem rule_70730fdfe497_12 (e : Evidence) :
    review check_70730fdfe497_12 e = .differentLevel ↔
    (e check_70730fdfe497_12).area = .yes ∧ ∃ k, (e check_70730fdfe497_12).category = some k ∧
      k ∉ check_70730fdfe497_12.named := other_level_iff check_70730fdfe497_12 e
example : tests check_70730fdfe497_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第四条（节选）　市、县级人民政府应当将工业企业大气污染防治工作作为大气污染防治工作的重点，根据本行政区域大气环境质量状况，调整产业结构，优化产业布局，改善大气环境质量。
层级履行核对
-/
def check_f05aa59b9a07_4 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将工业企业大气污染防治工作作为大气污染防治工作的重点，根据本行政区域大气环境质量状况，调整产业结构，优化产业布局，改善大气环境质量"⟩
theorem rule_f05aa59b9a07_4 (e : Evidence) :
    review check_f05aa59b9a07_4 e = .differentLevel ↔
    (e check_f05aa59b9a07_4).area = .yes ∧ ∃ k, (e check_f05aa59b9a07_4).category = some k ∧
      k ∉ check_f05aa59b9a07_4.named := other_level_iff check_f05aa59b9a07_4 e
example : tests check_f05aa59b9a07_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第二十四条（节选）　市、县级人民政府应当建立健全不文明行为执法协作和信息共享机制，组织有关部门开展重点监管、联合执法，重点治理社会反响强烈、群众反映集中的不文明行为。
层级履行核对
-/
def check_21bfd8a7fbb4_24 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立健全不文明行为执法协作和信息共享机制，组织有关部门开展重点监管、联合执法，重点治理社会反响强烈、群众反映集中的不文明行为"⟩
theorem rule_21bfd8a7fbb4_24 (e : Evidence) :
    review check_21bfd8a7fbb4_24 e = .differentLevel ↔
    (e check_21bfd8a7fbb4_24).area = .yes ∧ ∃ k, (e check_21bfd8a7fbb4_24).category = some k ∧
      k ∉ check_21bfd8a7fbb4_24.named := other_level_iff check_21bfd8a7fbb4_24 e
example : tests check_21bfd8a7fbb4_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第二十六条（节选）　市、县级人民政府应当利用社会信用信息共享平台，按照有关法律、行政法规、地方性法规的规定，将适用信用加分的文明行为和符合严重失信名单认定标准的不文明行为记入个人信用记录，分别适用诚信激励和失信惩戒措施。
层级履行核对
-/
def check_21bfd8a7fbb4_26 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "利用社会信用信息共享平台，按照有关法律、行政法规、地方性法规的规定，将适用信用加分的文明行为和符合严重失信名单认定标准的不文明行为记入个人信用记录，分别适用诚信激励和失信惩戒措施"⟩
theorem rule_21bfd8a7fbb4_26 (e : Evidence) :
    review check_21bfd8a7fbb4_26 e = .differentLevel ↔
    (e check_21bfd8a7fbb4_26).area = .yes ∧ ∃ k, (e check_21bfd8a7fbb4_26).category = some k ∧
      k ∉ check_21bfd8a7fbb4_26.named := other_level_iff check_21bfd8a7fbb4_26 e
example : tests check_21bfd8a7fbb4_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第十九条（节选）　市、县级人民政府应当会同司法机关和法律、法规授权具有管理公共事务职能的组织等，依照法律、法规和国家、省的有关政策规定，健全和完善信用奖惩制度，构建政府、社会共同参与的跨部门、跨领域、跨地区的守信联合激励和失信联合惩戒机制。
层级履行核对
-/
def check_14e16e130e0d_19 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "会同司法机关和法律、法规授权具有管理公共事务职能的组织等，依照法律、法规和国家、省的有关政策规定，健全和完善信用奖惩制度，构建政府、社会共同参与的跨部门、跨领域、跨地区的守信联合激励和失信联合惩戒机制"⟩
theorem rule_14e16e130e0d_19 (e : Evidence) :
    review check_14e16e130e0d_19 e = .differentLevel ↔
    (e check_14e16e130e0d_19).area = .yes ∧ ∃ k, (e check_14e16e130e0d_19).category = some k ∧
      k ∉ check_14e16e130e0d_19.named := other_level_iff check_14e16e130e0d_19 e
example : tests check_14e16e130e0d_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第十九条（节选）　市人民政府应当向列入邢窑文化资源保护名录的技艺代表人颁发证书，在同等条件下，将其作为认定或者推荐各级非物质文化遗产项目代表性传承人的优先人选。
层级履行核对
-/
def check_fe77a4f81f68_19 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "向列入邢窑文化资源保护名录的技艺代表人颁发证书，在同等条件下，将其作为认定或者推荐各级非物质文化遗产项目代表性传承人的优先人选"⟩
theorem rule_fe77a4f81f68_19 (e : Evidence) :
    review check_fe77a4f81f68_19 e = .differentLevel ↔
    (e check_fe77a4f81f68_19).area = .yes ∧ ∃ k, (e check_fe77a4f81f68_19).category = some k ∧
      k ∉ check_fe77a4f81f68_19.named := other_level_iff check_fe77a4f81f68_19 e
example : tests check_fe77a4f81f68_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
