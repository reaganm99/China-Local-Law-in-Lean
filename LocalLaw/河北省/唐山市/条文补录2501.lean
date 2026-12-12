import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第十三条（节选）　驻场人员应当严格遵守工作规范和工作纪律，
办理程度核对
-/
def check_1880feb9a82f_13 : Rule := ⟨"驻场人员", .quality, "严格", "遵守工作规范和工作纪律"⟩
theorem rule_1880feb9a82f_13 (e : Evidence) :
    review check_1880feb9a82f_13 e = .met ↔ fulfilled check_1880feb9a82f_13 e :=
  met_iff check_1880feb9a82f_13 e
example : tests check_1880feb9a82f_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第九条（节选）　市、县级人民政府应当充分发挥文化对产业转型升级的积极作用，
办理程度核对
-/
def check_138f7bc1137a_9 : Rule := ⟨"市、县级人民政府", .quality, "充分", "发挥文化对产业转型升级的积极作用"⟩
theorem rule_138f7bc1137a_9 (e : Evidence) :
    review check_138f7bc1137a_9 e = .met ↔ fulfilled check_138f7bc1137a_9 e :=
  met_iff check_138f7bc1137a_9 e
example : tests check_138f7bc1137a_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第二十六条（节选）　市、县级人民政府应当积极推进国民休闲计划，
办理程度核对
-/
def check_7d91180beef9_26 : Rule := ⟨"市、县级人民政府", .quality, "积极", "推进国民休闲计划"⟩
theorem rule_7d91180beef9_26 (e : Evidence) :
    review check_7d91180beef9_26 e = .met ↔ fulfilled check_7d91180beef9_26 e :=
  met_iff check_7d91180beef9_26 e
example : tests check_7d91180beef9_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第四条（节选）　各乡（镇）、村应当依法建立集体经济组织，
行动合法性核对
-/
def check_0ddfff664a6d_4 : Rule := ⟨"各乡（镇）、村", .lawful, "依法", "建立集体经济组织"⟩
theorem rule_0ddfff664a6d_4 (e : Evidence) :
    review check_0ddfff664a6d_4 e = .met ↔ fulfilled check_0ddfff664a6d_4 e :=
  met_iff check_0ddfff664a6d_4 e
example : tests check_0ddfff664a6d_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第四条（节选）　市人民代表大会（以下简称市人大）及其常务委员会（以下简称常委会）应当依法加强对立法工作的组织协调，
行动合法性核对
-/
def check_f42f8f9dbd44_4 : Rule := ⟨"市人民代表大会（以下简称市人大）及其常务委员会（以下简称常委会）", .lawful, "依法", "加强对立法工作的组织协调"⟩
theorem rule_f42f8f9dbd44_4 (e : Evidence) :
    review check_f42f8f9dbd44_4 e = .met ↔ fulfilled check_f42f8f9dbd44_4 e :=
  met_iff check_f42f8f9dbd44_4 e
example : tests check_f42f8f9dbd44_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第十七条（节选）　城市主要道路两侧及公共场所、景区景点的建筑物、构筑物和其他设施，应当按照景观照明规划要求设置景观照明设施。
行动与明示依据核对
-/
def check_2c9bd2872cb0_17 : Rule := ⟨"城市主要道路两侧及公共场所、景区景点的建筑物、构筑物和其他设施，", .reference, "按照景观照明规划要求", "设置景观照明设施"⟩
theorem rule_2c9bd2872cb0_17 (e : Evidence) :
    review check_2c9bd2872cb0_17 e = .met ↔ fulfilled check_2c9bd2872cb0_17 e :=
  met_iff check_2c9bd2872cb0_17 e
example : tests check_2c9bd2872cb0_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第九条（节选）　市政工程设施的勘察、设计、施工单位，应当严格执行国家和地方规定的勘察、设计、施工技术规范和技术标准，
办理程度核对
-/
def check_935e61382b9c_9 : Rule := ⟨"市政工程设施的勘察、设计、施工单位，", .quality, "严格", "执行国家和地方规定的勘察、设计、施工技术规范和技术标准"⟩
theorem rule_935e61382b9c_9 (e : Evidence) :
    review check_935e61382b9c_9 e = .met ↔ fulfilled check_935e61382b9c_9 e :=
  met_iff check_935e61382b9c_9 e
