import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第八条（节选）　机关、企业事业单位应当履行法定义务，
同一记录办理事项核对
-/
def check_1f90cda263ef_8 : Rule :=
  ⟨"机关、企业事业单位应当", false, .actFulfill, "法定义务"⟩
theorem rule_1f90cda263ef_8 (e : Evidence) :
    review check_1f90cda263ef_8 e = .matched ↔ backed check_1f90cda263ef_8 e :=
  matched_iff check_1f90cda263ef_8 e
example : tests check_1f90cda263ef_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第八条（节选）　编制停车专项规划应当遵循以建设项目配建为主、独立建设为辅、道路停车泊位为补充的原则，
同一记录办理事项核对
-/
def check_097c51d32d21_8 : Rule :=
  ⟨"编制停车专项规划应当", false, .actFollow, "以建设项目配建为主、独立建设为辅、道路停车泊位为补充的原则"⟩
theorem rule_097c51d32d21_8 (e : Evidence) :
    review check_097c51d32d21_8 e = .matched ↔ backed check_097c51d32d21_8 e :=
  matched_iff check_097c51d32d21_8 e
example : tests check_097c51d32d21_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文节选
第四条（节选）　宣传、教育、文化、新闻等部门应当开展吸烟有害健康和公共场所禁止吸烟的宣传教育。
同一记录办理事项核对
-/
def check_b2e6a5198328_4 : Rule :=
  ⟨"宣传、教育、文化、新闻等部门应当", false, .actCarryOut, "吸烟有害健康和公共场所禁止吸烟的宣传教育"⟩
theorem rule_b2e6a5198328_4 (e : Evidence) :
    review check_b2e6a5198328_4 e = .matched ↔ backed check_b2e6a5198328_4 e :=
  matched_iff check_b2e6a5198328_4 e
example : tests check_b2e6a5198328_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第十三条（节选）　各级各类农村成人学校和培训机构，必须遵守有关法律、法规，
同一记录办理事项核对
-/
def check_90ac9de26bfd_13 : Rule :=
  ⟨"各级各类农村成人学校和培训机构，必须", false, .actObserve, "有关法律、法规"⟩
theorem rule_90ac9de26bfd_13 (e : Evidence) :
    review check_90ac9de26bfd_13 e = .matched ↔ backed check_90ac9de26bfd_13 e :=
  matched_iff check_90ac9de26bfd_13 e
example : tests check_90ac9de26bfd_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第三十一条（节选）　在建设项目施工中，对需要大量疏干排水的，建设单位应当采取回灌等减少疏干排水的措施，
同一记录办理事项核对
-/
def check_c423a8a4710f_31 : Rule :=
  ⟨"在建设项目施工中，对需要大量疏干排水的，建设单位应当", false, .actTake, "回灌等减少疏干排水的措施"⟩
theorem rule_c423a8a4710f_31 (e : Evidence) :
    review check_c423a8a4710f_31 e = .matched ↔ backed check_c423a8a4710f_31 e :=
  matched_iff check_c423a8a4710f_31 e
example : tests check_c423a8a4710f_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第三十五条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_c6e29f0666d5_35 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_c6e29f0666d5_35 (e : Evidence) :
    review check_c6e29f0666d5_35 e = .matched ↔ backed check_c6e29f0666d5_35 e :=
  matched_iff check_c6e29f0666d5_35 e
example : tests check_c6e29f0666d5_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第七条（节选）　城乡规划主管部门和其他有关部门应当听取回应公众意见，
同一记录办理事项核对
-/
def check_e171b07aa5df_7 : Rule :=
  ⟨"城乡规划主管部门和其他有关部门应当", false, .actHear, "回应公众意见"⟩
theorem rule_e171b07aa5df_7 (e : Evidence) :
    review check_e171b07aa5df_7 e = .matched ↔ backed check_e171b07aa5df_7 e :=
  matched_iff check_e171b07aa5df_7 e
example : tests check_e171b07aa5df_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第七十条（节选）　市园林绿化、水利、国土资源、城乡规划主管部门应当划定泉水直接补给区、泉水重点渗漏带、城市河道水库、城市山体保护生态控制红线，
同一记录办理事项核对
-/
def check_e171b07aa5df_70 : Rule :=
  ⟨"市园林绿化、水利、国土资源、城乡规划主管部门应当", false, .actDemarcate, "泉水直接补给区、泉水重点渗漏带、城市河道水库、城市山体保护生态控制红线"⟩
