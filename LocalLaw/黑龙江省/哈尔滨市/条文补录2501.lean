import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第三十七条（节选）　历史城区应当优先发展公共交通，
行动优先性核对
-/
def check_826390397154_37 : Rule := ⟨"历史城区", .priority, "优先", "发展公共交通"⟩
theorem rule_826390397154_37 (e : Evidence) :
    review check_826390397154_37 e = .met ↔ fulfilled check_826390397154_37 e :=
  met_iff check_826390397154_37 e
example : tests check_826390397154_37 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第四条（节选）　其他镇、乡、村庄应当按照规定编制镇、乡、村庄规划。
行动与明示依据核对
-/
def check_74a9f6ad62ef_4 : Rule := ⟨"其他镇、乡、村庄", .reference, "按照规定", "编制镇、乡、村庄规划"⟩
theorem rule_74a9f6ad62ef_4 (e : Evidence) :
    review check_74a9f6ad62ef_4 e = .met ↔ fulfilled check_74a9f6ad62ef_4 e :=
  met_iff check_74a9f6ad62ef_4 e
example : tests check_74a9f6ad62ef_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第六条（节选）　市人民政府应当优先发展城市公共汽车、电车客运，
行动优先性核对
-/
def check_b5fb1aad4ce3_6 : Rule := ⟨"市人民政府", .priority, "优先", "发展城市公共汽车、电车客运"⟩
theorem rule_b5fb1aad4ce3_6 (e : Evidence) :
    review check_b5fb1aad4ce3_6 e = .met ↔ fulfilled check_b5fb1aad4ce3_6 e :=
  met_iff check_b5fb1aad4ce3_6 e
example : tests check_b5fb1aad4ce3_6 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第九条（节选）　排污登记实行免费年审制度，排污单位应当按照规定办理年审手续。
行动与明示依据核对
-/
def check_bc0254bd9d34_9 : Rule := ⟨"排污登记实行免费年审制度，排污单位", .reference, "按照规定", "办理年审手续"⟩
theorem rule_bc0254bd9d34_9 (e : Evidence) :
    review check_bc0254bd9d34_9 e = .met ↔ fulfilled check_bc0254bd9d34_9 e :=
  met_iff check_bc0254bd9d34_9 e
example : tests check_bc0254bd9d34_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第十三条（节选）　在居民居住区，应当逐步发展集中供热。
办理程度核对
-/
def check_bc0254bd9d34_13 : Rule := ⟨"在居民居住区，", .quality, "逐步", "发展集中供热"⟩
theorem rule_bc0254bd9d34_13 (e : Evidence) :
    review check_bc0254bd9d34_13 e = .met ↔ fulfilled check_bc0254bd9d34_13 e :=
  met_iff check_bc0254bd9d34_13 e
example : tests check_bc0254bd9d34_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第五条（节选）　调整城市排水与污水处理规划，应当按照原审批程序报送审批。
行动与明示依据核对
-/
def check_36aa82c3d685_5 : Rule := ⟨"调整城市排水与污水处理规划，", .reference, "按照原审批程序", "报送审批"⟩
theorem rule_36aa82c3d685_5 (e : Evidence) :
    review check_36aa82c3d685_5 e = .met ↔ fulfilled check_36aa82c3d685_5 e :=
  met_iff check_36aa82c3d685_5 e
example : tests check_36aa82c3d685_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第二十八条（节选）　生态环境主管部门应当依法对污水处理设施的出水水质、水量进行监督检查。
行动合法性核对
-/
def check_36aa82c3d685_28 : Rule := ⟨"生态环境主管部门", .lawful, "依法", "对污水处理设施的出水水质、水量进行监督检查"⟩
theorem rule_36aa82c3d685_28 (e : Evidence) :
    review check_36aa82c3d685_28 e = .met ↔ fulfilled check_36aa82c3d685_28 e :=
  met_iff check_36aa82c3d685_28 e
