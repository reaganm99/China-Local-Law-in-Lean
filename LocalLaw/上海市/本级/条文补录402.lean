import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第九条（节选）　在本市设立地方金融组织的，应当按照国家规定申请取得许可或者试点资格。
条件义务
-/
def check_973b23b2ff80_9 : Clause := .duty "在本市设立地方金融组织的" "" "按照国家规定申请取得许可或者试点资格"
theorem rule_973b23b2ff80_9 (f : Key → Fact) :
    evaluate check_973b23b2ff80_9 f = .opposed ↔ Opposed check_973b23b2ff80_9 f :=
  opposed_iff _ _
example : probes check_973b23b2ff80_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第十五条（节选）　市地方金融监管部门应当制定重大风险事件报告的标准、程序和具体要求，并向社会公布。
并列义务
-/
def check_973b23b2ff80_15 : Clause := .both "市地方金融监管部门" "制定重大风险事件报告的标准、程序和具体要求" "向社会公布"
theorem rule_973b23b2ff80_15 (f : Key → Fact) :
    evaluate check_973b23b2ff80_15 f = .opposed ↔ Opposed check_973b23b2ff80_15 f :=
  opposed_iff _ _
example : probes check_973b23b2ff80_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第二十九条（节选）　对实名举报并提供相关证据的，地方金融管理部门和有关部门应当将处理结果告知举报人。
条件义务
-/
def check_973b23b2ff80_29 : Clause := .duty "对实名举报并提供相关证据的" "地方金融管理部门和有关部门" "将处理结果告知举报人"
theorem rule_973b23b2ff80_29 (f : Key → Fact) :
    evaluate check_973b23b2ff80_29 f = .opposed ↔ Opposed check_973b23b2ff80_29 f :=
  opposed_iff _ _
example : probes check_973b23b2ff80_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第十九条（节选）　采灌井的使用者停止开采地下水的，应当继续完成市水务行政管理部门下达的当年度回灌计划。
条件义务
-/
def check_655bb45f217c_19 : Clause := .duty "采灌井的使用者停止开采地下水的" "" "继续完成市水务行政管理部门下达的当年度回灌计划"
theorem rule_655bb45f217c_19 (f : Key → Fact) :
    evaluate check_655bb45f217c_19 f = .opposed ↔ Opposed check_655bb45f217c_19 f :=
  opposed_iff _ _
example : probes check_655bb45f217c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第二十二条（节选）　城乡规划组织编制机关委托相关单位承担城乡规划具体编制工作的，受委托的单位应当具有相应资质等级。
条件义务
-/
def check_f9563f9fdfd6_22 : Clause := .duty "城乡规划组织编制机关委托相关单位承担城乡规划具体编制工作的" "受委托的单位" "具有相应资质等级"
theorem rule_f9563f9fdfd6_22 (f : Key → Fact) :
    evaluate check_f9563f9fdfd6_22 f = .opposed ↔ Opposed check_f9563f9fdfd6_22 f :=
  opposed_iff _ _
example : probes check_f9563f9fdfd6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第三十六条（节选）　在集体土地上进行农村村民个人住房建设的，村民应当向村民委员会提出个人建房申请。
条件义务
-/
def check_f9563f9fdfd6_36 : Clause := .duty "在集体土地上进行农村村民个人住房建设的" "村民" "向村民委员会提出个人建房申请"
theorem rule_f9563f9fdfd6_36 (f : Key → Fact) :
    evaluate check_f9563f9fdfd6_36 f = .opposed ↔ Opposed check_f9563f9fdfd6_36 f :=
  opposed_iff _ _
example : probes check_f9563f9fdfd6_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第四十五条（节选）　变更的内容不符合控制性详细规划或者村庄规划的，规划行政管理部门不得批准。
条件禁止
-/
def check_f9563f9fdfd6_45 : Clause := .ban "变更的内容不符合控制性详细规划或者村庄规划的" "规划行政管理部门" "批准"
theorem rule_f9563f9fdfd6_45 (f : Key → Fact) :
    evaluate check_f9563f9fdfd6_45 f = .opposed ↔ Opposed check_f9563f9fdfd6_45 f :=
  opposed_iff _ _
example : probes check_f9563f9fdfd6_45 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第四十七条（节选）　组织编制机关应当向本级人民代表大会常务委员会和原审批机关提交评估报告，并附具征求意见的情况。
并列义务
-/
def check_f9563f9fdfd6_47 : Clause := .both "组织编制机关" "向本级人民代表大会常务委员会和原审批机关提交评估报告" "附具征求意见的情况"
theorem rule_f9563f9fdfd6_47 (f : Key → Fact) :
    evaluate check_f9563f9fdfd6_47 f = .opposed ↔ Opposed check_f9563f9fdfd6_47 f :=
  opposed_iff _ _
example : probes check_f9563f9fdfd6_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第十五条（节选）　区人民政府应当指定部门对更新建议进行归类和研究，并作为确定更新区域、编制更新行动计划的重要参考。
并列义务
-/
def check_6b4826a0ef79_15 : Clause := .both "区人民政府" "指定部门对更新建议进行归类和研究" "作为确定更新区域、编制更新行动计划的重要参考"
theorem rule_6b4826a0ef79_15 (f : Key → Fact) :
    evaluate check_6b4826a0ef79_15 f = .opposed ↔ Opposed check_6b4826a0ef79_15 f :=
  opposed_iff _ _
example : probes check_6b4826a0ef79_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第三十二条（节选）　公房产权单位应当与公房承租人签订调整协议，并明确合理的补偿安置方案。
并列义务
-/
def check_6b4826a0ef79_32 : Clause := .both "公房产权单位" "与公房承租人签订调整协议" "明确合理的补偿安置方案"
theorem rule_6b4826a0ef79_32 (f : Key → Fact) :
    evaluate check_6b4826a0ef79_32 f = .opposed ↔ Opposed check_6b4826a0ef79_32 f :=
  opposed_iff _ _
example : probes check_6b4826a0ef79_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第三十三条（节选）　既有多层住宅需要加装电梯的，应当按照《中华人民共和国民法典》关于业主共同决定事项的规定进行表决。
条件义务
-/
def check_6b4826a0ef79_33 : Clause := .duty "既有多层住宅需要加装电梯的" "" "按照《中华人民共和国民法典》关于业主共同决定事项的规定进行表决"
theorem rule_6b4826a0ef79_33 (f : Key → Fact) :
    evaluate check_6b4826a0ef79_33 f = .opposed ↔ Opposed check_6b4826a0ef79_33 f :=
  opposed_iff _ _
example : probes check_6b4826a0ef79_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第五十条（节选）　对于有违约转让、绩效违约等违反合同情形的，市、区人民政府应当依照法律、法规、规章和合同约定进行处置。
条件义务
-/
def check_6b4826a0ef79_50 : Clause := .duty "对于有违约转让、绩效违约等违反合同情形的" "市、区人民政府" "依照法律、法规、规章和合同约定进行处置"
theorem rule_6b4826a0ef79_50 (f : Key → Fact) :
    evaluate check_6b4826a0ef79_50 f = .opposed ↔ Opposed check_6b4826a0ef79_50 f :=
  opposed_iff _ _
example : probes check_6b4826a0ef79_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第二十四条（节选）　对符合听证条件的，城管执法部门以及街道办事处、乡镇人民政府应当组织听证。
条件义务
-/
def check_36f69333fd7f_24 : Clause := .duty "对符合听证条件的" "城管执法部门以及街道办事处、乡镇人民政府" "组织听证"
theorem rule_36f69333fd7f_24 (f : Key → Fact) :
    evaluate check_36f69333fd7f_24 f = .opposed ↔ Opposed check_36f69333fd7f_24 f :=
  opposed_iff _ _
example : probes check_36f69333fd7f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第三十八条（节选）　接到检举、控告的部门应当按照法定权限及时核实处理，并及时反馈处理意见。
并列义务
-/
def check_36f69333fd7f_38 : Clause := .both "接到检举、控告的部门" "按照法定权限及时核实处理" "及时反馈处理意见"
theorem rule_36f69333fd7f_38 (f : Key → Fact) :
    evaluate check_36f69333fd7f_38 f = .opposed ↔ Opposed check_36f69333fd7f_38 f :=
  opposed_iff _ _
example : probes check_36f69333fd7f_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第十一条（节选）　新建的城市道路与快速路或者铁路相交的，应当建设立体交通设施。
条件义务
-/
def check_228b198d9dc6_11 : Clause := .duty "新建的城市道路与快速路或者铁路相交的" "" "建设立体交通设施"
theorem rule_228b198d9dc6_11 (f : Key → Fact) :
    evaluate check_228b198d9dc6_11 f = .opposed ↔ Opposed check_228b198d9dc6_11 f :=
  opposed_iff _ _
example : probes check_228b198d9dc6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第三十三条（节选）　建设工程施工需要封路、封桥的，市建设行政管理部门和市公安交通管理部门应当联合发布封路、封桥通告。
条件义务
-/
def check_228b198d9dc6_33 : Clause := .duty "建设工程施工需要封路、封桥的" "市建设行政管理部门和市公安交通管理部门" "联合发布封路、封桥通告"
theorem rule_228b198d9dc6_33 (f : Key → Fact) :
    evaluate check_228b198d9dc6_33 f = .opposed ↔ Opposed check_228b198d9dc6_33 f :=
  opposed_iff _ _
example : probes check_228b198d9dc6_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第二十七条（节选）　外商投资企业的财产被征用或者征用后毁损、灭失的，应当依法给予补偿。
条件义务
-/
def check_c9d2e14e3855_27 : Clause := .duty "外商投资企业的财产被征用或者征用后毁损、灭失的" "" "依法给予补偿"
theorem rule_c9d2e14e3855_27 (f : Key → Fact) :
    evaluate check_c9d2e14e3855_27 f = .opposed ↔ Opposed check_c9d2e14e3855_27 f :=
  opposed_iff _ _
