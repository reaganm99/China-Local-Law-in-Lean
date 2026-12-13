import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第二十一条（节选）　保护区管理机构应当在科学论证的基础上，采取河道险工治理、河道清淤疏浚、河道湿地恢复和河道景观建设等措施，对保护区河道进行综合治理，有关部门应当按照各自职责予以配合。
相邻行为分别核对义务与义务
-/
def check_67ce7b90eb86_21 : Rule :=
  ⟨⟨"保护区管理机构", .duty, "在科学论证的基础上，采取河道险工治理、河道清淤疏浚、河道湿地恢复和河道景观建设等措施，对保护区河道进行综合治理"⟩, ⟨"有关部门", .duty, "按照各自职责予以配合"⟩⟩
theorem rule_67ce7b90eb86_21 (a b : Evidence) :
    review check_67ce7b90eb86_21 a b =
      (interpret check_67ce7b90eb86_21.first.mode .yes, interpret check_67ce7b90eb86_21.second.mode .yes) ↔
      (a.applies check_67ce7b90eb86_21.first = .yes ∧ a.occurrence check_67ce7b90eb86_21.first = .yes) ∧
      (b.applies check_67ce7b90eb86_21.second = .yes ∧ b.occurrence check_67ce7b90eb86_21.second = .yes) :=
  review_iff check_67ce7b90eb86_21 a b
example : tests check_67ce7b90eb86_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第八条（节选）　对违反保护区保护和管理规定的行为，任何单位和个人有权向保护区管理机构或者有关部门举报，接到举报的保护区管理机构和有关部门应当依法及时处理。
相邻行为分别核对权利与义务
-/
def check_f312c8f03281_8 : Rule :=
  ⟨⟨"对违反保护区保护和管理规定的行为，任何单位和个人", .right, "向保护区管理机构或者有关部门举报"⟩, ⟨"接到举报的保护区管理机构和有关部门", .duty, "依法及时处理"⟩⟩
theorem rule_f312c8f03281_8 (a b : Evidence) :
    review check_f312c8f03281_8 a b =
      (interpret check_f312c8f03281_8.first.mode .yes, interpret check_f312c8f03281_8.second.mode .yes) ↔
      (a.applies check_f312c8f03281_8.first = .yes ∧ a.occurrence check_f312c8f03281_8.first = .yes) ∧
      (b.applies check_f312c8f03281_8.second = .yes ∧ b.occurrence check_f312c8f03281_8.second = .yes) :=
  review_iff check_f312c8f03281_8 a b
example : tests check_f312c8f03281_8 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第二十一条（节选）　教育、体育行政部门和学校应当组织、引导青少年参加体育活动，预防和控制青少年近视、肥胖、脊柱侧弯、心理疾病等不良健康状况，家庭应当予以配合。
相邻行为分别核对义务与义务
-/
def check_35eaa63dfc74_21 : Rule :=
  ⟨⟨"教育、体育行政部门和学校", .duty, "组织、引导青少年参加体育活动，预防和控制青少年近视、肥胖、脊柱侧弯、心理疾病等不良健康状况"⟩, ⟨"家庭", .duty, "予以配合"⟩⟩
theorem rule_35eaa63dfc74_21 (a b : Evidence) :
    review check_35eaa63dfc74_21 a b =
      (interpret check_35eaa63dfc74_21.first.mode .yes, interpret check_35eaa63dfc74_21.second.mode .yes) ↔
      (a.applies check_35eaa63dfc74_21.first = .yes ∧ a.occurrence check_35eaa63dfc74_21.first = .yes) ∧
      (b.applies check_35eaa63dfc74_21.second = .yes ∧ b.occurrence check_35eaa63dfc74_21.second = .yes) :=
  review_iff check_35eaa63dfc74_21 a b
example : tests check_35eaa63dfc74_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第五十九条（节选）　代表被公安、司法机关采取法律规定的限制人身自由的措施时，应当主动表明代表身份，并有权向本级人民代表大会主席团或者常务委员会提出申诉。
相邻行为分别核对义务与权利
-/
def check_527de15b9cc5_59 : Rule :=
  ⟨⟨"代表被公安、司法机关采取法律规定的限制人身自由的措施时，", .duty, "主动表明代表身份"⟩, ⟨"并", .right, "向本级人民代表大会主席团或者常务委员会提出申诉"⟩⟩
theorem rule_527de15b9cc5_59 (a b : Evidence) :
    review check_527de15b9cc5_59 a b =
      (interpret check_527de15b9cc5_59.first.mode .yes, interpret check_527de15b9cc5_59.second.mode .yes) ↔
      (a.applies check_527de15b9cc5_59.first = .yes ∧ a.occurrence check_527de15b9cc5_59.first = .yes) ∧
      (b.applies check_527de15b9cc5_59.second = .yes ∧ b.occurrence check_527de15b9cc5_59.second = .yes) :=
  review_iff check_527de15b9cc5_59 a b
