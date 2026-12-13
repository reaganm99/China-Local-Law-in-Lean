import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第十条（节选）　地名命名与更名应当按照以下程序办理：（一）行政区划名称按照国家关于行政区划管理和审批权限办理。街道办事处名称，由所属辖区人民政府提出申请，经市人民政府地名行政主管部门审核，报市人民政府批准；村、社区名称，由乡（镇）人民政府或者街道办事处提出申请，经所在地旗县区人民政府地名行政主管部门审核，报旗县区人民政府批准；（二）山、河、湖等自然地理实体名称，由所在地旗县区人民政府提出申请，经市人民政府地名行政主管部门审核，报市人民政府批准；涉及邻市边界和国家另有规定的，经市人民政府审核后，按照国家有关规定办理；
按引导语核对前两项的归属
-/
def check_9eac690d36ba_10 : Rule :=
  ⟨"地名命名与更名应当按照以下程序办理", .member, "行政区划名称按照国家关于行政区划管理和审批权限办理。街道办事处名称，由所属辖区人民政府提出申请，经市人民政府地名行政主管部门审核，报市人民政府批准；村、社区名称，由乡（镇）人民政府或者街道办事处提出申请，经所在地旗县区人民政府地名行政主管部门审核，报旗县区人民政府批准", "山、河、湖等自然地理实体名称，由所在地旗县区人民政府提出申请，经市人民政府地名行政主管部门审核，报市人民政府批准；涉及邻市边界和国家另有规定的，经市人民政府审核后，按照国家有关规定办理"⟩
theorem rule_9eac690d36ba_10 (e : Evidence) (i : Position) :
    review check_9eac690d36ba_10 e i = .listed ↔
    e.applies check_9eac690d36ba_10 i (words check_9eac690d36ba_10 i) = .yes ∧
    e.fact check_9eac690d36ba_10 i (words check_9eac690d36ba_10 i) = .yes :=
  positive_iff check_9eac690d36ba_10 e i
example : tests check_9eac690d36ba_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第二十二条（节选）　地名标志按照以下分工设置和管理，负责设置地名标志的责任单位应当在标准地名批准后两个月内设置：（一）行政区域界位标志，市区范围内的由市人民政府地名行政主管部门负责，区属乡（镇）和旗县范围内的由所在地旗县区人民政府地名行政主管部门负责，行政村、自然村等地名标志由乡（镇）人民政府负责。制作所需费用列入同级财政预算；（二）街、路、巷地名标志和门牌的设置和管理，按照分级管理的原则，市区范围内的由市人民政府地名行政主管部门负责，区属乡（镇）和旗县范围内的由所在地旗县区人民政府地名行政主管部门负责。制作所需经费列入同级财政预算；
按引导语核对前两项的归属
-/
def check_9eac690d36ba_22 : Rule :=
  ⟨"地名标志按照以下分工设置和管理，负责设置地名标志的责任单位应当在标准地名批准后两个月内设置", .member, "行政区域界位标志，市区范围内的由市人民政府地名行政主管部门负责，区属乡（镇）和旗县范围内的由所在地旗县区人民政府地名行政主管部门负责，行政村、自然村等地名标志由乡（镇）人民政府负责。制作所需费用列入同级财政预算", "街、路、巷地名标志和门牌的设置和管理，按照分级管理的原则，市区范围内的由市人民政府地名行政主管部门负责，区属乡（镇）和旗县范围内的由所在地旗县区人民政府地名行政主管部门负责。制作所需经费列入同级财政预算"⟩
theorem rule_9eac690d36ba_22 (e : Evidence) (i : Position) :
    review check_9eac690d36ba_22 e i = .listed ↔
    e.applies check_9eac690d36ba_22 i (words check_9eac690d36ba_22 i) = .yes ∧
    e.fact check_9eac690d36ba_22 i (words check_9eac690d36ba_22 i) = .yes :=
  positive_iff check_9eac690d36ba_22 e i
