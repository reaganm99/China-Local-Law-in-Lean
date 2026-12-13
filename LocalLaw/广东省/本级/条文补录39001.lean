import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第十一条（节选）　以代销或联营等形式销售产品者，承担与本条例规定的销售者同样的产品质量责任和义务。
地方服务对象、资金分配和明列政策事项
-/
-- 两种销售形式承担与本条例销售者同样的责任和义务。第一项取「代销」这类主体或条件，第二项取「产品质量责任」这类对应事项。
def listedPair_8eac5d407c67_11 (scope item : String) : Bool :=
  (["代销", "联营"] : List String).contains scope && (["产品质量责任", "义务"] : List String).contains item
theorem rule_8eac5d407c67_11 (s i : String) :
    listedPair_8eac5d407c67_11 s i = true ↔ s ∈ (["代销", "联营"] : List String) ∧ i ∈ (["产品质量责任", "义务"] : List String) := by
  simp only [listedPair_8eac5d407c67_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8eac5d407c67_11 "代销" "产品质量责任" = true := by decide
example : listedPair_8eac5d407c67_11 "联营" "义务" = true := by decide
example : listedPair_8eac5d407c67_11 "代销" "未列事项" = false := by decide
example : listedPair_8eac5d407c67_11 "未列对象" "义务" = false := by decide

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第三条（节选）　保税区主要发展进出口贸易、转口贸易、加工贸易、仓储物流、高科技和技术先进工业，相应发展货物运输、商品展示和销售以及金融等业务。
地方服务对象、资金分配和明列政策事项
-/
-- 限保税区主要发展业务。第一项取「保税区」这类主体或条件，第二项取「进出口贸易」这类对应事项。
def listedPair_10d60a1ac5a5_3 (scope item : String) : Bool :=
  (["保税区"] : List String).contains scope && (["进出口贸易", "转口贸易", "加工贸易", "仓储物流"] : List String).contains item
theorem rule_10d60a1ac5a5_3 (s i : String) :
    listedPair_10d60a1ac5a5_3 s i = true ↔ s ∈ (["保税区"] : List String) ∧ i ∈ (["进出口贸易", "转口贸易", "加工贸易", "仓储物流"] : List String) := by
  simp only [listedPair_10d60a1ac5a5_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_10d60a1ac5a5_3 "保税区" "进出口贸易" = true := by decide
example : listedPair_10d60a1ac5a5_3 "保税区" "仓储物流" = true := by decide
example : listedPair_10d60a1ac5a5_3 "保税区" "未列事项" = false := by decide
example : listedPair_10d60a1ac5a5_3 "未列对象" "仓储物流" = false := by decide

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第四十二条（节选）　制造业高质量发展综合考核纳入各地区、各有关部门年度绩效考核。
地方服务对象、资金分配和明列政策事项
-/
-- 制造业高质量发展综合考核应纳入的考核体系。第一项取「各地区」这类主体或条件，第二项取「年度绩效考核」这类对应事项。
def listedPair_6c2d48c4bdde_42 (scope item : String) : Bool :=
  (["各地区", "各有关部门"] : List String).contains scope && (["年度绩效考核"] : List String).contains item
theorem rule_6c2d48c4bdde_42 (s i : String) :
    listedPair_6c2d48c4bdde_42 s i = true ↔ s ∈ (["各地区", "各有关部门"] : List String) ∧ i ∈ (["年度绩效考核"] : List String) := by
  simp only [listedPair_6c2d48c4bdde_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6c2d48c4bdde_42 "各地区" "年度绩效考核" = true := by decide
example : listedPair_6c2d48c4bdde_42 "各有关部门" "年度绩效考核" = true := by decide
example : listedPair_6c2d48c4bdde_42 "各地区" "未列事项" = false := by decide
example : listedPair_6c2d48c4bdde_42 "未列对象" "年度绩效考核" = false := by decide

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第十六条（节选）　公司的住所是其主要办事机构所在地。
地方服务对象、资金分配和明列政策事项
-/
-- 限确定公司住所的法定依据，不含其他组织。第一项取「公司」这类主体或条件，第二项取「主要办事机构所在地」这类对应事项。
def listedPair_9722add26f57_16 (scope item : String) : Bool :=
  (["公司"] : List String).contains scope && (["主要办事机构所在地"] : List String).contains item
theorem rule_9722add26f57_16 (s i : String) :
    listedPair_9722add26f57_16 s i = true ↔ s ∈ (["公司"] : List String) ∧ i ∈ (["主要办事机构所在地"] : List String) := by
  simp only [listedPair_9722add26f57_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9722add26f57_16 "公司" "主要办事机构所在地" = true := by decide
example : listedPair_9722add26f57_16 "公司" "主要办事机构所在地" = true := by decide
example : listedPair_9722add26f57_16 "公司" "未列事项" = false := by decide
example : listedPair_9722add26f57_16 "未列对象" "主要办事机构所在地" = false := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第四十七条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明；
地方服务对象、资金分配和明列政策事项
-/
-- 常委会审议地方性法规案在全体会议上的听取事项。第一项取「第一次审议」这类主体或条件，第二项取「提案人的说明」这类对应事项。
def listedPair_a9ef6a47ad76_47 (scope item : String) : Bool :=
  (["第一次审议"] : List String).contains scope && (["提案人的说明"] : List String).contains item
theorem rule_a9ef6a47ad76_47 (s i : String) :
    listedPair_a9ef6a47ad76_47 s i = true ↔ s ∈ (["第一次审议"] : List String) ∧ i ∈ (["提案人的说明"] : List String) := by
  simp only [listedPair_a9ef6a47ad76_47, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a9ef6a47ad76_47 "第一次审议" "提案人的说明" = true := by decide
example : listedPair_a9ef6a47ad76_47 "第一次审议" "提案人的说明" = true := by decide
example : listedPair_a9ef6a47ad76_47 "第一次审议" "未列事项" = false := by decide
example : listedPair_a9ef6a47ad76_47 "未列对象" "提案人的说明" = false := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第九十三条（节选）　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释草案说明，由分组会议对法规解释草案进行审议。
地方服务对象、资金分配和明列政策事项
-/
-- 限已列入会议议程的解释案，核对承担说明职责的机构。第一项取「地方性法规解释案」这类主体或条件，第二项取「常务委员会法制工作机构」这类对应事项。
def listedPair_a9ef6a47ad76_93 (scope item : String) : Bool :=
  (["地方性法规解释案"] : List String).contains scope && (["常务委员会法制工作机构"] : List String).contains item
theorem rule_a9ef6a47ad76_93 (s i : String) :
    listedPair_a9ef6a47ad76_93 s i = true ↔ s ∈ (["地方性法规解释案"] : List String) ∧ i ∈ (["常务委员会法制工作机构"] : List String) := by
  simp only [listedPair_a9ef6a47ad76_93, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a9ef6a47ad76_93 "地方性法规解释案" "常务委员会法制工作机构" = true := by decide
example : listedPair_a9ef6a47ad76_93 "地方性法规解释案" "常务委员会法制工作机构" = true := by decide
example : listedPair_a9ef6a47ad76_93 "地方性法规解释案" "未列事项" = false := by decide
example : listedPair_a9ef6a47ad76_93 "未列对象" "常务委员会法制工作机构" = false := by decide

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第三十九条（节选）　地方各级总工会的离休、退休人员的待遇标准和资金来源，与国家机关工作人员同等对待。
地方服务对象、资金分配和明列政策事项
-/
-- 核对地方各级总工会所列人员与国家机关工作人员同等对待的项目。第一项取「离休」这类主体或条件，第二项取「待遇标准」这类对应事项。
def listedPair_9aa041a76dfb_39 (scope item : String) : Bool :=
  (["离休", "退休"] : List String).contains scope && (["待遇标准", "资金来源"] : List String).contains item
theorem rule_9aa041a76dfb_39 (s i : String) :
    listedPair_9aa041a76dfb_39 s i = true ↔ s ∈ (["离休", "退休"] : List String) ∧ i ∈ (["待遇标准", "资金来源"] : List String) := by
  simp only [listedPair_9aa041a76dfb_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9aa041a76dfb_39 "离休" "待遇标准" = true := by decide
example : listedPair_9aa041a76dfb_39 "退休" "资金来源" = true := by decide
example : listedPair_9aa041a76dfb_39 "离休" "未列事项" = false := by decide
example : listedPair_9aa041a76dfb_39 "未列对象" "资金来源" = false := by decide

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第四条（节选）　数字经济发展以数字产业化和产业数字化为核心。
地方服务对象、资金分配和明列政策事项
-/
-- 限明列的两个核心方向。第一项取「数字经济发展」这类主体或条件，第二项取「数字产业化」这类对应事项。
def listedPair_d52d99da2583_4 (scope item : String) : Bool :=
  (["数字经济发展"] : List String).contains scope && (["数字产业化", "产业数字化"] : List String).contains item
theorem rule_d52d99da2583_4 (s i : String) :
    listedPair_d52d99da2583_4 s i = true ↔ s ∈ (["数字经济发展"] : List String) ∧ i ∈ (["数字产业化", "产业数字化"] : List String) := by
  simp only [listedPair_d52d99da2583_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d52d99da2583_4 "数字经济发展" "数字产业化" = true := by decide
example : listedPair_d52d99da2583_4 "数字经济发展" "产业数字化" = true := by decide
example : listedPair_d52d99da2583_4 "数字经济发展" "未列事项" = false := by decide
example : listedPair_d52d99da2583_4 "未列对象" "产业数字化" = false := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第七十二条（节选）　违反公共场所控制吸烟规定的法律责任，由地级以上市结合本地实际作出具体规定。
地方服务对象、资金分配和明列政策事项
-/
-- 仅核对结合本地实际规定违法责任的层级。第一项取「公共场所控制吸烟」这类主体或条件，第二项取「地级以上市」这类对应事项。
def listedPair_27e71cb82a11_72 (scope item : String) : Bool :=
  (["公共场所控制吸烟"] : List String).contains scope && (["地级以上市"] : List String).contains item
theorem rule_27e71cb82a11_72 (s i : String) :
    listedPair_27e71cb82a11_72 s i = true ↔ s ∈ (["公共场所控制吸烟"] : List String) ∧ i ∈ (["地级以上市"] : List String) := by
  simp only [listedPair_27e71cb82a11_72, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_27e71cb82a11_72 "公共场所控制吸烟" "地级以上市" = true := by decide
example : listedPair_27e71cb82a11_72 "公共场所控制吸烟" "地级以上市" = true := by decide
example : listedPair_27e71cb82a11_72 "公共场所控制吸烟" "未列事项" = false := by decide
example : listedPair_27e71cb82a11_72 "未列对象" "地级以上市" = false := by decide

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第七条（节选）　公共信用信息平台统一归口发布政策、公开信息、提供公共信用服务、支撑公共信用信息应用等。
地方服务对象、资金分配和明列政策事项
-/
-- 明列统一归口事项。第一项取「公共信用信息平台」这类主体或条件，第二项取「发布政策」这类对应事项。
def listedPair_f33edbcd2fa9_7 (scope item : String) : Bool :=
  (["公共信用信息平台"] : List String).contains scope && (["发布政策", "公开信息", "提供公共信用服务"] : List String).contains item
theorem rule_f33edbcd2fa9_7 (s i : String) :
    listedPair_f33edbcd2fa9_7 s i = true ↔ s ∈ (["公共信用信息平台"] : List String) ∧ i ∈ (["发布政策", "公开信息", "提供公共信用服务"] : List String) := by
  simp only [listedPair_f33edbcd2fa9_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f33edbcd2fa9_7 "公共信用信息平台" "发布政策" = true := by decide
example : listedPair_f33edbcd2fa9_7 "公共信用信息平台" "提供公共信用服务" = true := by decide
example : listedPair_f33edbcd2fa9_7 "公共信用信息平台" "未列事项" = false := by decide
example : listedPair_f33edbcd2fa9_7 "未列对象" "提供公共信用服务" = false := by decide

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第三十九条（节选）　企业的公益金，用于本企业职工的集体福利。
地方服务对象、资金分配和明列政策事项
-/
-- 限定受益范围和用途。第一项取「企业的公益金」这类主体或条件，第二项取「本企业职工的集体福利」这类对应事项。
def listedPair_6cddcc966663_39 (scope item : String) : Bool :=
  (["企业的公益金"] : List String).contains scope && (["本企业职工的集体福利"] : List String).contains item
theorem rule_6cddcc966663_39 (s i : String) :
    listedPair_6cddcc966663_39 s i = true ↔ s ∈ (["企业的公益金"] : List String) ∧ i ∈ (["本企业职工的集体福利"] : List String) := by
  simp only [listedPair_6cddcc966663_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6cddcc966663_39 "企业的公益金" "本企业职工的集体福利" = true := by decide
example : listedPair_6cddcc966663_39 "企业的公益金" "本企业职工的集体福利" = true := by decide
example : listedPair_6cddcc966663_39 "企业的公益金" "未列事项" = false := by decide
example : listedPair_6cddcc966663_39 "未列对象" "本企业职工的集体福利" = false := by decide

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第十一条（节选）　对行政执法的合法性监督，包括执法主体、执法权限、执法程序的合法性，执法决定的合法性和适当性，执法主体不履行或者不正确履行法定职责的情况。
地方服务对象、资金分配和明列政策事项
-/
-- 逐项核对行政执法合法性监督对象。第一项取「合法性监督」这类主体或条件，第二项取「执法主体」这类对应事项。
def listedPair_c63a87e21e80_11 (scope item : String) : Bool :=
  (["合法性监督"] : List String).contains scope && (["执法主体", "执法权限", "执法程序"] : List String).contains item
theorem rule_c63a87e21e80_11 (s i : String) :
    listedPair_c63a87e21e80_11 s i = true ↔ s ∈ (["合法性监督"] : List String) ∧ i ∈ (["执法主体", "执法权限", "执法程序"] : List String) := by
  simp only [listedPair_c63a87e21e80_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c63a87e21e80_11 "合法性监督" "执法主体" = true := by decide
example : listedPair_c63a87e21e80_11 "合法性监督" "执法程序" = true := by decide
example : listedPair_c63a87e21e80_11 "合法性监督" "未列事项" = false := by decide
example : listedPair_c63a87e21e80_11 "未列对象" "执法程序" = false := by decide

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第十六条（节选）　对纠错问责机制落实情况的监督，包括改正错误、查找原因、责令公开道歉、停职检查、引咎辞职、责令辞职、罢免等问责方式和程序的落实情况。
地方服务对象、资金分配和明列政策事项
-/
-- 限监督内容，未推断个案应适用哪一措施。第一项取「纠错问责机制」这类主体或条件，第二项取「改正错误」这类对应事项。
def listedPair_c63a87e21e80_16 (scope item : String) : Bool :=
  (["纠错问责机制"] : List String).contains scope && (["改正错误", "查找原因", "责令公开道歉", "停职检查"] : List String).contains item
theorem rule_c63a87e21e80_16 (s i : String) :
    listedPair_c63a87e21e80_16 s i = true ↔ s ∈ (["纠错问责机制"] : List String) ∧ i ∈ (["改正错误", "查找原因", "责令公开道歉", "停职检查"] : List String) := by
  simp only [listedPair_c63a87e21e80_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c63a87e21e80_16 "纠错问责机制" "改正错误" = true := by decide
example : listedPair_c63a87e21e80_16 "纠错问责机制" "停职检查" = true := by decide
example : listedPair_c63a87e21e80_16 "纠错问责机制" "未列事项" = false := by decide
example : listedPair_c63a87e21e80_16 "未列对象" "停职检查" = false := by decide

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第二十六条（节选）　对行政执法主体的评议考核主要包括主体资格、执法行为、执法程序和执法决定的合法性，以及规范性文件的制定发布、行政执法案卷的制作、行政复议和行政诉讼的结果等情况。
地方服务对象、资金分配和明列政策事项
-/
-- 核对评议考核列举项目。第一项取「行政执法主体」这类主体或条件，第二项取「主体资格」这类对应事项。
def listedPair_42a641fe546f_26 (scope item : String) : Bool :=
  (["行政执法主体"] : List String).contains scope && (["主体资格", "执法行为", "执法程序"] : List String).contains item
theorem rule_42a641fe546f_26 (s i : String) :
    listedPair_42a641fe546f_26 s i = true ↔ s ∈ (["行政执法主体"] : List String) ∧ i ∈ (["主体资格", "执法行为", "执法程序"] : List String) := by
  simp only [listedPair_42a641fe546f_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_42a641fe546f_26 "行政执法主体" "主体资格" = true := by decide
example : listedPair_42a641fe546f_26 "行政执法主体" "执法程序" = true := by decide
example : listedPair_42a641fe546f_26 "行政执法主体" "未列事项" = false := by decide
example : listedPair_42a641fe546f_26 "未列对象" "执法程序" = false := by decide

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第二十七条（节选）　对行政执法人员的评议考核主要包括执法资格，履行岗位职责，实施行政处罚、行政许可和行政强制等情况以及行政执法主体确定的其他需要评议考核的内容。
地方服务对象、资金分配和明列政策事项
-/
-- 核对人员评议考核的独立项目。第一项取「行政执法人员」这类主体或条件，第二项取「执法资格」这类对应事项。
def listedPair_42a641fe546f_27 (scope item : String) : Bool :=
  (["行政执法人员"] : List String).contains scope && (["执法资格", "履行岗位职责"] : List String).contains item
theorem rule_42a641fe546f_27 (s i : String) :
    listedPair_42a641fe546f_27 s i = true ↔ s ∈ (["行政执法人员"] : List String) ∧ i ∈ (["执法资格", "履行岗位职责"] : List String) := by
  simp only [listedPair_42a641fe546f_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_42a641fe546f_27 "行政执法人员" "执法资格" = true := by decide
example : listedPair_42a641fe546f_27 "行政执法人员" "履行岗位职责" = true := by decide
example : listedPair_42a641fe546f_27 "行政执法人员" "未列事项" = false := by decide
example : listedPair_42a641fe546f_27 "未列对象" "履行岗位职责" = false := by decide

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第四条（节选）　开发区遵循"平等互利、共同发展"的原则，外引内联，引进先进技术及先进管理经验，发展外向型经济，重点兴办资金、技术密集型产业，加快发展新兴产业和第三产业，把开发区建设成为粤西地区高新技术产业基地。
地方服务对象、资金分配和明列政策事项
-/
-- 核对开发区应当遵循的原则。第一项取「开发区」这类主体或条件，第二项取「平等互利」这类对应事项。
def listedPair_9c7d64412b9d_4 (scope item : String) : Bool :=
  (["开发区"] : List String).contains scope && (["平等互利", "共同发展"] : List String).contains item
theorem rule_9c7d64412b9d_4 (s i : String) :
    listedPair_9c7d64412b9d_4 s i = true ↔ s ∈ (["开发区"] : List String) ∧ i ∈ (["平等互利", "共同发展"] : List String) := by
  simp only [listedPair_9c7d64412b9d_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9c7d64412b9d_4 "开发区" "平等互利" = true := by decide
example : listedPair_9c7d64412b9d_4 "开发区" "共同发展" = true := by decide
example : listedPair_9c7d64412b9d_4 "开发区" "未列事项" = false := by decide
example : listedPair_9c7d64412b9d_4 "未列对象" "共同发展" = false := by decide

end LocalLaw.Supplement
