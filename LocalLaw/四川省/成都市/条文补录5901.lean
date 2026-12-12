import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第三条（节选）　市人大常委会任免国家机关工作人员，应当坚持中国共产党的领导，坚持任人唯贤、德才兼备、群众公认、注重实绩的原则，
多项原则分项复核
-/
def check_fd803b1c39d5_3 : Rule :=
  ⟨"市人大常委会任免国家机关工作人员，应当坚持中国共产党的领导，", "坚持", "任人唯贤", "德才兼备", ["群众公认", "注重实绩"]⟩
theorem rule_fd803b1c39d5_3 (e : Evidence) :
    review check_fd803b1c39d5_3 e = .met ↔ confirmed check_fd803b1c39d5_3 e :=
  met_iff check_fd803b1c39d5_3 e
example : tests check_fd803b1c39d5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第四条（节选）　本市会展业发展遵循市场主导、政府引导、会产一体、行业自律的原则，
多项原则分项复核
-/
def check_4043a63a668d_4 : Rule :=
  ⟨"本市会展业发展", "遵循", "市场主导", "政府引导", ["会产一体", "行业自律"]⟩
theorem rule_4043a63a668d_4 (e : Evidence) :
    review check_4043a63a668d_4 e = .met ↔ confirmed check_4043a63a668d_4 e :=
  met_iff check_4043a63a668d_4 e
example : tests check_4043a63a668d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第三条（节选）　本市供水管理坚持城乡统筹、安全高效、集约节约、综合利用的原则，
多项原则分项复核
-/
def check_2b41c3236617_3 : Rule :=
  ⟨"本市供水管理", "坚持", "城乡统筹", "安全高效", ["集约节约", "综合利用"]⟩
theorem rule_2b41c3236617_3 (e : Evidence) :
    review check_2b41c3236617_3 e = .met ↔ confirmed check_2b41c3236617_3 e :=
  met_iff check_2b41c3236617_3 e
example : tests check_2b41c3236617_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第三条（节选）　本市公共场所控制吸烟工作遵循政府主导、分类管理、场所负责、个人自律、社会监督的原则。
多项原则分项复核
-/
def check_c70095156d47_3 : Rule :=
  ⟨"本市公共场所控制吸烟工作", "遵循", "政府主导", "分类管理", ["场所负责", "个人自律", "社会监督"]⟩
theorem rule_c70095156d47_3 (e : Evidence) :
    review check_c70095156d47_3 e = .met ↔ confirmed check_c70095156d47_3 e :=
  met_iff check_c70095156d47_3 e
example : tests check_c70095156d47_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第三条（节选）　地名管理应当尊重当地历史和现状，突出历史文化特色，体现时代特征，保持地名相对稳定，坚持人文性、前瞻性、整体性、大众性和专有性的原则。
多项原则分项复核
-/
def check_9d4a7a2729ee_3 : Rule :=
  ⟨"地名管理应当尊重当地历史和现状，突出历史文化特色，体现时代特征，保持地名相对稳定，", "坚持", "人文性", "前瞻性", ["整体性", "大众性和专有性"]⟩
theorem rule_9d4a7a2729ee_3 (e : Evidence) :
    review check_9d4a7a2729ee_3 e = .met ↔ confirmed check_9d4a7a2729ee_3 e :=
  met_iff check_9d4a7a2729ee_3 e
example : tests check_9d4a7a2729ee_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第三条（节选）　本市城市公共汽车客运的发展，应当坚持公益属性，遵循政府主导、统筹规划、方便群众、安全可靠、便捷高效、绿色智慧的原则。
多项原则分项复核
-/
def check_dcffcea8d02f_3 : Rule :=
  ⟨"本市城市公共汽车客运的发展，应当坚持公益属性，", "遵循", "政府主导", "统筹规划", ["方便群众", "安全可靠", "便捷高效", "绿色智慧"]⟩
theorem rule_dcffcea8d02f_3 (e : Evidence) :
    review check_dcffcea8d02f_3 e = .met ↔ confirmed check_dcffcea8d02f_3 e :=
  met_iff check_dcffcea8d02f_3 e
example : tests check_dcffcea8d02f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第四条（节选）　城市景观风貌规划、设计、建设和管理等应当体现公园城市理念、突出成都特色，以城市绿线、城市蓝线、城市紫线为基础，遵循规划引领、统筹协调、强化传承、严格管理、有效保护的原则。
多项原则分项复核
-/
def check_9bd4cf5abcf3_4 : Rule :=
  ⟨"城市景观风貌规划、设计、建设和管理等应当体现公园城市理念、突出成都特色，以城市绿线、城市蓝线、城市紫线为基础，", "遵循", "规划引领", "统筹协调", ["强化传承", "严格管理", "有效保护"]⟩
theorem rule_9bd4cf5abcf3_4 (e : Evidence) :
    review check_9bd4cf5abcf3_4 e = .met ↔ confirmed check_9bd4cf5abcf3_4 e :=
  met_iff check_9bd4cf5abcf3_4 e
example : tests check_9bd4cf5abcf3_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第三条（节选）　本市城市更新应当坚持以人民为中心，遵循规划引领、统筹协调、系统治理、智慧韧性、因地制宜、保护传承、创新发展的原则，
多项原则分项复核
-/
def check_8b551e7085db_3 : Rule :=
  ⟨"本市城市更新应当坚持以人民为中心，", "遵循", "规划引领", "统筹协调", ["系统治理", "智慧韧性", "因地制宜", "保护传承", "创新发展"]⟩
