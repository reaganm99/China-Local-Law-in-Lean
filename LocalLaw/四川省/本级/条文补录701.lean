import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第六条（节选）　县级以上地方各级人民政府应当支持中小企业融入、服务国家战略，引导中小企业创新、协调、绿色、开放、共享发展，聚焦主业加快转型升级，推动中小企业做优做强。
县级以上职责
-/
def check_34ba5e16deec_6 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "支持中小企业融入、服务国家战略，引导中小企业创新、协调、绿色、开放、共享发展，聚焦主业加快转型升级，推动中小企业做优做强", false⟩
theorem rule_34ba5e16deec_6 (xs : List Entry) :
    review check_34ba5e16deec_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_6 x :=
  witness _ _
example : tests check_34ba5e16deec_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第十八条（节选）　县级以上地方各级人民政府应当支持普惠金融体系建设，引导银行业金融机构向县域和乡镇等小型微型企业金融服务薄弱地区延伸网点和业务。
县级以上职责
-/
def check_34ba5e16deec_18 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "支持普惠金融体系建设，引导银行业金融机构向县域和乡镇等小型微型企业金融服务薄弱地区延伸网点和业务", false⟩
theorem rule_34ba5e16deec_18 (xs : List Entry) :
    review check_34ba5e16deec_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_18 x :=
  witness _ _
example : tests check_34ba5e16deec_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第二十三条（节选）　县级以上地方各级人民政府及其有关部门应当对涉及中小企业融资的担保、保险、评估、公证、登记等事项进行规范，减少融资过程中的附加费用，降低融资成本。
县级以上职责
-/
def check_34ba5e16deec_23 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "对涉及中小企业融资的担保、保险、评估、公证、登记等事项进行规范，减少融资过程中的附加费用，降低融资成本", false⟩
theorem rule_34ba5e16deec_23 (xs : List Entry) :
    review check_34ba5e16deec_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_23 x :=
  witness _ _
example : tests check_34ba5e16deec_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第二十九条（节选）　县级以上地方各级人民政府市场监管部门应当推进企业商事登记的便利化，依法优化简易注销登记程序，为中小企业提供规范、高效、便利的服务，降低市场进入、退出成本。
县级以上职责
-/
def check_34ba5e16deec_29 : Rule := ⟨.countyUp, "县级以上地方各级人民政府市场监管部门", "推进企业商事登记的便利化，依法优化简易注销登记程序，为中小企业提供规范、高效、便利的服务，降低市场进入、退出成本", false⟩
theorem rule_34ba5e16deec_29 (xs : List Entry) :
    review check_34ba5e16deec_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_29 x :=
  witness _ _
example : tests check_34ba5e16deec_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第三十条（节选）　县级以上地方各级人民政府发展改革、经济和信息化、科技、农业农村等部门应当引导中小企业围绕市场需求，开展技术、产品、管理模式、商业模式创新，支持中小企业建立研发机构、健全研发管理体系、研发产业关键共性技术或者重大创新产品，提升中小企业科技创新能力。
县级以上职责
-/
def check_34ba5e16deec_30 : Rule := ⟨.countyUp, "县级以上地方各级人民政府发展改革、经济和信息化、科技、农业农村等部门", "引导中小企业围绕市场需求，开展技术、产品、管理模式、商业模式创新，支持中小企业建立研发机构、健全研发管理体系、研发产业关键共性技术或者重大创新产品，提升中小企业科技创新能力", false⟩
theorem rule_34ba5e16deec_30 (xs : List Entry) :
    review check_34ba5e16deec_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_30 x :=
  witness _ _
example : tests check_34ba5e16deec_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第三十一条（节选）　县级以上地方各级人民政府科技部门应当鼓励、支持中小企业承担或者参与各级科技计划项目、关键核心技术攻关等创新活动。
县级以上职责
-/
def check_34ba5e16deec_31 : Rule := ⟨.countyUp, "县级以上地方各级人民政府科技部门", "鼓励、支持中小企业承担或者参与各级科技计划项目、关键核心技术攻关等创新活动", false⟩
theorem rule_34ba5e16deec_31 (xs : List Entry) :
    review check_34ba5e16deec_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_31 x :=
  witness _ _
example : tests check_34ba5e16deec_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第三十二条（节选）　县级以上地方各级人民政府发展改革、科技、教育部门应当支持中小企业参与共建重大科研基础设施。
县级以上职责
-/
def check_34ba5e16deec_32 : Rule := ⟨.countyUp, "县级以上地方各级人民政府发展改革、科技、教育部门", "支持中小企业参与共建重大科研基础设施", false⟩
theorem rule_34ba5e16deec_32 (xs : List Entry) :
    review check_34ba5e16deec_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_32 x :=
  witness _ _
example : tests check_34ba5e16deec_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第三十三条（节选）　县级以上地方各级人民政府应当健全支持中小企业专精特新发展的梯度培育机制，支持开展技术、产品、质量、管理模式、商业模式创新，培育专注于细分市场、掌握专有核心技术、质量效益突出的中小企业。
县级以上职责
-/
def check_34ba5e16deec_33 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "健全支持中小企业专精特新发展的梯度培育机制，支持开展技术、产品、质量、管理模式、商业模式创新，培育专注于细分市场、掌握专有核心技术、质量效益突出的中小企业", false⟩
theorem rule_34ba5e16deec_33 (xs : List Entry) :
    review check_34ba5e16deec_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_33 x :=
  witness _ _
example : tests check_34ba5e16deec_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第三十六条（节选）　县级以上地方各级人民政府及其有关部门应当推广先进的质量管理方法，支持中小企业优化质量管理。
县级以上职责
-/
def check_34ba5e16deec_36 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "推广先进的质量管理方法，支持中小企业优化质量管理", false⟩
theorem rule_34ba5e16deec_36 (xs : List Entry) :
    review check_34ba5e16deec_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_36 x :=
  witness _ _
example : tests check_34ba5e16deec_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第三十九条（节选）　县级以上地方各级人民政府有关部门应当严格执行全国统一的市场准入负面清单制度，实行统一的市场准入、市场监管和公平竞争审查制度，保护中小企业依法平等参与市场竞争。
县级以上职责
-/
def check_34ba5e16deec_39 : Rule := ⟨.countyUp, "县级以上地方各级人民政府有关部门", "严格执行全国统一的市场准入负面清单制度，实行统一的市场准入、市场监管和公平竞争审查制度，保护中小企业依法平等参与市场竞争", false⟩
theorem rule_34ba5e16deec_39 (xs : List Entry) :
    review check_34ba5e16deec_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_39 x :=
  witness _ _
example : tests check_34ba5e16deec_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第四十一条（节选）　县级以上地方各级人民政府及其有关部门应当在涉外法律咨询、技术性贸易措施、风险防控等方面，为中小企业境外投资和开拓国际市场提供指导和帮助，并支持中小企业参加各类国内、国际性展会。
县级以上职责
-/
def check_34ba5e16deec_41 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "在涉外法律咨询、技术性贸易措施、风险防控等方面，为中小企业境外投资和开拓国际市场提供指导和帮助，并支持中小企业参加各类国内、国际性展会", false⟩
theorem rule_34ba5e16deec_41 (xs : List Entry) :
    review check_34ba5e16deec_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_41 x :=
  witness _ _
example : tests check_34ba5e16deec_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第四十六条（节选）　县级以上地方各级人民政府应当完善人才待遇政策保障和分类评价制度，将中小企业的人才纳入各类人才引进与培养项目的服务保障范围。
县级以上职责
-/
def check_34ba5e16deec_46 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "完善人才待遇政策保障和分类评价制度，将中小企业的人才纳入各类人才引进与培养项目的服务保障范围", false⟩
theorem rule_34ba5e16deec_46 (xs : List Entry) :
    review check_34ba5e16deec_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_46 x :=
  witness _ _
example : tests check_34ba5e16deec_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第五十条（节选）　县级以上地方各级人民政府有关部门应当整合法律服务资源，为中小企业维护合法权益提供公益性的法律服务。
县级以上职责
-/
def check_34ba5e16deec_50 : Rule := ⟨.countyUp, "县级以上地方各级人民政府有关部门", "整合法律服务资源，为中小企业维护合法权益提供公益性的法律服务", false⟩
theorem rule_34ba5e16deec_50 (xs : List Entry) :
    review check_34ba5e16deec_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_50 x :=
  witness _ _
example : tests check_34ba5e16deec_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第五十二条（节选）　县级以上地方各级人民政府应当建立健全中小企业帮扶纾困和风险应对机制。
县级以上职责
-/
def check_34ba5e16deec_52 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "建立健全中小企业帮扶纾困和风险应对机制", false⟩
theorem rule_34ba5e16deec_52 (xs : List Entry) :
    review check_34ba5e16deec_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_52 x :=
  witness _ _
example : tests check_34ba5e16deec_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第五十四条（节选）　县级以上地方各级人民政府应当定期向同级人民代表大会常务委员会报告中小企业促进工作情况。
县级以上职责
-/
def check_34ba5e16deec_54 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "定期向同级人民代表大会常务委员会报告中小企业促进工作情况", false⟩
theorem rule_34ba5e16deec_54 (xs : List Entry) :
    review check_34ba5e16deec_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_54 x :=
  witness _ _
example : tests check_34ba5e16deec_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第五十五条（节选）　县级以上地方各级人民政府应当定期组织对中小企业促进工作情况的监督检查，保障支持中小企业发展的政策措施落实。
县级以上职责
-/
def check_34ba5e16deec_55 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "定期组织对中小企业促进工作情况的监督检查，保障支持中小企业发展的政策措施落实", false⟩
theorem rule_34ba5e16deec_55 (xs : List Entry) :
    review check_34ba5e16deec_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34ba5e16deec_55 x :=
  witness _ _
example : tests check_34ba5e16deec_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第十五条（节选）　县级以上地方人民政府住房和城乡建设等有关部门应当加强对学校建筑工程的设计、监理、施工和工程质量的监督管理。
县级以上职责
-/
def check_605d6b3b40ef_15 : Rule := ⟨.countyUp, "县级以上地方人民政府住房和城乡建设等有关部门", "加强对学校建筑工程的设计、监理、施工和工程质量的监督管理", false⟩
theorem rule_605d6b3b40ef_15 (xs : List Entry) :
    review check_605d6b3b40ef_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_605d6b3b40ef_15 x :=
  witness _ _
example : tests check_605d6b3b40ef_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第二十一条（节选）　任何单位和个人不得侵占、破坏学校的校舍、场地和教育教学设施设备。
普遍禁止
-/
def check_605d6b3b40ef_21 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、破坏学校的校舍、场地和教育教学设施设备", true⟩
theorem rule_605d6b3b40ef_21 (xs : List Entry) :
    review check_605d6b3b40ef_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_605d6b3b40ef_21 x :=
  witness _ _
