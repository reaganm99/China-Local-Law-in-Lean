import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第三十一条（节选）　县级以上人民政府公安机关根据工作需要可以对其聘用的辅警进行调整、交流和轮岗。
同一事项的主体范围与选择办理
-/
def check_0eed7c43ff5b_31 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "县级以上人民政府公安机关根据工作需要", "", "对其聘用的辅警进行调整、交流和轮岗", .choice⟩
theorem rule_0eed7c43ff5b_31 (e : Evidence) :
    review check_0eed7c43ff5b_31 e = outcome check_0eed7c43ff5b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0eed7c43ff5b_31.context = .yes ∧ e.party check_0eed7c43ff5b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0eed7c43ff5b_31.action = .yes ∧ qualification check_0eed7c43ff5b_31 e = .yes :=
  review_iff check_0eed7c43ff5b_31 e
example : tests check_0eed7c43ff5b_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第二十一条（节选）　从事农业机械维修，应当有必要的维修场地，有必要的维修设施、设备和检测仪器，有相应的维修技术人员，有安全防护和环境保护措施。
同一事项的主体范围与履行义务
-/
def check_ab3ae86e2ad9_21 : Rule :=
  ⟨"从事农业机械维修", "依原条核实的行为主体或事项", "", "有必要的维修场地，有必要的维修设施、设备和检测仪器，有相应的维修技术人员，有安全防护和环境保护措施", .duty⟩
theorem rule_ab3ae86e2ad9_21 (e : Evidence) :
    review check_ab3ae86e2ad9_21 e = outcome check_ab3ae86e2ad9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab3ae86e2ad9_21.context = .yes ∧ e.party check_ab3ae86e2ad9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab3ae86e2ad9_21.action = .yes ∧ qualification check_ab3ae86e2ad9_21 e = .yes :=
  review_iff check_ab3ae86e2ad9_21 e
example : tests check_ab3ae86e2ad9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第三十七条（节选）　（三）发现事故隐患或者其他不安全因素，应当立即向现场管理人员或者本单位负责人报告；
同一事项的主体范围与履行义务
-/
def check_440172a91365_37 : Rule :=
  ⟨"（三）发现事故隐患或者其他不安全因素", "依原条核实的行为主体或事项", "", "立即向现场管理人员或者本单位负责人报告", .duty⟩
theorem rule_440172a91365_37 (e : Evidence) :
    review check_440172a91365_37 e = outcome check_440172a91365_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_440172a91365_37.context = .yes ∧ e.party check_440172a91365_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_440172a91365_37.action = .yes ∧ qualification check_440172a91365_37 e = .yes :=
  review_iff check_440172a91365_37 e
example : tests check_440172a91365_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第十四条（节选）　除不可抗力或者国家产业政策变化、规划改变、用地性质变更等非招标人原因发生变化，招标人启动招标程序后不得擅自终止招标。
同一事项的主体范围与禁止行为
-/
def check_f3c80488bb5b_14 : Rule :=
  ⟨"除不可抗力或者国家产业政策变化、规划改变、用地性质变更等非招标人原因发生变化，招标人启动招标程序后", "依原条核实的行为主体或事项", "擅自", "终止招标", .ban⟩
theorem rule_f3c80488bb5b_14 (e : Evidence) :
    review check_f3c80488bb5b_14 e = outcome check_f3c80488bb5b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3c80488bb5b_14.context = .yes ∧ e.party check_f3c80488bb5b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3c80488bb5b_14.action = .yes ∧ qualification check_f3c80488bb5b_14 e = .yes :=
  review_iff check_f3c80488bb5b_14 e
example : tests check_f3c80488bb5b_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第十四条（节选）　新建、改建、扩建畜禽养殖场、畜禽屠宰场，应当配套建设粪污收集处置设施并正常运转。
同一事项的主体范围与履行义务
-/
def check_11dd5901e280_14 : Rule :=
  ⟨"新建、改建、扩建畜禽养殖场、畜禽屠宰场", "依原条核实的行为主体或事项", "", "配套建设粪污收集处置设施并正常运转", .duty⟩
theorem rule_11dd5901e280_14 (e : Evidence) :
    review check_11dd5901e280_14 e = outcome check_11dd5901e280_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_11dd5901e280_14.context = .yes ∧ e.party check_11dd5901e280_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11dd5901e280_14.action = .yes ∧ qualification check_11dd5901e280_14 e = .yes :=
  review_iff check_11dd5901e280_14 e
