import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第二十条（节选）　城市绿地养护管理责任按照下列规定确定：（一）公园绿地、广场用地、公共管理与公共服务设施用地附属绿地、道路与交通设施用地附属绿地、公用设施用地附属绿地等，由城市园林绿化行政主管部门或者其委托的单位负责；（二）防护绿地、区域绿地、居住用地附属绿地、商业服务业设施用地附属绿地、工业用地附属绿地、物流仓储用地附属绿地，由权属单位或者个人负责；（三）公路、铁路等用地或保护范围内的绿地，由管理单位负责；（四）居住区绿地，实行物业管理的，由业主或者业主委托物业服务企业负责；未实行物业管理的，由所在地街道办事处、镇人民政府负责；（五）社区小街巷、社区公园绿化由所在地街道办事处、镇人民政府确定其养护管理单位。
连续编号分项核对·列举事项的分项归属
-/
def check_61063d1d4b35_20 : Rule :=
  ⟨"城市绿地养护管理责任按照下列规定确定：", .candidate, ["公园绿地、广场用地、公共管理与公共服务设施用地附属绿地、道路与交通设施用地附属绿地、公用设施用地附属绿地等，由城市园林绿化行政主管部门或者其委托的单位负责", "防护绿地、区域绿地、居住用地附属绿地、商业服务业设施用地附属绿地、工业用地附属绿地、物流仓储用地附属绿地，由权属单位或者个人负责", "公路、铁路等用地或保护范围内的绿地，由管理单位负责", "居住区绿地，实行物业管理的，由业主或者业主委托物业服务企业负责；未实行物业管理的，由所在地街道办事处、镇人民政府负责", "社区小街巷、社区公园绿化由所在地街道办事处、镇人民政府确定其养护管理单位"]⟩
theorem rule_61063d1d4b35_20 (e : Evidence) :
    confirmed check_61063d1d4b35_20 e = true ↔ e.sameCase = true ∧ e.common check_61063d1d4b35_20.head = .yes ∧
      (∃ s ∈ check_61063d1d4b35_20.items, matched check_61063d1d4b35_20 e s = true) ∧
      (requiresAll check_61063d1d4b35_20.mode = true → ∀ s ∈ check_61063d1d4b35_20.items, accounted check_61063d1d4b35_20 e s = true) :=
  confirmed_iff check_61063d1d4b35_20 e
set_option maxRecDepth 4096 in
example : tests check_61063d1d4b35_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第二十八条（节选）　邮政管理机构依法履行快递市场监督管理职责，可以采取下列监督检查措施：（一）进入被检查快递企业或者涉嫌发生违法活动的其他场所实施现场检查；（二）向有关单位和个人了解情况；（三）查阅、复制有关文件、资料、凭证、电子数据；（四）经邮政管理机构负责人批准，查封与违法活动有关的场所，扣押用于违法活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的快件开拆检查。
连续编号分项核对·列举事项的分项归属
-/
def check_8b7e3df0e11c_28 : Rule :=
  ⟨"邮政管理机构依法履行快递市场监督管理职责，可以采取下列监督检查措施：", .candidate, ["进入被检查快递企业或者涉嫌发生违法活动的其他场所实施现场检查", "向有关单位和个人了解情况", "查阅、复制有关文件、资料、凭证、电子数据", "经邮政管理机构负责人批准，查封与违法活动有关的场所，扣押用于违法活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的快件开拆检查"]⟩
theorem rule_8b7e3df0e11c_28 (e : Evidence) :
    confirmed check_8b7e3df0e11c_28 e = true ↔ e.sameCase = true ∧ e.common check_8b7e3df0e11c_28.head = .yes ∧
      (∃ s ∈ check_8b7e3df0e11c_28.items, matched check_8b7e3df0e11c_28 e s = true) ∧
      (requiresAll check_8b7e3df0e11c_28.mode = true → ∀ s ∈ check_8b7e3df0e11c_28.items, accounted check_8b7e3df0e11c_28 e s = true) :=
  confirmed_iff check_8b7e3df0e11c_28 e
set_option maxRecDepth 4096 in
example : tests check_8b7e3df0e11c_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第十条（节选）　在维护公共秩序方面，公民应当自觉遵守下列规范：（一）在公共场所着装整洁得体，言行举止文明，不大声喧哗，不使用低俗语言，不争吵谩骂；（二）等候服务依次排队，有序礼让；（三）开展娱乐、健身、商业宣传等活动，应当合理使用场地、音响器材，不影响他人工作和生活；（四）观看电影、演出、比赛、展览等活动，服从现场管理，遵守秩序和礼仪，使用手机等电子设备时控制音量，不影响其他观众；（五）文明就医，尊重医务人员，遵守正常医疗秩序；（六）文明旅游，尊重当地风俗习惯、文化传统，保护生态环境和文物古迹、风景名胜等旅游资源；（七）文明使用、规范停放共享单车，不得故意损坏车辆；（八）妥善处置物品，不从建筑物、构筑物内向外抛掷物品；（九）其他维护公共秩序的文明行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_29ecb65061d1_10 : Rule :=
  ⟨"在维护公共秩序方面，公民应当自觉遵守下列规范：", .duty, ["在公共场所着装整洁得体，言行举止文明，不大声喧哗，不使用低俗语言，不争吵谩骂", "等候服务依次排队，有序礼让", "开展娱乐、健身、商业宣传等活动，应当合理使用场地、音响器材，不影响他人工作和生活", "观看电影、演出、比赛、展览等活动，服从现场管理，遵守秩序和礼仪，使用手机等电子设备时控制音量，不影响其他观众", "文明就医，尊重医务人员，遵守正常医疗秩序", "文明旅游，尊重当地风俗习惯、文化传统，保护生态环境和文物古迹、风景名胜等旅游资源", "文明使用、规范停放共享单车，不得故意损坏车辆", "妥善处置物品，不从建筑物、构筑物内向外抛掷物品", "其他维护公共秩序的文明行为规范"]⟩
