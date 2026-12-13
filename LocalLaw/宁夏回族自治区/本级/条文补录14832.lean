import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第九条（节选）　听证机构在立法听证会举行前，应当对听证的事项进行全面的了解和研究，拟定听证方案。
指定事件之前的办理记录
-/
def check_56df9d197ce4_9 : Rule :=
  ⟨"听证机构在立法听证会举行", "应当对听证的事项进行全面的了解和研究，拟定听证方案", .before⟩
theorem rule_56df9d197ce4_9 (e : Evidence) :
    recordedInPhase check_56df9d197ce4_9 e = true ↔ e.sameCase = true ∧
    e.context check_56df9d197ce4_9.anchor = .yes ∧ e.occurrence check_56df9d197ce4_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_56df9d197ce4_9.mode e = true :=
  timing_iff check_56df9d197ce4_9 e
example : tests check_56df9d197ce4_9 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第二十一条（节选）　陈述人发言和听证人询问结束后，由主持人归纳分歧点，主持各方陈述人进行辩论。
指定事件之后的办理记录
-/
def check_56df9d197ce4_21 : Rule :=
  ⟨"陈述人发言和听证人询问结束", "由主持人归纳分歧点，主持各方陈述人进行辩论", .after⟩
theorem rule_56df9d197ce4_21 (e : Evidence) :
    recordedInPhase check_56df9d197ce4_21 e = true ↔ e.sameCase = true ∧
    e.context check_56df9d197ce4_21.anchor = .yes ∧ e.occurrence check_56df9d197ce4_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_56df9d197ce4_21.mode e = true :=
  timing_iff check_56df9d197ce4_21 e
example : tests check_56df9d197ce4_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第二十三条（节选）　立法听证会结束后，听证机构应当及时组织制作听证报告。
指定事件之后的办理记录
-/
def check_56df9d197ce4_23 : Rule :=
  ⟨"立法听证会结束", "听证机构应当及时组织制作听证报告", .after⟩
theorem rule_56df9d197ce4_23 (e : Evidence) :
    recordedInPhase check_56df9d197ce4_23 e = true ↔ e.sameCase = true ∧
    e.context check_56df9d197ce4_23.anchor = .yes ∧ e.occurrence check_56df9d197ce4_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_56df9d197ce4_23.mode e = true :=
  timing_iff check_56df9d197ce4_23 e
example : tests check_56df9d197ce4_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第二十八条（节选）　开办面向社会非学历教育的中医班，须经自治区中医管理部门审核同意后，方可按照有关规定办理其他审批手续。
指定事件之后的办理记录
-/
def check_b10012f1c9bd_28 : Rule :=
  ⟨"开办面向社会非学历教育的中医班，须经自治区中医管理部门审核同意", "方可按照有关规定办理其他审批手续", .after⟩
theorem rule_b10012f1c9bd_28 (e : Evidence) :
    recordedInPhase check_b10012f1c9bd_28 e = true ↔ e.sameCase = true ∧
    e.context check_b10012f1c9bd_28.anchor = .yes ∧ e.occurrence check_b10012f1c9bd_28.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b10012f1c9bd_28.mode e = true :=
  timing_iff check_b10012f1c9bd_28 e
example : tests check_b10012f1c9bd_28 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第十三条（节选）　企业标准经企业法定代表人或其授权的主管负责人批准、发布实施后，应当按规定持标准文本和有关材料，向有关行政主管部门和标准化行政主管部门备案。
指定事件之后的办理记录
-/
def check_f50ca03f939c_13 : Rule :=
  ⟨"企业标准经企业法定代表人或其授权的主管负责人批准、发布实施", "应当按规定持标准文本和有关材料，向有关行政主管部门和标准化行政主管部门备案", .after⟩
theorem rule_f50ca03f939c_13 (e : Evidence) :
    recordedInPhase check_f50ca03f939c_13 e = true ↔ e.sameCase = true ∧
    e.context check_f50ca03f939c_13.anchor = .yes ∧ e.occurrence check_f50ca03f939c_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f50ca03f939c_13.mode e = true :=
  timing_iff check_f50ca03f939c_13 e
example : tests check_f50ca03f939c_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第二十三条（节选）　技术合同经认定登记后，有关部门应当按国家和自治区的有关规定，对当事人在信贷、税收等方面予以优惠。
指定事件之后的办理记录
-/
def check_3a00ab540ea8_23 : Rule :=
  ⟨"技术合同经认定登记", "有关部门应当按国家和自治区的有关规定，对当事人在信贷、税收等方面予以优惠", .after⟩
theorem rule_3a00ab540ea8_23 (e : Evidence) :
    recordedInPhase check_3a00ab540ea8_23 e = true ↔ e.sameCase = true ∧
    e.context check_3a00ab540ea8_23.anchor = .yes ∧ e.occurrence check_3a00ab540ea8_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3a00ab540ea8_23.mode e = true :=
  timing_iff check_3a00ab540ea8_23 e
example : tests check_3a00ab540ea8_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第七十一条（节选）　身份核实后，按照实际身份、年龄重新计算。
指定事件之后的办理记录
-/
def check_50e39f718b2e_71 : Rule :=
  ⟨"身份核实", "按照实际身份、年龄重新计算", .after⟩
theorem rule_50e39f718b2e_71 (e : Evidence) :
    recordedInPhase check_50e39f718b2e_71 e = true ↔ e.sameCase = true ∧
    e.context check_50e39f718b2e_71.anchor = .yes ∧ e.occurrence check_50e39f718b2e_71.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_50e39f718b2e_71.mode e = true :=
  timing_iff check_50e39f718b2e_71 e
example : tests check_50e39f718b2e_71 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