theorem rule_e171b07aa5df_70 (e : Evidence) :
    review check_e171b07aa5df_70 e = .matched ↔ backed check_e171b07aa5df_70 e :=
  matched_iff check_e171b07aa5df_70 e
example : tests check_e171b07aa5df_70 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第四条（节选）　城市供水应当遵循综合利用和节约用水的原则，
同一记录办理事项核对
-/
def check_9af1d8333214_4 : Rule :=
  ⟨"城市供水应当", false, .actFollow, "综合利用和节约用水的原则"⟩
theorem rule_9af1d8333214_4 (e : Evidence) :
    review check_9af1d8333214_4 e = .matched ↔ backed check_9af1d8333214_4 e :=
  matched_iff check_9af1d8333214_4 e
example : tests check_9af1d8333214_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第十九条（节选）　供水企业、二次供水单位应当配备专兼职管理人员，
同一记录办理事项核对
-/
def check_9af1d8333214_19 : Rule :=
  ⟨"供水企业、二次供水单位应当", false, .actEquip, "专兼职管理人员"⟩
theorem rule_9af1d8333214_19 (e : Evidence) :
    review check_9af1d8333214_19 e = .matched ↔ backed check_9af1d8333214_19 e :=
  matched_iff check_9af1d8333214_19 e
example : tests check_9af1d8333214_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第八条（节选）　新闻媒体应当开展有关大气污染防治法律法规和知识的宣传，
同一记录办理事项核对
-/
def check_c779bbecc27a_8 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "有关大气污染防治法律法规和知识的宣传"⟩
theorem rule_c779bbecc27a_8 (e : Evidence) :
    review check_c779bbecc27a_8 e = .matched ↔ backed check_c779bbecc27a_8 e :=
  matched_iff check_c779bbecc27a_8 e
example : tests check_c779bbecc27a_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第十九条（节选）　获得互联网宗教信息服务行政许可的互联网信息传播平台，应当落实网络实名制，
同一记录办理事项核对
-/
def check_4ffb1ac4cf33_19 : Rule :=
  ⟨"获得互联网宗教信息服务行政许可的互联网信息传播平台，应当", false, .actImplement, "网络实名制"⟩
theorem rule_4ffb1ac4cf33_19 (e : Evidence) :
    review check_4ffb1ac4cf33_19 e = .matched ↔ backed check_4ffb1ac4cf33_19 e :=
  matched_iff check_4ffb1ac4cf33_19 e
example : tests check_4ffb1ac4cf33_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第十六条（节选）　红十字会接受捐赠款物的处分情况和其他财产的使用、管理情况，应当接受同级审计部门的监督。
同一记录办理事项核对
-/
def check_f609506ae778_16 : Rule :=
  ⟨"红十字会接受捐赠款物的处分情况和其他财产的使用、管理情况，应当", false, .actUndergo, "同级审计部门的监督"⟩
theorem rule_f609506ae778_16 (e : Evidence) :
    review check_f609506ae778_16 e = .matched ↔ backed check_f609506ae778_16 e :=
  matched_iff check_f609506ae778_16 e
example : tests check_f609506ae778_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第二十四条（节选）　依附于城市道路的管（杆）线、交通安全设施、检查井盖和渠箱盖板等公共设施，应当设置明显标识；
同一记录办理事项核对
-/
def check_1d68ba7b3e30_24 : Rule :=
  ⟨"依附于城市道路的管（杆）线、交通安全设施、检查井盖和渠箱盖板等公共设施，应当", false, .actSetUp, "明显标识"⟩
theorem rule_1d68ba7b3e30_24 (e : Evidence) :
    review check_1d68ba7b3e30_24 e = .matched ↔ backed check_1d68ba7b3e30_24 e :=
  matched_iff check_1d68ba7b3e30_24 e
example : tests check_1d68ba7b3e30_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第三十九条（节选）　需要穿越城市道路基础及基础以下部分进行施工作业的，建设单位应当制定市政设施保护方案，
同一记录办理事项核对
-/
def check_1d68ba7b3e30_39 : Rule :=
  ⟨"需要穿越城市道路基础及基础以下部分进行施工作业的，建设单位应当", false, .actMake, "市政设施保护方案"⟩
