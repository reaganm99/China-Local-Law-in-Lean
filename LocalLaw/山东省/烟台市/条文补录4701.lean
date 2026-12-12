import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第十七条（节选）　市、区（市）人民政府应当建立健全跨部门、跨领域、跨区（市）的守信联合激励机制,加强对守信行为的褒扬和激励。
层级履行核对
-/
def check_8fb5e13079f6_17 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "建立健全跨部门、跨领域、跨区（市）的守信联合激励机制,加强对守信行为的褒扬和激励"⟩
theorem rule_8fb5e13079f6_17 (e : Evidence) :
    review check_8fb5e13079f6_17 e = .differentLevel ↔
    (e check_8fb5e13079f6_17).area = .yes ∧ ∃ k, (e check_8fb5e13079f6_17).category = some k ∧
      k ∉ check_8fb5e13079f6_17.named := other_level_iff check_8fb5e13079f6_17 e
example : tests check_8fb5e13079f6_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第十一条（节选）　市、县（市、区）人民政府应当建立以市级公共图书馆为中心馆，县级公共图书馆为总馆，乡镇、街道综合文化站和城市书房为分馆，村、社区综合性文化服务中心为服务点的总分馆体系，完善数字化、网络化服务体系和配送体系，实现通借通还，促进公共图书馆服务向基层延伸。
层级履行核对
-/
def check_0c6c2b6f14c4_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立以市级公共图书馆为中心馆，县级公共图书馆为总馆，乡镇、街道综合文化站和城市书房为分馆，村、社区综合性文化服务中心为服务点的总分馆体系，完善数字化、网络化服务体系和配送体系，实现通借通还，促进公共图书馆服务向基层延伸"⟩
theorem rule_0c6c2b6f14c4_11 (e : Evidence) :
    review check_0c6c2b6f14c4_11 e = .differentLevel ↔
    (e check_0c6c2b6f14c4_11).area = .yes ∧ ∃ k, (e check_0c6c2b6f14c4_11).category = some k ∧
      k ∉ check_0c6c2b6f14c4_11.named := other_level_iff check_0c6c2b6f14c4_11 e
example : tests check_0c6c2b6f14c4_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第十九条（节选）　市、区（市）人民政府应当推进市民社区食堂、助老食堂或者老年助餐点建设，统筹发展老年人助餐服务体系。
层级履行核对
-/
def check_bd1639866ec0_19 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "推进市民社区食堂、助老食堂或者老年助餐点建设，统筹发展老年人助餐服务体系"⟩
theorem rule_bd1639866ec0_19 (e : Evidence) :
    review check_bd1639866ec0_19 e = .differentLevel ↔
    (e check_bd1639866ec0_19).area = .yes ∧ ∃ k, (e check_bd1639866ec0_19).category = some k ∧
      k ∉ check_bd1639866ec0_19.named := other_level_iff check_bd1639866ec0_19 e
example : tests check_bd1639866ec0_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第七条（节选）　市、区（市）人民政府及其有关部门应当加强数字经济领域相关法律法规、政策和知识的宣传普及，推动建成全民终身数字学习体系，提高全民数字素养与技能，营造促进数字经济发展的良好氛围。
层级履行核对
-/
def check_2e22afbcfe0a_7 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "加强数字经济领域相关法律法规、政策和知识的宣传普及，推动建成全民终身数字学习体系，提高全民数字素养与技能，营造促进数字经济发展的良好氛围"⟩
theorem rule_2e22afbcfe0a_7 (e : Evidence) :
    review check_2e22afbcfe0a_7 e = .differentLevel ↔
    (e check_2e22afbcfe0a_7).area = .yes ∧ ∃ k, (e check_2e22afbcfe0a_7).category = some k ∧
      k ∉ check_2e22afbcfe0a_7.named := other_level_iff check_2e22afbcfe0a_7 e