example : tests check_36aa82c3d685_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第六条（节选）　市、区、县（市）人民政府应当按照国家有关规定保障环卫作业专项经费。
行动与明示依据核对
-/
def check_9f4c47e96ee3_6 : Rule := ⟨"市、区、县（市）人民政府", .reference, "按照国家有关规定", "保障环卫作业专项经费"⟩
theorem rule_9f4c47e96ee3_6 (e : Evidence) :
    review check_9f4c47e96ee3_6 e = .met ↔ fulfilled check_9f4c47e96ee3_6 e :=
  met_iff check_9f4c47e96ee3_6 e
example : tests check_9f4c47e96ee3_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第二十一条（节选）　城市绿化建设应当优先选用本地乡土植物，
行动优先性核对
-/
def check_89070957948b_21 : Rule := ⟨"城市绿化建设", .priority, "优先", "选用本地乡土植物"⟩
theorem rule_89070957948b_21 (e : Evidence) :
    review check_89070957948b_21 e = .met ↔ fulfilled check_89070957948b_21 e :=
  met_iff check_89070957948b_21 e
example : tests check_89070957948b_21 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第九条（节选）　建设城市道路应当依法履行建设审批程序。
行动合法性核对
-/
def check_764f5b15458f_9 : Rule := ⟨"建设城市道路", .lawful, "依法", "履行建设审批程序"⟩
theorem rule_764f5b15458f_9 (e : Evidence) :
    review check_764f5b15458f_9 e = .met ↔ fulfilled check_764f5b15458f_9 e :=
  met_iff check_764f5b15458f_9 e
example : tests check_764f5b15458f_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第二十一条（节选）　城市道路养护维修应当逐步实行小修保养、中修工程定额承包制和大修工程招投标制。
办理程度核对
-/
def check_764f5b15458f_21 : Rule := ⟨"城市道路养护维修", .quality, "逐步", "实行小修保养、中修工程定额承包制和大修工程招投标制"⟩
theorem rule_764f5b15458f_21 (e : Evidence) :
    review check_764f5b15458f_21 e = .met ↔ fulfilled check_764f5b15458f_21 e :=
  met_iff check_764f5b15458f_21 e
example : tests check_764f5b15458f_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第十一条（节选）　有形建筑市场应当按照省价格行政主管部门核定的收费标准收取服务费用。
行动与明示依据核对
-/
def check_8b7cb6ae18ec_11 : Rule := ⟨"有形建筑市场", .reference, "按照省价格行政主管部门核定的收费标准", "收取服务费用"⟩
theorem rule_8b7cb6ae18ec_11 (e : Evidence) :
    review check_8b7cb6ae18ec_11 e = .met ↔ fulfilled check_8b7cb6ae18ec_11 e :=
  met_iff check_8b7cb6ae18ec_11 e
example : tests check_8b7cb6ae18ec_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第二十八条（节选）　在实施改造前，房屋使用安全责任人应当按照规定履行安全管护责任，
行动与明示依据核对
-/
def check_5c720787244a_28 : Rule := ⟨"在实施改造前，房屋使用安全责任人", .reference, "按照规定", "履行安全管护责任"⟩
theorem rule_5c720787244a_28 (e : Evidence) :
    review check_5c720787244a_28 e = .met ↔ fulfilled check_5c720787244a_28 e :=
  met_iff check_5c720787244a_28 e
example : tests check_5c720787244a_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第七条（节选）　单位和个人应当积极参与文明行为促进工作。
办理程度核对
-/
def check_0f638236db51_7 : Rule := ⟨"单位和个人", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_0f638236db51_7 (e : Evidence) :
    review check_0f638236db51_7 e = .met ↔ fulfilled check_0f638236db51_7 e :=
  met_iff check_0f638236db51_7 e
example : tests check_0f638236db51_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第十条（节选）　在火车站、长途客运站、地铁集中换乘区等区域，应当优先利用地下空间和立体空间规划建设公共停车场。
行动优先性核对
-/
def check_5bb1250bb6e6_10 : Rule := ⟨"在火车站、长途客运站、地铁集中换乘区等区域，", .priority, "优先", "利用地下空间和立体空间规划建设公共停车场"⟩
theorem rule_5bb1250bb6e6_10 (e : Evidence) :
    review check_5bb1250bb6e6_10 e = .met ↔ fulfilled check_5bb1250bb6e6_10 e :=
  met_iff check_5bb1250bb6e6_10 e
