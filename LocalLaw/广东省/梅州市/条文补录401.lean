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

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第九条（节选）　市、县级人民政府应当按照标准建设政务服务中心，并设立企业服务专区。
并列义务
-/
def check_0d0b2a2cfba9_9 : Clause := .both "市、县级人民政府" "按照标准建设政务服务中心" "设立企业服务专区"
theorem rule_0d0b2a2cfba9_9 (f : Key → Fact) :
    evaluate check_0d0b2a2cfba9_9 f = .opposed ↔ Opposed check_0d0b2a2cfba9_9 f :=
  opposed_iff _ _
example : probes check_0d0b2a2cfba9_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第二十一条（节选）　市、县（县级市）人民政府自然资源主管部门应当将生活垃圾处理设施用地纳入详细规划，并依法向社会公布。
并列义务
-/
def check_cf4c0f4f1741_21 : Clause := .both "市、县（县级市）人民政府自然资源主管部门" "将生活垃圾处理设施用地纳入详细规划" "依法向社会公布"
theorem rule_cf4c0f4f1741_21 (f : Key → Fact) :
    evaluate check_cf4c0f4f1741_21 f = .opposed ↔ Opposed check_cf4c0f4f1741_21 f :=
  opposed_iff _ _
example : probes check_cf4c0f4f1741_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第三十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或向提案人说明。
条件义务
-/
def check_91a94061c1d1_38 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或向提案人说明"
theorem rule_91a94061c1d1_38 (f : Key → Fact) :
    evaluate check_91a94061c1d1_38 f = .opposed ↔ Opposed check_91a94061c1d1_38 f :=
  opposed_iff _ _
example : probes check_91a94061c1d1_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第六十四条（节选）　地方性法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_91a94061c1d1_64 : Clause := .duty "地方性法规被修改的" "" "公布新的法规文本"
theorem rule_91a94061c1d1_64 (f : Key → Fact) :
    evaluate check_91a94061c1d1_64 f = .opposed ↔ Opposed check_91a94061c1d1_64 f :=
  opposed_iff _ _
example : probes check_91a94061c1d1_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第十九条（节选）　出现损坏的，管理维护单位或者所有人应当及时组织修复。
条件义务
-/
def check_e4f9fb83b21e_19 : Clause := .duty "出现损坏的" "管理维护单位或者所有人" "及时组织修复"
theorem rule_e4f9fb83b21e_19 (f : Key → Fact) :
    evaluate check_e4f9fb83b21e_19 f = .opposed ↔ Opposed check_e4f9fb83b21e_19 f :=
  opposed_iff _ _
example : probes check_e4f9fb83b21e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第二十四条（节选）　户外广告出现外型污损、图文残缺、灯光显示不完整等影响市容或者存在安全隐患的，应当及时维修或者更换。
条件义务
-/
def check_e4f9fb83b21e_24 : Clause := .duty "户外广告出现外型污损、图文残缺、灯光显示不完整等影响市容或者存在安全隐患的" "" "及时维修或者更换"
theorem rule_e4f9fb83b21e_24 (f : Key → Fact) :
    evaluate check_e4f9fb83b21e_24 f = .opposed ↔ Opposed check_e4f9fb83b21e_24 f :=
  opposed_iff _ _
example : probes check_e4f9fb83b21e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第二十七条（节选）　架空管线出现破损、移位、坠落等安全隐患的，所有人或者管理人应当及时进行处置。
条件义务
-/
def check_e4f9fb83b21e_27 : Clause := .duty "架空管线出现破损、移位、坠落等安全隐患的" "所有人或者管理人" "及时进行处置"
theorem rule_e4f9fb83b21e_27 (f : Key → Fact) :
    evaluate check_e4f9fb83b21e_27 f = .opposed ↔ Opposed check_e4f9fb83b21e_27 f :=
  opposed_iff _ _
example : probes check_e4f9fb83b21e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第二十九条（节选）　照明设施的图案、文字、灯光显示不全或者污浊、腐蚀以及设施存在安全隐患的，应当及时清洗、修复、更换。
条件义务
-/
def check_e4f9fb83b21e_29 : Clause := .duty "照明设施的图案、文字、灯光显示不全或者污浊、腐蚀以及设施存在安全隐患的" "" "及时清洗、修复、更换"
theorem rule_e4f9fb83b21e_29 (f : Key → Fact) :
    evaluate check_e4f9fb83b21e_29 f = .opposed ↔ Opposed check_e4f9fb83b21e_29 f :=
  opposed_iff _ _
example : probes check_e4f9fb83b21e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第三十九条（节选）　携带依法需要进行疫病强制免疫的动物外出的，应当携带已免疫证明或者为动物佩戴相应标牌。
条件义务
-/
def check_e4f9fb83b21e_39 : Clause := .duty "携带依法需要进行疫病强制免疫的动物外出的" "" "携带已免疫证明或者为动物佩戴相应标牌"
theorem rule_e4f9fb83b21e_39 (f : Key → Fact) :
    evaluate check_e4f9fb83b21e_39 f = .opposed ↔ Opposed check_e4f9fb83b21e_39 f :=
  opposed_iff _ _