example : tests check_605d6b3b40ef_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第四十九条（节选）　任何组织和个人不得以任何形式强迫学校、教师购买教学辅导资料及报刊杂志。
普遍禁止
-/
def check_605d6b3b40ef_49 : Rule := ⟨.publicActors, "任何组织和个人", "以任何形式强迫学校、教师购买教学辅导资料及报刊杂志", true⟩
theorem rule_605d6b3b40ef_49 (xs : List Entry) :
    review check_605d6b3b40ef_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_605d6b3b40ef_49 x :=
  witness _ _
example : tests check_605d6b3b40ef_49 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第五十一条（节选）　县级以上地方人民政府应当补助家庭经济困难寄宿生生活费并逐步提高标准。
县级以上职责
-/
def check_605d6b3b40ef_51 : Rule := ⟨.countyUp, "县级以上地方人民政府", "补助家庭经济困难寄宿生生活费并逐步提高标准", false⟩
theorem rule_605d6b3b40ef_51 (xs : List Entry) :
    review check_605d6b3b40ef_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_605d6b3b40ef_51 x :=
  witness _ _
example : tests check_605d6b3b40ef_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第五十二条（节选）　县级以上地方人民政府应当设立专项资金,扶持农村地区、民族地区实施义务教育。
县级以上职责
-/
def check_605d6b3b40ef_52 : Rule := ⟨.countyUp, "县级以上地方人民政府", "设立专项资金,扶持农村地区、民族地区实施义务教育", false⟩
theorem rule_605d6b3b40ef_52 (xs : List Entry) :
    review check_605d6b3b40ef_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_605d6b3b40ef_52 x :=
  witness _ _
example : tests check_605d6b3b40ef_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第三十八条（节选）　任何组织或者个人都不得以任何方式干预选民或者代表自由行使选举权。
普遍禁止
-/
def check_9dd5f7b353fc_38 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民或者代表自由行使选举权", true⟩
theorem rule_9dd5f7b353fc_38 (xs : List Entry) :
    review check_9dd5f7b353fc_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9dd5f7b353fc_38 x :=
  witness _ _
example : tests check_9dd5f7b353fc_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第二十六条（节选）　县级以上地方人民政府及其交通行政主管部门、公路管理机构应当采取措施，保障公路的完好、安全和畅通。
县级以上职责
-/
def check_2767d51d3de0_26 : Rule := ⟨.countyUp, "县级以上地方人民政府及其交通行政主管部门、公路管理机构", "采取措施，保障公路的完好、安全和畅通", false⟩
theorem rule_2767d51d3de0_26 (xs : List Entry) :
    review check_2767d51d3de0_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2767d51d3de0_26 x :=
  witness _ _
example : tests check_2767d51d3de0_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第二十二条（节选）　县级以上地方人民政府教育、人力资源和社会保障、农业、林业、水利、科学技术等部门应当支持农业科研单位、有关学校开展有关农业技术推广的职业技术教育和技术培训，提高农业技术推广人员和农业劳动者的技术素质。
县级以上职责
-/
def check_ad07597c7608_22 : Rule := ⟨.countyUp, "县级以上地方人民政府教育、人力资源和社会保障、农业、林业、水利、科学技术等部门", "支持农业科研单位、有关学校开展有关农业技术推广的职业技术教育和技术培训，提高农业技术推广人员和农业劳动者的技术素质", false⟩
theorem rule_ad07597c7608_22 (xs : List Entry) :
    review check_ad07597c7608_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad07597c7608_22 x :=
  witness _ _
example : tests check_ad07597c7608_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第二十三条（节选）　任何组织和个人不得截留、拖欠、侵占。
普遍禁止
-/
def check_80fe59cdfa5f_23 : Rule := ⟨.publicActors, "任何组织和个人", "截留、拖欠、侵占", true⟩
theorem rule_80fe59cdfa5f_23 (xs : List Entry) :
    review check_80fe59cdfa5f_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80fe59cdfa5f_23 x :=
  witness _ _
example : tests check_80fe59cdfa5f_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第三十一条（节选）　任何组织和个人不得强迫或者阻碍承包方流转土地经营权。
普遍禁止
-/
def check_80fe59cdfa5f_31 : Rule := ⟨.publicActors, "任何组织和个人", "强迫或者阻碍承包方流转土地经营权", true⟩
theorem rule_80fe59cdfa5f_31 (xs : List Entry) :
    review check_80fe59cdfa5f_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80fe59cdfa5f_31 x :=
  witness _ _
example : tests check_80fe59cdfa5f_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第二十三条（节选）　县级以上地方人民政府科技、农业农村等主管部门应当将适合农民专业合作社实施的科研、开发、中试和推广项目纳入科技计划支持范围，优先支持农民专业合作社实施。
县级以上职责
-/
def check_9c84d3cee64d_23 : Rule := ⟨.countyUp, "县级以上地方人民政府科技、农业农村等主管部门", "将适合农民专业合作社实施的科研、开发、中试和推广项目纳入科技计划支持范围，优先支持农民专业合作社实施", false⟩
theorem rule_9c84d3cee64d_23 (xs : List Entry) :
    review check_9c84d3cee64d_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c84d3cee64d_23 x :=
  witness _ _
example : tests check_9c84d3cee64d_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第三十三条（节选）　县级以上地方人民政府应当按照有关规定给予补贴。
县级以上职责
-/
def check_9c84d3cee64d_33 : Rule := ⟨.countyUp, "县级以上地方人民政府", "按照有关规定给予补贴", false⟩
theorem rule_9c84d3cee64d_33 (xs : List Entry) :
    review check_9c84d3cee64d_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c84d3cee64d_33 x :=
  witness _ _
example : tests check_9c84d3cee64d_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第十六条（节选）　县级以上地方人民政府应当将病害动物及病害动物产品无害化集中处理纳入公共服务范围,统筹规划、合理布局,从资金、土地等方面支持病害动物及病害动物产品无害化处理公共设施建设和运行,鼓励推广使用环保、高效、低耗能的设备及新工艺。
县级以上职责
-/
def check_971ca9ff90e5_16 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将病害动物及病害动物产品无害化集中处理纳入公共服务范围,统筹规划、合理布局,从资金、土地等方面支持病害动物及病害动物产品无害化处理公共设施建设和运行,鼓励推广使用环保、高效、低耗能的设备及新工艺", false⟩
theorem rule_971ca9ff90e5_16 (xs : List Entry) :
    review check_971ca9ff90e5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_971ca9ff90e5_16 x :=
  witness _ _
example : tests check_971ca9ff90e5_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第四条（节选）　地方各级人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
各级职责
-/
def check_c8f68368cb0a_4 : Rule := ⟨.localLevels, "地方各级人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督", false⟩
theorem rule_c8f68368cb0a_4 (xs : List Entry) :
    review check_c8f68368cb0a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8f68368cb0a_4 x :=
  witness _ _
example : tests check_c8f68368cb0a_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第六条（节选）　县级以上地方各级人民政府自然资源主管部门应当建立健全土地调查、动态监测、分析评价和等级评定等制度机制，会同有关部门按照国家规定开展调查监测评价工作。
县级以上职责
-/
def check_151546df6503_6 : Rule := ⟨.countyUp, "县级以上地方各级人民政府自然资源主管部门", "建立健全土地调查、动态监测、分析评价和等级评定等制度机制，会同有关部门按照国家规定开展调查监测评价工作", false⟩
theorem rule_151546df6503_6 (xs : List Entry) :
    review check_151546df6503_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_6 x :=
  witness _ _
example : tests check_151546df6503_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第七条（节选）　县级以上地方各级人民政府自然资源主管部门应当加强信息化建设，建立统一的国土空间基础信息平台，整合自然资源、生态环境、经济社会发展等相关空间数据，实现土地管理全流程信息化。
县级以上职责
-/
def check_151546df6503_7 : Rule := ⟨.countyUp, "县级以上地方各级人民政府自然资源主管部门", "加强信息化建设，建立统一的国土空间基础信息平台，整合自然资源、生态环境、经济社会发展等相关空间数据，实现土地管理全流程信息化", false⟩
theorem rule_151546df6503_7 (xs : List Entry) :
    review check_151546df6503_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_7 x :=
  witness _ _
example : tests check_151546df6503_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第八条（节选）　县级以上地方各级人民政府及其有关部门应当通过广播、电视、报刊、互联网等多种方式，加强对土地管理法律、法规的宣传，提升全社会珍惜土地、节约用地、保护耕地的意识。
县级以上职责
-/
def check_151546df6503_8 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "通过广播、电视、报刊、互联网等多种方式，加强对土地管理法律、法规的宣传，提升全社会珍惜土地、节约用地、保护耕地的意识", false⟩
theorem rule_151546df6503_8 (xs : List Entry) :
    review check_151546df6503_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_8 x :=
  witness _ _
example : tests check_151546df6503_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第十六条（节选）　县级以上地方各级人民政府应当根据国家和省的有关规定，确定土地利用年度用地计划，加强计划管理，实行建设用地总量控制，统筹安排建设项目用地。
县级以上职责
-/
def check_151546df6503_16 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "根据国家和省的有关规定，确定土地利用年度用地计划，加强计划管理，实行建设用地总量控制，统筹安排建设项目用地", false⟩
theorem rule_151546df6503_16 (xs : List Entry) :
    review check_151546df6503_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_16 x :=
  witness _ _
example : tests check_151546df6503_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第二十三条（节选）　县级以上地方各级人民政府应当按照国土空间规划和国家有关规定，统筹开展农用地整理、建设用地整理、未利用地开发等土地综合整治工作。
县级以上职责
-/
def check_151546df6503_23 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "按照国土空间规划和国家有关规定，统筹开展农用地整理、建设用地整理、未利用地开发等土地综合整治工作", false⟩
theorem rule_151546df6503_23 (xs : List Entry) :
    review check_151546df6503_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_23 x :=
  witness _ _
example : tests check_151546df6503_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第二十八条（节选）　县级以上地方各级人民政府应当组织农业农村、自然资源等部门开展耕地质量调查评价和耕地质量等别（级）评定，建立监测机制，完善耕地质量监测网络，定期发布耕地质量信息。
县级以上职责
-/
def check_151546df6503_28 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "组织农业农村、自然资源等部门开展耕地质量调查评价和耕地质量等别（级）评定，建立监测机制，完善耕地质量监测网络，定期发布耕地质量信息", false⟩
theorem rule_151546df6503_28 (xs : List Entry) :
    review check_151546df6503_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_28 x :=
  witness _ _
