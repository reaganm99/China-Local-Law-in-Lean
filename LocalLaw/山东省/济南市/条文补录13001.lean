import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第十三条（节选）　根据规划独立建设的停车场应当进行交通影响评价，重大建设项目的配建停车场应当一并纳入项目的交通影响评价。
同句分段核对义务与义务
-/
def check_097c51d32d21_13 : Rule :=
  ⟨⟨"根据规划独立建设的停车场", .duty, "进行交通影响评价"⟩, ⟨"重大建设项目的配建停车场", .duty, "一并纳入项目的交通影响评价"⟩⟩
theorem rule_097c51d32d21_13 (a b : Evidence) :
    review check_097c51d32d21_13 a b =
      (interpret check_097c51d32d21_13.first.mode .yes, interpret check_097c51d32d21_13.second.mode .yes) ↔
      (a.applies check_097c51d32d21_13.first = .yes ∧ a.occurrence check_097c51d32d21_13.first = .yes) ∧
      (b.applies check_097c51d32d21_13.second = .yes ∧ b.occurrence check_097c51d32d21_13.second = .yes) :=
  review_iff check_097c51d32d21_13 a b
example : tests check_097c51d32d21_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第七条（节选）　农村从业人员根据需要，有权自主选择学习内容、学习方式，并应当依法履行接受成人教育的义务。
同句分段核对权利与义务
-/
def check_90ac9de26bfd_7 : Rule :=
  ⟨⟨"农村从业人员根据需要，", .right, "自主选择学习内容、学习方式"⟩, ⟨"并", .duty, "依法履行接受成人教育的义务"⟩⟩
theorem rule_90ac9de26bfd_7 (a b : Evidence) :
    review check_90ac9de26bfd_7 a b =
      (interpret check_90ac9de26bfd_7.first.mode .yes, interpret check_90ac9de26bfd_7.second.mode .yes) ↔
      (a.applies check_90ac9de26bfd_7.first = .yes ∧ a.occurrence check_90ac9de26bfd_7.first = .yes) ∧
      (b.applies check_90ac9de26bfd_7.second = .yes ∧ b.occurrence check_90ac9de26bfd_7.second = .yes) :=
  review_iff check_90ac9de26bfd_7 a b
example : tests check_90ac9de26bfd_7 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第十九条（节选）　保护规划应当作为规划管理和建设的依据，其组织编制、审批、修改程序应当依照法律、法规的规定执行。
同句分段核对义务与义务
-/
def check_bf198918c95b_19 : Rule :=
  ⟨⟨"保护规划", .duty, "作为规划管理和建设的依据"⟩, ⟨"其组织编制、审批、修改程序", .duty, "依照法律、法规的规定执行"⟩⟩
theorem rule_bf198918c95b_19 (a b : Evidence) :
    review check_bf198918c95b_19 a b =
      (interpret check_bf198918c95b_19.first.mode .yes, interpret check_bf198918c95b_19.second.mode .yes) ↔
      (a.applies check_bf198918c95b_19.first = .yes ∧ a.occurrence check_bf198918c95b_19.first = .yes) ∧
      (b.applies check_bf198918c95b_19.second = .yes ∧ b.occurrence check_bf198918c95b_19.second = .yes) :=
  review_iff check_bf198918c95b_19 a b
example : tests check_bf198918c95b_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第十八条（节选）　向档案馆移交、捐赠档案的单位和个人，对其档案享有优先利用权，并可以对其档案中不宜向社会开放的部分提出限制利用意见，档案馆应当维护其合法权益。
同句分段核对可选行为与义务
-/
def check_ccc88742b8a6_18 : Rule :=
  ⟨⟨"向档案馆移交、捐赠档案的单位和个人，对其档案享有优先利用权，并", .option, "对其档案中不宜向社会开放的部分提出限制利用意见"⟩, ⟨"档案馆", .duty, "维护其合法权益"⟩⟩
theorem rule_ccc88742b8a6_18 (a b : Evidence) :
    review check_ccc88742b8a6_18 a b =
      (interpret check_ccc88742b8a6_18.first.mode .yes, interpret check_ccc88742b8a6_18.second.mode .yes) ↔
      (a.applies check_ccc88742b8a6_18.first = .yes ∧ a.occurrence check_ccc88742b8a6_18.first = .yes) ∧
      (b.applies check_ccc88742b8a6_18.second = .yes ∧ b.occurrence check_ccc88742b8a6_18.second = .yes) :=
  review_iff check_ccc88742b8a6_18 a b
example : tests check_ccc88742b8a6_18 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第四十八条（节选）　建设单位在申请办理商品房预售许可证或者商品房现售备案前，应当持前期物业服务合同、临时管理规约、住宅小区配套建筑和设施设备的清单及其产权归属等资料，向市、县行政审批主管部门办理前期物业服务备案，市行政审批主管部门应当将备案结果告知同级住房和城乡建设主管部门。
同句分段核对义务与义务
-/
def check_6a0924ef5b6d_48 : Rule :=
  ⟨⟨"建设单位在申请办理商品房预售许可证或者商品房现售备案前，", .duty, "持前期物业服务合同、临时管理规约、住宅小区配套建筑和设施设备的清单及其产权归属等资料，向市、县行政审批主管部门办理前期物业服务备案"⟩, ⟨"市行政审批主管部门", .duty, "将备案结果告知同级住房和城乡建设主管部门"⟩⟩
theorem rule_6a0924ef5b6d_48 (a b : Evidence) :
    review check_6a0924ef5b6d_48 a b =
      (interpret check_6a0924ef5b6d_48.first.mode .yes, interpret check_6a0924ef5b6d_48.second.mode .yes) ↔
      (a.applies check_6a0924ef5b6d_48.first = .yes ∧ a.occurrence check_6a0924ef5b6d_48.first = .yes) ∧
      (b.applies check_6a0924ef5b6d_48.second = .yes ∧ b.occurrence check_6a0924ef5b6d_48.second = .yes) :=
  review_iff check_6a0924ef5b6d_48 a b
example : tests check_6a0924ef5b6d_48 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
