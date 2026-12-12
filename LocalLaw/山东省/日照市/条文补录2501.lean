import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第十九条（节选）　市、县（区）人民政府应当合理利用山岳自然景观及历史人文资源，
办理程度核对
-/
def check_6d8022041311_19 : Rule := ⟨"市、县（区）人民政府", .quality, "合理", "利用山岳自然景观及历史人文资源"⟩
theorem rule_6d8022041311_19 (e : Evidence) :
    review check_6d8022041311_19 e = .met ↔ fulfilled check_6d8022041311_19 e :=
  met_iff check_6d8022041311_19 e
example : tests check_6d8022041311_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第十四条（节选）　国家机关、企事业单位和其他组织应当积极参与全民健身工作，
办理程度核对
-/
def check_786d8fad970a_14 : Rule := ⟨"国家机关、企事业单位和其他组织", .quality, "积极", "参与全民健身工作"⟩
theorem rule_786d8fad970a_14 (e : Evidence) :
    review check_786d8fad970a_14 e = .met ↔ fulfilled check_786d8fad970a_14 e :=
  met_iff check_786d8fad970a_14 e
example : tests check_786d8fad970a_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第四十九条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_7c2358d84109_49 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_7c2358d84109_49 (e : Evidence) :
    review check_7c2358d84109_49 e = .met ↔ fulfilled check_7c2358d84109_49 e :=
  met_iff check_7c2358d84109_49 e
example : tests check_7c2358d84109_49 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第五十条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_7c2358d84109_50 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_7c2358d84109_50 (e : Evidence) :
    review check_7c2358d84109_50 e = .met ↔ fulfilled check_7c2358d84109_50 e :=
  met_iff check_7c2358d84109_50 e
example : tests check_7c2358d84109_50 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第三十三条（节选）　在道路、广场、公园和其他公共场所进行清扫作业，应当严格执行清扫保洁作业有关标准；
办理程度核对
-/
def check_0246cfbb068a_33 : Rule := ⟨"在道路、广场、公园和其他公共场所进行清扫作业，", .quality, "严格", "执行清扫保洁作业有关标准"⟩
theorem rule_0246cfbb068a_33 (e : Evidence) :
    review check_0246cfbb068a_33 e = .met ↔ fulfilled check_0246cfbb068a_33 e :=
  met_iff check_0246cfbb068a_33 e
example : tests check_0246cfbb068a_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第七条（节选）　国家机关、企事业单位、社会组织应当积极参与文明行为促进工作。
办理程度核对
-/
def check_bae0ef3174bd_7 : Rule := ⟨"国家机关、企事业单位、社会组织", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_bae0ef3174bd_7 (e : Evidence) :
    review check_bae0ef3174bd_7 e = .met ↔ fulfilled check_bae0ef3174bd_7 e :=
  met_iff check_bae0ef3174bd_7 e
example : tests check_bae0ef3174bd_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第二十二条（节选）　在实施旧城改造、乡村建设和其他大规模城乡建设项目前，应当依法进行考古调查、勘探，
行动合法性核对
-/
def check_02008b6a3c1d_22 : Rule := ⟨"在实施旧城改造、乡村建设和其他大规模城乡建设项目前，", .lawful, "依法", "进行考古调查、勘探"⟩
theorem rule_02008b6a3c1d_22 (e : Evidence) :
    review check_02008b6a3c1d_22 e = .met ↔ fulfilled check_02008b6a3c1d_22 e :=
  met_iff check_02008b6a3c1d_22 e
example : tests check_02008b6a3c1d_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第三十条（节选）　博物馆、图书馆、纪念馆、档案馆、学校和其他文物收藏单位应当妥善保管收藏的文物，
办理程度核对
-/
def check_02008b6a3c1d_30 : Rule := ⟨"博物馆、图书馆、纪念馆、档案馆、学校和其他文物收藏单位", .quality, "妥善", "保管收藏的文物"⟩
theorem rule_02008b6a3c1d_30 (e : Evidence) :
    review check_02008b6a3c1d_30 e = .met ↔ fulfilled check_02008b6a3c1d_30 e :=
  met_iff check_02008b6a3c1d_30 e
