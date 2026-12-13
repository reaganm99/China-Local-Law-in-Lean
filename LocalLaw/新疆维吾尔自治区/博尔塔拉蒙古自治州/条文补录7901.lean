import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第十条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）升国旗、唱国歌和祭奠烈士时庄严肃穆；（二）着装整洁得体，言行举止文明有礼；（三）等候服务时依次排队，使用电梯时先下后上；（四）爱护公共设施，不侵占、损毁或者以不恰当方式使用公共设施；（五）在公共场所不大声喧哗，控制手机及其他电子产品外放音量，避免干扰他人，开展歌舞、健身等活动时遵守噪声管理有关规定；（六）参观展览会和观看文艺演出、体育比赛等，遵守活动现场秩序；（七）其他公共场所文明行为规范。
逐项履行和适用性核对
-/
def check_2c428dda46f2_10 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定：", .joint, "升国旗、唱国歌和祭奠烈士时庄严肃穆", "着装整洁得体，言行举止文明有礼", ["等候服务时依次排队，使用电梯时先下后上",
   "爱护公共设施，不侵占、损毁或者以不恰当方式使用公共设施",
   "在公共场所不大声喧哗，控制手机及其他电子产品外放音量，避免干扰他人，开展歌舞、健身等活动时遵守噪声管理有关规定",
   "参观展览会和观看文艺演出、体育比赛等，遵守活动现场秩序",
   "其他公共场所文明行为规范"]⟩
theorem rule_2c428dda46f2_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2c428dda46f2_10 s xs = hit check_2c428dda46f2_10.mode ↔
      s = .yes ∧ xs.length = count check_2c428dda46f2_10 ∧ witness check_2c428dda46f2_10.mode ∈ xs :=
  hit_iff check_2c428dda46f2_10 s xs
example : tests check_2c428dda46f2_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第十六条（节选）　公民应当维护校园文明，自觉遵守下列规定：（一）维护校园环境，爱护教学设施，遵守教学秩序，树立尊师重教的良好社会风尚；（二）教育工作者应当加强师德修养，文明教学，关爱学生，尊重学生人格尊严；（三）学生应当学习践行文明礼仪礼节，尊重教师，友爱同学，自觉抵制校园欺凌、霸凌行为；（四）其他校园文明行为规范。
逐项履行和适用性核对
-/
def check_2c428dda46f2_16 : Rule :=
  ⟨"公民应当维护校园文明，自觉遵守下列规定：", .joint, "维护校园环境，爱护教学设施，遵守教学秩序，树立尊师重教的良好社会风尚", "教育工作者应当加强师德修养，文明教学，关爱学生，尊重学生人格尊严", ["学生应当学习践行文明礼仪礼节，尊重教师，友爱同学，自觉抵制校园欺凌、霸凌行为",
   "其他校园文明行为规范"]⟩
theorem rule_2c428dda46f2_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2c428dda46f2_16 s xs = hit check_2c428dda46f2_16.mode ↔
      s = .yes ∧ xs.length = count check_2c428dda46f2_16 ∧ witness check_2c428dda46f2_16.mode ∈ xs :=
  hit_iff check_2c428dda46f2_16 s xs
example : tests check_2c428dda46f2_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第十八条（节选）　公民应当加强家庭文明建设，自觉遵守下列规定：（一）家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务；（二）尊敬长辈，关心照料老年人，给予老年人精神慰藉；（三）教育未成年人遵守法律法规和文明行为规范；（四）其他家庭文明行为规范。
逐项履行和适用性核对
-/
def check_2c428dda46f2_18 : Rule :=
  ⟨"公民应当加强家庭文明建设，自觉遵守下列规定：", .joint, "家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务", "尊敬长辈，关心照料老年人，给予老年人精神慰藉", ["教育未成年人遵守法律法规和文明行为规范",
   "其他家庭文明行为规范"]⟩
theorem rule_2c428dda46f2_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2c428dda46f2_18 s xs = hit check_2c428dda46f2_18.mode ↔
      s = .yes ∧ xs.length = count check_2c428dda46f2_18 ∧ witness check_2c428dda46f2_18.mode ∈ xs :=
  hit_iff check_2c428dda46f2_18 s xs
example : tests check_2c428dda46f2_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