example : probes check_e4f9fb83b21e_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第四十一条（节选）　市、县级人民政府应当统筹安排建筑垃圾转运设施、综合利用场所、消纳场的布局和用地，并将其纳入国土空间规划。
并列义务
-/
def check_e4f9fb83b21e_41 : Clause := .both "市、县级人民政府" "统筹安排建筑垃圾转运设施、综合利用场所、消纳场的布局和用地" "将其纳入国土空间规划"
theorem rule_e4f9fb83b21e_41 (f : Key → Fact) :
    evaluate check_e4f9fb83b21e_41 f = .opposed ↔ Opposed check_e4f9fb83b21e_41 f :=
  opposed_iff _ _
example : probes check_e4f9fb83b21e_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第二十条（节选）　市、县级人民政府应当加强对客家围龙屋保护规划实施情况的监督检查，并对客家围龙屋保护状况进行评估。
并列义务
-/
def check_45641bf89798_20 : Clause := .both "市、县级人民政府" "加强对客家围龙屋保护规划实施情况的监督检查" "对客家围龙屋保护状况进行评估"
theorem rule_45641bf89798_20 (f : Key → Fact) :
    evaluate check_45641bf89798_20 f = .opposed ↔ Opposed check_45641bf89798_20 f :=
  opposed_iff _ _
example : probes check_45641bf89798_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第二十八条（节选）　列入保护名录的客家围龙屋因保护利用等需要改变用途的，应当依照有关法律法规的规定办理相关手续。
条件义务
-/
def check_45641bf89798_28 : Clause := .duty "列入保护名录的客家围龙屋因保护利用等需要改变用途的" "" "依照有关法律法规的规定办理相关手续"
theorem rule_45641bf89798_28 (f : Key → Fact) :
    evaluate check_45641bf89798_28 f = .opposed ↔ Opposed check_45641bf89798_28 f :=
  opposed_iff _ _
example : probes check_45641bf89798_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第七条（节选）　森林、林木、林地的经营者应当在其经营区域内设置用火管理警示牌和宣传标志，并对火源进行管理。
并列义务
-/
def check_5a80f99b64eb_7 : Clause := .both "森林、林木、林地的经营者" "在其经营区域内设置用火管理警示牌和宣传标志" "对火源进行管理"
theorem rule_5a80f99b64eb_7 (f : Key → Fact) :
    evaluate check_5a80f99b64eb_7 f = .opposed ↔ Opposed check_5a80f99b64eb_7 f :=
  opposed_iff _ _
example : probes check_5a80f99b64eb_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第十条（节选）　森林、林木、林地经营者应当按照当地人民政府要求配备护林员，并按照规定进行统一管理。
并列义务
-/
def check_5a80f99b64eb_10 : Clause := .both "森林、林木、林地经营者" "按照当地人民政府要求配备护林员" "按照规定进行统一管理"
theorem rule_5a80f99b64eb_10 (f : Key → Fact) :
    evaluate check_5a80f99b64eb_10 f = .opposed ↔ Opposed check_5a80f99b64eb_10 f :=
  opposed_iff _ _
example : probes check_5a80f99b64eb_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第九条（节选）　规定禁采期、划定或者解除临时禁采区的，应当由市、县级人民政府水行政部门及时公告。
条件义务
-/
def check_bb723ed03acb_9 : Clause := .duty "规定禁采期、划定或者解除临时禁采区的" "" "由市、县级人民政府水行政部门及时公告"
theorem rule_bb723ed03acb_9 (f : Key → Fact) :
    evaluate check_bb723ed03acb_9 f = .opposed ↔ Opposed check_bb723ed03acb_9 f :=
  opposed_iff _ _
example : probes check_bb723ed03acb_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第二十条（节选）　监理单位应当按照监理合同约定对河道采砂活动实施监督管理，并向委托监理的水行政部门报告监理情况。
并列义务
-/
def check_bb723ed03acb_20 : Clause := .both "监理单位" "按照监理合同约定对河道采砂活动实施监督管理" "向委托监理的水行政部门报告监理情况"
theorem rule_bb723ed03acb_20 (f : Key → Fact) :
    evaluate check_bb723ed03acb_20 f = .opposed ↔ Opposed check_bb723ed03acb_20 f :=
  opposed_iff _ _
example : probes check_bb723ed03acb_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第二十九条（节选）　列入保护名录的红色资源存在坍塌、损毁、灭失等重大安全隐患的，市、县级人民政府应当及时开展抢救性保护和修缮、修复。
条件义务
-/
def check_dc5c40e35aa3_29 : Clause := .duty "列入保护名录的红色资源存在坍塌、损毁、灭失等重大安全隐患的" "市、县级人民政府" "及时开展抢救性保护和修缮、修复"
theorem rule_dc5c40e35aa3_29 (f : Key → Fact) :
    evaluate check_dc5c40e35aa3_29 f = .opposed ↔ Opposed check_dc5c40e35aa3_29 f :=
  opposed_iff _ _
example : probes check_dc5c40e35aa3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
