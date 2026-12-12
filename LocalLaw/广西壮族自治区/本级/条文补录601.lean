import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第十八条（节选）　设区的市、县（市、区）、乡镇、村设有垃圾集中处理设施的，应当接纳具备转运条件的乡村所产生的生活垃圾进行处理；
分句条件义务
-/
def check_72bb4eca39cd_18 : Branch := ⟨.d, "设区的市、县（市、区）、乡镇、村设有垃圾集中处理设施的", "", "接纳具备转运条件的乡村所产生的生活垃圾进行处理", ""⟩
theorem rule_72bb4eca39cd_18 (e) :
    evaluate check_72bb4eca39cd_18 e = .opposed ↔ Violated check_72bb4eca39cd_18 e :=
  conflict_iff _ _
example : tests check_72bb4eca39cd_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第十三条（节选）　未达到水环境质量改善目标要求的，设区的市、县级人民政府应当根据水污染防治规划制定本行政区域的限期达标规划，并采取具体措施按期达标。
条件下的两项义务
-/
def check_3d2ad24e5d8b_13 : Branch := ⟨.dd, "未达到水环境质量改善目标要求的", "设区的市、县级人民政府", "根据水污染防治规划制定本行政区域的限期达标规划", "采取具体措施按期达标"⟩
theorem rule_3d2ad24e5d8b_13 (e) :
    evaluate check_3d2ad24e5d8b_13 e = .opposed ↔ Violated check_3d2ad24e5d8b_13 e :=
  conflict_iff _ _
example : tests check_3d2ad24e5d8b_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第二十四条（节选）　县级以上人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时，应当报告水环境质量状况；
分句条件义务
-/
def check_3d2ad24e5d8b_24 : Branch := ⟨.d, "县级以上人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时", "", "报告水环境质量状况", ""⟩
theorem rule_3d2ad24e5d8b_24 (e) :
    evaluate check_3d2ad24e5d8b_24 e = .opposed ↔ Violated check_3d2ad24e5d8b_24 e :=
  conflict_iff _ _
example : tests check_3d2ad24e5d8b_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第四十三条（节选）　可能对受纳水体水质造成严重影响的，应当采取应急处理措施，并向社会公告。
条件下的两项义务
-/
def check_3d2ad24e5d8b_43 : Branch := ⟨.dd, "可能对受纳水体水质造成严重影响的", "", "采取应急处理措施", "向社会公告"⟩
theorem rule_3d2ad24e5d8b_43 (e) :
    evaluate check_3d2ad24e5d8b_43 e = .opposed ↔ Violated check_3d2ad24e5d8b_43 e :=
  conflict_iff _ _
example : tests check_3d2ad24e5d8b_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第五十七条（节选）　多层地下水的含水层水质差异较大的，应当分层开采；
分句条件义务
-/
def check_3d2ad24e5d8b_57 : Branch := ⟨.d, "多层地下水的含水层水质差异较大的", "", "分层开采", ""⟩
theorem rule_3d2ad24e5d8b_57 (e) :
    evaluate check_3d2ad24e5d8b_57 e = .opposed ↔ Violated check_3d2ad24e5d8b_57 e :=
  conflict_iff _ _
example : tests check_3d2ad24e5d8b_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第六十六条（节选）　接到通报后，有关县级以上人民政府应当及时采取必要的应急处置措施。
分句条件义务
-/
def check_3d2ad24e5d8b_66 : Branch := ⟨.d, "接到通报后", "有关县级以上人民政府", "及时采取必要的应急处置措施", ""⟩
theorem rule_3d2ad24e5d8b_66 (e) :
    evaluate check_3d2ad24e5d8b_66 e = .opposed ↔ Violated check_3d2ad24e5d8b_66 e :=
  conflict_iff _ _
example : tests check_3d2ad24e5d8b_66 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第三十七条（节选）　餐饮服务经营者不得违反国家规定使用一次性塑料餐具，不得违反自治区规定主动提供其他一次性餐具。
两项禁止
-/
def check_d8d4949f1a9a_37 : Branch := ⟨.bb, "", "餐饮服务经营者", "违反国家规定使用一次性塑料餐具", "违反自治区规定主动提供其他一次性餐具"⟩
theorem rule_d8d4949f1a9a_37 (e) :
    evaluate check_d8d4949f1a9a_37 e = .opposed ↔ Violated check_d8d4949f1a9a_37 e :=
  conflict_iff _ _
