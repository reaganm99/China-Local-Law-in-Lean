import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第二十条（节选）　对规范性文件进行审查，发现存在下列合法性问题的，应当提出意见：（一）违反《中华人民共和国立法法》等有关法律关于立法权限的规定；（二）违法设定行政许可、行政处罚、行政强制，或者对法律法规设定的行政许可、行政处罚、行政强制违法作出调整和改变；（三）与法律法规的规定相抵触；（四）与法律法规的规定明显不一致，或者与法律法规的立法目的、原则明显相违背，旨在抵消、改变或者规避法律法规规定；（五）与上级或者市人大及其常委会的决议、决定相违背；（六）具有司法解释性质；（七）超越权限，减损公民、法人和其他组织权利，或者增加其义务；（八）超越权限，违法设定国家机关职责；（九）违背法定程序；（十）其他违背法律、法规规定的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_3d27038124b3_20 : Rule :=
  ⟨"对规范性文件进行审查，发现存在下列合法性问题的，应当提出意见：", .candidate, ["违反《中华人民共和国立法法》等有关法律关于立法权限的规定", "违法设定行政许可、行政处罚、行政强制，或者对法律法规设定的行政许可、行政处罚、行政强制违法作出调整和改变", "与法律法规的规定相抵触", "与法律法规的规定明显不一致，或者与法律法规的立法目的、原则明显相违背，旨在抵消、改变或者规避法律法规规定", "与上级或者市人大及其常委会的决议、决定相违背", "具有司法解释性质", "超越权限，减损公民、法人和其他组织权利，或者增加其义务", "超越权限，违法设定国家机关职责", "违背法定程序", "其他违背法律、法规规定的情形"]⟩
theorem rule_3d27038124b3_20 (e : Evidence) :
    confirmed check_3d27038124b3_20 e = true ↔ e.sameCase = true ∧ e.common check_3d27038124b3_20.head = .yes ∧
      (∃ s ∈ check_3d27038124b3_20.items, matched check_3d27038124b3_20 e s = true) ∧
      (requiresAll check_3d27038124b3_20.mode = true → ∀ s ∈ check_3d27038124b3_20.items, accounted check_3d27038124b3_20 e s = true) :=
  confirmed_iff check_3d27038124b3_20 e
set_option maxRecDepth 4096 in
example : tests check_3d27038124b3_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第十六条（节选）　市、县（市、区）人民政府应当因地制宜，推动下列科技成果转化项目，加快发展新质生产力：（一）发展能源化工、装备制造、医药和医疗器械、现代农业等优势产业的；（二）促进食品、建材、纺织等传统产业转型升级的；（三）壮大新材料、新能源、节能环保及资源综合利用等新兴产业的；（四）培育新型电子显示、氢能、人工智能、无人机、“中医药+人工智能”等未来产业的；（五）促进资源合理开发和利用、节能减排，保护生态等绿色低碳产业的；（六）推动本市高质量发展的其他项目。
连续编号分项核对·列举事项的分项归属
-/
def check_736701d5a470_16 : Rule :=
  ⟨"市、县（市、区）人民政府应当因地制宜，推动下列科技成果转化项目，加快发展新质生产力：", .candidate, ["发展能源化工、装备制造、医药和医疗器械、现代农业等优势产业的", "促进食品、建材、纺织等传统产业转型升级的", "壮大新材料、新能源、节能环保及资源综合利用等新兴产业的", "培育新型电子显示、氢能、人工智能、无人机、“中医药+人工智能”等未来产业的", "促进资源合理开发和利用、节能减排，保护生态等绿色低碳产业的", "推动本市高质量发展的其他项目"]⟩
theorem rule_736701d5a470_16 (e : Evidence) :
    confirmed check_736701d5a470_16 e = true ↔ e.sameCase = true ∧ e.common check_736701d5a470_16.head = .yes ∧
      (∃ s ∈ check_736701d5a470_16.items, matched check_736701d5a470_16 e s = true) ∧
      (requiresAll check_736701d5a470_16.mode = true → ∀ s ∈ check_736701d5a470_16.items, accounted check_736701d5a470_16 e s = true) :=
  confirmed_iff check_736701d5a470_16 e
set_option maxRecDepth 4096 in
example : tests check_736701d5a470_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第二十七条（节选）　禁止携带犬只进入下列公共区域：（一）党政机关、事业单位办公场所；（二）教育机构、金融机构、医疗机构以及少年儿童活动场所；（三）文物保护单位、博物馆、图书馆、体育馆、影剧院等公共文化娱乐场所；（四）宾馆、商场、超市、餐饮场所、室内农贸市场；（五）公交车、出租车、客运汽车、城市轨道交通等城市公共交通工具和具有客运功能的车站；（六）其他明示禁止携带犬只进入的场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_8c3326efec32_27 : Rule :=
  ⟨"禁止携带犬只进入下列公共区域：", .prohibited, ["党政机关、事业单位办公场所", "教育机构、金融机构、医疗机构以及少年儿童活动场所", "文物保护单位、博物馆、图书馆、体育馆、影剧院等公共文化娱乐场所", "宾馆、商场、超市、餐饮场所、室内农贸市场", "公交车、出租车、客运汽车、城市轨道交通等城市公共交通工具和具有客运功能的车站", "其他明示禁止携带犬只进入的场所"]⟩
