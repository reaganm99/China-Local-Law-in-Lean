import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第六条（节选）　住房公积金管理实行管委会决策、管理中心运作、银行专户存储、财政监督的原则。
多项原则分项复核
-/
def check_f9e05c0efb2a_6 : Rule :=
  ⟨"住房公积金管理", "实行", "管委会决策", "管理中心运作", ["银行专户存储", "财政监督"]⟩
theorem rule_f9e05c0efb2a_6 (e : Evidence) :
    review check_f9e05c0efb2a_6 e = .met ↔ confirmed check_f9e05c0efb2a_6 e :=
  met_iff check_f9e05c0efb2a_6 e
example : tests check_f9e05c0efb2a_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第四条（节选）　军山湖保护遵循统一规划、保护优先、合理利用、可持续发展的原则。
多项原则分项复核
-/
def check_ec0337586ab5_4 : Rule :=
  ⟨"军山湖保护", "遵循", "统一规划", "保护优先", ["合理利用", "可持续发展"]⟩
theorem rule_ec0337586ab5_4 (e : Evidence) :
    review check_ec0337586ab5_4 e = .met ↔ confirmed check_ec0337586ab5_4 e :=
  met_iff check_ec0337586ab5_4 e
example : tests check_ec0337586ab5_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第六条（节选）　建筑垃圾处置实行减量化、资源化、无害化和谁产生、谁承担处置责任的原则。
多项原则分项复核
-/
def check_d6e0ab594e11_6 : Rule :=
  ⟨"建筑垃圾处置", "实行", "减量化", "资源化", ["无害化和谁产生", "谁承担处置责任"]⟩
theorem rule_d6e0ab594e11_6 (e : Evidence) :
    review check_d6e0ab594e11_6 e = .met ↔ confirmed check_d6e0ab594e11_6 e :=
  met_iff check_d6e0ab594e11_6 e
example : tests check_d6e0ab594e11_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第三条（节选）　本市发展数字经济遵循政府引导、市场主导、创新应用、普惠共享、系统协调、安全有序的原则。
多项原则分项复核
-/
def check_807617607413_3 : Rule :=
  ⟨"本市发展数字经济", "遵循", "政府引导", "市场主导", ["创新应用", "普惠共享", "系统协调", "安全有序"]⟩
theorem rule_807617607413_3 (e : Evidence) :
    review check_807617607413_3 e = .met ↔ confirmed check_807617607413_3 e :=
  met_iff check_807617607413_3 e
example : tests check_807617607413_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第六条（节选）　科学技术投入应当坚持科学论证、优化投向、支持重点、注重效益和专款专用的原则。
多项原则分项复核
-/
def check_6314b74d9d4b_6 : Rule :=
  ⟨"科学技术投入应当", "坚持", "科学论证", "优化投向", ["支持重点", "注重效益和专款专用"]⟩
theorem rule_6314b74d9d4b_6 (e : Evidence) :
    review check_6314b74d9d4b_6 e = .met ↔ confirmed check_6314b74d9d4b_6 e :=
  met_iff check_6314b74d9d4b_6 e
example : tests check_6314b74d9d4b_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
