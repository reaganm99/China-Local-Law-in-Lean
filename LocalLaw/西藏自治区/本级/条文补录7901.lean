import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第六条（节选）　农牧民专业合作社成员符合下列情形之一的，计入农牧民成员比例：（一）具有农业户口的；（二）具有土地承包经营权证、草原承包经营权证、林权证的；（三）具有农村集体经济组织成员证书的。
择一事由和适用性核对
-/
def check_d65b11640eb8_6 : Rule :=
  ⟨"农牧民专业合作社成员符合下列情形之一的，计入农牧民成员比例：", .trigger, "具有农业户口的", "具有土地承包经营权证、草原承包经营权证、林权证的", ["具有农村集体经济组织成员证书的"]⟩
theorem rule_d65b11640eb8_6 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d65b11640eb8_6 s xs = hit check_d65b11640eb8_6.mode ↔
      s = .yes ∧ xs.length = count check_d65b11640eb8_6 ∧ witness check_d65b11640eb8_6.mode ∈ xs :=
  hit_iff check_d65b11640eb8_6 s xs
example : tests check_d65b11640eb8_6 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第四十四条（节选）　水土保持监督检查人员依法履行监督检查职责时，有权采取下列措施：（一）要求被检查单位或者个人提供有关文件、证照、资料；（二）要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明；（三）进行现场调查、取证。
逐项可选行为核对
-/
def check_e236ca883642_44 : Rule :=
  ⟨"水土保持监督检查人员依法履行监督检查职责时，有权采取下列措施：", .option, "要求被检查单位或者个人提供有关文件、证照、资料", "要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明", ["进行现场调查、取证"]⟩
theorem rule_e236ca883642_44 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e236ca883642_44 s xs = hit check_e236ca883642_44.mode ↔
      s = .yes ∧ xs.length = count check_e236ca883642_44 ∧ witness check_e236ca883642_44.mode ∈ xs :=
  hit_iff check_e236ca883642_44 s xs
example : tests check_e236ca883642_44 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第五十八条（节选）　有关行政部门在依法履行保护消费者合法权益职责时，可以行使下列职权：（一）对侵害消费者合法权益的生产、销售活动的场所实施现场检查；（二）向经营者和其他有关人员调查、了解与侵害消费者合法权益的生产、销售活动有关的情况；（三）要求限期提供有关证明资料；（四）查阅、复制有关合同、票据、账簿以及其他有关资料；（五）对危害消费者人身、财产安全的有严重缺陷的商品，责令经营者采取停止销售、警示、召回、无害化处理、销毁、停止生产或者服务等措施；（六）法律、法规规定的其他职权。
逐项可选行为核对
-/
def check_eb986fca3ed3_58 : Rule :=
  ⟨"有关行政部门在依法履行保护消费者合法权益职责时，可以行使下列职权：", .option, "对侵害消费者合法权益的生产、销售活动的场所实施现场检查", "向经营者和其他有关人员调查、了解与侵害消费者合法权益的生产、销售活动有关的情况", ["要求限期提供有关证明资料",
   "查阅、复制有关合同、票据、账簿以及其他有关资料",
   "对危害消费者人身、财产安全的有严重缺陷的商品，责令经营者采取停止销售、警示、召回、无害化处理、销毁、停止生产或者服务等措施",
   "法律、法规规定的其他职权"]⟩
theorem rule_eb986fca3ed3_58 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eb986fca3ed3_58 s xs = hit check_eb986fca3ed3_58.mode ↔
      s = .yes ∧ xs.length = count check_eb986fca3ed3_58 ∧ witness check_eb986fca3ed3_58.mode ∈ xs :=
  hit_iff check_eb986fca3ed3_58 s xs