example : probes check_c9d2e14e3855_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第三十四条（节选）　市、区人民政府及其有关部门因超出法定权限导致承诺、合同无效或者无法执行的，应当依法承担法律责任。
条件义务
-/
def check_c9d2e14e3855_34 : Clause := .duty "市、区人民政府及其有关部门因超出法定权限导致承诺、合同无效或者无法执行的" "" "依法承担法律责任"
theorem rule_c9d2e14e3855_34 (f : Key → Fact) :
    evaluate check_c9d2e14e3855_34 f = .opposed ↔ Opposed check_c9d2e14e3855_34 f :=
  opposed_iff _ _
example : probes check_c9d2e14e3855_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第三十七条（节选）　市商务部门应当完善投诉工作规则、健全投诉方式、明确投诉处理时限，并对外公布。
并列义务
-/
def check_c9d2e14e3855_37 : Clause := .both "市商务部门" "完善投诉工作规则、健全投诉方式、明确投诉处理时限" "对外公布"
theorem rule_c9d2e14e3855_37 (f : Key → Fact) :
    evaluate check_c9d2e14e3855_37 f = .opposed ↔ Opposed check_c9d2e14e3855_37 f :=
  opposed_iff _ _
example : probes check_c9d2e14e3855_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第十二条（节选）　举报线索经查证属实的，生态环境部门应当按照有关规定对举报人给予奖励。
条件义务
-/
def check_8cf39f0bccc5_12 : Clause := .duty "举报线索经查证属实的" "生态环境部门" "按照有关规定对举报人给予奖励"
theorem rule_8cf39f0bccc5_12 (f : Key → Fact) :
    evaluate check_8cf39f0bccc5_12 f = .opposed ↔ Opposed check_8cf39f0bccc5_12 f :=
  opposed_iff _ _
example : probes check_8cf39f0bccc5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第三十条（节选）　市生态环境、气象部门应当建立大气环境信息和气象信息共享、预测预报会商等相关工作机制，并联合发布空气质量预报信息。
并列义务
-/
def check_8cf39f0bccc5_30 : Clause := .both "市生态环境、气象部门" "建立大气环境信息和气象信息共享、预测预报会商等相关工作机制" "联合发布空气质量预报信息"
theorem rule_8cf39f0bccc5_30 (f : Key → Fact) :
    evaluate check_8cf39f0bccc5_30 f = .opposed ↔ Opposed check_8cf39f0bccc5_30 f :=
  opposed_iff _ _
example : probes check_8cf39f0bccc5_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第四十八条（节选）　市场监督、生态环境、海事部门应当按照职责分工加强对本市燃油质量的监督检查，并定期发布检查结果。
并列义务
-/
def check_8cf39f0bccc5_48 : Clause := .both "市场监督、生态环境、海事部门" "按照职责分工加强对本市燃油质量的监督检查" "定期发布检查结果"
theorem rule_8cf39f0bccc5_48 (f : Key → Fact) :
    evaluate check_8cf39f0bccc5_48 f = .opposed ↔ Opposed check_8cf39f0bccc5_48 f :=
  opposed_iff _ _
example : probes check_8cf39f0bccc5_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第一百零七条（节选）　因污染大气环境造成损害的，应当依照《中华人民共和国侵权责任法》的有关规定承担侵权责任。
条件义务
-/
def check_8cf39f0bccc5_107 : Clause := .duty "因污染大气环境造成损害的" "" "依照《中华人民共和国侵权责任法》的有关规定承担侵权责任"
theorem rule_8cf39f0bccc5_107 (f : Key → Fact) :
    evaluate check_8cf39f0bccc5_107 f = .opposed ↔ Opposed check_8cf39f0bccc5_107 f :=
  opposed_iff _ _
example : probes check_8cf39f0bccc5_107 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第二十六条（节选）　接到投诉的有关单位和国家机关应当及时处理，并书面告知处理结果。
并列义务
-/
def check_60170d42a2fb_26 : Clause := .both "接到投诉的有关单位和国家机关" "及时处理" "书面告知处理结果"
theorem rule_60170d42a2fb_26 (f : Key → Fact) :
    evaluate check_60170d42a2fb_26 f = .opposed ↔ Opposed check_60170d42a2fb_26 f :=
  opposed_iff _ _
example : probes check_60170d42a2fb_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第五十九条（节选）　符合法定条件的，人民法院应当作出人身安全保护令。
条件义务
-/
def check_60170d42a2fb_59 : Clause := .duty "符合法定条件的" "人民法院" "作出人身安全保护令"
theorem rule_60170d42a2fb_59 (f : Key → Fact) :
    evaluate check_60170d42a2fb_59 f = .opposed ↔ Opposed check_60170d42a2fb_59 f :=
  opposed_iff _ _
example : probes check_60170d42a2fb_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第四十二条（节选）　从业人员未经安全生产教育和培训合格的，不得上岗作业。
条件禁止
-/
def check_52431c4bad2c_42 : Clause := .ban "从业人员未经安全生产教育和培训合格的" "" "上岗作业"
theorem rule_52431c4bad2c_42 (f : Key → Fact) :
    evaluate check_52431c4bad2c_42 f = .opposed ↔ Opposed check_52431c4bad2c_42 f :=
  opposed_iff _ _
example : probes check_52431c4bad2c_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第四十三条（节选）　生产经营单位指派从业人员参加专门的安全作业培训和特种作业操作资格考试的，应当承担该从业人员的培训和考试费用。
条件义务
-/
def check_52431c4bad2c_43 : Clause := .duty "生产经营单位指派从业人员参加专门的安全作业培训和特种作业操作资格考试的" "" "承担该从业人员的培训和考试费用"
theorem rule_52431c4bad2c_43 (f : Key → Fact) :
    evaluate check_52431c4bad2c_43 f = .opposed ↔ Opposed check_52431c4bad2c_43 f :=
  opposed_iff _ _
example : probes check_52431c4bad2c_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第四十九条（节选）　生产经营单位存在重大事故隐患的，市、区人民政府应当指定有关部门督促生产经营单位制定、落实治理计划。
条件义务
-/
def check_52431c4bad2c_49 : Clause := .duty "生产经营单位存在重大事故隐患的" "市、区人民政府" "指定有关部门督促生产经营单位制定、落实治理计划"
theorem rule_52431c4bad2c_49 (f : Key → Fact) :
    evaluate check_52431c4bad2c_49 f = .opposed ↔ Opposed check_52431c4bad2c_49 f :=
  opposed_iff _ _
example : probes check_52431c4bad2c_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第五十四条（节选）　大型群众性活动的举办者需要设置临时性建筑物、构筑物及设施、设备的，应当对其安全性能进行检测、检验。
条件义务
-/
def check_52431c4bad2c_54 : Clause := .duty "大型群众性活动的举办者需要设置临时性建筑物、构筑物及设施、设备的" "" "对其安全性能进行检测、检验"
theorem rule_52431c4bad2c_54 (f : Key → Fact) :
    evaluate check_52431c4bad2c_54 f = .opposed ↔ Opposed check_52431c4bad2c_54 f :=
  opposed_iff _ _
example : probes check_52431c4bad2c_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第七十八条（节选）　负有安全生产监督管理职责的部门应当逐级上报事故情况，并依法通知有关部门。
并列义务
-/
def check_52431c4bad2c_78 : Clause := .both "负有安全生产监督管理职责的部门" "逐级上报事故情况" "依法通知有关部门"
theorem rule_52431c4bad2c_78 (f : Key → Fact) :
    evaluate check_52431c4bad2c_78 f = .opposed ↔ Opposed check_52431c4bad2c_78 f :=
  opposed_iff _ _
example : probes check_52431c4bad2c_78 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第二十七条（节选）　未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员的身份从事活动。
条件禁止
-/
def check_d24e8c610dab_27 : Clause := .ban "未取得或者已丧失宗教教职人员资格的" "" "以宗教教职人员的身份从事活动"
theorem rule_d24e8c610dab_27 (f : Key → Fact) :
    evaluate check_d24e8c610dab_27 f = .opposed ↔ Opposed check_d24e8c610dab_27 f :=
  opposed_iff _ _
example : probes check_d24e8c610dab_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第四十九条（节选）　本市外国人申请集体宗教活动临时地点的，应当向区宗教事务部门提出申请。
条件义务
-/
def check_d24e8c610dab_49 : Clause := .duty "本市外国人申请集体宗教活动临时地点的" "" "向区宗教事务部门提出申请"
theorem rule_d24e8c610dab_49 (f : Key → Fact) :
    evaluate check_d24e8c610dab_49 f = .opposed ↔ Opposed check_d24e8c610dab_49 f :=
  opposed_iff _ _
example : probes check_d24e8c610dab_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第二十七条（节选）　新建居民区根据规划需要设置学校的，应当与居民区的建设同步进行。
条件义务
-/
def check_3cfef4b3db1f_27 : Clause := .duty "新建居民区根据规划需要设置学校的" "" "与居民区的建设同步进行"
theorem rule_3cfef4b3db1f_27 (f : Key → Fact) :
    evaluate check_3cfef4b3db1f_27 f = .opposed ↔ Opposed check_3cfef4b3db1f_27 f :=
  opposed_iff _ _
example : probes check_3cfef4b3db1f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第六十二条（节选）　代表对履职情况登记有异议的，应当在核实后予以调整。
条件义务
-/
def check_862463fa6200_62 : Clause := .duty "代表对履职情况登记有异议的" "" "在核实后予以调整"
theorem rule_862463fa6200_62 (f : Key → Fact) :
    evaluate check_862463fa6200_62 f = .opposed ↔ Opposed check_862463fa6200_62 f :=
  opposed_iff _ _
example : probes check_862463fa6200_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第六十六条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_862463fa6200_66 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_862463fa6200_66 (f : Key → Fact) :
    evaluate check_862463fa6200_66 f = .opposed ↔ Opposed check_862463fa6200_66 f :=
  opposed_iff _ _
