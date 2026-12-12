import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第四条（节选）　沈阳历史文化名城的保护工作，应当坚持统筹规划、科学管理、保护为主、抢救第一、合理利用的原则，
多项原则分项复核
-/
def check_cdd50cb917f6_4 : Rule :=
  ⟨"沈阳历史文化名城的保护工作，应当", "坚持", "统筹规划", "科学管理", ["保护为主", "抢救第一", "合理利用"]⟩
theorem rule_cdd50cb917f6_4 (e : Evidence) :
    review check_cdd50cb917f6_4 e = .met ↔ confirmed check_cdd50cb917f6_4 e :=
  met_iff check_cdd50cb917f6_4 e
example : tests check_cdd50cb917f6_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第五条（节选）　住房公积金的管理实行管委会决策、管理中心运作、银行专户存储、财政监督的原则。
多项原则分项复核
-/
def check_6ea5e7686920_5 : Rule :=
  ⟨"住房公积金的管理", "实行", "管委会决策", "管理中心运作", ["银行专户存储", "财政监督"]⟩
theorem rule_6ea5e7686920_5 (e : Evidence) :
    review check_6ea5e7686920_5 e = .met ↔ confirmed check_6ea5e7686920_5 e :=
  met_iff check_6ea5e7686920_5 e
example : tests check_6ea5e7686920_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第四条（节选）　城建档案管理工作遵循统一标准、分级管理、集中保管和便于利用的原则。
多项原则分项复核
-/
def check_0567c9cbefc0_4 : Rule :=
  ⟨"城建档案管理工作", "遵循", "统一标准", "分级管理", ["集中保管和便于利用"]⟩
theorem rule_0567c9cbefc0_4 (e : Evidence) :
    review check_0567c9cbefc0_4 e = .met ↔ confirmed check_0567c9cbefc0_4 e :=
  met_iff check_0567c9cbefc0_4 e
example : tests check_0567c9cbefc0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第六条（节选）　城市排水实行统一规划、配套建设、分级管理、协调发展的原则。
多项原则分项复核
-/
def check_e391dbe112de_6 : Rule :=
  ⟨"城市排水", "实行", "统一规划", "配套建设", ["分级管理", "协调发展"]⟩
theorem rule_e391dbe112de_6 (e : Evidence) :
    review check_e391dbe112de_6 e = .met ↔ confirmed check_e391dbe112de_6 e :=
  met_iff check_e391dbe112de_6 e
example : tests check_e391dbe112de_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第七条（节选）　机动车停放坚持科学规划、统筹发展、严格执法、社会共治、综合施策的原则。
多项原则分项复核
-/
def check_2429ea763ce3_7 : Rule :=
  ⟨"机动车停放", "坚持", "科学规划", "统筹发展", ["严格执法", "社会共治", "综合施策"]⟩
theorem rule_2429ea763ce3_7 (e : Evidence) :
    review check_2429ea763ce3_7 e = .met ↔ confirmed check_2429ea763ce3_7 e :=
  met_iff check_2429ea763ce3_7 e
example : tests check_2429ea763ce3_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第三条（节选）　城市绿化工作应当坚持政府主导与公众参与相结合，遵循科学规划、因地制宜、生态优先、景观优美的原则。
多项原则分项复核
-/
def check_a1efe5e31b9a_3 : Rule :=
  ⟨"城市绿化工作应当坚持政府主导与公众参与相结合，", "遵循", "科学规划", "因地制宜", ["生态优先", "景观优美"]⟩
theorem rule_a1efe5e31b9a_3 (e : Evidence) :
    review check_a1efe5e31b9a_3 e = .met ↔ confirmed check_a1efe5e31b9a_3 e :=
  met_iff check_a1efe5e31b9a_3 e
example : tests check_a1efe5e31b9a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第八条（节选）　多规合一工作坚持以人为本、协调统一、简政放权、高效便民、公开透明的原则。
多项原则分项复核
-/
def check_0126f2501054_8 : Rule :=
  ⟨"多规合一工作", "坚持", "以人为本", "协调统一", ["简政放权", "高效便民", "公开透明"]⟩
theorem rule_0126f2501054_8 (e : Evidence) :
    review check_0126f2501054_8 e = .met ↔ confirmed check_0126f2501054_8 e :=
  met_iff check_0126f2501054_8 e
example : tests check_0126f2501054_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持预防为主、防治结合、源头治理、损害担责的原则。
多项原则分项复核
-/
def check_98dd6e7f29af_3 : Rule :=
  ⟨"大气污染防治应当以改善大气环境质量为目标，", "坚持", "预防为主", "防治结合", ["源头治理", "损害担责"]⟩
theorem rule_98dd6e7f29af_3 (e : Evidence) :
    review check_98dd6e7f29af_3 e = .met ↔ confirmed check_98dd6e7f29af_3 e :=
  met_iff check_98dd6e7f29af_3 e
example : tests check_98dd6e7f29af_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第十三条（节选）　本市实行大气污染防治网格化监督管理制度，按照属地管理、分级负责、条块结合、无缝对接的原则，
多项原则分项复核
-/
def check_98dd6e7f29af_13 : Rule :=
  ⟨"本市实行大气污染防治网格化监督管理制度，", "按照", "属地管理", "分级负责", ["条块结合", "无缝对接"]⟩
theorem rule_98dd6e7f29af_13 (e : Evidence) :
    review check_98dd6e7f29af_13 e = .met ↔ confirmed check_98dd6e7f29af_13 e :=
  met_iff check_98dd6e7f29af_13 e
