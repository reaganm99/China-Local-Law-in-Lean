import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当采取多种形式，组织开展古枣树及其后备资源的保护宣传，普及法律知识，做好古枣树及其后备资源保护工作。
并列四项任务
-/
def check_44f21b9e8bee_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "采取多种形式", "组织开展古枣树及其后备资源的保护宣传", ["普及法律知识", "做好古枣树及其后备资源保护工作"]⟩
theorem rule_44f21b9e8bee_9 (x : Record) :
    review check_44f21b9e8bee_9 x = .missing ↔ gap check_44f21b9e8bee_9 x :=
  missing_iff check_44f21b9e8bee_9 x
example : tests check_44f21b9e8bee_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第二十五条（节选）　市、乐陵市人民政府文化和旅游主管部门应当推动乐陵金丝小枣文化的挖掘、传承和宣传，加强对乐陵金丝小枣传统工艺、民俗、文献、手稿的保护，拓展乐陵金丝小枣的社会教育、学术研究、文化体验等功能，扩大枣文化影响力。
并列四项任务
-/
def check_44f21b9e8bee_25 : Rule := ⟨"市、乐陵市人民政府文化和旅游主管部门", "推动乐陵金丝小枣文化的挖掘、传承和宣传", "加强对乐陵金丝小枣传统工艺、民俗、文献、手稿的保护", ["拓展乐陵金丝小枣的社会教育、学术研究、文化体验等功能", "扩大枣文化影响力"]⟩
theorem rule_44f21b9e8bee_25 (x : Record) :
    review check_44f21b9e8bee_25 x = .missing ↔ gap check_44f21b9e8bee_25 x :=
  missing_iff check_44f21b9e8bee_25 x
example : tests check_44f21b9e8bee_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第三十条（节选）　市、乐陵市人民政府应当加强乐陵金丝小枣产业人才队伍建设，培育壮大科技推广、文化旅游、电商运营等人才队伍；
并列两项任务
-/
def check_44f21b9e8bee_30 : Rule := ⟨"市、乐陵市人民政府", "加强乐陵金丝小枣产业人才队伍建设", "培育壮大科技推广、文化旅游、电商运营等人才队伍", []⟩
theorem rule_44f21b9e8bee_30 (x : Record) :
    review check_44f21b9e8bee_30 x = .missing ↔ gap check_44f21b9e8bee_30 x :=
  missing_iff check_44f21b9e8bee_30 x
example : tests check_44f21b9e8bee_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第三十三条（节选）　市、乐陵市人民政府农业农村、林业主管部门应当加强对乐陵金丝小枣生产过程中农业投入品使用的监督管理和技术指导，推广农业投入品科学使用技术，普及安全、环保农业投入品的使用。
并列三项任务
-/
def check_44f21b9e8bee_33 : Rule := ⟨"市、乐陵市人民政府农业农村、林业主管部门", "加强对乐陵金丝小枣生产过程中农业投入品使用的监督管理和技术指导", "推广农业投入品科学使用技术", ["普及安全、环保农业投入品的使用"]⟩
theorem rule_44f21b9e8bee_33 (x : Record) :
    review check_44f21b9e8bee_33 x = .missing ↔ gap check_44f21b9e8bee_33 x :=
  missing_iff check_44f21b9e8bee_33 x
example : tests check_44f21b9e8bee_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第十一条（节选）　市、县（市、区）人民政府应当完善公共资源交易制度，建立并公布公共资源交易目录清单，保障各类市场主体及时获取有关信息并平等参与交易活动。
并列三项任务
-/
def check_8c5dca763ec2_11 : Rule := ⟨"市、县（市、区）人民政府", "完善公共资源交易制度", "建立并公布公共资源交易目录清单", ["保障各类市场主体及时获取有关信息并平等参与交易活动"]⟩
theorem rule_8c5dca763ec2_11 (x : Record) :
    review check_8c5dca763ec2_11 x = .missing ↔ gap check_8c5dca763ec2_11 x :=
  missing_iff check_8c5dca763ec2_11 x