example : tests check_527de15b9cc5_59 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第六十四条（节选）　被督察的盟行政公署、人民政府违反土地管理法律、法规，或者落实国家和自治区有关土地管理重大决策不力的，自然资源督察机构可以下达督察意见书，被督察的盟行政公署、人民政府应当组织整改，并及时报告整改情况。
相邻行为分别核对可选行为与义务
-/
def check_6e04ed47fe64_64 : Rule :=
  ⟨⟨"被督察的盟行政公署、人民政府违反土地管理法律、法规，或者落实国家和自治区有关土地管理重大决策不力的，自然资源督察机构", .option, "下达督察意见书"⟩, ⟨"被督察的盟行政公署、人民政府", .duty, "组织整改，并及时报告整改情况"⟩⟩
theorem rule_6e04ed47fe64_64 (a b : Evidence) :
    review check_6e04ed47fe64_64 a b =
      (interpret check_6e04ed47fe64_64.first.mode .yes, interpret check_6e04ed47fe64_64.second.mode .yes) ↔
      (a.applies check_6e04ed47fe64_64.first = .yes ∧ a.occurrence check_6e04ed47fe64_64.first = .yes) ∧
      (b.applies check_6e04ed47fe64_64.second = .yes ∧ b.occurrence check_6e04ed47fe64_64.second = .yes) :=
  review_iff check_6e04ed47fe64_64 a b
example : tests check_6e04ed47fe64_64 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第十三条（节选）　药品广告的内容必须真实、合法，不得含有虚假的内容。
相邻行为分别核对义务与禁止
-/
def check_a3bd5ca8520a_13 : Rule :=
  ⟨⟨"药品广告的内容", .duty, "真实、合法"⟩, ⟨"", .ban, "含有虚假的内容"⟩⟩
theorem rule_a3bd5ca8520a_13 (a b : Evidence) :
    review check_a3bd5ca8520a_13 a b =
      (interpret check_a3bd5ca8520a_13.first.mode .yes, interpret check_a3bd5ca8520a_13.second.mode .yes) ↔
      (a.applies check_a3bd5ca8520a_13.first = .yes ∧ a.occurrence check_a3bd5ca8520a_13.first = .yes) ∧
      (b.applies check_a3bd5ca8520a_13.second = .yes ∧ b.occurrence check_a3bd5ca8520a_13.second = .yes) :=
  review_iff check_a3bd5ca8520a_13 a b
example : tests check_a3bd5ca8520a_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第二十七条（节选）　苏木乡镇、嘎查村、居民区道路以及其他组织或者个人自建的供社会机动车通行的道路，应当按照国家有关标准设置交通信号等交通安全设施，公安机关交通管理部门应当给予指导。
相邻行为分别核对义务与义务
-/
def check_01492ff1935c_27 : Rule :=
  ⟨⟨"苏木乡镇、嘎查村、居民区道路以及其他组织或者个人自建的供社会机动车通行的道路，", .duty, "按照国家有关标准设置交通信号等交通安全设施"⟩, ⟨"公安机关交通管理部门", .duty, "给予指导"⟩⟩
theorem rule_01492ff1935c_27 (a b : Evidence) :
    review check_01492ff1935c_27 a b =
      (interpret check_01492ff1935c_27.first.mode .yes, interpret check_01492ff1935c_27.second.mode .yes) ↔
      (a.applies check_01492ff1935c_27.first = .yes ∧ a.occurrence check_01492ff1935c_27.first = .yes) ∧
      (b.applies check_01492ff1935c_27.second = .yes ∧ b.occurrence check_01492ff1935c_27.second = .yes) :=
  review_iff check_01492ff1935c_27 a b
example : tests check_01492ff1935c_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第十八条（节选）　因特殊情况需要在文物保护单位的保护范围内进行前款第一项规定的建设工程或者作业的，应当依法履行相关审批手续，采取相应的保护措施，必须保证文物保护单位的安全。
相邻行为分别核对义务与义务
-/
def check_7a8372014cb8_18 : Rule :=
  ⟨⟨"因特殊情况需要在文物保护单位的保护范围内进行前款第一项规定的建设工程或者作业的，", .duty, "依法履行相关审批手续，采取相应的保护措施"⟩, ⟨"", .duty, "保证文物保护单位的安全"⟩⟩
