import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第二十条（节选）　有权提出地方性法规案的机关或者人员可以组织起草地方性法规草案。
同一记录可选事项核对
-/
def check_ef6133525b40_20 : Rule :=
  ⟨"有权提出地方性法规案的机关或者人员可以", true, .actOrganize, "起草地方性法规草案"⟩
theorem rule_ef6133525b40_20 (e : Evidence) :
    review check_ef6133525b40_20 e = .matched ↔ backed check_ef6133525b40_20 e :=
  matched_iff check_ef6133525b40_20 e
example : tests check_ef6133525b40_20 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第四十九条（节选）　市人民代表大会有关的专门委员会审议地方性法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_ef6133525b40_49 : Rule :=
  ⟨"市人民代表大会有关的专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_ef6133525b40_49 (e : Evidence) :
    review check_ef6133525b40_49 e = .matched ↔ backed check_ef6133525b40_49 e :=
  matched_iff check_ef6133525b40_49 e
example : tests check_ef6133525b40_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第八条（节选）　在本市行政区域内居住、工作、生活、学习、旅游及从事其他活动的个人，应当遵守各类文明行为规范，
同一记录办理事项核对
-/
def check_210403cce665_8 : Rule :=
  ⟨"在本市行政区域内居住、工作、生活、学习、旅游及从事其他活动的个人，应当", false, .actObserve, "各类文明行为规范"⟩
theorem rule_210403cce665_8 (e : Evidence) :
    review check_210403cce665_8 e = .matched ↔ backed check_210403cce665_8 e :=
  matched_iff check_210403cce665_8 e
example : tests check_210403cce665_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第三条（节选）　气象灾害防御应当遵循以人为本、科学防御、政府主导、部门联动、社会参与的原则。
同一记录办理事项核对
-/
def check_ed55f0012df8_3 : Rule :=
  ⟨"气象灾害防御应当", false, .actFollow, "以人为本、科学防御、政府主导、部门联动、社会参与的原则"⟩
theorem rule_ed55f0012df8_3 (e : Evidence) :
    review check_ed55f0012df8_3 e = .matched ↔ backed check_ed55f0012df8_3 e :=
  matched_iff check_ed55f0012df8_3 e
example : tests check_ed55f0012df8_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第二十六条（节选）　各类开发区、产业园区、新区及其他有条件的区域，应当开展区域性气候可行性论证和区域雷电灾害风险评估。
同一记录办理事项核对
-/
def check_ed55f0012df8_26 : Rule :=
  ⟨"各类开发区、产业园区、新区及其他有条件的区域，应当", false, .actCarryOut, "区域性气候可行性论证和区域雷电灾害风险评估"⟩
theorem rule_ed55f0012df8_26 (e : Evidence) :
    review check_ed55f0012df8_26 e = .matched ↔ backed check_ed55f0012df8_26 e :=
  matched_iff check_ed55f0012df8_26 e
example : tests check_ed55f0012df8_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第三十三条（节选）　对污染严重的畜禽养殖密集区域，市、区（县级市）人民政府应当制定综合治理方案，
同一记录办理事项核对
-/
def check_4f70fd66c3ac_33 : Rule :=
  ⟨"对污染严重的畜禽养殖密集区域，市、区（县级市）人民政府应当", false, .actMake, "综合治理方案"⟩
theorem rule_4f70fd66c3ac_33 (e : Evidence) :
    review check_4f70fd66c3ac_33 e = .matched ↔ backed check_4f70fd66c3ac_33 e :=
  matched_iff check_4f70fd66c3ac_33 e
example : tests check_4f70fd66c3ac_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第八条（节选）　市人民政府、高州市人民政府应当建立高州水库水质保护联席会议制度，
同一记录办理事项核对
-/
def check_a7ad57ee3bcb_8 : Rule :=
  ⟨"市人民政府、高州市人民政府应当", false, .actBuild, "高州水库水质保护联席会议制度"⟩
theorem rule_a7ad57ee3bcb_8 (e : Evidence) :
    review check_a7ad57ee3bcb_8 e = .matched ↔ backed check_a7ad57ee3bcb_8 e :=
  matched_iff check_a7ad57ee3bcb_8 e
example : tests check_a7ad57ee3bcb_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第二十一条（节选）　水库保护区所在镇人民政府应当设置生活垃圾收集点和转运站，
同一记录办理事项核对
-/
def check_a7ad57ee3bcb_21 : Rule :=
  ⟨"水库保护区所在镇人民政府应当", false, .actSetUp, "生活垃圾收集点和转运站"⟩
theorem rule_a7ad57ee3bcb_21 (e : Evidence) :
    review check_a7ad57ee3bcb_21 e = .matched ↔ backed check_a7ad57ee3bcb_21 e :=
  matched_iff check_a7ad57ee3bcb_21 e
example : tests check_a7ad57ee3bcb_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