example : tests check_11dd5901e280_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第四十八条（节选）　经业主共同决定可以依法申请使用建筑物及其附属设施的维修资金，维修建筑物公共消防设施。
同一事项的主体范围与选择办理
-/
def check_662daf1c56b6_48 : Rule :=
  ⟨"经业主共同决定", "依原条核实的行为主体或事项", "依法", "申请使用建筑物及其附属设施的维修资金，维修建筑物公共消防设施", .choice⟩
theorem rule_662daf1c56b6_48 (e : Evidence) :
    review check_662daf1c56b6_48 e = outcome check_662daf1c56b6_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_662daf1c56b6_48.context = .yes ∧ e.party check_662daf1c56b6_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_662daf1c56b6_48.action = .yes ∧ qualification check_662daf1c56b6_48 e = .yes :=
  review_iff check_662daf1c56b6_48 e
example : tests check_662daf1c56b6_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第十九条（节选）　红十字会在执行紧急救灾、救助、救护任务时，依法标有红十字标志的救援人员、物资和交通工具可以优先通行，经交通行政主管部门审核，通过收费公路、桥梁时免交车辆通行费。
同一事项的主体范围与选择办理
-/
def check_3f23b75b7416_19 : Rule :=
  ⟨"红十字会在执行紧急救灾、救助、救护任务时", "依法标有红十字标志的救援人员、物资和交通工具", "优先", "通行，经交通行政主管部门审核，通过收费公路、桥梁时免交车辆通行费", .choice⟩
theorem rule_3f23b75b7416_19 (e : Evidence) :
    review check_3f23b75b7416_19 e = outcome check_3f23b75b7416_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f23b75b7416_19.context = .yes ∧ e.party check_3f23b75b7416_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f23b75b7416_19.action = .yes ∧ qualification check_3f23b75b7416_19 e = .yes :=
  review_iff check_3f23b75b7416_19 e
example : tests check_3f23b75b7416_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第四十四条（节选）　（二）调集应急救援所需物资、设备、工具，开放应急避难场所，并准备必备生活、医疗用品，确保其处于良好状态、随时可以投入正常使用；
同一事项的主体范围与选择办理
-/
def check_46c6e8b741f1_44 : Rule :=
  ⟨"（二）调集应急救援所需物资、设备、工具，开放应急避难场所，并准备必备生活、医疗用品，确保其处于良好状态、随时", "依原条核实的行为主体或事项", "", "投入正常使用", .choice⟩
theorem rule_46c6e8b741f1_44 (e : Evidence) :
    review check_46c6e8b741f1_44 e = outcome check_46c6e8b741f1_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_46c6e8b741f1_44.context = .yes ∧ e.party check_46c6e8b741f1_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46c6e8b741f1_44.action = .yes ∧ qualification check_46c6e8b741f1_44 e = .yes :=
  review_iff check_46c6e8b741f1_44 e
example : tests check_46c6e8b741f1_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第二十九条（节选）　对人工繁育技术成熟稳定，且依法纳入国务院野生动物保护主管部门制定的人工繁育国家重点保护野生动物名录或者有重要生态、科学、社会价值的陆生野生动物名录的，可以凭人工繁育许可证或者备案，按照省人民政府野生动物保护主管部门或者其授权的部门核验的年度生产数量直接取得专用标识，凭专用标识出售和利用，保证可追溯。
同一事项的主体范围与选择办理
-/
def check_e5c89c2fbe26_29 : Rule :=
  ⟨"对人工繁育技术成熟稳定，且依法纳入国务院野生动物保护主管部门制定的人工繁育国家重点保护野生动物名录或者有重要生态、科学、社会价值的陆生野生动物名录的", "依原条核实的行为主体或事项", "", "凭人工繁育许可证或者备案，按照省人民政府野生动物保护主管部门或者其授权的部门核验的年度生产数量直接取得专用标识，凭专用标识出售和利用，保证可追溯", .choice⟩
theorem rule_e5c89c2fbe26_29 (e : Evidence) :
    review check_e5c89c2fbe26_29 e = outcome check_e5c89c2fbe26_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5c89c2fbe26_29.context = .yes ∧ e.party check_e5c89c2fbe26_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5c89c2fbe26_29.action = .yes ∧ qualification check_e5c89c2fbe26_29 e = .yes :=
  review_iff check_e5c89c2fbe26_29 e
example : tests check_e5c89c2fbe26_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
