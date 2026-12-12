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

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第十一条（节选）　市和县、区人民政府及其有关部门应当平等对待各类市场主体，不得制定和实施歧视性政策。
义务与禁止
-/
def check_6de6d2071930_11 : Branch := ⟨.db, "", "市和县、区人民政府及其有关部门", "平等对待各类市场主体", "制定和实施歧视性政策"⟩
theorem rule_6de6d2071930_11 (e) :
    evaluate check_6de6d2071930_11 e = .opposed ↔ Violated check_6de6d2071930_11 e :=
  conflict_iff _ _
example : tests check_6de6d2071930_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第二十一条（节选）　携带未在本市登记的犬只进入本市重点管理区的，应当持有犬只免疫证明，并遵守重点管理区的养犬管理规定；
条件下的两项义务
-/
def check_50f446337642_21 : Branch := ⟨.dd, "携带未在本市登记的犬只进入本市重点管理区的", "", "持有犬只免疫证明", "遵守重点管理区的养犬管理规定"⟩
theorem rule_50f446337642_21 (e) :
    evaluate check_50f446337642_21 e = .opposed ↔ Violated check_50f446337642_21 e :=
  conflict_iff _ _
example : tests check_50f446337642_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第二十二条（节选）　携带外出的，应当为犬只佩戴嘴套并束犬绳或者装入犬笼。
分句条件义务
-/
def check_50f446337642_22 : Branch := ⟨.d, "携带外出的", "", "为犬只佩戴嘴套并束犬绳或者装入犬笼", ""⟩
theorem rule_50f446337642_22 (e) :
    evaluate check_50f446337642_22 e = .opposed ↔ Violated check_50f446337642_22 e :=
  conflict_iff _ _
example : tests check_50f446337642_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第二十六条（节选）　养犬人领回犬只的，应当按照有关规定承担犬只在收容场所发生的饲养等费用；
分句条件义务
-/
def check_50f446337642_26 : Branch := ⟨.d, "养犬人领回犬只的", "", "按照有关规定承担犬只在收容场所发生的饲养等费用", ""⟩
theorem rule_50f446337642_26 (e) :
    evaluate check_50f446337642_26 e = .opposed ↔ Violated check_50f446337642_26 e :=
  conflict_iff _ _
example : tests check_50f446337642_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文节选
第十七条（节选）　发现其身体、心理状况不适合从事驾驶的，应当及时调整工作岗位或者暂停工作。
分句条件义务
-/
def check_aac4e6e41bc1_17 : Branch := ⟨.d, "发现其身体、心理状况不适合从事驾驶的", "", "及时调整工作岗位或者暂停工作", ""⟩
theorem rule_aac4e6e41bc1_17 (e) :
    evaluate check_aac4e6e41bc1_17 e = .opposed ↔ Violated check_aac4e6e41bc1_17 e :=
  conflict_iff _ _
example : tests check_aac4e6e41bc1_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第七条（节选）　新建、改建住宅的，建设单位应当在住宅阳台、露台等用水部位单独设置污水管网，并接入统一的污水收集系统。
条件下的两项义务
-/
def check_0ab94f3eed60_7 : Branch := ⟨.dd, "新建、改建住宅的", "建设单位", "在住宅阳台、露台等用水部位单独设置污水管网", "接入统一的污水收集系统"⟩
theorem rule_0ab94f3eed60_7 (e) :
    evaluate check_0ab94f3eed60_7 e = .opposed ↔ Violated check_0ab94f3eed60_7 e :=
  conflict_iff _ _
example : tests check_0ab94f3eed60_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第十六条（节选）　发现雨水管道和污水管道相互混接、混排的，应当及时报告城市生活污水排放主管部门。
分句条件义务
-/
def check_0ab94f3eed60_16 : Branch := ⟨.d, "发现雨水管道和污水管道相互混接、混排的", "", "及时报告城市生活污水排放主管部门", ""⟩
theorem rule_0ab94f3eed60_16 (e) :
    evaluate check_0ab94f3eed60_16 e = .opposed ↔ Violated check_0ab94f3eed60_16 e :=
  conflict_iff _ _
example : tests check_0ab94f3eed60_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第二十条（节选）　附属绿化工程因季节原因不能同时交付使用的，应当向城市绿化行政主管部门说明情况，并在主体工程交付使用后的六个月内交付使用。
条件下的两项义务
-/
def check_118ab32d3244_20 : Branch := ⟨.dd, "附属绿化工程因季节原因不能同时交付使用的", "", "向城市绿化行政主管部门说明情况", "在主体工程交付使用后的六个月内交付使用"⟩
theorem rule_118ab32d3244_20 (e) :
    evaluate check_118ab32d3244_20 e = .opposed ↔ Violated check_118ab32d3244_20 e :=
  conflict_iff _ _
