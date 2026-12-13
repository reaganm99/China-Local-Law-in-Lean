import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第九条（节选）　诉求人可以自主选择以语音、文字、图片、视频等形式提出诉求。
可选行为记录
-/
def check_53de64e33115_9 : Rule :=
  ⟨"诉求人", "自主选择以语音、文字、图片、视频等形式提出诉求", .ordinary⟩
theorem rule_53de64e33115_9 (e : Evidence) :
    (review check_53de64e33115_9 e = success check_53de64e33115_9.mode ↔
      e.scope check_53de64e33115_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_53de64e33115_9 e = .yes ∧ e.actionRecord check_53de64e33115_9.action = .yes) ∧
    (review check_53de64e33115_9 e = .unused ↔
      e.scope check_53de64e33115_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_53de64e33115_9 e, unused_iff check_53de64e33115_9 e⟩
example : tests check_53de64e33115_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第九条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省的地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选行为记录
-/
def check_fa0e2ee84748_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省的地方性法规相抵触的前提下，", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .ordinary⟩
theorem rule_fa0e2ee84748_9 (e : Evidence) :
    (review check_fa0e2ee84748_9 e = success check_fa0e2ee84748_9.mode ↔
      e.scope check_fa0e2ee84748_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fa0e2ee84748_9 e = .yes ∧ e.actionRecord check_fa0e2ee84748_9.action = .yes) ∧
    (review check_fa0e2ee84748_9 e = .unused ↔
      e.scope check_fa0e2ee84748_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fa0e2ee84748_9 e, unused_iff check_fa0e2ee84748_9 e⟩
example : tests check_fa0e2ee84748_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第十六条（节选）　专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等进行起草。
可选行为记录
-/
def check_fa0e2ee84748_16 : Rule :=
  ⟨"专业性较强的地方性法规草案，", "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等进行起草", .ordinary⟩
theorem rule_fa0e2ee84748_16 (e : Evidence) :
    (review check_fa0e2ee84748_16 e = success check_fa0e2ee84748_16.mode ↔
      e.scope check_fa0e2ee84748_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fa0e2ee84748_16 e = .yes ∧ e.actionRecord check_fa0e2ee84748_16.action = .yes) ∧
    (review check_fa0e2ee84748_16 e = .unused ↔
      e.scope check_fa0e2ee84748_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fa0e2ee84748_16 e, unused_iff check_fa0e2ee84748_16 e⟩
example : tests check_fa0e2ee84748_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第二十一条（节选）　市人民代表大会举行会议前，常务委员会认为必要，可以将准备提请会议审议的地方性法规案在市级媒体公布，征求意见，并将意见整理后印发会议。
可选行为记录
-/
def check_fa0e2ee84748_21 : Rule :=
  ⟨"市人民代表大会举行会议前，常务委员会认为必要，", "将准备提请会议审议的地方性法规案在市级媒体公布，征求意见，并将意见整理后印发会议", .ordinary⟩
theorem rule_fa0e2ee84748_21 (e : Evidence) :
    (review check_fa0e2ee84748_21 e = success check_fa0e2ee84748_21.mode ↔
      e.scope check_fa0e2ee84748_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fa0e2ee84748_21 e = .yes ∧ e.actionRecord check_fa0e2ee84748_21.action = .yes) ∧
    (review check_fa0e2ee84748_21 e = .unused ↔
      e.scope check_fa0e2ee84748_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fa0e2ee84748_21 e, unused_iff check_fa0e2ee84748_21 e⟩
example : tests check_fa0e2ee84748_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
