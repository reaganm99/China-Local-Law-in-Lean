import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第十八条（节选）　常务委员会在自治区人民代表大会闭会期间，可以对自治区人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_a43a4efdddf9_18 : Rule :=
  ⟨⟨"常务委员会在自治区人民代表大会闭会期间，", .option, "对自治区人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但", .ban, "同该法规的基本原则相抵触"⟩⟩
theorem rule_a43a4efdddf9_18 (a b : Evidence) :
    review check_a43a4efdddf9_18 a b =
      (interpret check_a43a4efdddf9_18.first.mode .yes, interpret check_a43a4efdddf9_18.second.mode .yes) ↔
      (a.applies check_a43a4efdddf9_18.first = .yes ∧ a.occurrence check_a43a4efdddf9_18.first = .yes) ∧
      (b.applies check_a43a4efdddf9_18.second = .yes ∧ b.occurrence check_a43a4efdddf9_18.second = .yes) :=
  review_iff check_a43a4efdddf9_18 a b
example : tests check_a43a4efdddf9_18 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第十三条（节选）　对受地形、地质等条件限制的村道局部路段，经过县（市、区）人民政府交通运输主管部门组织论证，可以适当降低技术指标，但应当完善相关设施，确保安全。
相邻行为分别核对可选行为与义务
-/
def check_2cee74f49287_13 : Rule :=
  ⟨⟨"对受地形、地质等条件限制的村道局部路段，经过县（市、区）人民政府交通运输主管部门组织论证，", .option, "适当降低技术指标"⟩, ⟨"但", .duty, "完善相关设施，确保安全"⟩⟩
theorem rule_2cee74f49287_13 (a b : Evidence) :
    review check_2cee74f49287_13 a b =
      (interpret check_2cee74f49287_13.first.mode .yes, interpret check_2cee74f49287_13.second.mode .yes) ↔
      (a.applies check_2cee74f49287_13.first = .yes ∧ a.occurrence check_2cee74f49287_13.first = .yes) ∧
      (b.applies check_2cee74f49287_13.second = .yes ∧ b.occurrence check_2cee74f49287_13.second = .yes) :=
  review_iff check_2cee74f49287_13 a b
example : tests check_2cee74f49287_13 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第二十四条（节选）　农产品的收购、包装、保鲜、运输、储存和销售，应当保证安全、无毒、无害、清洁的环境，不得将农产品与有毒、有害物品混装、混存。
相邻行为分别核对义务与禁止
-/
def check_45f2a7fda67e_24 : Rule :=
  ⟨⟨"农产品的收购、包装、保鲜、运输、储存和销售，", .duty, "保证安全、无毒、无害、清洁的环境"⟩, ⟨"", .ban, "将农产品与有毒、有害物品混装、混存"⟩⟩
theorem rule_45f2a7fda67e_24 (a b : Evidence) :
    review check_45f2a7fda67e_24 a b =
      (interpret check_45f2a7fda67e_24.first.mode .yes, interpret check_45f2a7fda67e_24.second.mode .yes) ↔
      (a.applies check_45f2a7fda67e_24.first = .yes ∧ a.occurrence check_45f2a7fda67e_24.first = .yes) ∧
      (b.applies check_45f2a7fda67e_24.second = .yes ∧ b.occurrence check_45f2a7fda67e_24.second = .yes) :=
  review_iff check_45f2a7fda67e_24 a b
example : tests check_45f2a7fda67e_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第七十条（节选）　人民政府、监察委员会、人民法院或者人民检察院应当在六个月内，将研究处理情况报告由其办事机构送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见，有关专门委员会或者常务委员会有关工作机构应当在五个工作日内提出意见并反馈。
相邻行为分别核对义务与义务
-/
def check_6b08f83b555a_70 : Rule :=
  ⟨⟨"人民政府、监察委员会、人民法院或者人民检察院", .duty, "在六个月内，将研究处理情况报告由其办事机构送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见"⟩, ⟨"有关专门委员会或者常务委员会有关工作机构", .duty, "在五个工作日内提出意见并反馈"⟩⟩
theorem rule_6b08f83b555a_70 (a b : Evidence) :
    review check_6b08f83b555a_70 a b =
      (interpret check_6b08f83b555a_70.first.mode .yes, interpret check_6b08f83b555a_70.second.mode .yes) ↔
      (a.applies check_6b08f83b555a_70.first = .yes ∧ a.occurrence check_6b08f83b555a_70.first = .yes) ∧
      (b.applies check_6b08f83b555a_70.second = .yes ∧ b.occurrence check_6b08f83b555a_70.second = .yes) :=
  review_iff check_6b08f83b555a_70 a b
