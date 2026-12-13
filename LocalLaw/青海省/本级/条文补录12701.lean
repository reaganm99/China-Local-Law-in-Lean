import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第三条（节选）　本条例所称民间纠纷，是指公民与公民、法人或者其他社会组织之间涉及民事权利义务争议的各种纠纷。
本法规术语与完整定义的双向比对
-/
def check_b40bb51e2733_3 : Rule :=
  ⟨"民间纠纷", "公民与公民、法人或者其他社会组织之间涉及民事权利义务争议的各种纠纷"⟩
theorem rule_b40bb51e2733_3 (e : Review) :
    assess check_b40bb51e2733_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b40bb51e2733_3.term = .yes ∧
      ((e.description check_b40bb51e2733_3.meaning = .yes ∧ e.usage check_b40bb51e2733_3.term = .no) ∨
       (e.description check_b40bb51e2733_3.meaning = .no ∧ e.usage check_b40bb51e2733_3.term = .yes)) :=
  conflict_iff check_b40bb51e2733_3 e
example : tests check_b40bb51e2733_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第三条（节选）　本条例所称农业机械，是指用于种植业、畜牧业、林业、渔业生产及其产品初加工等相关农事活动的机械、设备。
本法规术语与完整定义的双向比对
-/
def check_1da674b2f354_3 : Rule :=
  ⟨"农业机械", "用于种植业、畜牧业、林业、渔业生产及其产品初加工等相关农事活动的机械、设备"⟩
theorem rule_1da674b2f354_3 (e : Review) :
    assess check_1da674b2f354_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1da674b2f354_3.term = .yes ∧
      ((e.description check_1da674b2f354_3.meaning = .yes ∧ e.usage check_1da674b2f354_3.term = .no) ∨
       (e.description check_1da674b2f354_3.meaning = .no ∧ e.usage check_1da674b2f354_3.term = .yes)) :=
  conflict_iff check_1da674b2f354_3 e
example : tests check_1da674b2f354_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第三条（节选）　本条例所称司法鉴定，是指在诉讼活动中司法鉴定机构和司法鉴定人运用科学技术或者专门知识，对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动，包括法医类、物证类、声像资料类、环境损害类鉴定以及根据诉讼需要由国务院司法行政部门商最高人民法院、最高人民检察院确定的其他类鉴定。
本法规术语与完整定义的双向比对
-/
def check_10e746c3e530_3 : Rule :=
  ⟨"司法鉴定", "在诉讼活动中司法鉴定机构和司法鉴定人运用科学技术或者专门知识，对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动，包括法医类、物证类、声像资料类、环境损害类鉴定以及根据诉讼需要由国务院司法行政部门商最高人民法院、最高人民检察院确定的其他类鉴定"⟩
theorem rule_10e746c3e530_3 (e : Review) :
    assess check_10e746c3e530_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_10e746c3e530_3.term = .yes ∧
      ((e.description check_10e746c3e530_3.meaning = .yes ∧ e.usage check_10e746c3e530_3.term = .no) ∨
       (e.description check_10e746c3e530_3.meaning = .no ∧ e.usage check_10e746c3e530_3.term = .yes)) :=
  conflict_iff check_10e746c3e530_3 e
example : tests check_10e746c3e530_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第二十三条（节选）　本条例所称宗教活动场所，是指按照国务院《宗教事务条例》规定依法登记，供信教公民开展宗教活动的寺观教堂以及其他固定宗教活动处所。
本法规术语与完整定义的双向比对
-/
def check_f3c20823b84a_23 : Rule :=
  ⟨"宗教活动场所", "按照国务院《宗教事务条例》规定依法登记，供信教公民开展宗教活动的寺观教堂以及其他固定宗教活动处所"⟩
