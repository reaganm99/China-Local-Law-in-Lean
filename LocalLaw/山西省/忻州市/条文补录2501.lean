import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_8c9aadab148a_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_8c9aadab148a_5 (e : Evidence) :
    review check_8c9aadab148a_5 e = .met ↔ fulfilled check_8c9aadab148a_5 e :=
  met_iff check_8c9aadab148a_5 e
example : tests check_8c9aadab148a_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第二十五条（节选）　拟任命人员应当按照规定参加由常务委员会组织的任前法律知识考试。
行动与明示依据核对
-/
def check_8c9aadab148a_25 : Rule := ⟨"拟任命人员", .reference, "按照规定", "参加由常务委员会组织的任前法律知识考试"⟩
theorem rule_8c9aadab148a_25 (e : Evidence) :
    review check_8c9aadab148a_25 e = .met ↔ fulfilled check_8c9aadab148a_25 e :=
  met_iff check_8c9aadab148a_25 e
example : tests check_8c9aadab148a_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第四十七条（节选）　常务委员会组成人员应当认真审议各项议案和报告，
办理程度核对
-/
def check_8c9aadab148a_47 : Rule := ⟨"常务委员会组成人员", .quality, "认真", "审议各项议案和报告"⟩
theorem rule_8c9aadab148a_47 (e : Evidence) :
    review check_8c9aadab148a_47 e = .met ↔ fulfilled check_8c9aadab148a_47 e :=
  met_iff check_8c9aadab148a_47 e
example : tests check_8c9aadab148a_47 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第五条（节选）　市人民代表大会代表（以下简称代表）应当依法行使代表职务，
行动合法性核对
-/
def check_7984eee300de_5 : Rule := ⟨"市人民代表大会代表（以下简称代表）", .lawful, "依法", "行使代表职务"⟩
theorem rule_7984eee300de_5 (e : Evidence) :
    review check_7984eee300de_5 e = .met ↔ fulfilled check_7984eee300de_5 e :=
  met_iff check_7984eee300de_5 e
example : tests check_7984eee300de_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第十条（节选）　代表大会举行会议应当合理安排会期、议程和日程，
办理程度核对
-/
def check_7984eee300de_10 : Rule := ⟨"代表大会举行会议", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_7984eee300de_10 (e : Evidence) :
    review check_7984eee300de_10 e = .met ↔ fulfilled check_7984eee300de_10 e :=
  met_iff check_7984eee300de_10 e
example : tests check_7984eee300de_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第五条（节选）　县（市、区）人民政府应当依法组织编制乡（镇）国土空间规划和村庄规划。
行动合法性核对
-/
def check_43854c23a3e5_5 : Rule := ⟨"县（市、区）人民政府", .lawful, "依法", "组织编制乡（镇）国土空间规划和村庄规划"⟩
theorem rule_43854c23a3e5_5 (e : Evidence) :
    review check_43854c23a3e5_5 e = .met ↔ fulfilled check_43854c23a3e5_5 e :=
  met_iff check_43854c23a3e5_5 e
example : tests check_43854c23a3e5_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第七条（节选）　村民新建住宅应当优先使用原有宅基地和村内空闲地，
行动优先性核对
-/
def check_43854c23a3e5_7 : Rule := ⟨"村民新建住宅", .priority, "优先", "使用原有宅基地和村内空闲地"⟩
theorem rule_43854c23a3e5_7 (e : Evidence) :
    review check_43854c23a3e5_7 e = .met ↔ fulfilled check_43854c23a3e5_7 e :=
  met_iff check_43854c23a3e5_7 e
example : tests check_43854c23a3e5_7 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第十七条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当提前参与有关法规草案的起草工作。
行动时效性核对
-/
def check_d7404f1a78c8_17 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .timing, "提前", "参与有关法规草案的起草工作"⟩
theorem rule_d7404f1a78c8_17 (e : Evidence) :
    review check_d7404f1a78c8_17 e = .met ↔ fulfilled check_d7404f1a78c8_17 e :=
  met_iff check_d7404f1a78c8_17 e
example : tests check_d7404f1a78c8_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第二十条（节选）　开发利用地热水资源应当依法缴纳有关税费。
行动合法性核对
-/
def check_dd9d1d476297_20 : Rule := ⟨"开发利用地热水资源", .lawful, "依法", "缴纳有关税费"⟩
theorem rule_dd9d1d476297_20 (e : Evidence) :
    review check_dd9d1d476297_20 e = .met ↔ fulfilled check_dd9d1d476297_20 e :=
  met_iff check_dd9d1d476297_20 e
