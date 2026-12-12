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

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第十九条（节选）　属于非国有的商铺房、古民居房的，应当督促责任人限期修复；
分句条件义务
-/
def check_58af7047817d_19 : Branch := ⟨.d, "属于非国有的商铺房、古民居房的", "", "督促责任人限期修复", ""⟩
theorem rule_58af7047817d_19 (e) :
    evaluate check_58af7047817d_19 e = .opposed ↔ Violated check_58af7047817d_19 e :=
  conflict_iff _ _
example : tests check_58af7047817d_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第十八条（节选）　物业服务企业为业主提供助老托幼、家政保洁、家电维修等个性化服务的，应当将个性化服务项目、收费标准等事项进行公示，按照自愿原则与业主另行约定。
分句条件义务
-/
def check_fc821af5943a_18 : Branch := ⟨.d, "物业服务企业为业主提供助老托幼、家政保洁、家电维修等个性化服务的", "", "将个性化服务项目、收费标准等事项进行公示，按照自愿原则与业主另行约定", ""⟩
theorem rule_fc821af5943a_18 (e) :
    evaluate check_fc821af5943a_18 e = .opposed ↔ Violated check_fc821af5943a_18 e :=
  conflict_iff _ _
example : tests check_fc821af5943a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第二十一条（节选）　物业服务企业在收取物业费前，应当将物业费收取的方式、标准、金额及期限向业主公示，不得擅自扩大收费范围、提高收费标准或者重复收费；
条件下的义务与禁止
-/
def check_fc821af5943a_21 : Branch := ⟨.db, "物业服务企业在收取物业费前", "", "将物业费收取的方式、标准、金额及期限向业主公示", "擅自扩大收费范围、提高收费标准或者重复收费"⟩
theorem rule_fc821af5943a_21 (e) :
    evaluate check_fc821af5943a_21 e = .opposed ↔ Violated check_fc821af5943a_21 e :=
  conflict_iff _ _
example : tests check_fc821af5943a_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第二十五条（节选）　城市新区开发、旧城区改建和新建住宅区、工业区以及其他大型公用建筑建设时，建设单位应当按照城市环境卫生专项规划及标准，配套建设垃圾中转站、公共厕所等环境卫生设施。
分句条件义务
-/
def check_ba2e2f132241_25 : Branch := ⟨.d, "城市新区开发、旧城区改建和新建住宅区、工业区以及其他大型公用建筑建设时", "建设单位", "按照城市环境卫生专项规划及标准，配套建设垃圾中转站、公共厕所等环境卫生设施", ""⟩
theorem rule_ba2e2f132241_25 (e) :
    evaluate check_ba2e2f132241_25 e = .opposed ↔ Violated check_ba2e2f132241_25 e :=
  conflict_iff _ _
example : tests check_ba2e2f132241_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第二十七条（节选）　任何单位和个人不得阻挠公共环境卫生设施的建设和改造，不得侵占、损坏或者擅自拆除、迁移、关闭各类环境卫生设施或者改变其功能。
两项禁止
-/
def check_ba2e2f132241_27 : Branch := ⟨.bb, "", "任何单位和个人", "阻挠公共环境卫生设施的建设和改造", "侵占、损坏或者擅自拆除、迁移、关闭各类环境卫生设施或者改变其功能"⟩
theorem rule_ba2e2f132241_27 (e) :
    evaluate check_ba2e2f132241_27 e = .opposed ↔ Violated check_ba2e2f132241_27 e :=
  conflict_iff _ _
example : tests check_ba2e2f132241_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第十五条（节选）　设计方案确需改变时，应当经原批准机关审批，并不得减少绿化指标。
条件下的义务与禁止
-/
def check_cf94f0279985_15 : Branch := ⟨.db, "设计方案确需改变时", "", "经原批准机关审批", "减少绿化指标"⟩
theorem rule_cf94f0279985_15 (e) :
    evaluate check_cf94f0279985_15 e = .opposed ↔ Violated check_cf94f0279985_15 e :=
  conflict_iff _ _
example : tests check_cf94f0279985_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
