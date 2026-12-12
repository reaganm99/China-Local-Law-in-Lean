import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第六十三条（节选）　有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现地方性法规存在与宪法、法律、行政法规、省地方性法规相抵触，以及与本市其他地方性法规不协调或者与改革发展不适应等情形的，应当及时提出修改或者废止的建议。
及时办理
-/
def check_94b268257578_63 : Rule := ⟨.time, "有关专门委员会、常务委员会工作机构、市人民政府法制机构和有关部门、单位发现地方性法规存在与宪法、法律、行政法规、省地方性法规相抵触，以及与本市其他地方性法规不协调或者与改革发展不适应等情形的，", "及时", "提出修改或者废止的建议"⟩
theorem rule_94b268257578_63 (e : Evidence) :
    review check_94b268257578_63 e = .complete ↔ fulfilled check_94b268257578_63 e :=
  complete_iff check_94b268257578_63 e
example : tests check_94b268257578_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第十八条（节选）　市、县（市、区）人民政府应当依照法律规定制定农村公路自然灾害、事故灾害等突发事件应急预案，
依指定依据办理
-/
def check_755d4a1cd18f_18 : Rule := ⟨.basis, "市、县（市、区）人民政府", "依照法律规定", "制定农村公路自然灾害、事故灾害等突发事件应急预案"⟩
theorem rule_755d4a1cd18f_18 (e : Evidence) :
    review check_755d4a1cd18f_18 e = .complete ↔ fulfilled check_755d4a1cd18f_18 e :=
  complete_iff check_755d4a1cd18f_18 e
example : tests check_755d4a1cd18f_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第二十五条（节选）　县（市、区）交通运输、公安等部门巡查发现或者接到报告，因发生交通事故等造成农村公路损坏的，应当及时相互通报情况，
及时办理
-/
def check_755d4a1cd18f_25 : Rule := ⟨.time, "县（市、区）交通运输、公安等部门巡查发现或者接到报告，因发生交通事故等造成农村公路损坏的，", "及时", "相互通报情况"⟩
theorem rule_755d4a1cd18f_25 (e : Evidence) :
    review check_755d4a1cd18f_25 e = .complete ↔ fulfilled check_755d4a1cd18f_25 e :=
  complete_iff check_755d4a1cd18f_25 e
example : tests check_755d4a1cd18f_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第五条（节选）　城乡规划经依法批准后，组织编制机关应当及时向社会公布，
及时办理
-/
def check_1e8de67a4b4a_5 : Rule := ⟨.time, "城乡规划经依法批准后，组织编制机关", "及时", "向社会公布"⟩
theorem rule_1e8de67a4b4a_5 (e : Evidence) :
    review check_1e8de67a4b4a_5 e = .complete ↔ fulfilled check_1e8de67a4b4a_5 e :=
  complete_iff check_1e8de67a4b4a_5 e
example : tests check_1e8de67a4b4a_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第三十八条（节选）　城乡规划主管部门受理规划条件核实申请后，应当及时组织现场踏勘，
及时办理
-/
def check_1e8de67a4b4a_38 : Rule := ⟨.time, "城乡规划主管部门受理规划条件核实申请后，", "及时", "组织现场踏勘"⟩
theorem rule_1e8de67a4b4a_38 (e : Evidence) :
    review check_1e8de67a4b4a_38 e = .complete ↔ fulfilled check_1e8de67a4b4a_38 e :=
  complete_iff check_1e8de67a4b4a_38 e
example : tests check_1e8de67a4b4a_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第四十三条（节选）　涉及相关国有土地使用权划拨或者出让事项的，还应当依照土地管理法律、法规的规定办理有关手续。
依指定依据办理
-/
def check_1e8de67a4b4a_43 : Rule := ⟨.basis, "涉及相关国有土地使用权划拨或者出让事项的，还", "依照土地管理法律、法规的规定", "办理有关手续"⟩
theorem rule_1e8de67a4b4a_43 (e : Evidence) :
    review check_1e8de67a4b4a_43 e = .complete ↔ fulfilled check_1e8de67a4b4a_43 e :=
  complete_iff check_1e8de67a4b4a_43 e