example : tests check_8c5dca763ec2_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第十二条（节选）　市、县（市、区）人民政府及其有关部门应当完善创新创业的扶持政策和激励措施，加大财政科技投入，提高资金利用效能，引导全社会研发投入持续增加；
并列四项任务
-/
def check_8c5dca763ec2_12 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "完善创新创业的扶持政策和激励措施", "加大财政科技投入", ["提高资金利用效能", "引导全社会研发投入持续增加"]⟩
theorem rule_8c5dca763ec2_12 (x : Record) :
    review check_8c5dca763ec2_12 x = .missing ↔ gap check_8c5dca763ec2_12 x :=
  missing_iff check_8c5dca763ec2_12 x
example : tests check_8c5dca763ec2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当创新人才工作机制，制定人才培养、引进、交流和激励保障措施，健全人才供求信息网络，推动国内外人才智力交流与合作；
并列四项任务
-/
def check_8c5dca763ec2_14 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "创新人才工作机制", "制定人才培养、引进、交流和激励保障措施", ["健全人才供求信息网络", "推动国内外人才智力交流与合作"]⟩
theorem rule_8c5dca763ec2_14 (x : Record) :
    review check_8c5dca763ec2_14 x = .missing ↔ gap check_8c5dca763ec2_14 x :=
  missing_iff check_8c5dca763ec2_14 x
example : tests check_8c5dca763ec2_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立市、县、乡镇（街道）、村（社区）四级政务服务体系，推动政务服务向基层延伸；
并列两项任务
-/
def check_8c5dca763ec2_21 : Rule := ⟨"市、县（市、区）人民政府", "建立市、县、乡镇（街道）、村（社区）四级政务服务体系", "推动政务服务向基层延伸", []⟩
theorem rule_8c5dca763ec2_21 (x : Record) :
    review check_8c5dca763ec2_21 x = .missing ↔ gap check_8c5dca763ec2_21 x :=
  missing_iff check_8c5dca763ec2_21 x
example : tests check_8c5dca763ec2_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第九条（节选）　市、县（市、区）人民政府及其体育等部门应当加强全民健身跨区域交流合作，健全与京津冀的全民健身互动协调机制，推动全民健身理论研究、项目开发、产品研发、业态培育、资源共享、人才培养等方面区域合作。
并列三项任务
-/
def check_01a8c92a13f5_9 : Rule := ⟨"市、县（市、区）人民政府及其体育等部门", "加强全民健身跨区域交流合作", "健全与京津冀的全民健身互动协调机制", ["推动全民健身理论研究、项目开发、产品研发、业态培育、资源共享、人才培养等方面区域合作"]⟩
theorem rule_01a8c92a13f5_9 (x : Record) :
    review check_01a8c92a13f5_9 x = .missing ↔ gap check_01a8c92a13f5_9 x :=
  missing_iff check_01a8c92a13f5_9 x
example : tests check_01a8c92a13f5_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当推动体育与医疗健康融合发展，加强运动健康干预，发挥全民健身在健康促进、慢性病预防和康复等方面的积极作用。
并列三项任务
-/
def check_01a8c92a13f5_39 : Rule := ⟨"市、县（市、区）人民政府", "推动体育与医疗健康融合发展", "加强运动健康干预", ["发挥全民健身在健康促进、慢性病预防和康复等方面的积极作用"]⟩
theorem rule_01a8c92a13f5_39 (x : Record) :
    review check_01a8c92a13f5_39 x = .missing ↔ gap check_01a8c92a13f5_39 x :=
  missing_iff check_01a8c92a13f5_39 x
example : tests check_01a8c92a13f5_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第八条（节选）　涉犬行业协会、合法动物保护组织等社会团体应当制定行业规范，倡导依法文明养犬，协助有关部门做好养犬管理、宣传教育等工作。
并列三项任务
-/
def check_8d0b85326c95_8 : Rule := ⟨"涉犬行业协会、合法动物保护组织等社会团体", "制定行业规范", "倡导依法文明养犬", ["协助有关部门做好养犬管理、宣传教育等工作"]⟩
theorem rule_8d0b85326c95_8 (x : Record) :
    review check_8d0b85326c95_8 x = .missing ↔ gap check_8d0b85326c95_8 x :=
  missing_iff check_8d0b85326c95_8 x