example : tests check_151546df6503_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第二十九条（节选）　县级以上地方各级人民政府应当加强国土空间生态保护和修复，建立健全生态保护补偿制度，推进山水林田湖草沙冰系统修复和综合治理。
县级以上职责
-/
def check_151546df6503_29 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "加强国土空间生态保护和修复，建立健全生态保护补偿制度，推进山水林田湖草沙冰系统修复和综合治理", false⟩
theorem rule_151546df6503_29 (xs : List Entry) :
    review check_151546df6503_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_29 x :=
  witness _ _
example : tests check_151546df6503_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第四十九条（节选）　县级以上地方各级人民政府应当组织自然资源、发展改革、经济和信息化、税务等部门，开展本行政区域内的建设用地利用和投入产出、集约利用程度、潜力规模与空间分布等调查，并将相关结果作为土地管理和节约集约用地评价的基础。
县级以上职责
-/
def check_151546df6503_49 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "组织自然资源、发展改革、经济和信息化、税务等部门，开展本行政区域内的建设用地利用和投入产出、集约利用程度、潜力规模与空间分布等调查，并将相关结果作为土地管理和节约集约用地评价的基础", false⟩
theorem rule_151546df6503_49 (xs : List Entry) :
    review check_151546df6503_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_49 x :=
  witness _ _
example : tests check_151546df6503_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第五十一条（节选）　县级以上地方各级人民政府应当根据国土空间规划以及国民经济和社会发展需要，合理确定未来一定时间内的土地储备规模。
县级以上职责
-/
def check_151546df6503_51 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "根据国土空间规划以及国民经济和社会发展需要，合理确定未来一定时间内的土地储备规模", false⟩
theorem rule_151546df6503_51 (xs : List Entry) :
    review check_151546df6503_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_51 x :=
  witness _ _
example : tests check_151546df6503_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第五十三条（节选）　县级以上地方各级人民政府应当按照国家和省规定安排建设用地指标，保障本行政区域内农村村民建设住宅的合理用地需求。
县级以上职责
-/
def check_151546df6503_53 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "按照国家和省规定安排建设用地指标，保障本行政区域内农村村民建设住宅的合理用地需求", false⟩
theorem rule_151546df6503_53 (xs : List Entry) :
    review check_151546df6503_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_53 x :=
  witness _ _
example : tests check_151546df6503_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第六十一条（节选）　县级以上地方各级人民政府应当统筹新增和存量建设用地使用，优先支持通过工业用地整治改造、城乡低效用地再开发等方式建设中小企业园区，促进中小企业集聚发展和转型升级。
县级以上职责
-/
def check_151546df6503_61 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "统筹新增和存量建设用地使用，优先支持通过工业用地整治改造、城乡低效用地再开发等方式建设中小企业园区，促进中小企业集聚发展和转型升级", false⟩
theorem rule_151546df6503_61 (xs : List Entry) :
    review check_151546df6503_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_61 x :=
  witness _ _
example : tests check_151546df6503_61 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第七十二条（节选）　县级以上地方各级人民政府自然资源主管部门应当会同发展改革、住房城乡建设等部门建立建设用地动态巡查机制，通过预警提醒、现场核查、跟踪管理、竣工验收、闲置土地处置等手段，加强建设用地供应交易和供后开发利用监管。
县级以上职责
-/
def check_151546df6503_72 : Rule := ⟨.countyUp, "县级以上地方各级人民政府自然资源主管部门", "会同发展改革、住房城乡建设等部门建立建设用地动态巡查机制，通过预警提醒、现场核查、跟踪管理、竣工验收、闲置土地处置等手段，加强建设用地供应交易和供后开发利用监管", false⟩
theorem rule_151546df6503_72 (xs : List Entry) :
    review check_151546df6503_72 xs = .conflict ↔ ∃ x ∈ xs, contrary check_151546df6503_72 x :=
  witness _ _
example : tests check_151546df6503_72 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第三条（节选）　县级以上地方各级人民政府应当根据《中国妇女发展纲要》和《四川省妇女发展纲要》，制定本行政区域的妇女发展规划并将其纳入国民经济和社会发展计划。
县级以上职责
-/
def check_b7a8eaecd83d_3 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "根据《中国妇女发展纲要》和《四川省妇女发展纲要》，制定本行政区域的妇女发展规划并将其纳入国民经济和社会发展计划", false⟩
theorem rule_b7a8eaecd83d_3 (xs : List Entry) :
    review check_b7a8eaecd83d_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7a8eaecd83d_3 x :=
  witness _ _
example : tests check_b7a8eaecd83d_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第二条（节选）　任何组织和个人不得以任何理由和手段，阻挠和限制职工参加和组织工会。
普遍禁止
-/
def check_77dc3832dd4d_2 : Rule := ⟨.publicActors, "任何组织和个人", "以任何理由和手段，阻挠和限制职工参加和组织工会", true⟩
theorem rule_77dc3832dd4d_2 (xs : List Entry) :
    review check_77dc3832dd4d_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77dc3832dd4d_2 x :=
  witness _ _
example : tests check_77dc3832dd4d_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第十条（节选）　任何组织和个人不得随意撤销、合并工会组织。
普遍禁止
-/
def check_77dc3832dd4d_10 : Rule := ⟨.publicActors, "任何组织和个人", "随意撤销、合并工会组织", true⟩
theorem rule_77dc3832dd4d_10 (xs : List Entry) :
    review check_77dc3832dd4d_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77dc3832dd4d_10 x :=
  witness _ _
example : tests check_77dc3832dd4d_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第十七条（节选）　县级以上地方人民政府人力资源社会保障部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题。
县级以上职责
-/
def check_77dc3832dd4d_17 : Rule := ⟨.countyUp, "县级以上地方人民政府人力资源社会保障部门", "会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题", false⟩
theorem rule_77dc3832dd4d_17 (xs : List Entry) :
    review check_77dc3832dd4d_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77dc3832dd4d_17 x :=
  witness _ _
example : tests check_77dc3832dd4d_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第三条（节选）　各级人民政府及其有关部门应当密切配合，依照各自职能，依法保障归侨、侨眷合法权益。
各级职责
-/
def check_140b3322df49_3 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "密切配合，依照各自职能，依法保障归侨、侨眷合法权益", false⟩
theorem rule_140b3322df49_3 (xs : List Entry) :
    review check_140b3322df49_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_140b3322df49_3 x :=
  witness _ _
example : tests check_140b3322df49_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第四条（节选）　各级人民政府应当采取措施，加强教师的思想政治教育和业务培训，改善教师的工作条件和生活条件，保障教师的合法权益，提高教师的社会地位。
各级职责
-/
def check_76e25cb8a3bc_4 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，加强教师的思想政治教育和业务培训，改善教师的工作条件和生活条件，保障教师的合法权益，提高教师的社会地位", false⟩
theorem rule_76e25cb8a3bc_4 (xs : List Entry) :
    review check_76e25cb8a3bc_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76e25cb8a3bc_4 x :=
  witness _ _
example : tests check_76e25cb8a3bc_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第十五条（节选）　县级以上地方各级人民政府应当划拨专项经费，办好教师进修院校和培训基地，保障教师进修、培训和接受继续教育。
县级以上职责
-/
def check_76e25cb8a3bc_15 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "划拨专项经费，办好教师进修院校和培训基地，保障教师进修、培训和接受继续教育", false⟩
theorem rule_76e25cb8a3bc_15 (xs : List Entry) :
    review check_76e25cb8a3bc_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76e25cb8a3bc_15 x :=
  witness _ _
example : tests check_76e25cb8a3bc_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第十五条（节选）　任何单位和个人不得擅自移动、损毁标识。
普遍禁止
-/
def check_3c5f79f45f1b_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁标识", true⟩
theorem rule_3c5f79f45f1b_15 (xs : List Entry) :
    review check_3c5f79f45f1b_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3c5f79f45f1b_15 x :=
  witness _ _
example : tests check_3c5f79f45f1b_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第十九条（节选）　县级以上地方人民政府教育行政主管部门、人力资源和社会保障部门应当建立健全特殊教育教师资格认定、职称评定、培训考核和持证上岗制度。
县级以上职责
-/
def check_37f5db8a9828_19 : Rule := ⟨.countyUp, "县级以上地方人民政府教育行政主管部门、人力资源和社会保障部门", "建立健全特殊教育教师资格认定、职称评定、培训考核和持证上岗制度", false⟩
theorem rule_37f5db8a9828_19 (xs : List Entry) :
    review check_37f5db8a9828_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37f5db8a9828_19 x :=
  witness _ _
example : tests check_37f5db8a9828_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第二十一条（节选）　地方各级人民政府应当积极完善资金扶持、税费减免、贷款贴息、社会保险补贴、岗位补贴等残疾人就业创业扶持政策。
各级职责
-/
def check_37f5db8a9828_21 : Rule := ⟨.localLevels, "地方各级人民政府", "积极完善资金扶持、税费减免、贷款贴息、社会保险补贴、岗位补贴等残疾人就业创业扶持政策", false⟩
theorem rule_37f5db8a9828_21 (xs : List Entry) :
    review check_37f5db8a9828_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37f5db8a9828_21 x :=
  witness _ _
example : tests check_37f5db8a9828_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第三十五条（节选）　县级以上地方人民政府应当逐步建立困难残疾人生活补助制度。
县级以上职责
-/
def check_37f5db8a9828_35 : Rule := ⟨.countyUp, "县级以上地方人民政府", "逐步建立困难残疾人生活补助制度", false⟩
theorem rule_37f5db8a9828_35 (xs : List Entry) :
    review check_37f5db8a9828_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37f5db8a9828_35 x :=
  witness _ _
example : tests check_37f5db8a9828_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第三十六条（节选）　任何单位和个人不得拒载残疾人。
普遍禁止
-/
def check_37f5db8a9828_36 : Rule := ⟨.publicActors, "任何单位和个人", "拒载残疾人", true⟩
theorem rule_37f5db8a9828_36 (xs : List Entry) :
    review check_37f5db8a9828_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37f5db8a9828_36 x :=
  witness _ _
example : tests check_37f5db8a9828_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第三条（节选）　县级以上地方各级人民政府应当坚持积极鼓励、大力支持、正确引导、依法管理的方针，将民办教育事业纳入国民经济和社会发展统筹规划，分类指导，合理配置教育资源，促进民办教育持续健康发展。
县级以上职责
-/
def check_2d6dc5288e99_3 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "坚持积极鼓励、大力支持、正确引导、依法管理的方针，将民办教育事业纳入国民经济和社会发展统筹规划，分类指导，合理配置教育资源，促进民办教育持续健康发展", false⟩
theorem rule_2d6dc5288e99_3 (xs : List Entry) :
    review check_2d6dc5288e99_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d6dc5288e99_3 x :=
  witness _ _
