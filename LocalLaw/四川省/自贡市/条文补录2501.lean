import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第四十五条（节选）　市、县级人民政府应当合理利用自贡特色文化资源，
办理程度核对
-/
def check_336cf44b95eb_45 : Rule := ⟨"市、县级人民政府", .quality, "合理", "利用自贡特色文化资源"⟩
theorem rule_336cf44b95eb_45 (e : Evidence) :
    review check_336cf44b95eb_45 e = .met ↔ fulfilled check_336cf44b95eb_45 e :=
  met_iff check_336cf44b95eb_45 e
example : tests check_336cf44b95eb_45 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第十八条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_ae10cae5e257_18 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_ae10cae5e257_18 (e : Evidence) :
    review check_ae10cae5e257_18 e = .met ↔ fulfilled check_ae10cae5e257_18 e :=
  met_iff check_ae10cae5e257_18 e
example : tests check_ae10cae5e257_18 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第五条（节选）　建设、勘察、设计、施工、工程监理等单位应当依法履行施工现场管理职责，
行动合法性核对
-/
def check_873902405857_5 : Rule := ⟨"建设、勘察、设计、施工、工程监理等单位", .lawful, "依法", "履行施工现场管理职责"⟩
theorem rule_873902405857_5 (e : Evidence) :
    review check_873902405857_5 e = .met ↔ fulfilled check_873902405857_5 e :=
  met_iff check_873902405857_5 e
example : tests check_873902405857_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第十七条（节选）　工程项目因故中止施工的，建设单位应当按照规定报告施工许可发证机关，
行动与明示依据核对
-/
def check_873902405857_17 : Rule := ⟨"工程项目因故中止施工的，建设单位", .reference, "按照规定", "报告施工许可发证机关"⟩
theorem rule_873902405857_17 (e : Evidence) :
    review check_873902405857_17 e = .met ↔ fulfilled check_873902405857_17 e :=
  met_iff check_873902405857_17 e
example : tests check_873902405857_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第十一条（节选）　保护责任人应当妥善保护有关实物、资料和场所，
办理程度核对
-/
def check_0c4a4018ba94_11 : Rule := ⟨"保护责任人", .quality, "妥善", "保护有关实物、资料和场所"⟩
theorem rule_0c4a4018ba94_11 (e : Evidence) :
    review check_0c4a4018ba94_11 e = .met ↔ fulfilled check_0c4a4018ba94_11 e :=
  met_iff check_0c4a4018ba94_11 e
example : tests check_0c4a4018ba94_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位以及其他组织应当积极参与文明行为促进工作，
办理程度核对
-/
def check_268e43b731d9_7 : Rule := ⟨"国家机关、社会团体、企业事业单位以及其他组织", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_268e43b731d9_7 (e : Evidence) :
    review check_268e43b731d9_7 e = .met ↔ fulfilled check_268e43b731d9_7 e :=
  met_iff check_268e43b731d9_7 e
example : tests check_268e43b731d9_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第四条（节选）　市、县级人民政府应当积极推广先进技术、强化政策宣传、指导科学选址、优化产业布局，
办理程度核对
-/
def check_a80637c54d00_4 : Rule := ⟨"市、县级人民政府", .quality, "积极", "推广先进技术、强化政策宣传、指导科学选址、优化产业布局"⟩
theorem rule_a80637c54d00_4 (e : Evidence) :
    review check_a80637c54d00_4 e = .met ↔ fulfilled check_a80637c54d00_4 e :=
  met_iff check_a80637c54d00_4 e
example : tests check_a80637c54d00_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第八条（节选）　编制国民经济与社会发展规划、土地利用总体规划和城乡总体规划等综合规划，应当优先考虑集中式饮用水水源地的保护。
行动优先性核对
-/
def check_82603b88909e_8 : Rule := ⟨"编制国民经济与社会发展规划、土地利用总体规划和城乡总体规划等综合规划，", .priority, "优先", "考虑集中式饮用水水源地的保护"⟩
theorem rule_82603b88909e_8 (e : Evidence) :
    review check_82603b88909e_8 e = .met ↔ fulfilled check_82603b88909e_8 e :=
  met_iff check_82603b88909e_8 e
example : tests check_82603b88909e_8 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第二十五条（节选）　集中式饮用水水源地发生突发性污染事故，市、区县人民政府生态环境主管部门应当依照《中华人民共和国突发事件应对法》和有关技术规范进行应急监测。
行动与明示依据核对
-/
def check_82603b88909e_25 : Rule := ⟨"集中式饮用水水源地发生突发性污染事故，市、区县人民政府生态环境主管部门", .reference, "依照《中华人民共和国突发事件应对法》和有关技术规范", "进行应急监测"⟩
theorem rule_82603b88909e_25 (e : Evidence) :
    review check_82603b88909e_25 e = .met ↔ fulfilled check_82603b88909e_25 e :=
  met_iff check_82603b88909e_25 e
example : tests check_82603b88909e_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第二十九条（节选）　对跨本市行政区域的污染，市、区县人民政府及其生态环境主管部门应当主动协调污染源所在地市、区县人民政府及其生态环境主管部门，
办理程度核对
-/
def check_82603b88909e_29 : Rule := ⟨"对跨本市行政区域的污染，市、区县人民政府及其生态环境主管部门", .quality, "主动", "协调污染源所在地市、区县人民政府及其生态环境主管部门"⟩
theorem rule_82603b88909e_29 (e : Evidence) :
    review check_82603b88909e_29 e = .met ↔ fulfilled check_82603b88909e_29 e :=
  met_iff check_82603b88909e_29 e
example : tests check_82603b88909e_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