example : tests check_118ab32d3244_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第十条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_94eb813a40e6_10 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_94eb813a40e6_10 (e) :
    evaluate check_94eb813a40e6_10 e = .opposed ↔ Violated check_94eb813a40e6_10 e :=
  conflict_iff _ _
example : tests check_94eb813a40e6_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第二十二条（节选）　采用人工方式清扫的，应当符合市容和环境卫生作业服务规范。
分句条件义务
-/
def check_94eb813a40e6_22 : Branch := ⟨.d, "采用人工方式清扫的", "", "符合市容和环境卫生作业服务规范", ""⟩
theorem rule_94eb813a40e6_22 (e) :
    evaluate check_94eb813a40e6_22 e = .opposed ↔ Violated check_94eb813a40e6_22 e :=
  conflict_iff _ _
example : tests check_94eb813a40e6_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第二十三条（节选）　不能完成的，应当对树穴和栽种土采取覆盖等有效抑尘、控尘措施。
分句条件义务
-/
def check_94eb813a40e6_23 : Branch := ⟨.d, "不能完成的", "", "对树穴和栽种土采取覆盖等有效抑尘、控尘措施", ""⟩
theorem rule_94eb813a40e6_23 (e) :
    evaluate check_94eb813a40e6_23 e = .opposed ↔ Violated check_94eb813a40e6_23 e :=
  conflict_iff _ _
example : tests check_94eb813a40e6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第二十五条（节选）　超过三个月的，应当进行临时绿化、铺装或者遮盖。
分句条件义务
-/
def check_94eb813a40e6_25 : Branch := ⟨.d, "超过三个月的", "", "进行临时绿化、铺装或者遮盖", ""⟩
theorem rule_94eb813a40e6_25 (e) :
    evaluate check_94eb813a40e6_25 e = .opposed ↔ Violated check_94eb813a40e6_25 e :=
  conflict_iff _ _
example : tests check_94eb813a40e6_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第十七条（节选）　对相关业主造成不利影响的，应当依法给予适当经济补偿或者采取其他补救措施。
分句条件义务
-/
def check_39a349172ede_17 : Branch := ⟨.d, "对相关业主造成不利影响的", "", "依法给予适当经济补偿或者采取其他补救措施", ""⟩
theorem rule_39a349172ede_17 (e) :
    evaluate check_39a349172ede_17 e = .opposed ↔ Violated check_39a349172ede_17 e :=
  conflict_iff _ _
example : tests check_39a349172ede_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第二十二条（节选）　联合审查通过后，申请人应当通知土建施工单位开工，并告知县、区住房和城乡建设部门。
条件下的两项义务
-/
def check_39a349172ede_22 : Branch := ⟨.dd, "联合审查通过后", "申请人", "通知土建施工单位开工", "告知县、区住房和城乡建设部门"⟩
theorem rule_39a349172ede_22 (e) :
    evaluate check_39a349172ede_22 e = .opposed ↔ Violated check_39a349172ede_22 e :=
  conflict_iff _ _
example : tests check_39a349172ede_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第六条（节选）　生态环境主管部门和其他有关部门接到投诉举报后，应当依照有关规定处理，并将处理结果及时反馈投诉举报人。
条件下的两项义务
-/
def check_d9ed3b481b33_6 : Branch := ⟨.dd, "生态环境主管部门和其他有关部门接到投诉举报后", "", "依照有关规定处理", "将处理结果及时反馈投诉举报人"⟩
theorem rule_d9ed3b481b33_6 (e) :
    evaluate check_d9ed3b481b33_6 e = .opposed ↔ Violated check_d9ed3b481b33_6 e :=
  conflict_iff _ _
example : tests check_d9ed3b481b33_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第十五条（节选）　餐饮、娱乐、宾馆等经营服务单位应当采取环保提示、价格优惠等方式引导消费者减少垃圾的产生，不得主动提供一次性用品。
义务与禁止
-/
def check_31ab88d00845_15 : Branch := ⟨.db, "", "餐饮、娱乐、宾馆等经营服务单位", "采取环保提示、价格优惠等方式引导消费者减少垃圾的产生", "主动提供一次性用品"⟩
theorem rule_31ab88d00845_15 (e) :
    evaluate check_31ab88d00845_15 e = .opposed ↔ Violated check_31ab88d00845_15 e :=
  conflict_iff _ _
example : tests check_31ab88d00845_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第二十八条（节选）　生活垃圾收集、运输单位发现责任区交付的生活垃圾不符合分类要求的，应当要求交付单位改正；
分句条件义务
-/
def check_31ab88d00845_28 : Branch := ⟨.d, "生活垃圾收集、运输单位发现责任区交付的生活垃圾不符合分类要求的", "", "要求交付单位改正", ""⟩
theorem rule_31ab88d00845_28 (e) :
    evaluate check_31ab88d00845_28 e = .opposed ↔ Violated check_31ab88d00845_28 e :=
  conflict_iff _ _
example : tests check_31ab88d00845_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
