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

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第十七条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_5754e60f6ea6_17 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_5754e60f6ea6_17 (f : Key → Fact) :
    evaluate check_5754e60f6ea6_17 f = .opposed ↔ Opposed check_5754e60f6ea6_17 f :=
  opposed_iff _ _
example : probes check_5754e60f6ea6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第二十三条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_5754e60f6ea6_23 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_5754e60f6ea6_23 (f : Key → Fact) :
    evaluate check_5754e60f6ea6_23 f = .opposed ↔ Opposed check_5754e60f6ea6_23 f :=
  opposed_iff _ _
example : probes check_5754e60f6ea6_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常德市住宅小区物业服务监督若干规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
原文节选
第四条（节选）　业主委员会任期即将届满的，街道办事处、乡镇人民政府应当在任期届满前六个月内组织成立业主委员会换届选举筹备组。
条件义务
-/
def check_205aa8142ac2_4 : Clause := .duty "业主委员会任期即将届满的" "街道办事处、乡镇人民政府" "在任期届满前六个月内组织成立业主委员会换届选举筹备组"
theorem rule_205aa8142ac2_4 (f : Key → Fact) :
    evaluate check_205aa8142ac2_4 f = .opposed ↔ Opposed check_205aa8142ac2_4 f :=
  opposed_iff _ _
example : probes check_205aa8142ac2_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常德市住宅小区物业服务监督若干规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
原文节选
第八条（节选）　物业服务企业提供的服务达不到承诺的服务等级标准的，县（市、区）住房和城乡建设部门应当督促其及时整改。
条件义务
-/
def check_205aa8142ac2_8 : Clause := .duty "物业服务企业提供的服务达不到承诺的服务等级标准的" "县（市、区）住房和城乡建设部门" "督促其及时整改"
theorem rule_205aa8142ac2_8 (f : Key → Fact) :
    evaluate check_205aa8142ac2_8 f = .opposed ↔ Opposed check_205aa8142ac2_8 f :=
  opposed_iff _ _
example : probes check_205aa8142ac2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常德市住宅小区电动车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef3ca444afc
原文节选
第二条（节选）　未按要求设置的，不得组织竣工验收。
条件禁止
-/
def check_49e4f1c6e945_2 : Clause := .ban "未按要求设置的" "" "组织竣工验收"
theorem rule_49e4f1c6e945_2 (f : Key → Fact) :
    evaluate check_49e4f1c6e945_2 f = .opposed ↔ Opposed check_49e4f1c6e945_2 f :=
  opposed_iff _ _
example : probes check_49e4f1c6e945_2 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常德市住宅小区电动车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef3ca444afc
原文节选
第三条（节选）　电动车使用人不听从劝阻的，物业服务企业应当及时向当地乡镇人民政府、街道办事处或者消防救援机构报告。
条件义务
-/
def check_49e4f1c6e945_3 : Clause := .duty "电动车使用人不听从劝阻的" "物业服务企业" "及时向当地乡镇人民政府、街道办事处或者消防救援机构报告"
theorem rule_49e4f1c6e945_3 (f : Key → Fact) :
    evaluate check_49e4f1c6e945_3 f = .opposed ↔ Opposed check_49e4f1c6e945_3 f :=
  opposed_iff _ _
example : probes check_49e4f1c6e945_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文节选
第十条（节选）　携带外来犬只进入本市行政区域的，应当持有犬只免疫证明或者动物检疫合格证明。
条件义务
-/
def check_eb20ec0ccf3c_10 : Clause := .duty "携带外来犬只进入本市行政区域的" "" "持有犬只免疫证明或者动物检疫合格证明"
theorem rule_eb20ec0ccf3c_10 (f : Key → Fact) :
    evaluate check_eb20ec0ccf3c_10 f = .opposed ↔ Opposed check_eb20ec0ccf3c_10 f :=
  opposed_iff _ _
