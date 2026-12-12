import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第二十七条（节选）　经营公共停车场的市场主体应当依法办理市场主体登记等相关手续。
行动合法性核对
-/
def check_1bd7a1e7e2e0_27 : Rule := ⟨"经营公共停车场的市场主体", .lawful, "依法", "办理市场主体登记等相关手续"⟩
theorem rule_1bd7a1e7e2e0_27 (e : Evidence) :
    review check_1bd7a1e7e2e0_27 e = .met ↔ fulfilled check_1bd7a1e7e2e0_27 e :=
  met_iff check_1bd7a1e7e2e0_27 e
example : tests check_1bd7a1e7e2e0_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第四十三条（节选）　市、县（市、区）人民政府有关部门应当依法加强对报纸、期刊、图书、音像制品、电子出版物的监管，
行动合法性核对
-/
def check_0c6c2b6f14c4_43 : Rule := ⟨"市、县（市、区）人民政府有关部门", .lawful, "依法", "加强对报纸、期刊、图书、音像制品、电子出版物的监管"⟩
theorem rule_0c6c2b6f14c4_43 (e : Evidence) :
    review check_0c6c2b6f14c4_43 e = .met ↔ fulfilled check_0c6c2b6f14c4_43 e :=
  met_iff check_0c6c2b6f14c4_43 e
example : tests check_0c6c2b6f14c4_43 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第十七条（节选）　养马岛旅游发展应当科学确定接待容量和游览路线。
办理程度核对
-/
def check_9f80de44b6b3_17 : Rule := ⟨"养马岛旅游发展", .quality, "科学", "确定接待容量和游览路线"⟩
theorem rule_9f80de44b6b3_17 (e : Evidence) :
    review check_9f80de44b6b3_17 e = .met ↔ fulfilled check_9f80de44b6b3_17 e :=
  met_iff check_9f80de44b6b3_17 e
example : tests check_9f80de44b6b3_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第九条（节选）　编制地方性法规规划和年度地方性法规计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_77fa3048e858_9 : Rule := ⟨"编制地方性法规规划和年度地方性法规计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_77fa3048e858_9 (e : Evidence) :
    review check_77fa3048e858_9 e = .met ↔ fulfilled check_77fa3048e858_9 e :=
  met_iff check_77fa3048e858_9 e
example : tests check_77fa3048e858_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第四十七条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与法规草案起草工作。
行动时效性核对
-/
def check_77fa3048e858_47 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_77fa3048e858_47 (e : Evidence) :
    review check_77fa3048e858_47 e = .met ↔ fulfilled check_77fa3048e858_47 e :=
  met_iff check_77fa3048e858_47 e
example : tests check_77fa3048e858_47 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第九条（节选）　已建住宅供水设施，具备条件的应当逐步实施一户一表、计量出户改造。
办理程度核对
-/
def check_331ac3496683_9 : Rule := ⟨"已建住宅供水设施，具备条件的", .quality, "逐步", "实施一户一表、计量出户改造"⟩
theorem rule_331ac3496683_9 (e : Evidence) :
    review check_331ac3496683_9 e = .met ↔ fulfilled check_331ac3496683_9 e :=
  met_iff check_331ac3496683_9 e
example : tests check_331ac3496683_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第二十三条（节选）　市、区（市）行业主管部门应当按照各自安全生产管理职责加强本行业、领域生产经营单位安全生产工作的指导督促和监督检查。
行动与明示依据核对
-/
def check_a3518b1c0700_23 : Rule := ⟨"市、区（市）行业主管部门", .reference, "按照各自安全生产管理职责", "加强本行业、领域生产经营单位安全生产工作的指导督促和监督检查"⟩
theorem rule_a3518b1c0700_23 (e : Evidence) :
    review check_a3518b1c0700_23 e = .met ↔ fulfilled check_a3518b1c0700_23 e :=
  met_iff check_a3518b1c0700_23 e
example : tests check_a3518b1c0700_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第二十一条（节选）　因山体保护需要，对相关权利人的合法权益造成损失的，政府应当依法给予合理补偿。
行动合法性核对
-/
def check_7fc810291c8b_21 : Rule := ⟨"因山体保护需要，对相关权利人的合法权益造成损失的，政府", .lawful, "依法", "给予合理补偿"⟩
theorem rule_7fc810291c8b_21 (e : Evidence) :
    review check_7fc810291c8b_21 e = .met ↔ fulfilled check_7fc810291c8b_21 e :=
  met_iff check_7fc810291c8b_21 e
example : tests check_7fc810291c8b_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第六条（节选）　其他有关部门应当按照职责分工做好数字经济发展相关工作。
行动与明示依据核对
-/
def check_2e22afbcfe0a_6 : Rule := ⟨"其他有关部门", .reference, "按照职责分工", "做好数字经济发展相关工作"⟩
theorem rule_2e22afbcfe0a_6 (e : Evidence) :
    review check_2e22afbcfe0a_6 e = .met ↔ fulfilled check_2e22afbcfe0a_6 e :=
  met_iff check_2e22afbcfe0a_6 e
