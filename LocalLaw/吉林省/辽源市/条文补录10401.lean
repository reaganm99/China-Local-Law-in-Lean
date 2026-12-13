import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第二十条（节选）　支持发展冰雪竞技运动，创新发展模式，鼓励多元化资本投入，支持创办职业、业余冰雪竞技运动平台。
工作措施与目标分列核对
-/
def check_da4e42fac18c_20 : Rule :=
  ⟨"", ["支持"], "发展冰雪竞技运动，创新发展模式，鼓励多元化资本投入，支持创办职业、业余冰雪竞技运动平台"⟩
theorem rule_da4e42fac18c_20 (e : Evidence) (f : String → Fact) :
    ((review check_da4e42fac18c_20 e).1 = .recorded ↔
      check_da4e42fac18c_20.verbs ≠ [] ∧ e.scope check_da4e42fac18c_20.context = .yes ∧
      e.sameSubject check_da4e42fac18c_20.subject = .yes ∧
      ∀ v ∈ check_da4e42fac18c_20.verbs, e.measure v check_da4e42fac18c_20.subject = .yes) ∧
    review check_da4e42fac18c_20 {e with outcome := f} = ((review check_da4e42fac18c_20 e).1, f check_da4e42fac18c_20.subject) :=
  ⟨recorded_iff check_da4e42fac18c_20 e, outcome_independent check_da4e42fac18c_20 e f⟩
example : tests check_da4e42fac18c_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第二十六条（节选）　引导企业转型升级，支持造雪设备、制冰设备、制冷设备、场地维护设备、场地服务设备、维修保养设备的研发与生产。
工作措施与目标分列核对
-/
def check_da4e42fac18c_26 : Rule :=
  ⟨"", ["引导"], "企业转型升级，支持造雪设备、制冰设备、制冷设备、场地维护设备、场地服务设备、维修保养设备的研发与生产"⟩
theorem rule_da4e42fac18c_26 (e : Evidence) (f : String → Fact) :
    ((review check_da4e42fac18c_26 e).1 = .recorded ↔
      check_da4e42fac18c_26.verbs ≠ [] ∧ e.scope check_da4e42fac18c_26.context = .yes ∧
      e.sameSubject check_da4e42fac18c_26.subject = .yes ∧
      ∀ v ∈ check_da4e42fac18c_26.verbs, e.measure v check_da4e42fac18c_26.subject = .yes) ∧
    review check_da4e42fac18c_26 {e with outcome := f} = ((review check_da4e42fac18c_26 e).1, f check_da4e42fac18c_26.subject) :=
  ⟨recorded_iff check_da4e42fac18c_26 e, outcome_independent check_da4e42fac18c_26 e f⟩
example : tests check_da4e42fac18c_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第八条（节选）　鼓励和扶持供热经营企业和个人进行供热科学技术研究，推广先进的供热用热节能环保技术，推进供热计量，提高供热科学技术、管理水平和供热服务质量。
两项措施逐项核对
-/
def check_8899824e13c3_8 : Rule :=
  ⟨"", ["鼓励", "扶持"], "供热经营企业和个人进行供热科学技术研究，推广先进的供热用热节能环保技术，推进供热计量，提高供热科学技术、管理水平和供热服务质量"⟩
theorem rule_8899824e13c3_8 (e : Evidence) (f : String → Fact) :
    ((review check_8899824e13c3_8 e).1 = .recorded ↔
      check_8899824e13c3_8.verbs ≠ [] ∧ e.scope check_8899824e13c3_8.context = .yes ∧
      e.sameSubject check_8899824e13c3_8.subject = .yes ∧
      ∀ v ∈ check_8899824e13c3_8.verbs, e.measure v check_8899824e13c3_8.subject = .yes) ∧
    review check_8899824e13c3_8 {e with outcome := f} = ((review check_8899824e13c3_8 e).1, f check_8899824e13c3_8.subject) :=
  ⟨recorded_iff check_8899824e13c3_8 e, outcome_independent check_8899824e13c3_8 e f⟩
example : tests check_8899824e13c3_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第二十条（节选）　鼓励行业协会、科研院所、大专院校、企业开展梅花鹿产品入食研究，支持梅花鹿产品进入普通食品原料。
工作措施与目标分列核对
-/
def check_4376fc22870e_20 : Rule :=
  ⟨"", ["鼓励"], "行业协会、科研院所、大专院校、企业开展梅花鹿产品入食研究，支持梅花鹿产品进入普通食品原料"⟩
theorem rule_4376fc22870e_20 (e : Evidence) (f : String → Fact) :
    ((review check_4376fc22870e_20 e).1 = .recorded ↔
      check_4376fc22870e_20.verbs ≠ [] ∧ e.scope check_4376fc22870e_20.context = .yes ∧
      e.sameSubject check_4376fc22870e_20.subject = .yes ∧
      ∀ v ∈ check_4376fc22870e_20.verbs, e.measure v check_4376fc22870e_20.subject = .yes) ∧
    review check_4376fc22870e_20 {e with outcome := f} = ((review check_4376fc22870e_20 e).1, f check_4376fc22870e_20.subject) :=
  ⟨recorded_iff check_4376fc22870e_20 e, outcome_independent check_4376fc22870e_20 e f⟩
example : tests check_4376fc22870e_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第六条（节选）　乡镇人民政府、街道办事处组织对河道管理相邻区内垃圾实施治理。
工作措施与目标分列核对
-/
def check_5e7102f40bf4_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", ["组织"], "对河道管理相邻区内垃圾实施治理"⟩
theorem rule_5e7102f40bf4_6 (e : Evidence) (f : String → Fact) :
    ((review check_5e7102f40bf4_6 e).1 = .recorded ↔
      check_5e7102f40bf4_6.verbs ≠ [] ∧ e.scope check_5e7102f40bf4_6.context = .yes ∧
      e.sameSubject check_5e7102f40bf4_6.subject = .yes ∧
      ∀ v ∈ check_5e7102f40bf4_6.verbs, e.measure v check_5e7102f40bf4_6.subject = .yes) ∧
    review check_5e7102f40bf4_6 {e with outcome := f} = ((review check_5e7102f40bf4_6 e).1, f check_5e7102f40bf4_6.subject) :=
  ⟨recorded_iff check_5e7102f40bf4_6 e, outcome_independent check_5e7102f40bf4_6 e f⟩
example : tests check_5e7102f40bf4_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
