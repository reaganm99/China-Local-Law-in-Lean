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

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第十六条（节选）　已造成损害的，应当限期治理。
分句条件义务
-/
def check_f3c4a32e9515_16 : Branch := ⟨.d, "已造成损害的", "", "限期治理", ""⟩
theorem rule_f3c4a32e9515_16 (e) :
    evaluate check_f3c4a32e9515_16 e = .opposed ↔ Violated check_f3c4a32e9515_16 e :=
  conflict_iff _ _
example : tests check_f3c4a32e9515_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第二十三条（节选）　存在安全隐患的，应当及时加固或者拆除；
分句条件义务
-/
def check_23f7c63f326b_23 : Branch := ⟨.d, "存在安全隐患的", "", "及时加固或者拆除", ""⟩
theorem rule_23f7c63f326b_23 (e) :
    evaluate check_23f7c63f326b_23 e = .opposed ↔ Violated check_23f7c63f326b_23 e :=
  conflict_iff _ _
example : tests check_23f7c63f326b_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第十五条（节选）　涉及其他有关方面事项的，应当征求有关机关和组织的意见。
分句条件义务
-/
def check_84393de6381b_15 : Branch := ⟨.d, "涉及其他有关方面事项的", "", "征求有关机关和组织的意见", ""⟩
theorem rule_84393de6381b_15 (e) :
    evaluate check_84393de6381b_15 e = .opposed ↔ Violated check_84393de6381b_15 e :=
  conflict_iff _ _
example : tests check_84393de6381b_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_84393de6381b_26 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_84393de6381b_26 (e) :
    evaluate check_84393de6381b_26 e = .opposed ↔ Violated check_84393de6381b_26 e :=
  conflict_iff _ _
example : tests check_84393de6381b_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第十六条（节选）　对符合确定条件的，应当采取先予保护措施，并履行申报确定程序。
条件下的两项义务
-/
def check_52afc730ab25_16 : Branch := ⟨.dd, "对符合确定条件的", "", "采取先予保护措施", "履行申报确定程序"⟩
theorem rule_52afc730ab25_16 (e) :
    evaluate check_52afc730ab25_16 e = .opposed ↔ Violated check_52afc730ab25_16 e :=
  conflict_iff _ _
example : tests check_52afc730ab25_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第二十三条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑结构或者使用性质的，应当经市、旗（市、区）人民政府住房和城乡建设主管部门会同同级文物主管部门批准，并依照有关法律、法规的规定办理相关手续。
条件下的两项义务
-/
def check_52afc730ab25_23 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑结构或者使用性质的", "", "经市、旗（市、区）人民政府住房和城乡建设主管部门会同同级文物主管部门批准", "依照有关法律、法规的规定办理相关手续"⟩
theorem rule_52afc730ab25_23 (e) :
    evaluate check_52afc730ab25_23 e = .opposed ↔ Violated check_52afc730ab25_23 e :=
  conflict_iff _ _
example : tests check_52afc730ab25_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第二十四条（节选）　历史建筑有损毁危险的，历史建筑的保护责任人应当立即组织抢险保护，并向市、旗（市、区）人民政府住房和城乡建设主管部门和文物主管部门报告。
条件下的两项义务
-/
def check_52afc730ab25_24 : Branch := ⟨.dd, "历史建筑有损毁危险的", "历史建筑的保护责任人", "立即组织抢险保护", "向市、旗（市、区）人民政府住房和城乡建设主管部门和文物主管部门报告"⟩
theorem rule_52afc730ab25_24 (e) :
    evaluate check_52afc730ab25_24 e = .opposed ↔ Violated check_52afc730ab25_24 e :=
  conflict_iff _ _
example : tests check_52afc730ab25_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第二十二条（节选）　犬只死亡的，养犬人和动物诊疗机构应当及时报告农牧部门，并在其监督下进行无害化处理。
条件下的两项义务
-/
def check_3802efd37c2e_22 : Branch := ⟨.dd, "犬只死亡的", "养犬人和动物诊疗机构", "及时报告农牧部门", "在其监督下进行无害化处理"⟩
theorem rule_3802efd37c2e_22 (e) :
    evaluate check_3802efd37c2e_22 e = .opposed ↔ Violated check_3802efd37c2e_22 e :=
  conflict_iff _ _
example : tests check_3802efd37c2e_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第三十条（节选）　拆除建筑物或者构筑物时，应当采用隔离、洒水等降噪、降尘措施，并及时清理废弃物；
条件下的两项义务
-/
def check_41f11edd2e60_30 : Branch := ⟨.dd, "拆除建筑物或者构筑物时", "", "采用隔离、洒水等降噪、降尘措施", "及时清理废弃物"⟩
theorem rule_41f11edd2e60_30 (e) :
    evaluate check_41f11edd2e60_30 e = .opposed ↔ Violated check_41f11edd2e60_30 e :=
  conflict_iff _ _
example : tests check_41f11edd2e60_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第十七条（节选）　没有约定或者约定不明的，应当依法经业主同意；
分句条件义务
-/
def check_cfd7fc1dd184_17 : Branch := ⟨.d, "没有约定或者约定不明的", "", "依法经业主同意", ""⟩
theorem rule_cfd7fc1dd184_17 (e) :
    evaluate check_cfd7fc1dd184_17 e = .opposed ↔ Violated check_cfd7fc1dd184_17 e :=
  conflict_iff _ _
example : tests check_cfd7fc1dd184_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第二十三条（节选）　采矿权人停办或者关闭矿山前，应当按照规定期限完成矿山地质环境治理恢复、土地复垦和地质灾害治理，并接受所在地旗（市、区）人民政府自然资源主管部门的监督检查。
条件下的两项义务
-/
def check_9440267c77ff_23 : Branch := ⟨.dd, "采矿权人停办或者关闭矿山前", "", "按照规定期限完成矿山地质环境治理恢复、土地复垦和地质灾害治理", "接受所在地旗（市、区）人民政府自然资源主管部门的监督检查"⟩
theorem rule_9440267c77ff_23 (e) :
    evaluate check_9440267c77ff_23 e = .opposed ↔ Violated check_9440267c77ff_23 e :=
  conflict_iff _ _
example : tests check_9440267c77ff_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第十八条（节选）　市、旗（市、区）人民政府文化主管部门应当对非物质文化遗产代表性传承人使用传习补助经费的过程进行监管，不得截留、挪用、挤占非物质文化遗产代表性传承人保护管理经费。
义务与禁止
-/
def check_091e3df74af0_18 : Branch := ⟨.db, "", "市、旗（市、区）人民政府文化主管部门", "对非物质文化遗产代表性传承人使用传习补助经费的过程进行监管", "截留、挪用、挤占非物质文化遗产代表性传承人保护管理经费"⟩
theorem rule_091e3df74af0_18 (e) :
    evaluate check_091e3df74af0_18 e = .opposed ↔ Violated check_091e3df74af0_18 e :=
  conflict_iff _ _
example : tests check_091e3df74af0_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