example : tests check_9eac690d36ba_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第三十三条（节选）　建设项目选址意见书核发程序：（一）建设单位或者个人持有关申报材料，向城乡规划主管部门提出申请；（二）城乡规划主管部门对申报材料进行审核，符合相关规划要求的，核发建设项目选址意见书；不符合的作出不予许可的决定并说明理由，告知权利。
按引导语核对前两项的归属
-/
def check_24cb41f81f3e_33 : Rule :=
  ⟨"建设项目选址意见书核发程序", .member, "建设单位或者个人持有关申报材料，向城乡规划主管部门提出申请", "城乡规划主管部门对申报材料进行审核，符合相关规划要求的，核发建设项目选址意见书；不符合的作出不予许可的决定并说明理由，告知权利"⟩
theorem rule_24cb41f81f3e_33 (e : Evidence) (i : Position) :
    review check_24cb41f81f3e_33 e i = .listed ↔
    e.applies check_24cb41f81f3e_33 i (words check_24cb41f81f3e_33 i) = .yes ∧
    e.fact check_24cb41f81f3e_33 i (words check_24cb41f81f3e_33 i) = .yes :=
  positive_iff check_24cb41f81f3e_33 e i
example : tests check_24cb41f81f3e_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第三十五条（节选）　以划拨方式提供国有土地使用权的及在城市、镇总体规划建设用地范围内的集体建设用地，建设用地规划许可证的核发程序：（一）建设单位或者个人持有关申报材料，向城乡规划主管部门提出申请；（二）城乡规划主管部门依据经批准的控制性详细规划核定建设用地的位置、面积、允许建设的范围，核发建设用地规划许可证；不符合的作出不予许可的决定并说明理由，告知权利。
按引导语核对前两项的归属
-/
def check_24cb41f81f3e_35 : Rule :=
  ⟨"以划拨方式提供国有土地使用权的及在城市、镇总体规划建设用地范围内的集体建设用地，建设用地规划许可证的核发程序", .member, "建设单位或者个人持有关申报材料，向城乡规划主管部门提出申请", "城乡规划主管部门依据经批准的控制性详细规划核定建设用地的位置、面积、允许建设的范围，核发建设用地规划许可证；不符合的作出不予许可的决定并说明理由，告知权利"⟩
theorem rule_24cb41f81f3e_35 (e : Evidence) (i : Position) :
    review check_24cb41f81f3e_35 e i = .listed ↔
    e.applies check_24cb41f81f3e_35 i (words check_24cb41f81f3e_35 i) = .yes ∧
    e.fact check_24cb41f81f3e_35 i (words check_24cb41f81f3e_35 i) = .yes :=
  positive_iff check_24cb41f81f3e_35 e i
example : tests check_24cb41f81f3e_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第三十八条（节选）　以出让方式取得国有土地使用权的建设项目，建设用地规划许可证的核发程序：（一）建设单位或者个人持有关申报材料，向城乡规划主管部门提出申请；（二）城乡规划主管部门对申报材料进行审核，符合控制性详细规划要求的核发建设用地规划许可证，不符合的作出不予许可的决定并说明理由，告知权利。
按引导语核对前两项的归属
-/
def check_24cb41f81f3e_38 : Rule :=
  ⟨"以出让方式取得国有土地使用权的建设项目，建设用地规划许可证的核发程序", .member, "建设单位或者个人持有关申报材料，向城乡规划主管部门提出申请", "城乡规划主管部门对申报材料进行审核，符合控制性详细规划要求的核发建设用地规划许可证，不符合的作出不予许可的决定并说明理由，告知权利"⟩
theorem rule_24cb41f81f3e_38 (e : Evidence) (i : Position) :
    review check_24cb41f81f3e_38 e i = .listed ↔
    e.applies check_24cb41f81f3e_38 i (words check_24cb41f81f3e_38 i) = .yes ∧
    e.fact check_24cb41f81f3e_38 i (words check_24cb41f81f3e_38 i) = .yes :=
  positive_iff check_24cb41f81f3e_38 e i
