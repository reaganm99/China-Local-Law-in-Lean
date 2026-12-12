import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第三十一条（节选）　保护区管理机构应当配合所在地人民政府，做好江西阳际峰保护区周边居民就业培训、医疗教育等民生和基本公共服务工作，改善周边居民生产生活条件。
并列三项任务
-/
def check_af16bb8c4a13_31 : Rule := ⟨"保护区管理机构", "配合所在地人民政府", "做好江西阳际峰保护区周边居民就业培训、医疗教育等民生和基本公共服务工作", ["改善周边居民生产生活条件"]⟩
theorem rule_af16bb8c4a13_31 (x : Record) :
    review check_af16bb8c4a13_31 x = .missing ↔ gap check_af16bb8c4a13_31 x :=
  missing_iff check_af16bb8c4a13_31 x
example : tests check_af16bb8c4a13_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第十二条（节选）　市、区（市）人民政府及有关部门应当制定扶持政策，支持现有企业实施技术改造；
并列两项任务
-/
def check_cb71a0211777_12 : Rule := ⟨"市、区（市）人民政府及有关部门", "制定扶持政策", "支持现有企业实施技术改造", []⟩
theorem rule_cb71a0211777_12 (x : Record) :
    review check_cb71a0211777_12 x = .missing ↔ gap check_cb71a0211777_12 x :=
  missing_iff check_cb71a0211777_12 x
example : tests check_cb71a0211777_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第十四条（节选）　市、区（市）人民政府应当制定相关政策措施，做好外来从业人员在住房、子女就学等方面的保障工作。
并列两项任务
-/
def check_cb71a0211777_14 : Rule := ⟨"市、区（市）人民政府", "制定相关政策措施", "做好外来从业人员在住房、子女就学等方面的保障工作", []⟩
theorem rule_cb71a0211777_14 (x : Record) :
    review check_cb71a0211777_14 x = .missing ↔ gap check_cb71a0211777_14 x :=
  missing_iff check_cb71a0211777_14 x
example : tests check_cb71a0211777_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第十五条（节选）　市、区（市）人民政府应当建立和完善不文明行为治理体系，实施不文明行为重点治理清单制度，开展不文明行为治理工作。
并列三项任务
-/
def check_5847a1d72e0f_15 : Rule := ⟨"市、区（市）人民政府", "建立和完善不文明行为治理体系", "实施不文明行为重点治理清单制度", ["开展不文明行为治理工作"]⟩
theorem rule_5847a1d72e0f_15 (x : Record) :
    review check_5847a1d72e0f_15 x = .missing ↔ gap check_5847a1d72e0f_15 x :=
  missing_iff check_5847a1d72e0f_15 x
example : tests check_5847a1d72e0f_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第十九条（节选）　市、区（市）人民政府应当组织和开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动，建立见义勇为、公益慈善、志愿服务活动的权益保障和激励机制。
并列两项任务
-/
def check_5847a1d72e0f_19 : Rule := ⟨"市、区（市）人民政府", "组织和开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动", "建立见义勇为、公益慈善、志愿服务活动的权益保障和激励机制", []⟩
theorem rule_5847a1d72e0f_19 (x : Record) :
    review check_5847a1d72e0f_19 x = .missing ↔ gap check_5847a1d72e0f_19 x :=
  missing_iff check_5847a1d72e0f_19 x
example : tests check_5847a1d72e0f_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第二十条（节选）　市、区（市）人民政府应当完善环境卫生、公共秩序、交通出行、无障碍环境等基础建设，保障文明行为促进工作开展。
并列两项任务
-/
def check_5847a1d72e0f_20 : Rule := ⟨"市、区（市）人民政府", "完善环境卫生、公共秩序、交通出行、无障碍环境等基础建设", "保障文明行为促进工作开展", []⟩
theorem rule_5847a1d72e0f_20 (x : Record) :
    review check_5847a1d72e0f_20 x = .missing ↔ gap check_5847a1d72e0f_20 x :=
  missing_iff check_5847a1d72e0f_20 x