example : tests check_6b08f83b555a_70 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第三十二条（节选）　设区的市、县（市）人民政府可以根据实际制定、公布本行政区域区片综合地价，但不得低于自治区人民政府区片综合地价确定的标准。
相邻行为分别核对可选行为与禁止
-/
def check_07312b78c923_32 : Rule :=
  ⟨⟨"设区的市、县（市）人民政府", .option, "根据实际制定、公布本行政区域区片综合地价"⟩, ⟨"但", .ban, "低于自治区人民政府区片综合地价确定的标准"⟩⟩
theorem rule_07312b78c923_32 (a b : Evidence) :
    review check_07312b78c923_32 a b =
      (interpret check_07312b78c923_32.first.mode .yes, interpret check_07312b78c923_32.second.mode .yes) ↔
      (a.applies check_07312b78c923_32.first = .yes ∧ a.occurrence check_07312b78c923_32.first = .yes) ∧
      (b.applies check_07312b78c923_32.second = .yes ∧ b.occurrence check_07312b78c923_32.second = .yes) :=
  review_iff check_07312b78c923_32 a b
example : tests check_07312b78c923_32 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第五条（节选）　县级以上人民政府渔业行政主管部门主管本辖区内的渔业工作，可以设置渔政检查人员，并可以在重要的渔业水域和重要产鱼区设置渔政监督管理机构。
相邻行为分别核对可选行为与可选行为
-/
def check_671a464ead47_5 : Rule :=
  ⟨⟨"县级以上人民政府渔业行政主管部门主管本辖区内的渔业工作，", .option, "设置渔政检查人员"⟩, ⟨"并", .option, "在重要的渔业水域和重要产鱼区设置渔政监督管理机构"⟩⟩
theorem rule_671a464ead47_5 (a b : Evidence) :
    review check_671a464ead47_5 a b =
      (interpret check_671a464ead47_5.first.mode .yes, interpret check_671a464ead47_5.second.mode .yes) ↔
      (a.applies check_671a464ead47_5.first = .yes ∧ a.occurrence check_671a464ead47_5.first = .yes) ∧
      (b.applies check_671a464ead47_5.second = .yes ∧ b.occurrence check_671a464ead47_5.second = .yes) :=
  review_iff check_671a464ead47_5 a b
example : tests check_671a464ead47_5 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第九条（节选）　自治区重点保护野生动物名录，应当每五年组织科学论证评估，根据论证评估情况进行调整，也可以根据野生动物保护的实际需要及时进行调整。
相邻行为分别核对义务与可选行为
-/
def check_305ee87dcfeb_9 : Rule :=
  ⟨⟨"自治区重点保护野生动物名录，", .duty, "每五年组织科学论证评估，根据论证评估情况进行调整"⟩, ⟨"也", .option, "根据野生动物保护的实际需要及时进行调整"⟩⟩
theorem rule_305ee87dcfeb_9 (a b : Evidence) :
    review check_305ee87dcfeb_9 a b =
      (interpret check_305ee87dcfeb_9.first.mode .yes, interpret check_305ee87dcfeb_9.second.mode .yes) ↔
      (a.applies check_305ee87dcfeb_9.first = .yes ∧ a.occurrence check_305ee87dcfeb_9.first = .yes) ∧
      (b.applies check_305ee87dcfeb_9.second = .yes ∧ b.occurrence check_305ee87dcfeb_9.second = .yes) :=
  review_iff check_305ee87dcfeb_9 a b
example : tests check_305ee87dcfeb_9 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第二十八条（节选）　广播、电视、报刊、互联网等媒体和其他公开出版物，不得披露违法犯罪的未成年人或者受侵害的未成年人的姓名、住所、学校、照片、图像以及可能推断出该未成年人身份的资料，不得侵犯未成年人的名誉、隐私和其他合法权益。
相邻行为分别核对禁止与禁止
-/
def check_5206f77c34a1_28 : Rule :=
  ⟨⟨"广播、电视、报刊、互联网等媒体和其他公开出版物，", .ban, "披露违法犯罪的未成年人或者受侵害的未成年人的姓名、住所、学校、照片、图像以及可能推断出该未成年人身份的资料"⟩, ⟨"", .ban, "侵犯未成年人的名誉、隐私和其他合法权益"⟩⟩
theorem rule_5206f77c34a1_28 (a b : Evidence) :
    review check_5206f77c34a1_28 a b =
      (interpret check_5206f77c34a1_28.first.mode .yes, interpret check_5206f77c34a1_28.second.mode .yes) ↔
      (a.applies check_5206f77c34a1_28.first = .yes ∧ a.occurrence check_5206f77c34a1_28.first = .yes) ∧
      (b.applies check_5206f77c34a1_28.second = .yes ∧ b.occurrence check_5206f77c34a1_28.second = .yes) :=
  review_iff check_5206f77c34a1_28 a b
