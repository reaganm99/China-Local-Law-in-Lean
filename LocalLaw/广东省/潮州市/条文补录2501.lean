import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第三十一条（节选）　市、县（区）人民政府农业农村、市场监督管理主管部门应当按照各自职责加强商品茶质量安全管理，
行动与明示依据核对
-/
def check_11821b26a3c3_31 : Rule := ⟨"市、县（区）人民政府农业农村、市场监督管理主管部门", .reference, "按照各自职责", "加强商品茶质量安全管理"⟩
theorem rule_11821b26a3c3_31 (e : Evidence) :
    review check_11821b26a3c3_31 e = .met ↔ fulfilled check_11821b26a3c3_31 e :=
  met_iff check_11821b26a3c3_31 e
example : tests check_11821b26a3c3_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第二十一条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_03071e0ac407_21 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_03071e0ac407_21 (e : Evidence) :
    review check_03071e0ac407_21 e = .met ↔ fulfilled check_03071e0ac407_21 e :=
  met_iff check_03071e0ac407_21 e
example : tests check_03071e0ac407_21 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第二十七条（节选）　城市照明设施应当按照有关标准规范设置，
行动与明示依据核对
-/
def check_33d3ab6c70fc_27 : Rule := ⟨"城市照明设施", .reference, "按照有关标准", "规范设置"⟩
theorem rule_33d3ab6c70fc_27 (e : Evidence) :
    review check_33d3ab6c70fc_27 e = .met ↔ fulfilled check_33d3ab6c70fc_27 e :=
  met_iff check_33d3ab6c70fc_27 e
example : tests check_33d3ab6c70fc_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第三十七条（节选）　市、县（区）市容和环境卫生行政主管部门应当依法支持相关企业取得相应资质条件，
行动合法性核对
-/
def check_33d3ab6c70fc_37 : Rule := ⟨"市、县（区）市容和环境卫生行政主管部门", .lawful, "依法", "支持相关企业取得相应资质条件"⟩
theorem rule_33d3ab6c70fc_37 (e : Evidence) :
    review check_33d3ab6c70fc_37 e = .met ↔ fulfilled check_33d3ab6c70fc_37 e :=
  met_iff check_33d3ab6c70fc_37 e
example : tests check_33d3ab6c70fc_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第十八条（节选）　排岩应当优先采取外围排岩、及时绿化的作业方式，
行动优先性核对
-/
def check_d550d5eb17b2_18 : Rule := ⟨"排岩", .priority, "优先", "采取外围排岩、及时绿化的作业方式"⟩
theorem rule_d550d5eb17b2_18 (e : Evidence) :
    review check_d550d5eb17b2_18 e = .met ↔ fulfilled check_d550d5eb17b2_18 e :=
  met_iff check_d550d5eb17b2_18 e
example : tests check_d550d5eb17b2_18 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第四十条（节选）　市、县（区）人民政府应当依法将文化旅游应急管理纳入政府应急管理体系，
行动合法性核对
-/
def check_2b4f352f131a_40 : Rule := ⟨"市、县（区）人民政府", .lawful, "依法", "将文化旅游应急管理纳入政府应急管理体系"⟩
theorem rule_2b4f352f131a_40 (e : Evidence) :
    review check_2b4f352f131a_40 e = .met ↔ fulfilled check_2b4f352f131a_40 e :=
  met_iff check_2b4f352f131a_40 e
example : tests check_2b4f352f131a_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第十七条（节选）　市、县（区）人民政府文化和旅游、市场监管、知识产权保护等主管部门应当依法保障潮剧营业性演出团体、潮剧社会组织、潮剧保护单位和潮剧代表性传承人的合法权益，
行动合法性核对
-/
def check_6261a15caed8_17 : Rule := ⟨"市、县（区）人民政府文化和旅游、市场监管、知识产权保护等主管部门", .lawful, "依法", "保障潮剧营业性演出团体、潮剧社会组织、潮剧保护单位和潮剧代表性传承人的合法权益"⟩
theorem rule_6261a15caed8_17 (e : Evidence) :
    review check_6261a15caed8_17 e = .met ↔ fulfilled check_6261a15caed8_17 e :=
  met_iff check_6261a15caed8_17 e
example : tests check_6261a15caed8_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第五条（节选）　电力设施产权人、管理人应当依法履行电力设施建设与保护的义务，
行动合法性核对
-/
def check_741c424fed92_5 : Rule := ⟨"电力设施产权人、管理人", .lawful, "依法", "履行电力设施建设与保护的义务"⟩
theorem rule_741c424fed92_5 (e : Evidence) :
    review check_741c424fed92_5 e = .met ↔ fulfilled check_741c424fed92_5 e :=
  met_iff check_741c424fed92_5 e
example : tests check_741c424fed92_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第十三条（节选）　新建架空电力线路需要砍伐树木的，电力设施建设单位应当依法办理砍伐手续，
行动合法性核对
-/
def check_741c424fed92_13 : Rule := ⟨"新建架空电力线路需要砍伐树木的，电力设施建设单位", .lawful, "依法", "办理砍伐手续"⟩
theorem rule_741c424fed92_13 (e : Evidence) :
    review check_741c424fed92_13 e = .met ↔ fulfilled check_741c424fed92_13 e :=
  met_iff check_741c424fed92_13 e
example : tests check_741c424fed92_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第二十二条（节选）　电力设施产权人、管理人应当切实加强对电力设施保护的宣传，
办理程度核对
-/
def check_741c424fed92_22 : Rule := ⟨"电力设施产权人、管理人", .quality, "切实", "加强对电力设施保护的宣传"⟩
theorem rule_741c424fed92_22 (e : Evidence) :
    review check_741c424fed92_22 e = .met ↔ fulfilled check_741c424fed92_22 e :=
  met_iff check_741c424fed92_22 e
example : tests check_741c424fed92_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第三十一条（节选）　建设河岸生态景观，应当依法履行河道管理范围内建设项目审批手续。
行动合法性核对
-/
def check_2c098f55f5e7_31 : Rule := ⟨"建设河岸生态景观，", .lawful, "依法", "履行河道管理范围内建设项目审批手续"⟩
theorem rule_2c098f55f5e7_31 (e : Evidence) :
    review check_2c098f55f5e7_31 e = .met ↔ fulfilled check_2c098f55f5e7_31 e :=
  met_iff check_2c098f55f5e7_31 e
example : tests check_2c098f55f5e7_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第三十九条（节选）　建设河岸生态景观，应当依法履行河道管理范围内建设项目审批手续。
行动合法性核对
-/
def check_e2c06bf84c40_39 : Rule := ⟨"建设河岸生态景观，", .lawful, "依法", "履行河道管理范围内建设项目审批手续"⟩
theorem rule_e2c06bf84c40_39 (e : Evidence) :
    review check_e2c06bf84c40_39 e = .met ↔ fulfilled check_e2c06bf84c40_39 e :=
  met_iff check_e2c06bf84c40_39 e
example : tests check_e2c06bf84c40_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
