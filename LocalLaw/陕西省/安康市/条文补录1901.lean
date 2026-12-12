import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第二十八条（节选）　鼓励科技、工业、农业农村、文化等领域的行业协会、学会等社会组织建立中小学校、家庭与会员之间的合作机制，提供劳动教育咨询与服务。
政策表述与事项
-/
def check_5861900f2674_28 : Rule := ⟨"", [.encourage], .none, "科技、工业、农业农村、文化等领域的行业协会、学会等社会组织建立中小学校、家庭与会员之间的合作机制，提供劳动教育咨询与服务"⟩
theorem rule_5861900f2674_28 (e : Evidence) (cs : List Claim) :
    review check_5861900f2674_28 e cs = .matchesText ↔ applies check_5861900f2674_28 e cs :=
  matches_iff check_5861900f2674_28 e cs
example : tests check_5861900f2674_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第三十条（节选）　鼓励和支持具备条件的企业事业单位、社会组织建立中小学劳动教育实践基地，为中小学校和学生提供劳动教育服务。
政策表述与资格
-/
def check_5861900f2674_30 : Rule := ⟨"", [.encourage, .support], .qualification "具备条件的", "企业事业单位、社会组织建立中小学劳动教育实践基地，为中小学校和学生提供劳动教育服务"⟩
theorem rule_5861900f2674_30 (e : Evidence) (cs : List Claim) :
    review check_5861900f2674_30 e cs = .matchesText ↔ applies check_5861900f2674_30 e cs :=
  matches_iff check_5861900f2674_30 e cs
example : tests check_5861900f2674_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第十二条（节选）　鼓励自然人、法人和非法人组织通过捐赠、资助、提供技术或者志愿服务等方式，参与历史文化街区保护。
政策表述与事项
-/
def check_32044757cabb_12 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织通过捐赠、资助、提供技术或者志愿服务等方式，参与历史文化街区保护"⟩
theorem rule_32044757cabb_12 (e : Evidence) (cs : List Claim) :
    review check_32044757cabb_12 e cs = .matchesText ↔ applies check_32044757cabb_12 e cs :=
  matches_iff check_32044757cabb_12 e cs
example : tests check_32044757cabb_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第十八条（节选）　鼓励家庭自觉传承优良家风家教家训，培养家庭成员勤俭节约、健康饮食的生活习惯。
政策表述与事项
-/
def check_c455d5cc0af8_18 : Rule := ⟨"", [.encourage], .none, "家庭自觉传承优良家风家教家训，培养家庭成员勤俭节约、健康饮食的生活习惯"⟩
theorem rule_c455d5cc0af8_18 (e : Evidence) (cs : List Claim) :
    review check_c455d5cc0af8_18 e cs = .matchesText ↔ applies check_c455d5cc0af8_18 e cs :=
  matches_iff check_c455d5cc0af8_18 e cs
example : tests check_c455d5cc0af8_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第十八条（节选）　鼓励采取特许经营、政府购买服务等多种形式，吸引社会资金参与投资、建设和运营城市排水与污水处理设施。
政策表述与事项
-/
def check_9aef9bf942a0_18 : Rule := ⟨"", [.encourage], .none, "采取特许经营、政府购买服务等多种形式，吸引社会资金参与投资、建设和运营城市排水与污水处理设施"⟩
theorem rule_9aef9bf942a0_18 (e : Evidence) (cs : List Claim) :
    review check_9aef9bf942a0_18 e cs = .matchesText ↔ applies check_9aef9bf942a0_18 e cs :=
  matches_iff check_9aef9bf942a0_18 e cs
example : tests check_9aef9bf942a0_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第二十六条（节选）　倡导超市、商场等公共场所的管理者或者经营者为犬只提供临时寄存服务。
政策表述与事项
-/
def check_8bed1bcc9ebe_26 : Rule := ⟨"", [.advocate], .none, "超市、商场等公共场所的管理者或者经营者为犬只提供临时寄存服务"⟩
theorem rule_8bed1bcc9ebe_26 (e : Evidence) (cs : List Claim) :
    review check_8bed1bcc9ebe_26 e cs = .matchesText ↔ applies check_8bed1bcc9ebe_26 e cs :=
  matches_iff check_8bed1bcc9ebe_26 e cs
