import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第十条（节选）　市人民政府按照规划的要求，征收核心景区内的农民集体所有土地时，应当依法做好补偿安置工作。
行动合法性核对
-/
def check_b07c18552faf_10 : Rule := ⟨"市人民政府按照规划的要求，征收核心景区内的农民集体所有土地时，", .lawful, "依法", "做好补偿安置工作"⟩
theorem rule_b07c18552faf_10 (e : Evidence) :
    review check_b07c18552faf_10 e = .met ↔ fulfilled check_b07c18552faf_10 e :=
  met_iff check_b07c18552faf_10 e
example : tests check_b07c18552faf_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第四十五条（节选）　市人民代表大会有关的专门委员会、常务委员会立法工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_d3f3ca786257_45 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会立法工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_d3f3ca786257_45 (e : Evidence) :
    review check_d3f3ca786257_45 e = .met ↔ fulfilled check_d3f3ca786257_45 e :=
  met_iff check_d3f3ca786257_45 e
example : tests check_d3f3ca786257_45 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第十五条（节选）　建设、改造城市道路时，应当优先改造影响公共汽车通行的路段和交叉口，
行动优先性核对
-/
def check_186f49e2f736_15 : Rule := ⟨"建设、改造城市道路时，", .priority, "优先", "改造影响公共汽车通行的路段和交叉口"⟩
theorem rule_186f49e2f736_15 (e : Evidence) :
    review check_186f49e2f736_15 e = .met ↔ fulfilled check_186f49e2f736_15 e :=
  met_iff check_186f49e2f736_15 e
example : tests check_186f49e2f736_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第六十三条（节选）　因城市公共客运运营原因造成乘车人人身财产损害的，经营者应当依法承担相应的赔偿责任。
行动合法性核对
-/
def check_186f49e2f736_63 : Rule := ⟨"因城市公共客运运营原因造成乘车人人身财产损害的，经营者", .lawful, "依法", "承担相应的赔偿责任"⟩
theorem rule_186f49e2f736_63 (e : Evidence) :
    review check_186f49e2f736_63 e = .met ↔ fulfilled check_186f49e2f736_63 e :=
  met_iff check_186f49e2f736_63 e
example : tests check_186f49e2f736_63 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第十九条（节选）　城市绿化工程的设计，应当依法委托具有相应资质的单位承担。
行动合法性核对
-/
def check_d1bb891ad64f_19 : Rule := ⟨"城市绿化工程的设计，", .lawful, "依法", "委托具有相应资质的单位承担"⟩
theorem rule_d1bb891ad64f_19 (e : Evidence) :
    review check_d1bb891ad64f_19 e = .met ↔ fulfilled check_d1bb891ad64f_19 e :=
  met_iff check_d1bb891ad64f_19 e
example : tests check_d1bb891ad64f_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第二十八条（节选）　城市林荫道路建设、城市道路绿化隔离带、道路分车带的绿化建设应当合理确定乔木种植比重、密度。
办理程度核对
-/
def check_d1bb891ad64f_28 : Rule := ⟨"城市林荫道路建设、城市道路绿化隔离带、道路分车带的绿化建设", .quality, "合理", "确定乔木种植比重、密度"⟩
theorem rule_d1bb891ad64f_28 (e : Evidence) :
    review check_d1bb891ad64f_28 e = .met ↔ fulfilled check_d1bb891ad64f_28 e :=
  met_iff check_d1bb891ad64f_28 e
example : tests check_d1bb891ad64f_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第十二条（节选）　党政机关、国有企业事业单位等应当严格落实厉行节约、反对浪费的有关规定，
办理程度核对
-/
def check_e183ce488332_12 : Rule := ⟨"党政机关、国有企业事业单位等", .quality, "严格", "落实厉行节约、反对浪费的有关规定"⟩
theorem rule_e183ce488332_12 (e : Evidence) :
    review check_e183ce488332_12 e = .met ↔ fulfilled check_e183ce488332_12 e :=
  met_iff check_e183ce488332_12 e
example : tests check_e183ce488332_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第三十条（节选）　从事经营性殡葬服务和生产、销售殡葬用品的单位和个人应当依法办理市场主体登记。
行动合法性核对
-/
def check_7017398b2769_30 : Rule := ⟨"从事经营性殡葬服务和生产、销售殡葬用品的单位和个人", .lawful, "依法", "办理市场主体登记"⟩
theorem rule_7017398b2769_30 (e : Evidence) :
    review check_7017398b2769_30 e = .met ↔ fulfilled check_7017398b2769_30 e :=
  met_iff check_7017398b2769_30 e
