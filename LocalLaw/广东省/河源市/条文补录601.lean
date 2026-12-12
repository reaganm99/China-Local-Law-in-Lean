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

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第二十条（节选）　乡镇人民政府接到报告后，应当及时协调相关部门到场依法处理。
分句条件义务
-/
def check_c1ef0ed3419a_20 : Branch := ⟨.d, "乡镇人民政府接到报告后", "", "及时协调相关部门到场依法处理", ""⟩
theorem rule_c1ef0ed3419a_20 (e) :
    evaluate check_c1ef0ed3419a_20 e = .opposed ↔ Violated check_c1ef0ed3419a_20 e :=
  conflict_iff _ _
example : tests check_c1ef0ed3419a_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第六十条（节选）　地方性法规被修改的，应当公布新的法规文本。
分句条件义务
-/
def check_e7f25b64f67b_60 : Branch := ⟨.d, "地方性法规被修改的", "", "公布新的法规文本", ""⟩
theorem rule_e7f25b64f67b_60 (e) :
    evaluate check_e7f25b64f67b_60 e = .opposed ↔ Violated check_e7f25b64f67b_60 e :=
  conflict_iff _ _
example : tests check_e7f25b64f67b_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第十一条（节选）　自然资源主管部门接到举报后，应当依法核查处理举报事项；
分句条件义务
-/
def check_ba3344b437b2_11 : Branch := ⟨.d, "自然资源主管部门接到举报后", "", "依法核查处理举报事项", ""⟩
theorem rule_ba3344b437b2_11 (e) :
    evaluate check_ba3344b437b2_11 e = .opposed ↔ Violated check_ba3344b437b2_11 e :=
  conflict_iff _ _
example : tests check_ba3344b437b2_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第二十二条（节选）　单位和个人收藏的已经登记的重点保护恐龙化石损毁、失窃或者遗失的，应当立即向当地自然资源主管部门报告；
分句条件义务
-/
def check_ba3344b437b2_22 : Branch := ⟨.d, "单位和个人收藏的已经登记的重点保护恐龙化石损毁、失窃或者遗失的", "", "立即向当地自然资源主管部门报告", ""⟩
theorem rule_ba3344b437b2_22 (e) :
    evaluate check_ba3344b437b2_22 e = .opposed ↔ Violated check_ba3344b437b2_22 e :=
  conflict_iff _ _
example : tests check_ba3344b437b2_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第十五条（节选）　建设工程施工单位不能在四十八小时内开工建设的，应当采取覆盖等扬尘污染防治措施。
分句条件义务
-/
def check_e5f345f5d0d8_15 : Branch := ⟨.d, "建设工程施工单位不能在四十八小时内开工建设的", "", "采取覆盖等扬尘污染防治措施", ""⟩
theorem rule_e5f345f5d0d8_15 (e) :
    evaluate check_e5f345f5d0d8_15 e = .opposed ↔ Violated check_e5f345f5d0d8_15 e :=
  conflict_iff _ _
example : tests check_e5f345f5d0d8_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第十七条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_e5f345f5d0d8_17 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_e5f345f5d0d8_17 (e) :
    evaluate check_e5f345f5d0d8_17 e = .opposed ↔ Violated check_e5f345f5d0d8_17 e :=
  conflict_iff _ _
example : tests check_e5f345f5d0d8_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第十四条（节选）　提供餐饮、住宿等服务时，应当遵从平等自愿原则，并按合理市场价格收取费用；
条件下的两项义务
-/
def check_d4e6b0b673cf_14 : Branch := ⟨.dd, "提供餐饮、住宿等服务时", "", "遵从平等自愿原则", "按合理市场价格收取费用"⟩
theorem rule_d4e6b0b673cf_14 (e) :
    evaluate check_d4e6b0b673cf_14 e = .opposed ↔ Violated check_d4e6b0b673cf_14 e :=
  conflict_iff _ _
example : tests check_d4e6b0b673cf_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第二十六条（节选）　建设单位、物业服务人、产权人等既有电力用户在其用电区域内向终端用户供电的，应当及时向终端用户公示电费收缴明细，不得在终端用户的电费中加收物业公共部位、共用设施和配套设施的运行维护等费用。
条件下的义务与禁止
-/
def check_b7c49c099cb0_26 : Branch := ⟨.db, "建设单位、物业服务人、产权人等既有电力用户在其用电区域内向终端用户供电的", "", "及时向终端用户公示电费收缴明细", "在终端用户的电费中加收物业公共部位、共用设施和配套设施的运行维护等费用"⟩
theorem rule_b7c49c099cb0_26 (e) :
    evaluate check_b7c49c099cb0_26 e = .opposed ↔ Violated check_b7c49c099cb0_26 e :=
  conflict_iff _ _
example : tests check_b7c49c099cb0_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