example : tests check_8bed1bcc9ebe_26 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第二十七条（节选）　鼓励相关行业协会、动物保护组织、兽医社会化组织等社会组织依法参与养犬管理活动，协助有关部门、镇人民政府、街道办事处做好养犬管理工作。
政策表述与事项
-/
def check_8bed1bcc9ebe_27 : Rule := ⟨"", [.encourage], .none, "相关行业协会、动物保护组织、兽医社会化组织等社会组织依法参与养犬管理活动，协助有关部门、镇人民政府、街道办事处做好养犬管理工作"⟩
theorem rule_8bed1bcc9ebe_27 (e : Evidence) (cs : List Claim) :
    review check_8bed1bcc9ebe_27 e cs = .matchesText ↔ applies check_8bed1bcc9ebe_27 e cs :=
  matches_iff check_8bed1bcc9ebe_27 e cs
example : tests check_8bed1bcc9ebe_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第二十四条（节选）　鼓励社会力量参与老年教育事业发展，举办老年大学，开发适合老年人学习的课程资源。
政策表述与事项
-/
def check_7b9186209e1a_24 : Rule := ⟨"", [.encourage], .none, "社会力量参与老年教育事业发展，举办老年大学，开发适合老年人学习的课程资源"⟩
theorem rule_7b9186209e1a_24 (e : Evidence) (cs : List Claim) :
    review check_7b9186209e1a_24 e cs = .matchesText ↔ applies check_7b9186209e1a_24 e cs :=
  matches_iff check_7b9186209e1a_24 e cs
example : tests check_7b9186209e1a_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第二十条（节选）　鼓励国家机关、社会团体、企业事业单位、其他组织开展文明单位创建活动，将文明行为规范纳入职业规范、开展岗位培训，树立行业新风。
政策表述与事项
-/
def check_a08ed858e78d_20 : Rule := ⟨"", [.encourage], .none, "国家机关、社会团体、企业事业单位、其他组织开展文明单位创建活动，将文明行为规范纳入职业规范、开展岗位培训，树立行业新风"⟩
theorem rule_a08ed858e78d_20 (e : Evidence) (cs : List Claim) :
    review check_a08ed858e78d_20 e cs = .matchesText ↔ applies check_a08ed858e78d_20 e cs :=
  matches_iff check_a08ed858e78d_20 e cs
example : tests check_a08ed858e78d_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第十二条（节选）　鼓励利用闲置土地、既有建设用地的地上地下空间和建筑物地面架空层建设停车场，推广应用智能化、信息化手段进行管理。
政策表述与事项
-/
def check_70263bde4585_12 : Rule := ⟨"", [.encourage], .none, "利用闲置土地、既有建设用地的地上地下空间和建筑物地面架空层建设停车场，推广应用智能化、信息化手段进行管理"⟩
theorem rule_70263bde4585_12 (e : Evidence) (cs : List Claim) :
    review check_70263bde4585_12 e cs = .matchesText ↔ applies check_70263bde4585_12 e cs :=
  matches_iff check_70263bde4585_12 e cs
example : tests check_70263bde4585_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第二十七条（节选）　鼓励有条件的机关、企事业单位、社会团体和个人在法定节假日，将自用停车场或停车位向社会开放，实行错时共享停车。
政策表述与资格
-/
def check_70263bde4585_27 : Rule := ⟨"", [.encourage], .qualification "有条件的", "机关、企事业单位、社会团体和个人在法定节假日，将自用停车场或停车位向社会开放，实行错时共享停车"⟩
theorem rule_70263bde4585_27 (e : Evidence) (cs : List Claim) :
    review check_70263bde4585_27 e cs = .matchesText ↔ applies check_70263bde4585_27 e cs :=
  matches_iff check_70263bde4585_27 e cs
