import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第二十八条（节选）　市财政对开发区的科技创新项目应予以重点扶持，开发区财政应当按规定保证科技经费的增长。
行动与明示依据核对
-/
def check_da0d7566ae59_28 : Rule := ⟨"市财政对开发区的科技创新项目应予以重点扶持，开发区财政", .reference, "按规定", "保证科技经费的增长"⟩
theorem rule_da0d7566ae59_28 (e : Evidence) :
    review check_da0d7566ae59_28 e = .met ↔ fulfilled check_da0d7566ae59_28 e :=
  met_iff check_da0d7566ae59_28 e
example : tests check_da0d7566ae59_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第二十四条（节选）　经营性的公共停车场和专用停车场经营者应当严格遵守车辆停放收费管理的规定。
办理程度核对
-/
def check_22daafd5699d_24 : Rule := ⟨"经营性的公共停车场和专用停车场经营者", .quality, "严格", "遵守车辆停放收费管理的规定"⟩
theorem rule_22daafd5699d_24 (e : Evidence) :
    review check_22daafd5699d_24 e = .met ↔ fulfilled check_22daafd5699d_24 e :=
  met_iff check_22daafd5699d_24 e
example : tests check_22daafd5699d_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第五条（节选）　市、县（市、区）旅游主管部门负责本行政区域内全域旅游的行业指导、综合协调、监督管理和公共服务等工作，其他有关部门应当按照各自职责做好促进全域旅游发展的相关工作。
行动与明示依据核对
-/
def check_3a54d505a63c_5 : Rule := ⟨"市、县（市、区）旅游主管部门负责本行政区域内全域旅游的行业指导、综合协调、监督管理和公共服务等工作，其他有关部门", .reference, "按照各自职责", "做好促进全域旅游发展的相关工作"⟩
theorem rule_3a54d505a63c_5 (e : Evidence) :
    review check_3a54d505a63c_5 e = .met ↔ fulfilled check_3a54d505a63c_5 e :=
  met_iff check_3a54d505a63c_5 e
example : tests check_3a54d505a63c_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当依法健全旅游应急救援服务体系，
行动合法性核对
-/
def check_3a54d505a63c_37 : Rule := ⟨"市、县（市、区）人民政府", .lawful, "依法", "健全旅游应急救援服务体系"⟩
theorem rule_3a54d505a63c_37 (e : Evidence) :
    review check_3a54d505a63c_37 e = .met ↔ fulfilled check_3a54d505a63c_37 e :=
  met_iff check_3a54d505a63c_37 e
example : tests check_3a54d505a63c_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第十一条（节选）　公园的设计和建设应当充分利用原有地形、地貌、水体、植被和民族、历史文化等自然、人文条件，
办理程度核对
-/
def check_53f630ee850d_11 : Rule := ⟨"公园的设计和建设", .quality, "充分", "利用原有地形、地貌、水体、植被和民族、历史文化等自然、人文条件"⟩
theorem rule_53f630ee850d_11 (e : Evidence) :
    review check_53f630ee850d_11 e = .met ↔ fulfilled check_53f630ee850d_11 e :=
  met_iff check_53f630ee850d_11 e
example : tests check_53f630ee850d_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第十八条（节选）　新建、改建、扩建公园竣工后，建设单位应当依法组织验收，
行动合法性核对
-/
def check_53f630ee850d_18 : Rule := ⟨"新建、改建、扩建公园竣工后，建设单位", .lawful, "依法", "组织验收"⟩
theorem rule_53f630ee850d_18 (e : Evidence) :
    review check_53f630ee850d_18 e = .met ↔ fulfilled check_53f630ee850d_18 e :=
  met_iff check_53f630ee850d_18 e
example : tests check_53f630ee850d_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第二十二条（节选）　管廊应当按照标准设置安全保护区和安全控制区。
行动与明示依据核对
-/
def check_a61a62e2ed06_22 : Rule := ⟨"管廊", .reference, "按照标准", "设置安全保护区和安全控制区"⟩
theorem rule_a61a62e2ed06_22 (e : Evidence) :
    review check_a61a62e2ed06_22 e = .met ↔ fulfilled check_a61a62e2ed06_22 e :=
  met_iff check_a61a62e2ed06_22 e
example : tests check_a61a62e2ed06_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第十三条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_1cf7b48db569_13 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_1cf7b48db569_13 (e : Evidence) :
    review check_1cf7b48db569_13 e = .met ↔ fulfilled check_1cf7b48db569_13 e :=
  met_iff check_1cf7b48db569_13 e
example : tests check_1cf7b48db569_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第八条（节选）　二次供水设施工程建设应当依法接受工程质量安全监督。
行动合法性核对
-/
def check_add27807f3fc_8 : Rule := ⟨"二次供水设施工程建设", .lawful, "依法", "接受工程质量安全监督"⟩
theorem rule_add27807f3fc_8 (e : Evidence) :
    review check_add27807f3fc_8 e = .met ↔ fulfilled check_add27807f3fc_8 e :=
  met_iff check_add27807f3fc_8 e
