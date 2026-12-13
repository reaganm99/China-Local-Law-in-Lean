import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第三十六条（节选）　乡、民族乡、镇人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_9b97a36c3f65_36 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_9b97a36c3f65_36 (e : Evidence) :
    review check_9b97a36c3f65_36 e = finding check_9b97a36c3f65_36.role true ↔ e.sameCase = true ∧
    e.identity check_9b97a36c3f65_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9b97a36c3f65_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9b97a36c3f65_36.office check_9b97a36c3f65_36.remit = .yes :=
  seen_iff check_9b97a36c3f65_36 e
example : tests check_9b97a36c3f65_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第五条（节选）　省人民政府统筹规划本行政区域司法鉴定事业的发展，协调解决司法鉴定工作中的重大问题，鼓励、扶持司法鉴定公益性活动。
明示公共机构与工作事项核对
-/
def check_10e746c3e530_5 : Rule :=
  ⟨"省人民政府", "统筹规划本行政区域司法鉴定事业的发展，协调解决司法鉴定工作中的重大问题，鼓励、扶持司法鉴定公益性活动", .responsible⟩
theorem rule_10e746c3e530_5 (e : Evidence) :
    review check_10e746c3e530_5 e = finding check_10e746c3e530_5.role true ↔ e.sameCase = true ∧
    e.identity check_10e746c3e530_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_10e746c3e530_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_10e746c3e530_5.office check_10e746c3e530_5.remit = .yes :=
  seen_iff check_10e746c3e530_5 e
example : tests check_10e746c3e530_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第二十六条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团按照就地就近的原则，定期组织和协助本行政区域内的代表开展联系人民群众的活动，丰富基层民主议事活动的内容和形式，健全吸纳民意、汇集民智的工作机制，充分发挥代表在发展全过程人民民主中的作用，推动人民代表大会制度优势转化为基层治理效能。
明示公共机构与工作事项核对
-/
def check_934efe060df5_26 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", "按照就地就近的原则，定期组织和协助本行政区域内的代表开展联系人民群众的活动，丰富基层民主议事活动的内容和形式，健全吸纳民意、汇集民智的工作机制，充分发挥代表在发展全过程人民民主中的作用，推动人民代表大会制度优势转化为基层治理效能", .responsible⟩
theorem rule_934efe060df5_26 (e : Evidence) :
    review check_934efe060df5_26 e = finding check_934efe060df5_26.role true ↔ e.sameCase = true ∧
    e.identity check_934efe060df5_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_934efe060df5_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_934efe060df5_26.office check_934efe060df5_26.remit = .yes :=
  seen_iff check_934efe060df5_26 e
example : tests check_934efe060df5_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第五十五条（节选）　县级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_3f133be2ef77_55 : Rule :=
  ⟨"县级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_3f133be2ef77_55 (e : Evidence) :
    review check_3f133be2ef77_55 e = finding check_3f133be2ef77_55.role true ↔ e.sameCase = true ∧
    e.identity check_3f133be2ef77_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f133be2ef77_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f133be2ef77_55.office check_3f133be2ef77_55.remit = .yes :=
  seen_iff check_3f133be2ef77_55 e
example : tests check_3f133be2ef77_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第二条（节选）　常务委员会依据宪法、监督法等法律和本办法,对本级人民政府、人民法院和人民检察院的工作实施监督，促进依法行政、公正司法。
明示公共机构与工作事项核对
-/
def check_29cdf146ee94_2 : Rule :=
  ⟨"常务委员会", "依据宪法、监督法等法律和本办法,对本级人民政府、人民法院和人民检察院的工作实施监督，促进依法行政、公正司法", .responsible⟩
theorem rule_29cdf146ee94_2 (e : Evidence) :
    review check_29cdf146ee94_2 e = finding check_29cdf146ee94_2.role true ↔ e.sameCase = true ∧
    e.identity check_29cdf146ee94_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29cdf146ee94_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29cdf146ee94_2.office check_29cdf146ee94_2.remit = .yes :=
  seen_iff check_29cdf146ee94_2 e
example : tests check_29cdf146ee94_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第五条（节选）　县级以上人民政府环境保护行政主管部门对本行政区域内的大气污染防治实施统一监督管理。
明示公共机构与工作事项核对
-/
def check_3bce4ed058a1_5 : Rule :=
  ⟨"县级以上人民政府环境保护行政主管部门", "对本行政区域内的大气污染防治实施统一监督管理", .responsible⟩
theorem rule_3bce4ed058a1_5 (e : Evidence) :
    review check_3bce4ed058a1_5 e = finding check_3bce4ed058a1_5.role true ↔ e.sameCase = true ∧
    e.identity check_3bce4ed058a1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3bce4ed058a1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3bce4ed058a1_5.office check_3bce4ed058a1_5.remit = .yes :=
  seen_iff check_3bce4ed058a1_5 e
example : tests check_3bce4ed058a1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第七条（节选）　省红十字会在中国红十字会总会和省人民政府指导下，依法开展同香港、澳门红十字会、台湾红十字组织以及各国地方红十字会和红新月会的交流与合作。
明示公共机构与工作事项核对
-/
def check_47495c5b81e5_7 : Rule :=
  ⟨"省红十字会在中国红十字会总会和省人民政府", "指导下，依法开展同香港、澳门红十字会、台湾红十字组织以及各国地方红十字会和红新月会的交流与合作", .responsible⟩
theorem rule_47495c5b81e5_7 (e : Evidence) :
    review check_47495c5b81e5_7 e = finding check_47495c5b81e5_7.role true ↔ e.sameCase = true ∧
    e.identity check_47495c5b81e5_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47495c5b81e5_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47495c5b81e5_7.office check_47495c5b81e5_7.remit = .yes :=
  seen_iff check_47495c5b81e5_7 e
example : tests check_47495c5b81e5_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