example : tests check_02008b6a3c1d_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第二十六条（节选）　海事管理机构应当依法对船上的工作和生活条件进行监督检查；
行动合法性核对
-/
def check_7d936bc43c44_26 : Rule := ⟨"海事管理机构", .lawful, "依法", "对船上的工作和生活条件进行监督检查"⟩
theorem rule_7d936bc43c44_26 (e : Evidence) :
    review check_7d936bc43c44_26 e = .met ↔ fulfilled check_7d936bc43c44_26 e :=
  met_iff check_7d936bc43c44_26 e
example : tests check_7d936bc43c44_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第三十条（节选）　海岸带范围内从事养殖生产应当依法办理养殖证。
行动合法性核对
-/
def check_12cac828da32_30 : Rule := ⟨"海岸带范围内从事养殖生产", .lawful, "依法", "办理养殖证"⟩
theorem rule_12cac828da32_30 (e : Evidence) :
    review check_12cac828da32_30 e = .met ↔ fulfilled check_12cac828da32_30 e :=
  met_iff check_12cac828da32_30 e
example : tests check_12cac828da32_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第四十一条（节选）　开发利用海岸带资源可能对海岸带生态环境产生影响的项目，需要进行生态修复的，应当根据生态环境影响评价要求进行修复。
行动与明示依据核对
-/
def check_12cac828da32_41 : Rule := ⟨"开发利用海岸带资源可能对海岸带生态环境产生影响的项目，需要进行生态修复的，", .reference, "根据生态环境影响评价要求", "进行修复"⟩
theorem rule_12cac828da32_41 (e : Evidence) :
    review check_12cac828da32_41 e = .met ↔ fulfilled check_12cac828da32_41 e :=
  met_iff check_12cac828da32_41 e
example : tests check_12cac828da32_41 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第四十四条（节选）　旅游开发应当充分满足公众高品质近海亲海需求，
办理程度核对
-/
def check_12cac828da32_44 : Rule := ⟨"旅游开发", .quality, "充分", "满足公众高品质近海亲海需求"⟩
theorem rule_12cac828da32_44 (e : Evidence) :
    review check_12cac828da32_44 e = .met ↔ fulfilled check_12cac828da32_44 e :=
  met_iff check_12cac828da32_44 e
example : tests check_12cac828da32_44 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第十一条（节选）　东港区人民政府、山海天管委会应当严格保护沿海防护林，
办理程度核对
-/
def check_1fb9812f3fb9_11 : Rule := ⟨"东港区人民政府、山海天管委会", .quality, "严格", "保护沿海防护林"⟩
theorem rule_1fb9812f3fb9_11 (e : Evidence) :
    review check_1fb9812f3fb9_11 e = .met ↔ fulfilled check_1fb9812f3fb9_11 e :=
  met_iff check_1fb9812f3fb9_11 e
example : tests check_1fb9812f3fb9_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第十七条（节选）　阳光海岸范围内新建、改建、扩建海岸、海洋工程项目，应当按照规定进行海域使用论证、生态环境影响评价，
行动与明示依据核对
-/
def check_1fb9812f3fb9_17 : Rule := ⟨"阳光海岸范围内新建、改建、扩建海岸、海洋工程项目，", .reference, "按照规定", "进行海域使用论证、生态环境影响评价"⟩
theorem rule_1fb9812f3fb9_17 (e : Evidence) :
    review check_1fb9812f3fb9_17 e = .met ↔ fulfilled check_1fb9812f3fb9_17 e :=
  met_iff check_1fb9812f3fb9_17 e
example : tests check_1fb9812f3fb9_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
