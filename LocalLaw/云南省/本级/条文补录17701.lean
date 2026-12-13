import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第五条（节选）　县级以上人事行政部门所属人才交流机构应当在人才市场中发挥主渠道作用，根据人事行政部门的委托，可以办理与人才市场有关的事项。
相邻行为分别核对义务与可选行为
-/
def check_0f5246af47fb_5 : Rule :=
  ⟨⟨"县级以上人事行政部门所属人才交流机构", .duty, "在人才市场中发挥主渠道作用，根据人事行政部门的委托"⟩, ⟨"", .option, "办理与人才市场有关的事项"⟩⟩
theorem rule_0f5246af47fb_5 (a b : Evidence) :
    review check_0f5246af47fb_5 a b =
      (interpret check_0f5246af47fb_5.first.mode .yes, interpret check_0f5246af47fb_5.second.mode .yes) ↔
      (a.applies check_0f5246af47fb_5.first = .yes ∧ a.occurrence check_0f5246af47fb_5.first = .yes) ∧
      (b.applies check_0f5246af47fb_5.second = .yes ∧ b.occurrence check_0f5246af47fb_5.second = .yes) :=
  review_iff check_0f5246af47fb_5 a b
example : tests check_0f5246af47fb_5 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第二十五条（节选）　上道路行驶的专门从事运输和既从事农田作业又从事运输的拖拉机的安全技术检验，驾驶员的考核，核发全国统一的道路行驶牌证等项工作，公安部门可以委托农机管理部门负责，并有权进行监督检查。
相邻行为分别核对可选行为与权利
-/
def check_98bcad48424e_25 : Rule :=
  ⟨⟨"上道路行驶的专门从事运输和既从事农田作业又从事运输的拖拉机的安全技术检验，驾驶员的考核，核发全国统一的道路行驶牌证等项工作，公安部门", .option, "委托农机管理部门负责"⟩, ⟨"并", .right, "进行监督检查"⟩⟩
theorem rule_98bcad48424e_25 (a b : Evidence) :
    review check_98bcad48424e_25 a b =
      (interpret check_98bcad48424e_25.first.mode .yes, interpret check_98bcad48424e_25.second.mode .yes) ↔
      (a.applies check_98bcad48424e_25.first = .yes ∧ a.occurrence check_98bcad48424e_25.first = .yes) ∧
      (b.applies check_98bcad48424e_25.second = .yes ∧ b.occurrence check_98bcad48424e_25.second = .yes) :=
  review_iff check_98bcad48424e_25 a b
example : tests check_98bcad48424e_25 =
    [.chosen, .notExercised, .unused, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .chosen] := by rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第九条（节选）　农药经营者应当向农药使用者提供使用指导服务，包括准确说明农药的用途、使用方法、用量、安全间隔期、使用次数、中毒急救措施和其他注意事项，不得误导农药使用者扩大农药的使用范围、增加农药的施用剂量和次数。
相邻行为分别核对义务与禁止
-/
def check_7d44156e580f_9 : Rule :=
  ⟨⟨"农药经营者", .duty, "向农药使用者提供使用指导服务，包括准确说明农药的用途、使用方法、用量、安全间隔期、使用次数、中毒急救措施和其他注意事项"⟩, ⟨"", .ban, "误导农药使用者扩大农药的使用范围、增加农药的施用剂量和次数"⟩⟩
theorem rule_7d44156e580f_9 (a b : Evidence) :
    review check_7d44156e580f_9 a b =
      (interpret check_7d44156e580f_9.first.mode .yes, interpret check_7d44156e580f_9.second.mode .yes) ↔
      (a.applies check_7d44156e580f_9.first = .yes ∧ a.occurrence check_7d44156e580f_9.first = .yes) ∧
      (b.applies check_7d44156e580f_9.second = .yes ∧ b.occurrence check_7d44156e580f_9.second = .yes) :=
  review_iff check_7d44156e580f_9 a b
example : tests check_7d44156e580f_9 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第二十六条（节选）　违反国家有关法律、法规和本规定，侵犯教师合法权益的，教师有权举报、控告、起诉、申诉，有关部门应当受理并及时处理。
相邻行为分别核对权利与义务
-/
def check_de55a09ceed6_26 : Rule :=
  ⟨⟨"违反国家有关法律、法规和本规定，侵犯教师合法权益的，教师", .right, "举报、控告、起诉、申诉"⟩, ⟨"有关部门", .duty, "受理并及时处理"⟩⟩
theorem rule_de55a09ceed6_26 (a b : Evidence) :
    review check_de55a09ceed6_26 a b =
      (interpret check_de55a09ceed6_26.first.mode .yes, interpret check_de55a09ceed6_26.second.mode .yes) ↔
      (a.applies check_de55a09ceed6_26.first = .yes ∧ a.occurrence check_de55a09ceed6_26.first = .yes) ∧
      (b.applies check_de55a09ceed6_26.second = .yes ∧ b.occurrence check_de55a09ceed6_26.second = .yes) :=
  review_iff check_de55a09ceed6_26 a b
