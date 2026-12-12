import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第六条（节选）　市、旗（市、区）人民政府应当制定优惠政策和鼓励措施，引导社会资本参与乡村人居环境建设管理，支持社会各界向乡村人居环境建设管理事业捐赠资金、设施和设备。
并列三项任务
-/
def check_23f7c63f326b_6 : Rule := ⟨"市、旗（市、区）人民政府", "制定优惠政策和鼓励措施", "引导社会资本参与乡村人居环境建设管理", ["支持社会各界向乡村人居环境建设管理事业捐赠资金、设施和设备"]⟩
theorem rule_23f7c63f326b_6 (x : Record) :
    review check_23f7c63f326b_6 x = .missing ↔ gap check_23f7c63f326b_6 x :=
  missing_iff check_23f7c63f326b_6 x
example : tests check_23f7c63f326b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第五十三条（节选）　市、旗（市、区）人民政府应当加强医疗服务能力建设，健全基本公共卫生服务体系，完善苏木乡镇卫生院、社区卫生服务中心、嘎查村卫生室的基础设施。
并列三项任务
-/
def check_23f7c63f326b_53 : Rule := ⟨"市、旗（市、区）人民政府", "加强医疗服务能力建设", "健全基本公共卫生服务体系", ["完善苏木乡镇卫生院、社区卫生服务中心、嘎查村卫生室的基础设施"]⟩
theorem rule_23f7c63f326b_53 (x : Record) :
    review check_23f7c63f326b_53 x = .missing ↔ gap check_23f7c63f326b_53 x :=
  missing_iff check_23f7c63f326b_53 x
example : tests check_23f7c63f326b_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第五条（节选）　市、旗（市、区）人民政府应当加强城市市容和环境卫生基础设施建设，完善城市市容和环境卫生管理体制，提高城市市容和环境卫生公共服务能力。
并列三项任务
-/
def check_9b3e344dd748_5 : Rule := ⟨"市、旗（市、区）人民政府", "加强城市市容和环境卫生基础设施建设", "完善城市市容和环境卫生管理体制", ["提高城市市容和环境卫生公共服务能力"]⟩
theorem rule_9b3e344dd748_5 (x : Record) :
    review check_9b3e344dd748_5 x = .missing ↔ gap check_9b3e344dd748_5 x :=
  missing_iff check_9b3e344dd748_5 x
example : tests check_9b3e344dd748_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第八条（节选）　市人民政府城市市容和环境卫生主管部门应当建立投诉举报制度，公布投诉举报方式。
并列两项任务
-/
def check_9b3e344dd748_8 : Rule := ⟨"市人民政府城市市容和环境卫生主管部门", "建立投诉举报制度", "公布投诉举报方式", []⟩
theorem rule_9b3e344dd748_8 (x : Record) :
    review check_9b3e344dd748_8 x = .missing ↔ gap check_9b3e344dd748_8 x :=
  missing_iff check_9b3e344dd748_8 x
example : tests check_9b3e344dd748_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第十九条（节选）　市、旗（市、区）人民政府城镇绿化主管部门应当组织开展城市公园绿地开放共享工作，指导城市公园管理单位合理确定开放共享区域，完善配套服务设施，建立轮换制养护等管理机制。
并列四项任务
-/
def check_716b915a4f5e_19 : Rule := ⟨"市、旗（市、区）人民政府城镇绿化主管部门", "组织开展城市公园绿地开放共享工作", "指导城市公园管理单位合理确定开放共享区域", ["完善配套服务设施", "建立轮换制养护等管理机制"]⟩
theorem rule_716b915a4f5e_19 (x : Record) :
    review check_716b915a4f5e_19 x = .missing ↔ gap check_716b915a4f5e_19 x :=
  missing_iff check_716b915a4f5e_19 x
example : tests check_716b915a4f5e_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第二十一条（节选）　市、旗（市、区）人民政府应当推动转变农业生产方式，发展农业循环经济，加大对废弃物综合处置的支持力度，加强对农业生产经营活动排放大气污染物的控制。
并列四项任务
-/
def check_41f11edd2e60_21 : Rule := ⟨"市、旗（市、区）人民政府", "推动转变农业生产方式", "发展农业循环经济", ["加大对废弃物综合处置的支持力度", "加强对农业生产经营活动排放大气污染物的控制"]⟩
theorem rule_41f11edd2e60_21 (x : Record) :
    review check_41f11edd2e60_21 x = .missing ↔ gap check_41f11edd2e60_21 x :=
  missing_iff check_41f11edd2e60_21 x
example : tests check_41f11edd2e60_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第四条（节选）　市、旗（市、区）人民政府应当统筹推进本行政区域内文明祭祀管理工作，协调解决文明祭祀工作中的重大事项。
并列两项任务
-/
def check_d0747b4b4e1d_4 : Rule := ⟨"市、旗（市、区）人民政府", "统筹推进本行政区域内文明祭祀管理工作", "协调解决文明祭祀工作中的重大事项", []⟩
theorem rule_d0747b4b4e1d_4 (x : Record) :
    review check_d0747b4b4e1d_4 x = .missing ↔ gap check_d0747b4b4e1d_4 x :=
  missing_iff check_d0747b4b4e1d_4 x