example : probes check_862463fa6200_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第四十七条（节选）　农民专业合作社自主申请注销登记的，农业农村、市场监管、税收等部门应当为其提供便利服务。
条件义务
-/
def check_e04cbaf9dbe2_47 : Clause := .duty "农民专业合作社自主申请注销登记的" "农业农村、市场监管、税收等部门" "为其提供便利服务"
theorem rule_e04cbaf9dbe2_47 (f : Key → Fact) :
    evaluate check_e04cbaf9dbe2_47 f = .opposed ↔ Opposed check_e04cbaf9dbe2_47 f :=
  opposed_iff _ _
example : probes check_e04cbaf9dbe2_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文节选
第二十四条（节选）　在本市行政区域内从事其他低空、慢速、小型航空器飞行活动的，应当遵守国家和本市有关管理规定。
条件义务
-/
def check_aad980fae7a9_24 : Clause := .duty "在本市行政区域内从事其他低空、慢速、小型航空器飞行活动的" "" "遵守国家和本市有关管理规定"
theorem rule_aad980fae7a9_24 (f : Key → Fact) :
    evaluate check_aad980fae7a9_24 f = .opposed ↔ Opposed check_aad980fae7a9_24 f :=
  opposed_iff _ _
example : probes check_aad980fae7a9_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第十五条（节选）　汉语文出版物、国家机关公文中需要使用外国语言文字的，应当用国家通用语言文字作必要的注释。
条件义务
-/
def check_073535fbf1cb_15 : Clause := .duty "汉语文出版物、国家机关公文中需要使用外国语言文字的" "" "用国家通用语言文字作必要的注释"
theorem rule_073535fbf1cb_15 (f : Key → Fact) :
    evaluate check_073535fbf1cb_15 f = .opposed ↔ Opposed check_073535fbf1cb_15 f :=
  opposed_iff _ _
example : probes check_073535fbf1cb_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第七条（节选）　规划资源部门组织实施土地勘测定界专项调查的，应当按照相关技术规范要求埋设土地界桩。
条件义务
-/
def check_0a5e96b40015_7 : Clause := .duty "规划资源部门组织实施土地勘测定界专项调查的" "" "按照相关技术规范要求埋设土地界桩"
theorem rule_0a5e96b40015_7 (f : Key → Fact) :
    evaluate check_0a5e96b40015_7 f = .opposed ↔ Opposed check_0a5e96b40015_7 f :=
  opposed_iff _ _
example : probes check_0a5e96b40015_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第十四条（节选）　建设需要占用国土空间规划确定的城市和村庄、集镇建设用地范围外土地的，建设单位应当依法向规划资源部门提出建设用地预审申请。
条件义务
-/
def check_0a5e96b40015_14 : Clause := .duty "建设需要占用国土空间规划确定的城市和村庄、集镇建设用地范围外土地的" "建设单位" "依法向规划资源部门提出建设用地预审申请"
theorem rule_0a5e96b40015_14 (f : Key → Fact) :
    evaluate check_0a5e96b40015_14 f = .opposed ↔ Opposed check_0a5e96b40015_14 f :=
  opposed_iff _ _
example : probes check_0a5e96b40015_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第二十六条（节选）　建设项目施工和地质勘查需要临时使用国有土地或者农民集体所有的土地的，应当按照国家有关规定办理相关手续。
条件义务
-/
def check_0a5e96b40015_26 : Clause := .duty "建设项目施工和地质勘查需要临时使用国有土地或者农民集体所有的土地的" "" "按照国家有关规定办理相关手续"
theorem rule_0a5e96b40015_26 (f : Key → Fact) :
    evaluate check_0a5e96b40015_26 f = .opposed ↔ Opposed check_0a5e96b40015_26 f :=
  opposed_iff _ _
example : probes check_0a5e96b40015_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第三十八条（节选）　相关单位应当认真组织整改，并及时反馈整改情况。
并列义务
-/
def check_0a5e96b40015_38 : Clause := .both "相关单位" "认真组织整改" "及时反馈整改情况"
theorem rule_0a5e96b40015_38 (f : Key → Fact) :
    evaluate check_0a5e96b40015_38 f = .opposed ↔ Opposed check_0a5e96b40015_38 f :=
  opposed_iff _ _
example : probes check_0a5e96b40015_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第二十一条（节选）　归侨、侨眷需要赴境外处分财产或者接受遗产、遗赠、赠与的，有关部门应当根据归侨、侨眷的请求提供必要的协助。
条件义务
-/
def check_ddbce27c6e02_21 : Clause := .duty "归侨、侨眷需要赴境外处分财产或者接受遗产、遗赠、赠与的" "有关部门" "根据归侨、侨眷的请求提供必要的协助"
theorem rule_ddbce27c6e02_21 (f : Key → Fact) :
    evaluate check_ddbce27c6e02_21 f = .opposed ↔ Opposed check_ddbce27c6e02_21 f :=
  opposed_iff _ _
example : probes check_ddbce27c6e02_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第二十二条（节选）　本市侨务、教育等有关部门应当重视中华民族语言和中华优秀传统文化在华侨子女中的教育、弘扬与交流，并在政策、资金上支持和鼓励学校、社区等利用各种资源开展相关活动。
并列义务
-/
def check_ddbce27c6e02_22 : Clause := .both "本市侨务、教育等有关部门" "重视中华民族语言和中华优秀传统文化在华侨子女中的教育、弘扬与交流" "在政策、资金上支持和鼓励学校、社区等利用各种资源开展相关活动"
theorem rule_ddbce27c6e02_22 (f : Key → Fact) :
    evaluate check_ddbce27c6e02_22 f = .opposed ↔ Opposed check_ddbce27c6e02_22 f :=
  opposed_iff _ _
example : probes check_ddbce27c6e02_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第二十三条（节选）　归侨、侨眷的给据邮件丢失、损毁或者内件短少的，邮政或者其他承运部门应当依法采取补救措施或者赔偿损失。
条件义务
-/
def check_ddbce27c6e02_23 : Clause := .duty "归侨、侨眷的给据邮件丢失、损毁或者内件短少的" "邮政或者其他承运部门" "依法采取补救措施或者赔偿损失"
theorem rule_ddbce27c6e02_23 (f : Key → Fact) :
    evaluate check_ddbce27c6e02_23 f = .opposed ↔ Opposed check_ddbce27c6e02_23 f :=
  opposed_iff _ _
example : probes check_ddbce27c6e02_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第二十四条（节选）　归侨、侨眷因境外直系亲属或者兄弟姐妹病危、死亡或者限期处理境外财产等特殊情况急需出境的，公安出入境管理部门应当根据申请人提供的有效证明优先办理。
条件义务
-/
def check_ddbce27c6e02_24 : Clause := .duty "归侨、侨眷因境外直系亲属或者兄弟姐妹病危、死亡或者限期处理境外财产等特殊情况急需出境的" "公安出入境管理部门" "根据申请人提供的有效证明优先办理"
theorem rule_ddbce27c6e02_24 (f : Key → Fact) :
    evaluate check_ddbce27c6e02_24 f = .opposed ↔ Opposed check_ddbce27c6e02_24 f :=
  opposed_iff _ _
example : probes check_ddbce27c6e02_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第三十条（节选）　归侨、侨眷申请自费出国留学的，有关部门和所在单位应当按照国家规定及时办理有关手续。
条件义务
-/
def check_ddbce27c6e02_30 : Clause := .duty "归侨、侨眷申请自费出国留学的" "有关部门和所在单位" "按照国家规定及时办理有关手续"
theorem rule_ddbce27c6e02_30 (f : Key → Fact) :
    evaluate check_ddbce27c6e02_30 f = .opposed ↔ Opposed check_ddbce27c6e02_30 f :=
  opposed_iff _ _
example : probes check_ddbce27c6e02_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第三十五条（节选）　市和区人民政府及其有关部门为应对突发事件依法征用单位或者个人财产的，应当向被征用财产的单位或者个人发出应急征用凭证。
条件义务
-/
def check_65cd11a7a5ee_35 : Clause := .duty "市和区人民政府及其有关部门为应对突发事件依法征用单位或者个人财产的" "" "向被征用财产的单位或者个人发出应急征用凭证"
theorem rule_65cd11a7a5ee_35 (f : Key → Fact) :
    evaluate check_65cd11a7a5ee_35 f = .opposed ↔ Opposed check_65cd11a7a5ee_35 f :=
  opposed_iff _ _
example : probes check_65cd11a7a5ee_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第八条（节选）　现有邮政营业场所无法满足用户用邮需求且暂时无法增设的，邮政企业应当合理设置邮政便民服务站（亭）或者自助邮政服务设施。
条件义务
-/
def check_363926a23f66_8 : Clause := .duty "现有邮政营业场所无法满足用户用邮需求且暂时无法增设的" "邮政企业" "合理设置邮政便民服务站（亭）或者自助邮政服务设施"
theorem rule_363926a23f66_8 (f : Key → Fact) :
    evaluate check_363926a23f66_8 f = .opposed ↔ Opposed check_363926a23f66_8 f :=
  opposed_iff _ _
example : probes check_363926a23f66_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第十条（节选）　因城市建设需要迁移邮筒（箱）、邮政便民服务站（亭）或者自助邮政服务设施的，应当就近设置。
条件义务
-/
def check_363926a23f66_10 : Clause := .duty "因城市建设需要迁移邮筒（箱）、邮政便民服务站（亭）或者自助邮政服务设施的" "" "就近设置"
theorem rule_363926a23f66_10 (f : Key → Fact) :
    evaluate check_363926a23f66_10 f = .opposed ↔ Opposed check_363926a23f66_10 f :=
  opposed_iff _ _
example : probes check_363926a23f66_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第二十三条（节选）　寄件人拒不提供的，快递企业应当拒绝为其服务。
条件义务
-/
def check_363926a23f66_23 : Clause := .duty "寄件人拒不提供的" "快递企业" "拒绝为其服务"
theorem rule_363926a23f66_23 (f : Key → Fact) :
    evaluate check_363926a23f66_23 f = .opposed ↔ Opposed check_363926a23f66_23 f :=
  opposed_iff _ _
