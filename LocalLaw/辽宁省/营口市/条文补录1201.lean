import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第六条（节选）　市、县（市）区人才工作综合主管部门应当定期对人才政策进行绩效评估，
周期办理
-/
def check_cb17a89e187d_6 : Rule := ⟨.period, "市、县（市）区人才工作综合主管部门", "定期", "对人才政策进行绩效评估"⟩
theorem rule_cb17a89e187d_6 (e : Evidence) :
    review check_cb17a89e187d_6 e = .complete ↔ fulfilled check_cb17a89e187d_6 e :=
  complete_iff check_cb17a89e187d_6 e
example : tests check_cb17a89e187d_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第十九条（节选）　立法项目库实行动态管理，法制工作委员会应当定期提出更新项目，
周期办理
-/
def check_0bcc604ae9f4_19 : Rule := ⟨.period, "立法项目库实行动态管理，法制工作委员会", "定期", "提出更新项目"⟩
theorem rule_0bcc604ae9f4_19 (e : Evidence) :
    review check_0bcc604ae9f4_19 e = .complete ↔ fulfilled check_0bcc604ae9f4_19 e :=
  complete_iff check_0bcc604ae9f4_19 e
example : tests check_0bcc604ae9f4_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第七十五条（节选）　地方性法规经批准后，由常务委员会发布公告予以公布，法规文本应当及时在《营口日报》刊登，
及时办理
-/
def check_0bcc604ae9f4_75 : Rule := ⟨.time, "地方性法规经批准后，由常务委员会发布公告予以公布，法规文本", "及时", "在《营口日报》刊登"⟩
theorem rule_0bcc604ae9f4_75 (e : Evidence) :
    review check_0bcc604ae9f4_75 e = .complete ↔ fulfilled check_0bcc604ae9f4_75 e :=
  complete_iff check_0bcc604ae9f4_75 e
example : tests check_0bcc604ae9f4_75 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第十一条（节选）　市、县（市）区人民政府应当按照国家有关规定对在养老服务工作中做出突出贡献的单位、组织、家庭和个人给予表彰或者奖励。
依指定依据办理
-/
def check_55da72512b7b_11 : Rule := ⟨.basis, "市、县（市）区人民政府", "按照国家有关规定", "对在养老服务工作中做出突出贡献的单位、组织、家庭和个人给予表彰或者奖励"⟩
theorem rule_55da72512b7b_11 (e : Evidence) :
    review check_55da72512b7b_11 e = .complete ↔ fulfilled check_55da72512b7b_11 e :=
  complete_iff check_55da72512b7b_11 e
example : tests check_55da72512b7b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第四十六条（节选）　市、县（市）区人民政府应当定期组织养老服务从业人员进行职业技能培训和职业道德教育。
周期办理
-/
def check_55da72512b7b_46 : Rule := ⟨.period, "市、县（市）区人民政府", "定期", "组织养老服务从业人员进行职业技能培训和职业道德教育"⟩
theorem rule_55da72512b7b_46 (e : Evidence) :
    review check_55da72512b7b_46 e = .complete ↔ fulfilled check_55da72512b7b_46 e :=
  complete_iff check_55da72512b7b_46 e
example : tests check_55da72512b7b_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第四十七条（节选）　对进入养老服务机构从事养老服务工作，并达到规定年限的毕业生，应当按照相关规定给予入职补助。
依指定依据办理
-/
def check_55da72512b7b_47 : Rule := ⟨.basis, "对进入养老服务机构从事养老服务工作，并达到规定年限的毕业生，", "按照相关规定", "给予入职补助"⟩
theorem rule_55da72512b7b_47 (e : Evidence) :
    review check_55da72512b7b_47 e = .complete ↔ fulfilled check_55da72512b7b_47 e :=
  complete_iff check_55da72512b7b_47 e
example : tests check_55da72512b7b_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第三十九条（节选）　城市供水发生水质污染，可能危及人身健康时，有关单位应当立即关停城市供水设施，
立即办理
-/
def check_32a51c9df1f8_39 : Rule := ⟨.time, "城市供水发生水质污染，可能危及人身健康时，有关单位", "立即", "关停城市供水设施"⟩
theorem rule_32a51c9df1f8_39 (e : Evidence) :
    review check_32a51c9df1f8_39 e = .complete ↔ fulfilled check_32a51c9df1f8_39 e :=
  complete_iff check_32a51c9df1f8_39 e
example : tests check_32a51c9df1f8_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第四十八条（节选）　城市供水单位应当及时维修或者更换。
及时办理
-/
def check_32a51c9df1f8_48 : Rule := ⟨.time, "城市供水单位", "及时", "维修或者更换"⟩
theorem rule_32a51c9df1f8_48 (e : Evidence) :
    review check_32a51c9df1f8_48 e = .complete ↔ fulfilled check_32a51c9df1f8_48 e :=
  complete_iff check_32a51c9df1f8_48 e
example : tests check_32a51c9df1f8_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第四十七条（节选）　餐饮服务业经营者应当定期对油烟净化设施进行清洗维护，
周期办理
-/
def check_326ad5b7b7fa_47 : Rule := ⟨.period, "餐饮服务业经营者", "定期", "对油烟净化设施进行清洗维护"⟩
theorem rule_326ad5b7b7fa_47 (e : Evidence) :
    review check_326ad5b7b7fa_47 e = .complete ↔ fulfilled check_326ad5b7b7fa_47 e :=
  complete_iff check_326ad5b7b7fa_47 e