theorem rule_8b551e7085db_3 (e : Evidence) :
    review check_8b551e7085db_3 e = .met ↔ confirmed check_8b551e7085db_3 e :=
  met_iff check_8b551e7085db_3 e
example : tests check_8b551e7085db_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第四条（节选）　城市管理综合行政执法工作遵循合法、公正、公开的原则，
多项原则分项复核
-/
def check_0828bd8d83dc_4 : Rule :=
  ⟨"城市管理综合行政执法工作", "遵循", "合法", "公正", ["公开"]⟩
theorem rule_0828bd8d83dc_4 (e : Evidence) :
    review check_0828bd8d83dc_4 e = .met ↔ confirmed check_0828bd8d83dc_4 e :=
  met_iff check_0828bd8d83dc_4 e
example : tests check_0828bd8d83dc_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第三条（节选）　本市大气污染防治坚持源头治理、规划先行、防治结合的原则。
多项原则分项复核
-/
def check_e5d34c41c2db_3 : Rule :=
  ⟨"本市大气污染防治", "坚持", "源头治理", "规划先行", ["防治结合"]⟩
theorem rule_e5d34c41c2db_3 (e : Evidence) :
    review check_e5d34c41c2db_3 e = .met ↔ confirmed check_e5d34c41c2db_3 e :=
  met_iff check_e5d34c41c2db_3 e
example : tests check_e5d34c41c2db_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第四条（节选）　市政工程设施实行统一规划、配套建设、统筹管理、分级分类维护的原则。
多项原则分项复核
-/
def check_9d62371b0773_4 : Rule :=
  ⟨"市政工程设施", "实行", "统一规划", "配套建设", ["统筹管理", "分级分类维护"]⟩
theorem rule_9d62371b0773_4 (e : Evidence) :
    review check_9d62371b0773_4 e = .met ↔ confirmed check_9d62371b0773_4 e :=
  met_iff check_9d62371b0773_4 e
example : tests check_9d62371b0773_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第三十三条（节选）　城市桥梁桥下空间利用，应当遵循安全优先、合理利用、公益为主的原则，
多项原则分项复核
-/
def check_9d62371b0773_33 : Rule :=
  ⟨"城市桥梁桥下空间利用，应当", "遵循", "安全优先", "合理利用", ["公益为主"]⟩
theorem rule_9d62371b0773_33 (e : Evidence) :
    review check_9d62371b0773_33 e = .met ↔ confirmed check_9d62371b0773_33 e :=
  met_iff check_9d62371b0773_33 e
example : tests check_9d62371b0773_33 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第三条（节选）　本市文物保护工作坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_188a14e6b874_3 : Rule :=
  ⟨"本市文物保护工作", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_188a14e6b874_3 (e : Evidence) :
    review check_188a14e6b874_3 e = .met ↔ confirmed check_188a14e6b874_3 e :=
  met_iff check_188a14e6b874_3 e
example : tests check_188a14e6b874_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第三条（节选）　智慧蓉城促进及其相关活动应当坚持以人为本、创新驱动、集约统筹、共建共享、绿色低碳、安全可控的原则，
多项原则分项复核
-/
def check_ebf144c54044_3 : Rule :=
  ⟨"智慧蓉城促进及其相关活动应当", "坚持", "以人为本", "创新驱动", ["集约统筹", "共建共享", "绿色低碳", "安全可控"]⟩
theorem rule_ebf144c54044_3 (e : Evidence) :
    review check_ebf144c54044_3 e = .met ↔ confirmed check_ebf144c54044_3 e :=
  met_iff check_ebf144c54044_3 e
example : tests check_ebf144c54044_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第三条（节选）　机动车停车场的规划、建设、使用和管理应当遵循市场化、法治化、便民化原则，
多项原则分项复核
-/
def check_7ec8d810156a_3 : Rule :=
  ⟨"机动车停车场的规划、建设、使用和管理应当", "遵循", "市场化", "法治化", ["便民化"]⟩
theorem rule_7ec8d810156a_3 (e : Evidence) :
    review check_7ec8d810156a_3 e = .met ↔ confirmed check_7ec8d810156a_3 e :=
  met_iff check_7ec8d810156a_3 e
example : tests check_7ec8d810156a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第七条（节选）　本市坚持机动车停车场统筹规划、合理布局的原则，
并列原则分项复核
-/
def check_7ec8d810156a_7 : Rule :=
  ⟨"本市", "坚持", "机动车停车场统筹规划", "合理布局", []⟩
theorem rule_7ec8d810156a_7 (e : Evidence) :
    review check_7ec8d810156a_7 e = .met ↔ confirmed check_7ec8d810156a_7 e :=
  met_iff check_7ec8d810156a_7 e
example : tests check_7ec8d810156a_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第三条（节选）　本市实行计划用水和厉行节约用水，遵循节水优先、统筹规划、合理开发、科学控制、综合利用、持续高效的原则。
多项原则分项复核
-/
def check_62f076ed3d17_3 : Rule :=
  ⟨"本市实行计划用水和厉行节约用水，", "遵循", "节水优先", "统筹规划", ["合理开发", "科学控制", "综合利用", "持续高效"]⟩
theorem rule_62f076ed3d17_3 (e : Evidence) :
    review check_62f076ed3d17_3 e = .met ↔ confirmed check_62f076ed3d17_3 e :=
  met_iff check_62f076ed3d17_3 e
example : tests check_62f076ed3d17_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
