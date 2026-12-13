import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第三十六条（节选）　区（市）县人民政府及其有关部门、市级有关部门不得新建政务服务受理系统和网上办事大厅，已建系统应当与“天府蓉易办”平台全面整合联通，逐步实现与国家和四川省一体化政务服务平台互联互通。
同句分段核对禁止与义务
-/
def check_aafa900937ca_36 : Rule :=
  ⟨⟨"区（市）县人民政府及其有关部门、市级有关部门", .ban, "新建政务服务受理系统和网上办事大厅"⟩, ⟨"已建系统", .duty, "与“天府蓉易办”平台全面整合联通，逐步实现与国家和四川省一体化政务服务平台互联互通"⟩⟩
theorem rule_aafa900937ca_36 (a b : Evidence) :
    review check_aafa900937ca_36 a b =
      (interpret check_aafa900937ca_36.first.mode .yes, interpret check_aafa900937ca_36.second.mode .yes) ↔
      (a.applies check_aafa900937ca_36.first = .yes ∧ a.occurrence check_aafa900937ca_36.first = .yes) ∧
      (b.applies check_aafa900937ca_36.second = .yes ∧ b.occurrence check_aafa900937ca_36.second = .yes) :=
  review_iff check_aafa900937ca_36 a b
example : tests check_aafa900937ca_36 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第五十九条（节选）　市辖区和市人民政府确定的特定区域以及其他有条件的区域，新建的各类管线应当敷设于地下空间，已建的架空高压电力、路灯照明、通讯、广播电视、燃气等管线应当逐步改造为地下敷设。
同句分段核对义务与义务
-/
def check_e8fa2328d344_59 : Rule :=
  ⟨⟨"市辖区和市人民政府确定的特定区域以及其他有条件的区域，新建的各类管线", .duty, "敷设于地下空间"⟩, ⟨"已建的架空高压电力、路灯照明、通讯、广播电视、燃气等管线", .duty, "逐步改造为地下敷设"⟩⟩
theorem rule_e8fa2328d344_59 (a b : Evidence) :
    review check_e8fa2328d344_59 a b =
      (interpret check_e8fa2328d344_59.first.mode .yes, interpret check_e8fa2328d344_59.second.mode .yes) ↔
      (a.applies check_e8fa2328d344_59.first = .yes ∧ a.occurrence check_e8fa2328d344_59.first = .yes) ∧
      (b.applies check_e8fa2328d344_59.second = .yes ∧ b.occurrence check_e8fa2328d344_59.second = .yes) :=
  review_iff check_e8fa2328d344_59 a b
example : tests check_e8fa2328d344_59 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第三十条（节选）　新建、改建、扩建专用停车场应当在投入使用前二十个工作日内向所在地区（市）县交通运输主管部门报送停车场泊位设置、数量等信息，具备条件的可以接入智能停车综合管理平台。
同句分段核对义务与可选行为
-/
def check_7ec8d810156a_30 : Rule :=
  ⟨⟨"新建、改建、扩建专用停车场", .duty, "在投入使用前二十个工作日内向所在地区（市）县交通运输主管部门报送停车场泊位设置、数量等信息"⟩, ⟨"具备条件的", .option, "接入智能停车综合管理平台"⟩⟩
theorem rule_7ec8d810156a_30 (a b : Evidence) :
    review check_7ec8d810156a_30 a b =
      (interpret check_7ec8d810156a_30.first.mode .yes, interpret check_7ec8d810156a_30.second.mode .yes) ↔
      (a.applies check_7ec8d810156a_30.first = .yes ∧ a.occurrence check_7ec8d810156a_30.first = .yes) ∧
      (b.applies check_7ec8d810156a_30.second = .yes ∧ b.occurrence check_7ec8d810156a_30.second = .yes) :=
  review_iff check_7ec8d810156a_30 a b
example : tests check_7ec8d810156a_30 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第十四条（节选）　经营者收购、销售商品的量或者提供服务的量的实际值、标注值与结算值应当一致，其计量准确度应当符合国家的有关规定。
同句分段核对义务与义务
-/
def check_0cf9e7f12707_14 : Rule :=
  ⟨⟨"经营者收购、销售商品的量或者提供服务的量的实际值、标注值与结算值", .duty, "一致"⟩, ⟨"其计量准确度", .duty, "符合国家的有关规定"⟩⟩
theorem rule_0cf9e7f12707_14 (a b : Evidence) :
    review check_0cf9e7f12707_14 a b =
      (interpret check_0cf9e7f12707_14.first.mode .yes, interpret check_0cf9e7f12707_14.second.mode .yes) ↔
      (a.applies check_0cf9e7f12707_14.first = .yes ∧ a.occurrence check_0cf9e7f12707_14.first = .yes) ∧
      (b.applies check_0cf9e7f12707_14.second = .yes ∧ b.occurrence check_0cf9e7f12707_14.second = .yes) :=
  review_iff check_0cf9e7f12707_14 a b
example : tests check_0cf9e7f12707_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
