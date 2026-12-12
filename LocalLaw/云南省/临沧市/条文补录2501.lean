import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第十一条（节选）　有关委员会应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_fa6f03e0910b_11 : Rule := ⟨"有关委员会", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_fa6f03e0910b_11 (e : Evidence) :
    review check_fa6f03e0910b_11 e = .met ↔ fulfilled check_fa6f03e0910b_11 e :=
  met_iff check_fa6f03e0910b_11 e
example : tests check_fa6f03e0910b_11 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第十三条（节选）　南汀河流域资源保护和开发利用应当优先考虑自然资源条件、生态环境承载能力和流域生态保护的需要；
行动优先性核对
-/
def check_48c4a5102875_13 : Rule := ⟨"南汀河流域资源保护和开发利用", .priority, "优先", "考虑自然资源条件、生态环境承载能力和流域生态保护的需要"⟩
theorem rule_48c4a5102875_13 (e : Evidence) :
    review check_48c4a5102875_13 e = .met ↔ fulfilled check_48c4a5102875_13 e :=
  met_iff check_48c4a5102875_13 e
example : tests check_48c4a5102875_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第六条（节选）　市、县（区）农业农村、水务、林业和草原、交通运输等行政主管部门应当按照职责做好城乡山、水、田、林、湖、草、路的清洁管理工作，
行动与明示依据核对
-/
def check_8ddda9670c42_6 : Rule := ⟨"市、县（区）农业农村、水务、林业和草原、交通运输等行政主管部门", .reference, "按照职责", "做好城乡山、水、田、林、湖、草、路的清洁管理工作"⟩
theorem rule_8ddda9670c42_6 (e : Evidence) :
    review check_8ddda9670c42_6 e = .met ↔ fulfilled check_8ddda9670c42_6 e :=
  met_iff check_8ddda9670c42_6 e
example : tests check_8ddda9670c42_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第六条（节选）　国家机关、企业事业单位、社会团体、其他组织和个人应当积极支持、参与文明行为促进工作。
办理程度核对
-/
def check_3a5fdf284e94_6 : Rule := ⟨"国家机关、企业事业单位、社会团体、其他组织和个人", .quality, "积极", "支持、参与文明行为促进工作"⟩
theorem rule_3a5fdf284e94_6 (e : Evidence) :
    review check_3a5fdf284e94_6 e = .met ↔ fulfilled check_3a5fdf284e94_6 e :=
  met_iff check_3a5fdf284e94_6 e
example : tests check_3a5fdf284e94_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第八条（节选）　每周五为全市卫生洁净日，单位和个人应当按照规定开展爱国卫生活动。
行动与明示依据核对
-/
def check_4811a425e0f0_8 : Rule := ⟨"每周五为全市卫生洁净日，单位和个人", .reference, "按照规定", "开展爱国卫生活动"⟩
theorem rule_4811a425e0f0_8 (e : Evidence) :
    review check_4811a425e0f0_8 e = .met ↔ fulfilled check_4811a425e0f0_8 e :=
  met_iff check_4811a425e0f0_8 e
example : tests check_4811a425e0f0_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第二十条（节选）　工作场所存在职业病危害因素的用人单位应当依法落实危害监测、职业防护等防治要求，
行动合法性核对
-/
def check_4811a425e0f0_20 : Rule := ⟨"工作场所存在职业病危害因素的用人单位", .lawful, "依法", "落实危害监测、职业防护等防治要求"⟩
theorem rule_4811a425e0f0_20 (e : Evidence) :
    review check_4811a425e0f0_20 e = .met ↔ fulfilled check_4811a425e0f0_20 e :=
  met_iff check_4811a425e0f0_20 e
example : tests check_4811a425e0f0_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
