import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第二条（节选）　城市公共交通是公益性事业，应当优先发展。
履行方式限定核对
-/
def check_77ce5fab741e_2 : Rule :=
  ⟨"城市公共交通是公益性事业，应当", "发展", .priority, none⟩
theorem rule_77ce5fab741e_2 (e : Evidence) :
    review check_77ce5fab741e_2 e = .met ↔ fulfilled check_77ce5fab741e_2 e :=
  met_iff check_77ce5fab741e_2 e
example : tests check_77ce5fab741e_2 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第二十二条（节选）　建筑物的所有权人、使用权人和物业服务企业向住房城乡建设等有关主管部门、施工图审查机构或者城建档案管理机构等查询建筑物的抗震设防情况，相关单位应当如实提供。
履行方式限定核对
-/
def check_d8e6ea65a6e3_22 : Rule :=
  ⟨"建筑物的所有权人、使用权人和物业服务企业向住房城乡建设等有关主管部门、施工图审查机构或者城建档案管理机构等查询建筑物的抗震设防情况，相关单位应当", "提供", .truthful, none⟩
theorem rule_d8e6ea65a6e3_22 (e : Evidence) :
    review check_d8e6ea65a6e3_22 e = .met ↔ fulfilled check_d8e6ea65a6e3_22 e :=
  met_iff check_d8e6ea65a6e3_22 e
example : tests check_d8e6ea65a6e3_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第二十六条（节选）　进行建设开发决策或者审批建设项目，应当优先考虑自然资源条件、生态环境的承载能力和保护水平，
履行方式限定核对
-/
def check_870b444ca203_26 : Rule :=
  ⟨"进行建设开发决策或者审批建设项目，应当", "考虑自然资源条件、生态环境的承载能力和保护水平", .priority, none⟩
theorem rule_870b444ca203_26 (e : Evidence) :
    review check_870b444ca203_26 e = .met ↔ fulfilled check_870b444ca203_26 e :=
  met_iff check_870b444ca203_26 e
example : tests check_870b444ca203_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第三十条（节选）　既有民用建筑节能改造，应当优先采用遮阳、保温、通风的低成本改造方法和改造用能设备等节能效果显著的措施。
履行方式限定核对
-/
def check_83ead596ad44_30 : Rule :=
  ⟨"既有民用建筑节能改造，应当", "采用遮阳、保温、通风的低成本改造方法和改造用能设备等节能效果显著的措施", .priority, none⟩
theorem rule_83ead596ad44_30 (e : Evidence) :
    review check_83ead596ad44_30 e = .met ↔ fulfilled check_83ead596ad44_30 e :=
  met_iff check_83ead596ad44_30 e
example : tests check_83ead596ad44_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第十七条（节选）　载货汽车驾驶人应当主动告知装货单位或者作业人员车辆核载质量，
履行方式限定核对
-/
def check_ff29260a9f8b_17 : Rule :=
  ⟨"载货汽车驾驶人应当", "告知装货单位或者作业人员车辆核载质量", .proactive, none⟩
theorem rule_ff29260a9f8b_17 (e : Evidence) :
    review check_ff29260a9f8b_17 e = .met ↔ fulfilled check_ff29260a9f8b_17 e :=
  met_iff check_ff29260a9f8b_17 e
example : tests check_ff29260a9f8b_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第六条（节选）　阿哈水库流域国土空间保护利用专项规划应当优先布局环阿哈水库截污管网、污水处理设施等基础设施和人工湿地。
履行方式限定核对
-/
def check_97601d8be6a2_6 : Rule :=
  ⟨"阿哈水库流域国土空间保护利用专项规划应当", "布局环阿哈水库截污管网、污水处理设施等基础设施和人工湿地", .priority, none⟩
theorem rule_97601d8be6a2_6 (e : Evidence) :
    review check_97601d8be6a2_6 e = .met ↔ fulfilled check_97601d8be6a2_6 e :=
  met_iff check_97601d8be6a2_6 e
example : tests check_97601d8be6a2_6 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第十一条（节选）　管理机构、生态环境主管部门有权对排污单位进行现场检查，被检查单位应当如实反映情况，
履行方式限定核对
-/
def check_97601d8be6a2_11 : Rule :=
  ⟨"管理机构、生态环境主管部门有权对排污单位进行现场检查，被检查单位应当", "反映情况", .truthful, none⟩
theorem rule_97601d8be6a2_11 (e : Evidence) :
    review check_97601d8be6a2_11 e = .met ↔ fulfilled check_97601d8be6a2_11 e :=
  met_iff check_97601d8be6a2_11 e
example : tests check_97601d8be6a2_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