example : tests check_24cb41f81f3e_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第四十一条（节选）　建设工程规划许可证核发程序：（一）建设单位或者个人持有关申报材料，向城乡规划主管部门提出申请；（二）城乡规划主管部门对申报材料进行审核，征求相关部门意见，符合控制性详细规划和建设项目选址意见书或者规划条件要求的，将审批内容进行现场和网上公示，经公示后无异议的建设项目，核发建设工程规划许可证，重要地段、较大规模的建设项目还应当组织专家论证；不符合的作出不予许可的决定并说明理由，告知权利。
按引导语核对前两项的归属
-/
def check_24cb41f81f3e_41 : Rule :=
  ⟨"建设工程规划许可证核发程序", .member, "建设单位或者个人持有关申报材料，向城乡规划主管部门提出申请", "城乡规划主管部门对申报材料进行审核，征求相关部门意见，符合控制性详细规划和建设项目选址意见书或者规划条件要求的，将审批内容进行现场和网上公示，经公示后无异议的建设项目，核发建设工程规划许可证，重要地段、较大规模的建设项目还应当组织专家论证；不符合的作出不予许可的决定并说明理由，告知权利"⟩
theorem rule_24cb41f81f3e_41 (e : Evidence) (i : Position) :
    review check_24cb41f81f3e_41 e i = .listed ↔
    e.applies check_24cb41f81f3e_41 i (words check_24cb41f81f3e_41 i) = .yes ∧
    e.fact check_24cb41f81f3e_41 i (words check_24cb41f81f3e_41 i) = .yes :=
  positive_iff check_24cb41f81f3e_41 e i
example : tests check_24cb41f81f3e_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第五十二条（节选）　乡、村庄规划区内的乡镇企业、乡村公共设施和公益事业建设，乡村建设规划许可证核发程序：（一）建设单位或者个人持申报材料向乡镇人民政府提出申请，由乡镇人民政府报市、旗县人民政府城乡规划主管部门；（二）市、旗县人民政府城乡规划主管部门对申报材料进行审核，对符合规划要求的，验线后核发乡村建设规划许可证；不符合规划要求的作出不予许可的决定并说明理由，告知权利。
按引导语核对前两项的归属
-/
def check_24cb41f81f3e_52 : Rule :=
  ⟨"乡、村庄规划区内的乡镇企业、乡村公共设施和公益事业建设，乡村建设规划许可证核发程序", .member, "建设单位或者个人持申报材料向乡镇人民政府提出申请，由乡镇人民政府报市、旗县人民政府城乡规划主管部门", "市、旗县人民政府城乡规划主管部门对申报材料进行审核，对符合规划要求的，验线后核发乡村建设规划许可证；不符合规划要求的作出不予许可的决定并说明理由，告知权利"⟩
theorem rule_24cb41f81f3e_52 (e : Evidence) (i : Position) :
    review check_24cb41f81f3e_52 e i = .listed ↔
    e.applies check_24cb41f81f3e_52 i (words check_24cb41f81f3e_52 i) = .yes ∧
    e.fact check_24cb41f81f3e_52 i (words check_24cb41f81f3e_52 i) = .yes :=
  positive_iff check_24cb41f81f3e_52 e i