theorem rule_29ecb65061d1_10 (e : Evidence) :
    confirmed check_29ecb65061d1_10 e = true ↔ e.sameCase = true ∧ e.common check_29ecb65061d1_10.head = .yes ∧
      (∃ s ∈ check_29ecb65061d1_10.items, matched check_29ecb65061d1_10 e s = true) ∧
      (requiresAll check_29ecb65061d1_10.mode = true → ∀ s ∈ check_29ecb65061d1_10.items, accounted check_29ecb65061d1_10 e s = true) :=
  confirmed_iff check_29ecb65061d1_10 e
set_option maxRecDepth 4096 in
example : tests check_29ecb65061d1_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第九条（节选）　市、县级人民政府应当优先推进下列机构、场所的无障碍设施改造：（一）特殊教育、康复、社会福利等机构；（二）国家机关的公共服务场所；（三）文化、教育、体育、医疗卫生等单位的公共服务场所；（四）交通运输、金融、邮政、商业、旅游等公共服务场所；（五）公园、绿地、广场等公共休闲场所；（六）城市公共厕所。
连续编号分项核对·列举事项的分项归属
-/
def check_6d97ed1f1c34_9 : Rule :=
  ⟨"市、县级人民政府应当优先推进下列机构、场所的无障碍设施改造：", .candidate, ["特殊教育、康复、社会福利等机构", "国家机关的公共服务场所", "文化、教育、体育、医疗卫生等单位的公共服务场所", "交通运输、金融、邮政、商业、旅游等公共服务场所", "公园、绿地、广场等公共休闲场所", "城市公共厕所"]⟩
theorem rule_6d97ed1f1c34_9 (e : Evidence) :
    confirmed check_6d97ed1f1c34_9 e = true ↔ e.sameCase = true ∧ e.common check_6d97ed1f1c34_9.head = .yes ∧
      (∃ s ∈ check_6d97ed1f1c34_9.items, matched check_6d97ed1f1c34_9 e s = true) ∧
      (requiresAll check_6d97ed1f1c34_9.mode = true → ∀ s ∈ check_6d97ed1f1c34_9.items, accounted check_6d97ed1f1c34_9 e s = true) :=
  confirmed_iff check_6d97ed1f1c34_9 e
set_option maxRecDepth 4096 in
example : tests check_6d97ed1f1c34_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第十二条（节选）　蔚县历史文化名城的保护对象包括：（一）由古城、东关、西关、南关共同构成的“一城三关”的格局；（二）财神庙历史文化街区、鼓楼后街历史文化街区、公道巷历史文化街区三个历史文化街区，箭道巷传统风貌街区、珠市巷传统风貌街区；（三）保持复建的衙署、现存的寺庙和其他公共建筑的空间关系，延续历史城区不循礼制的布局形式；（四）历史街巷的肌理网络和空间尺度。
连续编号分项核对·列举事项的分项归属
-/
def check_87f7cfd59687_12 : Rule :=
  ⟨"蔚县历史文化名城的保护对象包括：", .candidate, ["由古城、东关、西关、南关共同构成的“一城三关”的格局", "财神庙历史文化街区、鼓楼后街历史文化街区、公道巷历史文化街区三个历史文化街区，箭道巷传统风貌街区、珠市巷传统风貌街区", "保持复建的衙署、现存的寺庙和其他公共建筑的空间关系，延续历史城区不循礼制的布局形式", "历史街巷的肌理网络和空间尺度"]⟩
theorem rule_87f7cfd59687_12 (e : Evidence) :
    confirmed check_87f7cfd59687_12 e = true ↔ e.sameCase = true ∧ e.common check_87f7cfd59687_12.head = .yes ∧
      (∃ s ∈ check_87f7cfd59687_12.items, matched check_87f7cfd59687_12 e s = true) ∧
      (requiresAll check_87f7cfd59687_12.mode = true → ∀ s ∈ check_87f7cfd59687_12.items, accounted check_87f7cfd59687_12 e s = true) :=
  confirmed_iff check_87f7cfd59687_12 e
set_option maxRecDepth 4096 in
example : tests check_87f7cfd59687_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