example : probes check_363926a23f66_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第九条（节选）　专用地震监测台网确需中止或者终止运行的，应当报市地震工作管理部门备案。
条件义务
-/
def check_5883591698f6_9 : Clause := .duty "专用地震监测台网确需中止或者终止运行的" "" "报市地震工作管理部门备案"
theorem rule_5883591698f6_9 (f : Key → Fact) :
    evaluate check_5883591698f6_9 f = .opposed ↔ Opposed check_5883591698f6_9 f :=
  opposed_iff _ _
example : probes check_5883591698f6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第十条（节选）　新建建设工程需要设置强震动监测设施的，应当在建设单位取得土地使用权时予以明确。
条件义务
-/
def check_5883591698f6_10 : Clause := .duty "新建建设工程需要设置强震动监测设施的" "" "在建设单位取得土地使用权时予以明确"
theorem rule_5883591698f6_10 (f : Key → Fact) :
    evaluate check_5883591698f6_10 f = .opposed ↔ Opposed check_5883591698f6_10 f :=
  opposed_iff _ _
example : probes check_5883591698f6_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第八条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_eb353d980f9d_8 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_eb353d980f9d_8 (f : Key → Fact) :
    evaluate check_eb353d980f9d_8 f = .opposed ↔ Opposed check_eb353d980f9d_8 f :=
  opposed_iff _ _
example : probes check_eb353d980f9d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第三十条（节选）　有关部门应当依法及时处理，并将处理结果书面告知审计机关。
并列义务
-/
def check_6bc15019d46f_30 : Clause := .both "有关部门" "依法及时处理" "将处理结果书面告知审计机关"
theorem rule_6bc15019d46f_30 (f : Key → Fact) :
    evaluate check_6bc15019d46f_30 f = .opposed ↔ Opposed check_6bc15019d46f_30 f :=
  opposed_iff _ _
example : probes check_6bc15019d46f_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第十八条（节选）　相关部门应当按照国家和本市有关规定保障信息安全，并对获取的商业秘密、个人信息予以保护。
并列义务
-/
def check_473182527b7b_18 : Clause := .both "相关部门" "按照国家和本市有关规定保障信息安全" "对获取的商业秘密、个人信息予以保护"
theorem rule_473182527b7b_18 (f : Key → Fact) :
    evaluate check_473182527b7b_18 f = .opposed ↔ Opposed check_473182527b7b_18 f :=
  opposed_iff _ _
example : probes check_473182527b7b_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第二十三条（节选）　对不具备上述条件的，应当按照规定发给少数民族公民清真伙食补贴。
条件义务
-/
def check_6ff44c957235_23 : Clause := .duty "对不具备上述条件的" "" "按照规定发给少数民族公民清真伙食补贴"
theorem rule_6ff44c957235_23 (f : Key → Fact) :
    evaluate check_6ff44c957235_23 f = .opposed ↔ Opposed check_6ff44c957235_23 f :=
  opposed_iff _ _
example : probes check_6ff44c957235_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第二十八条（节选）　各级人民政府对少数民族公民自愿实行丧葬改革的，应当给予支持。
条件义务
-/
def check_6ff44c957235_28 : Clause := .duty "各级人民政府对少数民族公民自愿实行丧葬改革的" "" "给予支持"
theorem rule_6ff44c957235_28 (f : Key → Fact) :
    evaluate check_6ff44c957235_28 f = .opposed ↔ Opposed check_6ff44c957235_28 f :=
  opposed_iff _ _
example : probes check_6ff44c957235_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第四十条（节选）　人力资源服务机构通过互联网提供人力资源服务的，应当遵守国家有关网络招聘服务管理以及网络安全、互联网信息服务管理等规定。
条件义务
-/
def check_cec54cbf2876_40 : Clause := .duty "人力资源服务机构通过互联网提供人力资源服务的" "" "遵守国家有关网络招聘服务管理以及网络安全、互联网信息服务管理等规定"
theorem rule_cec54cbf2876_40 (f : Key → Fact) :
    evaluate check_cec54cbf2876_40 f = .opposed ↔ Opposed check_cec54cbf2876_40 f :=
  opposed_iff _ _
example : probes check_cec54cbf2876_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第二十一条（节选）　企业设立监事会的，工会的代表应当作为监事会成员候选人。
条件义务
-/
def check_104aa92e6ec7_21 : Clause := .duty "企业设立监事会的" "工会的代表" "作为监事会成员候选人"
theorem rule_104aa92e6ec7_21 (f : Key → Fact) :
    evaluate check_104aa92e6ec7_21 f = .opposed ↔ Opposed check_104aa92e6ec7_21 f :=
  opposed_iff _ _
example : probes check_104aa92e6ec7_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第三十八条（节选）　企业、事业单位、社会组织有职工二百人以上的，应当配备必要的专职工会工作人员。
条件义务
-/
def check_104aa92e6ec7_38 : Clause := .duty "企业、事业单位、社会组织有职工二百人以上的" "" "配备必要的专职工会工作人员"
theorem rule_104aa92e6ec7_38 (f : Key → Fact) :
    evaluate check_104aa92e6ec7_38 f = .opposed ↔ Opposed check_104aa92e6ec7_38 f :=
  opposed_iff _ _
example : probes check_104aa92e6ec7_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第四十一条（节选）　基层工会委员会需要占用生产（工作）时间召开会议或者开展活动的，应当事先与所在单位的主管人员商定。
条件义务
-/
def check_104aa92e6ec7_41 : Clause := .duty "基层工会委员会需要占用生产（工作）时间召开会议或者开展活动的" "" "事先与所在单位的主管人员商定"
theorem rule_104aa92e6ec7_41 (f : Key → Fact) :
    evaluate check_104aa92e6ec7_41 f = .opposed ↔ Opposed check_104aa92e6ec7_41 f :=
  opposed_iff _ _
example : probes check_104aa92e6ec7_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第三十八条（节选）　大型商场、文化体育场馆、旅游景点、公园等人流密集场所新建、改建公共厕所的，应当设置第三卫生间。
条件义务
-/
def check_99d08ad3a950_38 : Clause := .duty "大型商场、文化体育场馆、旅游景点、公园等人流密集场所新建、改建公共厕所的" "" "设置第三卫生间"
theorem rule_99d08ad3a950_38 (f : Key → Fact) :
    evaluate check_99d08ad3a950_38 f = .opposed ↔ Opposed check_99d08ad3a950_38 f :=
  opposed_iff _ _
example : probes check_99d08ad3a950_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第三十七条（节选）　市和区体育行政管理部门应当免费为其提供相关知识和技能培训，并建立档案。
并列义务
-/
def check_35b03af98b37_37 : Clause := .both "市和区体育行政管理部门" "免费为其提供相关知识和技能培训" "建立档案"
theorem rule_35b03af98b37_37 (f : Key → Fact) :
    evaluate check_35b03af98b37_37 f = .opposed ↔ Opposed check_35b03af98b37_37 f :=
  opposed_iff _ _
example : probes check_35b03af98b37_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文节选
第十条（节选）　需要动用预算超收收入追加预算支出的，应当编制预算超收收入使用方案。
条件义务
-/
def check_ac82bcee2ac5_10 : Clause := .duty "需要动用预算超收收入追加预算支出的" "" "编制预算超收收入使用方案"
theorem rule_ac82bcee2ac5_10 (f : Key → Fact) :
    evaluate check_ac82bcee2ac5_10 f = .opposed ↔ Opposed check_ac82bcee2ac5_10 f :=
  opposed_iff _ _
example : probes check_ac82bcee2ac5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第八条（节选）　建设工程勘察、设计、施工、监理、造价咨询、工程质量检测等单位应当依法取得资质证书，并在资质许可范围内承接业务。
并列义务
-/
def check_0520e5e1d2ae_8 : Clause := .both "建设工程勘察、设计、施工、监理、造价咨询、工程质量检测等单位" "依法取得资质证书" "在资质许可范围内承接业务"
theorem rule_0520e5e1d2ae_8 (f : Key → Fact) :
    evaluate check_0520e5e1d2ae_8 f = .opposed ↔ Opposed check_0520e5e1d2ae_8 f :=
  opposed_iff _ _
example : probes check_0520e5e1d2ae_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第二十三条（节选）　总承包单位经发包单位同意将所承包工程中的部分工作分包给其他单位的，总承包单位和分包单位应当就分包工程向发包单位承担连带责任。
条件义务
-/
def check_0520e5e1d2ae_23 : Clause := .duty "总承包单位经发包单位同意将所承包工程中的部分工作分包给其他单位的" "总承包单位和分包单位" "就分包工程向发包单位承担连带责任"
theorem rule_0520e5e1d2ae_23 (f : Key → Fact) :
    evaluate check_0520e5e1d2ae_23 f = .opposed ↔ Opposed check_0520e5e1d2ae_23 f :=
  opposed_iff _ _
example : probes check_0520e5e1d2ae_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第二十六条（节选）　建设单位需要将施工总承包范围外的专业工程另行发包的，应当事先与施工总承包单位书面约定现场管理方式。
条件义务
-/
def check_0520e5e1d2ae_26 : Clause := .duty "建设单位需要将施工总承包范围外的专业工程另行发包的" "" "事先与施工总承包单位书面约定现场管理方式"
theorem rule_0520e5e1d2ae_26 (f : Key → Fact) :
    evaluate check_0520e5e1d2ae_26 f = .opposed ↔ Opposed check_0520e5e1d2ae_26 f :=
  opposed_iff _ _
example : probes check_0520e5e1d2ae_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第三十一条（节选）　设计、施工单位从事项目管理的，不得承接同一建设工程的工程总承包、设计或者施工项目。
条件禁止
-/
def check_0520e5e1d2ae_31 : Clause := .ban "设计、施工单位从事项目管理的" "" "承接同一建设工程的工程总承包、设计或者施工项目"
theorem rule_0520e5e1d2ae_31 (f : Key → Fact) :
    evaluate check_0520e5e1d2ae_31 f = .opposed ↔ Opposed check_0520e5e1d2ae_31 f :=
  opposed_iff _ _