example : tests check_98dd6e7f29af_13 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第三条（节选）　安全生产工作坚持中国共产党的领导，坚持党政同责、一岗双责、齐抓共管、失职追责的原则。
多项原则分项复核
-/
def check_0d54bd2d8dd6_3 : Rule :=
  ⟨"安全生产工作坚持中国共产党的领导，", "坚持", "党政同责", "一岗双责", ["齐抓共管", "失职追责"]⟩
theorem rule_0d54bd2d8dd6_3 (e : Evidence) :
    review check_0d54bd2d8dd6_3 e = .met ↔ confirmed check_0d54bd2d8dd6_3 e :=
  met_iff check_0d54bd2d8dd6_3 e
example : tests check_0d54bd2d8dd6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第三条（节选）　本市控制吸烟工作遵循政府主导、单位负责、个人自律、社会监督的原则。
多项原则分项复核
-/
def check_2b3a1814a6e5_3 : Rule :=
  ⟨"本市控制吸烟工作", "遵循", "政府主导", "单位负责", ["个人自律", "社会监督"]⟩
theorem rule_2b3a1814a6e5_3 (e : Evidence) :
    review check_2b3a1814a6e5_3 e = .met ↔ confirmed check_2b3a1814a6e5_3 e :=
  met_iff check_2b3a1814a6e5_3 e
example : tests check_2b3a1814a6e5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第六条（节选）　政务数据资源共享开放应当以需求为导向，遵循统一标准、统筹建设、便捷高效、无偿提供、依法管理、安全可控的原则。
多项原则分项复核
-/
def check_b0fc2a046ba2_6 : Rule :=
  ⟨"政务数据资源共享开放应当以需求为导向，", "遵循", "统一标准", "统筹建设", ["便捷高效", "无偿提供", "依法管理", "安全可控"]⟩
theorem rule_b0fc2a046ba2_6 (e : Evidence) :
    review check_b0fc2a046ba2_6 e = .met ↔ confirmed check_b0fc2a046ba2_6 e :=
  met_iff check_b0fc2a046ba2_6 e
example : tests check_b0fc2a046ba2_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第五条（节选）　教育督导应当依法进行，坚持公开、公正、高效、服务的原则。
多项原则分项复核
-/
def check_93e1e9685eff_5 : Rule :=
  ⟨"教育督导应当依法进行，", "坚持", "公开", "公正", ["高效", "服务"]⟩
theorem rule_93e1e9685eff_5 (e : Evidence) :
    review check_93e1e9685eff_5 e = .met ↔ confirmed check_93e1e9685eff_5 e :=
  met_iff check_93e1e9685eff_5 e
example : tests check_93e1e9685eff_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第四条（节选）　林地建设与保护坚持生态优先、保护优先、合理利用、科学管理、可持续发展的原则。
多项原则分项复核
-/
def check_ea5a2d1917e1_4 : Rule :=
  ⟨"林地建设与保护", "坚持", "生态优先", "保护优先", ["合理利用", "科学管理", "可持续发展"]⟩
theorem rule_ea5a2d1917e1_4 (e : Evidence) :
    review check_ea5a2d1917e1_4 e = .met ↔ confirmed check_ea5a2d1917e1_4 e :=
  met_iff check_ea5a2d1917e1_4 e
example : tests check_ea5a2d1917e1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第四条（节选）　档案工作实行统一领导、分级管理和保守秘密的原则。
并列原则分项复核
-/
def check_f70145dd7620_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理和保守秘密", []⟩
theorem rule_f70145dd7620_4 (e : Evidence) :
    review check_f70145dd7620_4 e = .met ↔ confirmed check_f70145dd7620_4 e :=
  met_iff check_f70145dd7620_4 e
example : tests check_f70145dd7620_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第三条（节选）　气象灾害防御工作应当遵循以人民为中心、科学防御、统筹规划、分级负责的原则，
多项原则分项复核
-/
def check_2fdd046dfc54_3 : Rule :=
  ⟨"气象灾害防御工作应当", "遵循", "以人民为中心", "科学防御", ["统筹规划", "分级负责"]⟩
theorem rule_2fdd046dfc54_3 (e : Evidence) :
    review check_2fdd046dfc54_3 e = .met ↔ confirmed check_2fdd046dfc54_3 e :=
  met_iff check_2fdd046dfc54_3 e
example : tests check_2fdd046dfc54_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第五条（节选）　生活垃圾管理工作遵循减量化、资源化、无害化、城乡一体、统筹规划、科学治理的原则，
多项原则分项复核
-/
def check_06c0477e609c_5 : Rule :=
  ⟨"生活垃圾管理工作", "遵循", "减量化", "资源化", ["无害化", "城乡一体", "统筹规划", "科学治理"]⟩
theorem rule_06c0477e609c_5 (e : Evidence) :
    review check_06c0477e609c_5 e = .met ↔ confirmed check_06c0477e609c_5 e :=
  met_iff check_06c0477e609c_5 e
example : tests check_06c0477e609c_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第七条（节选）　科普是一项社会公益性事业，应坚持长期、稳定、有效发展的原则。
多项原则分项复核
-/
def check_8911e70accc4_7 : Rule :=
  ⟨"科普是一项社会公益性事业，应", "坚持", "长期", "稳定", ["有效发展"]⟩
theorem rule_8911e70accc4_7 (e : Evidence) :
    review check_8911e70accc4_7 e = .met ↔ confirmed check_8911e70accc4_7 e :=
  met_iff check_8911e70accc4_7 e
example : tests check_8911e70accc4_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