example : tests check_8d0b85326c95_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当建立健全医养结合机制，统筹医疗卫生和养老服务资源，促进医疗卫生和养老服务融合发展。
并列三项任务
-/
def check_ea2533851d58_42 : Rule := ⟨"市、县（市、区）人民政府", "建立健全医养结合机制", "统筹医疗卫生和养老服务资源", ["促进医疗卫生和养老服务融合发展"]⟩
theorem rule_ea2533851d58_42 (x : Record) :
    review check_ea2533851d58_42 x = .missing ↔ gap check_ea2533851d58_42 x :=
  missing_iff check_ea2533851d58_42 x
example : tests check_ea2533851d58_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第四十三条（节选）　卫生健康、民政等部门应当支持医疗机构与养老机构开展多种形式的合作共建，推动医疗机构为养老机构中的老年人提供医疗巡诊、健康管理、保健咨询等服务，建立康复病床、预约就诊、双向转诊、急诊就诊等医疗服务绿色通道；
并列三项任务
-/
def check_ea2533851d58_43 : Rule := ⟨"卫生健康、民政等部门", "支持医疗机构与养老机构开展多种形式的合作共建", "推动医疗机构为养老机构中的老年人提供医疗巡诊、健康管理、保健咨询等服务", ["建立康复病床、预约就诊、双向转诊、急诊就诊等医疗服务绿色通道"]⟩
theorem rule_ea2533851d58_43 (x : Record) :
    review check_ea2533851d58_43 x = .missing ↔ gap check_ea2533851d58_43 x :=
  missing_iff check_ea2533851d58_43 x
example : tests check_ea2533851d58_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第四十九条（节选）　养老服务组织应当定期开展对养老服务人员的职业道德教育和职业技能培训，提高养老服务人员的道德素养和职业技能；
并列两项任务
-/
def check_ea2533851d58_49 : Rule := ⟨"养老服务组织", "定期开展对养老服务人员的职业道德教育和职业技能培训", "提高养老服务人员的道德素养和职业技能", []⟩
theorem rule_ea2533851d58_49 (x : Record) :
    review check_ea2533851d58_49 x = .missing ↔ gap check_ea2533851d58_49 x :=
  missing_iff check_ea2533851d58_49 x
example : tests check_ea2533851d58_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第五十三条（节选）　市、县（市、区）人民政府应当加大对养老服务发展的财政支持，设立养老服务发展专项资金。
并列两项任务
-/
def check_ea2533851d58_53 : Rule := ⟨"市、县（市、区）人民政府", "加大对养老服务发展的财政支持", "设立养老服务发展专项资金", []⟩
theorem rule_ea2533851d58_53 (x : Record) :
    review check_ea2533851d58_53 x = .missing ↔ gap check_ea2533851d58_53 x :=
  missing_iff check_ea2533851d58_53 x
example : tests check_ea2533851d58_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第五十九条（节选）　市、县（市、区）人民政府应当推动金融机构为养老服务项目提供金融服务，鼓励和引导各类金融机构创新金融产品和服务方式，加大对养老服务业的金融支持力度。
并列三项任务
-/
def check_ea2533851d58_59 : Rule := ⟨"市、县（市、区）人民政府", "推动金融机构为养老服务项目提供金融服务", "鼓励和引导各类金融机构创新金融产品和服务方式", ["加大对养老服务业的金融支持力度"]⟩
theorem rule_ea2533851d58_59 (x : Record) :
    review check_ea2533851d58_59 x = .missing ↔ gap check_ea2533851d58_59 x :=
  missing_iff check_ea2533851d58_59 x
