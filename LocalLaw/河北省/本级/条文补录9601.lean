import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第二十一条（节选）　自贸试验区应当建立与国际贸易投资规则相衔接的制度框架和监管模式，推动贸易转型升级。
核对同一事项的多项行动记录
-/
def check_655c23a0381a_21 : Rule :=
  ⟨"自贸试验区应当", ["建立与国际贸易投资规则相衔接的制度框架和监管模式", "推动贸易转型升级"]⟩
theorem rule_655c23a0381a_21 (e : Evidence) :
    (review check_655c23a0381a_21 e = .supported ↔
      check_655c23a0381a_21.actions ≠ [] ∧ e.scope check_655c23a0381a_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_655c23a0381a_21.actions, e.action s = .yes) ∧
    (review check_655c23a0381a_21 e = .gap ↔
      check_655c23a0381a_21.actions ≠ [] ∧ e.scope check_655c23a0381a_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_655c23a0381a_21.actions, e.action s = .no) :=
  outcomes check_655c23a0381a_21 e
example : tests check_655c23a0381a_21 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第六条（节选）　各级宣传部门应当广泛开展反对餐饮浪费宣传报道，弘扬先进典型，加强公益广告宣传，积极倡导绿色节约的生活方式。
核对同一事项的多项行动记录
-/
def check_18b160e79133_6 : Rule :=
  ⟨"各级宣传部门应当", ["广泛开展反对餐饮浪费宣传报道", "弘扬先进典型", "加强公益广告宣传", "积极倡导绿色节约的生活方式"]⟩
theorem rule_18b160e79133_6 (e : Evidence) :
    (review check_18b160e79133_6 e = .supported ↔
      check_18b160e79133_6.actions ≠ [] ∧ e.scope check_18b160e79133_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_18b160e79133_6.actions, e.action s = .yes) ∧
    (review check_18b160e79133_6 e = .gap ↔
      check_18b160e79133_6.actions ≠ [] ∧ e.scope check_18b160e79133_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_18b160e79133_6.actions, e.action s = .no) :=
  outcomes check_18b160e79133_6 e
example : tests check_18b160e79133_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第二十八条（节选）　县级以上人民政府应当明确本级政务数据共享管理机构，统筹管理本行政区域内政务数据共享工作。
核对同一事项的多项行动记录
-/
def check_c9b994ca9f88_28 : Rule :=
  ⟨"县级以上人民政府应当", ["明确本级政务数据共享管理机构", "统筹管理本行政区域内政务数据共享工作"]⟩
theorem rule_c9b994ca9f88_28 (e : Evidence) :
    (review check_c9b994ca9f88_28 e = .supported ↔
      check_c9b994ca9f88_28.actions ≠ [] ∧ e.scope check_c9b994ca9f88_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c9b994ca9f88_28.actions, e.action s = .yes) ∧
    (review check_c9b994ca9f88_28 e = .gap ↔
      check_c9b994ca9f88_28.actions ≠ [] ∧ e.scope check_c9b994ca9f88_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c9b994ca9f88_28.actions, e.action s = .no) :=
  outcomes check_c9b994ca9f88_28 e
example : tests check_c9b994ca9f88_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第二十二条（节选）　市场监督管理、体育主管部门应当加强对体育经营活动的监督管理，支持体育活动经营者建立行业自律组织，促进体育市场主体自我约束、诚信经营。
核对同一事项的多项行动记录
-/
def check_0ddd2fef7141_22 : Rule :=
  ⟨"市场监督管理、体育主管部门应当", ["加强对体育经营活动的监督管理", "支持体育活动经营者建立行业自律组织", "促进体育市场主体自我约束、诚信经营"]⟩