example : tests check_2e22afbcfe0a_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第三十八条（节选）　提供智能化公共服务，应当充分考虑老年人、残疾人的需求，
办理程度核对
-/
def check_2e22afbcfe0a_38 : Rule := ⟨"提供智能化公共服务，", .quality, "充分", "考虑老年人、残疾人的需求"⟩
theorem rule_2e22afbcfe0a_38 (e : Evidence) :
    review check_2e22afbcfe0a_38 e = .met ↔ fulfilled check_2e22afbcfe0a_38 e :=
  met_iff check_2e22afbcfe0a_38 e
example : tests check_2e22afbcfe0a_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第四十五条（节选）　数据的处理者应当依法建立健全全流程数据安全管理制度，
行动合法性核对
-/
def check_2e22afbcfe0a_45 : Rule := ⟨"数据的处理者", .lawful, "依法", "建立健全全流程数据安全管理制度"⟩
theorem rule_2e22afbcfe0a_45 (e : Evidence) :
    review check_2e22afbcfe0a_45 e = .met ↔ fulfilled check_2e22afbcfe0a_45 e :=
  met_iff check_2e22afbcfe0a_45 e
example : tests check_2e22afbcfe0a_45 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第四十九条（节选）　市、区（市）人民政府及其有关部门应当按照统筹布局、集约高效、保障安全、绿色低碳的原则完善数字基础设施体系，
行动与明示依据核对
-/
def check_2e22afbcfe0a_49 : Rule := ⟨"市、区（市）人民政府及其有关部门", .reference, "按照统筹布局、集约高效、保障安全、绿色低碳的原则", "完善数字基础设施体系"⟩
theorem rule_2e22afbcfe0a_49 (e : Evidence) :
    review check_2e22afbcfe0a_49 e = .met ↔ fulfilled check_2e22afbcfe0a_49 e :=
  met_iff check_2e22afbcfe0a_49 e
example : tests check_2e22afbcfe0a_49 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第九条（节选）　企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作。
办理程度核对
-/
def check_b4325cb4e769_9 : Rule := ⟨"企业事业单位、社会团体、其他组织和个人", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_b4325cb4e769_9 (e : Evidence) :
    review check_b4325cb4e769_9 e = .met ↔ fulfilled check_b4325cb4e769_9 e :=
  met_iff check_b4325cb4e769_9 e
example : tests check_b4325cb4e769_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第二十条（节选）　载运危险货物的船舶进出港口应当按照规定办理船舶载运危险货物申报手续，
行动与明示依据核对
-/
def check_f8f28f0c95a6_20 : Rule := ⟨"载运危险货物的船舶进出港口", .reference, "按照规定", "办理船舶载运危险货物申报手续"⟩
theorem rule_f8f28f0c95a6_20 (e : Evidence) :
    review check_f8f28f0c95a6_20 e = .met ↔ fulfilled check_f8f28f0c95a6_20 e :=
  met_iff check_f8f28f0c95a6_20 e
example : tests check_f8f28f0c95a6_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第十一条（节选）　海岸带保护与利用规划应当严格遵守生态保护红线，
办理程度核对
-/
def check_3b89890049c7_11 : Rule := ⟨"海岸带保护与利用规划", .quality, "严格", "遵守生态保护红线"⟩
theorem rule_3b89890049c7_11 (e : Evidence) :
    review check_3b89890049c7_11 e = .met ↔ fulfilled check_3b89890049c7_11 e :=
  met_iff check_3b89890049c7_11 e
example : tests check_3b89890049c7_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第二十条（节选）　向海域排放陆源污染物，应当严格执行有关规定和标准。
办理程度核对
-/
def check_e4c982dcb40d_20 : Rule := ⟨"向海域排放陆源污染物，", .quality, "严格", "执行有关规定和标准"⟩
theorem rule_e4c982dcb40d_20 (e : Evidence) :
    review check_e4c982dcb40d_20 e = .met ↔ fulfilled check_e4c982dcb40d_20 e :=
  met_iff check_e4c982dcb40d_20 e
example : tests check_e4c982dcb40d_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第三十二条（节选）　港口、码头、装卸站和船舶修造拆解单位，应当按照规定配备足够的船舶污染物、废弃物的接收设施，
行动与明示依据核对
-/
def check_e4c982dcb40d_32 : Rule := ⟨"港口、码头、装卸站和船舶修造拆解单位，", .reference, "按照规定", "配备足够的船舶污染物、废弃物的接收设施"⟩
theorem rule_e4c982dcb40d_32 (e : Evidence) :
    review check_e4c982dcb40d_32 e = .met ↔ fulfilled check_e4c982dcb40d_32 e :=
  met_iff check_e4c982dcb40d_32 e
example : tests check_e4c982dcb40d_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第十条（节选）　从事海水养殖的单位、个人应当科学确定养殖密度和养殖规模，
办理程度核对
-/
def check_80597f13aeed_10 : Rule := ⟨"从事海水养殖的单位、个人", .quality, "科学", "确定养殖密度和养殖规模"⟩
theorem rule_80597f13aeed_10 (e : Evidence) :
    review check_80597f13aeed_10 e = .met ↔ fulfilled check_80597f13aeed_10 e :=
  met_iff check_80597f13aeed_10 e
example : tests check_80597f13aeed_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