example : tests check_ea2533851d58_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第六十条（节选）　市、县（市、区）人民政府应当鼓励发展养老服务产业，培育养老新兴业态，支持养老服务产业与健康、养生、健身、家政、文化、旅游、休闲等产业融合发展。
并列三项任务
-/
def check_ea2533851d58_60 : Rule := ⟨"市、县（市、区）人民政府", "鼓励发展养老服务产业", "培育养老新兴业态", ["支持养老服务产业与健康、养生、健身、家政、文化、旅游、休闲等产业融合发展"]⟩
theorem rule_ea2533851d58_60 (x : Record) :
    review check_ea2533851d58_60 x = .missing ↔ gap check_ea2533851d58_60 x :=
  missing_iff check_ea2533851d58_60 x
example : tests check_ea2533851d58_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第六十一条（节选）　市、县（市、区）人民政府应当推动人工智能、物联网、云计算、大数据等新一代信息技术在养老服务领域的应用，鼓励和支持企业研发智能康复辅助器具、便携式健康监测设备、智能养老监护设备、家庭服务机器人等相关产品。
并列两项任务
-/
def check_ea2533851d58_61 : Rule := ⟨"市、县（市、区）人民政府", "推动人工智能、物联网、云计算、大数据等新一代信息技术在养老服务领域的应用", "鼓励和支持企业研发智能康复辅助器具、便携式健康监测设备、智能养老监护设备、家庭服务机器人等相关产品", []⟩
theorem rule_ea2533851d58_61 (x : Record) :
    review check_ea2533851d58_61 x = .missing ↔ gap check_ea2533851d58_61 x :=
  missing_iff check_ea2533851d58_61 x
example : tests check_ea2533851d58_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当鼓励开展城乡供水科学技术研究，推广应用城乡供水新技术、新工艺、新设备和新材料，提高信息化、智能化管理水平。
并列三项任务
-/
def check_85f4f6db0340_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "鼓励开展城乡供水科学技术研究", "推广应用城乡供水新技术、新工艺、新设备和新材料", ["提高信息化、智能化管理水平"]⟩
theorem rule_85f4f6db0340_7 (x : Record) :
    review check_85f4f6db0340_7 x = .missing ↔ gap check_85f4f6db0340_7 x :=
  missing_iff check_85f4f6db0340_7 x
example : tests check_85f4f6db0340_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第十九条（节选）　市、大运河沿线县（区）文化和旅游主管部门应当加强物质文化遗产系统保护，实施历史文化遗址遗迹保护、抢救和修复工程，统筹推进文化遗产整体性、抢救性、预防性保护。
并列三项任务
-/
def check_c277aa3a10cc_19 : Rule := ⟨"市、大运河沿线县（区）文化和旅游主管部门", "加强物质文化遗产系统保护", "实施历史文化遗址遗迹保护、抢救和修复工程", ["统筹推进文化遗产整体性、抢救性、预防性保护"]⟩
theorem rule_c277aa3a10cc_19 (x : Record) :
    review check_c277aa3a10cc_19 x = .missing ↔ gap check_c277aa3a10cc_19 x :=
  missing_iff check_c277aa3a10cc_19 x
example : tests check_c277aa3a10cc_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文节选
第四条（节选）　德州市、齐河县人民政府应当加强对引黄干渠管理工作的领导，统筹解决建设、管理、保护中的重大问题，加大经费投入，保障引黄干渠的安全运行。
并列四项任务
-/
def check_84f50167c1c4_4 : Rule := ⟨"德州市、齐河县人民政府", "加强对引黄干渠管理工作的领导", "统筹解决建设、管理、保护中的重大问题", ["加大经费投入", "保障引黄干渠的安全运行"]⟩
theorem rule_84f50167c1c4_4 (x : Record) :
    review check_84f50167c1c4_4 x = .missing ↔ gap check_84f50167c1c4_4 x :=
  missing_iff check_84f50167c1c4_4 x
