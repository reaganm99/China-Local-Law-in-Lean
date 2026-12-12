import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第十六条（节选）　政府各有关部门应当逐步实现同步评估、并联审批、网上审批，
办理程度核对
-/
def check_80aaaaa7d9dc_16 : Rule := ⟨"政府各有关部门", .quality, "逐步", "实现同步评估、并联审批、网上审批"⟩
theorem rule_80aaaaa7d9dc_16 (e : Evidence) :
    review check_80aaaaa7d9dc_16 e = .met ↔ fulfilled check_80aaaaa7d9dc_16 e :=
  met_iff check_80aaaaa7d9dc_16 e
example : tests check_80aaaaa7d9dc_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第六条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_b5313527971d_6 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_b5313527971d_6 (e : Evidence) :
    review check_b5313527971d_6 e = .met ↔ fulfilled check_b5313527971d_6 e :=
  met_iff check_b5313527971d_6 e
example : tests check_b5313527971d_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第十条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_b5313527971d_10 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_b5313527971d_10 (e : Evidence) :
    review check_b5313527971d_10 e = .met ↔ fulfilled check_b5313527971d_10 e :=
  met_iff check_b5313527971d_10 e
example : tests check_b5313527971d_10 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第九条（节选）　新建、扩建、改建建筑，增加供热面积的，建设单位应当按照规定缴纳城市基础设施配套费。
行动与明示依据核对
-/
def check_8169b94bbb00_9 : Rule := ⟨"新建、扩建、改建建筑，增加供热面积的，建设单位", .reference, "按照规定", "缴纳城市基础设施配套费"⟩
theorem rule_8169b94bbb00_9 (e : Evidence) :
    review check_8169b94bbb00_9 e = .met ↔ fulfilled check_8169b94bbb00_9 e :=
  met_iff check_8169b94bbb00_9 e
example : tests check_8169b94bbb00_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第二十七条（节选）　热源单位、供热单位应当按照供热运行标准确定的供热温度、压力、流量等运行参数达标供热。
行动与明示依据核对
-/
def check_8169b94bbb00_27 : Rule := ⟨"热源单位、供热单位", .reference, "按照供热运行标准", "确定的供热温度、压力、流量等运行参数达标供热"⟩
theorem rule_8169b94bbb00_27 (e : Evidence) :
    review check_8169b94bbb00_27 e = .met ↔ fulfilled check_8169b94bbb00_27 e :=
  met_iff check_8169b94bbb00_27 e
example : tests check_8169b94bbb00_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第二十九条（节选）　用户未与供热单位签订供用热合同，已形成事实用热关系的，用户应当按照规定交纳热费。
行动与明示依据核对
-/
def check_8169b94bbb00_29 : Rule := ⟨"用户未与供热单位签订供用热合同，已形成事实用热关系的，用户", .reference, "按照规定", "交纳热费"⟩
theorem rule_8169b94bbb00_29 (e : Evidence) :
    review check_8169b94bbb00_29 e = .met ↔ fulfilled check_8169b94bbb00_29 e :=
  met_iff check_8169b94bbb00_29 e
example : tests check_8169b94bbb00_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第七条（节选）　城市道路的配套绿化建设应当按照规定的标准纳入城市道路的建设规划，
行动与明示依据核对
-/
def check_2a502540e6cd_7 : Rule := ⟨"城市道路的配套绿化建设", .reference, "按照规定的标准", "纳入城市道路的建设规划"⟩
theorem rule_2a502540e6cd_7 (e : Evidence) :
    review check_2a502540e6cd_7 e = .met ↔ fulfilled check_2a502540e6cd_7 e :=
  met_iff check_2a502540e6cd_7 e
example : tests check_2a502540e6cd_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第二十一条（节选）　志愿服务对象在接受志愿服务过程中，给志愿者合法权益造成损害的，应当依法承担赔偿责任。
行动合法性核对
-/
def check_50f6d1ab0b4c_21 : Rule := ⟨"志愿服务对象在接受志愿服务过程中，给志愿者合法权益造成损害的，", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_50f6d1ab0b4c_21 (e : Evidence) :
    review check_50f6d1ab0b4c_21 e = .met ↔ fulfilled check_50f6d1ab0b4c_21 e :=
  met_iff check_50f6d1ab0b4c_21 e
example : tests check_50f6d1ab0b4c_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第二十三条（节选）　被检查的单位和个人应当主动配合检查，
办理程度核对
-/
def check_dab99ad0a425_23 : Rule := ⟨"被检查的单位和个人", .quality, "主动", "配合检查"⟩
theorem rule_dab99ad0a425_23 (e : Evidence) :
    review check_dab99ad0a425_23 e = .met ↔ fulfilled check_dab99ad0a425_23 e :=
  met_iff check_dab99ad0a425_23 e
