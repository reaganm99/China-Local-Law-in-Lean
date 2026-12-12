import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第十二条（节选）　公民应当遵守以下公共秩序行为规范：（一）有序参与公众活动，自觉排队，不高声喧哗；（二）乘坐公共交通工具主动为老年人、残障人、病人、孕妇及怀抱婴幼儿等人员让座；（三）使用共享交通工具在停车点有序停放，不丢弃、不毁坏；（四）爱护公物，不损坏、不涂污健身器材、灯箱标识、公共座椅、休闲亭廊等设施、设备；（五）爱护园林设施和花草树木，不攀花折枝、不毁坏草坪、绿地；（六）遵守城乡容貌管理规定，不在建筑物、构筑物内向外抛掷物品；（七）从事商业经营或者进行婚庆、祭祀、娱乐等活动，不影响他人正常工作、学习、生活；（八）爱护文物古迹、文化遗址、遗迹以及风景名胜区设施，不在禁止区域内拍照、摄像，不在景物设施上刻画涂污；（九）理性就医，尊重医护人员，通过合法途径解决医患纠纷。
清单义务适用
-/
def check_04fb399c6b68_12 : Rule := ⟨.duty, "公民应当遵守以下公共秩序行为规范：", ["有序参与公众活动，自觉排队，不高声喧哗", "乘坐公共交通工具主动为老年人、残障人、病人、孕妇及怀抱婴幼儿等人员让座", "使用共享交通工具在停车点有序停放，不丢弃、不毁坏", "爱护公物，不损坏、不涂污健身器材、灯箱标识、公共座椅、休闲亭廊等设施、设备", "爱护园林设施和花草树木，不攀花折枝、不毁坏草坪、绿地", "遵守城乡容貌管理规定，不在建筑物、构筑物内向外抛掷物品", "从事商业经营或者进行婚庆、祭祀、娱乐等活动，不影响他人正常工作、学习、生活", "爱护文物古迹、文化遗址、遗迹以及风景名胜区设施，不在禁止区域内拍照、摄像，不在景物设施上刻画涂污", "理性就医，尊重医护人员，通过合法途径解决医患纠纷"]⟩
theorem rule_04fb399c6b68_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_04fb399c6b68_12.items[k]? = some s) (a : eligible e s) :
    review check_04fb399c6b68_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_04fb399c6b68_12 e k s h a
example : tests check_04fb399c6b68_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第十四条（节选）　公民驾驶机动车应当遵守以下规定：（一）汽车驾驶人、乘坐人员按规定系安全带，摩托车驾驶人、乘坐人员按规定戴安全头盔；（二）服从交通指挥，按照交通信号指示通行，不越线占道，不随意停车、掉头、变道、穿插；（三）通过人行横道减速慢行，遇行人通行时停车让行，行经未设置交通信号的道路时，避让过路行人；（四）规范使用灯光、喇叭和通讯工具，在城区道路行驶或者会车时关闭远光灯，不在禁止鸣喇叭区域或者路段鸣喇叭，行驶时不使用手持电话；（五）让行执行任务的警车、消防车、救护车、工程救险车等特种车辆；（六）安全驾驶，养成良好驾驶习惯，摒弃驾驶陋习，不疲劳驾驶，不强行超车，不开斗气车，不将身体部位伸出车外，不向车外抛洒物品；（七）驾驶出租车执行服务规范，保持车内清洁卫生，不吸烟、不吃零食，不拒载、甩客或者故意绕行欺骗乘客。
清单义务适用
-/
def check_04fb399c6b68_14 : Rule := ⟨.duty, "公民驾驶机动车应当遵守以下规定：", ["汽车驾驶人、乘坐人员按规定系安全带，摩托车驾驶人、乘坐人员按规定戴安全头盔", "服从交通指挥，按照交通信号指示通行，不越线占道，不随意停车、掉头、变道、穿插", "通过人行横道减速慢行，遇行人通行时停车让行，行经未设置交通信号的道路时，避让过路行人", "规范使用灯光、喇叭和通讯工具，在城区道路行驶或者会车时关闭远光灯，不在禁止鸣喇叭区域或者路段鸣喇叭，行驶时不使用手持电话", "让行执行任务的警车、消防车、救护车、工程救险车等特种车辆", "安全驾驶，养成良好驾驶习惯，摒弃驾驶陋习，不疲劳驾驶，不强行超车，不开斗气车，不将身体部位伸出车外，不向车外抛洒物品", "驾驶出租车执行服务规范，保持车内清洁卫生，不吸烟、不吃零食，不拒载、甩客或者故意绕行欺骗乘客"]⟩
theorem rule_04fb399c6b68_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_04fb399c6b68_14.items[k]? = some s) (a : eligible e s) :
    review check_04fb399c6b68_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_04fb399c6b68_14 e k s h a