theorem rule_1d68ba7b3e30_39 (e : Evidence) :
    review check_1d68ba7b3e30_39 e = .matched ↔ backed check_1d68ba7b3e30_39 e :=
  matched_iff check_1d68ba7b3e30_39 e
example : tests check_1d68ba7b3e30_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第二十九条（节选）　新闻媒体应当开展志愿服务的公益性宣传。
同一记录办理事项核对
-/
def check_11dc18d790f9_29 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "志愿服务的公益性宣传"⟩
theorem rule_11dc18d790f9_29 (e : Evidence) :
    review check_11dc18d790f9_29 e = .matched ↔ backed check_11dc18d790f9_29 e :=
  matched_iff check_11dc18d790f9_29 e
example : tests check_11dc18d790f9_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第四十条（节选）　经登记的房屋发生灭失或者房屋所有权人放弃所有权的，房屋所有权人应当申请房屋所有权注销登记。
同一记录办理事项核对
-/
def check_94a182d77e32_40 : Rule :=
  ⟨"经登记的房屋发生灭失或者房屋所有权人放弃所有权的，房屋所有权人应当", false, .actApplyFor, "房屋所有权注销登记"⟩
theorem rule_94a182d77e32_40 (e : Evidence) :
    review check_94a182d77e32_40 e = .matched ↔ backed check_94a182d77e32_40 e :=
  matched_iff check_94a182d77e32_40 e
example : tests check_94a182d77e32_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第十七条（节选）　养犬人申请办理年度登记，应当提交养犬登记证、犬只免疫证明，
同一记录办理事项核对
-/
def check_d8558067ceb3_17 : Rule :=
  ⟨"养犬人申请办理年度登记，应当", false, .actSubmit, "养犬登记证、犬只免疫证明"⟩
theorem rule_d8558067ceb3_17 (e : Evidence) :
    review check_d8558067ceb3_17 e = .matched ↔ backed check_d8558067ceb3_17 e :=
  matched_iff check_d8558067ceb3_17 e
example : tests check_d8558067ceb3_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第二十五条（节选）　重大节日或者举办大型活动期间，市、区县人民政府或者经其授权的部门可以划定临时禁止携犬进入的区域和时间，
同一记录可选事项核对
-/
def check_d8558067ceb3_25 : Rule :=
  ⟨"重大节日或者举办大型活动期间，市、区县人民政府或者经其授权的部门可以", true, .actDemarcate, "临时禁止携犬进入的区域和时间"⟩
theorem rule_d8558067ceb3_25 (e : Evidence) :
    review check_d8558067ceb3_25 e = .matched ↔ backed check_d8558067ceb3_25 e :=
  matched_iff check_d8558067ceb3_25 e
example : tests check_d8558067ceb3_25 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第五条（节选）　村民委员会、居民委员会、企事业单位和其他社会组织，应当履行社会责任，
同一记录办理事项核对
-/
def check_4a785150e67e_5 : Rule :=
  ⟨"村民委员会、居民委员会、企事业单位和其他社会组织，应当", false, .actFulfill, "社会责任"⟩
theorem rule_4a785150e67e_5 (e : Evidence) :
    review check_4a785150e67e_5 e = .matched ↔ backed check_4a785150e67e_5 e :=
  matched_iff check_4a785150e67e_5 e
example : tests check_4a785150e67e_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第六条（节选）　旅游者、旅游经营者和旅游从业人员应当遵守文明旅游公约，
同一记录办理事项核对
-/
def check_ea6bed7598ef_6 : Rule :=
  ⟨"旅游者、旅游经营者和旅游从业人员应当", false, .actObserve, "文明旅游公约"⟩
theorem rule_ea6bed7598ef_6 (e : Evidence) :
    review check_ea6bed7598ef_6 e = .matched ↔ backed check_ea6bed7598ef_6 e :=
  matched_iff check_ea6bed7598ef_6 e
example : tests check_ea6bed7598ef_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第二十一条（节选）　市、区县人民政府应当完善提升乡村旅游基础设施、公共服务设施和休闲配套设施建设，
同一记录办理事项核对
-/
def check_ea6bed7598ef_21 : Rule :=
  ⟨"市、区县人民政府应当", false, .actImprove, "提升乡村旅游基础设施、公共服务设施和休闲配套设施建设"⟩
theorem rule_ea6bed7598ef_21 (e : Evidence) :
    review check_ea6bed7598ef_21 e = .matched ↔ backed check_ea6bed7598ef_21 e :=
  matched_iff check_ea6bed7598ef_21 e
