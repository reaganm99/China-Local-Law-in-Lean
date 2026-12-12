import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第十条（节选）　学校的举办者应当提供符合安全标准的校舍、场地以及其他教育教学和生活设施。
同一记录办理事项核对
-/
def check_77ce52110c66_10 : Rule :=
  ⟨"学校的举办者应当", false, .actSupply, "符合安全标准的校舍、场地以及其他教育教学和生活设施"⟩
theorem rule_77ce52110c66_10 (e : Evidence) :
    review check_77ce52110c66_10 e = .matched ↔ backed check_77ce52110c66_10 e :=
  matched_iff check_77ce52110c66_10 e
example : tests check_77ce52110c66_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第三条（节选）　全民健身应当遵循政府主导、社会参与、单位支持、共建共享的原则,坚持以人民身心健康为中心，
同一记录办理事项核对
-/
def check_4e84499d2e10_3 : Rule :=
  ⟨"全民健身应当", false, .actFollow, "政府主导、社会参与、单位支持、共建共享的原则,坚持以人民身心健康为中心"⟩
theorem rule_4e84499d2e10_3 (e : Evidence) :
    review check_4e84499d2e10_3 e = .matched ↔ backed check_4e84499d2e10_3 e :=
  matched_iff check_4e84499d2e10_3 e
example : tests check_4e84499d2e10_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文节选
第十二条（节选）　禁止吸烟的公共场所所在单位应当设立检查员。
同一记录办理事项核对
-/
def check_ba9a56074b51_12 : Rule :=
  ⟨"禁止吸烟的公共场所所在单位应当", false, .actCreate, "检查员"⟩
theorem rule_ba9a56074b51_12 (e : Evidence) :
    review check_ba9a56074b51_12 e = .matched ↔ backed check_ba9a56074b51_12 e :=
  matched_iff check_ba9a56074b51_12 e
example : tests check_ba9a56074b51_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第九条（节选）　公共消火栓、消防车取水设施应当设置统一明显的标志。
同一记录办理事项核对
-/
def check_4396f13557cf_9 : Rule :=
  ⟨"公共消火栓、消防车取水设施应当", false, .actSetUp, "统一明显的标志"⟩
theorem rule_4396f13557cf_9 (e : Evidence) :
    review check_4396f13557cf_9 e = .matched ↔ backed check_4396f13557cf_9 e :=
  matched_iff check_4396f13557cf_9 e
example : tests check_4396f13557cf_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第二十条（节选）　地下管线工程施工时，建设单位应当采取地下管线安全保护措施，
同一记录办理事项核对
-/
def check_42b2fb308f78_20 : Rule :=
  ⟨"地下管线工程施工时，建设单位应当", false, .actTake, "地下管线安全保护措施"⟩
theorem rule_42b2fb308f78_20 (e : Evidence) :
    review check_42b2fb308f78_20 e = .matched ↔ backed check_42b2fb308f78_20 e :=
  matched_iff check_42b2fb308f78_20 e
example : tests check_42b2fb308f78_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第十条（节选）　城市供水工程的勘察、设计、施工、监理应当遵守国家有关技术标准和规范，
同一记录办理事项核对
-/
def check_148f56f02fb0_10 : Rule :=
  ⟨"城市供水工程的勘察、设计、施工、监理应当", false, .actObserve, "国家有关技术标准和规范"⟩
theorem rule_148f56f02fb0_10 (e : Evidence) :
    review check_148f56f02fb0_10 e = .matched ↔ backed check_148f56f02fb0_10 e :=
  matched_iff check_148f56f02fb0_10 e
example : tests check_148f56f02fb0_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第三条（节选）　学生校外就餐休息场所的从业人员应当遵守有关法律、法规的规定,尊重各民族的风俗习惯。
同一记录办理事项核对
-/
def check_d3559e3e08d8_3 : Rule :=
  ⟨"学生校外就餐休息场所的从业人员应当", false, .actObserve, "有关法律、法规的规定,尊重各民族的风俗习惯"⟩
theorem rule_d3559e3e08d8_3 (e : Evidence) :
    review check_d3559e3e08d8_3 e = .matched ↔ backed check_d3559e3e08d8_3 e :=
  matched_iff check_d3559e3e08d8_3 e