example : probes check_eb20ec0ccf3c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第十一条（节选）　农村村民在给水排水、电力电气、燃气等公用设施附近建设住房的，应当根据有关规定保持安全间距。
条件义务
-/
def check_b4cd5f3e43f3_11 : Clause := .duty "农村村民在给水排水、电力电气、燃气等公用设施附近建设住房的" "" "根据有关规定保持安全间距"
theorem rule_b4cd5f3e43f3_11 (f : Key → Fact) :
    evaluate check_b4cd5f3e43f3_11 f = .opposed ↔ Opposed check_b4cd5f3e43f3_11 f :=
  opposed_iff _ _
example : probes check_b4cd5f3e43f3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第十九条（节选）　农村村民住房建设涉及新增建设用地的，应当依法办理农用地转用审批。
条件义务
-/
def check_b4cd5f3e43f3_19 : Clause := .duty "农村村民住房建设涉及新增建设用地的" "" "依法办理农用地转用审批"
theorem rule_b4cd5f3e43f3_19 (f : Key → Fact) :
    evaluate check_b4cd5f3e43f3_19 f = .opposed ↔ Opposed check_b4cd5f3e43f3_19 f :=
  opposed_iff _ _
example : probes check_b4cd5f3e43f3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第二十八条（节选）　原宅基地不再作为宅基地使用的，应当及时组织复垦。
条件义务
-/
def check_b4cd5f3e43f3_28 : Clause := .duty "原宅基地不再作为宅基地使用的" "" "及时组织复垦"
theorem rule_b4cd5f3e43f3_28 (f : Key → Fact) :
    evaluate check_b4cd5f3e43f3_28 f = .opposed ↔ Opposed check_b4cd5f3e43f3_28 f :=
  opposed_iff _ _
example : probes check_b4cd5f3e43f3_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常德市平安建设网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814
原文节选
第二条（节选）　市、县（市、区）人民政府应当将平安建设网格化服务管理工作纳入国民经济和社会发展规划，并将工作经费纳入同级财政预算。
并列义务
-/
def check_7474dc42e152_2 : Clause := .both "市、县（市、区）人民政府" "将平安建设网格化服务管理工作纳入国民经济和社会发展规划" "将工作经费纳入同级财政预算"
theorem rule_7474dc42e152_2 (f : Key → Fact) :
    evaluate check_7474dc42e152_2 f = .opposed ↔ Opposed check_7474dc42e152_2 f :=
  opposed_iff _ _
example : probes check_7474dc42e152_2 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常德市平安建设网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814
原文节选
第三条（节选）　平安建设网格调整的，应当及时备案。
条件义务
-/
def check_7474dc42e152_3 : Clause := .duty "平安建设网格调整的" "" "及时备案"
theorem rule_7474dc42e152_3 (f : Key → Fact) :
    evaluate check_7474dc42e152_3 f = .opposed ↔ Opposed check_7474dc42e152_3 f :=
  opposed_iff _ _
example : probes check_7474dc42e152_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《常德市平安建设网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814
原文节选
第六条（节选）　承办单位应当在规定时间内办结，并反馈办理结果。
并列义务
-/
def check_7474dc42e152_6 : Clause := .both "承办单位" "在规定时间内办结" "反馈办理结果"
theorem rule_7474dc42e152_6 (f : Key → Fact) :
    evaluate check_7474dc42e152_6 f = .opposed ↔ Opposed check_7474dc42e152_6 f :=
  opposed_iff _ _
example : probes check_7474dc42e152_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第二十四条（节选）　市和县（市、区）人民政府应当建立生活垃圾管理考核制度，并将考评结果纳入绩效考核体系。
并列义务
-/
def check_b9067eec8956_24 : Clause := .both "市和县（市、区）人民政府" "建立生活垃圾管理考核制度" "将考评结果纳入绩效考核体系"
theorem rule_b9067eec8956_24 (f : Key → Fact) :
    evaluate check_b9067eec8956_24 f = .opposed ↔ Opposed check_b9067eec8956_24 f :=
  opposed_iff _ _
example : probes check_b9067eec8956_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
