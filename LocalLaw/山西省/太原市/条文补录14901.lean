import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第三十七条（节选）　公民、法人或者其他组织应当尊重、配合开展医疗急救服务，合理、规范、有序使用医疗急救资源，自觉维护医疗急救秩序。
明示主体的整句履行义务
-/
def check_02613bc8e383_37 : Rule :=
  ⟨"公民、法人或者其他组织", "公民、法人或者其他组织", "", "尊重、配合开展医疗急救服务，合理、规范、有序使用医疗急救资源，自觉维护医疗急救秩序", .duty⟩
theorem rule_02613bc8e383_37 (e : Evidence) :
    review check_02613bc8e383_37 e = outcome check_02613bc8e383_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_02613bc8e383_37.context = .yes ∧ e.party check_02613bc8e383_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02613bc8e383_37.action = .yes ∧ qualification check_02613bc8e383_37 e = .yes :=
  review_iff check_02613bc8e383_37 e
example : tests check_02613bc8e383_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当对符合条件的残疾人参加城乡居民基本医疗保险以及城乡居民基本养老保险的个人缴费部分，按照国家规定给予补贴。
明示主体的整句履行义务
-/
def check_5adcd3d18e69_37 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "对符合条件的残疾人参加城乡居民基本医疗保险以及城乡居民基本养老保险的个人缴费部分，按照国家规定给予补贴", .duty⟩
theorem rule_5adcd3d18e69_37 (e : Evidence) :
    review check_5adcd3d18e69_37 e = outcome check_5adcd3d18e69_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5adcd3d18e69_37.context = .yes ∧ e.party check_5adcd3d18e69_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5adcd3d18e69_37.action = .yes ∧ qualification check_5adcd3d18e69_37 e = .yes :=
  review_iff check_5adcd3d18e69_37 e
example : tests check_5adcd3d18e69_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第十二条（节选）　房屋租赁、职业介绍等中介服务机构应当将房屋出租人和承租房屋的流动人口、用人单位及其录用流动人口的信息定期报送所在地公安派出所。
明示主体的整句履行义务
-/
def check_66864027d765_12 : Rule :=
  ⟨"房屋租赁、职业介绍等中介服务机构", "房屋租赁、职业介绍等中介服务机构", "", "将房屋出租人和承租房屋的流动人口、用人单位及其录用流动人口的信息定期报送所在地公安派出所", .duty⟩
theorem rule_66864027d765_12 (e : Evidence) :
    review check_66864027d765_12 e = outcome check_66864027d765_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_66864027d765_12.context = .yes ∧ e.party check_66864027d765_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66864027d765_12.action = .yes ∧ qualification check_66864027d765_12 e = .yes :=
  review_iff check_66864027d765_12 e
example : tests check_66864027d765_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第二十一条（节选）　市公安机关交通管理部门可以在派出所、销售企业、居民委员会等设立电动自行车临时登记点。
明示主体的整句选择办理
-/
def check_034014c7c57e_21 : Rule :=
  ⟨"市公安机关交通管理部门", "市公安机关交通管理部门", "", "在派出所、销售企业、居民委员会等设立电动自行车临时登记点", .choice⟩
theorem rule_034014c7c57e_21 (e : Evidence) :
    review check_034014c7c57e_21 e = outcome check_034014c7c57e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_034014c7c57e_21.context = .yes ∧ e.party check_034014c7c57e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_034014c7c57e_21.action = .yes ∧ qualification check_034014c7c57e_21 e = .yes :=
  review_iff check_034014c7c57e_21 e
example : tests check_034014c7c57e_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第五十一条（节选）　公安机关交通管理部门应当合理设置快速理赔服务站点，方便交通事故处理。
明示主体的整句履行义务
-/
def check_58a46af76686_51 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "合理设置快速理赔服务站点，方便交通事故处理", .duty⟩
theorem rule_58a46af76686_51 (e : Evidence) :
    review check_58a46af76686_51 e = outcome check_58a46af76686_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_58a46af76686_51.context = .yes ∧ e.party check_58a46af76686_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58a46af76686_51.action = .yes ∧ qualification check_58a46af76686_51 e = .yes :=
  review_iff check_58a46af76686_51 e
example : tests check_58a46af76686_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
