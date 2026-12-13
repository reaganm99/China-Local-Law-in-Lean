import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第十九条（节选）　古茶树的利用，鼓励和支持下列行为：（一）开展地理标志产品保护，注册地理标志证明商标；（二）投资参与古茶树保护和进行科学研究；（三）投资建设古茶树种质资源库、种质繁育基地、茶叶庄园、茶农专业合作社；（四）开展古茶树利用交流合作，挖掘古茶树历史文化，打造古茶树景观和品牌；（五）开发拥有自主知识产权的古茶树产品品牌，合理开发古茶树资源，培育古茶树资源利用产业链，提升产品市场竞争力。
按项核对政策支持
-/
def check_b9e8f28ef4ae_19 : Rule :=
  ⟨"古茶树的利用，鼓励和支持下列行为：", .support, ["开展地理标志产品保护，注册地理标志证明商标", "投资参与古茶树保护和进行科学研究", "投资建设古茶树种质资源库、种质繁育基地、茶叶庄园、茶农专业合作社", "开展古茶树利用交流合作，挖掘古茶树历史文化，打造古茶树景观和品牌", "开发拥有自主知识产权的古茶树产品品牌，合理开发古茶树资源，培育古茶树资源利用产业链，提升产品市场竞争力"]⟩
theorem rule_b9e8f28ef4ae_19 (i : Nat) (e : Evidence) :
    review check_b9e8f28ef4ae_19 i e = positive check_b9e8f28ef4ae_19.mode ↔
    e.scope check_b9e8f28ef4ae_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b9e8f28ef4ae_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b9e8f28ef4ae_19 i e
example : tests check_b9e8f28ef4ae_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第九条（节选）　倡导、遵守下列公共秩序文明行为规范：（一）爱护公共设施，不毁坏、擅自占用市政公共设施；（二）爱护公共花草树木，不践踏草坪绿地，不攀折树木、私自采摘公共场所花果；（三）在公共场所着装整洁，言行举止得体，服从管理、自觉排队，不喧哗、争吵、谩骂；（四）在公共场所开展娱乐、集会、健身、宣传等活动时选择合理时间、地点、路线及方式，使用音响、乐器等设备合理控制音量，不影响他人正常学习、工作和生活；（五）使用无人机等智能设备时，应当符合相关管理规定；（六）邻里之间应当互敬互让、互帮互助、和谐相处，公共事务群策群力；（七）发生矛盾纠纷时心平气和协商解决，协商不成的通过合法途径解决。
按项核对政策支持
-/
def check_3a5fdf284e94_9 : Rule :=
  ⟨"倡导、遵守下列公共秩序文明行为规范：", .support, ["爱护公共设施，不毁坏、擅自占用市政公共设施", "爱护公共花草树木，不践踏草坪绿地，不攀折树木、私自采摘公共场所花果", "在公共场所着装整洁，言行举止得体，服从管理、自觉排队，不喧哗、争吵、谩骂", "在公共场所开展娱乐、集会、健身、宣传等活动时选择合理时间、地点、路线及方式，使用音响、乐器等设备合理控制音量，不影响他人正常学习、工作和生活", "使用无人机等智能设备时，应当符合相关管理规定", "邻里之间应当互敬互让、互帮互助、和谐相处，公共事务群策群力", "发生矛盾纠纷时心平气和协商解决，协商不成的通过合法途径解决"]⟩
theorem rule_3a5fdf284e94_9 (i : Nat) (e : Evidence) :
    review check_3a5fdf284e94_9 i e = positive check_3a5fdf284e94_9.mode ↔
    e.scope check_3a5fdf284e94_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a5fdf284e94_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a5fdf284e94_9 i e
