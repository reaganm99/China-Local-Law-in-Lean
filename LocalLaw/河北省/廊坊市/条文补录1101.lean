import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第十二条（节选）　市、县（市、区）人民政府应当加强职业健康保护，制定职业病防治规划，建立健全职业健康工作机制，加强职业健康监督管理，提高职业病综合防治能力和水平。
并列五项任务
-/
def check_e6dcb20bf463_12 : Rule := ⟨"市、县（市、区）人民政府", "加强职业健康保护", "制定职业病防治规划", ["建立健全职业健康工作机制", "加强职业健康监督管理", "提高职业病综合防治能力和水平"]⟩
theorem rule_e6dcb20bf463_12 (x : Record) :
    review check_e6dcb20bf463_12 x = .missing ↔ gap check_e6dcb20bf463_12 x :=
  missing_iff check_e6dcb20bf463_12 x
example : tests check_e6dcb20bf463_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第十五条（节选）　卫生健康主管部门应当加强饮用水卫生监督、监测工作，保障城乡居民饮用水安全。
并列两项任务
-/
def check_e6dcb20bf463_15 : Rule := ⟨"卫生健康主管部门", "加强饮用水卫生监督、监测工作", "保障城乡居民饮用水安全", []⟩
theorem rule_e6dcb20bf463_15 (x : Record) :
    review check_e6dcb20bf463_15 x = .missing ↔ gap check_e6dcb20bf463_15 x :=
  missing_iff check_e6dcb20bf463_15 x
example : tests check_e6dcb20bf463_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强县级医院、乡镇卫生院、村卫生室、社区卫生服务中心（站）和专业公共卫生机构等建设，建立和完善城乡全覆盖、功能互补、连续协同的农村医疗卫生和城市社区卫生服务网络。
并列两项任务
-/
def check_e6dcb20bf463_29 : Rule := ⟨"市、县（市、区）人民政府", "加强县级医院、乡镇卫生院、村卫生室、社区卫生服务中心（站）和专业公共卫生机构等建设", "建立和完善城乡全覆盖、功能互补、连续协同的农村医疗卫生和城市社区卫生服务网络", []⟩
theorem rule_e6dcb20bf463_29 (x : Record) :
    review check_e6dcb20bf463_29 x = .missing ↔ gap check_e6dcb20bf463_29 x :=
  missing_iff check_e6dcb20bf463_29 x
example : tests check_e6dcb20bf463_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加强院前医疗急救网络建设，完善急救中心和院前医疗急救质控中心建设。
并列两项任务
-/
def check_e6dcb20bf463_31 : Rule := ⟨"市、县（市、区）人民政府", "加强院前医疗急救网络建设", "完善急救中心和院前医疗急救质控中心建设", []⟩
theorem rule_e6dcb20bf463_31 (x : Record) :
    review check_e6dcb20bf463_31 x = .missing ↔ gap check_e6dcb20bf463_31 x :=
  missing_iff check_e6dcb20bf463_31 x
example : tests check_e6dcb20bf463_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当充实完善中西医结合的市、县专家组，建设综合类紧急医学救援队伍。
并列两项任务
-/
def check_e6dcb20bf463_39 : Rule := ⟨"市、县（市、区）人民政府", "充实完善中西医结合的市、县专家组", "建设综合类紧急医学救援队伍", []⟩
theorem rule_e6dcb20bf463_39 (x : Record) :
    review check_e6dcb20bf463_39 x = .missing ↔ gap check_e6dcb20bf463_39 x :=
  missing_iff check_e6dcb20bf463_39 x
example : tests check_e6dcb20bf463_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当建立健全专业公共卫生机构、医院、基层医疗卫生机构分工协作机制，促进各级各类医疗卫生机构协同做好公共卫生服务工作，提高公共卫生服务能力和突发公共卫生事件应急处置能力。
并列三项任务
-/
def check_e6dcb20bf463_41 : Rule := ⟨"市、县（市、区）人民政府", "建立健全专业公共卫生机构、医院、基层医疗卫生机构分工协作机制", "促进各级各类医疗卫生机构协同做好公共卫生服务工作", ["提高公共卫生服务能力和突发公共卫生事件应急处置能力"]⟩
theorem rule_e6dcb20bf463_41 (x : Record) :
    review check_e6dcb20bf463_41 x = .missing ↔ gap check_e6dcb20bf463_41 x :=
  missing_iff check_e6dcb20bf463_41 x
