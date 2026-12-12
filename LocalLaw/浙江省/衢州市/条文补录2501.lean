import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第二十条（节选）　信安湖水资源利用在满足防洪功能的前提下，应当优先考虑城市水景观功能要求，
行动优先性核对
-/
def check_13b9d075f0b8_20 : Rule := ⟨"信安湖水资源利用在满足防洪功能的前提下，", .priority, "优先", "考虑城市水景观功能要求"⟩
theorem rule_13b9d075f0b8_20 (e : Evidence) :
    review check_13b9d075f0b8_20 e = .met ↔ fulfilled check_13b9d075f0b8_20 e :=
  met_iff check_13b9d075f0b8_20 e
example : tests check_13b9d075f0b8_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当合理设置犬只收容（留验）场所，
办理程度核对
-/
def check_19c6fb9332c4_27 : Rule := ⟨"市、县（市、区）人民政府", .quality, "合理", "设置犬只收容（留验）场所"⟩
theorem rule_19c6fb9332c4_27 (e : Evidence) :
    review check_19c6fb9332c4_27 e = .met ↔ fulfilled check_19c6fb9332c4_27 e :=
  met_iff check_19c6fb9332c4_27 e
example : tests check_19c6fb9332c4_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第二十三条（节选）　县（市、区）人民政府应当依法制定乡贤认定和鼓励乡贤回归的具体办法，
行动合法性核对
-/
def check_b7005fb61a04_23 : Rule := ⟨"县（市、区）人民政府", .lawful, "依法", "制定乡贤认定和鼓励乡贤回归的具体办法"⟩
theorem rule_b7005fb61a04_23 (e : Evidence) :
    review check_b7005fb61a04_23 e = .met ↔ fulfilled check_b7005fb61a04_23 e :=
  met_iff check_b7005fb61a04_23 e
example : tests check_b7005fb61a04_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第八条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_d830d133f043_8 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_d830d133f043_8 (e : Evidence) :
    review check_d830d133f043_8 e = .met ↔ fulfilled check_d830d133f043_8 e :=
  met_iff check_d830d133f043_8 e
example : tests check_d830d133f043_8 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当充分利用相关文化馆、博物馆、图书馆、非物质文化遗产馆、南孔书屋等公共文化设施，
办理程度核对
-/
def check_a7216d840af1_28 : Rule := ⟨"市、县（市、区）人民政府", .quality, "充分", "利用相关文化馆、博物馆、图书馆、非物质文化遗产馆、南孔书屋等公共文化设施"⟩
theorem rule_a7216d840af1_28 (e : Evidence) :
    review check_a7216d840af1_28 e = .met ↔ fulfilled check_a7216d840af1_28 e :=
  met_iff check_a7216d840af1_28 e
example : tests check_a7216d840af1_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第三十三条（节选）　历史文化街区核心保护范围内应当科学合理设置机动车、非机动车禁限行措施。
办理程度核对
-/
def check_4b0f51f78fb4_33 : Rule := ⟨"历史文化街区核心保护范围内", .quality, "科学合理", "设置机动车、非机动车禁限行措施"⟩
theorem rule_4b0f51f78fb4_33 (e : Evidence) :
    review check_4b0f51f78fb4_33 e = .met ↔ fulfilled check_4b0f51f78fb4_33 e :=
  met_iff check_4b0f51f78fb4_33 e
example : tests check_4b0f51f78fb4_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第十九条（节选）　市、县（市、区）体育主管部门应当积极引导围棋协会对围棋普及和推广活动进行组织和指导，
办理程度核对
-/
def check_1c458dddcc82_19 : Rule := ⟨"市、县（市、区）体育主管部门", .quality, "积极", "引导围棋协会对围棋普及和推广活动进行组织和指导"⟩
theorem rule_1c458dddcc82_19 (e : Evidence) :
    review check_1c458dddcc82_19 e = .met ↔ fulfilled check_1c458dddcc82_19 e :=
  met_iff check_1c458dddcc82_19 e
example : tests check_1c458dddcc82_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第七条（节选）　村（居）民应当依法配合做好基础数据、动态信息采集等城乡网格化服务管理工作。
行动合法性核对
-/
def check_5846782de0c8_7 : Rule := ⟨"村（居）民", .lawful, "依法", "配合做好基础数据、动态信息采集等城乡网格化服务管理工作"⟩
theorem rule_5846782de0c8_7 (e : Evidence) :
    review check_5846782de0c8_7 e = .met ↔ fulfilled check_5846782de0c8_7 e :=
  met_iff check_5846782de0c8_7 e
example : tests check_5846782de0c8_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第六条（节选）　国家机关、企业事业单位、社会团体、其他组织和公民应当积极支持、参与文明行为促进工作。
办理程度核对
-/
def check_96feec3a0e45_6 : Rule := ⟨"国家机关、企业事业单位、社会团体、其他组织和公民", .quality, "积极", "支持、参与文明行为促进工作"⟩
theorem rule_96feec3a0e45_6 (e : Evidence) :
    review check_96feec3a0e45_6 e = .met ↔ fulfilled check_96feec3a0e45_6 e :=
  met_iff check_96feec3a0e45_6 e
example : tests check_96feec3a0e45_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第二十二条（节选）　从事残疾人社会服务的机构应当按照助残服务规范开展服务，
行动与明示依据核对
-/
def check_fd92070b0ad0_22 : Rule := ⟨"从事残疾人社会服务的机构", .reference, "按照助残服务规范", "开展服务"⟩
theorem rule_fd92070b0ad0_22 (e : Evidence) :
    review check_fd92070b0ad0_22 e = .met ↔ fulfilled check_fd92070b0ad0_22 e :=
  met_iff check_fd92070b0ad0_22 e
example : tests check_fd92070b0ad0_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