example : tests check_1e8de67a4b4a_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第十八条（节选）　施工作业中损坏地下管线的，施工单位应当立即通知权属单位或者管理单位，
立即办理
-/
def check_43dd72750018_18 : Rule := ⟨.time, "施工作业中损坏地下管线的，施工单位", "立即", "通知权属单位或者管理单位"⟩
theorem rule_43dd72750018_18 (e : Evidence) :
    review check_43dd72750018_18 e = .complete ↔ fulfilled check_43dd72750018_18 e :=
  complete_iff check_43dd72750018_18 e
example : tests check_43dd72750018_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第二十三条（节选）　水污染物排放单位应当按照国家和省有关规定设置、监测、管理排污口，
依指定依据办理
-/
def check_8876d6ab3c17_23 : Rule := ⟨.basis, "水污染物排放单位", "按照国家和省有关规定", "设置、监测、管理排污口"⟩
theorem rule_8876d6ab3c17_23 (e : Evidence) :
    review check_8876d6ab3c17_23 e = .complete ↔ fulfilled check_8876d6ab3c17_23 e :=
  complete_iff check_8876d6ab3c17_23 e
example : tests check_8876d6ab3c17_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第四十二条（节选）　本市与武汉市、随州市建立健全府澴河流域生态环境事件联合预防预警机制，发现跨区域水质污染、跨界断面水质不达标、生态流量不足等隐患和问题的，应当及时相互通报情况，
及时办理
-/
def check_8876d6ab3c17_42 : Rule := ⟨.time, "本市与武汉市、随州市建立健全府澴河流域生态环境事件联合预防预警机制，发现跨区域水质污染、跨界断面水质不达标、生态流量不足等隐患和问题的，", "及时", "相互通报情况"⟩
theorem rule_8876d6ab3c17_42 (e : Evidence) :
    review check_8876d6ab3c17_42 e = .complete ↔ fulfilled check_8876d6ab3c17_42 e :=
  complete_iff check_8876d6ab3c17_42 e
example : tests check_8876d6ab3c17_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第三十三条（节选）　对涉嫌违法的不文明行为，应当及时报告有关部门调查处理。
及时办理
-/
def check_f8042fac423a_33 : Rule := ⟨.time, "对涉嫌违法的不文明行为，", "及时", "报告有关部门调查处理"⟩
theorem rule_f8042fac423a_33 (e : Evidence) :
    review check_f8042fac423a_33 e = .complete ↔ fulfilled check_f8042fac423a_33 e :=
  complete_iff check_f8042fac423a_33 e
example : tests check_f8042fac423a_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第二十条（节选）　海绵城市设施移交后应当及时确定运行维护责任人。
及时办理
-/
def check_f565945dc484_20 : Rule := ⟨.time, "海绵城市设施移交后", "及时", "确定运行维护责任人"⟩
theorem rule_f565945dc484_20 (e : Evidence) :
    review check_f565945dc484_20 e = .complete ↔ fulfilled check_f565945dc484_20 e :=
  complete_iff check_f565945dc484_20 e
example : tests check_f565945dc484_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第十三条（节选）　经济和信息化部门应当会同文化和旅游、商务等部门推进孝感麻糖米酒文化与旅游、商业等融合发展，
会同办理
-/
def check_7a7881f19f3e_13 : Rule := ⟨.joint, "经济和信息化部门", "会同文化和旅游、商务等部门", "推进孝感麻糖米酒文化与旅游、商业等融合发展"⟩
theorem rule_7a7881f19f3e_13 (e : Evidence) :
    review check_7a7881f19f3e_13 e = .complete ↔ fulfilled check_7a7881f19f3e_13 e :=
  complete_iff check_7a7881f19f3e_13 e
example : tests check_7a7881f19f3e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第十五条（节选）　商标注册人应当向社会公开商标使用管理规则，
社会公开
-/
def check_7a7881f19f3e_15 : Rule := ⟨.publicNotice, "商标注册人", "向社会", "公开商标使用管理规则"⟩
theorem rule_7a7881f19f3e_15 (e : Evidence) :
    review check_7a7881f19f3e_15 e = .complete ↔ fulfilled check_7a7881f19f3e_15 e :=
  complete_iff check_7a7881f19f3e_15 e
example : tests check_7a7881f19f3e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