example : tests check_2d6dc5288e99_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第二十五条（节选）　县级以上地方各级人民政府教育行政部门、人力资源社会保障行政部门应当对民办学校的招生、考试等工作予以支持。
县级以上职责
-/
def check_2d6dc5288e99_25 : Rule := ⟨.countyUp, "县级以上地方各级人民政府教育行政部门、人力资源社会保障行政部门", "对民办学校的招生、考试等工作予以支持", false⟩
theorem rule_2d6dc5288e99_25 (xs : List Entry) :
    review check_2d6dc5288e99_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d6dc5288e99_25 x :=
  witness _ _
example : tests check_2d6dc5288e99_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第四条（节选）　县级以上地方人民政府应当加强对地方气象工作的领导和协调，发展地方气象事业，健全地方气象服务体系，把地方气象事业纳人同级国民经济和社会发展计划，将所需基本建设投资、事业经费等纳入同级财政预算。
县级以上职责
-/
def check_d23a15aa40df_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对地方气象工作的领导和协调，发展地方气象事业，健全地方气象服务体系，把地方气象事业纳人同级国民经济和社会发展计划，将所需基本建设投资、事业经费等纳入同级财政预算", false⟩
theorem rule_d23a15aa40df_4 (xs : List Entry) :
    review check_d23a15aa40df_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d23a15aa40df_4 x :=
  witness _ _
example : tests check_d23a15aa40df_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第五条（节选）　地方各级人民政府应当加强对节约用水的管理，完善节水管理体制和技术开发推广体系，培育和发展节水产业，建立节水型社会。
各级职责
-/
def check_86573cdf3649_5 : Rule := ⟨.localLevels, "地方各级人民政府", "加强对节约用水的管理，完善节水管理体制和技术开发推广体系，培育和发展节水产业，建立节水型社会", false⟩
theorem rule_86573cdf3649_5 (xs : List Entry) :
    review check_86573cdf3649_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86573cdf3649_5 x :=
  witness _ _
example : tests check_86573cdf3649_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第六条（节选）　县级以上地方人民政府科技、教育、财政、统计、质监、工商、税务等部门应当按照各自职责做好相关节能监督管理工作。
县级以上职责
-/
def check_085d916a94dc_6 : Rule := ⟨.countyUp, "县级以上地方人民政府科技、教育、财政、统计、质监、工商、税务等部门", "按照各自职责做好相关节能监督管理工作", false⟩
theorem rule_085d916a94dc_6 (xs : List Entry) :
    review check_085d916a94dc_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_085d916a94dc_6 x :=
  witness _ _
example : tests check_085d916a94dc_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第十条（节选）　县级以上地方人民政府质量技术监督部门应当加强对节能产品认证、能源效率标识的监督管理。
县级以上职责
-/
def check_085d916a94dc_10 : Rule := ⟨.countyUp, "县级以上地方人民政府质量技术监督部门", "加强对节能产品认证、能源效率标识的监督管理", false⟩
theorem rule_085d916a94dc_10 (xs : List Entry) :
    review check_085d916a94dc_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_085d916a94dc_10 x :=
  witness _ _
example : tests check_085d916a94dc_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第二十四条（节选）　县级以上地方人民政府管理机关事务工作的机构应当加强本级公共机构能源消耗定额管理，组织实施能源消费统计、能源审计和节能目标考核，开展既有办公建筑节能改造等工作。
县级以上职责
-/
def check_085d916a94dc_24 : Rule := ⟨.countyUp, "县级以上地方人民政府管理机关事务工作的机构", "加强本级公共机构能源消耗定额管理，组织实施能源消费统计、能源审计和节能目标考核，开展既有办公建筑节能改造等工作", false⟩
theorem rule_085d916a94dc_24 (xs : List Entry) :
    review check_085d916a94dc_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_085d916a94dc_24 x :=
  witness _ _
example : tests check_085d916a94dc_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第七条（节选）　地方各级人民政府应当按照国务院制定的基本草原保护管理办法严格保护和管理基本草原。
各级职责
-/
def check_ab01a316147c_7 : Rule := ⟨.localLevels, "地方各级人民政府", "按照国务院制定的基本草原保护管理办法严格保护和管理基本草原", false⟩
theorem rule_ab01a316147c_7 (xs : List Entry) :
    review check_ab01a316147c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab01a316147c_7 x :=
  witness _ _
example : tests check_ab01a316147c_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第二十条（节选）　县级以上地方人民政府应当推动保险机构开展野生动物致害赔偿保险业务，将野生动物致害纳入农业、林业、渔业政策性综合保险。
县级以上职责
-/
def check_03e2e02345c9_20 : Rule := ⟨.countyUp, "县级以上地方人民政府", "推动保险机构开展野生动物致害赔偿保险业务，将野生动物致害纳入农业、林业、渔业政策性综合保险", false⟩
theorem rule_03e2e02345c9_20 (xs : List Entry) :
    review check_03e2e02345c9_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_03e2e02345c9_20 x :=
  witness _ _
example : tests check_03e2e02345c9_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第三十五条（节选）　县级以上地方人民政府应当建立由野生动物保护主管部门和公安、交通运输、生态环境、市场监督管理、网信等部门组成的野生动物联合执法工作协调机制，定期研究野生动物保护重大事项，加强信息共享和执法协同，加大对违法猎捕、交易、利用、运输、携带、寄递、食用野生动物及其制品，以及破坏野生动物栖息地等行为的查处力度。
县级以上职责
-/
def check_03e2e02345c9_35 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立由野生动物保护主管部门和公安、交通运输、生态环境、市场监督管理、网信等部门组成的野生动物联合执法工作协调机制，定期研究野生动物保护重大事项，加强信息共享和执法协同，加大对违法猎捕、交易、利用、运输、携带、寄递、食用野生动物及其制品，以及破坏野生动物栖息地等行为的查处力度", false⟩
theorem rule_03e2e02345c9_35 (xs : List Entry) :
    review check_03e2e02345c9_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_03e2e02345c9_35 x :=
  witness _ _
example : tests check_03e2e02345c9_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第十四条（节选）　任何组织和个人不得擅自移动或者损坏保护标志和界桩。
普遍禁止
-/
def check_510d09dfe268_14 : Rule := ⟨.publicActors, "任何组织和个人", "擅自移动或者损坏保护标志和界桩", true⟩
theorem rule_510d09dfe268_14 (xs : List Entry) :
    review check_510d09dfe268_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_510d09dfe268_14 x :=
  witness _ _
example : tests check_510d09dfe268_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第二十九条（节选）　任何单位和个人不得违反规定出让、出租、出借世界遗产资源。
普遍禁止
-/
def check_bd567fc22f64_29 : Rule := ⟨.publicActors, "任何单位和个人", "违反规定出让、出租、出借世界遗产资源", true⟩
theorem rule_bd567fc22f64_29 (xs : List Entry) :
    review check_bd567fc22f64_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd567fc22f64_29 x :=
  witness _ _
example : tests check_bd567fc22f64_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第三十二条（节选）　县级以上地方人民政府卫生健康主管部门和承担中医药管理职责的部门应当完善适应行业特点的中医全科医生培养制度，创新中医全科医生激励机制。
县级以上职责
-/
def check_269e820c5cf3_32 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生健康主管部门和承担中医药管理职责的部门", "完善适应行业特点的中医全科医生培养制度，创新中医全科医生激励机制", false⟩
theorem rule_269e820c5cf3_32 (xs : List Entry) :
    review check_269e820c5cf3_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_269e820c5cf3_32 x :=
  witness _ _
example : tests check_269e820c5cf3_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第三十五条（节选）　县级以上地方人民政府承担中医药管理职责的部门应当加强名老中医（药）专家学术思想、临床经验的总结和传承工作，整理、出版名老中医学术思想和临床诊治经验文献。
县级以上职责
-/
def check_269e820c5cf3_35 : Rule := ⟨.countyUp, "县级以上地方人民政府承担中医药管理职责的部门", "加强名老中医（药）专家学术思想、临床经验的总结和传承工作，整理、出版名老中医学术思想和临床诊治经验文献", false⟩
theorem rule_269e820c5cf3_35 (xs : List Entry) :
    review check_269e820c5cf3_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_269e820c5cf3_35 x :=
  witness _ _
example : tests check_269e820c5cf3_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第三十八条（节选）　县级以上地方人民政府承担中医药管理职责的部门应当搜集、整理、研究、保护加强传统疗法、传统中药炮制工艺技术及老药工经验。
县级以上职责
-/
def check_269e820c5cf3_38 : Rule := ⟨.countyUp, "县级以上地方人民政府承担中医药管理职责的部门", "搜集、整理、研究、保护加强传统疗法、传统中药炮制工艺技术及老药工经验", false⟩
theorem rule_269e820c5cf3_38 (xs : List Entry) :
    review check_269e820c5cf3_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_269e820c5cf3_38 x :=
  witness _ _
example : tests check_269e820c5cf3_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第四十条（节选）　县级以上地方人民政府承担中医药管理职责的部门应当建立名中医、中医药重点学（专）科和中医等级医院等评审制度，定期组织评审。
县级以上职责
-/
def check_269e820c5cf3_40 : Rule := ⟨.countyUp, "县级以上地方人民政府承担中医药管理职责的部门", "建立名中医、中医药重点学（专）科和中医等级医院等评审制度，定期组织评审", false⟩
theorem rule_269e820c5cf3_40 (xs : List Entry) :
    review check_269e820c5cf3_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_269e820c5cf3_40 x :=
  witness _ _
example : tests check_269e820c5cf3_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第十五条（节选）　县级以上地方人民政府应当积极发展绿色食品、有机农产品、地理标志农产品生产，推行食用农产品合格证制度，推动品种培优、品质提升、品牌打造和标准化生产，提升安全绿色优质农产品供给能力。
县级以上职责
-/
def check_4f55605d201f_15 : Rule := ⟨.countyUp, "县级以上地方人民政府", "积极发展绿色食品、有机农产品、地理标志农产品生产，推行食用农产品合格证制度，推动品种培优、品质提升、品牌打造和标准化生产，提升安全绿色优质农产品供给能力", false⟩
theorem rule_4f55605d201f_15 (xs : List Entry) :
    review check_4f55605d201f_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f55605d201f_15 x :=
  witness _ _