example : tests check_3a5fdf284e94_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第十二条（节选）　倡导、遵守下列乡村文明行为规范：（一）保持村庄和房前屋后整洁卫生，不随意堆放土石、柴草等杂物；（二）规范饲养畜禽，不乱排乱放畜禽养殖废弃物；（三）按照规定处理生产生活垃圾和污水。
按项核对政策支持
-/
def check_3a5fdf284e94_12 : Rule :=
  ⟨"倡导、遵守下列乡村文明行为规范：", .support, ["保持村庄和房前屋后整洁卫生，不随意堆放土石、柴草等杂物", "规范饲养畜禽，不乱排乱放畜禽养殖废弃物", "按照规定处理生产生活垃圾和污水"]⟩
theorem rule_3a5fdf284e94_12 (i : Nat) (e : Evidence) :
    review check_3a5fdf284e94_12 i e = positive check_3a5fdf284e94_12.mode ↔
    e.scope check_3a5fdf284e94_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a5fdf284e94_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a5fdf284e94_12 i e
example : tests check_3a5fdf284e94_12 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第十三条（节选）　倡导、遵守下列文明经营行为规范：（一）文明经商、诚信经营、热忱服务；（二）经营者自觉落实“门前三包”责任制，保持经营场所门前整洁卫生、秩序规范，不违规占道经营；（三）商品或者服务宣传应当客观、全面，不作引人误解的宣传。
按项核对政策支持
-/
def check_3a5fdf284e94_13 : Rule :=
  ⟨"倡导、遵守下列文明经营行为规范：", .support, ["文明经商、诚信经营、热忱服务", "经营者自觉落实“门前三包”责任制，保持经营场所门前整洁卫生、秩序规范，不违规占道经营", "商品或者服务宣传应当客观、全面，不作引人误解的宣传"]⟩
theorem rule_3a5fdf284e94_13 (i : Nat) (e : Evidence) :
    review check_3a5fdf284e94_13 i e = positive check_3a5fdf284e94_13.mode ↔
    e.scope check_3a5fdf284e94_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a5fdf284e94_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a5fdf284e94_13 i e
example : tests check_3a5fdf284e94_13 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第十六条（节选）　倡导、遵守下列文明旅游行为规范：（一）尊重旅游地历史文化传统、民族风俗习惯和礼仪禁忌，文明参与“摸你黑”、泼水节、火把节等民族节庆活动；（二）爱护文物古迹、古树名木、旅游设施；（三）爱护革命旧址、英雄烈士纪念设施等；（四）遵守景区景点秩序，服从管理。
按项核对政策支持
-/
def check_3a5fdf284e94_16 : Rule :=
  ⟨"倡导、遵守下列文明旅游行为规范：", .support, ["尊重旅游地历史文化传统、民族风俗习惯和礼仪禁忌，文明参与“摸你黑”、泼水节、火把节等民族节庆活动", "爱护文物古迹、古树名木、旅游设施", "爱护革命旧址、英雄烈士纪念设施等", "遵守景区景点秩序，服从管理"]⟩
theorem rule_3a5fdf284e94_16 (i : Nat) (e : Evidence) :
    review check_3a5fdf284e94_16 i e = positive check_3a5fdf284e94_16.mode ↔
    e.scope check_3a5fdf284e94_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a5fdf284e94_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a5fdf284e94_16 i e
example : tests check_3a5fdf284e94_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第十八条（节选）　倡导、遵守下列城市建成区文明饲养宠物行为规范：（一）饲养宠物应当采取安全、卫生措施，不影响他人正常学习、工作和生活；（二）善待宠物，不遗弃、虐待宠物和乱扔宠物尸体；（三）饲养犬只按照规定办理准养证，携犬只外出时束犬链（绳）牵引，及时清理粪便，不携除导盲犬、工作犬以外的其他犬只进入人群密集区域和空间相对密闭的公共场所。
按项核对政策支持
-/
def check_3a5fdf284e94_18 : Rule :=
  ⟨"倡导、遵守下列城市建成区文明饲养宠物行为规范：", .support, ["饲养宠物应当采取安全、卫生措施，不影响他人正常学习、工作和生活", "善待宠物，不遗弃、虐待宠物和乱扔宠物尸体", "饲养犬只按照规定办理准养证，携犬只外出时束犬链（绳）牵引，及时清理粪便，不携除导盲犬、工作犬以外的其他犬只进入人群密集区域和空间相对密闭的公共场所"]⟩
