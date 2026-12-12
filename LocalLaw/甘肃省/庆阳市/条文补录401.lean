import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第二十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ccda66aa0b63_29 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_ccda66aa0b63_29 (f : Key → Fact) :
    evaluate check_ccda66aa0b63_29 f = .opposed ↔ Opposed check_ccda66aa0b63_29 f :=
  opposed_iff _ _
example : probes check_ccda66aa0b63_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第三十五条（节选）　对有关的专门委员会提出的审议意见没有采纳的，应当向其反馈。
条件义务
-/
def check_ccda66aa0b63_35 : Clause := .duty "对有关的专门委员会提出的审议意见没有采纳的" "" "向其反馈"
theorem rule_ccda66aa0b63_35 (f : Key → Fact) :
    evaluate check_ccda66aa0b63_35 f = .opposed ↔ Opposed check_ccda66aa0b63_35 f :=
  opposed_iff _ _
example : probes check_ccda66aa0b63_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第四十六条（节选）　有关机关在期限内未能作出配套规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_ccda66aa0b63_46 : Clause := .duty "有关机关在期限内未能作出配套规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_ccda66aa0b63_46 (f : Key → Fact) :
    evaluate check_ccda66aa0b63_46 f = .opposed ↔ Opposed check_ccda66aa0b63_46 f :=
  opposed_iff _ _
example : probes check_ccda66aa0b63_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第六十二条（节选）　市人民政府规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者常务委员会制定地方性法规。
条件义务
-/
def check_ccda66aa0b63_62 : Clause := .duty "市人民政府规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者常务委员会制定地方性法规"
theorem rule_ccda66aa0b63_62 (f : Key → Fact) :
    evaluate check_ccda66aa0b63_62 f = .opposed ↔ Opposed check_ccda66aa0b63_62 f :=
  opposed_iff _ _
example : probes check_ccda66aa0b63_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第二十八条（节选）　未经鉴定或者鉴定不合格的，不得投入使用。
条件禁止
-/
def check_f78c0f63a0fc_28 : Clause := .ban "未经鉴定或者鉴定不合格的" "" "投入使用"
theorem rule_f78c0f63a0fc_28 (f : Key → Fact) :
    evaluate check_f78c0f63a0fc_28 f = .opposed ↔ Opposed check_f78c0f63a0fc_28 f :=
  opposed_iff _ _
example : probes check_f78c0f63a0fc_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第十一条（节选）　利用地下空间资源单独选址建设公共停车场（库）的，建设单位应当依法单独办理规划、土地、消防等手续。
条件义务
-/
def check_75c11ec3df8f_11 : Clause := .duty "利用地下空间资源单独选址建设公共停车场（库）的" "建设单位" "依法单独办理规划、土地、消防等手续"
theorem rule_75c11ec3df8f_11 (f : Key → Fact) :
    evaluate check_75c11ec3df8f_11 f = .opposed ↔ Opposed check_75c11ec3df8f_11 f :=
  opposed_iff _ _
example : probes check_75c11ec3df8f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第十四条（节选）　县（区）公安机关交通管理部门应当在客流集中的公共场所周边道路设置临时专用停车位，并明示临时停靠时长。
并列义务
-/
def check_75c11ec3df8f_14 : Clause := .both "县（区）公安机关交通管理部门" "在客流集中的公共场所周边道路设置临时专用停车位" "明示临时停靠时长"
theorem rule_75c11ec3df8f_14 (f : Key → Fact) :
    evaluate check_75c11ec3df8f_14 f = .opposed ↔ Opposed check_75c11ec3df8f_14 f :=
  opposed_iff _ _
example : probes check_75c11ec3df8f_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第二十八条（节选）　符合条件的停车人要求在居住范围内政府投资设置的公共停车设施停放机动车并按照区域停车认证优惠价格付费的，停车设施经营管理者不得拒绝。
条件禁止
-/
def check_75c11ec3df8f_28 : Clause := .ban "符合条件的停车人要求在居住范围内政府投资设置的公共停车设施停放机动车并按照区域停车认证优惠价格付费的" "停车设施经营管理者" "拒绝"
theorem rule_75c11ec3df8f_28 (f : Key → Fact) :
    evaluate check_75c11ec3df8f_28 f = .opposed ↔ Opposed check_75c11ec3df8f_28 f :=
  opposed_iff _ _