example : tests check_5bb1250bb6e6_10 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第十九条（节选）　市生态环境、水务、住房建设、卫生健康等部门和有关单位应当按照各自职责开展松花江新发饮用水水源水质、水量监测，
行动与明示依据核对
-/
def check_56d712278cb2_19 : Rule := ⟨"市生态环境、水务、住房建设、卫生健康等部门和有关单位", .reference, "按照各自职责", "开展松花江新发饮用水水源水质、水量监测"⟩
theorem rule_56d712278cb2_19 (e : Evidence) :
    review check_56d712278cb2_19 e = .met ↔ fulfilled check_56d712278cb2_19 e :=
  met_iff check_56d712278cb2_19 e
example : tests check_56d712278cb2_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第二十七条（节选）　市人民政府和沿江区、县人民政府应当依法办理沿江旅游经营涉及的各类政务服务及公共服务事项，
行动合法性核对
-/
def check_f97717d27600_27 : Rule := ⟨"市人民政府和沿江区、县人民政府", .lawful, "依法", "办理沿江旅游经营涉及的各类政务服务及公共服务事项"⟩
theorem rule_f97717d27600_27 (e : Evidence) :
    review check_f97717d27600_27 e = .met ↔ fulfilled check_f97717d27600_27 e :=
  met_iff check_f97717d27600_27 e
example : tests check_f97717d27600_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第三十五条（节选）　经营高空、高速、水（冰）上等高风险旅游项目，应当依法履行许可等法定程序，
行动合法性核对
-/
def check_f97717d27600_35 : Rule := ⟨"经营高空、高速、水（冰）上等高风险旅游项目，", .lawful, "依法", "履行许可等法定程序"⟩
theorem rule_f97717d27600_35 (e : Evidence) :
    review check_f97717d27600_35 e = .met ↔ fulfilled check_f97717d27600_35 e :=
  met_iff check_f97717d27600_35 e
example : tests check_f97717d27600_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第四十一条（节选）　市和沿江区、县人民代表大会常务委员会应当充分发挥人大代表作用，
办理程度核对
-/
def check_f97717d27600_41 : Rule := ⟨"市和沿江区、县人民代表大会常务委员会", .quality, "充分", "发挥人大代表作用"⟩
theorem rule_f97717d27600_41 (e : Evidence) :
    review check_f97717d27600_41 e = .met ↔ fulfilled check_f97717d27600_41 e :=
  met_iff check_f97717d27600_41 e
example : tests check_f97717d27600_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第十二条（节选）　市、县（市）应当逐步建立本辖区的殡仪服务中心。
办理程度核对
-/
def check_1b7ca53c8619_12 : Rule := ⟨"市、县（市）", .quality, "逐步", "建立本辖区的殡仪服务中心"⟩
theorem rule_1b7ca53c8619_12 (e : Evidence) :
    review check_1b7ca53c8619_12 e = .met ↔ fulfilled check_1b7ca53c8619_12 e :=
  met_iff check_1b7ca53c8619_12 e
example : tests check_1b7ca53c8619_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第十三条（节选）　市、区县（市）人民政府和有关部门在进行采购货物、工程、服务等民事活动时，应当平等行使权利、履行义务、承担责任，
办理程度核对
-/
def check_94544702489d_13 : Rule := ⟨"市、区县（市）人民政府和有关部门在进行采购货物、工程、服务等民事活动时，", .quality, "平等", "行使权利、履行义务、承担责任"⟩
theorem rule_94544702489d_13 (e : Evidence) :
    review check_94544702489d_13 e = .met ↔ fulfilled check_94544702489d_13 e :=
  met_iff check_94544702489d_13 e
example : tests check_94544702489d_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第二十四条（节选）　听证主持人应当公正履行职责。
办理程度核对
-/
def check_38db80434386_24 : Rule := ⟨"听证主持人", .quality, "公正", "履行职责"⟩
theorem rule_38db80434386_24 (e : Evidence) :
    review check_38db80434386_24 e = .met ↔ fulfilled check_38db80434386_24 e :=
  met_iff check_38db80434386_24 e
example : tests check_38db80434386_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