example : tests check_4f55605d201f_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第二十二条（节选）　地方各级人民政府应当完善农技推广体系建设，促进建立有利于农业科技成果转化推广的激励机制和利益分享机制，坚持公益性推广与经营性服务融合发展，鼓励企业、高等学校、职业学校、科研机构、科学技术社会团体、农民专业合作社、农业专业化社会化服务组织、农业科技人员等各类主体创新推广方式，开展农业技术推广服务。
各级职责
-/
def check_4f55605d201f_22 : Rule := ⟨.localLevels, "地方各级人民政府", "完善农技推广体系建设，促进建立有利于农业科技成果转化推广的激励机制和利益分享机制，坚持公益性推广与经营性服务融合发展，鼓励企业、高等学校、职业学校、科研机构、科学技术社会团体、农民专业合作社、农业专业化社会化服务组织、农业科技人员等各类主体创新推广方式，开展农业技术推广服务", false⟩
theorem rule_4f55605d201f_22 (xs : List Entry) :
    review check_4f55605d201f_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f55605d201f_22 x :=
  witness _ _
example : tests check_4f55605d201f_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第二十三条（节选）　地方各级人民政府应当加强农业信息化建设和数字农业发展，强化农业信息监测预警和综合服务，推进农业生产经营信息化。
各级职责
-/
def check_4f55605d201f_23 : Rule := ⟨.localLevels, "地方各级人民政府", "加强农业信息化建设和数字农业发展，强化农业信息监测预警和综合服务，推进农业生产经营信息化", false⟩
theorem rule_4f55605d201f_23 (xs : List Entry) :
    review check_4f55605d201f_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f55605d201f_23 x :=
  witness _ _
example : tests check_4f55605d201f_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第三十二条（节选）　地方各级人民政府应当采取措施培育农业科技人才、经营管理人才、法律服务人才、社会工作人才，加强乡村文化人才队伍建设，培育乡村文化骨干力量。
各级职责
-/
def check_4f55605d201f_32 : Rule := ⟨.localLevels, "地方各级人民政府", "采取措施培育农业科技人才、经营管理人才、法律服务人才、社会工作人才，加强乡村文化人才队伍建设，培育乡村文化骨干力量", false⟩
theorem rule_4f55605d201f_32 (xs : List Entry) :
    review check_4f55605d201f_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f55605d201f_32 x :=
  witness _ _
example : tests check_4f55605d201f_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第三十七条（节选）　地方各级人民政府应当培育挖掘乡村文化本土人才，培养农村文化工作队伍，实施全民阅读和全民艺术普及行动，鼓励开展节日民俗活动和民间文体活动，推动农村文化市场转型升级。
各级职责
-/
def check_4f55605d201f_37 : Rule := ⟨.localLevels, "地方各级人民政府", "培育挖掘乡村文化本土人才，培养农村文化工作队伍，实施全民阅读和全民艺术普及行动，鼓励开展节日民俗活动和民间文体活动，推动农村文化市场转型升级", false⟩
theorem rule_4f55605d201f_37 (xs : List Entry) :
    review check_4f55605d201f_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f55605d201f_37 x :=
  witness _ _
example : tests check_4f55605d201f_37 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第四十四条（节选）　地方各级人民政府应当加强乡镇人民政府社会管理和服务能力建设，把乡镇建成乡村治理中心、农村服务中心、乡村经济中心。
各级职责
-/
def check_4f55605d201f_44 : Rule := ⟨.localLevels, "地方各级人民政府", "加强乡镇人民政府社会管理和服务能力建设，把乡镇建成乡村治理中心、农村服务中心、乡村经济中心", false⟩
theorem rule_4f55605d201f_44 (xs : List Entry) :
    review check_4f55605d201f_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f55605d201f_44 x :=
  witness _ _
example : tests check_4f55605d201f_44 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第六十三条（节选）　县级以上地方人民政府应当强化乡村产业用地保障，安排不低于当年下达或者核算的年度用地计划指标总量的百分之五保障乡村重点产业和项目用地。
县级以上职责
-/
def check_4f55605d201f_63 : Rule := ⟨.countyUp, "县级以上地方人民政府", "强化乡村产业用地保障，安排不低于当年下达或者核算的年度用地计划指标总量的百分之五保障乡村重点产业和项目用地", false⟩
theorem rule_4f55605d201f_63 (xs : List Entry) :
    review check_4f55605d201f_63 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f55605d201f_63 x :=
  witness _ _
example : tests check_4f55605d201f_63 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第六十六条（节选）　县级以上地方人民政府审计、发展改革、财政、农业农村等部门应当按照各自职责依法对农业农村投入优先保障机制落实情况、乡村振兴资金使用情况和绩效等实施监督。
县级以上职责
-/
def check_4f55605d201f_66 : Rule := ⟨.countyUp, "县级以上地方人民政府审计、发展改革、财政、农业农村等部门", "按照各自职责依法对农业农村投入优先保障机制落实情况、乡村振兴资金使用情况和绩效等实施监督", false⟩
theorem rule_4f55605d201f_66 (xs : List Entry) :
    review check_4f55605d201f_66 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f55605d201f_66 x :=
  witness _ _
example : tests check_4f55605d201f_66 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第六十八条（节选）　县级以上地方人民政府应当组织对本行政区域内乡村振兴战略实施情况进行评估。
县级以上职责
-/
def check_4f55605d201f_68 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织对本行政区域内乡村振兴战略实施情况进行评估", false⟩
theorem rule_4f55605d201f_68 (xs : List Entry) :
    review check_4f55605d201f_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f55605d201f_68 x :=
  witness _ _
example : tests check_4f55605d201f_68 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第三条（节选）　县级以上地方人民政府应当在交通运输领域建立综合行政执法制度，相对集中行使行政执法职能。
县级以上职责
-/
def check_97e1d47f77c0_3 : Rule := ⟨.countyUp, "县级以上地方人民政府", "在交通运输领域建立综合行政执法制度，相对集中行使行政执法职能", false⟩
theorem rule_97e1d47f77c0_3 (xs : List Entry) :
    review check_97e1d47f77c0_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97e1d47f77c0_3 x :=
  witness _ _
example : tests check_97e1d47f77c0_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第六十二条（节选）　县级以上地方人民政府有关部门应当依托国家在线监管系统，加强监管信息归集共享和关联整合，推行以远程监管、移动监管、预警防控为特征的非现场监管，提升监管的精准化、智能化水平。
县级以上职责
-/
def check_09cb5b8524e2_62 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "依托国家在线监管系统，加强监管信息归集共享和关联整合，推行以远程监管、移动监管、预警防控为特征的非现场监管，提升监管的精准化、智能化水平", false⟩
theorem rule_09cb5b8524e2_62 (xs : List Entry) :
    review check_09cb5b8524e2_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09cb5b8524e2_62 x :=
  witness _ _
example : tests check_09cb5b8524e2_62 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第三十八条（节选）　县级以上地方人民政府应当加强对传统村落集中连片保护利用县（市、区）的保护和建设，在政策、资金、基础设施建设等方面优先支持。
县级以上职责
-/
def check_2faf9ab3acd2_38 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对传统村落集中连片保护利用县（市、区）的保护和建设，在政策、资金、基础设施建设等方面优先支持", false⟩
theorem rule_2faf9ab3acd2_38 (xs : List Entry) :
    review check_2faf9ab3acd2_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2faf9ab3acd2_38 x :=
  witness _ _
example : tests check_2faf9ab3acd2_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第十五条（节选）　县级以上地方人民政府体育、卫生健康、医保、中医药、疾控等部门应当协同推进运动促进健康工作，推动运动健身在健康促进、疾病预防和康复治疗中的应用。
县级以上职责
-/
def check_f25451725166_15 : Rule := ⟨.countyUp, "县级以上地方人民政府体育、卫生健康、医保、中医药、疾控等部门", "协同推进运动促进健康工作，推动运动健身在健康促进、疾病预防和康复治疗中的应用", false⟩
theorem rule_f25451725166_15 (xs : List Entry) :
    review check_f25451725166_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f25451725166_15 x :=
  witness _ _
example : tests check_f25451725166_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第十六条（节选）　地方各级人民政府应当推动体育场地设施适老化、适儿化、无障碍建设改造。
各级职责
-/
def check_f25451725166_16 : Rule := ⟨.localLevels, "地方各级人民政府", "推动体育场地设施适老化、适儿化、无障碍建设改造", false⟩
theorem rule_f25451725166_16 (xs : List Entry) :
    review check_f25451725166_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f25451725166_16 x :=
  witness _ _
example : tests check_f25451725166_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第十七条（节选）　县级以上地方人民政府体育、教育行政部门应当落实青少年和学校体育活动促进计划，推进体育与教育融合发展，推动青少年文化学习和体育锻炼相协调，促进青少年身心健康和体魄强健。
县级以上职责
-/
def check_f25451725166_17 : Rule := ⟨.countyUp, "县级以上地方人民政府体育、教育行政部门", "落实青少年和学校体育活动促进计划，推进体育与教育融合发展，推动青少年文化学习和体育锻炼相协调，促进青少年身心健康和体魄强健", false⟩
theorem rule_f25451725166_17 (xs : List Entry) :
    review check_f25451725166_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f25451725166_17 x :=
  witness _ _
example : tests check_f25451725166_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第二十四条（节选）　县级以上地方人民政府体育、教育行政部门应当做好青少年体育人才的选拔和贯通培养，加强青少年运动员注册管理。
县级以上职责
-/
def check_f25451725166_24 : Rule := ⟨.countyUp, "县级以上地方人民政府体育、教育行政部门", "做好青少年体育人才的选拔和贯通培养，加强青少年运动员注册管理", false⟩
theorem rule_f25451725166_24 (xs : List Entry) :
    review check_f25451725166_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f25451725166_24 x :=
  witness _ _
example : tests check_f25451725166_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第三十八条（节选）　县级以上地方人民政府应当统筹推进公共体育场地设施的应急避险功能设置，提升自然灾害、公共卫生等突发事件应对和避险避灾能力。
县级以上职责
-/
def check_f25451725166_38 : Rule := ⟨.countyUp, "县级以上地方人民政府", "统筹推进公共体育场地设施的应急避险功能设置，提升自然灾害、公共卫生等突发事件应对和避险避灾能力", false⟩
theorem rule_f25451725166_38 (xs : List Entry) :
    review check_f25451725166_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f25451725166_38 x :=
  witness _ _
example : tests check_f25451725166_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第四十一条（节选）　任何单位和个人不得随意侵占、损坏、擅自拆除公共体育场地设施。
普遍禁止
-/
def check_f25451725166_41 : Rule := ⟨.publicActors, "任何单位和个人", "随意侵占、损坏、擅自拆除公共体育场地设施", true⟩
theorem rule_f25451725166_41 (xs : List Entry) :
    review check_f25451725166_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f25451725166_41 x :=
  witness _ _
