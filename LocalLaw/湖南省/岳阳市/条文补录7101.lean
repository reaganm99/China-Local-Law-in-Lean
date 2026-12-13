import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第一条（节选）　为了加强岳阳历史文化名城的保护与管理，继承和弘扬优秀历史文化，促进经济与社会文化协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6327cbbf263b_1 : Rule :=
  ⟨"加强岳阳历史文化名城的保护与管理", "继承和弘扬优秀历史文化", ["促进经济与社会文化协调发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6327cbbf263b_1 (e : Evidence) :
    review check_6327cbbf263b_1 e = .allSupported ↔ aligned check_6327cbbf263b_1 e :=
  allSupported_iff check_6327cbbf263b_1 e
example : tests check_6327cbbf263b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第一条（节选）　为了加强湖南东洞庭湖国家级自然保护区的保护和管理，改善自然生态系统，促进经济和社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国野生动物保护法》《中华人民共和国自然保护区条例》等法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c24c17b7428_1 : Rule :=
  ⟨"加强湖南东洞庭湖国家级自然保护区的保护和管理", "改善自然生态系统", ["促进经济和社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国野生动物保护法》《中华人民共和国自然保护区条例》等法律、法规"), (some "结合实际")⟩
theorem rule_6c24c17b7428_1 (e : Evidence) :
    review check_6c24c17b7428_1 e = .allSupported ↔ aligned check_6c24c17b7428_1 e :=
  allSupported_iff check_6c24c17b7428_1 e
example : tests check_6c24c17b7428_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，维护社会主义法制的统一，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0cdb35d78054_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["维护社会主义法制的统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_0cdb35d78054_1 (e : Evidence) :
    review check_0cdb35d78054_1 e = .allSupported ↔ aligned check_0cdb35d78054_1 e :=
  allSupported_iff check_0cdb35d78054_1 e
example : tests check_0cdb35d78054_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护业主和物业服务人的合法权益，根据《中华人民共和国民法典》、国务院《物业管理条例》《湖南省物业管理条例》等相关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a526aa6d5d14_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护业主和物业服务人的合法权益", [], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》《湖南省物业管理条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_a526aa6d5d14_1 (e : Evidence) :
    review check_a526aa6d5d14_1 e = .allSupported ↔ aligned check_a526aa6d5d14_1 e :=
  allSupported_iff check_a526aa6d5d14_1 e
example : tests check_a526aa6d5d14_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第一条（节选）　为了加强城市地下管线管理，合理利用地下空间，保障城市地下管线有序建设和安全运行，根据《中华人民共和国城乡规划法》、《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和《城市道路管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e4fb5724ef6_1 : Rule :=
  ⟨"加强城市地下管线管理", "合理利用地下空间", ["保障城市地下管线有序建设和安全运行"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和《城市道路管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3e4fb5724ef6_1 (e : Evidence) :
    review check_3e4fb5724ef6_1 e = .allSupported ↔ aligned check_3e4fb5724ef6_1 e :=
  allSupported_iff check_3e4fb5724ef6_1 e
example : tests check_3e4fb5724ef6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第一条（节选）　为了防止侵占、破坏山体水体，保护生态环境和自然景观，创造良好的人居环境，促进城市可持续发展，根据《中华人民共和国城乡规划法》《中华人民共和国森林法》《中华人民共和国水法》《中华人民共和国水土保持法》等法律和其他法规，制定本条例。
并列立法目的与制定依据
-/
def check_0a46cba3cfdc_1 : Rule :=
  ⟨"防止侵占、破坏山体水体", "保护生态环境和自然景观", ["创造良好的人居环境", "促进城市可持续发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国森林法》《中华人民共和国水法》《中华人民共和国水土保持法》等法律和其他法规"), none⟩
theorem rule_0a46cba3cfdc_1 (e : Evidence) :
    review check_0a46cba3cfdc_1 e = .allSupported ↔ aligned check_0a46cba3cfdc_1 e :=
  allSupported_iff check_0a46cba3cfdc_1 e
example : tests check_0a46cba3cfdc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，促进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《湖南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0aa6eda68f80_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "促进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《湖南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0aa6eda68f80_1 (e : Evidence) :
    review check_0aa6eda68f80_1 e = .allSupported ↔ aligned check_0aa6eda68f80_1 e :=
  allSupported_iff check_0aa6eda68f80_1 e
example : tests check_0aa6eda68f80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第一条（节选）　为了加强本市机动车停车治理，规范停车设施建设，合理引导停车需求，严格规范停车秩序，改善停车环境与道路通行状况，促进城市综合交通体系协调发展，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_32942594e3c1_1 : Rule :=
  ⟨"加强本市机动车停车治理", "规范停车设施建设", ["合理引导停车需求", "严格规范停车秩序", "改善停车环境与道路通行状况", "促进城市综合交通体系协调发展"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_32942594e3c1_1 (e : Evidence) :
    review check_32942594e3c1_1 e = .allSupported ↔ aligned check_32942594e3c1_1 e :=
  allSupported_iff check_32942594e3c1_1 e
example : tests check_32942594e3c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《岳阳市樟树港辣椒保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c
原文节选
第一条（节选）　为了保护和发展樟树港辣椒特色农产品，提升品牌价值，促进产业高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fffe3d2c5382_1 : Rule :=
  ⟨"保护和发展樟树港辣椒特色农产品", "提升品牌价值", ["促进产业高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_fffe3d2c5382_1 (e : Evidence) :
    review check_fffe3d2c5382_1 e = .allSupported ↔ aligned check_fffe3d2c5382_1 e :=
  allSupported_iff check_fffe3d2c5382_1 e
example : tests check_fffe3d2c5382_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第一条（节选）　为了加强铁山水库饮用水水源保护，防治水体污染，保障饮用水水源安全，根据《中华人民共和国水污染防治法》《中华人民共和国水法》《湖南省饮用水水源保护条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_827314f744c9_1 : Rule :=
  ⟨"加强铁山水库饮用水水源保护", "防治水体污染", ["保障饮用水水源安全"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》《湖南省饮用水水源保护条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_827314f744c9_1 (e : Evidence) :
    review check_827314f744c9_1 e = .allSupported ↔ aligned check_827314f744c9_1 e :=
  allSupported_iff check_827314f744c9_1 e
example : tests check_827314f744c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
