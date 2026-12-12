import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第三条（节选）　养老服务应当坚持政府主导、社会参与、家庭尽责，遵循统筹发展、保障基本、市场运作、普惠多样的原则。
多项原则分项复核
-/
def check_0fd56186d8c8_3 : Rule :=
  ⟨"养老服务应当坚持政府主导、社会参与、家庭尽责，", "遵循", "统筹发展", "保障基本", ["市场运作", "普惠多样"]⟩
theorem rule_0fd56186d8c8_3 (e : Evidence) :
    review check_0fd56186d8c8_3 e = .met ↔ confirmed check_0fd56186d8c8_3 e :=
  met_iff check_0fd56186d8c8_3 e
example : tests check_0fd56186d8c8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第五十一条（节选）　省人民代表大会及其常务委员会根据海南自由贸易港法的规定，遵循宪法规定和法律、行政法规的基本原则，
并列原则分项复核
-/
def check_f96c7ddec92d_51 : Rule :=
  ⟨"省人民代表大会及其常务委员会根据海南自由贸易港法的规定，", "遵循", "宪法规定和法律", "行政法规的基本", []⟩
theorem rule_f96c7ddec92d_51 (e : Evidence) :
    review check_f96c7ddec92d_51 e = .met ↔ confirmed check_f96c7ddec92d_51 e :=
  met_iff check_f96c7ddec92d_51 e
example : tests check_f96c7ddec92d_51 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第三条（节选）　预算审查监督应当坚持中国共产党的领导，坚持全过程人民民主，坚持充分发挥人大代表作用，坚持依法实施、全面覆盖、聚焦重点、注重实效的原则。
多项原则分项复核
-/
def check_3becb9c2f46d_3 : Rule :=
  ⟨"预算审查监督应当坚持中国共产党的领导，坚持全过程人民民主，坚持充分发挥人大代表作用，", "坚持", "依法实施", "全面覆盖", ["聚焦重点", "注重实效"]⟩
theorem rule_3becb9c2f46d_3 (e : Evidence) :
    review check_3becb9c2f46d_3 e = .met ↔ confirmed check_3becb9c2f46d_3 e :=
  met_iff check_3becb9c2f46d_3 e
example : tests check_3becb9c2f46d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第四条（节选）　县级以上人大常委会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，按照有件必备、有备必审、有错必纠的原则，
多项原则分项复核
-/
def check_df5c3177541b_4 : Rule :=
  ⟨"县级以上人大常委会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，", "按照", "有件必备", "有备必审", ["有错必纠"]⟩
theorem rule_df5c3177541b_4 (e : Evidence) :
    review check_df5c3177541b_4 e = .met ↔ confirmed check_df5c3177541b_4 e :=
  met_iff check_df5c3177541b_4 e
example : tests check_df5c3177541b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第四条（节选）　确定土地权属和调查处理土地权属争议工作，应当坚持公平、公正和公开原则，
并列原则分项复核
-/
def check_21ef2179a007_4 : Rule :=
  ⟨"确定土地权属和调查处理土地权属争议工作，应当", "坚持", "公平", "公正和公开", []⟩
theorem rule_21ef2179a007_4 (e : Evidence) :
    review check_21ef2179a007_4 e = .met ↔ confirmed check_21ef2179a007_4 e :=
  met_iff check_21ef2179a007_4 e
example : tests check_21ef2179a007_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第八条（节选）　任何单位或者个人采集、开发和利用数据应当遵守法律法规规定，遵循合法、正当、必要的原则，
多项原则分项复核
-/
def check_9693e8ff41f2_8 : Rule :=
  ⟨"任何单位或者个人采集、开发和利用数据应当遵守法律法规规定，", "遵循", "合法", "正当", ["必要"]⟩
theorem rule_9693e8ff41f2_8 (e : Evidence) :
    review check_9693e8ff41f2_8 e = .met ↔ confirmed check_9693e8ff41f2_8 e :=
  met_iff check_9693e8ff41f2_8 e
example : tests check_9693e8ff41f2_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第四十条（节选）　数据交易应当遵循自愿、公平和诚实信用原则，
并列原则分项复核
-/
def check_9693e8ff41f2_40 : Rule :=
  ⟨"数据交易应当", "遵循", "自愿", "公平和诚实信用", []⟩
theorem rule_9693e8ff41f2_40 (e : Evidence) :
    review check_9693e8ff41f2_40 e = .met ↔ confirmed check_9693e8ff41f2_40 e :=
  met_iff check_9693e8ff41f2_40 e
example : tests check_9693e8ff41f2_40 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第二十六条（节选）　出让旅游景区经营权，依照国家和本省有关规定应当报经有关部门批准的，遵循公开、公平、公正和诚实信用的原则，
多项原则分项复核
-/
def check_1b2cdf90fd3b_26 : Rule :=
  ⟨"出让旅游景区经营权，依照国家和本省有关规定应当报经有关部门批准的，", "遵循", "公开", "公平", ["公正和诚实信用"]⟩
theorem rule_1b2cdf90fd3b_26 (e : Evidence) :
    review check_1b2cdf90fd3b_26 e = .met ↔ confirmed check_1b2cdf90fd3b_26 e :=
  met_iff check_1b2cdf90fd3b_26 e
example : tests check_1b2cdf90fd3b_26 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第三条（节选）　水污染防治应当坚持预防为主、防治结合、综合治理的原则，
多项原则分项复核
-/
def check_92329498e39f_3 : Rule :=
  ⟨"水污染防治应当", "坚持", "预防为主", "防治结合", ["综合治理"]⟩
theorem rule_92329498e39f_3 (e : Evidence) :
    review check_92329498e39f_3 e = .met ↔ confirmed check_92329498e39f_3 e :=
  met_iff check_92329498e39f_3 e
example : tests check_92329498e39f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