example : tests check_04fb399c6b68_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第十五条（节选）　公民驾驶非机动车应当遵守以下规定：（一）在非机动车道内行驶，未划定非机动车道的在道路右侧行驶，不逆行；（二）礼让行人，不违规载人载物，不在车行道上滞留或者任意穿行；（三）在规定区域内等候信号灯，不超越停车线，不闯红灯；（四）转弯前减速慢行，开启转向灯或者伸手示意；（五）停放车辆时不妨碍其他车辆、行人通行，不占用公交车站、盲道，不遮挡标识标志等。
清单义务适用
-/
def check_04fb399c6b68_15 : Rule := ⟨.duty, "公民驾驶非机动车应当遵守以下规定：", ["在非机动车道内行驶，未划定非机动车道的在道路右侧行驶，不逆行", "礼让行人，不违规载人载物，不在车行道上滞留或者任意穿行", "在规定区域内等候信号灯，不超越停车线，不闯红灯", "转弯前减速慢行，开启转向灯或者伸手示意", "停放车辆时不妨碍其他车辆、行人通行，不占用公交车站、盲道，不遮挡标识标志等"]⟩
theorem rule_04fb399c6b68_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_04fb399c6b68_15.items[k]? = some s) (a : eligible e s) :
    review check_04fb399c6b68_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_04fb399c6b68_15 e k s h a
example : tests check_04fb399c6b68_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第十六条（节选）　公民出行应当遵守以下交通安全规定：（一）行走人行道、人行横道，不随意横穿道路，不跨越、倚坐道路隔离设施；（二）按交通信号通行，不闯红灯，遇车辆礼让时，快速通过；（三）安全出行，不在车行道内拦乘车辆或者兜售、散发物品，不在交通路口、车行道内滞留阻碍交通；（四）乘坐交通工具不妨碍、不干扰驾驶员正常驾驶，不向车外抛洒物品；（五）抵制危险驾驶行为，不搭乘无驾驶证或者饮酒人员驾驶的车辆。
清单义务适用
-/
def check_04fb399c6b68_16 : Rule := ⟨.duty, "公民出行应当遵守以下交通安全规定：", ["行走人行道、人行横道，不随意横穿道路，不跨越、倚坐道路隔离设施", "按交通信号通行，不闯红灯，遇车辆礼让时，快速通过", "安全出行，不在车行道内拦乘车辆或者兜售、散发物品，不在交通路口、车行道内滞留阻碍交通", "乘坐交通工具不妨碍、不干扰驾驶员正常驾驶，不向车外抛洒物品", "抵制危险驾驶行为，不搭乘无驾驶证或者饮酒人员驾驶的车辆"]⟩
theorem rule_04fb399c6b68_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_04fb399c6b68_16.items[k]? = some s) (a : eligible e s) :
    review check_04fb399c6b68_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_04fb399c6b68_16 e k s h a
example : tests check_04fb399c6b68_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第二十条（节选）　市、县级人民政府住房和城乡建设部门或者有关主管部门在监督检查海绵城市建设时，可以采取下列措施：（一）进入被检查单位施工现场进行检查；（二）要求被检查单位提供有关海绵城市建设工程质量的文件和资料；（三）发现不按照海绵城市设计标准和规范进行施工，或者有工程质量问题的，责令改正。
清单许可适用
-/
def check_437c84a13893_20 : Rule := ⟨.option, "市、县级人民政府住房和城乡建设部门或者有关主管部门在监督检查海绵城市建设时，可以采取下列措施：", ["进入被检查单位施工现场进行检查", "要求被检查单位提供有关海绵城市建设工程质量的文件和资料", "发现不按照海绵城市设计标准和规范进行施工，或者有工程质量问题的，责令改正"]⟩
theorem rule_437c84a13893_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_437c84a13893_20.items[k]? = some s) (a : eligible e s) :
    review check_437c84a13893_20 e (k+1) = resolve .option (e.acted s) :=
  applicable check_437c84a13893_20 e k s h a
example : tests check_437c84a13893_20 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第二十条（节选）　红色文化遗址保护责任人应当建立安全保护责任制度，履行下列责任：（一）进行日常维护，保持红色文化遗址及其附属设施完整；（二）防火、防盗、防自然损害，防止安全事故发生；（三）发现红色文化遗址有安全隐患，及时消除并报告。
清单义务适用
-/
def check_7dbe70dc532a_20 : Rule := ⟨.duty, "红色文化遗址保护责任人应当建立安全保护责任制度，履行下列责任：", ["进行日常维护，保持红色文化遗址及其附属设施完整", "防火、防盗、防自然损害，防止安全事故发生", "发现红色文化遗址有安全隐患，及时消除并报告"]⟩
theorem rule_7dbe70dc532a_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_7dbe70dc532a_20.items[k]? = some s) (a : eligible e s) :
    review check_7dbe70dc532a_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7dbe70dc532a_20 e k s h a
example : tests check_7dbe70dc532a_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
