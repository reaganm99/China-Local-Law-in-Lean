import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第十五条（节选）　科技、财政、金融等相关部门应当完善财政支持、贷款贴息、质押融资等方面的政策措施，
同一记录办理事项核对
-/
def check_39923fbda589_15 : Rule :=
  ⟨"科技、财政、金融等相关部门应当", false, .actImprove, "财政支持、贷款贴息、质押融资等方面的政策措施"⟩
theorem rule_39923fbda589_15 (e : Evidence) :
    review check_39923fbda589_15 e = .matched ↔ backed check_39923fbda589_15 e :=
  matched_iff check_39923fbda589_15 e
example : tests check_39923fbda589_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第四十七条（节选）　市、县级人才工作综合主管部门应当建立人才诉求表达机制，
同一记录办理事项核对
-/
def check_39923fbda589_47 : Rule :=
  ⟨"市、县级人才工作综合主管部门应当", false, .actBuild, "人才诉求表达机制"⟩
theorem rule_39923fbda589_47 (e : Evidence) :
    review check_39923fbda589_47 e = .matched ↔ backed check_39923fbda589_47 e :=
  matched_iff check_39923fbda589_47 e
example : tests check_39923fbda589_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第六条（节选）　市、县（市、区）体育主管部门及其他有关部门应当开展经常性全民健身教育与宣传，
同一记录办理事项核对
-/
def check_538ab0144956_6 : Rule :=
  ⟨"市、县（市、区）体育主管部门及其他有关部门应当", false, .actCarryOut, "经常性全民健身教育与宣传"⟩
theorem rule_538ab0144956_6 (e : Evidence) :
    review check_538ab0144956_6 e = .matched ↔ backed check_538ab0144956_6 e :=
  matched_iff check_538ab0144956_6 e
example : tests check_538ab0144956_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文节选
第四条（节选）　教育、文化、卫生、新闻等单位应当开展公共场所禁止吸烟的宣传教育活动。
同一记录办理事项核对
-/
def check_454495fa6375_4 : Rule :=
  ⟨"教育、文化、卫生、新闻等单位应当", false, .actCarryOut, "公共场所禁止吸烟的宣传教育活动"⟩
theorem rule_454495fa6375_4 (e : Evidence) :
    review check_454495fa6375_4 e = .matched ↔ backed check_454495fa6375_4 e :=
  matched_iff check_454495fa6375_4 e
example : tests check_454495fa6375_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第三十一条（节选）　县（市、区）人民政府在重大节日、举办重大活动或者执行特殊任务期间，可以划定区域临时禁止携带犬只进入。
同一记录可选事项核对
-/
def check_f99258281e6d_31 : Rule :=
  ⟨"县（市、区）人民政府在重大节日、举办重大活动或者执行特殊任务期间，可以", true, .actDemarcate, "区域临时禁止携带犬只进入"⟩
theorem rule_f99258281e6d_31 (e : Evidence) :
    review check_f99258281e6d_31 e = .matched ↔ backed check_f99258281e6d_31 e :=
  matched_iff check_f99258281e6d_31 e
example : tests check_f99258281e6d_31 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第四条（节选）　再生资源回收利用应当遵循政府推动、市场运作、行业自律、社会参与的原则，
同一记录办理事项核对
-/
def check_ec3a1caf3f7f_4 : Rule :=
  ⟨"再生资源回收利用应当", false, .actFollow, "政府推动、市场运作、行业自律、社会参与的原则"⟩
theorem rule_ec3a1caf3f7f_4 (e : Evidence) :
    review check_ec3a1caf3f7f_4 e = .matched ↔ backed check_ec3a1caf3f7f_4 e :=
  matched_iff check_ec3a1caf3f7f_4 e
example : tests check_ec3a1caf3f7f_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》的基本原则，
同一记录办理事项核对
-/
def check_9c707c404940_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》的基本原则"⟩
theorem rule_9c707c404940_3 (e : Evidence) :
    review check_9c707c404940_3 e = .matched ↔ backed check_9c707c404940_3 e :=
  matched_iff check_9c707c404940_3 e
example : tests check_9c707c404940_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第十三条（节选）　市、县（市）城市更新部门或者工作机构应当建立城市更新项目库，
同一记录办理事项核对
-/
def check_f15c3b689913_13 : Rule :=
  ⟨"市、县（市）城市更新部门或者工作机构应当", false, .actBuild, "城市更新项目库"⟩
theorem rule_f15c3b689913_13 (e : Evidence) :
    review check_f15c3b689913_13 e = .matched ↔ backed check_f15c3b689913_13 e :=
  matched_iff check_f15c3b689913_13 e
example : tests check_f15c3b689913_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第十五条（节选）　对两库饮用水水源准保护区内已经建成投产的有严重污染的建设项目，有关县、区人民政府应当制定计划，
同一记录办理事项核对
-/
def check_4af2a121340d_15 : Rule :=
  ⟨"对两库饮用水水源准保护区内已经建成投产的有严重污染的建设项目，有关县、区人民政府应当", false, .actMake, "计划"⟩
theorem rule_4af2a121340d_15 (e : Evidence) :
    review check_4af2a121340d_15 e = .matched ↔ backed check_4af2a121340d_15 e :=
  matched_iff check_4af2a121340d_15 e
example : tests check_4af2a121340d_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第三十一条（节选）　古城应当完善停车及换乘设施建设，
同一记录办理事项核对
-/
def check_705e708effef_31 : Rule :=
  ⟨"古城应当", false, .actImprove, "停车及换乘设施建设"⟩
