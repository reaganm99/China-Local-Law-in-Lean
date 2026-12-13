import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第十二条（节选）　三线的规划建设应当符合相关标准和技术规范，并符合下列要求：（一）新建、迁改三线应当按照规划的三线位置及空间通道建设，不得擅自穿越、切割规划用地；（二）主干道三线优先敷设于人行道、非机动车道下；（三）沿道路建设的三线，走向应当平行于规划道路中心线，避免交叉和互相干扰；（四）在三线本体或者规定位置设置三线标识；（五）附属设施的设置与城乡景观相协调；（六）除特殊规定外，通信线、广播电视线应当合并建设。
逐项履行和适用性核对
-/
def check_7ff37d4643af_12 : Rule :=
  ⟨"三线的规划建设应当符合相关标准和技术规范，并符合下列要求：", .joint, "新建、迁改三线应当按照规划的三线位置及空间通道建设，不得擅自穿越、切割规划用地", "主干道三线优先敷设于人行道、非机动车道下", ["沿道路建设的三线，走向应当平行于规划道路中心线，避免交叉和互相干扰",
   "在三线本体或者规定位置设置三线标识",
   "附属设施的设置与城乡景观相协调",
   "除特殊规定外，通信线、广播电视线应当合并建设"]⟩
theorem rule_7ff37d4643af_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7ff37d4643af_12 s xs = hit check_7ff37d4643af_12.mode ↔
      s = .yes ∧ xs.length = count check_7ff37d4643af_12 ∧ witness check_7ff37d4643af_12.mode ∈ xs :=
  hit_iff check_7ff37d4643af_12 s xs
example : tests check_7ff37d4643af_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第九条（节选）　公民应当传承和弘扬敢为人先、依靠群众、敢于斗争、无私奉献的海陆丰精神，崇尚、学习、捍卫英雄烈士,自觉遵守下列规定：（一）保护海陆丰革命老区红色资源，不得涂划、损毁或擅自移动、拆除红色革命文物和红色资源保护标志；（二）保护英雄烈士纪念设施，不得在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动；（三）遵守英雄烈士祭扫制度和礼仪规范，庄严有序地开展祭扫活动；（四）不得以任何形式歪曲、丑化、贬损、亵渎、否定革命历史、英雄烈士事迹和精神；（五）法律法规的其他规定。
逐项履行和适用性核对
-/
def check_91b5f1221b2f_9 : Rule :=
  ⟨"公民应当传承和弘扬敢为人先、依靠群众、敢于斗争、无私奉献的海陆丰精神，崇尚、学习、捍卫英雄烈士,自觉遵守下列规定：", .joint, "保护海陆丰革命老区红色资源，不得涂划、损毁或擅自移动、拆除红色革命文物和红色资源保护标志", "保护英雄烈士纪念设施，不得在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动", ["遵守英雄烈士祭扫制度和礼仪规范，庄严有序地开展祭扫活动",
   "不得以任何形式歪曲、丑化、贬损、亵渎、否定革命历史、英雄烈士事迹和精神",
   "法律法规的其他规定"]⟩
theorem rule_91b5f1221b2f_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_91b5f1221b2f_9 s xs = hit check_91b5f1221b2f_9.mode ↔
      s = .yes ∧ xs.length = count check_91b5f1221b2f_9 ∧ witness check_91b5f1221b2f_9.mode ∈ xs :=
  hit_iff check_91b5f1221b2f_9 s xs
example : tests check_91b5f1221b2f_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