example : tests check_84f50167c1c4_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第十四条（节选）　市、有关县（市、区）人民政府应当建立知识产权协同保护机制，健全知识产权纠纷多元化解决机制，加大对知识产权的保护力度。
并列三项任务
-/
def check_5203a01d21d4_14 : Rule := ⟨"市、有关县（市、区）人民政府", "建立知识产权协同保护机制", "健全知识产权纠纷多元化解决机制", ["加大对知识产权的保护力度"]⟩
theorem rule_5203a01d21d4_14 (x : Record) :
    review check_5203a01d21d4_14 x = .missing ↔ gap check_5203a01d21d4_14 x :=
  missing_iff check_5203a01d21d4_14 x
example : tests check_5203a01d21d4_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第四条（节选）　各级人民政府和有关部门、单位应当加强扬尘污染防治法律、法规的宣传教育，提高公众的环境保护意识和法治观念。
并列两项任务
-/
def check_0470e0d492b7_4 : Rule := ⟨"各级人民政府和有关部门、单位", "加强扬尘污染防治法律、法规的宣传教育", "提高公众的环境保护意识和法治观念", []⟩
theorem rule_0470e0d492b7_4 (x : Record) :
    review check_0470e0d492b7_4 x = .missing ↔ gap check_0470e0d492b7_4 x :=
  missing_iff check_0470e0d492b7_4 x
example : tests check_0470e0d492b7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立健全见义勇为人员表彰奖励、经济补助和法律援助等机制，依法维护见义勇为人员的合法权益。
并列两项任务
-/
def check_ca88c5c4a100_22 : Rule := ⟨"市、县（市、区）人民政府", "建立健全见义勇为人员表彰奖励、经济补助和法律援助等机制", "依法维护见义勇为人员的合法权益", []⟩
theorem rule_ca88c5c4a100_22 (x : Record) :
    review check_ca88c5c4a100_22 x = .missing ↔ gap check_ca88c5c4a100_22 x :=
  missing_iff check_ca88c5c4a100_22 x
example : tests check_ca88c5c4a100_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第十条（节选）　文物行政部门应当定期组织文物普查，落实文物登录制度，规范文物调查、申报、登记、定级和公布程序。
并列三项任务
-/
def check_493a620375db_10 : Rule := ⟨"文物行政部门", "定期组织文物普查", "落实文物登录制度", ["规范文物调查、申报、登记、定级和公布程序"]⟩
theorem rule_493a620375db_10 (x : Record) :
    review check_493a620375db_10 x = .missing ↔ gap check_493a620375db_10 x :=
  missing_iff check_493a620375db_10 x
example : tests check_493a620375db_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第二十四条（节选）　市人民政府应当加强苏禄王墓保护管理工作的领导，组织编制苏禄王墓保护规划，制定苏禄王墓保护管理办法，协调解决苏禄王墓保护、利用和管理工作中的重大问题。
并列四项任务
-/
def check_493a620375db_24 : Rule := ⟨"市人民政府", "加强苏禄王墓保护管理工作的领导", "组织编制苏禄王墓保护规划", ["制定苏禄王墓保护管理办法", "协调解决苏禄王墓保护、利用和管理工作中的重大问题"]⟩
theorem rule_493a620375db_24 (x : Record) :
    review check_493a620375db_24 x = .missing ↔ gap check_493a620375db_24 x :=
  missing_iff check_493a620375db_24 x
example : tests check_493a620375db_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当发挥文物资源在发展旅游产业中的重要作用，培育以博物馆、纪念馆、文物保护单位作为旅游要素的体验旅游、研学旅行、红色教育和传统村落休闲旅游线路，鼓励设计生产较高文化品位的旅游商品。
并列三项任务
-/
def check_493a620375db_29 : Rule := ⟨"市、县（市、区）人民政府", "发挥文物资源在发展旅游产业中的重要作用", "培育以博物馆、纪念馆、文物保护单位作为旅游要素的体验旅游、研学旅行、红色教育和传统村落休闲旅游线路", ["鼓励设计生产较高文化品位的旅游商品"]⟩
theorem rule_493a620375db_29 (x : Record) :
    review check_493a620375db_29 x = .missing ↔ gap check_493a620375db_29 x :=
  missing_iff check_493a620375db_29 x
