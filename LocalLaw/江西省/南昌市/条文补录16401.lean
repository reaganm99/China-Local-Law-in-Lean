import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第三十六条（节选）　不得以检查为名，违规抽样。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f9422a839238_36 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "以检查为名，违规抽样", .ban⟩
theorem rule_f9422a839238_36 (e : Evidence) :
    review check_f9422a839238_36 e = outcome check_f9422a839238_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9422a839238_36.context = .yes ∧ e.party check_f9422a839238_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9422a839238_36.action = .yes ∧ qualification check_f9422a839238_36 e = .yes :=
  review_iff check_f9422a839238_36 e
example : tests check_f9422a839238_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第四十二条（节选）　本条例规定的行政处罚，由市交通运输主管部门执行，其中第三十七条至第四十条可以委托市客运管理机构实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_abe2e8cb0423_42 : Rule :=
  ⟨"本条例规定的行政处罚，由市交通运输主管部门执行，其中第三十七条至第四十条", "本分句依上下文确定的适用主体", "", "委托市客运管理机构实施", .choice⟩
theorem rule_abe2e8cb0423_42 (e : Evidence) :
    review check_abe2e8cb0423_42 e = outcome check_abe2e8cb0423_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_abe2e8cb0423_42.context = .yes ∧ e.party check_abe2e8cb0423_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abe2e8cb0423_42.action = .yes ∧ qualification check_abe2e8cb0423_42 e = .yes :=
  review_iff check_abe2e8cb0423_42 e
example : tests check_abe2e8cb0423_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第三十九条（节选）　经营者或者出租汽车驾驶员遇有抢险救灾、主要客流集散地供车严重不足等特殊情况时，不服从客运管理人员统一调度的，由市交通运输主管部门给予警告，可以并处200元以上1000元以下罚款。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0f9b0e745a36_39 : Rule :=
  ⟨"经营者或者出租汽车驾驶员遇有抢险救灾、主要客流集散地供车严重不足等特殊情况时，不服从客运管理人员统一调度的，由市交通运输主管部门给予警告，", "本分句依上下文确定的适用主体", "", "并处200元以上1000元以下罚款", .choice⟩
theorem rule_0f9b0e745a36_39 (e : Evidence) :
    review check_0f9b0e745a36_39 e = outcome check_0f9b0e745a36_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9b0e745a36_39.context = .yes ∧ e.party check_0f9b0e745a36_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9b0e745a36_39.action = .yes ∧ qualification check_0f9b0e745a36_39 e = .yes :=
  review_iff check_0f9b0e745a36_39 e
example : tests check_0f9b0e745a36_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第四十二条（节选）　本条例规定由市交通运输主管部门实施的行政处罚，除本条例第四十条规定外，市交通运输主管部门可以委托客运管理机构实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0f9b0e745a36_42 : Rule :=
  ⟨"本条例规定由市交通运输主管部门实施的行政处罚，除本条例第四十条规定外", "市交通运输主管部门", "", "委托客运管理机构实施", .choice⟩
theorem rule_0f9b0e745a36_42 (e : Evidence) :
    review check_0f9b0e745a36_42 e = outcome check_0f9b0e745a36_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9b0e745a36_42.context = .yes ∧ e.party check_0f9b0e745a36_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9b0e745a36_42.action = .yes ∧ qualification check_0f9b0e745a36_42 e = .yes :=
  review_iff check_0f9b0e745a36_42 e
example : tests check_0f9b0e745a36_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第二十五条（节选）　公安机关及其工作人员不得开办或者参与开办娱乐场所，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5a1376be7a81_25 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关及其工作人员", "", "开办或者参与开办娱乐场所", .ban⟩
theorem rule_5a1376be7a81_25 (e : Evidence) :
    review check_5a1376be7a81_25 e = outcome check_5a1376be7a81_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1376be7a81_25.context = .yes ∧ e.party check_5a1376be7a81_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1376be7a81_25.action = .yes ∧ qualification check_5a1376be7a81_25 e = .yes :=
  review_iff check_5a1376be7a81_25 e
example : tests check_5a1376be7a81_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第二十一条（节选）　未取得安全生产许可证的，不得从事生产活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4731334622b0_21 : Rule :=
  ⟨"未取得安全生产许可证的，", "本分句依上下文确定的适用主体", "", "从事生产活动", .ban⟩
theorem rule_4731334622b0_21 (e : Evidence) :
    review check_4731334622b0_21 e = outcome check_4731334622b0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_4731334622b0_21.context = .yes ∧ e.party check_4731334622b0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4731334622b0_21.action = .yes ∧ qualification check_4731334622b0_21 e = .yes :=
  review_iff check_4731334622b0_21 e
example : tests check_4731334622b0_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第四十一条（节选）　逾期未改正的，责令停产停业整顿，可以并处2000元以上5万元以下罚款。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4731334622b0_41 : Rule :=
  ⟨"逾期未改正的，责令停产停业整顿，", "本分句依上下文确定的适用主体", "", "并处2000元以上5万元以下罚款", .choice⟩
theorem rule_4731334622b0_41 (e : Evidence) :
    review check_4731334622b0_41 e = outcome check_4731334622b0_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4731334622b0_41.context = .yes ∧ e.party check_4731334622b0_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4731334622b0_41.action = .yes ∧ qualification check_4731334622b0_41 e = .yes :=
  review_iff check_4731334622b0_41 e
example : tests check_4731334622b0_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第十五条（节选）　节能监察人员实施节能监察，应当保守被监察单位的技术秘密和商业秘密，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_91690f3dd64b_15 : Rule :=
  ⟨"节能监察人员实施节能监察，", "本分句依上下文确定的适用主体", "", "保守被监察单位的技术秘密和商业秘密", .duty⟩