example : tests check_dd9d1d476297_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第二十二条（节选）　市、县（市、区）人民政府商务、人力资源和社会保障、市场监督管理等有关部门应当依据各自职责受理家政服务消费者、家政服务人员投诉举报，
行动与明示依据核对
-/
def check_bbe16b5affee_22 : Rule := ⟨"市、县（市、区）人民政府商务、人力资源和社会保障、市场监督管理等有关部门", .reference, "依据各自职责", "受理家政服务消费者、家政服务人员投诉举报"⟩
theorem rule_bbe16b5affee_22 (e : Evidence) :
    review check_bbe16b5affee_22 e = .met ↔ fulfilled check_bbe16b5affee_22 e :=
  met_iff check_bbe16b5affee_22 e
example : tests check_bbe16b5affee_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第八条（节选）　市、县(市、区)人民政府及其相关部门应当严格执行耕地保护制度，
办理程度核对
-/
def check_f9ee8a9e03da_8 : Rule := ⟨"市、县(市、区)人民政府及其相关部门", .quality, "严格", "执行耕地保护制度"⟩
theorem rule_f9ee8a9e03da_8 (e : Evidence) :
    review check_f9ee8a9e03da_8 e = .met ↔ fulfilled check_f9ee8a9e03da_8 e :=
  met_iff check_f9ee8a9e03da_8 e
example : tests check_f9ee8a9e03da_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当科学编制城市机动车停车场专项规划，
办理程度核对
-/
def check_e15bc0ea569d_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .quality, "科学", "编制城市机动车停车场专项规划"⟩
theorem rule_e15bc0ea569d_8 (e : Evidence) :
    review check_e15bc0ea569d_8 e = .met ↔ fulfilled check_e15bc0ea569d_8 e :=
  met_iff check_e15bc0ea569d_8 e
example : tests check_e15bc0ea569d_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第二十条（节选）　停车场经营者应当依法加强安全管理与便民服务，
行动合法性核对
-/
def check_e15bc0ea569d_20 : Rule := ⟨"停车场经营者", .lawful, "依法", "加强安全管理与便民服务"⟩
theorem rule_e15bc0ea569d_20 (e : Evidence) :
    review check_e15bc0ea569d_20 e = .met ↔ fulfilled check_e15bc0ea569d_20 e :=
  met_iff check_e15bc0ea569d_20 e
example : tests check_e15bc0ea569d_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第十条（节选）　市、县（市、区）人民政府应当严格实行区域用水总量和强度控制，
办理程度核对
-/
def check_7661bf7ace8c_10 : Rule := ⟨"市、县（市、区）人民政府", .quality, "严格", "实行区域用水总量和强度控制"⟩
theorem rule_7661bf7ace8c_10 (e : Evidence) :
    review check_7661bf7ace8c_10 e = .met ↔ fulfilled check_7661bf7ace8c_10 e :=
  met_iff check_7661bf7ace8c_10 e
example : tests check_7661bf7ace8c_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第二十条（节选）　已建成的园区，应当逐步开展以节水为重点内容的转型升级和循环化改造，
办理程度核对
-/
def check_7661bf7ace8c_20 : Rule := ⟨"已建成的园区，", .quality, "逐步", "开展以节水为重点内容的转型升级和循环化改造"⟩
theorem rule_7661bf7ace8c_20 (e : Evidence) :
    review check_7661bf7ace8c_20 e = .met ↔ fulfilled check_7661bf7ace8c_20 e :=
  met_iff check_7661bf7ace8c_20 e
example : tests check_7661bf7ace8c_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第二十三条（节选）　再生水输配管网覆盖区域内的工业企业，应当优先使用符合用水水质要求的再生水。
行动优先性核对
-/
def check_7661bf7ace8c_23 : Rule := ⟨"再生水输配管网覆盖区域内的工业企业，", .priority, "优先", "使用符合用水水质要求的再生水"⟩
theorem rule_7661bf7ace8c_23 (e : Evidence) :
    review check_7661bf7ace8c_23 e = .met ↔ fulfilled check_7661bf7ace8c_23 e :=
  met_iff check_7661bf7ace8c_23 e
example : tests check_7661bf7ace8c_23 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第二十四条（节选）　园林绿化、环境卫生、建筑施工应当优先使用雨水和符合水质要求的再生水。
行动优先性核对
-/
def check_7661bf7ace8c_24 : Rule := ⟨"园林绿化、环境卫生、建筑施工", .priority, "优先", "使用雨水和符合水质要求的再生水"⟩
theorem rule_7661bf7ace8c_24 (e : Evidence) :
    review check_7661bf7ace8c_24 e = .met ↔ fulfilled check_7661bf7ace8c_24 e :=
  met_iff check_7661bf7ace8c_24 e
example : tests check_7661bf7ace8c_24 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