example : tests check_935e61382b9c_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第十三条（节选）　承担市政工程设施养护、维修的单位，应当严格执行市政工程设施养护、维修的技术规范，
办理程度核对
-/
def check_935e61382b9c_13 : Rule := ⟨"承担市政工程设施养护、维修的单位，", .quality, "严格", "执行市政工程设施养护、维修的技术规范"⟩
theorem rule_935e61382b9c_13 (e : Evidence) :
    review check_935e61382b9c_13 e = .met ↔ fulfilled check_935e61382b9c_13 e :=
  met_iff check_935e61382b9c_13 e
example : tests check_935e61382b9c_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第二十六条（节选）　各行业主管部门和有关企业应当积极配合人民政府做好管线入廊工作。
办理程度核对
-/
def check_935e61382b9c_26 : Rule := ⟨"各行业主管部门和有关企业", .quality, "积极", "配合人民政府做好管线入廊工作"⟩
theorem rule_935e61382b9c_26 (e : Evidence) :
    review check_935e61382b9c_26 e = .met ↔ fulfilled check_935e61382b9c_26 e :=
  met_iff check_935e61382b9c_26 e
example : tests check_935e61382b9c_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第九条（节选）　市、县级人民代表大会及其常务委员会应当依法对文明行为促进工作进行监督，
行动合法性核对
-/
def check_0630051f09c8_9 : Rule := ⟨"市、县级人民代表大会及其常务委员会", .lawful, "依法", "对文明行为促进工作进行监督"⟩
theorem rule_0630051f09c8_9 (e : Evidence) :
    review check_0630051f09c8_9 e = .met ↔ fulfilled check_0630051f09c8_9 e :=
  met_iff check_0630051f09c8_9 e
example : tests check_0630051f09c8_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第六条（节选）　鼓励和支持国内外经济组织和个人依法投资建设、经营港口，对港口投资人和经营人的合法权益，应当依法予以保护。
行动合法性核对
-/
def check_931d96bd138a_6 : Rule := ⟨"鼓励和支持国内外经济组织和个人依法投资建设、经营港口，对港口投资人和经营人的合法权益，", .lawful, "依法", "予以保护"⟩
theorem rule_931d96bd138a_6 (e : Evidence) :
    review check_931d96bd138a_6 e = .met ↔ fulfilled check_931d96bd138a_6 e :=
  met_iff check_931d96bd138a_6 e
example : tests check_931d96bd138a_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第十九条（节选）　港口码头应当按照规定建设船舶污染物、废弃物的接收设施；
行动与明示依据核对
-/
def check_931d96bd138a_19 : Rule := ⟨"港口码头", .reference, "按照规定", "建设船舶污染物、废弃物的接收设施"⟩
theorem rule_931d96bd138a_19 (e : Evidence) :
    review check_931d96bd138a_19 e = .met ↔ fulfilled check_931d96bd138a_19 e :=
  met_iff check_931d96bd138a_19 e
example : tests check_931d96bd138a_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第七十条（节选）　供水、供电、供气、供热、通信等单位，应当依法承担物业管理区域内已接管的相关管线和设施设备维修、养护、更新的责任。
行动合法性核对
-/
def check_25c00395baee_70 : Rule := ⟨"供水、供电、供气、供热、通信等单位，", .lawful, "依法", "承担物业管理区域内已接管的相关管线和设施设备维修、养护、更新的责任"⟩
theorem rule_25c00395baee_70 (e : Evidence) :
    review check_25c00395baee_70 e = .met ↔ fulfilled check_25c00395baee_70 e :=
  met_iff check_25c00395baee_70 e
example : tests check_25c00395baee_70 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第十四条（节选）　采供血机构检测、分离、包装、储存、运输血液，应当严格遵守国家规定的卫生标准。
办理程度核对
-/
def check_effd397e1e1c_14 : Rule := ⟨"采供血机构检测、分离、包装、储存、运输血液，", .quality, "严格", "遵守国家规定的卫生标准"⟩
theorem rule_effd397e1e1c_14 (e : Evidence) :
    review check_effd397e1e1c_14 e = .met ↔ fulfilled check_effd397e1e1c_14 e :=
  met_iff check_effd397e1e1c_14 e