example : tests check_d8d4949f1a9a_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第十三条（节选）　自治区人民政府食品安全监督管理、农业农村等部门和海关在监督管理工作中发现需要进行食品安全风险评估的，应当向卫生健康部门提出食品安全风险评估的建议，并提供风险来源、相关检验数据和结论等信息、资料。
条件下的两项义务
-/
def check_17b6ffb4d880_13 : Branch := ⟨.dd, "自治区人民政府食品安全监督管理、农业农村等部门和海关在监督管理工作中发现需要进行食品安全风险评估的", "", "向卫生健康部门提出食品安全风险评估的建议", "提供风险来源、相关检验数据和结论等信息、资料"⟩
theorem rule_17b6ffb4d880_13 (e) :
    evaluate check_17b6ffb4d880_13 e = .opposed ↔ Violated check_17b6ffb4d880_13 e :=
  conflict_iff _ _
example : tests check_17b6ffb4d880_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第十四条（节选）　需要制定、修订相关食品安全地方标准的，自治区人民政府卫生健康部门应当及时制定、修订。
分句条件义务
-/
def check_17b6ffb4d880_14 : Branch := ⟨.d, "需要制定、修订相关食品安全地方标准的", "自治区人民政府卫生健康部门", "及时制定、修订", ""⟩
theorem rule_17b6ffb4d880_14 (e) :
    evaluate check_17b6ffb4d880_14 e = .opposed ↔ Violated check_17b6ffb4d880_14 e :=
  conflict_iff _ _
example : tests check_17b6ffb4d880_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第二十二条（节选）　食品生产经营者委托生产食品的，应当委托具有相应生产许可资质的企业生产，并对委托生产的食品承担安全责任。
条件下的两项义务
-/
def check_17b6ffb4d880_22 : Branch := ⟨.dd, "食品生产经营者委托生产食品的", "", "委托具有相应生产许可资质的企业生产", "对委托生产的食品承担安全责任"⟩
theorem rule_17b6ffb4d880_22 (e) :
    evaluate check_17b6ffb4d880_22 e = .opposed ↔ Violated check_17b6ffb4d880_22 e :=
  conflict_iff _ _
example : tests check_17b6ffb4d880_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第三十四条（节选）　从其他供货者采购的，应当查验其食品经营许可证、海关出具的合格证明文件，并留存复印件。
条件下的两项义务
-/
def check_17b6ffb4d880_34 : Branch := ⟨.dd, "从其他供货者采购的", "", "查验其食品经营许可证、海关出具的合格证明文件", "留存复印件"⟩
theorem rule_17b6ffb4d880_34 (e) :
    evaluate check_17b6ffb4d880_34 e = .opposed ↔ Violated check_17b6ffb4d880_34 e :=
  conflict_iff _ _
example : tests check_17b6ffb4d880_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第十八条（节选）　设区的市、县级人民政府提出饮用水水源保护区划定方案时，应当进行论证，并公开征求所在地相关单位和村民、居民的意见。
条件下的两项义务
-/
def check_7196138b4e4e_18 : Branch := ⟨.dd, "设区的市、县级人民政府提出饮用水水源保护区划定方案时", "", "进行论证", "公开征求所在地相关单位和村民、居民的意见"⟩
theorem rule_7196138b4e4e_18 (e) :
    evaluate check_7196138b4e4e_18 e = .opposed ↔ Violated check_7196138b4e4e_18 e :=
  conflict_iff _ _
example : tests check_7196138b4e4e_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第四十四条（节选）　跨界饮用水水源断面水质未达到规定水质标准的，下游人民政府应当向上游同级人民政府通报，并向共同的上级人民政府报告。
条件下的两项义务
-/
def check_7196138b4e4e_44 : Branch := ⟨.dd, "跨界饮用水水源断面水质未达到规定水质标准的", "下游人民政府", "向上游同级人民政府通报", "向共同的上级人民政府报告"⟩
theorem rule_7196138b4e4e_44 (e) :
    evaluate check_7196138b4e4e_44 e = .opposed ↔ Violated check_7196138b4e4e_44 e :=
  conflict_iff _ _
example : tests check_7196138b4e4e_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第四十七条（节选）　被检查的单位和个人应当如实反映情况、提供资料，不得以任何借口拒绝或者妨碍检查人员依法执行公务。
义务与禁止
-/
def check_7196138b4e4e_47 : Branch := ⟨.db, "", "被检查的单位和个人", "如实反映情况、提供资料", "以任何借口拒绝或者妨碍检查人员依法执行公务"⟩
theorem rule_7196138b4e4e_47 (e) :
    evaluate check_7196138b4e4e_47 e = .opposed ↔ Violated check_7196138b4e4e_47 e :=
  conflict_iff _ _
example : tests check_7196138b4e4e_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