example : tests check_7017398b2769_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第十一条（节选）　农村村（居）民委员会应当依法对农村集体经济组织及其成员在本村（居）集体所有的土地上投资投工兴建小型水工程设施的活动进行组织、引导和协调。
行动合法性核对
-/
def check_93c037c72ffe_11 : Rule := ⟨"农村村（居）民委员会", .lawful, "依法", "对农村集体经济组织及其成员在本村（居）集体所有的土地上投资投工兴建小型水工程设施的活动进行组织、引导和协调"⟩
theorem rule_93c037c72ffe_11 (e : Evidence) :
    review check_93c037c72ffe_11 e = .met ↔ fulfilled check_93c037c72ffe_11 e :=
  met_iff check_93c037c72ffe_11 e
example : tests check_93c037c72ffe_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第二十九条（节选）　自动驾驶汽车道路测试、示范应用主体应当依法履行安全生产主体责任，
行动合法性核对
-/
def check_4f34282a3343_29 : Rule := ⟨"自动驾驶汽车道路测试、示范应用主体", .lawful, "依法", "履行安全生产主体责任"⟩
theorem rule_4f34282a3343_29 (e : Evidence) :
    review check_4f34282a3343_29 e = .met ↔ fulfilled check_4f34282a3343_29 e :=
  met_iff check_4f34282a3343_29 e
example : tests check_4f34282a3343_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第六条（节选）　电力、通信、供水、排水等有关单位，应当优先保证轨道交通用电、通信、用水、排水等需要，
行动优先性核对
-/
def check_22e2bec29548_6 : Rule := ⟨"电力、通信、供水、排水等有关单位，", .priority, "优先", "保证轨道交通用电、通信、用水、排水等需要"⟩
theorem rule_22e2bec29548_6 (e : Evidence) :
    review check_22e2bec29548_6 e = .met ↔ fulfilled check_22e2bec29548_6 e :=
  met_iff check_22e2bec29548_6 e
example : tests check_22e2bec29548_6 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第八条（节选）　轨道交通线网专项规划的编制应当按照规定征求社会公众的意见，
行动与明示依据核对
-/
def check_22e2bec29548_8 : Rule := ⟨"轨道交通线网专项规划的编制", .reference, "按照规定", "征求社会公众的意见"⟩
theorem rule_22e2bec29548_8 (e : Evidence) :
    review check_22e2bec29548_8 e = .met ↔ fulfilled check_22e2bec29548_8 e :=
  met_iff check_22e2bec29548_8 e
example : tests check_22e2bec29548_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第十九条（节选）　与轨道交通设施结构上不可分割、工程上应当统一实施的开发项目，
办理程度核对
-/
def check_22e2bec29548_19 : Rule := ⟨"与轨道交通设施结构上不可分割、工程上", .quality, "统一", "实施的开发项目"⟩
theorem rule_22e2bec29548_19 (e : Evidence) :
    review check_22e2bec29548_19 e = .met ↔ fulfilled check_22e2bec29548_19 e :=
  met_iff check_22e2bec29548_19 e
example : tests check_22e2bec29548_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第六十七条（节选）　轨道交通建设单位、运营单位应当依照规定建立突发事件信息发布制度，
行动与明示依据核对
-/
def check_22e2bec29548_67 : Rule := ⟨"轨道交通建设单位、运营单位", .reference, "依照规定", "建立突发事件信息发布制度"⟩
theorem rule_22e2bec29548_67 (e : Evidence) :
    review check_22e2bec29548_67 e = .met ↔ fulfilled check_22e2bec29548_67 e :=
  met_iff check_22e2bec29548_67 e
example : tests check_22e2bec29548_67 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第十四条（节选）　急救人员应当认真履行职责，
办理程度核对
-/
def check_83b81b3316f7_14 : Rule := ⟨"急救人员", .quality, "认真", "履行职责"⟩
theorem rule_83b81b3316f7_14 (e : Evidence) :
    review check_83b81b3316f7_14 e = .met ↔ fulfilled check_83b81b3316f7_14 e :=
  met_iff check_83b81b3316f7_14 e
example : tests check_83b81b3316f7_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