example : probes check_0520e5e1d2ae_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第三十二条（节选）　承接建设工程总承包、勘察、设计、施工项目的，应当签订书面的建设工程合同。
条件义务
-/
def check_0520e5e1d2ae_32 : Clause := .duty "承接建设工程总承包、勘察、设计、施工项目的" "" "签订书面的建设工程合同"
theorem rule_0520e5e1d2ae_32 (f : Key → Fact) :
    evaluate check_0520e5e1d2ae_32 f = .opposed ↔ Opposed check_0520e5e1d2ae_32 f :=
  opposed_iff _ _
example : probes check_0520e5e1d2ae_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第三十八条（节选）　发包单位要求承包单位提供履约担保的，应当同时向承包单位提供工程款支付担保。
条件义务
-/
def check_0520e5e1d2ae_38 : Clause := .duty "发包单位要求承包单位提供履约担保的" "" "同时向承包单位提供工程款支付担保"
theorem rule_0520e5e1d2ae_38 (f : Key → Fact) :
    evaluate check_0520e5e1d2ae_38 f = .opposed ↔ Opposed check_0520e5e1d2ae_38 f :=
  opposed_iff _ _
example : probes check_0520e5e1d2ae_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第十二条（节选）　市场监管部门、建设行政管理部门应当受理，并及时处理。
并列义务
-/
def check_c911e051243c_12 : Clause := .both "市场监管部门、建设行政管理部门" "受理" "及时处理"
theorem rule_c911e051243c_12 (f : Key → Fact) :
    evaluate check_c911e051243c_12 f = .opposed ↔ Opposed check_c911e051243c_12 f :=
  opposed_iff _ _
example : probes check_c911e051243c_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第五条（节选）　勘察、设计、施工、监理、检测等单位应当依法取得相应的资质证书，并在资质许可范围内承接业务。
并列义务
-/
def check_d7062fcb715b_5 : Clause := .both "勘察、设计、施工、监理、检测等单位" "依法取得相应的资质证书" "在资质许可范围内承接业务"
theorem rule_d7062fcb715b_5 (f : Key → Fact) :
    evaluate check_d7062fcb715b_5 f = .opposed ↔ Opposed check_d7062fcb715b_5 f :=
  opposed_iff _ _
example : probes check_d7062fcb715b_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第十二条（节选）　调整勘察、设计和施工工期涉及增加费用的，建设单位应当予以保障。
条件义务
-/
def check_d7062fcb715b_12 : Clause := .duty "调整勘察、设计和施工工期涉及增加费用的" "建设单位" "予以保障"
theorem rule_d7062fcb715b_12 (f : Key → Fact) :
    evaluate check_d7062fcb715b_12 f = .opposed ↔ Opposed check_d7062fcb715b_12 f :=
  opposed_iff _ _
example : probes check_d7062fcb715b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第十九条（节选）　建设工程使用建筑幕墙的，应当符合市人民政府的相关规定。
条件义务
-/
def check_d7062fcb715b_19 : Clause := .duty "建设工程使用建筑幕墙的" "" "符合市人民政府的相关规定"
theorem rule_d7062fcb715b_19 (f : Key → Fact) :
    evaluate check_d7062fcb715b_19 f = .opposed ↔ Opposed check_d7062fcb715b_19 f :=
  opposed_iff _ _
example : probes check_d7062fcb715b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第二十八条（节选）　施工单位应当组建施工现场项目管理机构，并根据合同约定配备相应的项目负责人、技术负责人、专职质量管理和安全管理人员等技术、管理人员。
并列义务
-/
def check_d7062fcb715b_28 : Clause := .both "施工单位" "组建施工现场项目管理机构" "根据合同约定配备相应的项目负责人、技术负责人、专职质量管理和安全管理人员等技术、管理人员"
theorem rule_d7062fcb715b_28 (f : Key → Fact) :
    evaluate check_d7062fcb715b_28 f = .opposed ↔ Opposed check_d7062fcb715b_28 f :=
  opposed_iff _ _
example : probes check_d7062fcb715b_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第三十二条（节选）　施工单位按照国家和本市有关规定实行劳务分包的，劳务分包单位应当具备相应的资质。
条件义务
-/
def check_d7062fcb715b_32 : Clause := .duty "施工单位按照国家和本市有关规定实行劳务分包的" "劳务分包单位" "具备相应的资质"
theorem rule_d7062fcb715b_32 (f : Key → Fact) :
    evaluate check_d7062fcb715b_32 f = .opposed ↔ Opposed check_d7062fcb715b_32 f :=
  opposed_iff _ _
example : probes check_d7062fcb715b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第三十八条（节选）　建筑起重机械在使用过程中首次加节顶升的，应当经有相应资质的检验检测单位监督检验合格。
条件义务
-/
def check_d7062fcb715b_38 : Clause := .duty "建筑起重机械在使用过程中首次加节顶升的" "" "经有相应资质的检验检测单位监督检验合格"
theorem rule_d7062fcb715b_38 (f : Key → Fact) :
    evaluate check_d7062fcb715b_38 f = .opposed ↔ Opposed check_d7062fcb715b_38 f :=
  opposed_iff _ _
example : probes check_d7062fcb715b_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第十一条（节选）　市和区、县人民政府应当加强征兵宣传教育工作的领导，并将其纳入爱国主义教育、国防教育和法制宣传教育规划。
并列义务
-/
def check_881baf7c18cf_11 : Clause := .both "市和区、县人民政府" "加强征兵宣传教育工作的领导" "将其纳入爱国主义教育、国防教育和法制宣传教育规划"
theorem rule_881baf7c18cf_11 (f : Key → Fact) :
    evaluate check_881baf7c18cf_11 f = .opposed ↔ Opposed check_881baf7c18cf_11 f :=
  opposed_iff _ _
example : probes check_881baf7c18cf_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第四十七条（节选）　社会力量参与急救医疗服务的，应当服从卫生健康行政部门的统一组织、管理。
条件义务
-/
def check_28c4a859cadc_47 : Clause := .duty "社会力量参与急救医疗服务的" "" "服从卫生健康行政部门的统一组织、管理"
theorem rule_28c4a859cadc_47 (f : Key → Fact) :
    evaluate check_28c4a859cadc_47 f = .opposed ↔ Opposed check_28c4a859cadc_47 f :=
  opposed_iff _ _
example : probes check_28c4a859cadc_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第二十七条（节选）　捐赠人捐赠本企业产品的，应当依法承担产品质量责任和义务。
条件义务
-/
def check_c72788648042_27 : Clause := .duty "捐赠人捐赠本企业产品的" "" "依法承担产品质量责任和义务"
theorem rule_c72788648042_27 (f : Key → Fact) :
    evaluate check_c72788648042_27 f = .opposed ↔ Opposed check_c72788648042_27 f :=
  opposed_iff _ _
example : probes check_c72788648042_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第五十条（节选）　慈善组织的财务会计报告按照国家有关规定须经审计的，应当在审计后向社会公开。
条件义务
-/
def check_c72788648042_50 : Clause := .duty "慈善组织的财务会计报告按照国家有关规定须经审计的" "" "在审计后向社会公开"
theorem rule_c72788648042_50 (f : Key → Fact) :
    evaluate check_c72788648042_50 f = .opposed ↔ Opposed check_c72788648042_50 f :=
  opposed_iff _ _
example : probes check_c72788648042_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第五十四条（节选）　捐赠人要求对其捐赠行为、捐赠财产等有关信息不予公开的，慈善组织应当尊重捐赠人的意愿。
条件义务
-/
def check_c72788648042_54 : Clause := .duty "捐赠人要求对其捐赠行为、捐赠财产等有关信息不予公开的" "慈善组织" "尊重捐赠人的意愿"
theorem rule_c72788648042_54 (f : Key → Fact) :
    evaluate check_c72788648042_54 f = .opposed ↔ Opposed check_c72788648042_54 f :=
  opposed_iff _ _
example : probes check_c72788648042_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第八条（节选）　对经查证确属违法建筑需要拆除的，拆违实施部门应当作出责令限期拆除的书面决定。
条件义务
-/
def check_074fa8033073_8 : Clause := .duty "对经查证确属违法建筑需要拆除的" "拆违实施部门" "作出责令限期拆除的书面决定"
theorem rule_074fa8033073_8 (f : Key → Fact) :
    evaluate check_074fa8033073_8 f = .opposed ↔ Opposed check_074fa8033073_8 f :=
  opposed_iff _ _
example : probes check_074fa8033073_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第十条（节选）　当事人在责令限期拆除决定规定的期限内拒不拆除违法建筑的，市或者区人民政府应当催告当事人履行义务。
条件义务
-/
def check_074fa8033073_10 : Clause := .duty "当事人在责令限期拆除决定规定的期限内拒不拆除违法建筑的" "市或者区人民政府" "催告当事人履行义务"
theorem rule_074fa8033073_10 (f : Key → Fact) :
    evaluate check_074fa8033073_10 f = .opposed ↔ Opposed check_074fa8033073_10 f :=
  opposed_iff _ _
example : probes check_074fa8033073_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第十六条（节选）　利用违法建筑从事经营活动的，不得办理营业执照等相关证照。
条件禁止
-/
def check_074fa8033073_16 : Clause := .ban "利用违法建筑从事经营活动的" "" "办理营业执照等相关证照"
theorem rule_074fa8033073_16 (f : Key → Fact) :
    evaluate check_074fa8033073_16 f = .opposed ↔ Opposed check_074fa8033073_16 f :=
  opposed_iff _ _
example : probes check_074fa8033073_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第二十一条（节选）　城镇排水与污水处理设施运行产生废气的，建设单位应当同步建设大气污染物处理设施。
条件义务
-/
def check_efc9d9465cf8_21 : Clause := .duty "城镇排水与污水处理设施运行产生废气的" "建设单位" "同步建设大气污染物处理设施"
theorem rule_efc9d9465cf8_21 (f : Key → Fact) :
    evaluate check_efc9d9465cf8_21 f = .opposed ↔ Opposed check_efc9d9465cf8_21 f :=
  opposed_iff _ _
