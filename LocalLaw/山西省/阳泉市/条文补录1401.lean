import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第三条（节选）　农村自建房屋质量管理应当坚持科学规划、先批后建、节约用地、保护生态、安全适用、标准控制、属地监管、行业指导的原则。
并列原则核对
-/
def check_853157b2be41_3 : Rule := ⟨.principles, "农村自建房屋质量管理", "坚持", "科学规划", ["先批后建", "节约用地", "保护生态", "安全适用", "标准控制", "属地监管", "行业指导"]⟩
theorem rule_853157b2be41_3 (e : Evidence) :
    review check_853157b2be41_3 e = .unmet ↔ gap check_853157b2be41_3 e :=
  gap_iff check_853157b2be41_3 e
example : tests check_853157b2be41_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第九条（节选）　农村宅基地审批和自建房屋规划审批应当符合村庄和集镇规划。
规划方案核对
-/
def check_853157b2be41_9 : Rule := ⟨.planning, "农村宅基地审批和自建房屋规划审批", "符合", "村庄和集镇规划", []⟩
theorem rule_853157b2be41_9 (e : Evidence) :
    review check_853157b2be41_9 e = .unmet ↔ gap check_853157b2be41_9 e :=
  gap_iff check_853157b2be41_9 e
example : tests check_853157b2be41_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第三条（节选）　城市供水和节约用水工作应当遵循统一规划、安全高效、综合利用、节水优先的原则，
并列原则核对
-/
def check_f00cbfab531b_3 : Rule := ⟨.principles, "城市供水和节约用水工作", "遵循", "统一规划", ["安全高效", "综合利用", "节水优先"]⟩
theorem rule_f00cbfab531b_3 (e : Evidence) :
    review check_f00cbfab531b_3 e = .unmet ↔ gap check_f00cbfab531b_3 e :=
  gap_iff check_f00cbfab531b_3 e
example : tests check_f00cbfab531b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第十九条（节选）　煤矸石综合利用应当符合国家生态环境保护相关规定。
规定要求核对
-/
def check_e7df511470a1_19 : Rule := ⟨.provisions, "煤矸石综合利用", "符合", "国家生态环境保护相关规定", []⟩
theorem rule_e7df511470a1_19 (e : Evidence) :
    review check_e7df511470a1_19 e = .unmet ↔ gap check_e7df511470a1_19 e :=
  gap_iff check_e7df511470a1_19 e
example : tests check_e7df511470a1_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第十二条（节选）　申请用于道路测试、示范应用和示范运营活动的乘用车、商用车辆、特种车辆等智能网联汽车，应当符合国家强制性标准和安全技术检验、设计运行条件相关要求。
规定要求核对
-/
def check_682d85304e29_12 : Rule := ⟨.provisions, "申请用于道路测试、示范应用和示范运营活动的乘用车、商用车辆、特种车辆等智能网联汽车，", "符合", "国家强制性标准和安全技术检验、设计运行条件相关要求", []⟩
theorem rule_682d85304e29_12 (e : Evidence) :
    review check_682d85304e29_12 e = .unmet ↔ gap check_682d85304e29_12 e :=
  gap_iff check_682d85304e29_12 e
example : tests check_682d85304e29_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第十七条（节选）　农村公厕、户厕建设应当符合无害化标准。
标准规范核对
-/
def check_3ae52e018cc5_17 : Rule := ⟨.technical, "农村公厕、户厕建设", "符合", "无害化标准", []⟩
theorem rule_3ae52e018cc5_17 (e : Evidence) :
    review check_3ae52e018cc5_17 e = .unmet ↔ gap check_3ae52e018cc5_17 e :=
  gap_iff check_3ae52e018cc5_17 e
example : tests check_3ae52e018cc5_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第四条（节选）　电动自行车管理应当遵循依法管理、高效便民、保障安全、协同共治的原则。
并列原则核对
-/
def check_6d4f4192b9b5_4 : Rule := ⟨.principles, "电动自行车管理", "遵循", "依法管理", ["高效便民", "保障安全", "协同共治"]⟩
theorem rule_6d4f4192b9b5_4 (e : Evidence) :
    review check_6d4f4192b9b5_4 e = .unmet ↔ gap check_6d4f4192b9b5_4 e :=
  gap_iff check_6d4f4192b9b5_4 e
example : tests check_6d4f4192b9b5_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第十条（节选）　生产、销售的电动自行车充电器、蓄电池、电动机等配件，以及生产、销售的安全头盔，应当符合相关国家标准的安全要求。
规定要求核对
-/
def check_6d4f4192b9b5_10 : Rule := ⟨.provisions, "生产、销售的电动自行车充电器、蓄电池、电动机等配件，以及生产、销售的安全头盔，", "符合", "相关国家标准的安全要求", []⟩
theorem rule_6d4f4192b9b5_10 (e : Evidence) :
    review check_6d4f4192b9b5_10 e = .unmet ↔ gap check_6d4f4192b9b5_10 e :=
  gap_iff check_6d4f4192b9b5_10 e
example : tests check_6d4f4192b9b5_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第三十一条（节选）　充电设施的设置，应当符合用电安全和消防安全要求，
规定要求核对
-/
def check_6d4f4192b9b5_31 : Rule := ⟨.provisions, "充电设施的设置，", "符合", "用电安全和消防安全要求", []⟩
theorem rule_6d4f4192b9b5_31 (e : Evidence) :
    review check_6d4f4192b9b5_31 e = .unmet ↔ gap check_6d4f4192b9b5_31 e :=
  gap_iff check_6d4f4192b9b5_31 e
example : tests check_6d4f4192b9b5_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第三条（节选）　红色文化资源保护传承应当坚持依法保护、科学管理、合理利用、教育引导、永续传承的原则。
并列原则核对
-/
def check_c71f2b232db9_3 : Rule := ⟨.principles, "红色文化资源保护传承", "坚持", "依法保护", ["科学管理", "合理利用", "教育引导", "永续传承"]⟩
theorem rule_c71f2b232db9_3 (e : Evidence) :
    review check_c71f2b232db9_3 e = .unmet ↔ gap check_c71f2b232db9_3 e :=
  gap_iff check_c71f2b232db9_3 e
example : tests check_c71f2b232db9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第六条（节选）　新建、改建、扩建城乡集中供热工程，应当符合城乡集中供热专项规划的要求，
规划方案核对
-/
def check_574e8e95fe28_6 : Rule := ⟨.planning, "新建、改建、扩建城乡集中供热工程，", "符合", "城乡集中供热专项规划的要求", []⟩
theorem rule_574e8e95fe28_6 (e : Evidence) :
    review check_574e8e95fe28_6 e = .unmet ↔ gap check_574e8e95fe28_6 e :=
  gap_iff check_574e8e95fe28_6 e
example : tests check_574e8e95fe28_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第十条（节选）　评审工作应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_3fc70492ab2d_10 : Rule := ⟨.principles, "评审工作", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_3fc70492ab2d_10 (e : Evidence) :
    review check_3fc70492ab2d_10 e = .unmet ↔ gap check_3fc70492ab2d_10 e :=
  gap_iff check_3fc70492ab2d_10 e
example : tests check_3fc70492ab2d_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
