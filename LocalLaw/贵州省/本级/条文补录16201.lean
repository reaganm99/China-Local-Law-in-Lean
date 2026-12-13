import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第四十四条（节选）　施工单位负责对项目建设中环境保护和水土保持措施的落实，防止因施工建设引发安全隐患和地质灾害等危险。
分句明示机构与承办事项
-/
def check_847767d81c15_44 : Rule :=
  ⟨"施工单位", "负责对项目建设中环境保护和水土保持措施的落实，防止因施工建设引发安全隐患和地质灾害等危险", .responsible⟩
theorem rule_847767d81c15_44 (e : Evidence) :
    review check_847767d81c15_44 e = finding check_847767d81c15_44.role true ↔ e.sameCase = true ∧
    e.identity check_847767d81c15_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_847767d81c15_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_847767d81c15_44.office check_847767d81c15_44.remit = .yes :=
  seen_iff check_847767d81c15_44 e
example : tests check_847767d81c15_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第二十一条（节选）　省气象主管机构按照政府采购的有关规定统一组织采购。
分句明示机构与承办事项
-/
def check_ee558237ce8d_21 : Rule :=
  ⟨"省气象主管机构", "按照政府采购的有关规定统一组织采购", .responsible⟩
theorem rule_ee558237ce8d_21 (e : Evidence) :
    review check_ee558237ce8d_21 e = finding check_ee558237ce8d_21.role true ↔ e.sameCase = true ∧
    e.identity check_ee558237ce8d_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee558237ce8d_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee558237ce8d_21.office check_ee558237ce8d_21.remit = .yes :=
  seen_iff check_ee558237ce8d_21 e
example : tests check_ee558237ce8d_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第十条（节选）　公证机构办理货币、物品、有价证券提存业务。
分句明示机构与承办事项
-/
def check_a9b8c7ab3dbf_10 : Rule :=
  ⟨"公证机构", "办理货币、物品、有价证券提存业务", .responsible⟩
theorem rule_a9b8c7ab3dbf_10 (e : Evidence) :
    review check_a9b8c7ab3dbf_10 e = finding check_a9b8c7ab3dbf_10.role true ↔ e.sameCase = true ∧
    e.identity check_a9b8c7ab3dbf_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a9b8c7ab3dbf_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a9b8c7ab3dbf_10.office check_a9b8c7ab3dbf_10.remit = .yes :=
  seen_iff check_a9b8c7ab3dbf_10 e
example : tests check_a9b8c7ab3dbf_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第二十六条（节选）　农业技术推广机构开展技术推广和有偿技术服务所需配套的化肥、农药、农膜（含地膜）等农业生产资料，按照国家有关规定办理。
分句明示机构与承办事项
-/
def check_84fb2e1917f4_26 : Rule :=
  ⟨"农业技术推广机构", "开展技术推广和有偿技术服务所需配套的化肥、农药、农膜（含地膜）等农业生产资料，按照国家有关规定办理", .responsible⟩
theorem rule_84fb2e1917f4_26 (e : Evidence) :
    review check_84fb2e1917f4_26 e = finding check_84fb2e1917f4_26.role true ↔ e.sameCase = true ∧
    e.identity check_84fb2e1917f4_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84fb2e1917f4_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84fb2e1917f4_26.office check_84fb2e1917f4_26.remit = .yes :=
  seen_iff check_84fb2e1917f4_26 e
example : tests check_84fb2e1917f4_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第十一条（节选）　生产经营单位的工会依法组织职工参加本单位安全生产工作的民主管理和民主监督，督促本单位认真执行安全生产法律、法规和政策，对本单位安全生产存在的问题提出建议、批评和意见，维护职工在安全生产方面的合法权益。
分句明示机构与承办事项
-/
def check_440172a91365_11 : Rule :=
  ⟨"生产经营单位的工会", "依法组织职工参加本单位安全生产工作的民主管理和民主监督，督促本单位认真执行安全生产法律、法规和政策，对本单位安全生产存在的问题提出建议、批评和意见，维护职工在安全生产方面的合法权益", .responsible⟩
theorem rule_440172a91365_11 (e : Evidence) :
    review check_440172a91365_11 e = finding check_440172a91365_11.role true ↔ e.sameCase = true ∧
    e.identity check_440172a91365_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_440172a91365_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_440172a91365_11.office check_440172a91365_11.remit = .yes :=
  seen_iff check_440172a91365_11 e
example : tests check_440172a91365_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第六条（节选）　村民委员会协助乡、民族乡、镇的人民政府开展工作。
分句明示机构与承办事项
-/
def check_9c33de8baf07_6 : Rule :=
  ⟨"村民委员会", "协助乡、民族乡、镇的人民政府开展工作", .responsible⟩
theorem rule_9c33de8baf07_6 (e : Evidence) :
    review check_9c33de8baf07_6 e = finding check_9c33de8baf07_6.role true ↔ e.sameCase = true ∧
    e.identity check_9c33de8baf07_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c33de8baf07_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c33de8baf07_6.office check_9c33de8baf07_6.remit = .yes :=
  seen_iff check_9c33de8baf07_6 e
example : tests check_9c33de8baf07_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第八条（节选）　消防行业协会依照法律、法规和协会章程，开展消防学术交流和消防宣传教育，加强消防行业自律管理。
分句明示机构与承办事项
-/
def check_662daf1c56b6_8 : Rule :=
  ⟨"消防行业协会", "依照法律、法规和协会章程，开展消防学术交流和消防宣传教育，加强消防行业自律管理", .responsible⟩