example : tests check_493a620375db_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对烟花爆竹燃放管理工作的组织领导，建立健全工作协调机制，协调解决重大问题。
并列三项任务
-/
def check_12ed4f91317e_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对烟花爆竹燃放管理工作的组织领导", "建立健全工作协调机制", ["协调解决重大问题"]⟩
theorem rule_12ed4f91317e_3 (x : Record) :
    review check_12ed4f91317e_3 x = .missing ↔ gap check_12ed4f91317e_3 x :=
  missing_iff check_12ed4f91317e_3 x
example : tests check_12ed4f91317e_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当宣传普及燃气管理相关法律、法规和安全知识，提高全民燃气安全意识。
并列两项任务
-/
def check_02cc5790fb53_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "宣传普及燃气管理相关法律、法规和安全知识", "提高全民燃气安全意识", []⟩
theorem rule_02cc5790fb53_6 (x : Record) :
    review check_02cc5790fb53_6 x = .missing ↔ gap check_02cc5790fb53_6 x :=
  missing_iff check_02cc5790fb53_6 x
example : tests check_02cc5790fb53_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建立健全燃气应急储备制度，完善燃气供应保障应急体系，组织编制燃气供应保障应急预案，履行储气责任，保障燃气供应能力。
并列五项任务
-/
def check_02cc5790fb53_16 : Rule := ⟨"市、县（市、区）人民政府", "建立健全燃气应急储备制度", "完善燃气供应保障应急体系", ["组织编制燃气供应保障应急预案", "履行储气责任", "保障燃气供应能力"]⟩
theorem rule_02cc5790fb53_16 (x : Record) :
    review check_02cc5790fb53_16 x = .missing ↔ gap check_02cc5790fb53_16 x :=
  missing_iff check_02cc5790fb53_16 x
example : tests check_02cc5790fb53_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第十六条（节选）　工会、共产主义青年团、妇女联合会等人民团体应当发挥各自优势，宣传生活垃圾分类知识，开展社会实践活动。
并列三项任务
-/
def check_5258097beab7_16 : Rule := ⟨"工会、共产主义青年团、妇女联合会等人民团体", "发挥各自优势", "宣传生活垃圾分类知识", ["开展社会实践活动"]⟩
theorem rule_5258097beab7_16 (x : Record) :
    review check_5258097beab7_16 x = .missing ↔ gap check_5258097beab7_16 x :=
  missing_iff check_5258097beab7_16 x
example : tests check_5258097beab7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第二十一条（节选）　市、县（市、区）生活垃圾分类管理主管部门应当建立和完善生活垃圾分类管理监督检查制度，加强对生活垃圾分类投放义务人、管理责任人和收集、运输、处理单位相关活动的监督检查。
并列两项任务
-/
def check_5258097beab7_21 : Rule := ⟨"市、县（市、区）生活垃圾分类管理主管部门", "建立和完善生活垃圾分类管理监督检查制度", "加强对生活垃圾分类投放义务人、管理责任人和收集、运输、处理单位相关活动的监督检查", []⟩
theorem rule_5258097beab7_21 (x : Record) :
    review check_5258097beab7_21 x = .missing ↔ gap check_5258097beab7_21 x :=
  missing_iff check_5258097beab7_21 x
example : tests check_5258097beab7_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第十九条（节选）　市、县（市、区）人民政府应当加强农田水利基础设施建设，加强大中型灌区建设与现代化改造，完善农田灌溉排水体系，改善粮食生产用水条件。
并列四项任务
-/
def check_26e356267ebd_19 : Rule := ⟨"市、县（市、区）人民政府", "加强农田水利基础设施建设", "加强大中型灌区建设与现代化改造", ["完善农田灌溉排水体系", "改善粮食生产用水条件"]⟩
theorem rule_26e356267ebd_19 (x : Record) :
    review check_26e356267ebd_19 x = .missing ↔ gap check_26e356267ebd_19 x :=
  missing_iff check_26e356267ebd_19 x
