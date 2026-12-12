import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第二十条（节选）　自然资源主管部门应当优先保障用地指标，
行动优先性核对
-/
def check_7629b2acbbe3_20 : Rule := ⟨"自然资源主管部门", .priority, "优先", "保障用地指标"⟩
theorem rule_7629b2acbbe3_20 (e : Evidence) :
    review check_7629b2acbbe3_20 e = .met ↔ fulfilled check_7629b2acbbe3_20 e :=
  met_iff check_7629b2acbbe3_20 e
example : tests check_7629b2acbbe3_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第八条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_b974e8d83f89_8 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_b974e8d83f89_8 (e : Evidence) :
    review check_b974e8d83f89_8 e = .met ↔ fulfilled check_b974e8d83f89_8 e :=
  met_iff check_b974e8d83f89_8 e
example : tests check_b974e8d83f89_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第十三条（节选）　县级农业农村、自然资源、住房和城乡建设等主管部门和乡镇人民政府应当根据各自职责加强对农村用地建房的管理和控制，
行动与明示依据核对
-/
def check_3599a8bb4526_13 : Rule := ⟨"县级农业农村、自然资源、住房和城乡建设等主管部门和乡镇人民政府", .reference, "根据各自职责", "加强对农村用地建房的管理和控制"⟩
theorem rule_3599a8bb4526_13 (e : Evidence) :
    review check_3599a8bb4526_13 e = .met ↔ fulfilled check_3599a8bb4526_13 e :=
  met_iff check_3599a8bb4526_13 e
example : tests check_3599a8bb4526_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第十条（节选）　对奇和洞遗址进行考古调查、勘探和发掘，应当依法履行报批手续，
行动合法性核对
-/
def check_dc40a8f26159_10 : Rule := ⟨"对奇和洞遗址进行考古调查、勘探和发掘，", .lawful, "依法", "履行报批手续"⟩
theorem rule_dc40a8f26159_10 (e : Evidence) :
    review check_dc40a8f26159_10 e = .met ↔ fulfilled check_dc40a8f26159_10 e :=
  met_iff check_dc40a8f26159_10 e
example : tests check_dc40a8f26159_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第二十八条（节选）　生态环境、城市管理等主管部门应当积极使用远程视频监控系统，
办理程度核对
-/
def check_87d2ab12bcb9_28 : Rule := ⟨"生态环境、城市管理等主管部门", .quality, "积极", "使用远程视频监控系统"⟩
theorem rule_87d2ab12bcb9_28 (e : Evidence) :
    review check_87d2ab12bcb9_28 e = .met ↔ fulfilled check_87d2ab12bcb9_28 e :=
  met_iff check_87d2ab12bcb9_28 e
example : tests check_87d2ab12bcb9_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体、社会组织应当积极参与文明行为促进工作。
办理程度核对
-/
def check_6e514d429798_7 : Rule := ⟨"国家机关、企业事业单位、社会团体、社会组织", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_6e514d429798_7 (e : Evidence) :
    review check_6e514d429798_7 e = .met ↔ fulfilled check_6e514d429798_7 e :=
  met_iff check_6e514d429798_7 e
example : tests check_6e514d429798_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第九条（节选）　广播、电视、报刊和网络媒体应当积极宣传文明行为和文明行为促进工作，
办理程度核对
-/
def check_6e514d429798_9 : Rule := ⟨"广播、电视、报刊和网络媒体", .quality, "积极", "宣传文明行为和文明行为促进工作"⟩
theorem rule_6e514d429798_9 (e : Evidence) :
    review check_6e514d429798_9 e = .met ↔ fulfilled check_6e514d429798_9 e :=
  met_iff check_6e514d429798_9 e
example : tests check_6e514d429798_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第二十八条（节选）　建设沿河滨江绿地、绿道和公园，应当依法履行河道岸线保护范围内建设项目审批手续，
行动合法性核对
-/
def check_e2176cbef33e_28 : Rule := ⟨"建设沿河滨江绿地、绿道和公园，", .lawful, "依法", "履行河道岸线保护范围内建设项目审批手续"⟩
theorem rule_e2176cbef33e_28 (e : Evidence) :
    review check_e2176cbef33e_28 e = .met ↔ fulfilled check_e2176cbef33e_28 e :=
  met_iff check_e2176cbef33e_28 e
example : tests check_e2176cbef33e_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第十五条（节选）　城市新区、各类开发区、工业园区应当全面落实海绵城市建设要求，
办理程度核对
-/
def check_3b8c7ecd69cf_15 : Rule := ⟨"城市新区、各类开发区、工业园区", .quality, "全面", "落实海绵城市建设要求"⟩
theorem rule_3b8c7ecd69cf_15 (e : Evidence) :
    review check_3b8c7ecd69cf_15 e = .met ↔ fulfilled check_3b8c7ecd69cf_15 e :=
  met_iff check_3b8c7ecd69cf_15 e
example : tests check_3b8c7ecd69cf_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第二十九条（节选）　市、县人民政府应当依法健全完善权责明确的自然资源产权体系，
行动合法性核对
-/
def check_02ca895d971c_29 : Rule := ⟨"市、县人民政府", .lawful, "依法", "健全完善权责明确的自然资源产权体系"⟩
theorem rule_02ca895d971c_29 (e : Evidence) :
    review check_02ca895d971c_29 e = .met ↔ fulfilled check_02ca895d971c_29 e :=
  met_iff check_02ca895d971c_29 e
example : tests check_02ca895d971c_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第三十一条（节选）　市、县、乡（镇）人民政府应当积极引导水土流失区生态文化建设，
办理程度核对
-/
def check_02ca895d971c_31 : Rule := ⟨"市、县、乡（镇）人民政府", .quality, "积极", "引导水土流失区生态文化建设"⟩
theorem rule_02ca895d971c_31 (e : Evidence) :
    review check_02ca895d971c_31 e = .met ↔ fulfilled check_02ca895d971c_31 e :=
  met_iff check_02ca895d971c_31 e
example : tests check_02ca895d971c_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