theorem rule_662daf1c56b6_8 (e : Evidence) :
    review check_662daf1c56b6_8 e = finding check_662daf1c56b6_8.role true ↔ e.sameCase = true ∧
    e.identity check_662daf1c56b6_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_662daf1c56b6_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_662daf1c56b6_8.office check_662daf1c56b6_8.remit = .yes :=
  seen_iff check_662daf1c56b6_8 e
example : tests check_662daf1c56b6_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第四条（节选）　县级以上人民政府领导本行政区域内的献血工作，负责制定献血计划，保障献血工作经费，统一规划并负责组织、协调有关部门共同做好献血工作。
分句明示机构与承办事项
-/
def check_fc22918bcd9f_4 : Rule :=
  ⟨"县级以上人民政府", "领导本行政区域内的献血工作，负责制定献血计划，保障献血工作经费，统一规划并负责组织、协调有关部门共同做好献血工作", .responsible⟩
theorem rule_fc22918bcd9f_4 (e : Evidence) :
    review check_fc22918bcd9f_4 e = finding check_fc22918bcd9f_4.role true ↔ e.sameCase = true ∧
    e.identity check_fc22918bcd9f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc22918bcd9f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc22918bcd9f_4.office check_fc22918bcd9f_4.remit = .yes :=
  seen_iff check_fc22918bcd9f_4 e
example : tests check_fc22918bcd9f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第三十九条（节选）　县级以上人民政府生态文明建设机构统筹实施生态文明建设规划，制定生态文明建设年度行动计划，推进生态文明建设，做好生态文明建设工作的组织协调、任务分解、督促检查、评估考核工作。
分句明示机构与承办事项
-/
def check_7dcdcdea39ef_39 : Rule :=
  ⟨"县级以上人民政府生态文明建设机构", "统筹实施生态文明建设规划，制定生态文明建设年度行动计划，推进生态文明建设，做好生态文明建设工作的组织协调、任务分解、督促检查、评估考核工作", .responsible⟩
theorem rule_7dcdcdea39ef_39 (e : Evidence) :
    review check_7dcdcdea39ef_39 e = finding check_7dcdcdea39ef_39.role true ↔ e.sameCase = true ∧
    e.identity check_7dcdcdea39ef_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7dcdcdea39ef_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7dcdcdea39ef_39.office check_7dcdcdea39ef_39.remit = .yes :=
  seen_iff check_7dcdcdea39ef_39 e
example : tests check_7dcdcdea39ef_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第九条（节选）　各级人民政府及其有关部门、人民法院、人民检察院、人民团体、企业事业单位、行业协会、村（居）民委员会和其他组织建立健全信息共享、部门会商、联动协作等矛盾纠纷多元化解机制，形成矛盾纠纷多元化解合力，依法及时妥善处置，防止矛盾纠纷扩大或者激化。
分句明示机构与承办事项
-/
def check_5c30ecbae853_9 : Rule :=
  ⟨"各级人民政府及其有关部门、人民法院、人民检察院、人民团体、企业事业单位、行业协会、村（居）民委员会和其他组织", "建立健全信息共享、部门会商、联动协作等矛盾纠纷多元化解机制，形成矛盾纠纷多元化解合力，依法及时妥善处置，防止矛盾纠纷扩大或者激化", .responsible⟩
theorem rule_5c30ecbae853_9 (e : Evidence) :
    review check_5c30ecbae853_9 e = finding check_5c30ecbae853_9.role true ↔ e.sameCase = true ∧
    e.identity check_5c30ecbae853_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c30ecbae853_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c30ecbae853_9.office check_5c30ecbae853_9.remit = .yes :=
  seen_iff check_5c30ecbae853_9 e
example : tests check_5c30ecbae853_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第三十九条（节选）　财政部门根据实际运行情况，核定公立精神卫生专科医院人员经费财政补助比例。
分句明示机构与承办事项
-/
def check_5022c4c628c6_39 : Rule :=
  ⟨"财政部门", "根据实际运行情况，核定公立精神卫生专科医院人员经费财政补助比例", .responsible⟩
theorem rule_5022c4c628c6_39 (e : Evidence) :
    review check_5022c4c628c6_39 e = finding check_5022c4c628c6_39.role true ↔ e.sameCase = true ∧
    e.identity check_5022c4c628c6_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5022c4c628c6_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5022c4c628c6_39.office check_5022c4c628c6_39.remit = .yes :=
  seen_iff check_5022c4c628c6_39 e
example : tests check_5022c4c628c6_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第四十九条（节选）　公安机关交通管理部门根据当事人的行为对交通事故所起的作用以及过错程度，确定当事人的责任。
分句明示机构与承办事项
-/
def check_38af5d638033_49 : Rule :=
  ⟨"公安机关交通管理部门", "根据当事人的行为对交通事故所起的作用以及过错程度，确定当事人的责任", .responsible⟩
theorem rule_38af5d638033_49 (e : Evidence) :
    review check_38af5d638033_49 e = finding check_38af5d638033_49.role true ↔ e.sameCase = true ∧
    e.identity check_38af5d638033_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_38af5d638033_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_38af5d638033_49.office check_38af5d638033_49.remit = .yes :=
  seen_iff check_38af5d638033_49 e
example : tests check_38af5d638033_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