example : tests check_70263bde4585_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第十六条（节选）　鼓励公民、法人和其他组织在有效保护的基础上，合理利用汉调二黄艺术资源，运用科技手段，推动汉调二黄艺术与动漫、网游、文创等融合发展，开发具有汉调二黄艺术特色的文化产品。
政策表述与事项
-/
def check_5b9ac36e4944_16 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织在有效保护的基础上，合理利用汉调二黄艺术资源，运用科技手段，推动汉调二黄艺术与动漫、网游、文创等融合发展，开发具有汉调二黄艺术特色的文化产品"⟩
theorem rule_5b9ac36e4944_16 (e : Evidence) (cs : List Claim) :
    review check_5b9ac36e4944_16 e cs = .matchesText ↔ applies check_5b9ac36e4944_16 e cs :=
  matches_iff check_5b9ac36e4944_16 e cs
example : tests check_5b9ac36e4944_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第七条（节选）　鼓励村民委员会、农民专业合作社等组织依法制定完善村规民约、合作社章程等，参与凤堰梯田保护利用。
政策表述与事项
-/
def check_f31e7a2909a0_7 : Rule := ⟨"", [.encourage], .none, "村民委员会、农民专业合作社等组织依法制定完善村规民约、合作社章程等，参与凤堰梯田保护利用"⟩
theorem rule_f31e7a2909a0_7 (e : Evidence) (cs : List Claim) :
    review check_f31e7a2909a0_7 e cs = .matchesText ↔ applies check_f31e7a2909a0_7 e cs :=
  matches_iff check_f31e7a2909a0_7 e cs
example : tests check_f31e7a2909a0_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第十九条（节选）　鼓励、支持按照传统农耕方式修筑、维护、耕种梯田，培育传统技艺传承人、工匠。
政策表述与事项
-/
def check_f31e7a2909a0_19 : Rule := ⟨"", [.encourage, .support], .none, "按照传统农耕方式修筑、维护、耕种梯田，培育传统技艺传承人、工匠"⟩
theorem rule_f31e7a2909a0_19 (e : Evidence) (cs : List Claim) :
    review check_f31e7a2909a0_19 e cs = .matchesText ↔ applies check_f31e7a2909a0_19 e cs :=
  matches_iff check_f31e7a2909a0_19 e cs
example : tests check_f31e7a2909a0_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第二十七条（节选）　鼓励和支持有关组织和个人在确保凤堰梯田安全的前提下，挖掘和展示凤堰梯田的历史、科技与生态价值，传承其优秀传统文化。
政策表述与事项
-/
def check_f31e7a2909a0_27 : Rule := ⟨"", [.encourage, .support], .none, "有关组织和个人在确保凤堰梯田安全的前提下，挖掘和展示凤堰梯田的历史、科技与生态价值，传承其优秀传统文化"⟩
theorem rule_f31e7a2909a0_27 (e : Evidence) (cs : List Claim) :
    review check_f31e7a2909a0_27 e cs = .matchesText ↔ applies check_f31e7a2909a0_27 e cs :=
  matches_iff check_f31e7a2909a0_27 e cs
example : tests check_f31e7a2909a0_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第七条（节选）　倡导建立和完善绿色、智慧物业服务与管理。
政策表述与事项
-/
def check_653562bb8a03_7 : Rule := ⟨"", [.advocate], .none, "建立和完善绿色、智慧物业服务与管理"⟩
theorem rule_653562bb8a03_7 (e : Evidence) (cs : List Claim) :
    review check_653562bb8a03_7 e cs = .matchesText ↔ applies check_653562bb8a03_7 e cs :=
  matches_iff check_653562bb8a03_7 e cs
example : tests check_653562bb8a03_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第七条（节选）　鼓励开展以生态文明为主题的文学创作、摄影、书画等文化活动，开发体现本地自然山水、生态资源特色的绿色文化精品。
政策表述与事项
-/
def check_5d7e0c0b3893_7 : Rule := ⟨"", [.encourage], .none, "开展以生态文明为主题的文学创作、摄影、书画等文化活动，开发体现本地自然山水、生态资源特色的绿色文化精品"⟩
theorem rule_5d7e0c0b3893_7 (e : Evidence) (cs : List Claim) :
    review check_5d7e0c0b3893_7 e cs = .matchesText ↔ applies check_5d7e0c0b3893_7 e cs :=
  matches_iff check_5d7e0c0b3893_7 e cs