example : probes check_75c11ec3df8f_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第三十八条（节选）　停车设施管理单位应当予以支持和配合，并提供便利。
并列义务
-/
def check_75c11ec3df8f_38 : Clause := .both "停车设施管理单位" "予以支持和配合" "提供便利"
theorem rule_75c11ec3df8f_38 (f : Key → Fact) :
    evaluate check_75c11ec3df8f_38 f = .opposed ↔ Opposed check_75c11ec3df8f_38 f :=
  opposed_iff _ _
example : probes check_75c11ec3df8f_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第十一条（节选）　县（区）住房和城乡建设部门应当建立与市级综合智慧监管服务平台相匹配的管理服务平台，并实时对接。
并列义务
-/
def check_a9765f70e928_11 : Clause := .both "县（区）住房和城乡建设部门" "建立与市级综合智慧监管服务平台相匹配的管理服务平台" "实时对接"
theorem rule_a9765f70e928_11 (f : Key → Fact) :
    evaluate check_a9765f70e928_11 f = .opposed ↔ Opposed check_a9765f70e928_11 f :=
  opposed_iff _ _
example : probes check_a9765f70e928_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第三十五条（节选）　建设单位应当在物业销售前将临时管理规约向物业买受人明示，并予以说明。
并列义务
-/
def check_e39cb1f0f207_35 : Clause := .both "建设单位" "在物业销售前将临时管理规约向物业买受人明示" "予以说明"
theorem rule_e39cb1f0f207_35 (f : Key → Fact) :
    evaluate check_e39cb1f0f207_35 f = .opposed ↔ Opposed check_e39cb1f0f207_35 f :=
  opposed_iff _ _
example : probes check_e39cb1f0f207_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第三十七条（节选）　规划设计对住宅物业住房品质有明确标准要求的，前期物业服务人应当按要求进行查验。
条件义务
-/
def check_e39cb1f0f207_37 : Clause := .duty "规划设计对住宅物业住房品质有明确标准要求的" "前期物业服务人" "按要求进行查验"
theorem rule_e39cb1f0f207_37 (f : Key → Fact) :
    evaluate check_e39cb1f0f207_37 f = .opposed ↔ Opposed check_e39cb1f0f207_37 f :=
  opposed_iff _ _
example : probes check_e39cb1f0f207_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第四十八条（节选）　业主对公布内容有异议的，物业服务人应当及时予以答复。
条件义务
-/
def check_e39cb1f0f207_48 : Clause := .duty "业主对公布内容有异议的" "物业服务人" "及时予以答复"
theorem rule_e39cb1f0f207_48 (f : Key → Fact) :
    evaluate check_e39cb1f0f207_48 f = .opposed ↔ Opposed check_e39cb1f0f207_48 f :=
  opposed_iff _ _
example : probes check_e39cb1f0f207_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第四十九条（节选）　项目经理人不能履行职责或者业主大会、业主委员会要求更换项目经理人的，物业服务人应当及时更换。
条件义务
-/
def check_e39cb1f0f207_49 : Clause := .duty "项目经理人不能履行职责或者业主大会、业主委员会要求更换项目经理人的" "物业服务人" "及时更换"
theorem rule_e39cb1f0f207_49 (f : Key → Fact) :
    evaluate check_e39cb1f0f207_49 f = .opposed ↔ Opposed check_e39cb1f0f207_49 f :=
  opposed_iff _ _
example : probes check_e39cb1f0f207_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第五十一条（节选）　物业服务人雇请保安人员的，应当遵守国家有关规定。
条件义务
-/
def check_e39cb1f0f207_51 : Clause := .duty "物业服务人雇请保安人员的" "" "遵守国家有关规定"
theorem rule_e39cb1f0f207_51 (f : Key → Fact) :
    evaluate check_e39cb1f0f207_51 f = .opposed ↔ Opposed check_e39cb1f0f207_51 f :=
  opposed_iff _ _
example : probes check_e39cb1f0f207_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第十九条（节选）　需要临时占用林地或者草地的，应当依法编制恢复林草植被和林业生产条件治理方案。
条件义务
-/
def check_56798317ad8d_19 : Clause := .duty "需要临时占用林地或者草地的" "" "依法编制恢复林草植被和林业生产条件治理方案"
theorem rule_56798317ad8d_19 (f : Key → Fact) :
    evaluate check_56798317ad8d_19 f = .opposed ↔ Opposed check_56798317ad8d_19 f :=
  opposed_iff _ _
example : probes check_56798317ad8d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
