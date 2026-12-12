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

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第三十四条（节选）　给业主造成经济损失的，建设单位应当依法承担赔偿责任。
分句条件义务
-/
def check_a557d4ea7abe_34 : Branch := ⟨.d, "给业主造成经济损失的", "建设单位", "依法承担赔偿责任", ""⟩
theorem rule_a557d4ea7abe_34 (e) :
    evaluate check_a557d4ea7abe_34 e = .opposed ↔ Violated check_a557d4ea7abe_34 e :=
  conflict_iff _ _
example : tests check_a557d4ea7abe_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第三十六条（节选）　物业服务合同内容确需调整的，业主委员会应当将调整的内容予以公示，并按照业主大会规定的程序确认调整合同。
条件下的两项义务
-/
def check_a557d4ea7abe_36 : Branch := ⟨.dd, "物业服务合同内容确需调整的", "业主委员会", "将调整的内容予以公示", "按照业主大会规定的程序确认调整合同"⟩
theorem rule_a557d4ea7abe_36 (e) :
    evaluate check_a557d4ea7abe_36 e = .opposed ↔ Violated check_a557d4ea7abe_36 e :=
  conflict_iff _ _
example : tests check_a557d4ea7abe_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第四十三条（节选）　建设单位出售住宅物业时，不得向物业买受人承诺减免物业服务费用；
分句条件禁止
-/
def check_a557d4ea7abe_43 : Branch := ⟨.b, "建设单位出售住宅物业时", "", "向物业买受人承诺减免物业服务费用", ""⟩
theorem rule_a557d4ea7abe_43 (e) :
    evaluate check_a557d4ea7abe_43 e = .opposed ↔ Violated check_a557d4ea7abe_43 e :=
  conflict_iff _ _
example : tests check_a557d4ea7abe_43 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第十一条（节选）　劝阻、制止无效的，应当向市容和环境卫生主管部门报告。
分句条件义务
-/
def check_8c7b31f3f7b5_11 : Branch := ⟨.d, "劝阻、制止无效的", "", "向市容和环境卫生主管部门报告", ""⟩
theorem rule_8c7b31f3f7b5_11 (e) :
    evaluate check_8c7b31f3f7b5_11 e = .opposed ↔ Violated check_8c7b31f3f7b5_11 e :=
  conflict_iff _ _
example : tests check_8c7b31f3f7b5_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第十七条（节选）　临街店铺经营者应当在规定的经营场所内经营，不得超出门、窗进行店外经营、作业或者展示商品；
义务与禁止
-/
def check_8c7b31f3f7b5_17 : Branch := ⟨.db, "", "临街店铺经营者", "在规定的经营场所内经营", "超出门、窗进行店外经营、作业或者展示商品"⟩
theorem rule_8c7b31f3f7b5_17 (e) :
    evaluate check_8c7b31f3f7b5_17 e = .opposed ↔ Violated check_8c7b31f3f7b5_17 e :=
  conflict_iff _ _
example : tests check_8c7b31f3f7b5_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第二十七条（节选）　任何单位和个人不得侵占、损坏环境卫生设施，不得擅自改变环境卫生处置场所使用性质。
两项禁止
-/
def check_8c7b31f3f7b5_27 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏环境卫生设施", "擅自改变环境卫生处置场所使用性质"⟩
theorem rule_8c7b31f3f7b5_27 (e) :
    evaluate check_8c7b31f3f7b5_27 e = .opposed ↔ Violated check_8c7b31f3f7b5_27 e :=
  conflict_iff _ _
example : tests check_8c7b31f3f7b5_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第三十六条（节选）　发现化粪池堵塞、外溢时，产权人或者管理者应当及时疏通，并清除粪便污物；
条件下的两项义务
-/
def check_8c7b31f3f7b5_36 : Branch := ⟨.dd, "发现化粪池堵塞、外溢时", "产权人或者管理者", "及时疏通", "清除粪便污物"⟩
theorem rule_8c7b31f3f7b5_36 (e) :
    evaluate check_8c7b31f3f7b5_36 e = .opposed ↔ Violated check_8c7b31f3f7b5_36 e :=
  conflict_iff _ _