example : tests check_24cb41f81f3e_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第五十三条（节选）　在乡、村庄规划区内的农村村民住宅建设，乡村建设规划许可证核发程序：（一）区辖乡镇村民向村民委员会提出书面申请，村民会议讨论通过后，经区辖乡镇、区人民政府审查，由村民委员会统一持申报材料报市人民政府城乡规划主管部门审批；（二）旗县的乡镇村民向村民委员会提出书面申请，村民会议讨论通过后，经乡镇人民政府审查，由村民委员会统一持申报材料报旗县人民政府城乡规划主管部门审批；
按引导语核对前两项的归属
-/
def check_24cb41f81f3e_53 : Rule :=
  ⟨"在乡、村庄规划区内的农村村民住宅建设，乡村建设规划许可证核发程序", .member, "区辖乡镇村民向村民委员会提出书面申请，村民会议讨论通过后，经区辖乡镇、区人民政府审查，由村民委员会统一持申报材料报市人民政府城乡规划主管部门审批", "旗县的乡镇村民向村民委员会提出书面申请，村民会议讨论通过后，经乡镇人民政府审查，由村民委员会统一持申报材料报旗县人民政府城乡规划主管部门审批"⟩
theorem rule_24cb41f81f3e_53 (e : Evidence) (i : Position) :
    review check_24cb41f81f3e_53 e i = .listed ↔
    e.applies check_24cb41f81f3e_53 i (words check_24cb41f81f3e_53 i) = .yes ∧
    e.fact check_24cb41f81f3e_53 i (words check_24cb41f81f3e_53 i) = .yes :=
  positive_iff check_24cb41f81f3e_53 e i
example : tests check_24cb41f81f3e_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第二十四条（节选）　供水设施安全保护范围内，禁止从事下列活动：（一）种植根深植物、养殖、修建建筑物或者构筑物；（二）开挖渠沟、取土、堆压重物、掩埋、圈占、遮挡阀井、表井、消火栓及消防水鹤；
按引导语核对前两项禁止事项
-/
def check_b3d531296679_24 : Rule :=
  ⟨"供水设施安全保护范围内，禁止从事下列活动", .ban, "种植根深植物、养殖、修建建筑物或者构筑物", "开挖渠沟、取土、堆压重物、掩埋、圈占、遮挡阀井、表井、消火栓及消防水鹤"⟩
theorem rule_b3d531296679_24 (e : Evidence) (i : Position) :
    review check_b3d531296679_24 e i = .prohibited ↔
    e.applies check_b3d531296679_24 i (words check_b3d531296679_24 i) = .yes ∧
    e.fact check_b3d531296679_24 i (words check_b3d531296679_24 i) = .yes :=
  positive_iff check_b3d531296679_24 e i
example : tests check_b3d531296679_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第二十五条（节选）　乘坐城市公共汽车的乘客应当遵守社会公德，服从乘务人员的管理，并遵守以下规定：（一）在规定站点依次登车；（二）主动投币、刷卡或者出示免费乘车证件；
按引导语核对前两项义务
-/
def check_207b63113ee8_25 : Rule :=
  ⟨"乘坐城市公共汽车的乘客应当遵守社会公德，服从乘务人员的管理，并遵守以下规定", .must, "在规定站点依次登车", "主动投币、刷卡或者出示免费乘车证件"⟩
theorem rule_207b63113ee8_25 (e : Evidence) (i : Position) :
    review check_207b63113ee8_25 e i = .fulfilled ↔
    e.applies check_207b63113ee8_25 i (words check_207b63113ee8_25 i) = .yes ∧
    e.fact check_207b63113ee8_25 i (words check_207b63113ee8_25 i) = .yes :=
  positive_iff check_207b63113ee8_25 e i
example : tests check_207b63113ee8_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第三十三条（节选）　对违反本条例规定的行为，按照下列规定予以处罚：（一）违反本条例第十一条第一款规定使用商品房预售款项的，由住房城乡建设主管部门责令限期纠正，可以并处违法所得三倍以下但每套商品房不超过3万元的罚款；（二）违反本条例第十三条规定发布房地产广告的，由市场监督管理主管部门依照国家有关规定进行处罚；
按引导语核对前两项的归属
-/
def check_fc7e751185bc_33 : Rule :=
  ⟨"对违反本条例规定的行为，按照下列规定予以处罚", .member, "违反本条例第十一条第一款规定使用商品房预售款项的，由住房城乡建设主管部门责令限期纠正，可以并处违法所得三倍以下但每套商品房不超过3万元的罚款", "违反本条例第十三条规定发布房地产广告的，由市场监督管理主管部门依照国家有关规定进行处罚"⟩