theorem rule_91690f3dd64b_15 (e : Evidence) :
    review check_91690f3dd64b_15 e = outcome check_91690f3dd64b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_91690f3dd64b_15.context = .yes ∧ e.party check_91690f3dd64b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91690f3dd64b_15.action = .yes ∧ qualification check_91690f3dd64b_15 e = .yes :=
  review_iff check_91690f3dd64b_15 e
example : tests check_91690f3dd64b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第二十九条（节选）　工业节能主管部门依照节能法律、法规规定实施的行政处罚，可以委托其所属的节能监察机构实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_91690f3dd64b_29 : Rule :=
  ⟨"工业节能主管部门依照节能法律、法规规定实施的行政处罚，", "本分句依上下文确定的适用主体", "", "委托其所属的节能监察机构实施", .choice⟩
theorem rule_91690f3dd64b_29 (e : Evidence) :
    review check_91690f3dd64b_29 e = outcome check_91690f3dd64b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_91690f3dd64b_29.context = .yes ∧ e.party check_91690f3dd64b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91690f3dd64b_29.action = .yes ∧ qualification check_91690f3dd64b_29 e = .yes :=
  review_iff check_91690f3dd64b_29 e
example : tests check_91690f3dd64b_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第十六条（节选）　工会劳动法律监督员应当奉公守法、清正廉洁，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e02a24ca1f51_16 : Rule :=
  ⟨"工会劳动法律监督员", "本分句依上下文确定的适用主体", "", "奉公守法、清正廉洁", .duty⟩
theorem rule_e02a24ca1f51_16 (e : Evidence) :
    review check_e02a24ca1f51_16 e = outcome check_e02a24ca1f51_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e02a24ca1f51_16.context = .yes ∧ e.party check_e02a24ca1f51_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e02a24ca1f51_16.action = .yes ∧ qualification check_e02a24ca1f51_16 e = .yes :=
  review_iff check_e02a24ca1f51_16 e
example : tests check_e02a24ca1f51_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第三十九条（节选）　本规定依法由建设主管部门实施的行政处罚，建设主管部门可以委托其所属的建设稽查执法机构实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dd59a274bea0_39 : Rule :=
  ⟨"本规定依法由建设主管部门实施的行政处罚", "建设主管部门", "", "委托其所属的建设稽查执法机构实施", .choice⟩
theorem rule_dd59a274bea0_39 (e : Evidence) :
    review check_dd59a274bea0_39 e = outcome check_dd59a274bea0_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd59a274bea0_39.context = .yes ∧ e.party check_dd59a274bea0_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd59a274bea0_39.action = .yes ∧ qualification check_dd59a274bea0_39 e = .yes :=
  review_iff check_dd59a274bea0_39 e
example : tests check_dd59a274bea0_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第十一条（节选）　医院、卫生院应当加强对太平间的管理，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0929beb286f5_11 : Rule :=
  ⟨"医院、卫生院", "本分句依上下文确定的适用主体", "", "加强对太平间的管理", .duty⟩
theorem rule_0929beb286f5_11 (e : Evidence) :
    review check_0929beb286f5_11 e = outcome check_0929beb286f5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0929beb286f5_11.context = .yes ∧ e.party check_0929beb286f5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0929beb286f5_11.action = .yes ∧ qualification check_0929beb286f5_11 e = .yes :=
  review_iff check_0929beb286f5_11 e
example : tests check_0929beb286f5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第二十三条（节选）　禁止在公墓、农村公益性墓地以外建造坟墓。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0929beb286f5_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在公墓、农村公益性墓地以外建造坟墓", .ban⟩
theorem rule_0929beb286f5_23 (e : Evidence) :
    review check_0929beb286f5_23 e = outcome check_0929beb286f5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0929beb286f5_23.context = .yes ∧ e.party check_0929beb286f5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0929beb286f5_23.action = .yes ∧ qualification check_0929beb286f5_23 e = .yes :=
  review_iff check_0929beb286f5_23 e
example : tests check_0929beb286f5_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第二十九条（节选）　未实行物业管理的，乡（镇）人民政府、街道办事处应当组织各产权人明确消防安全管理责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_41fd782ea5b0_29 : Rule :=
  ⟨"未实行物业管理的", "乡（镇）人民政府、街道办事处", "", "组织各产权人明确消防安全管理责任", .duty⟩
theorem rule_41fd782ea5b0_29 (e : Evidence) :
    review check_41fd782ea5b0_29 e = outcome check_41fd782ea5b0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_41fd782ea5b0_29.context = .yes ∧ e.party check_41fd782ea5b0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41fd782ea5b0_29.action = .yes ∧ qualification check_41fd782ea5b0_29 e = .yes :=
  review_iff check_41fd782ea5b0_29 e
example : tests check_41fd782ea5b0_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第十条（节选）　禁止在景区设立大型告示牌、广告牌，张贴有碍观瞻的标语和设置从事迷信、赌博活动的设施。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_93f65d7999e0_10 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在景区设立大型告示牌、广告牌，张贴有碍观瞻的标语和设置从事迷信、赌博活动的设施", .ban⟩
theorem rule_93f65d7999e0_10 (e : Evidence) :
    review check_93f65d7999e0_10 e = outcome check_93f65d7999e0_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_93f65d7999e0_10.context = .yes ∧ e.party check_93f65d7999e0_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93f65d7999e0_10.action = .yes ∧ qualification check_93f65d7999e0_10 e = .yes :=
  review_iff check_93f65d7999e0_10 e
example : tests check_93f65d7999e0_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