example : tests check_5d7e0c0b3893_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第三十五条（节选）　鼓励企业运用绿色技术改造提升传统产业，大力发展绿色低碳产业。
政策表述与事项
-/
def check_5d7e0c0b3893_35 : Rule := ⟨"", [.encourage], .none, "企业运用绿色技术改造提升传统产业，大力发展绿色低碳产业"⟩
theorem rule_5d7e0c0b3893_35 (e : Evidence) (cs : List Claim) :
    review check_5d7e0c0b3893_35 e cs = .matchesText ↔ applies check_5d7e0c0b3893_35 e cs :=
  matches_iff check_5d7e0c0b3893_35 e cs
example : tests check_5d7e0c0b3893_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第三十七条（节选）　支持林业产业发展，因地制宜发展特色经济林，适度发展林下经济，推动林业高质量发展。
政策表述与事项
-/
def check_5d7e0c0b3893_37 : Rule := ⟨"", [.support], .none, "林业产业发展，因地制宜发展特色经济林，适度发展林下经济，推动林业高质量发展"⟩
theorem rule_5d7e0c0b3893_37 (e : Evidence) (cs : List Claim) :
    review check_5d7e0c0b3893_37 e cs = .matchesText ↔ applies check_5d7e0c0b3893_37 e cs :=
  matches_iff check_5d7e0c0b3893_37 e cs
example : tests check_5d7e0c0b3893_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第四十四条（节选）　鼓励企业实施清洁生产设备改造，推广应用节能降碳环保技术、清洁生产技术、资源综合利用技术。
政策表述与事项
-/
def check_5d7e0c0b3893_44 : Rule := ⟨"", [.encourage], .none, "企业实施清洁生产设备改造，推广应用节能降碳环保技术、清洁生产技术、资源综合利用技术"⟩
theorem rule_5d7e0c0b3893_44 (e : Evidence) (cs : List Claim) :
    review check_5d7e0c0b3893_44 e cs = .matchesText ↔ applies check_5d7e0c0b3893_44 e cs :=
  matches_iff check_5d7e0c0b3893_44 e cs
example : tests check_5d7e0c0b3893_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第八条（节选）　鼓励科学合理利用秦岭、巴山、汉水和富硒等生态资源优势、历史文化和民俗风情优势，建立多层次旅游产品体系，培育生态旅游品牌，提高生态旅游品质。
政策表述与事项
-/
def check_4bfbf97d6eb8_8 : Rule := ⟨"", [.encourage], .none, "科学合理利用秦岭、巴山、汉水和富硒等生态资源优势、历史文化和民俗风情优势，建立多层次旅游产品体系，培育生态旅游品牌，提高生态旅游品质"⟩
theorem rule_4bfbf97d6eb8_8 (e : Evidence) (cs : List Claim) :
    review check_4bfbf97d6eb8_8 e cs = .matchesText ↔ applies check_4bfbf97d6eb8_8 e cs :=
  matches_iff check_4bfbf97d6eb8_8 e cs
example : tests check_4bfbf97d6eb8_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第二十三条（节选）　鼓励旅游市场主体建设和利用电子商务平台，开发、使用网络信息查询、预订、支付、评价、投诉等功能，提升生态旅游信息化服务水平。
政策表述与事项
-/
def check_4bfbf97d6eb8_23 : Rule := ⟨"", [.encourage], .none, "旅游市场主体建设和利用电子商务平台，开发、使用网络信息查询、预订、支付、评价、投诉等功能，提升生态旅游信息化服务水平"⟩
theorem rule_4bfbf97d6eb8_23 (e : Evidence) (cs : List Claim) :
    review check_4bfbf97d6eb8_23 e cs = .matchesText ↔ applies check_4bfbf97d6eb8_23 e cs :=
  matches_iff check_4bfbf97d6eb8_23 e cs