example : tests check_2e22afbcfe0a_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第二十五条（节选）　市、区（市）人民政府及其有关部门应当对数据资源实施全生命周期管理，挖掘数据资源要素潜力，提升数据要素质量，培育数据要素市场，促进数据资源开发利用，充分发挥数据的关键资源和创新引擎作用。
层级履行核对
-/
def check_2e22afbcfe0a_25 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "对数据资源实施全生命周期管理，挖掘数据资源要素潜力，提升数据要素质量，培育数据要素市场，促进数据资源开发利用，充分发挥数据的关键资源和创新引擎作用"⟩
theorem rule_2e22afbcfe0a_25 (e : Evidence) :
    review check_2e22afbcfe0a_25 e = .differentLevel ↔
    (e check_2e22afbcfe0a_25).area = .yes ∧ ∃ k, (e check_2e22afbcfe0a_25).category = some k ∧
      k ∉ check_2e22afbcfe0a_25.named := other_level_iff check_2e22afbcfe0a_25 e
example : tests check_2e22afbcfe0a_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第三十二条（节选）　市、区（市）人民政府及其有关部门应当运用数字技术汇聚整合数据资源，拓展城市运行动态监测、统计分析、趋势研判、效果评估、风险防控等应用场景，实现城市运行治理智能化、科学化、精细化。
层级履行核对
-/
def check_2e22afbcfe0a_32 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "运用数字技术汇聚整合数据资源，拓展城市运行动态监测、统计分析、趋势研判、效果评估、风险防控等应用场景，实现城市运行治理智能化、科学化、精细化"⟩
theorem rule_2e22afbcfe0a_32 (e : Evidence) :
    review check_2e22afbcfe0a_32 e = .differentLevel ↔
    (e check_2e22afbcfe0a_32).area = .yes ∧ ∃ k, (e check_2e22afbcfe0a_32).category = some k ∧
      k ∉ check_2e22afbcfe0a_32.named := other_level_iff check_2e22afbcfe0a_32 e
example : tests check_2e22afbcfe0a_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第六条（节选）　市、县（市、区）人民政府应当根据实际情况，在本级财政预算中安排专项资金，用于支持民营经济发展。
层级履行核对
-/
def check_e5b0635233d0_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据实际情况，在本级财政预算中安排专项资金，用于支持民营经济发展"⟩
theorem rule_e5b0635233d0_6 (e : Evidence) :
    review check_e5b0635233d0_6 e = .differentLevel ↔
    (e check_e5b0635233d0_6).area = .yes ∧ ∃ k, (e check_e5b0635233d0_6).category = some k ∧
      k ∉ check_e5b0635233d0_6.named := other_level_iff check_e5b0635233d0_6 e
example : tests check_e5b0635233d0_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第五条（节选）　市、区（市）人民政府科学技术行政部门负责本行政区域科技创新工作的统筹协调、服务保障和监督管理，其他有关部门和单位按照各自职责，负责做好有关科技创新工作。
层级职责核对
-/
def check_fe5095ff7cc8_5 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "科学技术行政部门"), false, .assignment, "本行政区域科技创新工作的统筹协调、服务保障和监督管理，其他有关部门和单位按照各自职责，负责做好有关科技创新工作"⟩
theorem rule_fe5095ff7cc8_5 (e : Evidence) :
    review check_fe5095ff7cc8_5 e = .differentLevel ↔
    (e check_fe5095ff7cc8_5).area = .yes ∧ ∃ k, (e check_fe5095ff7cc8_5).category = some k ∧
      k ∉ check_fe5095ff7cc8_5.named := other_level_iff check_fe5095ff7cc8_5 e
example : tests check_fe5095ff7cc8_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第九条（节选）　市、区（市）人民政府应当重点围绕本地区优先发展的产业和领域，建立和完善基础研究和应用研究体系。
层级履行核对
-/
def check_fe5095ff7cc8_9 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "重点围绕本地区优先发展的产业和领域，建立和完善基础研究和应用研究体系"⟩
theorem rule_fe5095ff7cc8_9 (e : Evidence) :
    review check_fe5095ff7cc8_9 e = .differentLevel ↔
    (e check_fe5095ff7cc8_9).area = .yes ∧ ∃ k, (e check_fe5095ff7cc8_9).category = some k ∧
      k ∉ check_fe5095ff7cc8_9.named := other_level_iff check_fe5095ff7cc8_9 e