example : tests check_d3559e3e08d8_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第十五条（节选）　社区居民委员会、村民委员会、物业服务企业等组织应当接受城市管理部门的监督、指导，
同一记录办理事项核对
-/
def check_254ddd4837d0_15 : Rule :=
  ⟨"社区居民委员会、村民委员会、物业服务企业等组织应当", false, .actUndergo, "城市管理部门的监督、指导"⟩
theorem rule_254ddd4837d0_15 (e : Evidence) :
    review check_254ddd4837d0_15 e = .matched ↔ backed check_254ddd4837d0_15 e :=
  matched_iff check_254ddd4837d0_15 e
example : tests check_254ddd4837d0_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第十四条（节选）　出租房屋的所有权人在办理他项权利登记时，应当提交房屋租赁登记备案证明。
同一记录办理事项核对
-/
def check_a5bef903a226_14 : Rule :=
  ⟨"出租房屋的所有权人在办理他项权利登记时，应当", false, .actSubmit, "房屋租赁登记备案证明"⟩
theorem rule_a5bef903a226_14 (e : Evidence) :
    review check_a5bef903a226_14 e = .matched ↔ backed check_a5bef903a226_14 e :=
  matched_iff check_a5bef903a226_14 e
example : tests check_a5bef903a226_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第七条（节选）　市、县（市）人民政府及其自然资源部门组织编制的国土空间总体规划和详细规划，应当落实海绵城市建设有关要求。
同一记录办理事项核对
-/
def check_3d73bede9706_7 : Rule :=
  ⟨"市、县（市）人民政府及其自然资源部门组织编制的国土空间总体规划和详细规划，应当", false, .actImplement, "海绵城市建设有关要求"⟩
theorem rule_3d73bede9706_7 (e : Evidence) :
    review check_3d73bede9706_7 e = .matched ↔ backed check_3d73bede9706_7 e :=
  matched_iff check_3d73bede9706_7 e
example : tests check_3d73bede9706_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第十二条（节选）　建设项目的项目建议书、可行性研究报告等应当明确海绵城市建设内容和指标要求。
同一记录办理事项核对
-/
def check_3d73bede9706_12 : Rule :=
  ⟨"建设项目的项目建议书、可行性研究报告等应当", false, .actSpecify, "海绵城市建设内容和指标要求"⟩
theorem rule_3d73bede9706_12 (e : Evidence) :
    review check_3d73bede9706_12 e = .matched ↔ backed check_3d73bede9706_12 e :=
  matched_iff check_3d73bede9706_12 e
example : tests check_3d73bede9706_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第十六条（节选）　建设单位申请房屋预售许可证、房屋所有权初始登记时，应当提交物业服务用房、配套设施坐落位置、面积，
同一记录办理事项核对
-/
def check_c722dd296872_16 : Rule :=
  ⟨"建设单位申请房屋预售许可证、房屋所有权初始登记时，应当", false, .actSubmit, "物业服务用房、配套设施坐落位置、面积"⟩
theorem rule_c722dd296872_16 (e : Evidence) :
    review check_c722dd296872_16 e = .matched ↔ backed check_c722dd296872_16 e :=
  matched_iff check_c722dd296872_16 e
example : tests check_c722dd296872_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第四十五条（节选）　物业服务收费应当遵循合理、公开以及费用与服务水平相适应的原则，
同一记录办理事项核对
-/
def check_c722dd296872_45 : Rule :=
  ⟨"物业服务收费应当", false, .actFollow, "合理、公开以及费用与服务水平相适应的原则"⟩
theorem rule_c722dd296872_45 (e : Evidence) :
    review check_c722dd296872_45 e = .matched ↔ backed check_c722dd296872_45 e :=
  matched_iff check_c722dd296872_45 e
example : tests check_c722dd296872_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第二十九条（节选）　行政执法主体应当接受人民群众、社会团体、新闻舆论对行政执法活动的监督。
同一记录办理事项核对
-/
def check_2ce60144cea6_29 : Rule :=
  ⟨"行政执法主体应当", false, .actUndergo, "人民群众、社会团体、新闻舆论对行政执法活动的监督"⟩
theorem rule_2ce60144cea6_29 (e : Evidence) :
    review check_2ce60144cea6_29 e = .matched ↔ backed check_2ce60144cea6_29 e :=
  matched_iff check_2ce60144cea6_29 e
example : tests check_2ce60144cea6_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
