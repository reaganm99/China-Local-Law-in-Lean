import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第二十四条（节选）　客运出租汽车企业应当服从和配合公安机关治安管理，
首项明确行为的履行义务
-/
def check_1593c14a785c_24 : Rule :=
  ⟨"本条适用范围与共同条件", "客运出租汽车企业", "", "服从和配合公安机关治安管理", .duty⟩
theorem rule_1593c14a785c_24 (e : Evidence) :
    review check_1593c14a785c_24 e = outcome check_1593c14a785c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1593c14a785c_24.context = .yes ∧ e.party check_1593c14a785c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1593c14a785c_24.action = .yes ∧ qualification check_1593c14a785c_24 e = .yes :=
  review_iff check_1593c14a785c_24 e
example : tests check_1593c14a785c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第二十五条（节选）　专用停车场应当配备相应的管理人员，
首项明确行为的履行义务
-/
def check_3d742c8d7643_25 : Rule :=
  ⟨"专用停车场", "本分句依上下文确定的适用主体", "", "配备相应的管理人员", .duty⟩
theorem rule_3d742c8d7643_25 (e : Evidence) :
    review check_3d742c8d7643_25 e = outcome check_3d742c8d7643_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d742c8d7643_25.context = .yes ∧ e.party check_3d742c8d7643_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d742c8d7643_25.action = .yes ∧ qualification check_3d742c8d7643_25 e = .yes :=
  review_iff check_3d742c8d7643_25 e
example : tests check_3d742c8d7643_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第八条（节选）　开发利用水资源建设项目应当在报送建设项目可行性研究报告时附具经审定的建设项目水资源论证报告，
首项明确行为的履行义务
-/
def check_d381e2ed950a_8 : Rule :=
  ⟨"本条适用范围与共同条件", "开发利用水资源建设项目", "", "在报送建设项目可行性研究报告时附具经审定的建设项目水资源论证报告", .duty⟩
theorem rule_d381e2ed950a_8 (e : Evidence) :
    review check_d381e2ed950a_8 e = outcome check_d381e2ed950a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d381e2ed950a_8.context = .yes ∧ e.party check_d381e2ed950a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d381e2ed950a_8.action = .yes ∧ qualification check_d381e2ed950a_8 e = .yes :=
  review_iff check_d381e2ed950a_8 e
example : tests check_d381e2ed950a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第十四条（节选）　因施工等特殊情况确需使用明火作业的，应当按照规定事先办理审批手续，
首项明确行为的履行义务
-/
def check_1750f1c76530_14 : Rule :=
  ⟨"因施工等特殊情况确需使用明火作业的，", "本分句依上下文确定的适用主体", "", "按照规定事先办理审批手续", .duty⟩
theorem rule_1750f1c76530_14 (e : Evidence) :
    review check_1750f1c76530_14 e = outcome check_1750f1c76530_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1750f1c76530_14.context = .yes ∧ e.party check_1750f1c76530_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1750f1c76530_14.action = .yes ∧ qualification check_1750f1c76530_14 e = .yes :=
  review_iff check_1750f1c76530_14 e
example : tests check_1750f1c76530_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第二十七条（节选）　城市轨道交通经营单位应当依法承担城市轨道交通安全生产主体责任，
首项明确行为的履行义务
-/
def check_5c8ff840c3c6_27 : Rule :=
  ⟨"本条适用范围与共同条件", "城市轨道交通经营单位", "依法", "承担城市轨道交通安全生产主体责任", .duty⟩
theorem rule_5c8ff840c3c6_27 (e : Evidence) :
    review check_5c8ff840c3c6_27 e = outcome check_5c8ff840c3c6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c8ff840c3c6_27.context = .yes ∧ e.party check_5c8ff840c3c6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c8ff840c3c6_27.action = .yes ∧ qualification check_5c8ff840c3c6_27 e = .yes :=
  review_iff check_5c8ff840c3c6_27 e
example : tests check_5c8ff840c3c6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第四条（节选）　邮政企业、快递企业应当加强服务质量管理，
首项明确行为的履行义务
-/
def check_eb4dafc7cff9_4 : Rule :=
  ⟨"本条适用范围与共同条件", "邮政企业、快递企业", "", "加强服务质量管理", .duty⟩
theorem rule_eb4dafc7cff9_4 (e : Evidence) :
    review check_eb4dafc7cff9_4 e = outcome check_eb4dafc7cff9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb4dafc7cff9_4.context = .yes ∧ e.party check_eb4dafc7cff9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb4dafc7cff9_4.action = .yes ∧ qualification check_eb4dafc7cff9_4 e = .yes :=
  review_iff check_eb4dafc7cff9_4 e
example : tests check_eb4dafc7cff9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