theorem rule_8c3326efec32_27 (e : Evidence) :
    confirmed check_8c3326efec32_27 e = true ↔ e.sameCase = true ∧ e.common check_8c3326efec32_27.head = .yes ∧
      (∃ s ∈ check_8c3326efec32_27.items, matched check_8c3326efec32_27 e s = true) ∧
      (requiresAll check_8c3326efec32_27.mode = true → ∀ s ∈ check_8c3326efec32_27.items, accounted check_8c3326efec32_27 e s = true) :=
  confirmed_iff check_8c3326efec32_27 e
set_option maxRecDepth 4096 in
example : tests check_8c3326efec32_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第三十七条（节选）　犬只收容场所应当对下列犬只进行收容：（一）经登记走失且通知后无人认领的犬只；（二）无主犬只；（三）养犬人弃养送交的犬只；（四）没收的犬只。
连续编号分项核对·列举事项的分项归属
-/
def check_8c3326efec32_37 : Rule :=
  ⟨"犬只收容场所应当对下列犬只进行收容：", .candidate, ["经登记走失且通知后无人认领的犬只", "无主犬只", "养犬人弃养送交的犬只", "没收的犬只"]⟩
theorem rule_8c3326efec32_37 (e : Evidence) :
    confirmed check_8c3326efec32_37 e = true ↔ e.sameCase = true ∧ e.common check_8c3326efec32_37.head = .yes ∧
      (∃ s ∈ check_8c3326efec32_37.items, matched check_8c3326efec32_37 e s = true) ∧
      (requiresAll check_8c3326efec32_37.mode = true → ∀ s ∈ check_8c3326efec32_37.items, accounted check_8c3326efec32_37 e s = true) :=
  confirmed_iff check_8c3326efec32_37 e
set_option maxRecDepth 4096 in
example : tests check_8c3326efec32_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第二十三条（节选）　市、县（市、区）有关部门按照下列规定履行燃煤和工业污染防治监督管理职责：（一）生态环境主管部门负责工业企业大气污染防治的监督管理；（二）发展改革主管部门负责产业结构调整、优化布局及相关监督管理工作，负责煤炭消费总量控制、能源结构调整相关监督管理工作，协调能源供应，推进发电领域煤炭清洁高效利用；（三）工业和信息化主管部门负责组织推动工业企业的技术改造和升级、落后产能淘汰及错峰生产、错峰运输等相关监督管理工作；（四）市场监督管理主管部门负责对生产、销售的煤炭、油品、天然气、生物质成型燃料等能源和机动车、非道路移动机械的燃料、发动机油、氮氧化物还原剂以及其他添加剂的质量实施监督管理。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_56768805f4ca_23 : Rule :=
  ⟨"市、县（市、区）有关部门按照下列规定履行燃煤和工业污染防治监督管理职责：", .role, ["生态环境主管部门负责工业企业大气污染防治的监督管理", "发展改革主管部门负责产业结构调整、优化布局及相关监督管理工作，负责煤炭消费总量控制、能源结构调整相关监督管理工作，协调能源供应，推进发电领域煤炭清洁高效利用", "工业和信息化主管部门负责组织推动工业企业的技术改造和升级、落后产能淘汰及错峰生产、错峰运输等相关监督管理工作", "市场监督管理主管部门负责对生产、销售的煤炭、油品、天然气、生物质成型燃料等能源和机动车、非道路移动机械的燃料、发动机油、氮氧化物还原剂以及其他添加剂的质量实施监督管理"]⟩
theorem rule_56768805f4ca_23 (e : Evidence) :
    confirmed check_56768805f4ca_23 e = true ↔ e.sameCase = true ∧ e.common check_56768805f4ca_23.head = .yes ∧
      (∃ s ∈ check_56768805f4ca_23.items, matched check_56768805f4ca_23 e s = true) ∧
      (requiresAll check_56768805f4ca_23.mode = true → ∀ s ∈ check_56768805f4ca_23.items, accounted check_56768805f4ca_23 e s = true) :=
  confirmed_iff check_56768805f4ca_23 e
set_option maxRecDepth 4096 in
example : tests check_56768805f4ca_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第三十条（节选）　市、县（市、区）有关部门按照下列规定履行移动源污染防治监督管理职责：（一）生态环境主管部门会同公安机关交通管理部门、交通运输主管部门对机动车大气污染防治实施监督管理；（二）生态环境主管部门会同住房和城乡建设、城市管理执法、市场监督管理、应急管理、交通运输、农业农村、自然资源、林业、水利等主管部门和农机管理机构按行业对非道路移动机械的大气污染防治实施监督管理。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_56768805f4ca_30 : Rule :=
  ⟨"市、县（市、区）有关部门按照下列规定履行移动源污染防治监督管理职责：", .role, ["生态环境主管部门会同公安机关交通管理部门、交通运输主管部门对机动车大气污染防治实施监督管理", "生态环境主管部门会同住房和城乡建设、城市管理执法、市场监督管理、应急管理、交通运输、农业农村、自然资源、林业、水利等主管部门和农机管理机构按行业对非道路移动机械的大气污染防治实施监督管理"]⟩
theorem rule_56768805f4ca_30 (e : Evidence) :
    confirmed check_56768805f4ca_30 e = true ↔ e.sameCase = true ∧ e.common check_56768805f4ca_30.head = .yes ∧
      (∃ s ∈ check_56768805f4ca_30.items, matched check_56768805f4ca_30 e s = true) ∧
      (requiresAll check_56768805f4ca_30.mode = true → ∀ s ∈ check_56768805f4ca_30.items, accounted check_56768805f4ca_30 e s = true) :=
  confirmed_iff check_56768805f4ca_30 e
set_option maxRecDepth 4096 in
example : tests check_56768805f4ca_30 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
