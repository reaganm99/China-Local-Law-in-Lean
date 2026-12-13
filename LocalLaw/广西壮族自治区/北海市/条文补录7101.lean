import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第一条（节选）　为了规范农贸市场的建设和管理，维护市场开办者、经营者与消费者的合法权益，促进农贸市场健康发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ceda34ac6d6_1 : Rule :=
  ⟨"规范农贸市场的建设和管理", "维护市场开办者、经营者与消费者的合法权益", ["促进农贸市场健康发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1ceda34ac6d6_1 (e : Evidence) :
    review check_1ceda34ac6d6_1 e = .allSupported ↔ aligned check_1ceda34ac6d6_1 e :=
  allSupported_iff check_1ceda34ac6d6_1 e
example : tests check_1ceda34ac6d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第一条（节选）　为了加强对合浦汉墓群的保护和合理利用，继承中华民族优秀历史文化遗产，弘扬海上丝绸之路精神，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《广西壮族自治区文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8db319d20e08_1 : Rule :=
  ⟨"加强对合浦汉墓群的保护和合理利用", "继承中华民族优秀历史文化遗产", ["弘扬海上丝绸之路精神"], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《广西壮族自治区文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8db319d20e08_1 (e : Evidence) :
    review check_8db319d20e08_1 e = .allSupported ↔ aligned check_8db319d20e08_1 e :=
  allSupported_iff check_8db319d20e08_1 e
example : tests check_8db319d20e08_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造和维护整洁、优美、文明的城市环境，根据《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a2c3b94b74e_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造和维护整洁、优美、文明的城市环境", [], (some "根据《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1a2c3b94b74e_1 (e : Evidence) :
    review check_1a2c3b94b74e_1 e = .allSupported ↔ aligned check_1a2c3b94b74e_1 e :=
  allSupported_iff check_1a2c3b94b74e_1 e
example : tests check_1a2c3b94b74e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善城市生态环境，建设生态园林城市，满足人民群众日益增长的优美生态环境需要，根据国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5beb8b9688e2_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "保护和改善城市生态环境", ["建设生态园林城市", "满足人民群众日益增长的优美生态环境需要"], (some "根据国务院《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5beb8b9688e2_1 (e : Evidence) :
    review check_5beb8b9688e2_1 e = .allSupported ↔ aligned check_5beb8b9688e2_1 e :=
  allSupported_iff check_5beb8b9688e2_1 e
example : tests check_5beb8b9688e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第一条（节选）　为了规范民宿经营管理，保障经营者与消费者的合法权益，促进民宿业持续健康发展，根据《中华人民共和国旅游法》和其他相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_81b656b923e3_1 : Rule :=
  ⟨"规范民宿经营管理", "保障经营者与消费者的合法权益", ["促进民宿业持续健康发展"], (some "根据《中华人民共和国旅游法》和其他相关法律、法规"), (some "结合本市实际")⟩
theorem rule_81b656b923e3_1 (e : Evidence) :
    review check_81b656b923e3_1 e = .allSupported ↔ aligned check_81b656b923e3_1 e :=
  allSupported_iff check_81b656b923e3_1 e
example : tests check_81b656b923e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第一条（节选）　为了保护涠洲岛生态环境，规范涠洲岛开发利用和管理，根据《中华人民共和国海岛保护法》《中华人民共和国环境保护法》《中华人民共和国海洋环境保护法》《中华人民共和国自然保护区条例》等法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3bf2095b7ad_1 : Rule :=
  ⟨"保护涠洲岛生态环境", "规范涠洲岛开发利用和管理", [], (some "根据《中华人民共和国海岛保护法》《中华人民共和国环境保护法》《中华人民共和国海洋环境保护法》《中华人民共和国自然保护区条例》等法律、法规"), (some "结合实际")⟩
theorem rule_f3bf2095b7ad_1 (e : Evidence) :
    review check_f3bf2095b7ad_1 e = .allSupported ↔ aligned check_f3bf2095b7ad_1 e :=
  allSupported_iff check_f3bf2095b7ad_1 e
example : tests check_f3bf2095b7ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第一条（节选）　为了加强矿产资源的勘查、开发利用和保护工作，推进绿色矿山建设，促进矿业可持续发展，保护地质环境，根据《中华人民共和国矿产资源法》《中华人民共和国环境保护法》《广西壮族自治区矿产资源管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_acc68d3d4573_1 : Rule :=
  ⟨"加强矿产资源的勘查、开发利用和保护工作", "推进绿色矿山建设", ["促进矿业可持续发展", "保护地质环境"], (some "根据《中华人民共和国矿产资源法》《中华人民共和国环境保护法》《广西壮族自治区矿产资源管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_acc68d3d4573_1 (e : Evidence) :
    review check_acc68d3d4573_1 e = .allSupported ↔ aligned check_acc68d3d4573_1 e :=
  allSupported_iff check_acc68d3d4573_1 e
example : tests check_acc68d3d4573_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量和效率，发挥立法的引领和推动作用，全面推进法治北海建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_321b9ca12ad7_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量和效率", ["发挥立法的引领和推动作用", "全面推进法治北海建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_321b9ca12ad7_1 (e : Evidence) :
    review check_321b9ca12ad7_1 e = .allSupported ↔ aligned check_321b9ca12ad7_1 e :=
  allSupported_iff check_321b9ca12ad7_1 e
example : tests check_321b9ca12ad7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第一条（节选）　为了规范网格化服务管理工作，构建共建共治共享的社会治理格局，推进市域基层治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd1c3c02e585_1 : Rule :=
  ⟨"规范网格化服务管理工作", "构建共建共治共享的社会治理格局", ["推进市域基层治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bd1c3c02e585_1 (e : Evidence) :
    review check_bd1c3c02e585_1 e = .allSupported ↔ aligned check_bd1c3c02e585_1 e :=
  allSupported_iff check_bd1c3c02e585_1 e
example : tests check_bd1c3c02e585_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第一条（节选）　为了加强北海市重点历史文化街区的保护、管理和利用，继承和弘扬历史文化，促进城市建设与历史文化协调发展，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ac48433caf4_1 : Rule :=
  ⟨"加强北海市重点历史文化街区的保护、管理和利用", "继承和弘扬历史文化", ["促进城市建设与历史文化协调发展"], (some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8ac48433caf4_1 (e : Evidence) :
    review check_8ac48433caf4_1 e = .allSupported ↔ aligned check_8ac48433caf4_1 e :=
  allSupported_iff check_8ac48433caf4_1 e
example : tests check_8ac48433caf4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第一条（节选）　为了加强非物质文化遗产的保护工作，传承优秀传统文化，根据《中华人民共和国非物质文化遗产法》《广西壮族自治区非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_167d3175d0d2_1 : Rule :=
  ⟨"加强非物质文化遗产的保护工作", "传承优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》《广西壮族自治区非物质文化遗产保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_167d3175d0d2_1 (e : Evidence) :
    review check_167d3175d0d2_1 e = .allSupported ↔ aligned check_167d3175d0d2_1 e :=
  allSupported_iff check_167d3175d0d2_1 e
example : tests check_167d3175d0d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
