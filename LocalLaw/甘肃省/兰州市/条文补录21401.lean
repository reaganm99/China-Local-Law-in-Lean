import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第十条（节选）　业主对建筑物专有部分以外的共有部分，享有权利，承担义务；
特定人享有权益或待遇的条件
-/
def check_1688784fbd3c_10 : Rule :=
  ⟨"业主对建筑物专有部分以外的共有部分，", "本分句依上下文确定的适用主体", "", "权利", .right⟩
theorem rule_1688784fbd3c_10 (e : Evidence) :
    review check_1688784fbd3c_10 e = outcome check_1688784fbd3c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1688784fbd3c_10.context = .yes ∧ e.party check_1688784fbd3c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1688784fbd3c_10.action = .yes ∧ qualification check_1688784fbd3c_10 e = .yes :=
  review_iff check_1688784fbd3c_10 e
example : tests check_1688784fbd3c_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第十一条（节选）　建筑物专有部分的承租人、借用人等物业使用人，根据法律、法规、管理规约、业主大会依法作出的决定，以及其与业主的约定，享有相应权利，承担相应义务。
特定人享有权益或待遇的条件
-/
def check_1688784fbd3c_11 : Rule :=
  ⟨"建筑物专有部分的承租人、借用人等物业使用人，根据法律、法规、管理规约、业主大会依法作出的决定，以及其与业主的约定，", "本分句依上下文确定的适用主体", "", "相应权利", .right⟩
theorem rule_1688784fbd3c_11 (e : Evidence) :
    review check_1688784fbd3c_11 e = outcome check_1688784fbd3c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1688784fbd3c_11.context = .yes ∧ e.party check_1688784fbd3c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1688784fbd3c_11.action = .yes ∧ qualification check_1688784fbd3c_11 e = .yes :=
  review_iff check_1688784fbd3c_11 e
example : tests check_1688784fbd3c_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第十九条（节选）　开发区内的企事业单位享受国家级经济技术开发区、高新技术开发区等国家规定的各类优惠政策以及省、市人民政府和开发区管委会制定的各项扶持和鼓励政策。
特定人享有权益或待遇的条件
-/
def check_b0d80e4bd7f5_19 : Rule :=
  ⟨"本条适用范围与共同条件", "开发区内的企事业单位", "", "国家级经济技术开发区、高新技术开发区等国家规定的各类优惠政策以及省、市人民政府和开发区管委会制定的各项扶持和鼓励政策", .right⟩
theorem rule_b0d80e4bd7f5_19 (e : Evidence) :
    review check_b0d80e4bd7f5_19 e = outcome check_b0d80e4bd7f5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0d80e4bd7f5_19.context = .yes ∧ e.party check_b0d80e4bd7f5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0d80e4bd7f5_19.action = .yes ∧ qualification check_b0d80e4bd7f5_19 e = .yes :=
  review_iff check_b0d80e4bd7f5_19 e
example : tests check_b0d80e4bd7f5_19 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