example : tests check_ea6bed7598ef_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第九条（节选）　业主委托电梯安装企业作为建设单位，由电梯安装企业投资持有电梯产权的，可以采取自愿申请、免费安装、有偿使用模式进行。
同一记录可选事项核对
-/
def check_42993a6cb260_9 : Rule :=
  ⟨"业主委托电梯安装企业作为建设单位，由电梯安装企业投资持有电梯产权的，可以", true, .actTake, "自愿申请、免费安装、有偿使用模式进行"⟩
theorem rule_42993a6cb260_9 (e : Evidence) :
    review check_42993a6cb260_9 e = .matched ↔ backed check_42993a6cb260_9 e :=
  matched_iff check_42993a6cb260_9 e
example : tests check_42993a6cb260_9 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第十三条（节选）　市、区县人民政府应当组织气象主管机构和有关部门，
同一记录办理事项核对
-/
def check_556720ee47d8_13 : Rule :=
  ⟨"市、区县人民政府应当", false, .actOrganize, "气象主管机构和有关部门"⟩
theorem rule_556720ee47d8_13 (e : Evidence) :
    review check_556720ee47d8_13 e = .matched ↔ backed check_556720ee47d8_13 e :=
  matched_iff check_556720ee47d8_13 e
example : tests check_556720ee47d8_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第十五条（节选）　市、区县人民政府应当组织气象主管机构和相关部门，
同一记录办理事项核对
-/
def check_556720ee47d8_15 : Rule :=
  ⟨"市、区县人民政府应当", false, .actOrganize, "气象主管机构和相关部门"⟩
theorem rule_556720ee47d8_15 (e : Evidence) :
    review check_556720ee47d8_15 e = .matched ↔ backed check_556720ee47d8_15 e :=
  matched_iff check_556720ee47d8_15 e
example : tests check_556720ee47d8_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第十四条（节选）　依法应当编制水土保持方案的生产建设项目，
同一记录办理事项核对
-/
def check_3c9b7394c1ce_14 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目"⟩
theorem rule_3c9b7394c1ce_14 (e : Evidence) :
    review check_3c9b7394c1ce_14 e = .matched ↔ backed check_3c9b7394c1ce_14 e :=
  matched_iff check_3c9b7394c1ce_14 e
example : tests check_3c9b7394c1ce_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第二十九条（节选）　城市管理部门应当完善生活垃圾分类收集和运输体系，
同一记录办理事项核对
-/
def check_5792722dfe78_29 : Rule :=
  ⟨"城市管理部门应当", false, .actImprove, "生活垃圾分类收集和运输体系"⟩
theorem rule_5792722dfe78_29 (e : Evidence) :
    review check_5792722dfe78_29 e = .matched ↔ backed check_5792722dfe78_29 e :=
  matched_iff check_5792722dfe78_29 e
example : tests check_5792722dfe78_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第十八条（节选）　国家机关、人民团体、企业事业单位和其他组织等应当开展法治宣传教育，
同一记录办理事项核对
-/
def check_dab875d950e5_18 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他组织等应当", false, .actCarryOut, "法治宣传教育"⟩
theorem rule_dab875d950e5_18 (e : Evidence) :
    review check_dab875d950e5_18 e = .matched ↔ backed check_dab875d950e5_18 e :=
  matched_iff check_dab875d950e5_18 e
example : tests check_dab875d950e5_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第二十五条（节选）　各级人民政府和有关部门、社会团体、企业事业单位，应当执行《山东省安置帮教刑满释放和解除劳动教养人员的若干规定》，
同一记录办理事项核对
-/
def check_fae13ab59e26_25 : Rule :=
  ⟨"各级人民政府和有关部门、社会团体、企业事业单位，应当", false, .actExecute, "《山东省安置帮教刑满释放和解除劳动教养人员的若干规定》"⟩
theorem rule_fae13ab59e26_25 (e : Evidence) :
    review check_fae13ab59e26_25 e = .matched ↔ backed check_fae13ab59e26_25 e :=
  matched_iff check_fae13ab59e26_25 e
example : tests check_fae13ab59e26_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第二十九条（节选）　绩效考核物质奖励应当发放到个人。
同一记录办理事项核对
-/
def check_183554a0a20c_29 : Rule :=
  ⟨"绩效考核物质奖励应当", false, .actDistribute, "到个人"⟩