example : tests check_d0747b4b4e1d_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第五条（节选）　市、旗（市、区）人民政府应当制定相关政策措施，推动文明行为促进工作与经济社会协调发展。
并列两项任务
-/
def check_f609c299a580_5 : Rule := ⟨"市、旗（市、区）人民政府", "制定相关政策措施", "推动文明行为促进工作与经济社会协调发展", []⟩
theorem rule_f609c299a580_5 (x : Record) :
    review check_f609c299a580_5 x = .missing ↔ gap check_f609c299a580_5 x :=
  missing_iff check_f609c299a580_5 x
example : tests check_f609c299a580_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第二十六条（节选）　红十字会等组织应当普及应急救护知识，开展应急救护培训。
并列两项任务
-/
def check_f609c299a580_26 : Rule := ⟨"红十字会等组织", "普及应急救护知识", "开展应急救护培训", []⟩
theorem rule_f609c299a580_26 (x : Record) :
    review check_f609c299a580_26 x = .missing ↔ gap check_f609c299a580_26 x :=
  missing_iff check_f609c299a580_26 x
example : tests check_f609c299a580_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第三十二条（节选）　市、旗（市、区）人民政府应当建立文明行为促进工作考评机制，完善公共秩序、环境卫生、交通出行、文化体育、无障碍场所等公共服务设施，保障属于公共财政支出范围的文明行为促进工作所需经费。
并列三项任务
-/
def check_f609c299a580_32 : Rule := ⟨"市、旗（市、区）人民政府", "建立文明行为促进工作考评机制", "完善公共秩序、环境卫生、交通出行、文化体育、无障碍场所等公共服务设施", ["保障属于公共财政支出范围的文明行为促进工作所需经费"]⟩
theorem rule_f609c299a580_32 (x : Record) :
    review check_f609c299a580_32 x = .missing ↔ gap check_f609c299a580_32 x :=
  missing_iff check_f609c299a580_32 x
example : tests check_f609c299a580_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第三十八条（节选）　市、旗（市、区）人民政府及有关部门应当加强行政执法管理，改进行政执法方式，规范执法行为，推进文明执法，提高执法效能。
并列五项任务
-/
def check_f609c299a580_38 : Rule := ⟨"市、旗（市、区）人民政府及有关部门", "加强行政执法管理", "改进行政执法方式", ["规范执法行为", "推进文明执法", "提高执法效能"]⟩
theorem rule_f609c299a580_38 (x : Record) :
    review check_f609c299a580_38 x = .missing ↔ gap check_f609c299a580_38 x :=
  missing_iff check_f609c299a580_38 x
example : tests check_f609c299a580_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第三十九条（节选）　市、旗（市、区）人民政府应当加强社会信用体系建设，建立公共信用信息平台，制定统一的信用信息采集和分类管理标准。
并列三项任务
-/
def check_f609c299a580_39 : Rule := ⟨"市、旗（市、区）人民政府", "加强社会信用体系建设", "建立公共信用信息平台", ["制定统一的信用信息采集和分类管理标准"]⟩
theorem rule_f609c299a580_39 (x : Record) :
    review check_f609c299a580_39 x = .missing ↔ gap check_f609c299a580_39 x :=
  missing_iff check_f609c299a580_39 x
example : tests check_f609c299a580_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第四条（节选）　市、旗（市、区）人民政府应当加强对本行政区域内电梯安全管理工作的领导，督促有关部门依法履行监督管理职责，建立协调和应急处置机制，协调解决电梯安全监督管理工作中的重大问题，加强电梯安全监督管理相关工作经费保障力度。
并列五项任务
-/
def check_cfd7fc1dd184_4 : Rule := ⟨"市、旗（市、区）人民政府", "加强对本行政区域内电梯安全管理工作的领导", "督促有关部门依法履行监督管理职责", ["建立协调和应急处置机制", "协调解决电梯安全监督管理工作中的重大问题", "加强电梯安全监督管理相关工作经费保障力度"]⟩
theorem rule_cfd7fc1dd184_4 (x : Record) :
    review check_cfd7fc1dd184_4 x = .missing ↔ gap check_cfd7fc1dd184_4 x :=
  missing_iff check_cfd7fc1dd184_4 x
example : tests check_cfd7fc1dd184_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第十条（节选）　市、旗（市、区）人民政府自然资源主管部门应当建立投诉举报制度，公布投诉举报方式。
并列两项任务
-/
def check_9440267c77ff_10 : Rule := ⟨"市、旗（市、区）人民政府自然资源主管部门", "建立投诉举报制度", "公布投诉举报方式", []⟩
theorem rule_9440267c77ff_10 (x : Record) :
    review check_9440267c77ff_10 x = .missing ↔ gap check_9440267c77ff_10 x :=
  missing_iff check_9440267c77ff_10 x
example : tests check_9440267c77ff_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第二十一条（节选）　市、旗（市、区）人民政府应当建立集中式饮用水水源生态保护补偿机制，落实专项资金的筹集、使用、管理等具体方案。
并列两项任务
-/
def check_0e6a442b04a8_21 : Rule := ⟨"市、旗（市、区）人民政府", "建立集中式饮用水水源生态保护补偿机制", "落实专项资金的筹集、使用、管理等具体方案", []⟩
theorem rule_0e6a442b04a8_21 (x : Record) :
    review check_0e6a442b04a8_21 x = .missing ↔ gap check_0e6a442b04a8_21 x :=
  missing_iff check_0e6a442b04a8_21 x
example : tests check_0e6a442b04a8_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