example : tests check_326ad5b7b7fa_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第五十一条（节选）　畜禽养殖场、养殖小区、屠宰场应当及时对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理，
及时办理
-/
def check_326ad5b7b7fa_51 : Rule := ⟨.time, "畜禽养殖场、养殖小区、屠宰场", "及时", "对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理"⟩
theorem rule_326ad5b7b7fa_51 (e : Evidence) :
    review check_326ad5b7b7fa_51 e = .complete ↔ fulfilled check_326ad5b7b7fa_51 e :=
  complete_iff check_326ad5b7b7fa_51 e
example : tests check_326ad5b7b7fa_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第十六条（节选）　用户及其同住人员患有传染性疾病或者具有其他可能危及家政服务人员人身安全的情形，应当如实告知家政服务机构和家政服务人员。
如实提供
-/
def check_fe5edb0236a4_16 : Rule := ⟨.truthful, "用户及其同住人员患有传染性疾病或者具有其他可能危及家政服务人员人身安全的情形，", "如实", "告知家政服务机构和家政服务人员"⟩
theorem rule_fe5edb0236a4_16 (e : Evidence) :
    review check_fe5edb0236a4_16 e = .complete ↔ fulfilled check_fe5edb0236a4_16 e :=
  complete_iff check_fe5edb0236a4_16 e
example : tests check_fe5edb0236a4_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第九条（节选）　气象主管机构应当会同有关部门对气象灾害防御重点区域和重点单位的防御准备工作进行指导和监督检查。
会同办理
-/
def check_ecbdbed0905e_9 : Rule := ⟨.joint, "气象主管机构", "会同有关部门", "对气象灾害防御重点区域和重点单位的防御准备工作进行指导和监督检查"⟩
theorem rule_ecbdbed0905e_9 (e : Evidence) :
    review check_ecbdbed0905e_9 e = .complete ↔ fulfilled check_ecbdbed0905e_9 e :=
  complete_iff check_ecbdbed0905e_9 e
example : tests check_ecbdbed0905e_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第二十二条（节选）　因城镇排水设施维护、检修及防汛等污水强排，可能对河流水环境造成影响的，城镇排水设施维护运营单位应当及时向城镇排水主管部门报告，
及时办理
-/
def check_9fe317f3f6e9_22 : Rule := ⟨.time, "因城镇排水设施维护、检修及防汛等污水强排，可能对河流水环境造成影响的，城镇排水设施维护运营单位", "及时", "向城镇排水主管部门报告"⟩
theorem rule_9fe317f3f6e9_22 (e : Evidence) :
    review check_9fe317f3f6e9_22 e = .complete ↔ fulfilled check_9fe317f3f6e9_22 e :=
  complete_iff check_9fe317f3f6e9_22 e
example : tests check_9fe317f3f6e9_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第十五条（节选）　县（市）区物业行政主管部门、街道办事处或者乡（镇）人民政府、物业服务行业协会，应当免费对业主委员会委员、候补委员进行物业管理法律、法规及业务知识和职业道德等岗前培训和定期培训，
免费办理
-/
def check_c3e7ee6c0924_15 : Rule := ⟨.free, "县（市）区物业行政主管部门、街道办事处或者乡（镇）人民政府、物业服务行业协会，", "免费", "对业主委员会委员、候补委员进行物业管理法律、法规及业务知识和职业道德等岗前培训和定期培训"⟩
theorem rule_c3e7ee6c0924_15 (e : Evidence) :
    review check_c3e7ee6c0924_15 e = .complete ↔ fulfilled check_c3e7ee6c0924_15 e :=
  complete_iff check_c3e7ee6c0924_15 e
example : tests check_c3e7ee6c0924_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第十九条（节选）　市文物保护主管部门应当向社会公布不可移动文物保护责任人名单，
社会公开
-/
def check_02d0249ae2b0_19 : Rule := ⟨.publicNotice, "市文物保护主管部门", "向社会", "公布不可移动文物保护责任人名单"⟩
theorem rule_02d0249ae2b0_19 (e : Evidence) :
    review check_02d0249ae2b0_19 e = .complete ↔ fulfilled check_02d0249ae2b0_19 e :=
  complete_iff check_02d0249ae2b0_19 e
example : tests check_02d0249ae2b0_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第十二条（节选）　文化和旅游主管部门应当定期组织非物质文化遗产代表性项目保护单位、代表性传承人等开展非物质文化遗产保护培训工作。
周期办理
-/
def check_343f08b9059a_12 : Rule := ⟨.period, "文化和旅游主管部门", "定期", "组织非物质文化遗产代表性项目保护单位、代表性传承人等开展非物质文化遗产保护培训工作"⟩
theorem rule_343f08b9059a_12 (e : Evidence) :
    review check_343f08b9059a_12 e = .complete ↔ fulfilled check_343f08b9059a_12 e :=
  complete_iff check_343f08b9059a_12 e
example : tests check_343f08b9059a_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第二十三条（节选）　发生饮用水水源环境污染事件，应当立即按照相关法律、法规及应急预案进行处置。
立即办理
-/
def check_eb769f1df913_23 : Rule := ⟨.time, "发生饮用水水源环境污染事件，", "立即", "按照相关法律、法规及应急预案进行处置"⟩
theorem rule_eb769f1df913_23 (e : Evidence) :
    review check_eb769f1df913_23 e = .complete ↔ fulfilled check_eb769f1df913_23 e :=
  complete_iff check_eb769f1df913_23 e
example : tests check_eb769f1df913_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