example : probes check_efc9d9465cf8_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第十一条（节选）　本市仲裁机构应当依法聘任仲裁员，并按照不同专业设仲裁员名册。
并列义务
-/
def check_901fbde0c448_11 : Clause := .both "本市仲裁机构" "依法聘任仲裁员" "按照不同专业设仲裁员名册"
theorem rule_901fbde0c448_11 (f : Key → Fact) :
    evaluate check_901fbde0c448_11 f = .opposed ↔ Opposed check_901fbde0c448_11 f :=
  opposed_iff _ _
example : probes check_901fbde0c448_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第四十六条（节选）　非金融机构涉及金融风险的，市有关行业主管部门和区人民政府应当按照国家和本市有关规定承担相应风险处置责任。
条件义务
-/
def check_7d11432b70f0_46 : Clause := .duty "非金融机构涉及金融风险的" "市有关行业主管部门和区人民政府" "按照国家和本市有关规定承担相应风险处置责任"
theorem rule_7d11432b70f0_46 (f : Key → Fact) :
    evaluate check_7d11432b70f0_46 f = .opposed ↔ Opposed check_7d11432b70f0_46 f :=
  opposed_iff _ _
example : probes check_7d11432b70f0_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第五十六条（节选）　各类创新主体开展涉及生命健康、人工智能等方面研究的，应当按照国家和本市有关规定进行伦理审查。
条件义务
-/
def check_4201e9beaee2_56 : Clause := .duty "各类创新主体开展涉及生命健康、人工智能等方面研究的" "" "按照国家和本市有关规定进行伦理审查"
theorem rule_4201e9beaee2_56 (f : Key → Fact) :
    evaluate check_4201e9beaee2_56 f = .opposed ↔ Opposed check_4201e9beaee2_56 f :=
  opposed_iff _ _
example : probes check_4201e9beaee2_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第十条（节选）　督学与被督导单位有利害关系或者有其他可能影响客观公正实施教育督导情形的，应当回避。
条件义务
-/
def check_e1c0a8b502c2_10 : Clause := .duty "督学与被督导单位有利害关系或者有其他可能影响客观公正实施教育督导情形的" "" "回避"
theorem rule_e1c0a8b502c2_10 (f : Key → Fact) :
    evaluate check_e1c0a8b502c2_10 f = .opposed ↔ Opposed check_e1c0a8b502c2_10 f :=
  opposed_iff _ _
example : probes check_e1c0a8b502c2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第十八条（节选）　教育督导机构要求被督导单位组织自评的，被督导单位应当在通知规定期限内报送自评报告。
条件义务
-/
def check_e1c0a8b502c2_18 : Clause := .duty "教育督导机构要求被督导单位组织自评的" "被督导单位" "在通知规定期限内报送自评报告"
theorem rule_e1c0a8b502c2_18 (f : Key → Fact) :
    evaluate check_e1c0a8b502c2_18 f = .opposed ↔ Opposed check_e1c0a8b502c2_18 f :=
  opposed_iff _ _
example : probes check_e1c0a8b502c2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第十三条（节选）　法律、行政法规对数据收集的目的和范围有规定的，应当在法律、行政法规规定的目的和范围内收集。
条件义务
-/
def check_73ae098bb7c2_13 : Clause := .duty "法律、行政法规对数据收集的目的和范围有规定的" "" "在法律、行政法规规定的目的和范围内收集"
theorem rule_73ae098bb7c2_13 (f : Key → Fact) :
    evaluate check_73ae098bb7c2_13 f = .opposed ↔ Opposed check_73ae098bb7c2_13 f :=
  opposed_iff _ _
example : probes check_73ae098bb7c2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第三十三条（节选）　已归集的公共数据发生变更、失效等情形的，公共管理和服务机构应当及时更新。
条件义务
-/
def check_73ae098bb7c2_33 : Clause := .duty "已归集的公共数据发生变更、失效等情形的" "公共管理和服务机构" "及时更新"
theorem rule_73ae098bb7c2_33 (f : Key → Fact) :
    evaluate check_73ae098bb7c2_33 f = .opposed ↔ Opposed check_73ae098bb7c2_33 f :=
  opposed_iff _ _
example : probes check_73ae098bb7c2_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第十三条（节选）　艺术表演团体在职的专业演员要求在营业性文化娱乐场所从事演出的，应当取得所在单位的同意。
条件义务
-/
def check_108575d75441_13 : Clause := .duty "艺术表演团体在职的专业演员要求在营业性文化娱乐场所从事演出的" "" "取得所在单位的同意"
theorem rule_108575d75441_13 (f : Key → Fact) :
    evaluate check_108575d75441_13 f = .opposed ↔ Opposed check_108575d75441_13 f :=
  opposed_iff _ _
example : probes check_108575d75441_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第二十七条（节选）　无《文化经营许可证》的单位需要举办临时性文化娱乐经营活动的，应当向市文化行政管理部门申请《临时性文化经营许可证》。
条件义务
-/
def check_108575d75441_27 : Clause := .duty "无《文化经营许可证》的单位需要举办临时性文化娱乐经营活动的" "" "向市文化行政管理部门申请《临时性文化经营许可证》"
theorem rule_108575d75441_27 (f : Key → Fact) :
    evaluate check_108575d75441_27 f = .opposed ↔ Opposed check_108575d75441_27 f :=
  opposed_iff _ _
example : probes check_108575d75441_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第三十四条（节选）　市文物行政管理部门应当建立文物经营者诚信档案，并定期向社会公布不诚信企业名单。
并列义务
-/
def check_016c7267f7f9_34 : Clause := .both "市文物行政管理部门" "建立文物经营者诚信档案" "定期向社会公布不诚信企业名单"
theorem rule_016c7267f7f9_34 (f : Key → Fact) :
    evaluate check_016c7267f7f9_34 f = .opposed ↔ Opposed check_016c7267f7f9_34 f :=
  opposed_iff _ _
example : probes check_016c7267f7f9_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第四十三条（节选）　法律、法规规定需经相关行政管理部门许可的，应当取得相应的经营许可证。
条件义务
-/
def check_e522a675232f_43 : Clause := .duty "法律、法规规定需经相关行政管理部门许可的" "" "取得相应的经营许可证"
theorem rule_e522a675232f_43 (f : Key → Fact) :
    evaluate check_e522a675232f_43 f = .opposed ↔ Opposed check_e522a675232f_43 f :=
  opposed_iff _ _
example : probes check_e522a675232f_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第五十三条（节选）　旅行社需要租用客运车辆、船舶的，应当选择具有相应资质的运输企业和已投保法定强制保险的车辆、船舶。
条件义务
-/
def check_e522a675232f_53 : Clause := .duty "旅行社需要租用客运车辆、船舶的" "" "选择具有相应资质的运输企业和已投保法定强制保险的车辆、船舶"
theorem rule_e522a675232f_53 (f : Key → Fact) :
    evaluate check_e522a675232f_53 f = .opposed ↔ Opposed check_e522a675232f_53 f :=
  opposed_iff _ _
example : probes check_e522a675232f_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第六十条（节选）　通过网络经营旅游交通、住宿、餐饮、游览、娱乐等单项代定业务的，应当选择具有相应经营资质的经营者作为服务提供方。
条件义务
-/
def check_e522a675232f_60 : Clause := .duty "通过网络经营旅游交通、住宿、餐饮、游览、娱乐等单项代定业务的" "" "选择具有相应经营资质的经营者作为服务提供方"
theorem rule_e522a675232f_60 (f : Key → Fact) :
    evaluate check_e522a675232f_60 f = .opposed ↔ Opposed check_e522a675232f_60 f :=
  opposed_iff _ _
example : probes check_e522a675232f_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第三十三条（节选）　因特殊情况设置临时无障碍设施的，应当符合无障碍设施工程建设强制性标准的相关技术要求。
条件义务
-/
def check_8ffd735b1987_33 : Clause := .duty "因特殊情况设置临时无障碍设施的" "" "符合无障碍设施工程建设强制性标准的相关技术要求"
theorem rule_8ffd735b1987_33 (f : Key → Fact) :
    evaluate check_8ffd735b1987_33 f = .opposed ↔ Opposed check_8ffd735b1987_33 f :=
  opposed_iff _ _
example : probes check_8ffd735b1987_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第四十七条（节选）　司法机关、法律援助机构应当为有无障碍需求的社会成员参加诉讼活动、获得法律援助提供无障碍服务，并按照国家有关规定提供手语翻译、盲文翻译等服务。
并列义务
-/
def check_8ffd735b1987_47 : Clause := .both "司法机关、法律援助机构" "为有无障碍需求的社会成员参加诉讼活动、获得法律援助提供无障碍服务" "按照国家有关规定提供手语翻译、盲文翻译等服务"
theorem rule_8ffd735b1987_47 (f : Key → Fact) :
    evaluate check_8ffd735b1987_47 f = .opposed ↔ Opposed check_8ffd735b1987_47 f :=
  opposed_iff _ _
example : probes check_8ffd735b1987_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第五十三条（节选）　残疾人携带服务犬出入公共场所、使用交通运输设施和公共交通运输工具的，应当采取必要的防护措施。
条件义务
-/
def check_8ffd735b1987_53 : Clause := .duty "残疾人携带服务犬出入公共场所、使用交通运输设施和公共交通运输工具的" "" "采取必要的防护措施"
theorem rule_8ffd735b1987_53 (f : Key → Fact) :
    evaluate check_8ffd735b1987_53 f = .opposed ↔ Opposed check_8ffd735b1987_53 f :=
  opposed_iff _ _
example : probes check_8ffd735b1987_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第四十七条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
条件义务
-/
def check_c997d5bb5253_47 : Clause := .duty "通过查询或者其他方式发现其工作人员具有上述行为的" "" "及时解聘"
theorem rule_c997d5bb5253_47 (f : Key → Fact) :
    evaluate check_c997d5bb5253_47 f = .opposed ↔ Opposed check_c997d5bb5253_47 f :=
  opposed_iff _ _