example : tests check_e6dcb20bf463_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当建立严格的突发事件防范和应急处理责任制，巩固和完善部门、区域间联防联控，健全和完善工作对接、信息互通等相关制度。
并列三项任务
-/
def check_e6dcb20bf463_47 : Rule := ⟨"市、县（市、区）人民政府", "建立严格的突发事件防范和应急处理责任制", "巩固和完善部门、区域间联防联控", ["健全和完善工作对接、信息互通等相关制度"]⟩
theorem rule_e6dcb20bf463_47 (x : Record) :
    review check_e6dcb20bf463_47 x = .missing ↔ gap check_e6dcb20bf463_47 x :=
  missing_iff check_e6dcb20bf463_47 x
example : tests check_e6dcb20bf463_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第十三条（节选）　市、县（市、区）农业农村主管部门应当推广高效生态循环农业模式，推动农业绿色发展，推进生物有机肥、低毒低残留农药、可降解地膜的应用。
并列三项任务
-/
def check_863980df5f08_13 : Rule := ⟨"市、县（市、区）农业农村主管部门", "推广高效生态循环农业模式", "推动农业绿色发展", ["推进生物有机肥、低毒低残留农药、可降解地膜的应用"]⟩
theorem rule_863980df5f08_13 (x : Record) :
    review check_863980df5f08_13 x = .missing ↔ gap check_863980df5f08_13 x :=
  missing_iff check_863980df5f08_13 x
example : tests check_863980df5f08_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第三十四条（节选）　市、县（市、区）人民政府及有关部门应当建立和完善农村人居环境治理各类专家库，鼓励各类专业技术人员为农村人居环境治理提供专业技术支持；
并列两项任务
-/
def check_863980df5f08_34 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "建立和完善农村人居环境治理各类专家库", "鼓励各类专业技术人员为农村人居环境治理提供专业技术支持", []⟩
theorem rule_863980df5f08_34 (x : Record) :
    review check_863980df5f08_34 x = .missing ↔ gap check_863980df5f08_34 x :=
  missing_iff check_863980df5f08_34 x
example : tests check_863980df5f08_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第六条（节选）　市、县（市、区）人民政府交通运输主管部门应当加强农村公路数字化建设，建立农村公路数据库、电子地图和综合数字化平台，提升农村公路服务水平和治理能力。
并列三项任务
-/
def check_3fee6be7c462_6 : Rule := ⟨"市、县（市、区）人民政府交通运输主管部门", "加强农村公路数字化建设", "建立农村公路数据库、电子地图和综合数字化平台", ["提升农村公路服务水平和治理能力"]⟩
theorem rule_3fee6be7c462_6 (x : Record) :
    review check_3fee6be7c462_6 x = .missing ↔ gap check_3fee6be7c462_6 x :=
  missing_iff check_3fee6be7c462_6 x
example : tests check_3fee6be7c462_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第二十二条（节选）　县（市、区）人民政府交通运输主管部门应当加强农村公路路网运行监测，统筹规划并合理设置视频监测、桥梁水位监测等智能感知设备，提高路网运行自动监测、精准管控、协同服务能力。
并列三项任务
-/
def check_3fee6be7c462_22 : Rule := ⟨"县（市、区）人民政府交通运输主管部门", "加强农村公路路网运行监测", "统筹规划并合理设置视频监测、桥梁水位监测等智能感知设备", ["提高路网运行自动监测、精准管控、协同服务能力"]⟩
theorem rule_3fee6be7c462_22 (x : Record) :
    review check_3fee6be7c462_22 x = .missing ↔ gap check_3fee6be7c462_22 x :=
  missing_iff check_3fee6be7c462_22 x
example : tests check_3fee6be7c462_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第二十四条（节选）　县（市、区）人民政府应当组织交通运输、发展和改革、财政等部门和乡镇人民政府编制农村公路养护发展计划，健全养护评价机制，保障农村公路养护质量。
并列三项任务
-/
def check_3fee6be7c462_24 : Rule := ⟨"县（市、区）人民政府", "组织交通运输、发展和改革、财政等部门和乡镇人民政府编制农村公路养护发展计划", "健全养护评价机制", ["保障农村公路养护质量"]⟩
theorem rule_3fee6be7c462_24 (x : Record) :
    review check_3fee6be7c462_24 x = .missing ↔ gap check_3fee6be7c462_24 x :=
  missing_iff check_3fee6be7c462_24 x
