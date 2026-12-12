import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第三条（节选）　不动产登记实行统一登记制度，遵循严格管理、稳定连续、方便群众的原则。
多项原则分项复核
-/
def check_7def60b050f4_3 : Rule :=
  ⟨"不动产登记实行统一登记制度，", "遵循", "严格管理", "稳定连续", ["方便群众"]⟩
theorem rule_7def60b050f4_3 (e : Evidence) :
    review check_7def60b050f4_3 e = .met ↔ confirmed check_7def60b050f4_3 e :=
  met_iff check_7def60b050f4_3 e
example : tests check_7def60b050f4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第三条（节选）　优化广州营商环境应当坚持市场化、法治化、国际化、便利化原则，
多项原则分项复核
-/
def check_0b518ae15e59_3 : Rule :=
  ⟨"优化广州营商环境应当", "坚持", "市场化", "法治化", ["国际化", "便利化"]⟩
theorem rule_0b518ae15e59_3 (e : Evidence) :
    review check_0b518ae15e59_3 e = .met ↔ confirmed check_0b518ae15e59_3 e :=
  met_iff check_0b518ae15e59_3 e
example : tests check_0b518ae15e59_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第五十五条（节选）　农村集中式供水按照补偿成本、公平负担的原则，
并列原则分项复核
-/
def check_4e2181b9fd90_55 : Rule :=
  ⟨"农村集中式供水", "按照", "补偿成本", "公平负担", []⟩
theorem rule_4e2181b9fd90_55 (e : Evidence) :
    review check_4e2181b9fd90_55 e = .met ↔ confirmed check_4e2181b9fd90_55 e :=
  met_iff check_4e2181b9fd90_55 e
example : tests check_4e2181b9fd90_55 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第十条（节选）　编制广州市公园建设与保护专项规划，应当遵循分布均衡、功能完备的原则，
并列原则分项复核
-/
def check_7f49e8eb3eca_10 : Rule :=
  ⟨"编制广州市公园建设与保护专项规划，应当", "遵循", "分布均衡", "功能完备", []⟩
theorem rule_7f49e8eb3eca_10 (e : Evidence) :
    review check_7f49e8eb3eca_10 e = .met ↔ confirmed check_7f49e8eb3eca_10 e :=
  met_iff check_7f49e8eb3eca_10 e
example : tests check_7f49e8eb3eca_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第三条（节选）　反餐饮浪费坚持厉行节约、反对浪费的方针，遵循政府引导、部门监管、属地管理、行业自律、单位主责、人人有责、社会监督的原则。
多项原则分项复核
-/
def check_dda2d2695802_3 : Rule :=
  ⟨"反餐饮浪费坚持厉行节约、反对浪费的方针，", "遵循", "政府引导", "部门监管", ["属地管理", "行业自律", "单位主责", "人人有责", "社会监督"]⟩
theorem rule_dda2d2695802_3 (e : Evidence) :
    review check_dda2d2695802_3 e = .met ↔ confirmed check_dda2d2695802_3 e :=
  met_iff check_dda2d2695802_3 e
example : tests check_dda2d2695802_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第二条（节选）　制定和实施国土空间规划遵循以人为本、生态优先、底线思维、系统治理、区域协调、因地制宜的原则。
多项原则分项复核
-/
def check_394abda6a156_2 : Rule :=
  ⟨"制定和实施国土空间规划", "遵循", "以人为本", "生态优先", ["底线思维", "系统治理", "区域协调", "因地制宜"]⟩
theorem rule_394abda6a156_2 (e : Evidence) :
    review check_394abda6a156_2 e = .met ↔ confirmed check_394abda6a156_2 e :=
  met_iff check_394abda6a156_2 e
example : tests check_394abda6a156_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第三条（节选）　旅游业发展应当体现广州特色，与经济社会发展相协调，遵循以人为本、规划引导、科学和可持续发展的原则，
多项原则分项复核
-/
def check_f7b9a5611aae_3 : Rule :=
  ⟨"旅游业发展应当体现广州特色，与经济社会发展相协调，", "遵循", "以人为本", "规划引导", ["科学和可持续发展"]⟩
theorem rule_f7b9a5611aae_3 (e : Evidence) :
    review check_f7b9a5611aae_3 e = .met ↔ confirmed check_f7b9a5611aae_3 e :=
  met_iff check_f7b9a5611aae_3 e
example : tests check_f7b9a5611aae_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第三条（节选）　本市水域市容环境卫生管理工作遵循统一领导、分级管理、部门协作、社会监督的原则。
多项原则分项复核
-/
def check_d3b001ac09d2_3 : Rule :=
  ⟨"本市水域市容环境卫生管理工作", "遵循", "统一领导", "分级管理", ["部门协作", "社会监督"]⟩
theorem rule_d3b001ac09d2_3 (e : Evidence) :
    review check_d3b001ac09d2_3 e = .met ↔ confirmed check_d3b001ac09d2_3 e :=
  met_iff check_d3b001ac09d2_3 e
example : tests check_d3b001ac09d2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第十一条（节选）　划定物业服务区域应当遵循规划在先、自然分割、功能完善、便民利民的原则，
多项原则分项复核
-/
def check_0297df22a88d_11 : Rule :=
  ⟨"划定物业服务区域应当", "遵循", "规划在先", "自然分割", ["功能完善", "便民利民"]⟩
theorem rule_0297df22a88d_11 (e : Evidence) :
    review check_0297df22a88d_11 e = .met ↔ confirmed check_0297df22a88d_11 e :=
  met_iff check_0297df22a88d_11 e
example : tests check_0297df22a88d_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第三条（节选）　生态环境保护遵循绿色发展、人与自然和谐共生的理念，坚持保护优先、预防为主、系统治理、社会共治、损害担责的原则。
多项原则分项复核
-/
def check_369481497de3_3 : Rule :=
  ⟨"生态环境保护遵循绿色发展、人与自然和谐共生的理念，", "坚持", "保护优先", "预防为主", ["系统治理", "社会共治", "损害担责"]⟩
theorem rule_369481497de3_3 (e : Evidence) :
    review check_369481497de3_3 e = .met ↔ confirmed check_369481497de3_3 e :=
  met_iff check_369481497de3_3 e
example : tests check_369481497de3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第三十二条（节选）　管委会应当按照公开透明、高效便利的原则，
并列原则分项复核
-/
def check_fcb849798720_32 : Rule :=
  ⟨"管委会应当", "按照", "公开透明", "高效便利", []⟩
theorem rule_fcb849798720_32 (e : Evidence) :
    review check_fcb849798720_32 e = .met ↔ confirmed check_fcb849798720_32 e :=
  met_iff check_fcb849798720_32 e
example : tests check_fcb849798720_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