example : tests check_add27807f3fc_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第六条（节选）　各成员单位应当根据职责分工做好爱国卫生工作。
行动与明示依据核对
-/
def check_5c3f6b84805c_6 : Rule := ⟨"各成员单位", .reference, "根据职责分工", "做好爱国卫生工作"⟩
theorem rule_5c3f6b84805c_6 (e : Evidence) :
    review check_5c3f6b84805c_6 e = .met ↔ fulfilled check_5c3f6b84805c_6 e :=
  met_iff check_5c3f6b84805c_6 e
example : tests check_5c3f6b84805c_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第六条（节选）　市、县人民政府及其有关部门组织编制交通、城乡建设等专项规划时，应当充分考虑声环境质量的要求，
办理程度核对
-/
def check_19822b9404c3_6 : Rule := ⟨"市、县人民政府及其有关部门组织编制交通、城乡建设等专项规划时，", .quality, "充分", "考虑声环境质量的要求"⟩
theorem rule_19822b9404c3_6 (e : Evidence) :
    review check_19822b9404c3_6 e = .met ↔ fulfilled check_19822b9404c3_6 e :=
  met_iff check_19822b9404c3_6 e
example : tests check_19822b9404c3_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第十九条（节选）　建设单位在工程项目发包时，应当按照国家有关技术规范给予施工单位合理的施工工期，
行动与明示依据核对
-/
def check_19822b9404c3_19 : Rule := ⟨"建设单位在工程项目发包时，", .reference, "按照国家有关技术规范", "给予施工单位合理的施工工期"⟩
theorem rule_19822b9404c3_19 (e : Evidence) :
    review check_19822b9404c3_19 e = .met ↔ fulfilled check_19822b9404c3_19 e :=
  met_iff check_19822b9404c3_19 e
example : tests check_19822b9404c3_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第二十一条（节选）　保护范围内的建设项目，应当严格遵守湿地公园及其外围保护地带的规划要求，
办理程度核对
-/
def check_c5f3aacb4d97_21 : Rule := ⟨"保护范围内的建设项目，", .quality, "严格", "遵守湿地公园及其外围保护地带的规划要求"⟩
theorem rule_c5f3aacb4d97_21 (e : Evidence) :
    review check_c5f3aacb4d97_21 e = .met ↔ fulfilled check_c5f3aacb4d97_21 e :=
  met_iff check_c5f3aacb4d97_21 e
example : tests check_c5f3aacb4d97_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第十二条（节选）　建设项目应当依法进行环境影响评价。
行动合法性核对
-/
def check_04302eb74247_12 : Rule := ⟨"建设项目", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_04302eb74247_12 (e : Evidence) :
    review check_04302eb74247_12 e = .met ↔ fulfilled check_04302eb74247_12 e :=
  met_iff check_04302eb74247_12 e
example : tests check_04302eb74247_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第二十条（节选）　在流域航行的船舶，应当按照有关规定配置符合国家规定的防污设备，
行动与明示依据核对
-/
def check_04302eb74247_20 : Rule := ⟨"在流域航行的船舶，", .reference, "按照有关规定", "配置符合国家规定的防污设备"⟩
theorem rule_04302eb74247_20 (e : Evidence) :
    review check_04302eb74247_20 e = .met ↔ fulfilled check_04302eb74247_20 e :=
  met_iff check_04302eb74247_20 e
example : tests check_04302eb74247_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第二十六条（节选）　取得横县茉莉花及其制品地理标志专用标志的使用人，应当按照地理标志产品有关标准进行种植、生产加工和经营。
行动与明示依据核对
-/
def check_849bde8cc364_26 : Rule := ⟨"取得横县茉莉花及其制品地理标志专用标志的使用人，", .reference, "按照地理标志产品有关标准", "进行种植、生产加工和经营"⟩
theorem rule_849bde8cc364_26 (e : Evidence) :
    review check_849bde8cc364_26 e = .met ↔ fulfilled check_849bde8cc364_26 e :=
  met_iff check_849bde8cc364_26 e
example : tests check_849bde8cc364_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第三十四条（节选）　使用横县茉莉花制品地理标志专用标志的产品，应当规范使用地理标志专用标志。
办理程度核对
-/
def check_849bde8cc364_34 : Rule := ⟨"使用横县茉莉花制品地理标志专用标志的产品，", .quality, "规范", "使用地理标志专用标志"⟩
theorem rule_849bde8cc364_34 (e : Evidence) :
    review check_849bde8cc364_34 e = .met ↔ fulfilled check_849bde8cc364_34 e :=
  met_iff check_849bde8cc364_34 e
example : tests check_849bde8cc364_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