example : tests check_4bfbf97d6eb8_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第二十四条（节选）　鼓励各类市场主体依法通过资源整合、改革重组、收购兼并等方式投资生态旅游产业，促进旅游投资主体多元化。
政策表述与事项
-/
def check_4bfbf97d6eb8_24 : Rule := ⟨"", [.encourage], .none, "各类市场主体依法通过资源整合、改革重组、收购兼并等方式投资生态旅游产业，促进旅游投资主体多元化"⟩
theorem rule_4bfbf97d6eb8_24 (e : Evidence) (cs : List Claim) :
    review check_4bfbf97d6eb8_24 e cs = .matchesText ↔ applies check_4bfbf97d6eb8_24 e cs :=
  matches_iff check_4bfbf97d6eb8_24 e cs
example : tests check_4bfbf97d6eb8_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第三十五条（节选）　支持旅游行业组织发挥行业监督作用，促进规范旅游经营者的经营行为和旅游从业人员的服务行为。
政策表述与事项
-/
def check_4bfbf97d6eb8_35 : Rule := ⟨"", [.support], .none, "旅游行业组织发挥行业监督作用，促进规范旅游经营者的经营行为和旅游从业人员的服务行为"⟩
theorem rule_4bfbf97d6eb8_35 (e : Evidence) (cs : List Claim) :
    review check_4bfbf97d6eb8_35 e cs = .matchesText ↔ applies check_4bfbf97d6eb8_35 e cs :=
  matches_iff check_4bfbf97d6eb8_35 e cs
example : tests check_4bfbf97d6eb8_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织通过文艺创作、学术研究、人才培养、捐赠捐助、提供设施等方式，参与陕南民歌保护传承发展工作。
政策表述与事项
-/
def check_335dc8225a58_7 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过文艺创作、学术研究、人才培养、捐赠捐助、提供设施等方式，参与陕南民歌保护传承发展工作"⟩
theorem rule_335dc8225a58_7 (e : Evidence) (cs : List Claim) :
    review check_335dc8225a58_7 e cs = .matchesText ↔ applies check_335dc8225a58_7 e cs :=
  matches_iff check_335dc8225a58_7 e cs
example : tests check_335dc8225a58_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第二十二条（节选）　鼓励公民、法人和其他组织在有效保护的基础上，利用科技手段，将陕南民歌与旅游、动漫、网游、文创等产业融合，开发具有陕南民歌特色的文化艺术产品和旅游服务项目。
政策表述与事项
-/
def check_335dc8225a58_22 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织在有效保护的基础上，利用科技手段，将陕南民歌与旅游、动漫、网游、文创等产业融合，开发具有陕南民歌特色的文化艺术产品和旅游服务项目"⟩
theorem rule_335dc8225a58_22 (e : Evidence) (cs : List Claim) :
    review check_335dc8225a58_22 e cs = .matchesText ↔ applies check_335dc8225a58_22 e cs :=
  matches_iff check_335dc8225a58_22 e cs
example : tests check_335dc8225a58_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第二十三条（节选）　鼓励陕南民歌演出团体、代表性传承人、艺术家等与互联网平台加强合作，建设在线剧院、数字剧场，培育发展线上演播展演等传播形式，加快发展新型文化业态。
政策表述与事项
-/
def check_335dc8225a58_23 : Rule := ⟨"", [.encourage], .none, "陕南民歌演出团体、代表性传承人、艺术家等与互联网平台加强合作，建设在线剧院、数字剧场，培育发展线上演播展演等传播形式，加快发展新型文化业态"⟩
theorem rule_335dc8225a58_23 (e : Evidence) (cs : List Claim) :
    review check_335dc8225a58_23 e cs = .matchesText ↔ applies check_335dc8225a58_23 e cs :=
  matches_iff check_335dc8225a58_23 e cs
example : tests check_335dc8225a58_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
