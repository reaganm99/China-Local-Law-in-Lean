import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第二十二条（节选）　城市地下管线工程需临时占用城市道路的，应当经城市道路行政管理部门批准，并遵守下列规定：（一）在现场明示临时占道许可的内容和监督电话；（二）不得擅自改变占道使用性质或者扩大面积；（三）建设施工要设置警示标志，采取安全措施，并按规定修筑临时围挡，保持完好整洁；（四）占用期满后及时恢复道路原状。
逐项履行和适用性核对
-/
def check_7ada2b8e38d2_22 : Rule :=
  ⟨"城市地下管线工程需临时占用城市道路的，应当经城市道路行政管理部门批准，并遵守下列规定：", .joint, "在现场明示临时占道许可的内容和监督电话", "不得擅自改变占道使用性质或者扩大面积", ["建设施工要设置警示标志，采取安全措施，并按规定修筑临时围挡，保持完好整洁",
   "占用期满后及时恢复道路原状"]⟩
theorem rule_7ada2b8e38d2_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7ada2b8e38d2_22 s xs = hit check_7ada2b8e38d2_22.mode ↔
      s = .yes ∧ xs.length = count check_7ada2b8e38d2_22 ∧ witness check_7ada2b8e38d2_22.mode ∈ xs :=
  hit_iff check_7ada2b8e38d2_22 s xs
example : tests check_7ada2b8e38d2_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第二十五条（节选）　巡游车营运时应当正确使用计价器，并遵守下列规定：（一）按照指定的位置安装经质量技术监督管理部门鉴定合格的计价器，并按期检定和经常性查验；（二）不得利用计价器作弊欺骗乘客；（三）不得私拆计价器铅封、改变质量技术监督管理部门设定的参数或者车辆有关部位的结构，影响计价器的准确度；（四）计价器出现故障，立即停止营运，及时送交有资质的机构修复，经质量技术监督管理部门检定合格后使用；（五）车辆上路营运无人乘坐和待租时，要竖立空车标志牌，有人乘坐时放下标志牌。
逐项履行和适用性核对
-/
def check_b8e5cba23f30_25 : Rule :=
  ⟨"巡游车营运时应当正确使用计价器，并遵守下列规定：", .joint, "按照指定的位置安装经质量技术监督管理部门鉴定合格的计价器，并按期检定和经常性查验", "不得利用计价器作弊欺骗乘客", ["不得私拆计价器铅封、改变质量技术监督管理部门设定的参数或者车辆有关部位的结构，影响计价器的准确度",
   "计价器出现故障，立即停止营运，及时送交有资质的机构修复，经质量技术监督管理部门检定合格后使用",
   "车辆上路营运无人乘坐和待租时，要竖立空车标志牌，有人乘坐时放下标志牌"]⟩
theorem rule_b8e5cba23f30_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b8e5cba23f30_25 s xs = hit check_b8e5cba23f30_25.mode ↔
      s = .yes ∧ xs.length = count check_b8e5cba23f30_25 ∧ witness check_b8e5cba23f30_25.mode ∈ xs :=
  hit_iff check_b8e5cba23f30_25 s xs
example : tests check_b8e5cba23f30_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第七条（节选）　旅游监察机构行使下列职权：（一）受理对违反有关旅游法律、法规、规章行为的举报和投诉；（二）向有关单位和个人调查了解案情，制作笔录；（三）对旅游经营活动及场所进行检查；（四）扣押用于涉嫌违法活动的财物、旅行社业务经营许可证、导游证，并依法予以处理；（五）查阅、复制与涉嫌违法经营活动有关的合同、发票、账册、单据、记录、文件、业务函电和其他相关资料；（六）其他旅游业监察职责。
逐项权利行使核对
-/
def check_16951e37d460_7 : Rule :=
  ⟨"旅游监察机构行使下列职权：", .right, "受理对违反有关旅游法律、法规、规章行为的举报和投诉", "向有关单位和个人调查了解案情，制作笔录", ["对旅游经营活动及场所进行检查",
   "扣押用于涉嫌违法活动的财物、旅行社业务经营许可证、导游证，并依法予以处理",
   "查阅、复制与涉嫌违法经营活动有关的合同、发票、账册、单据、记录、文件、业务函电和其他相关资料",
   "其他旅游业监察职责"]⟩
theorem rule_16951e37d460_7 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_16951e37d460_7 s xs = hit check_16951e37d460_7.mode ↔
      s = .yes ∧ xs.length = count check_16951e37d460_7 ∧ witness check_16951e37d460_7.mode ∈ xs :=
  hit_iff check_16951e37d460_7 s xs
example : tests check_16951e37d460_7 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
