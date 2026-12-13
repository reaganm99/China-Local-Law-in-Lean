import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第五十条（节选）　县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_a29e12877af3_50 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_a29e12877af3_50 (e : Evidence) :
    review check_a29e12877af3_50 e = finding check_a29e12877af3_50.role true ↔ e.sameCase = true ∧
    e.identity check_a29e12877af3_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a29e12877af3_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a29e12877af3_50.office check_a29e12877af3_50.remit = .yes :=
  seen_iff check_a29e12877af3_50 e
example : tests check_a29e12877af3_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第四十四条（节选）　县级以上人民政府根据当地实际情况确定的负责水土保持工作的机构，行使本办法规定的水行政主管部门水土保持工作的职责。
明示公共机构与工作事项核对
-/
def check_9635c3aa9001_44 : Rule :=
  ⟨"县级以上人民政府", "根据当地实际情况确定的负责水土保持工作的机构，行使本办法规定的水行政主管部门水土保持工作的职责", .responsible⟩
theorem rule_9635c3aa9001_44 (e : Evidence) :
    review check_9635c3aa9001_44 e = finding check_9635c3aa9001_44.role true ↔ e.sameCase = true ∧
    e.identity check_9635c3aa9001_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9635c3aa9001_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9635c3aa9001_44.office check_9635c3aa9001_44.remit = .yes :=
  seen_iff check_9635c3aa9001_44 e
example : tests check_9635c3aa9001_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第二十四条（节选）　县级以上人民政府煤炭管理部门和有关部门依法对煤矿企业、煤炭经营企业执行煤炭法律、法规的情况进行监督检查。
明示公共机构与工作事项核对
-/
def check_837e4969f6ce_24 : Rule :=
  ⟨"县级以上人民政府煤炭管理部门和有关部门", "依法对煤矿企业、煤炭经营企业执行煤炭法律、法规的情况进行监督检查", .responsible⟩
theorem rule_837e4969f6ce_24 (e : Evidence) :
    review check_837e4969f6ce_24 e = finding check_837e4969f6ce_24.role true ↔ e.sameCase = true ∧
    e.identity check_837e4969f6ce_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_837e4969f6ce_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_837e4969f6ce_24.office check_837e4969f6ce_24.remit = .yes :=
  seen_iff check_837e4969f6ce_24 e
example : tests check_837e4969f6ce_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第三十六条（节选）　县级以上人民政府根据经济社会发展和市场需求，制定并实施职业能力开发计划，依法发展职业教育，鼓励开展职业培训，促进劳动者提高职业技能，增强就业能力和创业能力。
明示公共机构与工作事项核对
-/
def check_57e3d3b5b0ff_36 : Rule :=
  ⟨"县级以上人民政府", "根据经济社会发展和市场需求，制定并实施职业能力开发计划，依法发展职业教育，鼓励开展职业培训，促进劳动者提高职业技能，增强就业能力和创业能力", .responsible⟩
theorem rule_57e3d3b5b0ff_36 (e : Evidence) :
    review check_57e3d3b5b0ff_36 e = finding check_57e3d3b5b0ff_36.role true ↔ e.sameCase = true ∧
    e.identity check_57e3d3b5b0ff_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57e3d3b5b0ff_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57e3d3b5b0ff_36.office check_57e3d3b5b0ff_36.remit = .yes :=
  seen_iff check_57e3d3b5b0ff_36 e
example : tests check_57e3d3b5b0ff_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第三十七条（节选）　县级以上人民政府及有关部门鼓励、指导职业院校、职业技能培训机构根据人力资源市场需求，合理调整培养方向、设置培训科目，为其提高职业教育和培训质量，提供信息支持等服务。
明示公共机构与工作事项核对
-/
def check_57e3d3b5b0ff_37 : Rule :=
  ⟨"县级以上人民政府及有关部门", "鼓励、指导职业院校、职业技能培训机构根据人力资源市场需求，合理调整培养方向、设置培训科目，为其提高职业教育和培训质量，提供信息支持等服务", .responsible⟩
theorem rule_57e3d3b5b0ff_37 (e : Evidence) :
    review check_57e3d3b5b0ff_37 e = finding check_57e3d3b5b0ff_37.role true ↔ e.sameCase = true ∧
    e.identity check_57e3d3b5b0ff_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57e3d3b5b0ff_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57e3d3b5b0ff_37.office check_57e3d3b5b0ff_37.remit = .yes :=
  seen_iff check_57e3d3b5b0ff_37 e
example : tests check_57e3d3b5b0ff_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第二十条（节选）　价格主管部门依法行使价格监督检查和处理价格违法行为的职权，对本级人民政府有关主管部门及下级人民政府和生产经营者执行价格法律、法规和国家有关规定进行监督检查。
明示公共机构与工作事项核对
-/
def check_c771d5297f5d_20 : Rule :=
  ⟨"价格主管部门", "依法行使价格监督检查和处理价格违法行为的职权，对本级人民政府有关主管部门及下级人民政府和生产经营者执行价格法律、法规和国家有关规定进行监督检查", .responsible⟩