example : tests check_dab99ad0a425_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第三十四条（节选）　污水处理运营单位处理后的出水水质和水量应当依法接受生态环保部门的监督检查；
行动合法性核对
-/
def check_dab99ad0a425_34 : Rule := ⟨"污水处理运营单位处理后的出水水质和水量", .lawful, "依法", "接受生态环保部门的监督检查"⟩
theorem rule_dab99ad0a425_34 (e : Evidence) :
    review check_dab99ad0a425_34 e = .met ↔ fulfilled check_dab99ad0a425_34 e :=
  met_iff check_dab99ad0a425_34 e
example : tests check_dab99ad0a425_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第十五条（节选）　市、县（区）人民政府应当优先支持少数民族学校、幼儿园和托儿所的建设和发展。
行动优先性核对
-/
def check_010531181eae_15 : Rule := ⟨"市、县（区）人民政府", .priority, "优先", "支持少数民族学校、幼儿园和托儿所的建设和发展"⟩
theorem rule_010531181eae_15 (e : Evidence) :
    review check_010531181eae_15 e = .met ↔ fulfilled check_010531181eae_15 e :=
  met_iff check_010531181eae_15 e
example : tests check_010531181eae_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第二十条（节选）　市、县人民政府相关部门应当按照各自职责做好河道环境卫生日常管理工作，
行动与明示依据核对
-/
def check_7bc2d5dfc859_20 : Rule := ⟨"市、县人民政府相关部门", .reference, "按照各自职责", "做好河道环境卫生日常管理工作"⟩
theorem rule_7bc2d5dfc859_20 (e : Evidence) :
    review check_7bc2d5dfc859_20 e = .met ↔ fulfilled check_7bc2d5dfc859_20 e :=
  met_iff check_7bc2d5dfc859_20 e
example : tests check_7bc2d5dfc859_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第二十一条（节选）　各类蓄水工程的管理单位，必须严格执行防洪调度计划，
办理程度核对
-/
def check_7bc2d5dfc859_21 : Rule := ⟨"各类蓄水工程的管理单位，", .quality, "严格", "执行防洪调度计划"⟩
theorem rule_7bc2d5dfc859_21 (e : Evidence) :
    review check_7bc2d5dfc859_21 e = .met ↔ fulfilled check_7bc2d5dfc859_21 e :=
  met_iff check_7bc2d5dfc859_21 e
example : tests check_7bc2d5dfc859_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第九条（节选）　业主委员会是业主大会的执行机构，应当依法维护业主合法权益，
行动合法性核对
-/
def check_59f22f234ef8_9 : Rule := ⟨"业主委员会是业主大会的执行机构，", .lawful, "依法", "维护业主合法权益"⟩
theorem rule_59f22f234ef8_9 (e : Evidence) :
    review check_59f22f234ef8_9 e = .met ↔ fulfilled check_59f22f234ef8_9 e :=
  met_iff check_59f22f234ef8_9 e
example : tests check_59f22f234ef8_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第十三条（节选）　生产经营者应当严格执行国家对限制产品过度包装的标准和要求，
办理程度核对
-/
def check_5bd3e7a2b4f3_13 : Rule := ⟨"生产经营者", .quality, "严格", "执行国家对限制产品过度包装的标准和要求"⟩
theorem rule_5bd3e7a2b4f3_13 (e : Evidence) :
    review check_5bd3e7a2b4f3_13 e = .met ↔ fulfilled check_5bd3e7a2b4f3_13 e :=
  met_iff check_5bd3e7a2b4f3_13 e
example : tests check_5bd3e7a2b4f3_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第十八条（节选）　采矿权人应当按照有关技术要求对矿山地质环境进行动态监测，
行动与明示依据核对
-/
def check_c77d50ab62f6_18 : Rule := ⟨"采矿权人", .reference, "按照有关技术要求", "对矿山地质环境进行动态监测"⟩
theorem rule_c77d50ab62f6_18 (e : Evidence) :
    review check_c77d50ab62f6_18 e = .met ↔ fulfilled check_c77d50ab62f6_18 e :=
  met_iff check_c77d50ab62f6_18 e
example : tests check_c77d50ab62f6_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第二十六条（节选）　执收单位应当依法接受相关部门的监督检查，
行动合法性核对
-/
def check_4b58b5f2d0f0_26 : Rule := ⟨"执收单位", .lawful, "依法", "接受相关部门的监督检查"⟩
theorem rule_4b58b5f2d0f0_26 (e : Evidence) :
    review check_4b58b5f2d0f0_26 e = .met ↔ fulfilled check_4b58b5f2d0f0_26 e :=
  met_iff check_4b58b5f2d0f0_26 e
example : tests check_4b58b5f2d0f0_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