theorem rule_f3c20823b84a_23 (e : Review) :
    assess check_f3c20823b84a_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f3c20823b84a_23.term = .yes ∧
      ((e.description check_f3c20823b84a_23.meaning = .yes ∧ e.usage check_f3c20823b84a_23.term = .no) ∨
       (e.description check_f3c20823b84a_23.meaning = .no ∧ e.usage check_f3c20823b84a_23.term = .yes)) :=
  conflict_iff check_f3c20823b84a_23 e
example : tests check_f3c20823b84a_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第四十八条（节选）　本条例所称学校，是指普通中小学、特殊教育学校、中等职业学校、专门学校。
本法规术语与完整定义的双向比对
-/
def check_640598eb8fb8_48 : Rule :=
  ⟨"学校", "普通中小学、特殊教育学校、中等职业学校、专门学校"⟩
theorem rule_640598eb8fb8_48 (e : Review) :
    assess check_640598eb8fb8_48 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_640598eb8fb8_48.term = .yes ∧
      ((e.description check_640598eb8fb8_48.meaning = .yes ∧ e.usage check_640598eb8fb8_48.term = .no) ∨
       (e.description check_640598eb8fb8_48.meaning = .no ∧ e.usage check_640598eb8fb8_48.term = .yes)) :=
  conflict_iff check_640598eb8fb8_48 e
example : tests check_640598eb8fb8_48 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第三条（节选）　本条例所称建筑市场，是指从事建设工程的勘察、设计、施工以及建设工程的发包、承包、中介服务等建筑经营活动及场所。
本法规术语与完整定义的双向比对
-/
def check_37664d9b87a1_3 : Rule :=
  ⟨"建筑市场", "从事建设工程的勘察、设计、施工以及建设工程的发包、承包、中介服务等建筑经营活动及场所"⟩
theorem rule_37664d9b87a1_3 (e : Review) :
    assess check_37664d9b87a1_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_37664d9b87a1_3.term = .yes ∧
      ((e.description check_37664d9b87a1_3.meaning = .yes ∧ e.usage check_37664d9b87a1_3.term = .no) ∨
       (e.description check_37664d9b87a1_3.meaning = .no ∧ e.usage check_37664d9b87a1_3.term = .yes)) :=
  conflict_iff check_37664d9b87a1_3 e
example : tests check_37664d9b87a1_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第二条（节选）　本条例所称执法机关，是指各级行政机关、监察机关、审判机关、检察机关，法律法规授权的具有管理公共事务职能的事业单位和组织。
本法规术语与完整定义的双向比对
-/
def check_0ae117306670_2 : Rule :=
  ⟨"执法机关", "各级行政机关、监察机关、审判机关、检察机关，法律法规授权的具有管理公共事务职能的事业单位和组织"⟩
theorem rule_0ae117306670_2 (e : Review) :
    assess check_0ae117306670_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ae117306670_2.term = .yes ∧
      ((e.description check_0ae117306670_2.meaning = .yes ∧ e.usage check_0ae117306670_2.term = .no) ∨
       (e.description check_0ae117306670_2.meaning = .no ∧ e.usage check_0ae117306670_2.term = .yes)) :=
  conflict_iff check_0ae117306670_2 e
example : tests check_0ae117306670_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第二条（节选）　本条例所称行政机构是指本省各级人民政府依法设立的工作部门及其派出机关。
本法规术语与完整定义的双向比对
-/
def check_889904a46535_2 : Rule :=
  ⟨"行政机构", "本省各级人民政府依法设立的工作部门及其派出机关"⟩
theorem rule_889904a46535_2 (e : Review) :
    assess check_889904a46535_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_889904a46535_2.term = .yes ∧
      ((e.description check_889904a46535_2.meaning = .yes ∧ e.usage check_889904a46535_2.term = .no) ∨
       (e.description check_889904a46535_2.meaning = .no ∧ e.usage check_889904a46535_2.term = .yes)) :=
  conflict_iff check_889904a46535_2 e
example : tests check_889904a46535_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
