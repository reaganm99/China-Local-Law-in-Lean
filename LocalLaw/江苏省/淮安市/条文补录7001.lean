import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第五十三条（节选）　占已交付使用物业业主总人数百分之二十以上的业主，对建设单位选聘的前期物业服务企业的服务质量不满意，要求第三方机构评估的，建设单位应当委托第三方机构对物业服务企业履行前期物业服务合同的情况进行评估。
条件与规范方向核对
-/
def check_103ab5ba880e_53 : Rule :=
  ⟨"占已交付使用物业业主总人数百分之二十以上的业主，对建设单位选聘的前期物业服务企业的服务质量不满意，要求第三方机构评估", .condition, "建设单位", .duty, "委托第三方机构对物业服务企业履行前期物业服务合同的情况进行评估"⟩
theorem rule_103ab5ba880e_53 (e : Evidence) :
    (review check_103ab5ba880e_53 e = .missing ∨ review check_103ab5ba880e_53 e = .prohibited) ↔
    conflict check_103ab5ba880e_53 e := conflict_iff check_103ab5ba880e_53 e
example : tests check_103ab5ba880e_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第二十四条（节选）　利用住宅物业管理区域内业主共有部分设置的停车场向公众提供有偿停车服务的，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。
条件与规范方向核对
-/
def check_abb0fd635a27_24 : Rule :=
  ⟨"利用住宅物业管理区域内业主共有部分设置的停车场向公众提供有偿停车服务", .condition, "", .duty, "由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意"⟩
theorem rule_abb0fd635a27_24 (e : Evidence) :
    (review check_abb0fd635a27_24 e = .missing ∨ review check_abb0fd635a27_24 e = .prohibited) ↔
    conflict check_abb0fd635a27_24 e := conflict_iff check_abb0fd635a27_24 e
example : tests check_abb0fd635a27_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第十三条（节选）　地下管线工程开工前，地下管线建设单位应当委托依法取得相应测绘资质证书的单位放线，并向自然资源和规划部门申请验线，验线合格后方可开工建设。
事项发生阶段核对
-/
def check_519bd1f33e7f_13 : Rule :=
  ⟨"地下管线工程开工", .before, "地下管线建设单位", .duty, "委托依法取得相应测绘资质证书的单位放线，并向自然资源和规划部门申请验线，验线合格后方可开工建设"⟩
theorem rule_519bd1f33e7f_13 (e : Evidence) :
    (review check_519bd1f33e7f_13 e = .missing ∨ review check_519bd1f33e7f_13 e = .prohibited) ↔
    conflict check_519bd1f33e7f_13 e := conflict_iff check_519bd1f33e7f_13 e
example : tests check_519bd1f33e7f_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第十八条（节选）　因市政、电力、通信等部门或者消防救援机构维护管线需要修剪树木的，应当经市、县（区）主管城市绿化的部门批准，按照兼顾管线安全使用和树木正常生长的原则进行修剪。
条件与规范方向核对
-/
def check_9fdb08eda5ed_18 : Rule :=
  ⟨"因市政、电力、通信等部门或者消防救援机构维护管线需要修剪树木", .condition, "", .duty, "经市、县（区）主管城市绿化的部门批准，按照兼顾管线安全使用和树木正常生长的原则进行修剪"⟩
theorem rule_9fdb08eda5ed_18 (e : Evidence) :
    (review check_9fdb08eda5ed_18 e = .missing ∨ review check_9fdb08eda5ed_18 e = .prohibited) ↔
    conflict check_9fdb08eda5ed_18 e := conflict_iff check_9fdb08eda5ed_18 e
example : tests check_9fdb08eda5ed_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