example : probes check_c997d5bb5253_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第八十三条（节选）　民政部门承担临时监护或者长期监护职责的，财政、教育、卫生健康、公安等部门应当根据各自职责予以配合。
条件义务
-/
def check_c997d5bb5253_83 : Clause := .duty "民政部门承担临时监护或者长期监护职责的" "财政、教育、卫生健康、公安等部门" "根据各自职责予以配合"
theorem rule_c997d5bb5253_83 (f : Key → Fact) :
    evaluate check_c997d5bb5253_83 f = .opposed ↔ Opposed check_c997d5bb5253_83 f :=
  opposed_iff _ _
example : probes check_c997d5bb5253_83 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第七条（节选）　村民选举委员会成员被确定为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_c9dfe2428413_7 : Clause := .duty "村民选举委员会成员被确定为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_c9dfe2428413_7 (f : Key → Fact) :
    evaluate check_c9dfe2428413_7 f = .opposed ↔ Opposed check_c9dfe2428413_7 f :=
  opposed_iff _ _
example : probes check_c9dfe2428413_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第三十二条（节选）　村民委员会的选举经费确有困难的，乡、镇人民政府应当给予适当补助。
条件义务
-/
def check_c9dfe2428413_32 : Clause := .duty "村民委员会的选举经费确有困难的" "乡、镇人民政府" "给予适当补助"
theorem rule_c9dfe2428413_32 (f : Key → Fact) :
    evaluate check_c9dfe2428413_32 f = .opposed ↔ Opposed check_c9dfe2428413_32 f :=
  opposed_iff _ _
example : probes check_c9dfe2428413_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第三十六条（节选）　市、区标准化行政主管部门和有关行政管理部门应当向社会公开受理举报、投诉的渠道，并依法、及时进行核实、处理和答复。
并列义务
-/
def check_d4b3f4024383_36 : Clause := .both "市、区标准化行政主管部门和有关行政管理部门" "向社会公开受理举报、投诉的渠道" "依法、及时进行核实、处理和答复"
theorem rule_d4b3f4024383_36 (f : Key → Fact) :
    evaluate check_d4b3f4024383_36 f = .opposed ↔ Opposed check_d4b3f4024383_36 f :=
  opposed_iff _ _
example : probes check_d4b3f4024383_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第二十四条（节选）　相关业务主管部门应当及时接收，并按照规定做好归档工作。
并列义务
-/
def check_d5645e67f5b6_24 : Clause := .both "相关业务主管部门" "及时接收" "按照规定做好归档工作"
theorem rule_d5645e67f5b6_24 (f : Key → Fact) :
    evaluate check_d5645e67f5b6_24 f = .opposed ↔ Opposed check_d5645e67f5b6_24 f :=
  opposed_iff _ _
example : probes check_d5645e67f5b6_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第三十二条（节选）　档案馆将寄存档案向社会提供利用的，应当征得档案寄存者的同意。
条件义务
-/
def check_d5645e67f5b6_32 : Clause := .duty "档案馆将寄存档案向社会提供利用的" "" "征得档案寄存者的同意"
theorem rule_d5645e67f5b6_32 (f : Key → Fact) :
    evaluate check_d5645e67f5b6_32 f = .opposed ↔ Opposed check_d5645e67f5b6_32 f :=
  opposed_iff _ _
example : probes check_d5645e67f5b6_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第十五条（节选）　法律、行政法规对检验检测人员有执业资格规定的，检验检测人员应当符合相应的资格要求。
条件义务
-/
def check_7efc45a17005_15 : Clause := .duty "法律、行政法规对检验检测人员有执业资格规定的" "检验检测人员" "符合相应的资格要求"
theorem rule_7efc45a17005_15 (f : Key → Fact) :
    evaluate check_7efc45a17005_15 f = .opposed ↔ Opposed check_7efc45a17005_15 f :=
  opposed_iff _ _
example : probes check_7efc45a17005_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第二十二条（节选）　检验检测机构通过采样、抽样等方式获取样品的，应当与委托人约定采样、抽样的具体要求。
条件义务
-/
def check_7efc45a17005_22 : Clause := .duty "检验检测机构通过采样、抽样等方式获取样品的" "" "与委托人约定采样、抽样的具体要求"
theorem rule_7efc45a17005_22 (f : Key → Fact) :
    evaluate check_7efc45a17005_22 f = .opposed ↔ Opposed check_7efc45a17005_22 f :=
  opposed_iff _ _
example : probes check_7efc45a17005_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第三十六条（节选）　发现检验检测机构存在违法活动的，应当及时向检验检测监督管理部门报告。
条件义务
-/
def check_7efc45a17005_36 : Clause := .duty "发现检验检测机构存在违法活动的" "" "及时向检验检测监督管理部门报告"
theorem rule_7efc45a17005_36 (f : Key → Fact) :
    evaluate check_7efc45a17005_36 f = .opposed ↔ Opposed check_7efc45a17005_36 f :=
  opposed_iff _ _
example : probes check_7efc45a17005_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第十一条（节选）　未经验审或者验审不合格的，不得继续从事殡葬服务活动。
条件禁止
-/
def check_39929d89fc2b_11 : Clause := .ban "未经验审或者验审不合格的" "" "继续从事殡葬服务活动"
theorem rule_39929d89fc2b_11 (f : Key → Fact) :
    evaluate check_39929d89fc2b_11 f = .opposed ↔ Opposed check_39929d89fc2b_11 f :=
  opposed_iff _ _
example : probes check_39929d89fc2b_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第十八条（节选）　因特殊情况需要将遗体运出本市的，应当经市民政部门批准。
条件义务
-/
def check_39929d89fc2b_18 : Clause := .duty "因特殊情况需要将遗体运出本市的" "" "经市民政部门批准"
theorem rule_39929d89fc2b_18 (f : Key → Fact) :
    evaluate check_39929d89fc2b_18 f = .opposed ↔ Opposed check_39929d89fc2b_18 f :=
  opposed_iff _ _
example : probes check_39929d89fc2b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第三十条（节选）　孕妇无行为能力的，应当经其监护人签字同意。
条件义务
-/
def check_014077948906_30 : Clause := .duty "孕妇无行为能力的" "" "经其监护人签字同意"
theorem rule_014077948906_30 (f : Key → Fact) :
    evaluate check_014077948906_30 f = .opposed ↔ Opposed check_014077948906_30 f :=
  opposed_iff _ _
example : probes check_014077948906_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第八条（节选）　在机场地区新建、改建、扩建工程项目的，建设单位应当向规划国土行政管理部门提出书面申请。
条件义务
-/
def check_a263785f8cf4_8 : Clause := .duty "在机场地区新建、改建、扩建工程项目的" "建设单位" "向规划国土行政管理部门提出书面申请"
theorem rule_a263785f8cf4_8 (f : Key → Fact) :
    evaluate check_a263785f8cf4_8 f = .opposed ↔ Opposed check_a263785f8cf4_8 f :=
  opposed_iff _ _
example : probes check_a263785f8cf4_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第十五条（节选）　机场管理机构和公共航空运输企业应当按照国家有关规定实施安全检查工作，并接受有关公安部门的监督检查。
并列义务
-/
def check_a263785f8cf4_15 : Clause := .both "机场管理机构和公共航空运输企业" "按照国家有关规定实施安全检查工作" "接受有关公安部门的监督检查"
theorem rule_a263785f8cf4_15 (f : Key → Fact) :
    evaluate check_a263785f8cf4_15 f = .opposed ↔ Opposed check_a263785f8cf4_15 f :=
  opposed_iff _ _
example : probes check_a263785f8cf4_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第二十一条（节选）　对民用航空无线电专用频率造成有害干扰的，有关单位或者个人应当排除干扰。
条件义务
-/
def check_a263785f8cf4_21 : Clause := .duty "对民用航空无线电专用频率造成有害干扰的" "有关单位或者个人" "排除干扰"
theorem rule_a263785f8cf4_21 (f : Key → Fact) :
    evaluate check_a263785f8cf4_21 f = .opposed ↔ Opposed check_a263785f8cf4_21 f :=
  opposed_iff _ _
example : probes check_a263785f8cf4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第二十四条（节选）　民营经济组织正常生产经营活动产生的现金流量以及提供的担保标的价值等条件已符合贷款审批条件的，不得违法再要求其股东、实际控制人、法定代表人、董事、监事、高级管理人员及其近亲属提供保证担保。
条件禁止
-/
def check_c452535b2b0c_24 : Clause := .ban "民营经济组织正常生产经营活动产生的现金流量以及提供的担保标的价值等条件已符合贷款审批条件的" "" "违法再要求其股东、实际控制人、法定代表人、董事、监事、高级管理人员及其近亲属提供保证担保"
theorem rule_c452535b2b0c_24 (f : Key → Fact) :
    evaluate check_c452535b2b0c_24 f = .opposed ↔ Opposed check_c452535b2b0c_24 f :=
  opposed_iff _ _
example : probes check_c452535b2b0c_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第七十七条（节选）　发现存在违法情形的，应当依法提出抗诉、纠正意见、检察建议。
条件义务
-/
def check_c452535b2b0c_77 : Clause := .duty "发现存在违法情形的" "" "依法提出抗诉、纠正意见、检察建议"
theorem rule_c452535b2b0c_77 (f : Key → Fact) :
    evaluate check_c452535b2b0c_77 f = .opposed ↔ Opposed check_c452535b2b0c_77 f :=
  opposed_iff _ _
example : probes check_c452535b2b0c_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第十八条（节选）　确因城市建设需要拆迁防空警报设施的，应当报防空警报设施所在地的区民防办批准。
条件义务
-/
def check_aca421d320bd_18 : Clause := .duty "确因城市建设需要拆迁防空警报设施的" "" "报防空警报设施所在地的区民防办批准"
theorem rule_aca421d320bd_18 (f : Key → Fact) :
    evaluate check_aca421d320bd_18 f = .opposed ↔ Opposed check_aca421d320bd_18 f :=
  opposed_iff _ _
