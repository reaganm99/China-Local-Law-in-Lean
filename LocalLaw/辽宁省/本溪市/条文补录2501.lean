import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第五条（节选）　中小企业应当严格履行法定义务，
办理程度核对
-/
def check_3f46e00aabba_5 : Rule := ⟨"中小企业", .quality, "严格", "履行法定义务"⟩
theorem rule_3f46e00aabba_5 (e : Evidence) :
    review check_3f46e00aabba_5 e = .met ↔ fulfilled check_3f46e00aabba_5 e :=
  met_iff check_3f46e00aabba_5 e
example : tests check_3f46e00aabba_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第三条（节选）　市人民政府各相关部门及有关单位应当按照各自职责做好供热管理工作。
行动与明示依据核对
-/
def check_d01c37a854c2_3 : Rule := ⟨"市人民政府各相关部门及有关单位", .reference, "按照各自职责", "做好供热管理工作"⟩
theorem rule_d01c37a854c2_3 (e : Evidence) :
    review check_d01c37a854c2_3 e = .met ↔ fulfilled check_d01c37a854c2_3 e :=
  met_iff check_d01c37a854c2_3 e
example : tests check_d01c37a854c2_3 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第二十八条（节选）　公有房屋承租人必须严格履行租约规定，
办理程度核对
-/
def check_20d1ccc376ad_28 : Rule := ⟨"公有房屋承租人", .quality, "严格", "履行租约规定"⟩
theorem rule_20d1ccc376ad_28 (e : Evidence) :
    review check_20d1ccc376ad_28 e = .met ↔ fulfilled check_20d1ccc376ad_28 e :=
  met_iff check_20d1ccc376ad_28 e
example : tests check_20d1ccc376ad_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第六条（节选）　生产经营单位的工会应当依法组织职工参与本单位安全生产工作的民主管理和民主监督，
行动合法性核对
-/
def check_65ffe5cd980a_6 : Rule := ⟨"生产经营单位的工会", .lawful, "依法", "组织职工参与本单位安全生产工作的民主管理和民主监督"⟩
theorem rule_65ffe5cd980a_6 (e : Evidence) :
    review check_65ffe5cd980a_6 e = .met ↔ fulfilled check_65ffe5cd980a_6 e :=
  met_iff check_65ffe5cd980a_6 e
example : tests check_65ffe5cd980a_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第十二条（节选）　审计、财政部门应当依法对就业补助资金的使用和管理情况进行监督检查。
行动合法性核对
-/
def check_95bc22e31300_12 : Rule := ⟨"审计、财政部门", .lawful, "依法", "对就业补助资金的使用和管理情况进行监督检查"⟩
theorem rule_95bc22e31300_12 (e : Evidence) :
    review check_95bc22e31300_12 e = .met ↔ fulfilled check_95bc22e31300_12 e :=
  met_iff check_95bc22e31300_12 e
example : tests check_95bc22e31300_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第二十一条（节选）　报纸、广播、电视、网络等媒体应当积极宣传文明行为规范，
办理程度核对
-/
def check_757fea11c5aa_21 : Rule := ⟨"报纸、广播、电视、网络等媒体", .quality, "积极", "宣传文明行为规范"⟩
theorem rule_757fea11c5aa_21 (e : Evidence) :
    review check_757fea11c5aa_21 e = .met ↔ fulfilled check_757fea11c5aa_21 e :=
  met_iff check_757fea11c5aa_21 e
example : tests check_757fea11c5aa_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第十二条（节选）　采挖枫树应当依法办理相关手续。
行动合法性核对
-/
def check_3a9ad7149e42_12 : Rule := ⟨"采挖枫树", .lawful, "依法", "办理相关手续"⟩
theorem rule_3a9ad7149e42_12 (e : Evidence) :
    review check_3a9ad7149e42_12 e = .met ↔ fulfilled check_3a9ad7149e42_12 e :=
  met_iff check_3a9ad7149e42_12 e
example : tests check_3a9ad7149e42_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第二十七条（节选）　饮用水水源保护区区域所在地人民政府应当切实履行水环境保护义务，
办理程度核对
-/
def check_cc71a3922a2c_27 : Rule := ⟨"饮用水水源保护区区域所在地人民政府", .quality, "切实", "履行水环境保护义务"⟩
theorem rule_cc71a3922a2c_27 (e : Evidence) :
    review check_cc71a3922a2c_27 e = .met ↔ fulfilled check_cc71a3922a2c_27 e :=
  met_iff check_cc71a3922a2c_27 e
example : tests check_cc71a3922a2c_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第十一条（节选）　村民委员会、居民委员会应当依法采取多种形式，
行动合法性核对
-/
def check_8e2d0f0f9375_11 : Rule := ⟨"村民委员会、居民委员会", .lawful, "依法", "采取多种形式"⟩
theorem rule_8e2d0f0f9375_11 (e : Evidence) :
    review check_8e2d0f0f9375_11 e = .met ↔ fulfilled check_8e2d0f0f9375_11 e :=
  met_iff check_8e2d0f0f9375_11 e
example : tests check_8e2d0f0f9375_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第四十五条（节选）　作出涉及公众环境权益和公共利益的重大决策前，应当按照规定采取听证、论证、生态风险评估、专家咨询和社会公示等方式，
行动与明示依据核对
-/
def check_bc8565d3c73d_45 : Rule := ⟨"作出涉及公众环境权益和公共利益的重大决策前，", .reference, "按照规定", "采取听证、论证、生态风险评估、专家咨询和社会公示等方式"⟩
theorem rule_bc8565d3c73d_45 (e : Evidence) :
    review check_bc8565d3c73d_45 e = .met ↔ fulfilled check_bc8565d3c73d_45 e :=
  met_iff check_bc8565d3c73d_45 e
example : tests check_bc8565d3c73d_45 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第四十六条（节选）　新闻媒体应当依法对生态文明建设活动、国家机关履行生态立市职责情况进行监督。
行动合法性核对
-/
def check_bc8565d3c73d_46 : Rule := ⟨"新闻媒体", .lawful, "依法", "对生态文明建设活动、国家机关履行生态立市职责情况进行监督"⟩
theorem rule_bc8565d3c73d_46 (e : Evidence) :
    review check_bc8565d3c73d_46 e = .met ↔ fulfilled check_bc8565d3c73d_46 e :=
  met_iff check_bc8565d3c73d_46 e
example : tests check_bc8565d3c73d_46 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第二十五条（节选）　生产经营者应当严格执行国家对限制产品过度包装的强制性标准，
办理程度核对
-/
def check_b347e2929cd9_25 : Rule := ⟨"生产经营者", .quality, "严格", "执行国家对限制产品过度包装的强制性标准"⟩
theorem rule_b347e2929cd9_25 (e : Evidence) :
    review check_b347e2929cd9_25 e = .met ↔ fulfilled check_b347e2929cd9_25 e :=
  met_iff check_b347e2929cd9_25 e
example : tests check_b347e2929cd9_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第二十六条（节选）　文化旅游和广播电视部门在制定区域旅游发展规划时应当充分考虑旅游开发项目对水源水质的影响，
办理程度核对
-/
def check_ddc9b75de941_26 : Rule := ⟨"文化旅游和广播电视部门在制定区域旅游发展规划时", .quality, "充分", "考虑旅游开发项目对水源水质的影响"⟩
theorem rule_ddc9b75de941_26 (e : Evidence) :
    review check_ddc9b75de941_26 e = .met ↔ fulfilled check_ddc9b75de941_26 e :=
  met_iff check_ddc9b75de941_26 e
example : tests check_ddc9b75de941_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