example : tests check_f25451725166_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第四十六条（节选）　县级以上地方人民政府体育、卫生健康、教育等部门应当加强运动损伤与预防、运动康复、运动心理、运动营养等体育科学知识的普及、培训和应用。
县级以上职责
-/
def check_f25451725166_46 : Rule := ⟨.countyUp, "县级以上地方人民政府体育、卫生健康、教育等部门", "加强运动损伤与预防、运动康复、运动心理、运动营养等体育科学知识的普及、培训和应用", false⟩
theorem rule_f25451725166_46 (xs : List Entry) :
    review check_f25451725166_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f25451725166_46 x :=
  witness _ _
example : tests check_f25451725166_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第五十一条（节选）　县级以上地方人民政府体育行政部门应当会同人力资源社会保障、教育等部门，加强体育专业人员培养培训，提升体育专业人员的综合素质和专业能力。
县级以上职责
-/
def check_f25451725166_51 : Rule := ⟨.countyUp, "县级以上地方人民政府体育行政部门", "会同人力资源社会保障、教育等部门，加强体育专业人员培养培训，提升体育专业人员的综合素质和专业能力", false⟩
theorem rule_f25451725166_51 (xs : List Entry) :
    review check_f25451725166_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f25451725166_51 x :=
  witness _ _
example : tests check_f25451725166_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第五十四条（节选）　县级以上地方人民政府体育行政部门应当会同公安、卫生健康、应急管理、文化和旅游、市场监管、疾控等部门建立经营高危险性体育项目、举办高危险性体育赛事活动联合监管机制。
县级以上职责
-/
def check_f25451725166_54 : Rule := ⟨.countyUp, "县级以上地方人民政府体育行政部门", "会同公安、卫生健康、应急管理、文化和旅游、市场监管、疾控等部门建立经营高危险性体育项目、举办高危险性体育赛事活动联合监管机制", false⟩
theorem rule_f25451725166_54 (xs : List Entry) :
    review check_f25451725166_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f25451725166_54 x :=
  witness _ _
example : tests check_f25451725166_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第五十五条（节选）　县级以上地方人民政府体育、财政等部门应当按照国家有关规定加强对体育彩票公益金的管理，确保体育彩票公益金按规定用于全民健身、青少年体育、竞技体育等体育事业。
县级以上职责
-/
def check_f25451725166_55 : Rule := ⟨.countyUp, "县级以上地方人民政府体育、财政等部门", "按照国家有关规定加强对体育彩票公益金的管理，确保体育彩票公益金按规定用于全民健身、青少年体育、竞技体育等体育事业", false⟩
theorem rule_f25451725166_55 (xs : List Entry) :
    review check_f25451725166_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f25451725166_55 x :=
  witness _ _
example : tests check_f25451725166_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第五十七条（节选）　县级以上地方人民政府体育行政部门应当定期组织开展反兴奋剂宣传教育，提高体育活动参加者和公众的反兴奋剂意识。
县级以上职责
-/
def check_f25451725166_57 : Rule := ⟨.countyUp, "县级以上地方人民政府体育行政部门", "定期组织开展反兴奋剂宣传教育，提高体育活动参加者和公众的反兴奋剂意识", false⟩
theorem rule_f25451725166_57 (xs : List Entry) :
    review check_f25451725166_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f25451725166_57 x :=
  witness _ _
example : tests check_f25451725166_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第四条（节选）　县级以上地方各级人民政府应当将促进供销合作事业发展纳入国民经济和社会发展中长期规划，并对落实情况进行考核监督，采取多种方式为供销合作事业发展营造良好环境。
县级以上职责
-/
def check_cb02cc99a150_4 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "将促进供销合作事业发展纳入国民经济和社会发展中长期规划，并对落实情况进行考核监督，采取多种方式为供销合作事业发展营造良好环境", false⟩
theorem rule_cb02cc99a150_4 (xs : List Entry) :
    review check_cb02cc99a150_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb02cc99a150_4 x :=
  witness _ _
example : tests check_cb02cc99a150_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第四十二条（节选）　县级以上地方各级人民政府及其有关部门应当加强民族地区、边远地区供销合作社建设，深化东西部协作和对口支援，拓展农副产品销售渠道，提高供销合作社服务乡村振兴能力。
县级以上职责
-/
def check_cb02cc99a150_42 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "加强民族地区、边远地区供销合作社建设，深化东西部协作和对口支援，拓展农副产品销售渠道，提高供销合作社服务乡村振兴能力", false⟩
theorem rule_cb02cc99a150_42 (xs : List Entry) :
    review check_cb02cc99a150_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb02cc99a150_42 x :=
  witness _ _
example : tests check_cb02cc99a150_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第十条（节选）　县级以上地方人民政府农业农村、林业草原等部门应当开发本地区特色农产品资源，推动优质、生态、绿色的农产品种植基地、养殖基地、加工基地、川菜特色原辅料基地建设，提升川菜原辅料供应能力。
县级以上职责
-/
def check_330e0bd7a221_10 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村、林业草原等部门", "开发本地区特色农产品资源，推动优质、生态、绿色的农产品种植基地、养殖基地、加工基地、川菜特色原辅料基地建设，提升川菜原辅料供应能力", false⟩
theorem rule_330e0bd7a221_10 (xs : List Entry) :
    review check_330e0bd7a221_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_330e0bd7a221_10 x :=
  witness _ _
example : tests check_330e0bd7a221_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第十一条（节选）　县级以上地方人民政府经济和信息化、农业农村、商务、文化和旅游、市场监管、林业草原等部门应当支持农业生产、食品加工、餐饮服务等川菜上下游产业融合发展，推动川菜产业与特色农产品加工、文化旅游、休闲康养等产业联动发展。
县级以上职责
-/
def check_330e0bd7a221_11 : Rule := ⟨.countyUp, "县级以上地方人民政府经济和信息化、农业农村、商务、文化和旅游、市场监管、林业草原等部门", "支持农业生产、食品加工、餐饮服务等川菜上下游产业融合发展，推动川菜产业与特色农产品加工、文化旅游、休闲康养等产业联动发展", false⟩
theorem rule_330e0bd7a221_11 (xs : List Entry) :
    review check_330e0bd7a221_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_330e0bd7a221_11 x :=
  witness _ _
example : tests check_330e0bd7a221_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第十二条（节选）　县级以上地方人民政府经济和信息化、科技、农业农村、商务、市场监管等部门应当加强川菜生产经营者培育，完善、延伸川菜上下游产业链，推动不同规模的川菜生产经营者资源共享、协同创新、融通发展。
县级以上职责
-/
def check_330e0bd7a221_12 : Rule := ⟨.countyUp, "县级以上地方人民政府经济和信息化、科技、农业农村、商务、市场监管等部门", "加强川菜生产经营者培育，完善、延伸川菜上下游产业链，推动不同规模的川菜生产经营者资源共享、协同创新、融通发展", false⟩
theorem rule_330e0bd7a221_12 (xs : List Entry) :
    review check_330e0bd7a221_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_330e0bd7a221_12 x :=
  witness _ _
example : tests check_330e0bd7a221_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第十九条（节选）　县级以上地方人民政府教育、人力资源社会保障等部门应当推动产教融合、校企合作，支持普通高等学校、职业学校（含技工学校）、培训机构与川菜生产经营企业联合培养具备研发设计、企业管理、市场营销等多方面能力的复合型人才。
县级以上职责
-/
def check_330e0bd7a221_19 : Rule := ⟨.countyUp, "县级以上地方人民政府教育、人力资源社会保障等部门", "推动产教融合、校企合作，支持普通高等学校、职业学校（含技工学校）、培训机构与川菜生产经营企业联合培养具备研发设计、企业管理、市场营销等多方面能力的复合型人才", false⟩
theorem rule_330e0bd7a221_19 (xs : List Entry) :
    review check_330e0bd7a221_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_330e0bd7a221_19 x :=
  witness _ _
example : tests check_330e0bd7a221_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第二十八条（节选）　县级以上地方人民政府应当按照科技创新规律和市场规律，积极引导企业进行科学研究、技术研发、实施科技成果转化，推进重大科技成果产业化。
县级以上职责
-/
def check_f0cd6d75015f_28 : Rule := ⟨.countyUp, "县级以上地方人民政府", "按照科技创新规律和市场规律，积极引导企业进行科学研究、技术研发、实施科技成果转化，推进重大科技成果产业化", false⟩
theorem rule_f0cd6d75015f_28 (xs : List Entry) :
    review check_f0cd6d75015f_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0cd6d75015f_28 x :=
  witness _ _
example : tests check_f0cd6d75015f_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第十九条（节选）　县级以上地方各级人民政府应当按照国家和省有关规定，结合实际规划建设综合性的公共体育设施。
县级以上职责
-/
def check_b9927828a38e_19 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "按照国家和省有关规定，结合实际规划建设综合性的公共体育设施", false⟩
theorem rule_b9927828a38e_19 (xs : List Entry) :
    review check_b9927828a38e_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9927828a38e_19 x :=
  witness _ _
example : tests check_b9927828a38e_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第七条（节选）　村（居）民委员会应当根据村（居）民的需求开展群众性文化体育活动，协助当地人民政府有关部门开展公共文化服务工作。
村居委员会职责
-/
def check_82476df2b9e5_7 : Rule := ⟨.committees, "村（居）民委员会", "根据村（居）民的需求开展群众性文化体育活动，协助当地人民政府有关部门开展公共文化服务工作", false⟩
theorem rule_82476df2b9e5_7 (xs : List Entry) :
    review check_82476df2b9e5_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_82476df2b9e5_7 x :=
  witness _ _
example : tests check_82476df2b9e5_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第四十四条（节选）　任何组织和个人不得利用公共文化设施、文化产品、文化活动以及其他相关服务，从事危害国家安全、破坏民族团结、损害社会公共利益和其他违反法律法规的活动。
普遍禁止
-/
def check_82476df2b9e5_44 : Rule := ⟨.publicActors, "任何组织和个人", "利用公共文化设施、文化产品、文化活动以及其他相关服务，从事危害国家安全、破坏民族团结、损害社会公共利益和其他违反法律法规的活动", true⟩
theorem rule_82476df2b9e5_44 (xs : List Entry) :
    review check_82476df2b9e5_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_82476df2b9e5_44 x :=
  witness _ _
example : tests check_82476df2b9e5_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第五十七条（节选）　县级以上地方人民政府及有关部门应当加强对公共文化领域社会组织的引导、扶持和管理，促进其规范有序发展。
县级以上职责
-/
def check_82476df2b9e5_57 : Rule := ⟨.countyUp, "县级以上地方人民政府及有关部门", "加强对公共文化领域社会组织的引导、扶持和管理，促进其规范有序发展", false⟩
theorem rule_82476df2b9e5_57 (xs : List Entry) :
    review check_82476df2b9e5_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_82476df2b9e5_57 x :=
  witness _ _
