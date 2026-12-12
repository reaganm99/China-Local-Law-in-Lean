import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第七条（节选）　行业协会、商会应当发挥对民营经济发展的各项服务和行业规范作用，市、县（区）人民政府及其有关部门应当鼓励和支持行业协会、商会开展下列活动：（一）组织咨询与培训、信息交流、会展招商、市场开拓以及境内外经济技术交流与合作等活动；（二）参与行业准入资质审查、职业资格认证、登记备案、科技成果鉴定、产品质量认证等事项，定期开展优秀民营经济组织和个人的评比、表彰；
列举前两项分别核对
-/
def check_80aaaaa7d9dc_7 : Rule :=
  ⟨"行业协会、商会应当发挥对民营经济发展的各项服务和行业规范作用，市、县（区）人民政府及其有关部门应当鼓励和支持行业协会、商会开展下列活动", .must, "组织咨询与培训、信息交流、会展招商、市场开拓以及境内外经济技术交流与合作等活动", "参与行业准入资质审查、职业资格认证、登记备案、科技成果鉴定、产品质量认证等事项，定期开展优秀民营经济组织和个人的评比、表彰"⟩
theorem rule_80aaaaa7d9dc_7 (e : Evidence) (i : Position) :
    review check_80aaaaa7d9dc_7 e i = .fulfilled ↔
    e.applies check_80aaaaa7d9dc_7 i (words check_80aaaaa7d9dc_7 i) = .yes ∧
    e.fact check_80aaaaa7d9dc_7 i (words check_80aaaaa7d9dc_7 i) = .yes :=
  positive_iff check_80aaaaa7d9dc_7 e i
example : tests check_80aaaaa7d9dc_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第七条（节选）　市、县（区）设立法治宣传教育领导机构，其主要职责是：（一）贯彻执行有关法治宣传教育的法律、法规、决议、决定；（二）审议法治宣传教育工作规划、计划；
列举前两项归类核对
-/
def check_f7b888c6c7c2_7 : Rule :=
  ⟨"市、县（区）设立法治宣传教育领导机构，其主要职责是", .member, "贯彻执行有关法治宣传教育的法律、法规、决议、决定", "审议法治宣传教育工作规划、计划"⟩
theorem rule_f7b888c6c7c2_7 (e : Evidence) (i : Position) :
    review check_f7b888c6c7c2_7 e i = .listed ↔
    e.applies check_f7b888c6c7c2_7 i (words check_f7b888c6c7c2_7 i) = .yes ∧
    e.fact check_f7b888c6c7c2_7 i (words check_f7b888c6c7c2_7 i) = .yes :=
  positive_iff check_f7b888c6c7c2_7 e i
example : tests check_f7b888c6c7c2_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第八条（节选）　市、县（区）司法行政部门是本级法治宣传教育工作的主管部门，负责法治宣传教育日常工作，其主要职责是：（一）制定并组织实施法治宣传教育规划和年度计划；（二）协调、指导、检查各部门、各单位法治宣传教育工作；
列举前两项归类核对
-/
def check_f7b888c6c7c2_8 : Rule :=
  ⟨"市、县（区）司法行政部门是本级法治宣传教育工作的主管部门，负责法治宣传教育日常工作，其主要职责是", .member, "制定并组织实施法治宣传教育规划和年度计划", "协调、指导、检查各部门、各单位法治宣传教育工作"⟩
theorem rule_f7b888c6c7c2_8 (e : Evidence) (i : Position) :
    review check_f7b888c6c7c2_8 e i = .listed ↔
    e.applies check_f7b888c6c7c2_8 i (words check_f7b888c6c7c2_8 i) = .yes ∧
    e.fact check_f7b888c6c7c2_8 i (words check_f7b888c6c7c2_8 i) = .yes :=
  positive_iff check_f7b888c6c7c2_8 e i
example : tests check_f7b888c6c7c2_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