example : probes check_aca421d320bd_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第二十五条（节选）　如有损坏或者无法归还的，市或者区人民政府应当给予补偿。
条件义务
-/
def check_aca421d320bd_25 : Clause := .duty "如有损坏或者无法归还的" "市或者区人民政府" "给予补偿"
theorem rule_aca421d320bd_25 (f : Key → Fact) :
    evaluate check_aca421d320bd_25 f = .opposed ↔ Opposed check_aca421d320bd_25 f :=
  opposed_iff _ _
example : probes check_aca421d320bd_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第十四条（节选）　布点方案外其他需要设置气象探测设施的，气象主管机构应当提供相应的指导和服务。
条件义务
-/
def check_3d1bc764b829_14 : Clause := .duty "布点方案外其他需要设置气象探测设施的" "气象主管机构" "提供相应的指导和服务"
theorem rule_3d1bc764b829_14 (f : Key → Fact) :
    evaluate check_3d1bc764b829_14 f = .opposed ↔ Opposed check_3d1bc764b829_14 f :=
  opposed_iff _ _
example : probes check_3d1bc764b829_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第十六条（节选）　在依法纳入保护范围的气象台站和单独设立的气象探测设施的探测环境保护范围内新建、改建、扩建建设工程的，应当遵守国家规定。
条件义务
-/
def check_3d1bc764b829_16 : Clause := .duty "在依法纳入保护范围的气象台站和单独设立的气象探测设施的探测环境保护范围内新建、改建、扩建建设工程的" "" "遵守国家规定"
theorem rule_3d1bc764b829_16 (f : Key → Fact) :
    evaluate check_3d1bc764b829_16 f = .opposed ↔ Opposed check_3d1bc764b829_16 f :=
  opposed_iff _ _
example : probes check_3d1bc764b829_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第十八条（节选）　灾害性天气警报或者气象灾害预警信号解除的，应当即时撤除。
条件义务
-/
def check_3d1bc764b829_18 : Clause := .duty "灾害性天气警报或者气象灾害预警信号解除的" "" "即时撤除"
theorem rule_3d1bc764b829_18 (f : Key → Fact) :
    evaluate check_3d1bc764b829_18 f = .opposed ↔ Opposed check_3d1bc764b829_18 f :=
  opposed_iff _ _
example : probes check_3d1bc764b829_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第二十六条（节选）　市、区人民政府和有关部门应当组织制定本行政区域的气象灾害应急预案，并按照规定备案。
并列义务
-/
def check_3d1bc764b829_26 : Clause := .both "市、区人民政府和有关部门" "组织制定本行政区域的气象灾害应急预案" "按照规定备案"
theorem rule_3d1bc764b829_26 (f : Key → Fact) :
    evaluate check_3d1bc764b829_26 f = .opposed ↔ Opposed check_3d1bc764b829_26 f :=
  opposed_iff _ _
example : probes check_3d1bc764b829_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第二十八条（节选）　委托物业服务企业履行雷电防护装置日常检查、维护责任的，应当在物业服务合同中约定相关权利和义务。
条件义务
-/
def check_3d1bc764b829_28 : Clause := .duty "委托物业服务企业履行雷电防护装置日常检查、维护责任的" "" "在物业服务合同中约定相关权利和义务"
theorem rule_3d1bc764b829_28 (f : Key → Fact) :
    evaluate check_3d1bc764b829_28 f = .opposed ↔ Opposed check_3d1bc764b829_28 f :=
  opposed_iff _ _
example : probes check_3d1bc764b829_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第二十三条（节选）　有关单位和个人应当注意接收预警信息和水上安全提示信息，并采取相应的应急防范措施。
并列义务
-/
def check_c2f81e80b2e6_23 : Clause := .both "有关单位和个人" "注意接收预警信息和水上安全提示信息" "采取相应的应急防范措施"
theorem rule_c2f81e80b2e6_23 (f : Key → Fact) :
    evaluate check_c2f81e80b2e6_23 f = .opposed ↔ Opposed check_c2f81e80b2e6_23 f :=
  opposed_iff _ _
example : probes check_c2f81e80b2e6_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第十一条（节选）　水务行政管理部门应当加强用水定额和计划管理，并对重点取水单位和重点用水单位的取水、用水情况进行实时监测。
并列义务
-/
def check_fd9a52212196_11 : Clause := .both "水务行政管理部门" "加强用水定额和计划管理" "对重点取水单位和重点用水单位的取水、用水情况进行实时监测"
theorem rule_fd9a52212196_11 (f : Key → Fact) :
    evaluate check_fd9a52212196_11 f = .opposed ↔ Opposed check_fd9a52212196_11 f :=
  opposed_iff _ _
example : probes check_fd9a52212196_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第十三条（节选）　已建公共建筑未安装使用节水型设备、器具的，应当逐步更新改造。
条件义务
-/
def check_fd9a52212196_13 : Clause := .duty "已建公共建筑未安装使用节水型设备、器具的" "" "逐步更新改造"
theorem rule_fd9a52212196_13 (f : Key → Fact) :
    evaluate check_fd9a52212196_13 f = .opposed ↔ Opposed check_fd9a52212196_13 f :=
  opposed_iff _ _
example : probes check_fd9a52212196_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第二十三条（节选）　河长相关信息发生变化的，应当及时予以更新。
条件义务
-/
def check_fd9a52212196_23 : Clause := .duty "河长相关信息发生变化的" "" "及时予以更新"
theorem rule_fd9a52212196_23 (f : Key → Fact) :
    evaluate check_fd9a52212196_23 f = .opposed ↔ Opposed check_fd9a52212196_23 f :=
  opposed_iff _ _
example : probes check_fd9a52212196_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第十一条（节选）　编制河道规划涉及航道的，河道行政主管部门应当事先征求航道行政管理部门的意见。
条件义务
-/
def check_b15b03ef2e8b_11 : Clause := .duty "编制河道规划涉及航道的" "河道行政主管部门" "事先征求航道行政管理部门的意见"
theorem rule_b15b03ef2e8b_11 (f : Key → Fact) :
    evaluate check_b15b03ef2e8b_11 f = .opposed ↔ Opposed check_b15b03ef2e8b_11 f :=
  opposed_iff _ _
example : probes check_b15b03ef2e8b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第十四条（节选）　乡（镇）人民政府应当对其所管理的河道制定年度整治计划，并组织实施。
并列义务
-/
def check_b15b03ef2e8b_14 : Clause := .both "乡（镇）人民政府" "对其所管理的河道制定年度整治计划" "组织实施"
theorem rule_b15b03ef2e8b_14 (f : Key → Fact) :
    evaluate check_b15b03ef2e8b_14 f = .opposed ↔ Opposed check_b15b03ef2e8b_14 f :=
  opposed_iff _ _
example : probes check_b15b03ef2e8b_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第十八条（节选）　未经市水行政主管部门或者区河道行政主管部门审核同意的，建设单位不得开工建设。
条件禁止
-/
def check_b15b03ef2e8b_18 : Clause := .ban "未经市水行政主管部门或者区河道行政主管部门审核同意的" "建设单位" "开工建设"
theorem rule_b15b03ef2e8b_18 (f : Key → Fact) :
    evaluate check_b15b03ef2e8b_18 f = .opposed ↔ Opposed check_b15b03ef2e8b_18 f :=
  opposed_iff _ _
example : probes check_b15b03ef2e8b_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第二十六条（节选）　汛期影响行洪排涝安全的，应当服从防汛指挥部的紧急处理决定。
条件义务
-/
def check_b15b03ef2e8b_26 : Clause := .duty "汛期影响行洪排涝安全的" "" "服从防汛指挥部的紧急处理决定"
theorem rule_b15b03ef2e8b_26 (f : Key → Fact) :
    evaluate check_b15b03ef2e8b_26 f = .opposed ↔ Opposed check_b15b03ef2e8b_26 f :=
  opposed_iff _ _
example : probes check_b15b03ef2e8b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第十八条（节选）　未经登记的，不得从事测绘活动。
条件禁止
-/
def check_8babb139263a_18 : Clause := .ban "未经登记的" "" "从事测绘活动"
theorem rule_8babb139263a_18 (f : Key → Fact) :
    evaluate check_8babb139263a_18 f = .opposed ↔ Opposed check_8babb139263a_18 f :=
  opposed_iff _ _
example : probes check_8babb139263a_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第二十四条（节选）　代理经销进口商品的，应当依法在商品上标明代理商、进口商或者经销商的名称和地址。
条件义务
-/
def check_f4f5dee5a30b_24 : Clause := .duty "代理经销进口商品的" "" "依法在商品上标明代理商、进口商或者经销商的名称和地址"
theorem rule_f4f5dee5a30b_24 (f : Key → Fact) :
    evaluate check_f4f5dee5a30b_24 f = .opposed ↔ Opposed check_f4f5dee5a30b_24 f :=
  opposed_iff _ _
example : probes check_f4f5dee5a30b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第二十五条（节选）　经营者提供商品或者服务的，应当按照规定明码标价。
条件义务
-/
def check_f4f5dee5a30b_25 : Clause := .duty "经营者提供商品或者服务的" "" "按照规定明码标价"
theorem rule_f4f5dee5a30b_25 (f : Key → Fact) :
    evaluate check_f4f5dee5a30b_25 f = .opposed ↔ Opposed check_f4f5dee5a30b_25 f :=
  opposed_iff _ _
example : probes check_f4f5dee5a30b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第四十条（节选）　经营者采取随机抽取的方式向消费者销售特定范围内商品或者提供服务的，应当按照规定以显著方式公示抽取规则、商品或者服务分布、提供数量、抽取概率等关键信息。
条件义务
-/
def check_f4f5dee5a30b_40 : Clause := .duty "经营者采取随机抽取的方式向消费者销售特定范围内商品或者提供服务的" "" "按照规定以显著方式公示抽取规则、商品或者服务分布、提供数量、抽取概率等关键信息"
theorem rule_f4f5dee5a30b_40 (f : Key → Fact) :
    evaluate check_f4f5dee5a30b_40 f = .opposed ↔ Opposed check_f4f5dee5a30b_40 f :=
  opposed_iff _ _
example : probes check_f4f5dee5a30b_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