example : tests check_5847a1d72e0f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第五条（节选）　市、区（市）人民政府应当建立智慧城市发展评价体系，实行目标考核管理。
并列两项任务
-/
def check_bc6261e59dc5_5 : Rule := ⟨"市、区（市）人民政府", "建立智慧城市发展评价体系", "实行目标考核管理", []⟩
theorem rule_bc6261e59dc5_5 (x : Record) :
    review check_bc6261e59dc5_5 x = .missing ↔ gap check_bc6261e59dc5_5 x :=
  missing_iff check_bc6261e59dc5_5 x
example : tests check_bc6261e59dc5_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第十六条（节选）　市、区（市）人民政府应当推进城市道路、公共建筑、地下管廊等基础设施数字化改造，构建一体化基础设施感知体系和智能管控体系。
并列两项任务
-/
def check_bc6261e59dc5_16 : Rule := ⟨"市、区（市）人民政府", "推进城市道路、公共建筑、地下管廊等基础设施数字化改造", "构建一体化基础设施感知体系和智能管控体系", []⟩
theorem rule_bc6261e59dc5_16 (x : Record) :
    review check_bc6261e59dc5_16 x = .missing ↔ gap check_bc6261e59dc5_16 x :=
  missing_iff check_bc6261e59dc5_16 x
example : tests check_bc6261e59dc5_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第二十一条（节选）　市、区（市）人民政府应当统筹规划、合理布局，推动数字经济加快发展。
并列两项任务
-/
def check_bc6261e59dc5_21 : Rule := ⟨"市、区（市）人民政府", "统筹规划、合理布局", "推动数字经济加快发展", []⟩
theorem rule_bc6261e59dc5_21 (x : Record) :
    review check_bc6261e59dc5_21 x = .missing ↔ gap check_bc6261e59dc5_21 x :=
  missing_iff check_bc6261e59dc5_21 x
example : tests check_bc6261e59dc5_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第二十三条（节选）　市、区（市）人民政府应当加快物联网等数字产业园区、产业基地建设，优先保障用地指标，加快能源、通信、标准厂房等基础配套建设。
并列三项任务
-/
def check_bc6261e59dc5_23 : Rule := ⟨"市、区（市）人民政府", "加快物联网等数字产业园区、产业基地建设", "优先保障用地指标", ["加快能源、通信、标准厂房等基础配套建设"]⟩
theorem rule_bc6261e59dc5_23 (x : Record) :
    review check_bc6261e59dc5_23 x = .missing ↔ gap check_bc6261e59dc5_23 x :=
  missing_iff check_bc6261e59dc5_23 x
example : tests check_bc6261e59dc5_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第三十二条（节选）　市、区（市）人民政府应当完善网上政务服务平台，推进网上政务服务延伸到乡镇（街道）、村（社区）,实现行政许可和公共服务事项一网通办，提高行政审批和公共服务效率。
并列三项任务
-/
def check_bc6261e59dc5_32 : Rule := ⟨"市、区（市）人民政府", "完善网上政务服务平台", "推进网上政务服务延伸到乡镇（街道）、村（社区）,实现行政许可和公共服务事项一网通办", ["提高行政审批和公共服务效率"]⟩
theorem rule_bc6261e59dc5_32 (x : Record) :
    review check_bc6261e59dc5_32 x = .missing ↔ gap check_bc6261e59dc5_32 x :=
  missing_iff check_bc6261e59dc5_32 x