theorem rule_3a5fdf284e94_18 (i : Nat) (e : Evidence) :
    review check_3a5fdf284e94_18 i e = positive check_3a5fdf284e94_18.mode ↔
    e.scope check_3a5fdf284e94_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a5fdf284e94_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a5fdf284e94_18 i e
example : tests check_3a5fdf284e94_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第二十条（节选）　倡导、遵守下列文明用餐行为规范：（一）推行分餐制，使用公勺公筷；（二）厉行节约，按需点餐，适量取餐，践行光盘行动；（三）文明饮酒，不劝酒、不酗酒，饮酒后互相提醒、照顾。
按项核对政策支持
-/
def check_3a5fdf284e94_20 : Rule :=
  ⟨"倡导、遵守下列文明用餐行为规范：", .support, ["推行分餐制，使用公勺公筷", "厉行节约，按需点餐，适量取餐，践行光盘行动", "文明饮酒，不劝酒、不酗酒，饮酒后互相提醒、照顾"]⟩
theorem rule_3a5fdf284e94_20 (i : Nat) (e : Evidence) :
    review check_3a5fdf284e94_20 i e = positive check_3a5fdf284e94_20.mode ↔
    e.scope check_3a5fdf284e94_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a5fdf284e94_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a5fdf284e94_20 i e
example : tests check_3a5fdf284e94_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第二十一条（节选）　倡导和鼓励下列家庭文明行为：（一）弘扬家庭美德，培育、传承良好家风家训；（二）家庭成员之间相互尊重，彼此关爱，和谐共处；（三）孝敬父母，尊重长辈，关心、照料老人；（四）科学育儿，关爱未成年人，教育、引导未成年人养成文明行为习惯。
按项核对政策支持
-/
def check_3a5fdf284e94_21 : Rule :=
  ⟨"倡导和鼓励下列家庭文明行为：", .support, ["弘扬家庭美德，培育、传承良好家风家训", "家庭成员之间相互尊重，彼此关爱，和谐共处", "孝敬父母，尊重长辈，关心、照料老人", "科学育儿，关爱未成年人，教育、引导未成年人养成文明行为习惯"]⟩
theorem rule_3a5fdf284e94_21 (i : Nat) (e : Evidence) :
    review check_3a5fdf284e94_21 i e = positive check_3a5fdf284e94_21.mode ↔
    e.scope check_3a5fdf284e94_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a5fdf284e94_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a5fdf284e94_21 i e
example : tests check_3a5fdf284e94_21 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第二十三条（节选）　倡导和鼓励下列绿色环保、健康生活文明行为：（一）低碳生活，节约水、电、油、气等资源；（二）绿色出行，优先选择步行、骑行或者乘坐公共交通工具出行；（三）减少使用不可自行降解的塑料制品、一次性餐具和一次性洗浴用品；（四）参与全民健身、全民阅读、爱国卫生等活动，提升个人素养。
按项核对政策支持
-/
def check_3a5fdf284e94_23 : Rule :=
  ⟨"倡导和鼓励下列绿色环保、健康生活文明行为：", .support, ["低碳生活，节约水、电、油、气等资源", "绿色出行，优先选择步行、骑行或者乘坐公共交通工具出行", "减少使用不可自行降解的塑料制品、一次性餐具和一次性洗浴用品", "参与全民健身、全民阅读、爱国卫生等活动，提升个人素养"]⟩
theorem rule_3a5fdf284e94_23 (i : Nat) (e : Evidence) :
    review check_3a5fdf284e94_23 i e = positive check_3a5fdf284e94_23.mode ↔
    e.scope check_3a5fdf284e94_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a5fdf284e94_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a5fdf284e94_23 i e
example : tests check_3a5fdf284e94_23 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
