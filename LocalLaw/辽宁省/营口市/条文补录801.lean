import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第七十三条（节选）　法制工作委员会负责起草、收集整理报请批准地方性法规的书面报告、地方性法规文本、说明和法律法规依据等有关资料。
直接负责事项
-/
def check_0bcc604ae9f4_73 : Rule := ⟨.direct, "法制工作委员会", "起草、收集整理报请批准地方性法规的书面报告、地方性法规文本、说明和法律法规依据等有关资料"⟩
theorem rule_0bcc604ae9f4_73 (x : Record) :
    assess check_0bcc604ae9f4_73 x = .missing ↔
      x.inScope check_0bcc604ae9f4_73.office check_0bcc604ae9f4_73.matter = .yes ∧
      allocation check_0bcc604ae9f4_73 x = .yes ∧ x.performed check_0bcc604ae9f4_73.office check_0bcc604ae9f4_73.matter = .no :=
  missing_iff _ _
example : tests check_0bcc604ae9f4_73 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第四条（节选）　市和县（市）区城市供水行政主管部门负责本行政区域内城市供水用水的监督管理工作。
直接负责事项
-/
def check_32a51c9df1f8_4 : Rule := ⟨.direct, "市和县（市）区城市供水行政主管部门", "本行政区域内城市供水用水的监督管理工作"⟩
theorem rule_32a51c9df1f8_4 (x : Record) :
    assess check_32a51c9df1f8_4 x = .missing ↔
      x.inScope check_32a51c9df1f8_4.office check_32a51c9df1f8_4.matter = .yes ∧
      allocation check_32a51c9df1f8_4 x = .yes ∧ x.performed check_32a51c9df1f8_4.office check_32a51c9df1f8_4.matter = .no :=
  missing_iff _ _
example : tests check_32a51c9df1f8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第四条（节选）　发展改革、营商环境、自然资源、财政、民政、人力资源和社会保障、生态环境、市场监督管理、城市管理综合行政执法等部门应当按照各自职责，做好供热相关工作。
职责分工事项
-/
def check_1c75d3640d9e_4 : Rule := ⟨.allocated, "发展改革、营商环境、自然资源、财政、民政、人力资源和社会保障、生态环境、市场监督管理、城市管理综合行政执法等部门", "做好供热相关工作"⟩
theorem rule_1c75d3640d9e_4 (x : Record) :
    assess check_1c75d3640d9e_4 x = .missing ↔
      x.inScope check_1c75d3640d9e_4.office check_1c75d3640d9e_4.matter = .yes ∧
      allocation check_1c75d3640d9e_4 x = .yes ∧ x.performed check_1c75d3640d9e_4.office check_1c75d3640d9e_4.matter = .no :=
  missing_iff _ _
example : tests check_1c75d3640d9e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第六条（节选）　市和县（市）区商务主管部门负责本行政区域内家政服务业监督管理工作。
直接负责事项
-/
def check_fe5edb0236a4_6 : Rule := ⟨.direct, "市和县（市）区商务主管部门", "本行政区域内家政服务业监督管理工作"⟩
theorem rule_fe5edb0236a4_6 (x : Record) :
    assess check_fe5edb0236a4_6 x = .missing ↔
      x.inScope check_fe5edb0236a4_6.office check_fe5edb0236a4_6.matter = .yes ∧
      allocation check_fe5edb0236a4_6 x = .yes ∧ x.performed check_fe5edb0236a4_6.office check_fe5edb0236a4_6.matter = .no :=
  missing_iff _ _
example : tests check_fe5edb0236a4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第七条（节选）　市和县（市）区人民政府有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会应当按照各自职责，做好文明行为促进工作。
职责分工事项
-/
def check_1af973c245bb_7 : Rule := ⟨.allocated, "市和县（市）区人民政府有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会", "做好文明行为促进工作"⟩
theorem rule_1af973c245bb_7 (x : Record) :
    assess check_1af973c245bb_7 x = .missing ↔
      x.inScope check_1af973c245bb_7.office check_1af973c245bb_7.matter = .yes ∧
      allocation check_1af973c245bb_7 x = .yes ∧ x.performed check_1af973c245bb_7.office check_1af973c245bb_7.matter = .no :=
  missing_iff _ _
example : tests check_1af973c245bb_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第四条（节选）　市、县（市）区气象主管机构负责本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御工作的管理、服务及监督。
直接负责事项
-/
def check_ecbdbed0905e_4 : Rule := ⟨.direct, "市、县（市）区气象主管机构", "本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御工作的管理、服务及监督"⟩
theorem rule_ecbdbed0905e_4 (x : Record) :
    assess check_ecbdbed0905e_4 x = .missing ↔
      x.inScope check_ecbdbed0905e_4.office check_ecbdbed0905e_4.matter = .yes ∧
      allocation check_ecbdbed0905e_4 x = .yes ∧ x.performed check_ecbdbed0905e_4.office check_ecbdbed0905e_4.matter = .no :=
  missing_iff _ _
example : tests check_ecbdbed0905e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第五条（节选）　市住房和城乡建设行政主管部门负责本市行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_c3e7ee6c0924_5 : Rule := ⟨.direct, "市住房和城乡建设行政主管部门", "本市行政区域内物业管理活动的监督管理工作"⟩
theorem rule_c3e7ee6c0924_5 (x : Record) :
    assess check_c3e7ee6c0924_5 x = .missing ↔
      x.inScope check_c3e7ee6c0924_5.office check_c3e7ee6c0924_5.matter = .yes ∧
      allocation check_c3e7ee6c0924_5 x = .yes ∧ x.performed check_c3e7ee6c0924_5.office check_c3e7ee6c0924_5.matter = .no :=
  missing_iff _ _
example : tests check_c3e7ee6c0924_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第五条（节选）　市国有资产管理部门负责明确经营机构开展辽河老街历史文化街区的保护开发、招商引资、文化交流、经营管理等日常工作。
直接负责事项
-/
def check_02d0249ae2b0_5 : Rule := ⟨.direct, "市国有资产管理部门", "明确经营机构开展辽河老街历史文化街区的保护开发、招商引资、文化交流、经营管理等日常工作"⟩
theorem rule_02d0249ae2b0_5 (x : Record) :
    assess check_02d0249ae2b0_5 x = .missing ↔
      x.inScope check_02d0249ae2b0_5.office check_02d0249ae2b0_5.matter = .yes ∧
      allocation check_02d0249ae2b0_5 x = .yes ∧ x.performed check_02d0249ae2b0_5.office check_02d0249ae2b0_5.matter = .no :=
  missing_iff _ _
example : tests check_02d0249ae2b0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第二十六条（节选）　市住房和城乡建设主管部门负责对户外广告、招牌的设置进行监督管理。
直接负责事项
-/
def check_02d0249ae2b0_26 : Rule := ⟨.direct, "市住房和城乡建设主管部门", "对户外广告、招牌的设置进行监督管理"⟩
theorem rule_02d0249ae2b0_26 (x : Record) :
    assess check_02d0249ae2b0_26 x = .missing ↔
      x.inScope check_02d0249ae2b0_26.office check_02d0249ae2b0_26.matter = .yes ∧
      allocation check_02d0249ae2b0_26 x = .yes ∧ x.performed check_02d0249ae2b0_26.office check_02d0249ae2b0_26.matter = .no :=
  missing_iff _ _
example : tests check_02d0249ae2b0_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