example : tests check_fe5095ff7cc8_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第三十三条（节选）　市、区（市）人民政府应当围绕构建和完善现代产业技术体系，支持科学技术研究开发机构、高等学校、企业等各类创新主体建设技术创新中心、公共技术服务平台、产业创新中心、制造业创新中心、工程研究中心、企业技术中心等，形成梯次发展、多元协同、产学研深度融合的技术创新平台体系。
层级履行核对
-/
def check_fe5095ff7cc8_33 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "围绕构建和完善现代产业技术体系，支持科学技术研究开发机构、高等学校、企业等各类创新主体建设技术创新中心、公共技术服务平台、产业创新中心、制造业创新中心、工程研究中心、企业技术中心等，形成梯次发展、多元协同、产学研深度融合的技术创新平台体系"⟩
theorem rule_fe5095ff7cc8_33 (e : Evidence) :
    review check_fe5095ff7cc8_33 e = .differentLevel ↔
    (e check_fe5095ff7cc8_33).area = .yes ∧ ∃ k, (e check_fe5095ff7cc8_33).category = some k ∧
      k ∉ check_fe5095ff7cc8_33.named := other_level_iff check_fe5095ff7cc8_33 e
example : tests check_fe5095ff7cc8_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第四十三条（节选）　市、区（市）人民政府及其有关部门应当建立科学分类、多维度的科技人才评价机制，完善以创新能力、质量、实效、贡献为导向的人才评价体系，建立对基础研究人才和青年人才的长周期评价或者后评估制度。
层级履行核对
-/
def check_fe5095ff7cc8_43 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "建立科学分类、多维度的科技人才评价机制，完善以创新能力、质量、实效、贡献为导向的人才评价体系，建立对基础研究人才和青年人才的长周期评价或者后评估制度"⟩
theorem rule_fe5095ff7cc8_43 (e : Evidence) :
    review check_fe5095ff7cc8_43 e = .differentLevel ↔
    (e check_fe5095ff7cc8_43).area = .yes ∧ ∃ k, (e check_fe5095ff7cc8_43).category = some k ∧
      k ∉ check_fe5095ff7cc8_43.named := other_level_iff check_fe5095ff7cc8_43 e
example : tests check_fe5095ff7cc8_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第五十二条（节选）　市、区（市）人民政府应当发挥财政性科技资金的引导、示范作用，通过补助、奖励、风险补偿、贷款贴息等方式，促进金融资本积极投入科技创新。
层级履行核对
-/
def check_fe5095ff7cc8_52 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "发挥财政性科技资金的引导、示范作用，通过补助、奖励、风险补偿、贷款贴息等方式，促进金融资本积极投入科技创新"⟩
theorem rule_fe5095ff7cc8_52 (e : Evidence) :
    review check_fe5095ff7cc8_52 e = .differentLevel ↔
    (e check_fe5095ff7cc8_52).area = .yes ∧ ∃ k, (e check_fe5095ff7cc8_52).category = some k ∧
      k ∉ check_fe5095ff7cc8_52.named := other_level_iff check_fe5095ff7cc8_52 e
example : tests check_fe5095ff7cc8_52 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第五十八条（节选）　市、区（市）人民政府科学技术行政部门应当会同财政、人力资源和社会保障等部门深化科技评价制度改革，坚持以创新能力、质量、实效、贡献为核心的科技评价导向，根据基础研究、应用研究、成果转化等科研活动的特点，构建多元化评价体系和标准，对科学技术计划项目、科学技术研究开发机构、科技人员和科技成果等进行分类评价。
层级履行核对
-/
def check_fe5095ff7cc8_58 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "科学技术行政部门"), false, .duty, "会同财政、人力资源和社会保障等部门深化科技评价制度改革，坚持以创新能力、质量、实效、贡献为核心的科技评价导向，根据基础研究、应用研究、成果转化等科研活动的特点，构建多元化评价体系和标准，对科学技术计划项目、科学技术研究开发机构、科技人员和科技成果等进行分类评价"⟩
theorem rule_fe5095ff7cc8_58 (e : Evidence) :
    review check_fe5095ff7cc8_58 e = .differentLevel ↔
    (e check_fe5095ff7cc8_58).area = .yes ∧ ∃ k, (e check_fe5095ff7cc8_58).category = some k ∧
      k ∉ check_fe5095ff7cc8_58.named := other_level_iff check_fe5095ff7cc8_58 e
example : tests check_fe5095ff7cc8_58 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
