import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第十四条（节选）　市人大常委会审议重大事项议案或者报告时，有关国家机关负责人应当到会作出说明，回答询问、听取意见。
事项发生阶段核对
-/
def check_e38eebb4a9e8_14 : Rule :=
  ⟨"市人大常委会审议重大事项议案或者报告", .during, "有关国家机关负责人", .duty, "到会作出说明，回答询问、听取意见"⟩
theorem rule_e38eebb4a9e8_14 (e : Evidence) :
    (review check_e38eebb4a9e8_14 e = .missing ∨ review check_e38eebb4a9e8_14 e = .prohibited) ↔
    conflict check_e38eebb4a9e8_14 e := conflict_iff check_e38eebb4a9e8_14 e
example : tests check_e38eebb4a9e8_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第十五条（节选）　住宅房屋室内装饰装修施工前，装修人应当向物业服务企业或房屋管理单位办理登记备案；
事项发生阶段核对
-/
def check_41179af19f2f_15 : Rule :=
  ⟨"住宅房屋室内装饰装修施工", .before, "装修人", .duty, "向物业服务企业或房屋管理单位办理登记备案"⟩
theorem rule_41179af19f2f_15 (e : Evidence) :
    (review check_41179af19f2f_15 e = .missing ∨ review check_41179af19f2f_15 e = .prohibited) ↔
    conflict check_41179af19f2f_15 e := conflict_iff check_41179af19f2f_15 e
example : tests check_41179af19f2f_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第二十四条（节选）　房屋室内装饰装修活动造成共用部位的设施、设备损坏或者相邻住宅渗漏水、管道堵塞、停水停电的，装修人应当予以修复；
条件与规范方向核对
-/
def check_41179af19f2f_24 : Rule :=
  ⟨"房屋室内装饰装修活动造成共用部位的设施、设备损坏或者相邻住宅渗漏水、管道堵塞、停水停电", .condition, "装修人", .duty, "予以修复"⟩
theorem rule_41179af19f2f_24 (e : Evidence) :
    (review check_41179af19f2f_24 e = .missing ∨ review check_41179af19f2f_24 e = .prohibited) ↔
    conflict check_41179af19f2f_24 e := conflict_iff check_41179af19f2f_24 e
example : tests check_41179af19f2f_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第三十条（节选）　因抢救人员、防止事故扩大以及疏通交通等原因，需要移动事故现场物件的，应当做出标志，绘制现场简图并做出书面记录，妥善保存现场重要痕迹、物证。
条件与规范方向核对
-/
def check_65ffe5cd980a_30 : Rule :=
  ⟨"因抢救人员、防止事故扩大以及疏通交通等原因，需要移动事故现场物件", .condition, "", .duty, "做出标志，绘制现场简图并做出书面记录，妥善保存现场重要痕迹、物证"⟩
theorem rule_65ffe5cd980a_30 (e : Evidence) :
    (review check_65ffe5cd980a_30 e = .missing ∨ review check_65ffe5cd980a_30 e = .prohibited) ↔
    conflict check_65ffe5cd980a_30 e := conflict_iff check_65ffe5cd980a_30 e
example : tests check_65ffe5cd980a_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第十七条（节选）　自愿改革丧葬习俗的，他人不得干涉。
条件与规范方向核对
-/
def check_8e4aec44149c_17 : Rule :=
  ⟨"自愿改革丧葬习俗", .condition, "他人", .ban, "干涉"⟩
theorem rule_8e4aec44149c_17 (e : Evidence) :
    (review check_8e4aec44149c_17 e = .missing ∨ review check_8e4aec44149c_17 e = .prohibited) ↔
    conflict check_8e4aec44149c_17 e := conflict_iff check_8e4aec44149c_17 e
example : tests check_8e4aec44149c_17 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第二十一条（节选）　在架空电力线路保护区内实施拆迁施工的，拆迁单位应当事前征求电力企业意见，经电力管理部门批准并采取安全保护措施后方可施工。
条件与规范方向核对
-/
def check_fd4160b97f50_21 : Rule :=
  ⟨"在架空电力线路保护区内实施拆迁施工", .condition, "拆迁单位", .duty, "事前征求电力企业意见，经电力管理部门批准并采取安全保护措施后方可施工"⟩
theorem rule_fd4160b97f50_21 (e : Evidence) :
    (review check_fd4160b97f50_21 e = .missing ∨ review check_fd4160b97f50_21 e = .prohibited) ↔
    conflict check_fd4160b97f50_21 e := conflict_iff check_fd4160b97f50_21 e
example : tests check_fd4160b97f50_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
