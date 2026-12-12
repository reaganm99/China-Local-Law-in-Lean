import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第十一条（节选）　土地治理项目区内禁止下列行为：（一）擅自砍伐或者移植、毁坏树木；（二）毁坏生产路、桥涵；
列举前两项禁止核对
-/
def check_214e34e24580_11 : Rule :=
  ⟨"土地治理项目区内禁止下列行为", .ban, "擅自砍伐或者移植、毁坏树木", "毁坏生产路、桥涵"⟩
theorem rule_214e34e24580_11 (e : Evidence) (i : Position) :
    review check_214e34e24580_11 e i = .prohibited ↔
    e.applies check_214e34e24580_11 i (words check_214e34e24580_11 i) = .yes ∧
    e.fact check_214e34e24580_11 i (words check_214e34e24580_11 i) = .yes :=
  positive_iff check_214e34e24580_11 e i
example : tests check_214e34e24580_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第十二条（节选）　勘测规划档案包括：（一）编制国土空间规划所需要的工程地质、水文地质普查以及详细成果副本；（二）编制国土空间规划所需要的控制测量、地形测量、摄影测量、工程测量成果副本；
列举前两项归类核对
-/
def check_acc2d22a4989_12 : Rule :=
  ⟨"勘测规划档案包括", .member, "编制国土空间规划所需要的工程地质、水文地质普查以及详细成果副本", "编制国土空间规划所需要的控制测量、地形测量、摄影测量、工程测量成果副本"⟩
theorem rule_acc2d22a4989_12 (e : Evidence) (i : Position) :
    review check_acc2d22a4989_12 e i = .listed ↔
    e.applies check_acc2d22a4989_12 i (words check_acc2d22a4989_12 i) = .yes ∧
    e.fact check_acc2d22a4989_12 i (words check_acc2d22a4989_12 i) = .yes :=
  positive_iff check_acc2d22a4989_12 e i
example : tests check_acc2d22a4989_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第十条（节选）　志愿者联合会、志愿者协会的主要职责：（一）制定志愿者联合会、志愿者协会章程；（二）制定志愿服务工作制度；
列举前两项归类核对
-/
def check_f9c9473f78d8_10 : Rule :=
  ⟨"志愿者联合会、志愿者协会的主要职责", .member, "制定志愿者联合会、志愿者协会章程", "制定志愿服务工作制度"⟩
theorem rule_f9c9473f78d8_10 (e : Evidence) (i : Position) :
    review check_f9c9473f78d8_10 e i = .listed ↔
    e.applies check_f9c9473f78d8_10 i (words check_f9c9473f78d8_10 i) = .yes ∧
    e.fact check_f9c9473f78d8_10 i (words check_f9c9473f78d8_10 i) = .yes :=
  positive_iff check_f9c9473f78d8_10 e i
example : tests check_f9c9473f78d8_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第十五条（节选）　志愿者享有以下权利：（一）获得志愿服务的相关信息；（二）对志愿服务组织的工作提出建议、批评；
列举前两项归类核对
-/
def check_f9c9473f78d8_15 : Rule :=
  ⟨"志愿者享有以下权利", .member, "获得志愿服务的相关信息", "对志愿服务组织的工作提出建议、批评"⟩
theorem rule_f9c9473f78d8_15 (e : Evidence) (i : Position) :
    review check_f9c9473f78d8_15 e i = .listed ↔
    e.applies check_f9c9473f78d8_15 i (words check_f9c9473f78d8_15 i) = .yes ∧
    e.fact check_f9c9473f78d8_15 i (words check_f9c9473f78d8_15 i) = .yes :=
  positive_iff check_f9c9473f78d8_15 e i
example : tests check_f9c9473f78d8_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第十六条（节选）　志愿者应当履行以下义务：（一）遵守志愿服务组织的章程和管理制度；（二）履行志愿服务承诺，完成志愿服务组织安排的志愿服务活动；
列举前两项分别核对
-/
def check_f9c9473f78d8_16 : Rule :=
  ⟨"志愿者应当履行以下义务", .must, "遵守志愿服务组织的章程和管理制度", "履行志愿服务承诺，完成志愿服务组织安排的志愿服务活动"⟩
theorem rule_f9c9473f78d8_16 (e : Evidence) (i : Position) :
    review check_f9c9473f78d8_16 e i = .fulfilled ↔
    e.applies check_f9c9473f78d8_16 i (words check_f9c9473f78d8_16 i) = .yes ∧
    e.fact check_f9c9473f78d8_16 i (words check_f9c9473f78d8_16 i) = .yes :=
  positive_iff check_f9c9473f78d8_16 e i
example : tests check_f9c9473f78d8_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第十八条（节选）　本条例所称业主还包括：（一）尚未登记取得所有权，但基于买卖、赠与、拆迁补偿等旨在转移所有权的法律行为，已经合法占有建筑物专有部分的单位或者个人；（二）因人民法院、仲裁机构的生效法律文书取得建筑物专有部分所有权的单位或者个人；
列举前两项归类核对
-/
def check_a19fcb1ab656_18 : Rule :=
  ⟨"本条例所称业主还包括", .member, "尚未登记取得所有权，但基于买卖、赠与、拆迁补偿等旨在转移所有权的法律行为，已经合法占有建筑物专有部分的单位或者个人", "因人民法院、仲裁机构的生效法律文书取得建筑物专有部分所有权的单位或者个人"⟩
theorem rule_a19fcb1ab656_18 (e : Evidence) (i : Position) :
    review check_a19fcb1ab656_18 e i = .listed ↔
    e.applies check_a19fcb1ab656_18 i (words check_a19fcb1ab656_18 i) = .yes ∧
    e.fact check_a19fcb1ab656_18 i (words check_a19fcb1ab656_18 i) = .yes :=
  positive_iff check_a19fcb1ab656_18 e i
example : tests check_a19fcb1ab656_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