example : tests check_3fee6be7c462_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第三十九条（节选）　县（市、区）人民政府应当建立公共财政投入为主、多渠道筹资为辅的农村公路资金筹集机制，保障农村公路的建设、管理、养护和运营。
并列两项任务
-/
def check_3fee6be7c462_39 : Rule := ⟨"县（市、区）人民政府", "建立公共财政投入为主、多渠道筹资为辅的农村公路资金筹集机制", "保障农村公路的建设、管理、养护和运营", []⟩
theorem rule_3fee6be7c462_39 (x : Record) :
    review check_3fee6be7c462_39 x = .missing ↔ gap check_3fee6be7c462_39 x :=
  missing_iff check_3fee6be7c462_39 x
example : tests check_3fee6be7c462_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当采取财政措施，保障农村公路突发事件应对工作所需经费。
并列两项任务
-/
def check_3fee6be7c462_42 : Rule := ⟨"市、县（市、区）人民政府", "采取财政措施", "保障农村公路突发事件应对工作所需经费", []⟩
theorem rule_3fee6be7c462_42 (x : Record) :
    review check_3fee6be7c462_42 x = .missing ↔ gap check_3fee6be7c462_42 x :=
  missing_iff check_3fee6be7c462_42 x
example : tests check_3fee6be7c462_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第八条（节选）　市、县（市、区）人民政府应当推广清洁能源的生产和使用，划定并向社会公布高污染燃料的禁燃区。
并列两项任务
-/
def check_e3cf3aa6b199_8 : Rule := ⟨"市、县（市、区）人民政府", "推广清洁能源的生产和使用", "划定并向社会公布高污染燃料的禁燃区", []⟩
theorem rule_e3cf3aa6b199_8 (x : Record) :
    review check_e3cf3aa6b199_8 x = .missing ↔ gap check_e3cf3aa6b199_8 x :=
  missing_iff check_e3cf3aa6b199_8 x
example : tests check_e3cf3aa6b199_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第十条（节选）　市、县级人民政府应当建立快递业与现代农业、先进制造业、跨境贸易、电子商务等关联产业和业态的协同发展机制，制定和完善相关扶持政策，引导经营快递业务的企业入驻各类园区。
并列三项任务
-/
def check_f974640b952f_10 : Rule := ⟨"市、县级人民政府", "建立快递业与现代农业、先进制造业、跨境贸易、电子商务等关联产业和业态的协同发展机制", "制定和完善相关扶持政策", ["引导经营快递业务的企业入驻各类园区"]⟩
theorem rule_f974640b952f_10 (x : Record) :
    review check_f974640b952f_10 x = .missing ↔ gap check_f974640b952f_10 x :=
  missing_iff check_f974640b952f_10 x
example : tests check_f974640b952f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第二十五条（节选）　市、县级人民政府应当加强对快递业安全生产工作的领导，加强快递业安全生产监管能力建设，支持各级邮政快递业安全中心和信息化监管平台建设。
并列三项任务
-/
def check_f974640b952f_25 : Rule := ⟨"市、县级人民政府", "加强对快递业安全生产工作的领导", "加强快递业安全生产监管能力建设", ["支持各级邮政快递业安全中心和信息化监管平台建设"]⟩
theorem rule_f974640b952f_25 (x : Record) :
    review check_f974640b952f_25 x = .missing ↔ gap check_f974640b952f_25 x :=
  missing_iff check_f974640b952f_25 x
example : tests check_f974640b952f_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第三十条（节选）　市、县级人民政府应当加快培育数字快递新业态和新模式，支持经营快递业务的企业在快件收寄、分拣、运输、投递等环节应用数字化技术，促进快递业数字化发展。
并列三项任务
-/
def check_f974640b952f_30 : Rule := ⟨"市、县级人民政府", "加快培育数字快递新业态和新模式", "支持经营快递业务的企业在快件收寄、分拣、运输、投递等环节应用数字化技术", ["促进快递业数字化发展"]⟩
theorem rule_f974640b952f_30 (x : Record) :
    review check_f974640b952f_30 x = .missing ↔ gap check_f974640b952f_30 x :=
  missing_iff check_f974640b952f_30 x
example : tests check_f974640b952f_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立社会信用信息共享平台，建立不文明行为记录档案，完善诚信激励和失信惩戒机制。
并列三项任务
-/
def check_f0b9aacd1562_22 : Rule := ⟨"市、县（市、区）人民政府", "建立社会信用信息共享平台", "建立不文明行为记录档案", ["完善诚信激励和失信惩戒机制"]⟩
theorem rule_f0b9aacd1562_22 (x : Record) :
    review check_f0b9aacd1562_22 x = .missing ↔ gap check_f0b9aacd1562_22 x :=
  missing_iff check_f0b9aacd1562_22 x
