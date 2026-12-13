import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第十一条（节选）　各级人民政府实施种业提升工程，围绕高原特色种质资源，坚持保护利用高原特色品种和探索引进优质品种并重，加强高原特色种质资源收集保护与利用，完善良种繁育推广体系，提高种业监管治理能力。
明示公共机构与工作事项核对
-/
def check_6de1e1ec983d_11 : Rule :=
  ⟨"各级人民政府", "实施种业提升工程，围绕高原特色种质资源，坚持保护利用高原特色品种和探索引进优质品种并重，加强高原特色种质资源收集保护与利用，完善良种繁育推广体系，提高种业监管治理能力", .responsible⟩
theorem rule_6de1e1ec983d_11 (e : Evidence) :
    review check_6de1e1ec983d_11 e = finding check_6de1e1ec983d_11.role true ↔ e.sameCase = true ∧
    e.identity check_6de1e1ec983d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6de1e1ec983d_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6de1e1ec983d_11.office check_6de1e1ec983d_11.remit = .yes :=
  seen_iff check_6de1e1ec983d_11 e
example : tests check_6de1e1ec983d_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第十二条（节选）　县级以上人民政府根据经济社会发展趋势，建立重点产业、重点行业、重要领域人才需求分析预测和目录定期发布制度，畅通高层次人才引进通道，吸引集聚高层次、高技能和急需紧缺人才，为经济社会高质量发展提供有力人才支撑。
明示公共机构与工作事项核对
-/
def check_be873c80843f_12 : Rule :=
  ⟨"县级以上人民政府", "根据经济社会发展趋势，建立重点产业、重点行业、重要领域人才需求分析预测和目录定期发布制度，畅通高层次人才引进通道，吸引集聚高层次、高技能和急需紧缺人才，为经济社会高质量发展提供有力人才支撑", .responsible⟩
theorem rule_be873c80843f_12 (e : Evidence) :
    review check_be873c80843f_12 e = finding check_be873c80843f_12.role true ↔ e.sameCase = true ∧
    e.identity check_be873c80843f_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be873c80843f_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be873c80843f_12.office check_be873c80843f_12.remit = .yes :=
  seen_iff check_be873c80843f_12 e
example : tests check_be873c80843f_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第四十一条（节选）　县级以上人民政府对因自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件造成普遍性生产经营困难的市场主体，依法采取救助、补偿、减免等纾困帮扶政策措施。
明示公共机构与工作事项核对
-/
def check_dcc6233eef38_41 : Rule :=
  ⟨"县级以上人民政府", "对因自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件造成普遍性生产经营困难的市场主体，依法采取救助、补偿、减免等纾困帮扶政策措施", .responsible⟩
theorem rule_dcc6233eef38_41 (e : Evidence) :
    review check_dcc6233eef38_41 e = finding check_dcc6233eef38_41.role true ↔ e.sameCase = true ∧
    e.identity check_dcc6233eef38_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dcc6233eef38_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dcc6233eef38_41.office check_dcc6233eef38_41.remit = .yes :=
  seen_iff check_dcc6233eef38_41 e
example : tests check_dcc6233eef38_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第六条（节选）　公安机关对辅警实行分类分级管理，遵循谁使用、谁管理、谁负责的原则，加强辅警科学配置，健全管理体制。
明示公共机构与工作事项核对
-/
def check_07d966e92372_6 : Rule :=
  ⟨"公安机关", "对辅警实行分类分级管理，遵循谁使用、谁管理、谁负责的原则，加强辅警科学配置，健全管理体制", .responsible⟩
theorem rule_07d966e92372_6 (e : Evidence) :
    review check_07d966e92372_6 e = finding check_07d966e92372_6.role true ↔ e.sameCase = true ∧
    e.identity check_07d966e92372_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07d966e92372_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07d966e92372_6.office check_07d966e92372_6.remit = .yes :=
  seen_iff check_07d966e92372_6 e
example : tests check_07d966e92372_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第十四条（节选）　冰川所在地县级以上人民政府自然资源主管部门会同生态环境、水行政、林业草原等部门，按照分级和属地相结合的方式，根据权限对冰川和永久性积雪所组成的自然生态空间统一进行确权登记。
明示公共机构与工作事项核对
-/
def check_3f3efb4dc3c9_14 : Rule :=
  ⟨"冰川所在地县级以上人民政府自然资源主管部门", "会同生态环境、水行政、林业草原等部门，按照分级和属地相结合的方式，根据权限对冰川和永久性积雪所组成的自然生态空间统一进行确权登记", .responsible⟩
