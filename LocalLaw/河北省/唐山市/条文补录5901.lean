import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第二十七条（节选）　农村公路绿化工作应当纳入当地政府绿化计划，由当地人民政府组织有关部门及公路两侧的单位和个人，按照谁种植、谁管理、谁受益的原则，
多项原则分项复核
-/
def check_ac3e881e7463_27 : Rule :=
  ⟨"农村公路绿化工作应当纳入当地政府绿化计划，由当地人民政府组织有关部门及公路两侧的单位和个人，", "按照", "谁种植", "谁管理", ["谁受益"]⟩
theorem rule_ac3e881e7463_27 (e : Evidence) :
    review check_ac3e881e7463_27 e = .met ↔ confirmed check_ac3e881e7463_27 e :=
  met_iff check_ac3e881e7463_27 e
example : tests check_ac3e881e7463_27 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第十条（节选）　常委会法制工作机构拟定立法规划和立法计划建议草案，应当坚持立改废释并举，突出重点、统筹兼顾，遵循事关改革发展稳定重大决策项目优先、关系人民群众切身利益项目优先、地方发展迫切需要且条件成熟项目优先的原则。
多项原则分项复核
-/
def check_f42f8f9dbd44_10 : Rule :=
  ⟨"常委会法制工作机构拟定立法规划和立法计划建议草案，应当坚持立改废释并举，突出重点、统筹兼顾，", "遵循", "事关改革发展稳定重大决策项目优先", "关系人民群众切身利益项目优先", ["地方发展迫切需要且条件成熟项目优先"]⟩
theorem rule_f42f8f9dbd44_10 (e : Evidence) :
    review check_f42f8f9dbd44_10 e = .met ↔ confirmed check_f42f8f9dbd44_10 e :=
  met_iff check_f42f8f9dbd44_10 e
example : tests check_f42f8f9dbd44_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第二十条（节选）　供排水坚持统一调配、分级管理、保证重点、兼顾一般的原则，
多项原则分项复核
-/
def check_1e9999bb8be1_20 : Rule :=
  ⟨"供排水", "坚持", "统一调配", "分级管理", ["保证重点", "兼顾一般"]⟩
theorem rule_1e9999bb8be1_20 (e : Evidence) :
    review check_1e9999bb8be1_20 e = .met ↔ confirmed check_1e9999bb8be1_20 e :=
  met_iff check_1e9999bb8be1_20 e
example : tests check_1e9999bb8be1_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第三条（节选）　本市港口管理实行一港一政、科学规划、市场运作、规范服务的原则。
多项原则分项复核
-/
def check_931d96bd138a_3 : Rule :=
  ⟨"本市港口管理", "实行", "一港一政", "科学规划", ["市场运作", "规范服务"]⟩
theorem rule_931d96bd138a_3 (e : Evidence) :
    review check_931d96bd138a_3 e = .met ↔ confirmed check_931d96bd138a_3 e :=
  met_iff check_931d96bd138a_3 e
example : tests check_931d96bd138a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第十二条（节选）　文物藏品的保护与管理应当遵循安全、科学、规范的原则，
多项原则分项复核
-/
def check_6b15441ca0f6_12 : Rule :=
  ⟨"文物藏品的保护与管理应当", "遵循", "安全", "科学", ["规范"]⟩
theorem rule_6b15441ca0f6_12 (e : Evidence) :
    review check_6b15441ca0f6_12 e = .met ↔ confirmed check_6b15441ca0f6_12 e :=
  met_iff check_6b15441ca0f6_12 e
example : tests check_6b15441ca0f6_12 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