example : tests check_eb986fca3ed3_58 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第五十九条（节选）　消费者和经营者发生争议的，可以通过下列途径解决：（一）与经营者协商和解；（二）请求消费者协会或者依法成立的其他调解组织调解；（三）向有关行政部门投诉；（四）根据与经营者达成的仲裁协议提请仲裁机构仲裁；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_eb986fca3ed3_59 : Rule :=
  ⟨"消费者和经营者发生争议的，可以通过下列途径解决：", .option, "与经营者协商和解", "请求消费者协会或者依法成立的其他调解组织调解", ["向有关行政部门投诉",
   "根据与经营者达成的仲裁协议提请仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_eb986fca3ed3_59 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eb986fca3ed3_59 s xs = hit check_eb986fca3ed3_59.mode ↔
      s = .yes ∧ xs.length = count check_eb986fca3ed3_59 ∧ witness check_eb986fca3ed3_59.mode ∈ xs :=
  hit_iff check_eb986fca3ed3_59 s xs
example : tests check_eb986fca3ed3_59 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第十二条（节选）　旅游者合法权益受到旅游经营者侵害或者双方发生争议，可以通过下列途径解决：（一）自行协商；（二）向旅游、市场监督管理等行政主管部门投诉；（三）向消费者协会申请调解；（四）旅游合同中约定有仲裁条款或者纠纷发生后自愿达成仲裁协议的，申请仲裁机构仲裁；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_88912db05c36_12 : Rule :=
  ⟨"旅游者合法权益受到旅游经营者侵害或者双方发生争议，可以通过下列途径解决：", .option, "自行协商", "向旅游、市场监督管理等行政主管部门投诉", ["向消费者协会申请调解",
   "旅游合同中约定有仲裁条款或者纠纷发生后自愿达成仲裁协议的，申请仲裁机构仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_88912db05c36_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_88912db05c36_12 s xs = hit check_88912db05c36_12.mode ↔
      s = .yes ∧ xs.length = count check_88912db05c36_12 ∧ witness check_88912db05c36_12.mode ∈ xs :=
  hit_iff check_88912db05c36_12 s xs
example : tests check_88912db05c36_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第十六条（节选）　民用机场所在地县（市、区）、乡(镇)人民政府应当履行下列保护职责：（一）组织开展与民用机场保护有关的法律、法规的宣传教育工作；（二）协助民航管理机构落实民用机场净空、电磁环境、设施设备保护等各项工作；（三）对影响民用机场运行安全的风沙源、水源地、鸟类栖息地实施综合治理；（四）协助民航管理机构完善鸟击防范工作，预防和减少鸟类及其它动物对航空器运行造成的安全隐患；（五）配合上级人民政府有关部门处理违反民用机场保护法律、法规的行为。
逐项履行和适用性核对
-/
def check_655d09f74285_16 : Rule :=
  ⟨"民用机场所在地县（市、区）、乡(镇)人民政府应当履行下列保护职责：", .joint, "组织开展与民用机场保护有关的法律、法规的宣传教育工作", "协助民航管理机构落实民用机场净空、电磁环境、设施设备保护等各项工作", ["对影响民用机场运行安全的风沙源、水源地、鸟类栖息地实施综合治理",
   "协助民航管理机构完善鸟击防范工作，预防和减少鸟类及其它动物对航空器运行造成的安全隐患",
   "配合上级人民政府有关部门处理违反民用机场保护法律、法规的行为"]⟩
theorem rule_655d09f74285_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_655d09f74285_16 s xs = hit check_655d09f74285_16.mode ↔
      s = .yes ∧ xs.length = count check_655d09f74285_16 ∧ witness check_655d09f74285_16.mode ∈ xs :=
  hit_iff check_655d09f74285_16 s xs
example : tests check_655d09f74285_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第十九条（节选）　气候资源区划应当包括以下内容:（一）区划编制的背景及意义；（二）本地区太阳辐射、热量、云水、风和大气成分等的分布状况，以及区划对象对气候资源条件的要求；（三）采用的区划指标；（四）气候资源的保护重点和方向；（五）分区域评述气候资源条件，主要气候资源优势和问题、生产潜力等；（六）对策措施及建议。
逐项履行和适用性核对
-/
def check_94a51d5fa0e1_19 : Rule :=
  ⟨"气候资源区划应当包括以下内容:", .joint, "区划编制的背景及意义", "本地区太阳辐射、热量、云水、风和大气成分等的分布状况，以及区划对象对气候资源条件的要求", ["采用的区划指标",
   "气候资源的保护重点和方向",
   "分区域评述气候资源条件，主要气候资源优势和问题、生产潜力等",
   "对策措施及建议"]⟩
theorem rule_94a51d5fa0e1_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_94a51d5fa0e1_19 s xs = hit check_94a51d5fa0e1_19.mode ↔
      s = .yes ∧ xs.length = count check_94a51d5fa0e1_19 ∧ witness check_94a51d5fa0e1_19.mode ∈ xs :=
  hit_iff check_94a51d5fa0e1_19 s xs
example : tests check_94a51d5fa0e1_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第二十三条（节选）　气候资源开发利用和保护规划应当包括以下内容:（一）指导思想、原则和目标；（二）规划编制的背景、现状；（三）气候资源开发利用和保护的重点和方向；（四）气候资源开发利用和保护项目建设规划；（五）气候资源开发利用和保护措施。
逐项履行和适用性核对
-/
def check_94a51d5fa0e1_23 : Rule :=
  ⟨"气候资源开发利用和保护规划应当包括以下内容:", .joint, "指导思想、原则和目标", "规划编制的背景、现状", ["气候资源开发利用和保护的重点和方向",
   "气候资源开发利用和保护项目建设规划",
   "气候资源开发利用和保护措施"]⟩
theorem rule_94a51d5fa0e1_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_94a51d5fa0e1_23 s xs = hit check_94a51d5fa0e1_23.mode ↔
      s = .yes ∧ xs.length = count check_94a51d5fa0e1_23 ∧ witness check_94a51d5fa0e1_23.mode ∈ xs :=
  hit_iff check_94a51d5fa0e1_23 s xs
example : tests check_94a51d5fa0e1_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第二十条（节选）　机关、部队、企业事业单位、社会团体及其他组织应当实施内部交通安全管理，并遵守下列规定：（一）建立健全内部交通安全管理制度；（二）配备专人负责内部交通安全工作；（三）保障交通安全投入，改善安全生产条件；（四）教育本单位人员自觉遵守道路交通安全法律、法规；（五）定期维护机动车，保持车辆安全技术状况良好；（六）登记雇用机动车驾驶人的身份证和驾驶证件；（七）与驾驶人签订交通安全责任书。
逐项履行和适用性核对
-/
def check_cd73cbb174f5_20 : Rule :=
  ⟨"机关、部队、企业事业单位、社会团体及其他组织应当实施内部交通安全管理，并遵守下列规定：", .joint, "建立健全内部交通安全管理制度", "配备专人负责内部交通安全工作", ["保障交通安全投入，改善安全生产条件",
   "教育本单位人员自觉遵守道路交通安全法律、法规",
   "定期维护机动车，保持车辆安全技术状况良好",
   "登记雇用机动车驾驶人的身份证和驾驶证件",
   "与驾驶人签订交通安全责任书"]⟩
theorem rule_cd73cbb174f5_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cd73cbb174f5_20 s xs = hit check_cd73cbb174f5_20.mode ↔
      s = .yes ∧ xs.length = count check_cd73cbb174f5_20 ∧ witness check_cd73cbb174f5_20.mode ∈ xs :=
  hit_iff check_cd73cbb174f5_20 s xs
example : tests check_cd73cbb174f5_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
