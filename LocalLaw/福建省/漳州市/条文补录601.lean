import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第二十四条（节选）　因漳州古城保护利用需要征收、征用、租赁原住居民房屋的，所在地县级人民政府应当依法协商，采用安置、适当经济补偿等方式予以安排。
分句条件义务
-/
def check_ee2e672cd247_24 : Branch := ⟨.d, "因漳州古城保护利用需要征收、征用、租赁原住居民房屋的", "所在地县级人民政府", "依法协商，采用安置、适当经济补偿等方式予以安排", ""⟩
theorem rule_ee2e672cd247_24 (e) :
    evaluate check_ee2e672cd247_24 e = .opposed ↔ Violated check_ee2e672cd247_24 e :=
  conflict_iff _ _
example : tests check_ee2e672cd247_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第三十五条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议；
分句条件义务
-/
def check_a97c2fdcdf8b_35 : Branch := ⟨.d, "常务委员会会议审议法规案时", "", "邀请有关的市人民代表大会代表列席会议", ""⟩
theorem rule_a97c2fdcdf8b_35 (e) :
    evaluate check_a97c2fdcdf8b_35 e = .opposed ↔ Violated check_a97c2fdcdf8b_35 e :=
  conflict_iff _ _
example : tests check_a97c2fdcdf8b_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第十一条（节选）　进行评估时，应当充分听取相关单位和市民的意见。
分句条件义务
-/
def check_9d8a6119fcd8_11 : Branch := ⟨.d, "进行评估时", "", "充分听取相关单位和市民的意见", ""⟩
theorem rule_9d8a6119fcd8_11 (e) :
    evaluate check_9d8a6119fcd8_11 e = .opposed ↔ Violated check_9d8a6119fcd8_11 e :=
  conflict_iff _ _
example : tests check_9d8a6119fcd8_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第二十八条（节选）　超过三个月的，应当进行绿化、透水铺装或者遮盖。
分句条件义务
-/
def check_63f46cd41419_28 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、透水铺装或者遮盖", ""⟩
theorem rule_63f46cd41419_28 (e) :
    evaluate check_63f46cd41419_28 e = .opposed ↔ Violated check_63f46cd41419_28 e :=
  conflict_iff _ _
example : tests check_63f46cd41419_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第十二条（节选）　劝阻、制止无效的，应当及时报告县（区）人民政府确定的城市管理主管部门。
分句条件义务
-/
def check_9f76b7a09ac8_12 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告县（区）人民政府确定的城市管理主管部门", ""⟩
theorem rule_9f76b7a09ac8_12 (e) :
    evaluate check_9f76b7a09ac8_12 e = .opposed ↔ Violated check_9f76b7a09ac8_12 e :=
  conflict_iff _ _
example : tests check_9f76b7a09ac8_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第七条（节选）　不能直接利用的，应当进行综合利用或者无害化处置。
分句条件义务
-/
def check_06ea1a0f2454_7 : Branch := ⟨.d, "不能直接利用的", "", "进行综合利用或者无害化处置", ""⟩
theorem rule_06ea1a0f2454_7 (e) :
    evaluate check_06ea1a0f2454_7 e = .opposed ↔ Violated check_06ea1a0f2454_7 e :=
  conflict_iff _ _
example : tests check_06ea1a0f2454_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第十七条（节选）　任何单位和个人不得将危险废物、生活垃圾混入建筑垃圾，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。
两项禁止
-/
def check_06ea1a0f2454_17 : Branch := ⟨.bb, "", "任何单位和个人", "将危险废物、生活垃圾混入建筑垃圾", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾"⟩
theorem rule_06ea1a0f2454_17 (e) :
    evaluate check_06ea1a0f2454_17 e = .opposed ↔ Violated check_06ea1a0f2454_17 e :=
  conflict_iff _ _
example : tests check_06ea1a0f2454_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第二十三条（节选）　建筑垃圾消纳场达到原设计消纳容量或者因其他原因无法继续消纳建筑垃圾的，应当在拟停止消纳三十日前书面报告市人民政府城市管理主管部门和市人民政府生态环境主管部门；
分句条件义务
-/
def check_06ea1a0f2454_23 : Branch := ⟨.d, "建筑垃圾消纳场达到原设计消纳容量或者因其他原因无法继续消纳建筑垃圾的", "", "在拟停止消纳三十日前书面报告市人民政府城市管理主管部门和市人民政府生态环境主管部门", ""⟩
theorem rule_06ea1a0f2454_23 (e) :
    evaluate check_06ea1a0f2454_23 e = .opposed ↔ Violated check_06ea1a0f2454_23 e :=
  conflict_iff _ _
example : tests check_06ea1a0f2454_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第二十四条（节选）　有关部门接到举报、投诉后，应当依法及时处理，并对举报、投诉人的相关信息予以保密。
条件下的两项义务
-/
def check_5385b59c8073_24 : Branch := ⟨.dd, "有关部门接到举报、投诉后", "", "依法及时处理", "对举报、投诉人的相关信息予以保密"⟩
theorem rule_5385b59c8073_24 (e) :
    evaluate check_5385b59c8073_24 e = .opposed ↔ Violated check_5385b59c8073_24 e :=
  conflict_iff _ _
example : tests check_5385b59c8073_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第二十一条（节选）　对责任主体不明确或者发生海洋突发环境事件的，所在地县级人民政府及其有关部门应当依法采取有效措施，解除或者减轻危害。
分句条件义务
-/
def check_d9b4be4ef8e4_21 : Branch := ⟨.d, "对责任主体不明确或者发生海洋突发环境事件的", "所在地县级人民政府及其有关部门", "依法采取有效措施，解除或者减轻危害", ""⟩
theorem rule_d9b4be4ef8e4_21 (e) :
    evaluate check_d9b4be4ef8e4_21 e = .opposed ↔ Violated check_d9b4be4ef8e4_21 e :=
  conflict_iff _ _
example : tests check_d9b4be4ef8e4_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第二十条（节选）　管理责任人发现投放的生活垃圾不符合分类要求的，应当要求投放人改正；
分句条件义务
-/
def check_cbaa54626751_20 : Branch := ⟨.d, "管理责任人发现投放的生活垃圾不符合分类要求的", "", "要求投放人改正", ""⟩
theorem rule_cbaa54626751_20 (e) :
    evaluate check_cbaa54626751_20 e = .opposed ↔ Violated check_cbaa54626751_20 e :=
  conflict_iff _ _
example : tests check_cbaa54626751_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第七条（节选）　任何单位和个人不得损毁、涂改或者擅自移动地理界标、警示标志，不得侵占、破坏隔离防护、视频监控、监测预警等设施。
两项禁止
-/
def check_2b80cc9487a2_7 : Branch := ⟨.bb, "", "任何单位和个人", "损毁、涂改或者擅自移动地理界标、警示标志", "侵占、破坏隔离防护、视频监控、监测预警等设施"⟩
theorem rule_2b80cc9487a2_7 (e) :
    evaluate check_2b80cc9487a2_7 e = .opposed ↔ Violated check_2b80cc9487a2_7 e :=
  conflict_iff _ _
example : tests check_2b80cc9487a2_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
原文节选
第十六条（节选）　取得科研奖项成果的，应当给予奖励。
分句条件义务
-/
def check_711183634ab7_16 : Branch := ⟨.d, "取得科研奖项成果的", "", "给予奖励", ""⟩
theorem rule_711183634ab7_16 (e) :
    evaluate check_711183634ab7_16 e = .opposed ↔ Violated check_711183634ab7_16 e :=
  conflict_iff _ _
example : tests check_711183634ab7_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
