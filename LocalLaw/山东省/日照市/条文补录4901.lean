import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第十条（节选）　民政、卫生健康、文化和旅游、教育等部门和新闻媒体应当开展相关法律政策宣传，弘扬良好家风，倡导健康养老新理念，营造良好的社会氛围。国家机关、社会团体、企业事业单位和其他组织应当通过多种方式和途径开展敬老助老活动。
两项义务分句核对
-/
def check_3d1a6aedcaf1_10 : Rule :=
  ⟨⟨"民政、卫生健康、文化和旅游、教育等部门和新闻媒体", .must, "开展相关法律政策宣传，弘扬良好家风，倡导健康养老新理念，营造良好的社会氛围"⟩, ⟨"国家机关、社会团体、企业事业单位和其他组织", .must, "通过多种方式和途径开展敬老助老活动"⟩⟩
theorem rule_3d1a6aedcaf1_10 (e : Evidence) :
    review check_3d1a6aedcaf1_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3d1a6aedcaf1_10.first = .yes ∧ e.happened true check_3d1a6aedcaf1_10.first = desired .must) ∧
      (e.applies false check_3d1a6aedcaf1_10.second = .yes ∧ e.happened false check_3d1a6aedcaf1_10.second = desired .must) :=
  both_iff check_3d1a6aedcaf1_10 e
example : tests check_3d1a6aedcaf1_10 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第十二条（节选）　业主和其他产生生活垃圾的单位、个人应当接受物业服务人或者其他管理责任人对生活垃圾分类投放的管理要求。业主委员会应当配合物业服务人或者其他管理责任人做好业主的组织、动员等工作。
两项义务分句核对
-/
def check_39147acbc030_12 : Rule :=
  ⟨⟨"业主和其他产生生活垃圾的单位、个人", .must, "接受物业服务人或者其他管理责任人对生活垃圾分类投放的管理要求"⟩, ⟨"业主委员会", .must, "配合物业服务人或者其他管理责任人做好业主的组织、动员等工作"⟩⟩
theorem rule_39147acbc030_12 (e : Evidence) :
    review check_39147acbc030_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_39147acbc030_12.first = .yes ∧ e.happened true check_39147acbc030_12.first = desired .must) ∧
      (e.applies false check_39147acbc030_12.second = .yes ∧ e.happened false check_39147acbc030_12.second = desired .must) :=
  both_iff check_39147acbc030_12 e
example : tests check_39147acbc030_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第三十一条（节选）　机关、企业事业单位和群团组织应当结合工作职责或者业务范围开展生活垃圾分类宣传教育，推动全社会共同参与生活垃圾分类活动。物业管理、环境卫生、快递、餐饮业、家政服务等行业协会应当引导、督促会员单位做好生活垃圾分类工作。
两项义务分句核对
-/
def check_39147acbc030_31 : Rule :=
  ⟨⟨"机关、企业事业单位和群团组织", .must, "结合工作职责或者业务范围开展生活垃圾分类宣传教育，推动全社会共同参与生活垃圾分类活动"⟩, ⟨"物业管理、环境卫生、快递、餐饮业、家政服务等行业协会", .must, "引导、督促会员单位做好生活垃圾分类工作"⟩⟩
theorem rule_39147acbc030_31 (e : Evidence) :
    review check_39147acbc030_31 e = (.satisfied, .satisfied) ↔
      (e.applies true check_39147acbc030_31.first = .yes ∧ e.happened true check_39147acbc030_31.first = desired .must) ∧
      (e.applies false check_39147acbc030_31.second = .yes ∧ e.happened false check_39147acbc030_31.second = desired .must) :=
  both_iff check_39147acbc030_31 e
example : tests check_39147acbc030_31 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