theorem rule_0ddd2fef7141_22 (e : Evidence) :
    (review check_0ddd2fef7141_22 e = .supported ↔
      check_0ddd2fef7141_22.actions ≠ [] ∧ e.scope check_0ddd2fef7141_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0ddd2fef7141_22.actions, e.action s = .yes) ∧
    (review check_0ddd2fef7141_22 e = .gap ↔
      check_0ddd2fef7141_22.actions ≠ [] ∧ e.scope check_0ddd2fef7141_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0ddd2fef7141_22.actions, e.action s = .no) :=
  outcomes check_0ddd2fef7141_22 e
example : tests check_0ddd2fef7141_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第三条（节选）　生活垃圾分类管理应当坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，建立生活垃圾分类投放、分类收集、分类运输、分类处理的全程分类管理系统，促进生活垃圾减量化、资源化、无害化。
核对同一事项的多项行动记录
-/
def check_8b9a2175b1ed_3 : Rule :=
  ⟨"生活垃圾分类管理应当", ["坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则", "建立生活垃圾分类投放、分类收集、分类运输、分类处理的全程分类管理系统", "促进生活垃圾减量化、资源化、无害化"]⟩
theorem rule_8b9a2175b1ed_3 (e : Evidence) :
    (review check_8b9a2175b1ed_3 e = .supported ↔
      check_8b9a2175b1ed_3.actions ≠ [] ∧ e.scope check_8b9a2175b1ed_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8b9a2175b1ed_3.actions, e.action s = .yes) ∧
    (review check_8b9a2175b1ed_3 e = .gap ↔
      check_8b9a2175b1ed_3.actions ≠ [] ∧ e.scope check_8b9a2175b1ed_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8b9a2175b1ed_3.actions, e.action s = .no) :=
  outcomes check_8b9a2175b1ed_3 e
example : tests check_8b9a2175b1ed_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第十五条（节选）　省通信管理部门、县级以上网信部门、县级以上人民政府农业农村主管部门等应当加快农村地区数字基础设施建设，强化传统基础设施数字化改造和数字基础设施优化升级，推进县域内城乡数字设施一体化，提高乡村光纤网络、移动网络建设水平和覆盖水平，加快数字乡村建设。
核对同一事项的多项行动记录
-/
def check_85c95cf21135_15 : Rule :=
  ⟨"省通信管理部门、县级以上网信部门、县级以上人民政府农业农村主管部门等应当", ["加快农村地区数字基础设施建设", "强化传统基础设施数字化改造和数字基础设施优化升级", "推进县域内城乡数字设施一体化", "提高乡村光纤网络、移动网络建设水平和覆盖水平", "加快数字乡村建设"]⟩
theorem rule_85c95cf21135_15 (e : Evidence) :
    (review check_85c95cf21135_15 e = .supported ↔
      check_85c95cf21135_15.actions ≠ [] ∧ e.scope check_85c95cf21135_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_85c95cf21135_15.actions, e.action s = .yes) ∧
    (review check_85c95cf21135_15 e = .gap ↔
      check_85c95cf21135_15.actions ≠ [] ∧ e.scope check_85c95cf21135_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_85c95cf21135_15.actions, e.action s = .no) :=
  outcomes check_85c95cf21135_15 e
example : tests check_85c95cf21135_15 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第八条（节选）　民用机场所在地各级人民政府、民用机场运营人应当加强民用机场管理和保护法律、法规以及相关知识的宣传普及，增强公众民用机场保护意识。
核对同一事项的多项行动记录
-/
def check_31b9e74b77e8_8 : Rule :=
  ⟨"民用机场所在地各级人民政府、民用机场运营人应当", ["加强民用机场管理和保护法律、法规以及相关知识的宣传普及", "增强公众民用机场保护意识"]⟩
theorem rule_31b9e74b77e8_8 (e : Evidence) :
    (review check_31b9e74b77e8_8 e = .supported ↔
      check_31b9e74b77e8_8.actions ≠ [] ∧ e.scope check_31b9e74b77e8_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_31b9e74b77e8_8.actions, e.action s = .yes) ∧
    (review check_31b9e74b77e8_8 e = .gap ↔
      check_31b9e74b77e8_8.actions ≠ [] ∧ e.scope check_31b9e74b77e8_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_31b9e74b77e8_8.actions, e.action s = .no) :=
  outcomes check_31b9e74b77e8_8 e