example : tests check_bc6261e59dc5_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第三十三条（节选）　自然资源、住房和城乡建设、城市管理等部门应当加强数据共享、业务协同，创新和运用智慧管理手段、方式，推动规划、建设、管理智能化。
并列三项任务
-/
def check_bc6261e59dc5_33 : Rule := ⟨"自然资源、住房和城乡建设、城市管理等部门", "加强数据共享、业务协同", "创新和运用智慧管理手段、方式", ["推动规划、建设、管理智能化"]⟩
theorem rule_bc6261e59dc5_33 (x : Record) :
    review check_bc6261e59dc5_33 x = .missing ↔ gap check_bc6261e59dc5_33 x :=
  missing_iff check_bc6261e59dc5_33 x
example : tests check_bc6261e59dc5_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第四十一条（节选）　市、区（市）人民政府应当推动智慧社区、智慧乡村、智慧养老等建设，创新管理、服务模式。
并列两项任务
-/
def check_bc6261e59dc5_41 : Rule := ⟨"市、区（市）人民政府", "推动智慧社区、智慧乡村、智慧养老等建设", "创新管理、服务模式", []⟩
theorem rule_bc6261e59dc5_41 (x : Record) :
    review check_bc6261e59dc5_41 x = .missing ↔ gap check_bc6261e59dc5_41 x :=
  missing_iff check_bc6261e59dc5_41 x
example : tests check_bc6261e59dc5_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第四十二条（节选）　市、区（市）人民政府应当优化智慧城市建设项目的审批立项、资金申请、政府采购、资金拨付等流程，加快项目实施。
并列两项任务
-/
def check_bc6261e59dc5_42 : Rule := ⟨"市、区（市）人民政府", "优化智慧城市建设项目的审批立项、资金申请、政府采购、资金拨付等流程", "加快项目实施", []⟩
theorem rule_bc6261e59dc5_42 (x : Record) :
    review check_bc6261e59dc5_42 x = .missing ↔ gap check_bc6261e59dc5_42 x :=
  missing_iff check_bc6261e59dc5_42 x
example : tests check_bc6261e59dc5_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第十六条（节选）　市、区（市）人民政府应当建立多元化海绵城市建设投融资机制，引导、鼓励社会资本投资参与海绵城市建设和运营管理。
并列两项任务
-/
def check_d0f5bd8db979_16 : Rule := ⟨"市、区（市）人民政府", "建立多元化海绵城市建设投融资机制", "引导、鼓励社会资本投资参与海绵城市建设和运营管理", []⟩
theorem rule_d0f5bd8db979_16 (x : Record) :
    review check_d0f5bd8db979_16 x = .missing ↔ gap check_d0f5bd8db979_16 x :=
  missing_iff check_d0f5bd8db979_16 x
example : tests check_d0f5bd8db979_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市烟花爆竹销售燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
原文节选
第三条（节选）　市、区（市）人民政府应当加强对烟花爆竹销售、燃放管理工作的领导，统筹协调烟花爆竹销售、燃放管理工作中的重大事项。
并列两项任务
-/
def check_da7cffb11d15_3 : Rule := ⟨"市、区（市）人民政府", "加强对烟花爆竹销售、燃放管理工作的领导", "统筹协调烟花爆竹销售、燃放管理工作中的重大事项", []⟩
theorem rule_da7cffb11d15_3 (x : Record) :
    review check_da7cffb11d15_3 x = .missing ↔ gap check_da7cffb11d15_3 x :=
  missing_iff check_da7cffb11d15_3 x
example : tests check_da7cffb11d15_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第七条（节选）　涉重金属排放的企业事业单位和其他生产经营者应当遵守排污许可管理规定，执行重金属污染物排放标准，强化清洁生产。
并列三项任务
-/
def check_b9c1d544fdb0_7 : Rule := ⟨"涉重金属排放的企业事业单位和其他生产经营者", "遵守排污许可管理规定", "执行重金属污染物排放标准", ["强化清洁生产"]⟩
theorem rule_b9c1d544fdb0_7 (x : Record) :
    review check_b9c1d544fdb0_7 x = .missing ↔ gap check_b9c1d544fdb0_7 x :=
  missing_iff check_b9c1d544fdb0_7 x
example : tests check_b9c1d544fdb0_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
