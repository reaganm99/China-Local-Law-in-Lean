import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第七条（节选）　监察机关应当依法对与公共资源交易活动有关的监察对象实施监察。审计机关应当依法对公共资源交易活动实施审计监督。
两项义务分句核对
-/
def check_8d9ba4f5e1fb_7 : Rule :=
  ⟨⟨"监察机关", .must, "依法对与公共资源交易活动有关的监察对象实施监察"⟩, ⟨"审计机关", .must, "依法对公共资源交易活动实施审计监督"⟩⟩
theorem rule_8d9ba4f5e1fb_7 (e : Evidence) :
    review check_8d9ba4f5e1fb_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8d9ba4f5e1fb_7.first = .yes ∧ e.happened true check_8d9ba4f5e1fb_7.first = desired .must) ∧
      (e.applies false check_8d9ba4f5e1fb_7.second = .yes ∧ e.happened false check_8d9ba4f5e1fb_7.second = desired .must) :=
  both_iff check_8d9ba4f5e1fb_7 e
example : tests check_8d9ba4f5e1fb_7 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第二十五条（节选）　车路协同基础设施产权单位或者管理单位应当将车路协同基础设施接入市管理服务平台。车路协同基础设施产权单位或者管理单位应当按照有关技术规范和标准，对车路协同基础设施定期开展维护保养和升级改造。
两项义务分句核对
-/
def check_58d4255729b2_25 : Rule :=
  ⟨⟨"车路协同基础设施产权单位或者管理单位", .must, "将车路协同基础设施接入市管理服务平台"⟩, ⟨"车路协同基础设施产权单位或者管理单位", .must, "按照有关技术规范和标准，对车路协同基础设施定期开展维护保养和升级改造"⟩⟩
theorem rule_58d4255729b2_25 (e : Evidence) :
    review check_58d4255729b2_25 e = (.satisfied, .satisfied) ↔
      (e.applies true check_58d4255729b2_25.first = .yes ∧ e.happened true check_58d4255729b2_25.first = desired .must) ∧
      (e.applies false check_58d4255729b2_25.second = .yes ∧ e.happened false check_58d4255729b2_25.second = desired .must) :=
  both_iff check_58d4255729b2_25 e
example : tests check_58d4255729b2_25 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第二十三条（节选）　取水单位或者个人应当按照实际取水量缴纳水资源费。取水单位或者个人应当按照批准的年度取水计划取水，超计划或者超定额取水的，对超出的部分累进收取水资源费。
两项义务分句核对
-/
def check_c6737056e579_23 : Rule :=
  ⟨⟨"取水单位或者个人", .must, "按照实际取水量缴纳水资源费"⟩, ⟨"取水单位或者个人", .must, "按照批准的年度取水计划取水，超计划或者超定额取水的，对超出的部分累进收取水资源费"⟩⟩
theorem rule_c6737056e579_23 (e : Evidence) :
    review check_c6737056e579_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c6737056e579_23.first = .yes ∧ e.happened true check_c6737056e579_23.first = desired .must) ∧
      (e.applies false check_c6737056e579_23.second = .yes ∧ e.happened false check_c6737056e579_23.second = desired .must) :=
  both_iff check_c6737056e579_23 e
example : tests check_c6737056e579_23 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第二十七条（节选）　取水单位或者个人应当在每年的12月31日前向审批机关报送本年度的取水情况和下一年度取水计划建议。审批机关应当根据年度取水计划、相关行业取水定额和取水单位或者个人提出的下一年度取水计划建议，按照统筹协调、综合平衡、留有余地的原则，在次年1月31日前将年度的取水计划下达到取水单位或者个人。
两项义务分句核对
-/
def check_c6737056e579_27 : Rule :=
  ⟨⟨"取水单位或者个人", .must, "在每年的12月31日前向审批机关报送本年度的取水情况和下一年度取水计划建议"⟩, ⟨"审批机关", .must, "根据年度取水计划、相关行业取水定额和取水单位或者个人提出的下一年度取水计划建议，按照统筹协调、综合平衡、留有余地的原则，在次年1月31日前将年度的取水计划下达到取水单位或者个人"⟩⟩
theorem rule_c6737056e579_27 (e : Evidence) :
    review check_c6737056e579_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c6737056e579_27.first = .yes ∧ e.happened true check_c6737056e579_27.first = desired .must) ∧
      (e.applies false check_c6737056e579_27.second = .yes ∧ e.happened false check_c6737056e579_27.second = desired .must) :=
  both_iff check_c6737056e579_27 e
example : tests check_c6737056e579_27 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