theorem rule_c771d5297f5d_20 (e : Evidence) :
    review check_c771d5297f5d_20 e = finding check_c771d5297f5d_20.role true ↔ e.sameCase = true ∧
    e.identity check_c771d5297f5d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c771d5297f5d_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c771d5297f5d_20.office check_c771d5297f5d_20.remit = .yes :=
  seen_iff check_c771d5297f5d_20 e
example : tests check_c771d5297f5d_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第四十条（节选）　省人民政府林业等部门对取得新品种权或者选育的林木良种通过省级以上审定、生产的林木种子获得地理标志产品保护的单位和个人给予补助。
明示公共机构与工作事项核对
-/
def check_061885a49bbc_40 : Rule :=
  ⟨"省人民政府林业等部门", "对取得新品种权或者选育的林木良种通过省级以上审定、生产的林木种子获得地理标志产品保护的单位和个人给予补助", .responsible⟩
theorem rule_061885a49bbc_40 (e : Evidence) :
    review check_061885a49bbc_40 e = finding check_061885a49bbc_40.role true ↔ e.sameCase = true ∧
    e.identity check_061885a49bbc_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_061885a49bbc_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_061885a49bbc_40.office check_061885a49bbc_40.remit = .yes :=
  seen_iff check_061885a49bbc_40 e
example : tests check_061885a49bbc_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第六十三条（节选）　县级以上人民政府根据本地实际情况确定的负责水路交通工作的部门，行使本条例规定的交通运输主管部门水路交通管理工作的职责。
明示公共机构与工作事项核对
-/
def check_44737141bb83_63 : Rule :=
  ⟨"县级以上人民政府", "根据本地实际情况确定的负责水路交通工作的部门，行使本条例规定的交通运输主管部门水路交通管理工作的职责", .responsible⟩
theorem rule_44737141bb83_63 (e : Evidence) :
    review check_44737141bb83_63 e = finding check_44737141bb83_63.role true ↔ e.sameCase = true ∧
    e.identity check_44737141bb83_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_44737141bb83_63.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_44737141bb83_63.office check_44737141bb83_63.remit = .yes :=
  seen_iff check_44737141bb83_63 e
example : tests check_44737141bb83_63 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第十一条（节选）　省人民政府及有关部门加强与其他省、自治区、直辖市在突发事件应对领域的交流合作、协同联动，开展突发事件信息共享、人才交流培训、预警通报和应急处置联动等工作。
明示公共机构与工作事项核对
-/
def check_1732def05704_11 : Rule :=
  ⟨"省人民政府及有关部门", "加强与其他省、自治区、直辖市在突发事件应对领域的交流合作、协同联动，开展突发事件信息共享、人才交流培训、预警通报和应急处置联动等工作", .responsible⟩
theorem rule_1732def05704_11 (e : Evidence) :
    review check_1732def05704_11 e = finding check_1732def05704_11.role true ↔ e.sameCase = true ∧
    e.identity check_1732def05704_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1732def05704_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1732def05704_11.office check_1732def05704_11.remit = .yes :=
  seen_iff check_1732def05704_11 e
example : tests check_1732def05704_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第三十二条（节选）　县级以上人民政府依法对设立在本行政区域内实行垂直管理或者实行双重领导并且以上级部门领导为主的行政执法机关遵守和执行法律和政策情况进行监督，将发现的问题及时告知其上一级主管部门。
明示公共机构与工作事项核对
-/
def check_a6f93a69e05a_32 : Rule :=
  ⟨"县级以上人民政府", "依法对设立在本行政区域内实行垂直管理或者实行双重领导并且以上级部门领导为主的行政执法机关遵守和执行法律和政策情况进行监督，将发现的问题及时告知其上一级主管部门", .responsible⟩
theorem rule_a6f93a69e05a_32 (e : Evidence) :
    review check_a6f93a69e05a_32 e = finding check_a6f93a69e05a_32.role true ↔ e.sameCase = true ∧
    e.identity check_a6f93a69e05a_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a6f93a69e05a_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a6f93a69e05a_32.office check_a6f93a69e05a_32.remit = .yes :=
  seen_iff check_a6f93a69e05a_32 e
example : tests check_a6f93a69e05a_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第四十条（节选）　县级以上人民政府根据本地实际情况确定的负责船舶污染防治工作的部门，行使本条例规定的交通运输主管部门船舶污染防治工作的职责。
明示公共机构与工作事项核对
-/
def check_9105903affcf_40 : Rule :=
  ⟨"县级以上人民政府", "根据本地实际情况确定的负责船舶污染防治工作的部门，行使本条例规定的交通运输主管部门船舶污染防治工作的职责", .responsible⟩
theorem rule_9105903affcf_40 (e : Evidence) :
    review check_9105903affcf_40 e = finding check_9105903affcf_40.role true ↔ e.sameCase = true ∧
    e.identity check_9105903affcf_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9105903affcf_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9105903affcf_40.office check_9105903affcf_40.remit = .yes :=
  seen_iff check_9105903affcf_40 e
example : tests check_9105903affcf_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