example : tests check_de55a09ceed6_26 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第五条（节选）　乡级人民政府应当对村民委员会工作给予指导、支持和帮助，但是不得干预法律、法规规定的属于村民自治范围内的事项。
相邻行为分别核对义务与禁止
-/
def check_338b9f9fd12f_5 : Rule :=
  ⟨⟨"乡级人民政府", .duty, "对村民委员会工作给予指导、支持和帮助"⟩, ⟨"但是", .ban, "干预法律、法规规定的属于村民自治范围内的事项"⟩⟩
theorem rule_338b9f9fd12f_5 (a b : Evidence) :
    review check_338b9f9fd12f_5 a b =
      (interpret check_338b9f9fd12f_5.first.mode .yes, interpret check_338b9f9fd12f_5.second.mode .yes) ↔
      (a.applies check_338b9f9fd12f_5.first = .yes ∧ a.occurrence check_338b9f9fd12f_5.first = .yes) ∧
      (b.applies check_338b9f9fd12f_5.second = .yes ∧ b.occurrence check_338b9f9fd12f_5.second = .yes) :=
  review_iff check_338b9f9fd12f_5 a b
example : tests check_338b9f9fd12f_5 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第七条（节选）　用户有权就建设工程质量问题，向建设、设计、施工单位查询，或者向建设行政主管部门等有关部门投诉，有关单位和部门应当负责处理。
相邻行为分别核对权利与义务
-/
def check_4b13c7f8c6f2_7 : Rule :=
  ⟨⟨"用户", .right, "就建设工程质量问题，向建设、设计、施工单位查询，或者向建设行政主管部门等有关部门投诉"⟩, ⟨"有关单位和部门", .duty, "负责处理"⟩⟩
theorem rule_4b13c7f8c6f2_7 (a b : Evidence) :
    review check_4b13c7f8c6f2_7 a b =
      (interpret check_4b13c7f8c6f2_7.first.mode .yes, interpret check_4b13c7f8c6f2_7.second.mode .yes) ↔
      (a.applies check_4b13c7f8c6f2_7.first = .yes ∧ a.occurrence check_4b13c7f8c6f2_7.first = .yes) ∧
      (b.applies check_4b13c7f8c6f2_7.second = .yes ∧ b.occurrence check_4b13c7f8c6f2_7.second = .yes) :=
  review_iff check_4b13c7f8c6f2_7 a b
example : tests check_4b13c7f8c6f2_7 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第三十九条（节选）　县级以上人民政府可以在公立医院设立专门区域或者建立专门的戒毒医疗机构，提供戒毒医疗服务，卫生、公安机关等部门应当加强业务指导并给予政策支持。
相邻行为分别核对可选行为与义务
-/
def check_0b7bf317dc4a_39 : Rule :=
  ⟨⟨"县级以上人民政府", .option, "在公立医院设立专门区域或者建立专门的戒毒医疗机构，提供戒毒医疗服务"⟩, ⟨"卫生、公安机关等部门", .duty, "加强业务指导并给予政策支持"⟩⟩
theorem rule_0b7bf317dc4a_39 (a b : Evidence) :
    review check_0b7bf317dc4a_39 a b =
      (interpret check_0b7bf317dc4a_39.first.mode .yes, interpret check_0b7bf317dc4a_39.second.mode .yes) ↔
      (a.applies check_0b7bf317dc4a_39.first = .yes ∧ a.occurrence check_0b7bf317dc4a_39.first = .yes) ∧
      (b.applies check_0b7bf317dc4a_39.second = .yes ∧ b.occurrence check_0b7bf317dc4a_39.second = .yes) :=
  review_iff check_0b7bf317dc4a_39 a b
example : tests check_0b7bf317dc4a_39 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第二十九条（节选）　州（市）、县（市、区）人民政府可以就保健补助、长寿补助标准作出具体规定，但不得低于省人民政府确定的补助标准。
相邻行为分别核对可选行为与禁止
-/
def check_7f478852bd49_29 : Rule :=
  ⟨⟨"州（市）、县（市、区）人民政府", .option, "就保健补助、长寿补助标准作出具体规定"⟩, ⟨"但", .ban, "低于省人民政府确定的补助标准"⟩⟩
theorem rule_7f478852bd49_29 (a b : Evidence) :
    review check_7f478852bd49_29 a b =
      (interpret check_7f478852bd49_29.first.mode .yes, interpret check_7f478852bd49_29.second.mode .yes) ↔
      (a.applies check_7f478852bd49_29.first = .yes ∧ a.occurrence check_7f478852bd49_29.first = .yes) ∧
      (b.applies check_7f478852bd49_29.second = .yes ∧ b.occurrence check_7f478852bd49_29.second = .yes) :=
  review_iff check_7f478852bd49_29 a b
example : tests check_7f478852bd49_29 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第七条（节选）　县级以上人民政府可以根据需要聘请社会各界人士担任特邀法制督察，特邀法制督察持《云南省特邀法制督察证》在本行政区域内执行职务，有权督促行政执法部门及其行政执法人员依法履行职责；
相邻行为分别核对可选行为与权利
-/
def check_c082dad216e7_7 : Rule :=
  ⟨⟨"县级以上人民政府", .option, "根据需要聘请社会各界人士担任特邀法制督察，特邀法制督察持《云南省特邀法制督察证》在本行政区域内执行职务"⟩, ⟨"", .right, "督促行政执法部门及其行政执法人员依法履行职责"⟩⟩
