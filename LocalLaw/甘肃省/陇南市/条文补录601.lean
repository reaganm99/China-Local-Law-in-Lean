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

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第三十二条（节选）　分歧较大的，应当组织分歧各方进行辩论。
分句条件义务
-/
def check_344d81a25f43_32 : Branch := ⟨.d, "分歧较大的", "", "组织分歧各方进行辩论", ""⟩
theorem rule_344d81a25f43_32 (e) :
    evaluate check_344d81a25f43_32 e = .opposed ↔ Violated check_344d81a25f43_32 e :=
  conflict_iff _ _
example : tests check_344d81a25f43_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第二十五条（节选）　发现疑似遭受家庭暴力、意外伤害或者不法侵害以及其他危险情形的，应当立即向公安、民政、教育等部门报告。
分句条件义务
-/
def check_6181c52bb955_25 : Branch := ⟨.d, "发现疑似遭受家庭暴力、意外伤害或者不法侵害以及其他危险情形的", "", "立即向公安、民政、教育等部门报告", ""⟩
theorem rule_6181c52bb955_25 (e) :
    evaluate check_6181c52bb955_25 e = .opposed ↔ Violated check_6181c52bb955_25 e :=
  conflict_iff _ _
example : tests check_6181c52bb955_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第二十九条（节选）　学校发现留守儿童心理、行为异常的，应当及时干预，并与其监护人取得联系。
条件下的两项义务
-/
def check_6181c52bb955_29 : Branch := ⟨.dd, "学校发现留守儿童心理、行为异常的", "", "及时干预", "与其监护人取得联系"⟩
theorem rule_6181c52bb955_29 (e) :
    evaluate check_6181c52bb955_29 e = .opposed ↔ Violated check_6181c52bb955_29 e :=
  conflict_iff _ _
example : tests check_6181c52bb955_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第三十一条（节选）　留守儿童被害人、证人是女性的，应当由女性工作人员进行。
分句条件义务
-/
def check_6181c52bb955_31 : Branch := ⟨.d, "留守儿童被害人、证人是女性的", "", "由女性工作人员进行", ""⟩
theorem rule_6181c52bb955_31 (e) :
    evaluate check_6181c52bb955_31 e = .opposed ↔ Violated check_6181c52bb955_31 e :=
  conflict_iff _ _
example : tests check_6181c52bb955_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第三十六条（节选）　情节严重的，村（居）民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_6181c52bb955_36 : Branch := ⟨.d, "情节严重的", "村（居）民委员会", "及时向公安机关报告", ""⟩
theorem rule_6181c52bb955_36 (e) :
    evaluate check_6181c52bb955_36 e = .opposed ↔ Violated check_6181c52bb955_36 e :=
  conflict_iff _ _
example : tests check_6181c52bb955_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第十九条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_f6fb202c9c35_19 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_f6fb202c9c35_19 (e) :
    evaluate check_f6fb202c9c35_19 e = .opposed ↔ Violated check_f6fb202c9c35_19 e :=
  conflict_iff _ _
example : tests check_f6fb202c9c35_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第二十条（节选）　建设单位在销售房屋前，应当通过招标投标方式选聘前期物业服务人，签订前期物业服务合同。
分句条件义务
-/
def check_7c74d41aef51_20 : Branch := ⟨.d, "建设单位在销售房屋前", "", "通过招标投标方式选聘前期物业服务人，签订前期物业服务合同", ""⟩
theorem rule_7c74d41aef51_20 (e) :
    evaluate check_7c74d41aef51_20 e = .opposed ↔ Violated check_7c74d41aef51_20 e :=
  conflict_iff _ _
example : tests check_7c74d41aef51_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第二十四条（节选）　经评估物业服务不符合履约标准的，建设单位应当按照合同约定要求物业服务人限期整改；
分句条件义务
-/
def check_7c74d41aef51_24 : Branch := ⟨.d, "经评估物业服务不符合履约标准的", "建设单位", "按照合同约定要求物业服务人限期整改", ""⟩
theorem rule_7c74d41aef51_24 (e) :
    evaluate check_7c74d41aef51_24 e = .opposed ↔ Violated check_7c74d41aef51_24 e :=
  conflict_iff _ _
example : tests check_7c74d41aef51_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第三十三条（节选）　有破坏共有部分设施设备、毁坏账册等违法行为的，公安机关应当依法进行处理。
分句条件义务
-/
def check_7c74d41aef51_33 : Branch := ⟨.d, "有破坏共有部分设施设备、毁坏账册等违法行为的", "公安机关", "依法进行处理", ""⟩
theorem rule_7c74d41aef51_33 (e) :
    evaluate check_7c74d41aef51_33 e = .opposed ↔ Violated check_7c74d41aef51_33 e :=
  conflict_iff _ _
example : tests check_7c74d41aef51_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第十六条（节选）　饮用水水源保护区确定后，公安机关应当将饮用水水源保护区划定为运输危险化学品、有毒有害物质的车辆、船舶限制通行的区域，并设置限行标志。
条件下的两项义务
-/
def check_83f1837a87aa_16 : Branch := ⟨.dd, "饮用水水源保护区确定后", "公安机关", "将饮用水水源保护区划定为运输危险化学品、有毒有害物质的车辆、船舶限制通行的区域", "设置限行标志"⟩
theorem rule_83f1837a87aa_16 (e) :
    evaluate check_83f1837a87aa_16 e = .opposed ↔ Violated check_83f1837a87aa_16 e :=
  conflict_iff _ _
example : tests check_83f1837a87aa_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第三十二条（节选）　对农村生活污水具备集中收集条件的，应当接入城镇污水集中处理系统；
分句条件义务
-/
def check_83f1837a87aa_32 : Branch := ⟨.d, "对农村生活污水具备集中收集条件的", "", "接入城镇污水集中处理系统", ""⟩
theorem rule_83f1837a87aa_32 (e) :
    evaluate check_83f1837a87aa_32 e = .opposed ↔ Violated check_83f1837a87aa_32 e :=
  conflict_iff _ _
example : tests check_83f1837a87aa_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第三十三条（节选）　饮用水水源污染事故跨县（区）以上行政区域的，应当及时将有关情况通报可能受污染事故影响地区的人民政府，并报告共同的上一级人民政府。
条件下的两项义务
-/
def check_83f1837a87aa_33 : Branch := ⟨.dd, "饮用水水源污染事故跨县（区）以上行政区域的", "", "及时将有关情况通报可能受污染事故影响地区的人民政府", "报告共同的上一级人民政府"⟩
theorem rule_83f1837a87aa_33 (e) :
    evaluate check_83f1837a87aa_33 e = .opposed ↔ Violated check_83f1837a87aa_33 e :=
  conflict_iff _ _
example : tests check_83f1837a87aa_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