theorem rule_fc7e751185bc_33 (e : Evidence) (i : Position) :
    review check_fc7e751185bc_33 e i = .listed ↔
    e.applies check_fc7e751185bc_33 i (words check_fc7e751185bc_33 i) = .yes ∧
    e.fact check_fc7e751185bc_33 i (words check_fc7e751185bc_33 i) = .yes :=
  positive_iff check_fc7e751185bc_33 e i
example : tests check_fc7e751185bc_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第二十条（节选）　出租汽车经营者应当遵守下列规定：（一）建立车辆维护制度，对车辆进行维护并保存维护记录，保证车辆技术性能状况良好；（二）确保车辆安装和使用符合国家标准的车载设施设备并定期维护；
按引导语核对前两项义务
-/
def check_36f1bc958b6e_20 : Rule :=
  ⟨"出租汽车经营者应当遵守下列规定", .must, "建立车辆维护制度，对车辆进行维护并保存维护记录，保证车辆技术性能状况良好", "确保车辆安装和使用符合国家标准的车载设施设备并定期维护"⟩
theorem rule_36f1bc958b6e_20 (e : Evidence) (i : Position) :
    review check_36f1bc958b6e_20 e i = .fulfilled ↔
    e.applies check_36f1bc958b6e_20 i (words check_36f1bc958b6e_20 i) = .yes ∧
    e.fact check_36f1bc958b6e_20 i (words check_36f1bc958b6e_20 i) = .yes :=
  positive_iff check_36f1bc958b6e_20 e i
example : tests check_36f1bc958b6e_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第二十二条（节选）　出租汽车应当符合下列运营规定：（一）车门功能正常，车窗玻璃齐全、密闭良好，清洁明亮无破损、无遮蔽物，升降功能有效；（二）车辆的行李箱整洁、照明有效，有可供乘客放置行李物品的空间；
按引导语核对前两项义务
-/
def check_36f1bc958b6e_22 : Rule :=
  ⟨"出租汽车应当符合下列运营规定", .must, "车门功能正常，车窗玻璃齐全、密闭良好，清洁明亮无破损、无遮蔽物，升降功能有效", "车辆的行李箱整洁、照明有效，有可供乘客放置行李物品的空间"⟩
theorem rule_36f1bc958b6e_22 (e : Evidence) (i : Position) :
    review check_36f1bc958b6e_22 e i = .fulfilled ↔
    e.applies check_36f1bc958b6e_22 i (words check_36f1bc958b6e_22 i) = .yes ∧
    e.fact check_36f1bc958b6e_22 i (words check_36f1bc958b6e_22 i) = .yes :=
  positive_iff check_36f1bc958b6e_22 e i
example : tests check_36f1bc958b6e_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第三十一条（节选）　房屋有下列情形之一且危及公共安全的，由所在地房屋使用安全管理行政主管部门责令房屋使用安全责任人限期治理；拒不停止使用或者逾期未治理的，由房屋使用安全管理行政主管部门依法申请人民法院强制执行：（一）房屋出现局部垮塌的；（二）房屋随时有垮塌危险的；
按引导语核对前两项的归属
-/
def check_c6254c05db57_31 : Rule :=
  ⟨"房屋有下列情形之一且危及公共安全的，由所在地房屋使用安全管理行政主管部门责令房屋使用安全责任人限期治理；拒不停止使用或者逾期未治理的，由房屋使用安全管理行政主管部门依法申请人民法院强制执行", .member, "房屋出现局部垮塌的", "房屋随时有垮塌危险的"⟩