example : tests check_26e356267ebd_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当制定扶持种业发展措施，推广适宜本地的高产优质多抗特色品种，提高粮食生产能力。
并列三项任务
-/
def check_26e356267ebd_22 : Rule := ⟨"市、县（市、区）人民政府", "制定扶持种业发展措施", "推广适宜本地的高产优质多抗特色品种", ["提高粮食生产能力"]⟩
theorem rule_26e356267ebd_22 (x : Record) :
    review check_26e356267ebd_22 x = .missing ↔ gap check_26e356267ebd_22 x :=
  missing_iff check_26e356267ebd_22 x
example : tests check_26e356267ebd_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当改善农业机械作业基础条件，鼓励、支持粮食生产者、农机户等购置和更新大型复式、高效低损、绿色智能农业机械，促进粮食生产全程机械化。
并列三项任务
-/
def check_26e356267ebd_25 : Rule := ⟨"市、县（市、区）人民政府", "改善农业机械作业基础条件", "鼓励、支持粮食生产者、农机户等购置和更新大型复式、高效低损、绿色智能农业机械", ["促进粮食生产全程机械化"]⟩
theorem rule_26e356267ebd_25 (x : Record) :
    review check_26e356267ebd_25 x = .missing ↔ gap check_26e356267ebd_25 x :=
  missing_iff check_26e356267ebd_25 x
example : tests check_26e356267ebd_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强农业机械技术推广服务体系建设，建立农业机械化示范基地，统筹布局农业机械维修网点，完善农业机械岗位培训制度。
并列四项任务
-/
def check_26e356267ebd_26 : Rule := ⟨"市、县（市、区）人民政府", "加强农业机械技术推广服务体系建设", "建立农业机械化示范基地", ["统筹布局农业机械维修网点", "完善农业机械岗位培训制度"]⟩
theorem rule_26e356267ebd_26 (x : Record) :
    review check_26e356267ebd_26 x = .missing ↔ gap check_26e356267ebd_26 x :=
  missing_iff check_26e356267ebd_26 x
example : tests check_26e356267ebd_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第三十一条（节选）　县（市、区）、乡镇农技推广机构应当开展农业技术培训、宣传、咨询和信息交流，组织农业劳动者学习农业科学技术知识，提高应用农业技术的能力。
并列三项任务
-/
def check_26e356267ebd_31 : Rule := ⟨"县（市、区）、乡镇农技推广机构", "开展农业技术培训、宣传、咨询和信息交流", "组织农业劳动者学习农业科学技术知识", ["提高应用农业技术的能力"]⟩
theorem rule_26e356267ebd_31 (x : Record) :
    review check_26e356267ebd_31 x = .missing ↔ gap check_26e356267ebd_31 x :=
  missing_iff check_26e356267ebd_31 x
example : tests check_26e356267ebd_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当引导农民专业合作社、家庭农场、农业企业等新型农业经营主体适度规模经营和多元融合发展，鼓励其与农户建立利益联结机制，提高粮食生产能力和现代化水平。
并列三项任务
-/
def check_26e356267ebd_34 : Rule := ⟨"市、县（市、区）人民政府", "引导农民专业合作社、家庭农场、农业企业等新型农业经营主体适度规模经营和多元融合发展", "鼓励其与农户建立利益联结机制", ["提高粮食生产能力和现代化水平"]⟩
theorem rule_26e356267ebd_34 (x : Record) :
    review check_26e356267ebd_34 x = .missing ↔ gap check_26e356267ebd_34 x :=
  missing_iff check_26e356267ebd_34 x
example : tests check_26e356267ebd_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当建立健全引导激励与惩戒教育相结合的机制，做好全链条节粮减损工作。
并列两项任务
-/
def check_26e356267ebd_42 : Rule := ⟨"市、县（市、区）人民政府", "建立健全引导激励与惩戒教育相结合的机制", "做好全链条节粮减损工作", []⟩
theorem rule_26e356267ebd_42 (x : Record) :
    review check_26e356267ebd_42 x = .missing ↔ gap check_26e356267ebd_42 x :=
  missing_iff check_26e356267ebd_42 x
example : tests check_26e356267ebd_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