example : tests check_f0b9aacd1562_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第二十四条（节选）　城市管理、住房和城乡建设、生态环境等部门应当及时制止城乡建设和管理中的不文明行为，依法查处破坏市容环境、损坏公共设施、毁损绿地、污染水体、空气等违法行为。
并列两项任务
-/
def check_f0b9aacd1562_24 : Rule := ⟨"城市管理、住房和城乡建设、生态环境等部门", "及时制止城乡建设和管理中的不文明行为", "依法查处破坏市容环境、损坏公共设施、毁损绿地、污染水体、空气等违法行为", []⟩
theorem rule_f0b9aacd1562_24 (x : Record) :
    review check_f0b9aacd1562_24 x = .missing ↔ gap check_f0b9aacd1562_24 x :=
  missing_iff check_f0b9aacd1562_24 x
example : tests check_f0b9aacd1562_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第二十五条（节选）　公安机关交通管理、交通运输管理等行政部门应当及时制止交通出行不文明行为，查处违法行为。
并列两项任务
-/
def check_f0b9aacd1562_25 : Rule := ⟨"公安机关交通管理、交通运输管理等行政部门", "及时制止交通出行不文明行为", "查处违法行为", []⟩
theorem rule_f0b9aacd1562_25 (x : Record) :
    review check_f0b9aacd1562_25 x = .missing ↔ gap check_f0b9aacd1562_25 x :=
  missing_iff check_f0b9aacd1562_25 x
example : tests check_f0b9aacd1562_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第二十七条（节选）　卫生行政主管部门、医疗卫生机构应当加强医护人员职业道德建设，优化服务流程，改善医疗服务，加强医患沟通，维护公平有序的就医环境。
并列五项任务
-/
def check_f0b9aacd1562_27 : Rule := ⟨"卫生行政主管部门、医疗卫生机构", "加强医护人员职业道德建设", "优化服务流程", ["改善医疗服务", "加强医患沟通", "维护公平有序的就医环境"]⟩
theorem rule_f0b9aacd1562_27 (x : Record) :
    review check_f0b9aacd1562_27 x = .missing ↔ gap check_f0b9aacd1562_27 x :=
  missing_iff check_f0b9aacd1562_27 x
example : tests check_f0b9aacd1562_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第二十八条（节选）　市场监督、发改、商务、文化广电和旅游等行政主管部门应当加强工作协调配合，引导守法、诚信经营，及时处理投诉、举报，制止不文明经营行为，依法查处欺诈消费者等违法经营行为。
并列五项任务
-/
def check_f0b9aacd1562_28 : Rule := ⟨"市场监督、发改、商务、文化广电和旅游等行政主管部门", "加强工作协调配合", "引导守法、诚信经营", ["及时处理投诉、举报", "制止不文明经营行为", "依法查处欺诈消费者等违法经营行为"]⟩
theorem rule_f0b9aacd1562_28 (x : Record) :
    review check_f0b9aacd1562_28 x = .missing ↔ gap check_f0b9aacd1562_28 x :=
  missing_iff check_f0b9aacd1562_28 x
example : tests check_f0b9aacd1562_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第二十九条（节选）　公安机关应当依法查处违反社会治安管理和网络安全违法犯罪行为，配合有关部门依法制止扰乱公共秩序的行为。
并列两项任务
-/
def check_f0b9aacd1562_29 : Rule := ⟨"公安机关", "依法查处违反社会治安管理和网络安全违法犯罪行为", "配合有关部门依法制止扰乱公共秩序的行为", []⟩
theorem rule_f0b9aacd1562_29 (x : Record) :
    review check_f0b9aacd1562_29 x = .missing ↔ gap check_f0b9aacd1562_29 x :=
  missing_iff check_f0b9aacd1562_29 x
example : tests check_f0b9aacd1562_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当加强社会急救能力建设，组织开展社会急救技能培训和急救知识的宣传普及等工作。
并列两项任务
-/
def check_47fff0524dc5_41 : Rule := ⟨"市、县（市、区）人民政府", "加强社会急救能力建设", "组织开展社会急救技能培训和急救知识的宣传普及等工作", []⟩
theorem rule_47fff0524dc5_41 (x : Record) :
    review check_47fff0524dc5_41 x = .missing ↔ gap check_47fff0524dc5_41 x :=
  missing_iff check_47fff0524dc5_41 x
example : tests check_47fff0524dc5_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