theorem rule_c6254c05db57_31 (e : Evidence) (i : Position) :
    review check_c6254c05db57_31 e i = .listed ↔
    e.applies check_c6254c05db57_31 i (words check_c6254c05db57_31 i) = .yes ∧
    e.fact check_c6254c05db57_31 i (words check_c6254c05db57_31 i) = .yes :=
  positive_iff check_c6254c05db57_31 e i
example : tests check_c6254c05db57_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第二十一条（节选）　城市环境卫生整治工作应当符合以下要求：（一）主次干道和街巷路面平整、照明完善，卫生无死角，保持日常卫生干净整洁。无乱张贴、乱涂写、乱摆摊设点、乱扔垃圾、乱倒污水、随地吐痰现象，垃圾收集容器配置齐全；（二）垃圾收集设备设施实现全面密闭化，运输体系完善，做到日产日清；
按引导语核对前两项义务
-/
def check_0efe65f382f1_21 : Rule :=
  ⟨"城市环境卫生整治工作应当符合以下要求", .must, "主次干道和街巷路面平整、照明完善，卫生无死角，保持日常卫生干净整洁。无乱张贴、乱涂写、乱摆摊设点、乱扔垃圾、乱倒污水、随地吐痰现象，垃圾收集容器配置齐全", "垃圾收集设备设施实现全面密闭化，运输体系完善，做到日产日清"⟩
theorem rule_0efe65f382f1_21 (e : Evidence) (i : Position) :
    review check_0efe65f382f1_21 e i = .fulfilled ↔
    e.applies check_0efe65f382f1_21 i (words check_0efe65f382f1_21 i) = .yes ∧
    e.fact check_0efe65f382f1_21 i (words check_0efe65f382f1_21 i) = .yes :=
  positive_iff check_0efe65f382f1_21 e i
example : tests check_0efe65f382f1_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第十条（节选）　市人民政府农业农村主管部门应当会同自然资源、生态环境主管部门对下列耕地进行重点监测：（一）产出的农产品污染物含量超标的；（二）作为或者曾作为污水灌溉区的；
按引导语核对前两项的归属
-/
def check_869544b9b7d2_10 : Rule :=
  ⟨"市人民政府农业农村主管部门应当会同自然资源、生态环境主管部门对下列耕地进行重点监测", .member, "产出的农产品污染物含量超标的", "作为或者曾作为污水灌溉区的"⟩
theorem rule_869544b9b7d2_10 (e : Evidence) (i : Position) :
    review check_869544b9b7d2_10 e i = .listed ↔
    e.applies check_869544b9b7d2_10 i (words check_869544b9b7d2_10 i) = .yes ∧
    e.fact check_869544b9b7d2_10 i (words check_869544b9b7d2_10 i) = .yes :=
  positive_iff check_869544b9b7d2_10 e i
example : tests check_869544b9b7d2_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第十七条（节选）　耕地使用者应当采取下列措施，防止耕地污染：（一）按照规定使用符合标准的肥料、农药和农用薄膜等农业投入品；（二）按照国家规定的范围、剂量、次数、方法和安全间隔期施用农药；
按引导语核对前两项义务
-/
def check_869544b9b7d2_17 : Rule :=
  ⟨"耕地使用者应当采取下列措施，防止耕地污染", .must, "按照规定使用符合标准的肥料、农药和农用薄膜等农业投入品", "按照国家规定的范围、剂量、次数、方法和安全间隔期施用农药"⟩
theorem rule_869544b9b7d2_17 (e : Evidence) (i : Position) :
    review check_869544b9b7d2_17 e i = .fulfilled ↔
    e.applies check_869544b9b7d2_17 i (words check_869544b9b7d2_17 i) = .yes ∧
    e.fact check_869544b9b7d2_17 i (words check_869544b9b7d2_17 i) = .yes :=
  positive_iff check_869544b9b7d2_17 e i
example : tests check_869544b9b7d2_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
