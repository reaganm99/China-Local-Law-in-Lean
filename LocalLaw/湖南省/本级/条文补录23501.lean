import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第十二条（节选）　乡（镇）土地利用，总体规划应当依据上一级土地利用总体规划，按照土地利用总体规划编制程序，划分土地利用区、根据土地使用条件，确定每一块土地的用途，并由乡（镇）人民政府以书面形式公布到村、到组。
同一事项的主体范围与履行义务
-/
def check_7d17c1adf523_12 : Rule :=
  ⟨"乡（镇）土地利用", "总体规划", "", "依据上一级土地利用总体规划，按照土地利用总体规划编制程序，划分土地利用区、根据土地使用条件，确定每一块土地的用途，并由乡（镇）人民政府以书面形式公布到村、到组", .duty⟩
theorem rule_7d17c1adf523_12 (e : Evidence) :
    review check_7d17c1adf523_12 e = outcome check_7d17c1adf523_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d17c1adf523_12.context = .yes ∧ e.party check_7d17c1adf523_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d17c1adf523_12.action = .yes ∧ qualification check_7d17c1adf523_12 e = .yes :=
  review_iff check_7d17c1adf523_12 e
example : tests check_7d17c1adf523_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第十二条（节选）　（二）受害人需要立即就医的，应当进行帮助；
同一事项的主体范围与履行义务
-/
def check_953d6b5ac9f7_12 : Rule :=
  ⟨"（二）受害人需要立即就医的", "依原条核实的行为主体或事项", "", "进行帮助", .duty⟩
theorem rule_953d6b5ac9f7_12 (e : Evidence) :
    review check_953d6b5ac9f7_12 e = outcome check_953d6b5ac9f7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_953d6b5ac9f7_12.context = .yes ∧ e.party check_953d6b5ac9f7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_953d6b5ac9f7_12.action = .yes ∧ qualification check_953d6b5ac9f7_12 e = .yes :=
  review_iff check_953d6b5ac9f7_12 e
example : tests check_953d6b5ac9f7_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第二十七条（节选）　需要进行消防设计的建设工程竣工后，建设单位按照管理权限向住房和城乡建设部门申请消防验收或者报送备案前，消防设施应当按照国家有关规定检测合格。
同一事项的主体范围与履行义务
-/
def check_043552042f00_27 : Rule :=
  ⟨"需要进行消防设计的建设工程竣工后，建设单位按照管理权限向住房和城乡建设部门申请消防验收或者报送备案前", "消防设施", "", "按照国家有关规定检测合格", .duty⟩
theorem rule_043552042f00_27 (e : Evidence) :
    review check_043552042f00_27 e = outcome check_043552042f00_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_043552042f00_27.context = .yes ∧ e.party check_043552042f00_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_043552042f00_27.action = .yes ∧ qualification check_043552042f00_27 e = .yes :=
  review_iff check_043552042f00_27 e
example : tests check_043552042f00_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第十六条（节选）　被通知参加体格检查的应征公民应当及时参加体格检查，如实反映健康状况。
同一事项的主体范围与履行义务
-/
def check_aee67845f267_16 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "被通知参加体格检查的应征公民", "及时", "参加体格检查，如实反映健康状况", .duty⟩
theorem rule_aee67845f267_16 (e : Evidence) :
    review check_aee67845f267_16 e = outcome check_aee67845f267_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_aee67845f267_16.context = .yes ∧ e.party check_aee67845f267_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aee67845f267_16.action = .yes ∧ qualification check_aee67845f267_16 e = .yes :=
  review_iff check_aee67845f267_16 e
example : tests check_aee67845f267_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第二十二条（节选）　根据工作安排，可以驾驶与驾驶证准驾车型相符的警用汽车和警用摩托车。
同一事项的主体范围与选择办理
-/
def check_59148009aa74_22 : Rule :=
  ⟨"根据工作安排", "依原条核实的行为主体或事项", "", "驾驶与驾驶证准驾车型相符的警用汽车和警用摩托车", .choice⟩
theorem rule_59148009aa74_22 (e : Evidence) :
    review check_59148009aa74_22 e = outcome check_59148009aa74_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_59148009aa74_22.context = .yes ∧ e.party check_59148009aa74_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59148009aa74_22.action = .yes ∧ qualification check_59148009aa74_22 e = .yes :=
  review_iff check_59148009aa74_22 e
example : tests check_59148009aa74_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