theorem rule_7a8372014cb8_18 (a b : Evidence) :
    review check_7a8372014cb8_18 a b =
      (interpret check_7a8372014cb8_18.first.mode .yes, interpret check_7a8372014cb8_18.second.mode .yes) ↔
      (a.applies check_7a8372014cb8_18.first = .yes ∧ a.occurrence check_7a8372014cb8_18.first = .yes) ∧
      (b.applies check_7a8372014cb8_18.second = .yes ∧ b.occurrence check_7a8372014cb8_18.second = .yes) :=
  review_iff check_7a8372014cb8_18 a b
example : tests check_7a8372014cb8_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第五十八条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当根据未成年被害人实际需要和当地情况，协调民政、教育、卫生健康、共产主义青年团、妇女联合会等有关部门为未成年被害人提供相关救助保护或者关爱服务，也可以根据需要委托社会工作者、心理咨询师、律师等专业人员，协助开展风险评估、心理疏导、法律咨询等服务，减轻对未成年被害人身心健康的不良影响。
相邻行为分别核对义务与可选行为
-/
def check_061993441a02_58 : Rule :=
  ⟨⟨"公安机关、人民检察院、人民法院和司法行政部门", .duty, "根据未成年被害人实际需要和当地情况，协调民政、教育、卫生健康、共产主义青年团、妇女联合会等有关部门为未成年被害人提供相关救助保护或者关爱服务"⟩, ⟨"也", .option, "根据需要委托社会工作者、心理咨询师、律师等专业人员，协助开展风险评估、心理疏导、法律咨询等服务，减轻对未成年被害人身心健康的不良影响"⟩⟩
theorem rule_061993441a02_58 (a b : Evidence) :
    review check_061993441a02_58 a b =
      (interpret check_061993441a02_58.first.mode .yes, interpret check_061993441a02_58.second.mode .yes) ↔
      (a.applies check_061993441a02_58.first = .yes ∧ a.occurrence check_061993441a02_58.first = .yes) ∧
      (b.applies check_061993441a02_58.second = .yes ∧ b.occurrence check_061993441a02_58.second = .yes) :=
  review_iff check_061993441a02_58 a b
example : tests check_061993441a02_58 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第二十六条（节选）　畜禽产品存放应当符合食品安全要求，畜禽定点屠宰厂（场）对未能及时出厂（场）的畜禽产品，应当采取冷冻或者冷藏等必要措施予以储存。
相邻行为分别核对义务与义务
-/
def check_d307f81e550e_26 : Rule :=
  ⟨⟨"畜禽产品存放", .duty, "符合食品安全要求，畜禽定点屠宰厂（场）对未能及时出厂（场）的畜禽产品"⟩, ⟨"", .duty, "采取冷冻或者冷藏等必要措施予以储存"⟩⟩
theorem rule_d307f81e550e_26 (a b : Evidence) :
    review check_d307f81e550e_26 a b =
      (interpret check_d307f81e550e_26.first.mode .yes, interpret check_d307f81e550e_26.second.mode .yes) ↔
      (a.applies check_d307f81e550e_26.first = .yes ∧ a.occurrence check_d307f81e550e_26.first = .yes) ∧
      (b.applies check_d307f81e550e_26.second = .yes ∧ b.occurrence check_d307f81e550e_26.second = .yes) :=
  review_iff check_d307f81e550e_26 a b
example : tests check_d307f81e550e_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第三十条（节选）　高速公路经营者应当在高速公路入口、出口按照规定设置检测设备，对货物运输车辆进行检测，不得放行违法超限运输车辆驶入高速公路，并将违法超限运输车辆及时报告盟行政公署、设区的市以上人民政府交通运输主管部门或者公安机关交通管理部门依法处理。
相邻行为分别核对义务与禁止
-/
def check_3e52f676acb8_30 : Rule :=
  ⟨⟨"高速公路经营者", .duty, "在高速公路入口、出口按照规定设置检测设备，对货物运输车辆进行检测"⟩, ⟨"", .ban, "放行违法超限运输车辆驶入高速公路，并将违法超限运输车辆及时报告盟行政公署、设区的市以上人民政府交通运输主管部门或者公安机关交通管理部门依法处理"⟩⟩
theorem rule_3e52f676acb8_30 (a b : Evidence) :
    review check_3e52f676acb8_30 a b =
      (interpret check_3e52f676acb8_30.first.mode .yes, interpret check_3e52f676acb8_30.second.mode .yes) ↔
      (a.applies check_3e52f676acb8_30.first = .yes ∧ a.occurrence check_3e52f676acb8_30.first = .yes) ∧
      (b.applies check_3e52f676acb8_30.second = .yes ∧ b.occurrence check_3e52f676acb8_30.second = .yes) :=
  review_iff check_3e52f676acb8_30 a b
example : tests check_3e52f676acb8_30 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
