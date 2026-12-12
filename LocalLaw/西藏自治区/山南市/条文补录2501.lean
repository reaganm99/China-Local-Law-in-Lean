import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第二十九条（节选）　市、县（区）人民政府及相关部门应当切实做好森林和草原火灾的预防和扑救工作。
办理程度核对
-/
def check_97f37fe3d4c7_29 : Rule := ⟨"市、县（区）人民政府及相关部门", .quality, "切实", "做好森林和草原火灾的预防和扑救工作"⟩
theorem rule_97f37fe3d4c7_29 (e : Evidence) :
    review check_97f37fe3d4c7_29 e = .met ↔ fulfilled check_97f37fe3d4c7_29 e :=
  met_iff check_97f37fe3d4c7_29 e
example : tests check_97f37fe3d4c7_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第三十六条（节选）　市、县（区、市）人民政府城市管理、住房和城乡建设等有关部门应当按照各自职责做好市政公用设施的建设、养护、维修、管理等工作，
行动与明示依据核对
-/
def check_45e070625b82_36 : Rule := ⟨"市、县（区、市）人民政府城市管理、住房和城乡建设等有关部门", .reference, "按照各自职责", "做好市政公用设施的建设、养护、维修、管理等工作"⟩
theorem rule_45e070625b82_36 (e : Evidence) :
    review check_45e070625b82_36 e = .met ↔ fulfilled check_45e070625b82_36 e :=
  met_iff check_45e070625b82_36 e
example : tests check_45e070625b82_36 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第五条（节选）　相关部门应当按照职责分工做好文明行为促进工作。
行动与明示依据核对
-/
def check_7e072be06668_5 : Rule := ⟨"相关部门", .reference, "按照职责分工", "做好文明行为促进工作"⟩
theorem rule_7e072be06668_5 (e : Evidence) :
    review check_7e072be06668_5 e = .met ↔ fulfilled check_7e072be06668_5 e :=
  met_iff check_7e072be06668_5 e
example : tests check_7e072be06668_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第七条（节选）　国家机关、企业事业单位、社会组织和公民应当积极支持和参与文明行为促进工作。
办理程度核对
-/
def check_7e072be06668_7 : Rule := ⟨"国家机关、企业事业单位、社会组织和公民", .quality, "积极", "支持和参与文明行为促进工作"⟩
theorem rule_7e072be06668_7 (e : Evidence) :
    review check_7e072be06668_7 e = .met ↔ fulfilled check_7e072be06668_7 e :=
  met_iff check_7e072be06668_7 e
example : tests check_7e072be06668_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第二十条（节选）　市、县（区）人民政府及相关主管部门应当积极引导公民牢固树立马克思主义国家观、民族观、历史观、文化观、宗教观和唯物论、无神论，
办理程度核对
-/
def check_7e072be06668_20 : Rule := ⟨"市、县（区）人民政府及相关主管部门", .quality, "积极", "引导公民牢固树立马克思主义国家观、民族观、历史观、文化观、宗教观和唯物论、无神论"⟩
theorem rule_7e072be06668_20 (e : Evidence) :
    review check_7e072be06668_20 e = .met ↔ fulfilled check_7e072be06668_20 e :=
  met_iff check_7e072be06668_20 e
example : tests check_7e072be06668_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第九条（节选）　市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构应当认真研究人大代表有关立法议案和建议，
办理程度核对
-/
def check_c9885e79679d_9 : Rule := ⟨"市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构", .quality, "认真", "研究人大代表有关立法议案和建议"⟩
theorem rule_c9885e79679d_9 (e : Evidence) :
    review check_c9885e79679d_9 e = .met ↔ fulfilled check_c9885e79679d_9 e :=
  met_iff check_c9885e79679d_9 e
example : tests check_c9885e79679d_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第九条（节选）　在羊卓雍错保护范围内，应当严格控制建设项目，
办理程度核对
-/
def check_0a781e34c219_9 : Rule := ⟨"在羊卓雍错保护范围内，", .quality, "严格", "控制建设项目"⟩
theorem rule_0a781e34c219_9 (e : Evidence) :
    review check_0a781e34c219_9 e = .met ↔ fulfilled check_0a781e34c219_9 e :=
  met_iff check_0a781e34c219_9 e
example : tests check_0a781e34c219_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第六条（节选）　各级河（湖）长、林长应当依法履行职责,做好雅鲁藏布江生态保护相关工作。
行动合法性核对
-/
def check_c45053ce1cc2_6 : Rule := ⟨"各级河（湖）长、林长", .lawful, "依法", "履行职责,做好雅鲁藏布江生态保护相关工作"⟩
theorem rule_c45053ce1cc2_6 (e : Evidence) :
    review check_c45053ce1cc2_6 e = .met ↔ fulfilled check_c45053ce1cc2_6 e :=
  met_iff check_c45053ce1cc2_6 e
example : tests check_c45053ce1cc2_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第十七条（节选）　市、雅鲁藏布江流域县（区）人民政府水行政部门应当严格规范取水许可审批管理，
办理程度核对
-/
def check_c45053ce1cc2_17 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府水行政部门", .quality, "严格", "规范取水许可审批管理"⟩
theorem rule_c45053ce1cc2_17 (e : Evidence) :
    review check_c45053ce1cc2_17 e = .met ↔ fulfilled check_c45053ce1cc2_17 e :=
  met_iff check_c45053ce1cc2_17 e
example : tests check_c45053ce1cc2_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第十九条（节选）　市水行政部门和雅鲁藏布江流域县（区）人民政府应当严格实施河道采砂许可制度，
办理程度核对
-/
def check_c45053ce1cc2_19 : Rule := ⟨"市水行政部门和雅鲁藏布江流域县（区）人民政府", .quality, "严格", "实施河道采砂许可制度"⟩
theorem rule_c45053ce1cc2_19 (e : Evidence) :
    review check_c45053ce1cc2_19 e = .met ↔ fulfilled check_c45053ce1cc2_19 e :=
  met_iff check_c45053ce1cc2_19 e
example : tests check_c45053ce1cc2_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第三十三条（节选）　市、雅鲁藏布江流域县（区）人民政府应当严格落实铅、汞、镉、铬、砷、铊、锑等重金属污染和硫污染防治措施，
办理程度核对
-/
def check_c45053ce1cc2_33 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .quality, "严格", "落实铅、汞、镉、铬、砷、铊、锑等重金属污染和硫污染防治措施"⟩
theorem rule_c45053ce1cc2_33 (e : Evidence) :
    review check_c45053ce1cc2_33 e = .met ↔ fulfilled check_c45053ce1cc2_33 e :=
  met_iff check_c45053ce1cc2_33 e
example : tests check_c45053ce1cc2_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第二十条（节选）　生态环境、水行政、卫生健康、住房城乡建设等部门和供水单位，应当按照各自职责对饮用水水质、水量等进行监测，
行动与明示依据核对
-/
def check_aa2f5b14d9e3_20 : Rule := ⟨"生态环境、水行政、卫生健康、住房城乡建设等部门和供水单位，", .reference, "按照各自职责", "对饮用水水质、水量等进行监测"⟩
theorem rule_aa2f5b14d9e3_20 (e : Evidence) :
    review check_aa2f5b14d9e3_20 e = .met ↔ fulfilled check_aa2f5b14d9e3_20 e :=
  met_iff check_aa2f5b14d9e3_20 e
example : tests check_aa2f5b14d9e3_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
