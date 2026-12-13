import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第十二条（节选）　各类专业管线的规划建设应当符合相关标准、技术规范要求，并遵守下列规定：（一）主干道管线优先敷设于人行道、非机动车道、道路两侧绿化带下；（二）沿道路建设的管线，走向应当平行于规划道路中心线，避免交叉和互相干扰；（三）新建管线不得擅自穿越、切割城市规划用地；（四）道路两侧沿线的地下管线支管应当敷设至道路规划红线一米外，排水管线末端应当设置支管检查井；（五）在管线本体或者规定位置设置管线标识，高危管线设置永久性安全警示标志，非金属地下管线设置示踪线等辅助探测装置；（六）附属设施的设置与城市景观相协调；（七）除特殊规定外，同一性质的管线应当合并建设。
逐项履行和适用性核对
-/
def check_2321b96cf4fd_12 : Rule :=
  ⟨"各类专业管线的规划建设应当符合相关标准、技术规范要求，并遵守下列规定：", .joint, "主干道管线优先敷设于人行道、非机动车道、道路两侧绿化带下", "沿道路建设的管线，走向应当平行于规划道路中心线，避免交叉和互相干扰", ["新建管线不得擅自穿越、切割城市规划用地",
   "道路两侧沿线的地下管线支管应当敷设至道路规划红线一米外，排水管线末端应当设置支管检查井",
   "在管线本体或者规定位置设置管线标识，高危管线设置永久性安全警示标志，非金属地下管线设置示踪线等辅助探测装置",
   "附属设施的设置与城市景观相协调",
   "除特殊规定外，同一性质的管线应当合并建设"]⟩
theorem rule_2321b96cf4fd_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2321b96cf4fd_12 s xs = hit check_2321b96cf4fd_12.mode ↔
      s = .yes ∧ xs.length = count check_2321b96cf4fd_12 ∧ witness check_2321b96cf4fd_12.mode ∈ xs :=
  hit_iff check_2321b96cf4fd_12 s xs
example : tests check_2321b96cf4fd_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第十六条（节选）　申请设置户外广告设施，申请人应当向相应的管理部门提出，并提供下列材料：（一）申请表；（二）申请人的身份证、营业执照或者其他能证明主体资格合法有效的证件；（三）申请人的信用承诺；（四）载体权属或者使用权证明；（五）载体位置关系图；（六）户外广告设施设计图以及效果图；（七）户外广告设施制作说明以及安全、维护措施；（八）法律、法规规定的其他材料。
逐项履行和适用性核对
-/
def check_7efeecd3398a_16 : Rule :=
  ⟨"申请设置户外广告设施，申请人应当向相应的管理部门提出，并提供下列材料：", .joint, "申请表", "申请人的身份证、营业执照或者其他能证明主体资格合法有效的证件", ["申请人的信用承诺",
   "载体权属或者使用权证明",
   "载体位置关系图",
   "户外广告设施设计图以及效果图",
   "户外广告设施制作说明以及安全、维护措施",
   "法律、法规规定的其他材料"]⟩
theorem rule_7efeecd3398a_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7efeecd3398a_16 s xs = hit check_7efeecd3398a_16.mode ↔
      s = .yes ∧ xs.length = count check_7efeecd3398a_16 ∧ witness check_7efeecd3398a_16.mode ∈ xs :=
  hit_iff check_7efeecd3398a_16 s xs
example : tests check_7efeecd3398a_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