example : tests check_82476df2b9e5_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第七条（节选）　村（居）民委员会应当在乡镇人民政府、街道办事处指导下，协助开展本区域的公共法律服务工作。
村居委员会职责
-/
def check_711c07427cd1_7 : Rule := ⟨.committees, "村（居）民委员会", "在乡镇人民政府、街道办事处指导下，协助开展本区域的公共法律服务工作", false⟩
theorem rule_711c07427cd1_7 (xs : List Entry) :
    review check_711c07427cd1_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_711c07427cd1_7 x :=
  witness _ _
example : tests check_711c07427cd1_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第十三条（节选）　地方各级人民政府应当按照规定设立青少年法治教育基地和以法治为主题的广场、公园、场馆、长廊、街区、宣传栏等。
各级职责
-/
def check_711c07427cd1_13 : Rule := ⟨.localLevels, "地方各级人民政府", "按照规定设立青少年法治教育基地和以法治为主题的广场、公园、场馆、长廊、街区、宣传栏等", false⟩
theorem rule_711c07427cd1_13 (xs : List Entry) :
    review check_711c07427cd1_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_711c07427cd1_13 x :=
  witness _ _
example : tests check_711c07427cd1_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第三十五条（节选）　县级以上地方人民政府司法行政部门应当运用现代技术手段，推动建立公共法律服务与紧急求助、诉讼服务、检务服务、警务服务等公共服务一体化运行机制。
县级以上职责
-/
def check_711c07427cd1_35 : Rule := ⟨.countyUp, "县级以上地方人民政府司法行政部门", "运用现代技术手段，推动建立公共法律服务与紧急求助、诉讼服务、检务服务、警务服务等公共服务一体化运行机制", false⟩
theorem rule_711c07427cd1_35 (xs : List Entry) :
    review check_711c07427cd1_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_711c07427cd1_35 x :=
  witness _ _
example : tests check_711c07427cd1_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第二十条（节选）　任何单位和个人不得干扰消防通信。
普遍禁止
-/
def check_bb0f49ef4a59_20 : Rule := ⟨.publicActors, "任何单位和个人", "干扰消防通信", true⟩
theorem rule_bb0f49ef4a59_20 (xs : List Entry) :
    review check_bb0f49ef4a59_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb0f49ef4a59_20 x :=
  witness _ _
example : tests check_bb0f49ef4a59_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第五条（节选）　居民委员会、村民委员会应当动员本居住区的适龄公民参加献血。
村居委员会职责
-/
def check_ca6aba71fa52_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "动员本居住区的适龄公民参加献血", false⟩
theorem rule_ca6aba71fa52_5 (xs : List Entry) :
    review check_ca6aba71fa52_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca6aba71fa52_5 x :=
  witness _ _
example : tests check_ca6aba71fa52_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第三十四条（节选）　县级以上地方人民政府民政、卫生健康等部门应当支持医疗机构依法设立养老机构，支持养老机构依法设立医疗机构或者在内部设置医务室、护理站等。
县级以上职责
-/
def check_45cf83735c66_34 : Rule := ⟨.countyUp, "县级以上地方人民政府民政、卫生健康等部门", "支持医疗机构依法设立养老机构，支持养老机构依法设立医疗机构或者在内部设置医务室、护理站等", false⟩
theorem rule_45cf83735c66_34 (xs : List Entry) :
    review check_45cf83735c66_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45cf83735c66_34 x :=
  witness _ _
example : tests check_45cf83735c66_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第三十七条（节选）　县级以上地方人民政府民政、卫生健康等部门应当推动养老机构与医疗卫生机构建立签约合作机制，支持医疗卫生机构为养老机构开通预约就诊绿色通道，为入住老年人提供医疗巡诊、健康管理、预约就诊、急诊急救、中医养生保健等服务。
县级以上职责
-/
def check_45cf83735c66_37 : Rule := ⟨.countyUp, "县级以上地方人民政府民政、卫生健康等部门", "推动养老机构与医疗卫生机构建立签约合作机制，支持医疗卫生机构为养老机构开通预约就诊绿色通道，为入住老年人提供医疗巡诊、健康管理、预约就诊、急诊急救、中医养生保健等服务", false⟩
theorem rule_45cf83735c66_37 (xs : List Entry) :
    review check_45cf83735c66_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45cf83735c66_37 x :=
  witness _ _
example : tests check_45cf83735c66_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第四十二条（节选）　县级以上地方人民政府民政、人力资源社会保障等部门应当组织开展养老服务职业技能培训，提高养老行业服务水平。
县级以上职责
-/
def check_45cf83735c66_42 : Rule := ⟨.countyUp, "县级以上地方人民政府民政、人力资源社会保障等部门", "组织开展养老服务职业技能培训，提高养老行业服务水平", false⟩
theorem rule_45cf83735c66_42 (xs : List Entry) :
    review check_45cf83735c66_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45cf83735c66_42 x :=
  witness _ _
example : tests check_45cf83735c66_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第六十一条（节选）　县级以上地方人民政府民政、金融监管等部门应当对养老服务领域非法集资、诈骗等违法行为进行监测、分析和风险提示。
县级以上职责
-/
def check_45cf83735c66_61 : Rule := ⟨.countyUp, "县级以上地方人民政府民政、金融监管等部门", "对养老服务领域非法集资、诈骗等违法行为进行监测、分析和风险提示", false⟩
theorem rule_45cf83735c66_61 (xs : List Entry) :
    review check_45cf83735c66_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45cf83735c66_61 x :=
  witness _ _
example : tests check_45cf83735c66_61 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第七条（节选）　县级以上地方人民政府农业农村等部门应当加强对农业机械化促进和农业机械安全生产相关法律法规、标准及知识的宣传普及。
县级以上职责
-/
def check_bd4995be051a_7 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村等部门", "加强对农业机械化促进和农业机械安全生产相关法律法规、标准及知识的宣传普及", false⟩
theorem rule_bd4995be051a_7 (xs : List Entry) :
    review check_bd4995be051a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd4995be051a_7 x :=
  witness _ _
example : tests check_bd4995be051a_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第十七条（节选）　县级以上地方人民政府市场监管部门应当依法组织对农业机械产品质量的监督抽查，加强对农业机械产品市场的监督管理工作。
县级以上职责
-/
def check_bd4995be051a_17 : Rule := ⟨.countyUp, "县级以上地方人民政府市场监管部门", "依法组织对农业机械产品质量的监督抽查，加强对农业机械产品市场的监督管理工作", false⟩
theorem rule_bd4995be051a_17 (xs : List Entry) :
    review check_bd4995be051a_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd4995be051a_17 x :=
  witness _ _
example : tests check_bd4995be051a_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第三十一条（节选）　县级以上地方人民政府经济和信息化、农业农村、发展改革、科技、商务等部门应当加强农业机械生产经营企业引进培育，支持农业机械产业链上下游企业协同合作，优化农业机械产业结构布局，以优势农业机械企业带动区域特色产业集群建设。
县级以上职责
-/
def check_bd4995be051a_31 : Rule := ⟨.countyUp, "县级以上地方人民政府经济和信息化、农业农村、发展改革、科技、商务等部门", "加强农业机械生产经营企业引进培育，支持农业机械产业链上下游企业协同合作，优化农业机械产业结构布局，以优势农业机械企业带动区域特色产业集群建设", false⟩
theorem rule_bd4995be051a_31 (xs : List Entry) :
    review check_bd4995be051a_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd4995be051a_31 x :=
  witness _ _
example : tests check_bd4995be051a_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第二十六条（节选）　县级以上地方人民政府农业主管部门应当按照国家规定加强对转基因农作物种子的监督管理。
县级以上职责
-/
def check_8eec834cef52_26 : Rule := ⟨.countyUp, "县级以上地方人民政府农业主管部门", "按照国家规定加强对转基因农作物种子的监督管理", false⟩
theorem rule_8eec834cef52_26 (xs : List Entry) :
    review check_8eec834cef52_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8eec834cef52_26 x :=
  witness _ _
example : tests check_8eec834cef52_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第三十七条（节选）　县级以上地方人民政府公安、交通运输等部门应当按照各自职责将农村公路名称和编号、桥梁限载、交通阻断等信息依法向社会公开。
县级以上职责
-/
def check_a98e25c936a4_37 : Rule := ⟨.countyUp, "县级以上地方人民政府公安、交通运输等部门", "按照各自职责将农村公路名称和编号、桥梁限载、交通阻断等信息依法向社会公开", false⟩
theorem rule_a98e25c936a4_37 (xs : List Entry) :
    review check_a98e25c936a4_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a98e25c936a4_37 x :=
  witness _ _
example : tests check_a98e25c936a4_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第五十三条（节选）　县级以上地方人民政府交通运输主管部门应当根据农村地区人民群众出行需求，优化城乡客运线网布局和运营，并做好与水路、铁路等其他交通运输方式的衔接。
县级以上职责
-/
def check_a98e25c936a4_53 : Rule := ⟨.countyUp, "县级以上地方人民政府交通运输主管部门", "根据农村地区人民群众出行需求，优化城乡客运线网布局和运营，并做好与水路、铁路等其他交通运输方式的衔接", false⟩
theorem rule_a98e25c936a4_53 (xs : List Entry) :
    review check_a98e25c936a4_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a98e25c936a4_53 x :=
  witness _ _
example : tests check_a98e25c936a4_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第六十条（节选）　县级以上地方人民政府交通运输主管部门应当加强对农村公路建设、管理、养护和运营资金的监管，会同财政部门实行全过程预算绩效管理，强化绩效评价结果运用，提高资金的使用效益。
县级以上职责
-/
def check_a98e25c936a4_60 : Rule := ⟨.countyUp, "县级以上地方人民政府交通运输主管部门", "加强对农村公路建设、管理、养护和运营资金的监管，会同财政部门实行全过程预算绩效管理，强化绩效评价结果运用，提高资金的使用效益", false⟩
theorem rule_a98e25c936a4_60 (xs : List Entry) :
    review check_a98e25c936a4_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a98e25c936a4_60 x :=
  witness _ _
example : tests check_a98e25c936a4_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第四十二条（节选）　任何单位和个人不得损坏、非法占用或者处置扶贫开发项目设施、设备和资产。
普遍禁止
-/
def check_e3cbfb10407a_42 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、非法占用或者处置扶贫开发项目设施、设备和资产", true⟩
theorem rule_e3cbfb10407a_42 (xs : List Entry) :
    review check_e3cbfb10407a_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3cbfb10407a_42 x :=
  witness _ _