theorem rule_183554a0a20c_29 (e : Evidence) :
    review check_183554a0a20c_29 e = .matched ↔ backed check_183554a0a20c_29 e :=
  matched_iff check_183554a0a20c_29 e
example : tests check_183554a0a20c_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第四十六条（节选）　市、区县人民政府应当落实林长制联席会议制度，
同一记录办理事项核对
-/
def check_d875caf8823f_46 : Rule :=
  ⟨"市、区县人民政府应当", false, .actImplement, "林长制联席会议制度"⟩
theorem rule_d875caf8823f_46 (e : Evidence) :
    review check_d875caf8823f_46 e = .matched ↔ backed check_d875caf8823f_46 e :=
  matched_iff check_d875caf8823f_46 e
example : tests check_d875caf8823f_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第三条（节选）　行政审批与监督管理协同联动工作应当遵循权责一致、分工明确，
同一记录办理事项核对
-/
def check_a9954c042f91_3 : Rule :=
  ⟨"行政审批与监督管理协同联动工作应当", false, .actFollow, "权责一致、分工明确"⟩
theorem rule_a9954c042f91_3 (e : Evidence) :
    review check_a9954c042f91_3 e = .matched ↔ backed check_a9954c042f91_3 e :=
  matched_iff check_a9954c042f91_3 e
example : tests check_a9954c042f91_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第七条（节选）　行政村应当建立文件材料立卷归档制度。
同一记录办理事项核对
-/
def check_3e43724c290b_7 : Rule :=
  ⟨"行政村应当", false, .actBuild, "文件材料立卷归档制度"⟩
theorem rule_3e43724c290b_7 (e : Evidence) :
    review check_3e43724c290b_7 e = .matched ↔ backed check_3e43724c290b_7 e :=
  matched_iff check_3e43724c290b_7 e
example : tests check_3e43724c290b_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第十三条（节选）　行政村应当配备必需的档案装具或库房，
同一记录办理事项核对
-/
def check_3e43724c290b_13 : Rule :=
  ⟨"行政村应当", false, .actEquip, "必需的档案装具或库房"⟩
theorem rule_3e43724c290b_13 (e : Evidence) :
    review check_3e43724c290b_13 e = .matched ↔ backed check_3e43724c290b_13 e :=
  matched_iff check_3e43724c290b_13 e
example : tests check_3e43724c290b_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第三条（节选）　道路交通安全工作应当遵循以人为本、安全第一、依法管理、社会参与的原则，
同一记录办理事项核对
-/
def check_4e3e1f2a03cc_3 : Rule :=
  ⟨"道路交通安全工作应当", false, .actFollow, "以人为本、安全第一、依法管理、社会参与的原则"⟩
theorem rule_4e3e1f2a03cc_3 (e : Evidence) :
    review check_4e3e1f2a03cc_3 e = .matched ↔ backed check_4e3e1f2a03cc_3 e :=
  matched_iff check_4e3e1f2a03cc_3 e
example : tests check_4e3e1f2a03cc_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第五十七条（节选）　报刊、广播、电视、网络等新闻媒体，应当开展交通安全公益宣传。
同一记录办理事项核对
-/
def check_4e3e1f2a03cc_57 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体，应当", false, .actCarryOut, "交通安全公益宣传"⟩
theorem rule_4e3e1f2a03cc_57 (e : Evidence) :
    review check_4e3e1f2a03cc_57 e = .matched ↔ backed check_4e3e1f2a03cc_57 e :=
  matched_iff check_4e3e1f2a03cc_57 e
example : tests check_4e3e1f2a03cc_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第二十九条（节选）　高新区应当设立科技型中小企业技术创新资金、高新技术风险投资资金、高新技术项目投资担保资金、高新技术产业发展资金，
同一记录办理事项核对
-/
def check_83f3af86cb9d_29 : Rule :=
  ⟨"高新区应当", false, .actCreate, "科技型中小企业技术创新资金、高新技术风险投资资金、高新技术项目投资担保资金、高新技术产业发展资金"⟩
theorem rule_83f3af86cb9d_29 (e : Evidence) :
    review check_83f3af86cb9d_29 e = .matched ↔ backed check_83f3af86cb9d_29 e :=
  matched_iff check_83f3af86cb9d_29 e
example : tests check_83f3af86cb9d_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