theorem rule_705e708effef_31 (e : Evidence) :
    review check_705e708effef_31 e = .matched ↔ backed check_705e708effef_31 e :=
  matched_iff check_705e708effef_31 e
example : tests check_705e708effef_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第二十六条（节选）　殡葬服务机构应当提供优质高效的服务，
同一记录办理事项核对
-/
def check_dca72305f2b7_26 : Rule :=
  ⟨"殡葬服务机构应当", false, .actSupply, "优质高效的服务"⟩
theorem rule_dca72305f2b7_26 (e : Evidence) :
    review check_dca72305f2b7_26 e = .matched ↔ backed check_dca72305f2b7_26 e :=
  matched_iff check_dca72305f2b7_26 e
example : tests check_dca72305f2b7_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第二十七条（节选）　进入滹沱河水域的游乐船、漂流船艇(筏)应当配备安全救生器具和垃圾、污液专用收集箱；
同一记录办理事项核对
-/
def check_63307f983d56_27 : Rule :=
  ⟨"进入滹沱河水域的游乐船、漂流船艇(筏)应当", false, .actEquip, "安全救生器具和垃圾、污液专用收集箱"⟩
theorem rule_63307f983d56_27 (e : Evidence) :
    review check_63307f983d56_27 e = .matched ↔ backed check_63307f983d56_27 e :=
  matched_iff check_63307f983d56_27 e
example : tests check_63307f983d56_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第三十三条（节选）　在滹沱河管理范围内活动的组织和个人，应当遵守文明行为规范，
同一记录办理事项核对
-/
def check_63307f983d56_33 : Rule :=
  ⟨"在滹沱河管理范围内活动的组织和个人，应当", false, .actObserve, "文明行为规范"⟩
theorem rule_63307f983d56_33 (e : Evidence) :
    review check_63307f983d56_33 e = .matched ↔ backed check_63307f983d56_33 e :=
  matched_iff check_63307f983d56_33 e
example : tests check_63307f983d56_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第十二条（节选）　国家机关、企业事业单位以及其他组织,应当建立健全爱国卫生工作组织体系和工作机制,明确责任分工,接受所在地爱卫会的指导和监督,积极参与爱国卫生活动。
同一记录办理事项核对
-/
def check_b79d3df4ead1_12 : Rule :=
  ⟨"国家机关、企业事业单位以及其他组织,应当", false, .actBuildAndImprove, "爱国卫生工作组织体系和工作机制,明确责任分工,接受所在地爱卫会的指导和监督,积极参与爱国卫生活动"⟩
theorem rule_b79d3df4ead1_12 (e : Evidence) :
    review check_b79d3df4ead1_12 e = .matched ↔ backed check_b79d3df4ead1_12 e :=
  matched_iff check_b79d3df4ead1_12 e
example : tests check_b79d3df4ead1_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第五条（节选）　生活垃圾分类管理应当遵循政府推动、全民参与、城乡统筹、属地负责、因地制宜、简便易行的原则，
同一记录办理事项核对
-/
def check_675c1008128c_5 : Rule :=
  ⟨"生活垃圾分类管理应当", false, .actFollow, "政府推动、全民参与、城乡统筹、属地负责、因地制宜、简便易行的原则"⟩
theorem rule_675c1008128c_5 (e : Evidence) :
    review check_675c1008128c_5 e = .matched ↔ backed check_675c1008128c_5 e :=
  matched_iff check_675c1008128c_5 e
example : tests check_675c1008128c_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第七条（节选）　市城市管理部门是本市生活垃圾分类管理的主管部门，县（市、区）人民政府应当明确本辖区生活垃圾分类管理的主管部门（以下统称生活垃圾分类主管部门）。
同一记录办理事项核对
-/
def check_675c1008128c_7 : Rule :=
  ⟨"市城市管理部门是本市生活垃圾分类管理的主管部门，县（市、区）人民政府应当", false, .actSpecify, "本辖区生活垃圾分类管理的主管部门（以下统称生活垃圾分类主管部门）"⟩
theorem rule_675c1008128c_7 (e : Evidence) :
    review check_675c1008128c_7 e = .matched ↔ backed check_675c1008128c_7 e :=
  matched_iff check_675c1008128c_7 e
example : tests check_675c1008128c_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第四十二条（节选）　报刊、广播、电视、网络等各类媒体应当开展生活垃圾分类管理的公益宣传，
同一记录办理事项核对
-/
def check_675c1008128c_42 : Rule :=
  ⟨"报刊、广播、电视、网络等各类媒体应当", false, .actCarryOut, "生活垃圾分类管理的公益宣传"⟩
theorem rule_675c1008128c_42 (e : Evidence) :
    review check_675c1008128c_42 e = .matched ↔ backed check_675c1008128c_42 e :=
  matched_iff check_675c1008128c_42 e
example : tests check_675c1008128c_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第三条（节选）　高新区应当落实新发展理念，
同一记录办理事项核对
-/
def check_cddf7c614ada_3 : Rule :=
  ⟨"高新区应当", false, .actImplement, "新发展理念"⟩
theorem rule_cddf7c614ada_3 (e : Evidence) :
    review check_cddf7c614ada_3 e = .matched ↔ backed check_cddf7c614ada_3 e :=
  matched_iff check_cddf7c614ada_3 e
example : tests check_cddf7c614ada_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