theorem rule_3f3efb4dc3c9_14 (e : Evidence) :
    review check_3f3efb4dc3c9_14 e = finding check_3f3efb4dc3c9_14.role true ↔ e.sameCase = true ∧
    e.identity check_3f3efb4dc3c9_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f3efb4dc3c9_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f3efb4dc3c9_14.office check_3f3efb4dc3c9_14.remit = .yes :=
  seen_iff check_3f3efb4dc3c9_14 e
example : tests check_3f3efb4dc3c9_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第五十三条（节选）　县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_758e72528b0c_53 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_758e72528b0c_53 (e : Evidence) :
    review check_758e72528b0c_53 e = finding check_758e72528b0c_53.role true ↔ e.sameCase = true ∧
    e.identity check_758e72528b0c_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_758e72528b0c_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_758e72528b0c_53.office check_758e72528b0c_53.remit = .yes :=
  seen_iff check_758e72528b0c_53 e
example : tests check_758e72528b0c_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第二十七条（节选）　县级以上人民政府对吸纳高校毕业生就业，与其签定一定期限劳动合同并符合相关条件的用人单位，给予一定数额的奖励资金和社会保险补贴。
明示公共机构与工作事项核对
-/
def check_c2c340bb3ca0_27 : Rule :=
  ⟨"县级以上人民政府", "对吸纳高校毕业生就业，与其签定一定期限劳动合同并符合相关条件的用人单位，给予一定数额的奖励资金和社会保险补贴", .responsible⟩
theorem rule_c2c340bb3ca0_27 (e : Evidence) :
    review check_c2c340bb3ca0_27 e = finding check_c2c340bb3ca0_27.role true ↔ e.sameCase = true ∧
    e.identity check_c2c340bb3ca0_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c2c340bb3ca0_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c2c340bb3ca0_27.office check_c2c340bb3ca0_27.remit = .yes :=
  seen_iff check_c2c340bb3ca0_27 e
example : tests check_c2c340bb3ca0_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第二十三条（节选）　县级以上人民政府对有突出贡献的优秀教师进行表彰奖励。
明示公共机构与工作事项核对
-/
def check_6ebbc5830e5a_23 : Rule :=
  ⟨"县级以上人民政府", "对有突出贡献的优秀教师进行表彰奖励", .responsible⟩
theorem rule_6ebbc5830e5a_23 (e : Evidence) :
    review check_6ebbc5830e5a_23 e = finding check_6ebbc5830e5a_23.role true ↔ e.sameCase = true ∧
    e.identity check_6ebbc5830e5a_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ebbc5830e5a_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ebbc5830e5a_23.office check_6ebbc5830e5a_23.remit = .yes :=
  seen_iff check_6ebbc5830e5a_23 e
example : tests check_6ebbc5830e5a_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第二十九条（节选）　各级人民政府鼓励单位和个人按照水土保持规划参与水土流失治理，并在土地流转、资金、技术等方面予以支持，享受国家和自治区的相关税费优惠政策。
明示公共机构与工作事项核对
-/
def check_e236ca883642_29 : Rule :=
  ⟨"各级人民政府", "鼓励单位和个人按照水土保持规划参与水土流失治理，并在土地流转、资金、技术等方面予以支持，享受国家和自治区的相关税费优惠政策", .responsible⟩
theorem rule_e236ca883642_29 (e : Evidence) :
    review check_e236ca883642_29 e = finding check_e236ca883642_29.role true ↔ e.sameCase = true ∧
    e.identity check_e236ca883642_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e236ca883642_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e236ca883642_29.office check_e236ca883642_29.remit = .yes :=
  seen_iff check_e236ca883642_29 e
example : tests check_e236ca883642_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第三条（节选）　无偿献血事业坚持政府主导、部门协调、社会参与的原则。
明示公共机构与工作事项核对
-/
def check_942944ab0fa6_3 : Rule :=
  ⟨"无偿献血事业坚持政府主导、部门", "协调、社会参与的原则", .responsible⟩
theorem rule_942944ab0fa6_3 (e : Evidence) :
    review check_942944ab0fa6_3 e = finding check_942944ab0fa6_3.role true ↔ e.sameCase = true ∧
    e.identity check_942944ab0fa6_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_942944ab0fa6_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_942944ab0fa6_3.office check_942944ab0fa6_3.remit = .yes :=
  seen_iff check_942944ab0fa6_3 e