example : tests check_e3cbfb10407a_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第四十九条（节选）　县级以上地方人民政府审计、监察等部门应当依法对扶贫资金管理使用情况进行监督。
县级以上职责
-/
def check_e3cbfb10407a_49 : Rule := ⟨.countyUp, "县级以上地方人民政府审计、监察等部门", "依法对扶贫资金管理使用情况进行监督", false⟩
theorem rule_e3cbfb10407a_49 (xs : List Entry) :
    review check_e3cbfb10407a_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3cbfb10407a_49 x :=
  witness _ _
example : tests check_e3cbfb10407a_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第五十二条（节选）　县级以上地方人民政府财政、扶贫等部门应当开展财政扶贫资金管理使用、扶贫开发项目建设管理、扶贫规划执行、扶贫政策措施落实等专项检查。
县级以上职责
-/
def check_e3cbfb10407a_52 : Rule := ⟨.countyUp, "县级以上地方人民政府财政、扶贫等部门", "开展财政扶贫资金管理使用、扶贫开发项目建设管理、扶贫规划执行、扶贫政策措施落实等专项检查", false⟩
theorem rule_e3cbfb10407a_52 (xs : List Entry) :
    review check_e3cbfb10407a_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3cbfb10407a_52 x :=
  witness _ _
example : tests check_e3cbfb10407a_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第十四条（节选）　县级以上地方人民政府应当协调推进医保支付制度改革，完善差异化医保支付、转诊起付线连续计算等政策，增强患者到基层首诊意愿，促进患者有序流动。
县级以上职责
-/
def check_c250768a7f1e_14 : Rule := ⟨.countyUp, "县级以上地方人民政府", "协调推进医保支付制度改革，完善差异化医保支付、转诊起付线连续计算等政策，增强患者到基层首诊意愿，促进患者有序流动", false⟩
theorem rule_c250768a7f1e_14 (xs : List Entry) :
    review check_c250768a7f1e_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c250768a7f1e_14 x :=
  witness _ _
example : tests check_c250768a7f1e_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第四十九条（节选）　县级以上地方人民政府卫生健康、财政、人力资源社会保障、医疗保障等主管部门应当加强协作，健全家庭医生签约服务激励和保障机制。
县级以上职责
-/
def check_c250768a7f1e_49 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生健康、财政、人力资源社会保障、医疗保障等主管部门", "加强协作，健全家庭医生签约服务激励和保障机制", false⟩
theorem rule_c250768a7f1e_49 (xs : List Entry) :
    review check_c250768a7f1e_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c250768a7f1e_49 x :=
  witness _ _
example : tests check_c250768a7f1e_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第四条（节选）　地方各级人民政府有关部门应当按照各自职责，共同做好华侨捐赠事务的相关工作。
各级职责
-/
def check_98f9dab39c31_4 : Rule := ⟨.localLevels, "地方各级人民政府有关部门", "按照各自职责，共同做好华侨捐赠事务的相关工作", false⟩
theorem rule_98f9dab39c31_4 (xs : List Entry) :
    review check_98f9dab39c31_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98f9dab39c31_4 x :=
  witness _ _
example : tests check_98f9dab39c31_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第六条（节选）　任何单位和个人不得贪污、挪用、侵占、损毁捐赠款物。
普遍禁止
-/
def check_98f9dab39c31_6 : Rule := ⟨.publicActors, "任何单位和个人", "贪污、挪用、侵占、损毁捐赠款物", true⟩
theorem rule_98f9dab39c31_6 (xs : List Entry) :
    review check_98f9dab39c31_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98f9dab39c31_6 x :=
  witness _ _
example : tests check_98f9dab39c31_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第三十二条（节选）　任何单位和个人都不得侵害华侨的合法权益。
普遍禁止
-/
def check_3b792411e3e0_32 : Rule := ⟨.publicActors, "任何单位和个人都", "侵害华侨的合法权益", true⟩
theorem rule_3b792411e3e0_32 (xs : List Entry) :
    review check_3b792411e3e0_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b792411e3e0_32 x :=
  witness _ _
example : tests check_3b792411e3e0_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第三十三条（节选）　任何单位和个人不得对投诉人制造障碍和打击报复。
普遍禁止
-/
def check_3b792411e3e0_33 : Rule := ⟨.publicActors, "任何单位和个人", "对投诉人制造障碍和打击报复", true⟩
theorem rule_3b792411e3e0_33 (xs : List Entry) :
    review check_3b792411e3e0_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b792411e3e0_33 x :=
  witness _ _
example : tests check_3b792411e3e0_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第三十六条（节选）　地方各级人民政府及其有关部门应当按照国家和本省有关规定予以救助。
各级职责
-/
def check_3b792411e3e0_36 : Rule := ⟨.localLevels, "地方各级人民政府及其有关部门", "按照国家和本省有关规定予以救助", false⟩
theorem rule_3b792411e3e0_36 (xs : List Entry) :
    review check_3b792411e3e0_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b792411e3e0_36 x :=
  witness _ _
example : tests check_3b792411e3e0_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处应当依照法律、法规的规定和上级人民政府的部署，开展本辖区内的反间谍安全防范工作，协助国家安全机关履行职责。
乡镇和街道职责
-/
def check_32913db28e93_16 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依照法律、法规的规定和上级人民政府的部署，开展本辖区内的反间谍安全防范工作，协助国家安全机关履行职责", false⟩
theorem rule_32913db28e93_16 (xs : List Entry) :
    review check_32913db28e93_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32913db28e93_16 x :=
  witness _ _
example : tests check_32913db28e93_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第二十六条（节选）　任何单位和个人不得擅自移动或者损毁古树名木保护牌以及保护设施。
普遍禁止
-/
def check_b4d576b45b1a_26 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损毁古树名木保护牌以及保护设施", true⟩
theorem rule_b4d576b45b1a_26 (xs : List Entry) :
    review check_b4d576b45b1a_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4d576b45b1a_26 x :=
  witness _ _
example : tests check_b4d576b45b1a_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第十一条（节选）　县级以上地方人民政府文化主管部门应当会同相关部门，组织开展古籍普查登记和专项调查。
县级以上职责
-/
def check_6e8a1f28d88d_11 : Rule := ⟨.countyUp, "县级以上地方人民政府文化主管部门", "会同相关部门，组织开展古籍普查登记和专项调查", false⟩
theorem rule_6e8a1f28d88d_11 (xs : List Entry) :
    review check_6e8a1f28d88d_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e8a1f28d88d_11 x :=
  witness _ _
example : tests check_6e8a1f28d88d_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第十三条（节选）　县级以上地方人民政府应当支持开展散落失管古籍、民族古籍、地方特色古籍、古籍雕版等的征集。
县级以上职责
-/
def check_6e8a1f28d88d_13 : Rule := ⟨.countyUp, "县级以上地方人民政府", "支持开展散落失管古籍、民族古籍、地方特色古籍、古籍雕版等的征集", false⟩
theorem rule_6e8a1f28d88d_13 (xs : List Entry) :
    review check_6e8a1f28d88d_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e8a1f28d88d_13 x :=
  witness _ _
example : tests check_6e8a1f28d88d_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第十四条（节选）　县级以上地方人民政府文化主管部门应当根据不同古籍的保护需要，制定古籍分级保护具体措施。
县级以上职责
-/
def check_6e8a1f28d88d_14 : Rule := ⟨.countyUp, "县级以上地方人民政府文化主管部门", "根据不同古籍的保护需要，制定古籍分级保护具体措施", false⟩
theorem rule_6e8a1f28d88d_14 (xs : List Entry) :
    review check_6e8a1f28d88d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e8a1f28d88d_14 x :=
  witness _ _
example : tests check_6e8a1f28d88d_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第十九条（节选）　县级以上地方人民政府应当重点做好珍贵濒危古籍的抢救修复工作，在项目、资金、人才等方面予以保障。
县级以上职责
-/
def check_6e8a1f28d88d_19 : Rule := ⟨.countyUp, "县级以上地方人民政府", "重点做好珍贵濒危古籍的抢救修复工作，在项目、资金、人才等方面予以保障", false⟩
theorem rule_6e8a1f28d88d_19 (xs : List Entry) :
    review check_6e8a1f28d88d_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e8a1f28d88d_19 x :=
  witness _ _
example : tests check_6e8a1f28d88d_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第五十六条（节选）　县级以上地方各级人民政府应当每年向本级人民代表大会常务委员会报告规范性文件的制定、备案、清理以及对其工作部门制定的规范性文件开展备案审查工作等情况。
县级以上职责
-/
def check_7247cfc6f78e_56 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "每年向本级人民代表大会常务委员会报告规范性文件的制定、备案、清理以及对其工作部门制定的规范性文件开展备案审查工作等情况", false⟩
theorem rule_7247cfc6f78e_56 (xs : List Entry) :
    review check_7247cfc6f78e_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7247cfc6f78e_56 x :=
  witness _ _
example : tests check_7247cfc6f78e_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第四条（节选）　村（居）民委员会应当协助开展本区域内的嘉陵江流域生态环境保护工作。
村居委员会职责
-/
def check_2776517efd7d_4 : Rule := ⟨.committees, "村（居）民委员会", "协助开展本区域内的嘉陵江流域生态环境保护工作", false⟩
theorem rule_2776517efd7d_4 (xs : List Entry) :
    review check_2776517efd7d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2776517efd7d_4 x :=
  witness _ _
example : tests check_2776517efd7d_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第四条（节选）　任何单位和个人都应当提高生态环境保护意识，践行简约适度、绿色低碳的生活方式，减少固体废物产生，自觉履行生态环境保护义务。
普遍义务
-/
def check_4c3f3d7c25e8_4 : Rule := ⟨.publicActors, "任何单位和个人都", "提高生态环境保护意识，践行简约适度、绿色低碳的生活方式，减少固体废物产生，自觉履行生态环境保护义务", false⟩
theorem rule_4c3f3d7c25e8_4 (xs : List Entry) :
    review check_4c3f3d7c25e8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c3f3d7c25e8_4 x :=
  witness _ _
example : tests check_4c3f3d7c25e8_4 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第二十五条（节选）　县级以上地方各级人民政府应当按照产生者付费原则，建立生活垃圾处理收费制度。
县级以上职责
-/
def check_4c3f3d7c25e8_25 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "按照产生者付费原则，建立生活垃圾处理收费制度", false⟩
theorem rule_4c3f3d7c25e8_25 (xs : List Entry) :
    review check_4c3f3d7c25e8_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c3f3d7c25e8_25 x :=
  witness _ _
example : tests check_4c3f3d7c25e8_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