example : tests check_5206f77c34a1_28 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第三十一条（节选）　病媒生物预防控制工作实行单位责任制，国家机关、企业事业单位、社会组织、村民委员会、居民委员会等应当建立日常的病媒生物预防控制制度，可以委托从事病媒生物预防控制的服务机构采取有效措施，将病媒生物的密度控制在国家规定的标准之内。
相邻行为分别核对义务与可选行为
-/
def check_a50b22545b23_31 : Rule :=
  ⟨⟨"病媒生物预防控制工作实行单位责任制，国家机关、企业事业单位、社会组织、村民委员会、居民委员会等", .duty, "建立日常的病媒生物预防控制制度"⟩, ⟨"", .option, "委托从事病媒生物预防控制的服务机构采取有效措施，将病媒生物的密度控制在国家规定的标准之内"⟩⟩
theorem rule_a50b22545b23_31 (a b : Evidence) :
    review check_a50b22545b23_31 a b =
      (interpret check_a50b22545b23_31.first.mode .yes, interpret check_a50b22545b23_31.second.mode .yes) ↔
      (a.applies check_a50b22545b23_31.first = .yes ∧ a.occurrence check_a50b22545b23_31.first = .yes) ∧
      (b.applies check_a50b22545b23_31.second = .yes ∧ b.occurrence check_a50b22545b23_31.second = .yes) :=
  review_iff check_a50b22545b23_31 a b
example : tests check_a50b22545b23_31 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第二十四条（节选）　被检查的单位和个人应当予以配合，不得拒绝、阻挠检查或者隐瞒事实。
相邻行为分别核对义务与禁止
-/
def check_b58c4cce1097_24 : Rule :=
  ⟨⟨"被检查的单位和个人", .duty, "予以配合"⟩, ⟨"", .ban, "拒绝、阻挠检查或者隐瞒事实"⟩⟩
theorem rule_b58c4cce1097_24 (a b : Evidence) :
    review check_b58c4cce1097_24 a b =
      (interpret check_b58c4cce1097_24.first.mode .yes, interpret check_b58c4cce1097_24.second.mode .yes) ↔
      (a.applies check_b58c4cce1097_24.first = .yes ∧ a.occurrence check_b58c4cce1097_24.first = .yes) ∧
      (b.applies check_b58c4cce1097_24.second = .yes ∧ b.occurrence check_b58c4cce1097_24.second = .yes) :=
  review_iff check_b58c4cce1097_24 a b
example : tests check_b58c4cce1097_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第二十七条（节选）　任何单位和个人不得为违法畜禽屠宰活动提供场所或者设施，不得为对畜禽、畜禽产品注水或者注入其他物质的单位和个人提供场所、工具和设备。
相邻行为分别核对禁止与禁止
-/
def check_fa1568400a61_27 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "为违法畜禽屠宰活动提供场所或者设施"⟩, ⟨"", .ban, "为对畜禽、畜禽产品注水或者注入其他物质的单位和个人提供场所、工具和设备"⟩⟩
theorem rule_fa1568400a61_27 (a b : Evidence) :
    review check_fa1568400a61_27 a b =
      (interpret check_fa1568400a61_27.first.mode .yes, interpret check_fa1568400a61_27.second.mode .yes) ↔
      (a.applies check_fa1568400a61_27.first = .yes ∧ a.occurrence check_fa1568400a61_27.first = .yes) ∧
      (b.applies check_fa1568400a61_27.second = .yes ∧ b.occurrence check_fa1568400a61_27.second = .yes) :=
  review_iff check_fa1568400a61_27 a b
example : tests check_fa1568400a61_27 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第二十三条（节选）　县（市、区）市场监督管理部门应当自对食品小作坊、小餐饮店、小食杂店和食品摊贩登记、备案之日起一个月内，对其生产经营情况至少检查一次，并且应当加强日常监督检查。
相邻行为分别核对义务与义务
-/
def check_60dd0b435128_23 : Rule :=
  ⟨⟨"县（市、区）市场监督管理部门", .duty, "自对食品小作坊、小餐饮店、小食杂店和食品摊贩登记、备案之日起一个月内，对其生产经营情况至少检查一次"⟩, ⟨"并且", .duty, "加强日常监督检查"⟩⟩
theorem rule_60dd0b435128_23 (a b : Evidence) :
    review check_60dd0b435128_23 a b =
      (interpret check_60dd0b435128_23.first.mode .yes, interpret check_60dd0b435128_23.second.mode .yes) ↔
      (a.applies check_60dd0b435128_23.first = .yes ∧ a.occurrence check_60dd0b435128_23.first = .yes) ∧
      (b.applies check_60dd0b435128_23.second = .yes ∧ b.occurrence check_60dd0b435128_23.second = .yes) :=
  review_iff check_60dd0b435128_23 a b
example : tests check_60dd0b435128_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