example : tests check_942944ab0fa6_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第三十六条（节选）　县级以上人民政府及其监察机关对下级人民政府、本级人民政府统计机构和有关部门执行统计法律、法规和本办法的情况实施监督。
明示公共机构与工作事项核对
-/
def check_e43192586c54_36 : Rule :=
  ⟨"县级以上人民政府及其监察机关", "对下级人民政府、本级人民政府统计机构和有关部门执行统计法律、法规和本办法的情况实施监督", .responsible⟩
theorem rule_e43192586c54_36 (e : Evidence) :
    review check_e43192586c54_36 e = finding check_e43192586c54_36.role true ↔ e.sameCase = true ∧
    e.identity check_e43192586c54_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e43192586c54_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e43192586c54_36.office check_e43192586c54_36.remit = .yes :=
  seen_iff check_e43192586c54_36 e
example : tests check_e43192586c54_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第六条（节选）　县级以上人民政府安全生产监督管理部门依法对建设工程安全生产实施综合指导、协调和监督检查。
明示公共机构与工作事项核对
-/
def check_0fc350cb0dbe_6 : Rule :=
  ⟨"县级以上人民政府安全生产监督管理部门", "依法对建设工程安全生产实施综合指导、协调和监督检查", .responsible⟩
theorem rule_0fc350cb0dbe_6 (e : Evidence) :
    review check_0fc350cb0dbe_6 e = finding check_0fc350cb0dbe_6.role true ↔ e.sameCase = true ∧
    e.identity check_0fc350cb0dbe_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0fc350cb0dbe_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0fc350cb0dbe_6.office check_0fc350cb0dbe_6.remit = .yes :=
  seen_iff check_0fc350cb0dbe_6 e
example : tests check_0fc350cb0dbe_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第十五条（节选）　民航管理机构依法履行民用机场保护的监督管理职责。
明示公共机构与工作事项核对
-/
def check_655d09f74285_15 : Rule :=
  ⟨"民航管理机构", "依法履行民用机场保护的监督管理职责", .responsible⟩
theorem rule_655d09f74285_15 (e : Evidence) :
    review check_655d09f74285_15 e = finding check_655d09f74285_15.role true ↔ e.sameCase = true ∧
    e.identity check_655d09f74285_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_655d09f74285_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_655d09f74285_15.office check_655d09f74285_15.remit = .yes :=
  seen_iff check_655d09f74285_15 e
example : tests check_655d09f74285_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第四十条（节选）　司法行政部门会同有关部门，通过委托评估、舆论调查、社会监督和群众评议等方式，对本行政区域法治宣传教育规划执行、工作质量和效果等进行评估，评估结果作为改进法治宣传教育工作和进行考核的重要参考。
明示公共机构与工作事项核对
-/
def check_ea614c42eb4b_40 : Rule :=
  ⟨"司法行政部门", "会同有关部门，通过委托评估、舆论调查、社会监督和群众评议等方式，对本行政区域法治宣传教育规划执行、工作质量和效果等进行评估，评估结果作为改进法治宣传教育工作和进行考核的重要参考", .responsible⟩
theorem rule_ea614c42eb4b_40 (e : Evidence) :
    review check_ea614c42eb4b_40 e = finding check_ea614c42eb4b_40.role true ↔ e.sameCase = true ∧
    e.identity check_ea614c42eb4b_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ea614c42eb4b_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ea614c42eb4b_40.office check_ea614c42eb4b_40.remit = .yes :=
  seen_iff check_ea614c42eb4b_40 e
example : tests check_ea614c42eb4b_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第五条（节选）　县级以上人民代表大会财政经济委员会对本级预算草案初步方案及上一年度预算执行情况、本级预算调整初步方案和本级决算草案进行初步审查，提出初步审查意见。
明示公共机构与工作事项核对
-/
def check_fff913ea8e78_5 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会", "对本级预算草案初步方案及上一年度预算执行情况、本级预算调整初步方案和本级决算草案进行初步审查，提出初步审查意见", .responsible⟩
theorem rule_fff913ea8e78_5 (e : Evidence) :
    review check_fff913ea8e78_5 e = finding check_fff913ea8e78_5.role true ↔ e.sameCase = true ∧
    e.identity check_fff913ea8e78_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fff913ea8e78_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fff913ea8e78_5.office check_fff913ea8e78_5.remit = .yes :=
  seen_iff check_fff913ea8e78_5 e
example : tests check_fff913ea8e78_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