example : tests check_31b9e74b77e8_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第十六条（节选）　因经营性活动需要提供水文专项咨询服务的，当事人双方应当签订有偿服务合同，明确双方的权利和义务。
核对同一事项的多项行动记录
-/
def check_27b0267123e0_16 : Rule :=
  ⟨"因经营性活动需要提供水文专项咨询服务的，当事人双方应当", ["签订有偿服务合同", "明确双方的权利和义务"]⟩
theorem rule_27b0267123e0_16 (e : Evidence) :
    (review check_27b0267123e0_16 e = .supported ↔
      check_27b0267123e0_16.actions ≠ [] ∧ e.scope check_27b0267123e0_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_27b0267123e0_16.actions, e.action s = .yes) ∧
    (review check_27b0267123e0_16 e = .gap ↔
      check_27b0267123e0_16.actions ≠ [] ∧ e.scope check_27b0267123e0_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_27b0267123e0_16.actions, e.action s = .no) :=
  outcomes check_27b0267123e0_16 e
example : tests check_27b0267123e0_16 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第五十一条（节选）　依法成立的邮政企业管理协会、快递行业协会、集邮协会、直邮协会等行业社会团体，应当自觉接受邮政管理部门的监督管理，发挥服务企业和行业自律作用，促进邮政业的健康发展。
核对同一事项的多项行动记录
-/
def check_65ee4754b1f2_51 : Rule :=
  ⟨"依法成立的邮政企业管理协会、快递行业协会、集邮协会、直邮协会等行业社会团体，应当", ["自觉接受邮政管理部门的监督管理", "发挥服务企业和行业自律作用", "促进邮政业的健康发展"]⟩
theorem rule_65ee4754b1f2_51 (e : Evidence) :
    (review check_65ee4754b1f2_51 e = .supported ↔
      check_65ee4754b1f2_51.actions ≠ [] ∧ e.scope check_65ee4754b1f2_51.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_65ee4754b1f2_51.actions, e.action s = .yes) ∧
    (review check_65ee4754b1f2_51 e = .gap ↔
      check_65ee4754b1f2_51.actions ≠ [] ∧ e.scope check_65ee4754b1f2_51.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_65ee4754b1f2_51.actions, e.action s = .no) :=
  outcomes check_65ee4754b1f2_51 e
example : tests check_65ee4754b1f2_51 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第十七条（节选）　雄安新区应当坚持数字城市与现实城市同步规划、同步建设，加强智能基础设施建设，积极推广智能化应用服务，构建城市智能运行模式和智能治理体系，健全大数据资产管理体系，建设全球领先的智慧城市。
核对同一事项的多项行动记录
-/
def check_c3cbbfd622d8_17 : Rule :=
  ⟨"雄安新区应当", ["坚持数字城市与现实城市同步规划、同步建设", "加强智能基础设施建设", "积极推广智能化应用服务", "构建城市智能运行模式和智能治理体系", "健全大数据资产管理体系", "建设全球领先的智慧城市"]⟩
theorem rule_c3cbbfd622d8_17 (e : Evidence) :
    (review check_c3cbbfd622d8_17 e = .supported ↔
      check_c3cbbfd622d8_17.actions ≠ [] ∧ e.scope check_c3cbbfd622d8_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c3cbbfd622d8_17.actions, e.action s = .yes) ∧
    (review check_c3cbbfd622d8_17 e = .gap ↔
      check_c3cbbfd622d8_17.actions ≠ [] ∧ e.scope check_c3cbbfd622d8_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c3cbbfd622d8_17.actions, e.action s = .no) :=
  outcomes check_c3cbbfd622d8_17 e
example : tests check_c3cbbfd622d8_17 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
