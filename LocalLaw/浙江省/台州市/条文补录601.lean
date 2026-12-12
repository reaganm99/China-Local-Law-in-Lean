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

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第二十条（节选）　各级人民政府和部门应当为传统建筑工匠参与维护修缮提供便利，不得设置排斥或者限制条件。
义务与禁止
-/
def check_eb7ff3bd2059_20 : Branch := ⟨.db, "", "各级人民政府和部门", "为传统建筑工匠参与维护修缮提供便利", "设置排斥或者限制条件"⟩
theorem rule_eb7ff3bd2059_20 (e) :
    evaluate check_eb7ff3bd2059_20 e = .opposed ↔ Violated check_eb7ff3bd2059_20 e :=
  conflict_iff _ _
example : tests check_eb7ff3bd2059_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第二十五条（节选）　实施公共服务设施更新的，应当按照民生需求优化功能、丰富供给，补足便民服务设施。
分句条件义务
-/
def check_4464008d9449_25 : Branch := ⟨.d, "实施公共服务设施更新的", "", "按照民生需求优化功能、丰富供给，补足便民服务设施", ""⟩
theorem rule_4464008d9449_25 (e) :
    evaluate check_4464008d9449_25 e = .opposed ↔ Violated check_4464008d9449_25 e :=
  conflict_iff _ _
example : tests check_4464008d9449_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第十八条（节选）　有关部门和乡（镇）人民政府、街道办事处的检查人员发现居住出租房屋内存在违规停放电动车、违规使用液化石油气罐或者电热器具等安全隐患的，应当督促出租人和承租人立即整改；
分句条件义务
-/
def check_b2492acd9a8e_18 : Branch := ⟨.d, "有关部门和乡（镇）人民政府、街道办事处的检查人员发现居住出租房屋内存在违规停放电动车、违规使用液化石油气罐或者电热器具等安全隐患的", "", "督促出租人和承租人立即整改", ""⟩
theorem rule_b2492acd9a8e_18 (e) :
    evaluate check_b2492acd9a8e_18 e = .opposed ↔ Violated check_b2492acd9a8e_18 e :=
  conflict_iff _ _
example : tests check_b2492acd9a8e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第十九条（节选）　调整属于国有资产的公共服务设施或者城乡社区公共资源用途的，应当依法优先用于养老服务；
分句条件义务
-/
def check_173307afd12c_19 : Branch := ⟨.d, "调整属于国有资产的公共服务设施或者城乡社区公共资源用途的", "", "依法优先用于养老服务", ""⟩
theorem rule_173307afd12c_19 (e) :
    evaluate check_173307afd12c_19 e = .opposed ↔ Violated check_173307afd12c_19 e :=
  conflict_iff _ _
example : tests check_173307afd12c_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第十一条（节选）　浙东唐诗之路文化资源保护利用规划经批准公布后，应当严格执行，不得擅自修改；
条件下的义务与禁止
-/
def check_ac19a48ff19b_11 : Branch := ⟨.db, "浙东唐诗之路文化资源保护利用规划经批准公布后", "", "严格执行", "擅自修改"⟩
theorem rule_ac19a48ff19b_11 (e) :
    evaluate check_ac19a48ff19b_11 e = .opposed ↔ Violated check_ac19a48ff19b_11 e :=
  conflict_iff _ _
example : tests check_ac19a48ff19b_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第四十四条（节选）　物业服务人应当为业主和非业主使用人装修房屋提供便利，不得指定装修企业或者要求购买指定装修材料。
义务与禁止
-/
def check_2a6797460486_44 : Branch := ⟨.db, "", "物业服务人", "为业主和非业主使用人装修房屋提供便利", "指定装修企业或者要求购买指定装修材料"⟩
theorem rule_2a6797460486_44 (e) :
    evaluate check_2a6797460486_44 e = .opposed ↔ Violated check_2a6797460486_44 e :=
  conflict_iff _ _