example : tests check_effd397e1e1c_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第二十六条（节选）　市、县级人民政府及有关部门应当充分发挥市场机制在推动温室气体减排、促进绿色低碳技术创新、引导气候投融资等方面的重要作用，
办理程度核对
-/
def check_f9474c35c808_26 : Rule := ⟨"市、县级人民政府及有关部门", .quality, "充分", "发挥市场机制在推动温室气体减排、促进绿色低碳技术创新、引导气候投融资等方面的重要作用"⟩
theorem rule_f9474c35c808_26 (e : Evidence) :
    review check_f9474c35c808_26 e = .met ↔ fulfilled check_f9474c35c808_26 e :=
  met_iff check_f9474c35c808_26 e
example : tests check_f9474c35c808_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第四十六条（节选）　市、县级人民政府及其有关部门根据损失评估情况，对受自然灾害影响较大的地区和行业，应当依法给予政策、物资、人力、技术等方面的支持。
行动合法性核对
-/
def check_bd806be771ec_46 : Rule := ⟨"市、县级人民政府及其有关部门根据损失评估情况，对受自然灾害影响较大的地区和行业，", .lawful, "依法", "给予政策、物资、人力、技术等方面的支持"⟩
theorem rule_bd806be771ec_46 (e : Evidence) :
    review check_bd806be771ec_46 e = .met ↔ fulfilled check_bd806be771ec_46 e :=
  met_iff check_bd806be771ec_46 e
example : tests check_bd806be771ec_46 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第十五条（节选）　市、县（市、区）人民政府应当依法保护本行政区域内地震监测设施、地震观测环境和典型的地震遗址、遗迹，
行动合法性核对
-/
def check_514c960d3cd1_15 : Rule := ⟨"市、县（市、区）人民政府", .lawful, "依法", "保护本行政区域内地震监测设施、地震观测环境和典型的地震遗址、遗迹"⟩
theorem rule_514c960d3cd1_15 (e : Evidence) :
    review check_514c960d3cd1_15 e = .met ↔ fulfilled check_514c960d3cd1_15 e :=
  met_iff check_514c960d3cd1_15 e
example : tests check_514c960d3cd1_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第三十条（节选）　市、县（市、区）人民政府应当积极推动地震次生灾害防御工作。
办理程度核对
-/
def check_514c960d3cd1_30 : Rule := ⟨"市、县（市、区）人民政府", .quality, "积极", "推动地震次生灾害防御工作"⟩
theorem rule_514c960d3cd1_30 (e : Evidence) :
    review check_514c960d3cd1_30 e = .met ↔ fulfilled check_514c960d3cd1_30 e :=
  met_iff check_514c960d3cd1_30 e
example : tests check_514c960d3cd1_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第十三条（节选）　编制国土空间规划、审批建设项目，应当优先考虑饮用水水源保护，
行动优先性核对
-/
def check_481b91635ff2_13 : Rule := ⟨"编制国土空间规划、审批建设项目，", .priority, "优先", "考虑饮用水水源保护"⟩
theorem rule_481b91635ff2_13 (e : Evidence) :
    review check_481b91635ff2_13 e = .met ↔ fulfilled check_481b91635ff2_13 e :=
  met_iff check_481b91635ff2_13 e
example : tests check_481b91635ff2_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第二十四条（节选）　市、县级人民政府生态环境、水利主管部门应当依法做好饮用水水源水质监测工作，
行动合法性核对
-/
def check_481b91635ff2_24 : Rule := ⟨"市、县级人民政府生态环境、水利主管部门", .lawful, "依法", "做好饮用水水源水质监测工作"⟩
theorem rule_481b91635ff2_24 (e : Evidence) :
    review check_481b91635ff2_24 e = .met ↔ fulfilled check_481b91635ff2_24 e :=
  met_iff check_481b91635ff2_24 e
example : tests check_481b91635ff2_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