example : tests check_8c7b31f3f7b5_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第二十三条（节选）　委托他人对畜禽养殖废弃物代为综合利用和无害化处理的，应当建设收集、贮存设施，并采取防渗漏、防溢流等措施。
条件下的两项义务
-/
def check_63b72d68c5c6_23 : Branch := ⟨.dd, "委托他人对畜禽养殖废弃物代为综合利用和无害化处理的", "", "建设收集、贮存设施", "采取防渗漏、防溢流等措施"⟩
theorem rule_63b72d68c5c6_23 (e) :
    evaluate check_63b72d68c5c6_23 e = .opposed ↔ Violated check_63b72d68c5c6_23 e :=
  conflict_iff _ _
example : tests check_63b72d68c5c6_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第三十六条（节选）　对不属于职责范围的，应当移交有处理权限的部门及时处理，并告知举报人。
条件下的两项义务
-/
def check_63b72d68c5c6_36 : Branch := ⟨.dd, "对不属于职责范围的", "", "移交有处理权限的部门及时处理", "告知举报人"⟩
theorem rule_63b72d68c5c6_36 (e) :
    evaluate check_63b72d68c5c6_36 e = .opposed ↔ Violated check_63b72d68c5c6_36 e :=
  conflict_iff _ _
example : tests check_63b72d68c5c6_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd6113f162a6
原文节选
第十七条（节选）　公安机关、应急管理部门等单位接到举报后，应当及时查处；
分句条件义务
-/
def check_537b6d6201a3_17 : Branch := ⟨.d, "公安机关、应急管理部门等单位接到举报后", "", "及时查处", ""⟩
theorem rule_537b6d6201a3_17 (e) :
    evaluate check_537b6d6201a3_17 e = .opposed ↔ Violated check_537b6d6201a3_17 e :=
  conflict_iff _ _
example : tests check_537b6d6201a3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第十八条（节选）　对直接涉及公民、法人或者其他组织切身利益的，应当向社会公布。
分句条件义务
-/
def check_66c67b599b06_18 : Branch := ⟨.d, "对直接涉及公民、法人或者其他组织切身利益的", "", "向社会公布", ""⟩
theorem rule_66c67b599b06_18 (e) :
    evaluate check_66c67b599b06_18 e = .opposed ↔ Violated check_66c67b599b06_18 e :=
  conflict_iff _ _
example : tests check_66c67b599b06_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第十一条（节选）　安福县人民政府批准[有关城]{.mark}乡规划涉及吉安武功山景区的，应当与武功山风景名胜区总体规划、详细规划相衔接，并书面征求安福武功山管委会的意见。
条件下的两项义务
-/
def check_1c5f80e3536d_11 : Branch := ⟨.dd, "安福县人民政府批准[有关城]{.mark}乡规划涉及吉安武功山景区的", "", "与武功山风景名胜区总体规划、详细规划相衔接", "书面征求安福武功山管委会的意见"⟩
theorem rule_1c5f80e3536d_11 (e) :
    evaluate check_1c5f80e3536d_11 e = .opposed ↔ Violated check_1c5f80e3536d_11 e :=
  conflict_iff _ _
example : tests check_1c5f80e3536d_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第三十七条（节选）　市人民政府、安福武功山管委会对外宣传本景区和推广特色旅游产品时，应当融入江西武功山品牌形象，且不得损害江西武功山其他区域的特色文化产品。
条件下的义务与禁止
-/
def check_1c5f80e3536d_37 : Branch := ⟨.db, "市人民政府、安福武功山管委会对外宣传本景区和推广特色旅游产品时", "", "融入江西武功山品牌形象", "损害江西武功山其他区域的特色文化产品"⟩
theorem rule_1c5f80e3536d_37 (e) :
    evaluate check_1c5f80e3536d_37 e = .opposed ↔ Violated check_1c5f80e3536d_37 e :=
  conflict_iff _ _
example : tests check_1c5f80e3536d_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