theorem rule_c082dad216e7_7 (a b : Evidence) :
    review check_c082dad216e7_7 a b =
      (interpret check_c082dad216e7_7.first.mode .yes, interpret check_c082dad216e7_7.second.mode .yes) ↔
      (a.applies check_c082dad216e7_7.first = .yes ∧ a.occurrence check_c082dad216e7_7.first = .yes) ∧
      (b.applies check_c082dad216e7_7.second = .yes ∧ b.occurrence check_c082dad216e7_7.second = .yes) :=
  review_iff check_c082dad216e7_7 a b
example : tests check_c082dad216e7_7 =
    [.chosen, .notExercised, .unused, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .chosen] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第十二条（节选）　县级以上人民政府林业草原主管部门或者自然保护地管理机构应当根据陆生野生动物重要栖息地情况，针对主要保护对象，制定栖息地保护方案，保护、恢复、改善陆生野生动物生存环境，提升栖息地质量，可以采取建立食源地、种植食源植物、配置巢箱、饮水槽等多种方式，营造适宜陆生野生动物生息繁衍的环境。
相邻行为分别核对义务与可选行为
-/
def check_70c04c95a4c5_12 : Rule :=
  ⟨⟨"县级以上人民政府林业草原主管部门或者自然保护地管理机构", .duty, "根据陆生野生动物重要栖息地情况，针对主要保护对象，制定栖息地保护方案，保护、恢复、改善陆生野生动物生存环境，提升栖息地质量"⟩, ⟨"", .option, "采取建立食源地、种植食源植物、配置巢箱、饮水槽等多种方式，营造适宜陆生野生动物生息繁衍的环境"⟩⟩
theorem rule_70c04c95a4c5_12 (a b : Evidence) :
    review check_70c04c95a4c5_12 a b =
      (interpret check_70c04c95a4c5_12.first.mode .yes, interpret check_70c04c95a4c5_12.second.mode .yes) ↔
      (a.applies check_70c04c95a4c5_12.first = .yes ∧ a.occurrence check_70c04c95a4c5_12.first = .yes) ∧
      (b.applies check_70c04c95a4c5_12.second = .yes ∧ b.occurrence check_70c04c95a4c5_12.second = .yes) :=
  review_iff check_70c04c95a4c5_12 a b
example : tests check_70c04c95a4c5_12 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第二十七条（节选）　各级人民政府、各部门、各单位应当坚持先有预算，后有支出的原则，支出必须按照批准的预算执行，加快预算执行进度，实现预算绩效目标。
相邻行为分别核对义务与义务
-/
def check_e7cdf2e70fbc_27 : Rule :=
  ⟨⟨"各级人民政府、各部门、各单位", .duty, "坚持先有预算，后有支出的原则"⟩, ⟨"支出", .duty, "按照批准的预算执行，加快预算执行进度，实现预算绩效目标"⟩⟩
theorem rule_e7cdf2e70fbc_27 (a b : Evidence) :
    review check_e7cdf2e70fbc_27 a b =
      (interpret check_e7cdf2e70fbc_27.first.mode .yes, interpret check_e7cdf2e70fbc_27.second.mode .yes) ↔
      (a.applies check_e7cdf2e70fbc_27.first = .yes ∧ a.occurrence check_e7cdf2e70fbc_27.first = .yes) ∧
      (b.applies check_e7cdf2e70fbc_27.second = .yes ∧ b.occurrence check_e7cdf2e70fbc_27.second = .yes) :=
  review_iff check_e7cdf2e70fbc_27 a b
example : tests check_e7cdf2e70fbc_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第四十八条（节选）　公安机关、人民检察院、人民法院在办理案件过程中发现实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的，应当予以训诫，并可以责令其接受家庭教育指导。
相邻行为分别核对义务与可选行为
-/
def check_ad2cf94bfbcd_48 : Rule :=
  ⟨⟨"公安机关、人民检察院、人民法院在办理案件过程中发现实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的，", .duty, "予以训诫"⟩, ⟨"并", .option, "责令其接受家庭教育指导"⟩⟩
theorem rule_ad2cf94bfbcd_48 (a b : Evidence) :
    review check_ad2cf94bfbcd_48 a b =
      (interpret check_ad2cf94bfbcd_48.first.mode .yes, interpret check_ad2cf94bfbcd_48.second.mode .yes) ↔
      (a.applies check_ad2cf94bfbcd_48.first = .yes ∧ a.occurrence check_ad2cf94bfbcd_48.first = .yes) ∧
      (b.applies check_ad2cf94bfbcd_48.second = .yes ∧ b.occurrence check_ad2cf94bfbcd_48.second = .yes) :=
  review_iff check_ad2cf94bfbcd_48 a b
example : tests check_ad2cf94bfbcd_48 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