example : tests check_2a6797460486_44 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第四十八条（节选）　按照简易程序使用物业专项维修资金的，应当将维修内容、维修预算、维修单位等事项在物业管理区域内的显著位置公示，并在物业专项维修资金拨付使用完毕后一个月内将维修资金使用总额以及业主分摊情况向全体业主公告。
条件下的两项义务
-/
def check_2a6797460486_48 : Branch := ⟨.dd, "按照简易程序使用物业专项维修资金的", "", "将维修内容、维修预算、维修单位等事项在物业管理区域内的显著位置公示", "在物业专项维修资金拨付使用完毕后一个月内将维修资金使用总额以及业主分摊情况向全体业主公告"⟩
theorem rule_2a6797460486_48 (e) :
    evaluate check_2a6797460486_48 e = .opposed ↔ Violated check_2a6797460486_48 e :=
  conflict_iff _ _
example : tests check_2a6797460486_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第十八条（节选）　按照简易程序使用物业专项维修资金的，应当将维修内容、维修预算、维修单位等事项在物业管理区域内的显著位置公示，并在物业专项维修资金拨付使用完毕后一个月内将维修资金使用总额以及业主分摊情况向全体业主公告。
条件下的两项义务
-/
def check_8fe19cdc3d45_18 : Branch := ⟨.dd, "按照简易程序使用物业专项维修资金的", "", "将维修内容、维修预算、维修单位等事项在物业管理区域内的显著位置公示", "在物业专项维修资金拨付使用完毕后一个月内将维修资金使用总额以及业主分摊情况向全体业主公告"⟩
theorem rule_8fe19cdc3d45_18 (e) :
    evaluate check_8fe19cdc3d45_18 e = .opposed ↔ Violated check_8fe19cdc3d45_18 e :=
  conflict_iff _ _
example : tests check_8fe19cdc3d45_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第二十五条（节选）　对依法查封电梯需要当地人民政府和有关部门支持、配合时，特种设备安全监督管理部门应当报告当地人民政府，并通知有关部门。
条件下的两项义务
-/
def check_8fe19cdc3d45_25 : Branch := ⟨.dd, "对依法查封电梯需要当地人民政府和有关部门支持、配合时", "特种设备安全监督管理部门", "报告当地人民政府", "通知有关部门"⟩
theorem rule_8fe19cdc3d45_25 (e) :
    evaluate check_8fe19cdc3d45_25 e = .opposed ↔ Violated check_8fe19cdc3d45_25 e :=
  conflict_iff _ _
example : tests check_8fe19cdc3d45_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第二十六条（节选）　不属于本部门职责的，应当及时移交有关部门处理，并告知举报人。
条件下的两项义务
-/
def check_8fe19cdc3d45_26 : Branch := ⟨.dd, "不属于本部门职责的", "", "及时移交有关部门处理", "告知举报人"⟩
theorem rule_8fe19cdc3d45_26 (e) :
    evaluate check_8fe19cdc3d45_26 e = .opposed ↔ Violated check_8fe19cdc3d45_26 e :=
  conflict_iff _ _
example : tests check_8fe19cdc3d45_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第八条（节选）　确需对规划内容进行修改的，应当按照规定程序报请批准。
分句条件义务
-/
def check_898bf84f1a66_8 : Branch := ⟨.d, "确需对规划内容进行修改的", "", "按照规定程序报请批准", ""⟩
theorem rule_898bf84f1a66_8 (e) :
    evaluate check_898bf84f1a66_8 e = .opposed ↔ Violated check_898bf84f1a66_8 e :=
  conflict_iff _ _
example : tests check_898bf84f1a66_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第十二条（节选）　城墙保护范围内已经存在的建（构）筑物确需改建、扩建的，必须保证城墙的安全，并严格按照文物保护法的规定办理审批手续。
条件下的两项义务
-/
def check_898bf84f1a66_12 : Branch := ⟨.dd, "城墙保护范围内已经存在的建（构）筑物确需改建、扩建的", "", "保证城墙的安全", "严格按照文物保护法的规定办理审批手续"⟩
theorem rule_898bf84f1a66_12 (e) :
    evaluate check_898bf84f1a66_12 e = .opposed ↔ Violated check_898bf84f1a66_12 e :=
  conflict_iff _ _
example : tests check_898bf84f1a66_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
