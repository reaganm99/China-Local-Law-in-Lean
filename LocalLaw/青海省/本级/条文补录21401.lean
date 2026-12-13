import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第四十六条（节选）　科研机构、大专院校和节能技术服务机构以及其他企事业单位为用能单位提供节能咨询和节能新技术、新工艺、新材料、新设备（产品）等服务，所取得的技术性服务收入享受国家和本省有关优惠政策。
特定人享有权益或待遇的条件
-/
def check_c7cf16e358ea_46 : Rule :=
  ⟨"科研机构、大专院校和节能技术服务机构以及其他企事业单位为用能单位提供节能咨询和节能新技术、新工艺、新材料、新设备（产品）等服务，所取得的技术性服务收入", "本分句依上下文确定的适用主体", "", "国家和本省有关优惠政策", .right⟩
theorem rule_c7cf16e358ea_46 (e : Evidence) :
    review check_c7cf16e358ea_46 e = outcome check_c7cf16e358ea_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7cf16e358ea_46.context = .yes ∧ e.party check_c7cf16e358ea_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7cf16e358ea_46.action = .yes ∧ qualification check_c7cf16e358ea_46 e = .yes :=
  review_iff check_c7cf16e358ea_46 e
example : tests check_c7cf16e358ea_46 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第十八条（节选）　物业的承租人、借用人等物业使用人，根据法律、法规、管理规约、业主大会依法作出的决定，以及其与业主的约定，享有相应权利，履行相应义务。
特定人享有权益或待遇的条件
-/
def check_e5747f0801cf_18 : Rule :=
  ⟨"物业的承租人、借用人等物业使用人，根据法律、法规、管理规约、业主大会依法作出的决定，以及其与业主的约定，", "本分句依上下文确定的适用主体", "", "相应权利", .right⟩
theorem rule_e5747f0801cf_18 (e : Evidence) :
    review check_e5747f0801cf_18 e = outcome check_e5747f0801cf_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5747f0801cf_18.context = .yes ∧ e.party check_e5747f0801cf_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5747f0801cf_18.action = .yes ∧ qualification check_e5747f0801cf_18 e = .yes :=
  review_iff check_e5747f0801cf_18 e
example : tests check_e5747f0801cf_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第五十四条（节选）　地质矿产主管部门及其工作人员对矿业权人要求保密的有关资料负有保密义务。
特定人义务与承担记录
-/
def check_06a1ef19c08b_54 : Rule :=
  ⟨"本条适用范围与共同条件", "地质矿产主管部门及其工作人员对矿业权人要求保密的有关资料", "", "保密义务", .duty⟩
theorem rule_06a1ef19c08b_54 (e : Evidence) :
    review check_06a1ef19c08b_54 e = outcome check_06a1ef19c08b_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_06a1ef19c08b_54.context = .yes ∧ e.party check_06a1ef19c08b_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06a1ef19c08b_54.action = .yes ∧ qualification check_06a1ef19c08b_54 e = .yes :=
  review_iff check_06a1ef19c08b_54 e
example : tests check_06a1ef19c08b_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
