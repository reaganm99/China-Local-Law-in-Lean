import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第一条（节选）　为了加强对揭阳古城的保护、管理和利用，传承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》《广东省城乡规划条例》等法律、法规，结合揭阳古城保护的实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_be9b879c95b4_1 : Rule :=
  ⟨"加强对揭阳古城的保护、管理和利用", "传承和弘扬优秀历史文化", [], (some "根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》《广东省城乡规划条例》等法律、法规"), (some "结合揭阳古城保护的实际情况")⟩
theorem rule_be9b879c95b4_1 (e : Evidence) :
    review check_be9b879c95b4_1 e = .allSupported ↔ aligned check_be9b879c95b4_1 e :=
  allSupported_iff check_be9b879c95b4_1 e
example : tests check_be9b879c95b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第一条（节选）　为了规范本市住宅小区物业管理活动，维护业主、物业使用人、物业服务人的合法权益，营造和谐、安全、文明、整洁的居住和工作环境，根据《中华人民共和国民法典》《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0526a89e243_1 : Rule :=
  ⟨"规范本市住宅小区物业管理活动", "维护业主、物业使用人、物业服务人的合法权益", ["营造和谐、安全、文明、整洁的居住和工作环境"], (some "根据《中华人民共和国民法典》《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a0526a89e243_1 (e : Evidence) :
    review check_a0526a89e243_1 e = .allSupported ↔ aligned check_a0526a89e243_1 e :=
  allSupported_iff check_a0526a89e243_1 e
example : tests check_a0526a89e243_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第一条（节选）　为了加强停车场的规划和建设，规范停车场的使用和管理，改善停车环境，促进城市交通协调发展，根据《中华人民共和国道路交通安全法》、《中华人民共和国城乡规划法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_218ae6f58736_1 : Rule :=
  ⟨"加强停车场的规划和建设", "规范停车场的使用和管理", ["改善停车环境", "促进城市交通协调发展"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国城乡规划法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_218ae6f58736_1 (e : Evidence) :
    review check_218ae6f58736_1 e = .allSupported ↔ aligned check_218ae6f58736_1 e :=
  allSupported_iff check_218ae6f58736_1 e
example : tests check_218ae6f58736_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第一条（节选）　为了规范本市地方立法活动，完善立法程序，提高立法质量，发挥地方立法的引领、推动和保障作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c8889f3aa24_1 : Rule :=
  ⟨"规范本市地方立法活动", "完善立法程序", ["提高立法质量", "发挥地方立法的引领、推动和保障作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7c8889f3aa24_1 (e : Evidence) :
    review check_7c8889f3aa24_1 e = .allSupported ↔ aligned check_7c8889f3aa24_1 e :=
  allSupported_iff check_7c8889f3aa24_1 e
example : tests check_7c8889f3aa24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第一条（节选）　为了加强城市容貌管理，创造整洁、优美、文明的城市环境，根据《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_08d869833df1_1 : Rule :=
  ⟨"加强城市容貌管理", "创造整洁、优美、文明的城市环境", [], (some "根据《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_08d869833df1_1 (e : Evidence) :
    review check_08d869833df1_1 e = .allSupported ↔ aligned check_08d869833df1_1 e :=
  allSupported_iff check_08d869833df1_1 e
example : tests check_08d869833df1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第一条（节选）　为了有效防治扬尘污染，改善环境空气质量，保障公众健康，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0657ce3964f6_1 : Rule :=
  ⟨"有效防治扬尘污染", "改善环境空气质量", ["保障公众健康"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_0657ce3964f6_1 (e : Evidence) :
    review check_0657ce3964f6_1 e = .allSupported ↔ aligned check_0657ce3964f6_1 e :=
  allSupported_iff check_0657ce3964f6_1 e
example : tests check_0657ce3964f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第一条（节选）　为了规范生活垃圾管理，改善城乡人居生活环境，推进生态文明建设，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f77949ce1559_1 : Rule :=
  ⟨"规范生活垃圾管理", "改善城乡人居生活环境", ["推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f77949ce1559_1 (e : Evidence) :
    review check_f77949ce1559_1 e = .allSupported ↔ aligned check_f77949ce1559_1 e :=
  allSupported_iff check_f77949ce1559_1 e
example : tests check_f77949ce1559_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第一条（节选）　为了加强对红色资源的保护，弘扬革命文化，传承红色基因，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_07b05795941d_1 : Rule :=
  ⟨"加强对红色资源的保护", "弘扬革命文化", ["传承红色基因", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_07b05795941d_1 (e : Evidence) :
    review check_07b05795941d_1 e = .allSupported ↔ aligned check_07b05795941d_1 e :=
  allSupported_iff check_07b05795941d_1 e
example : tests check_07b05795941d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第一条（节选）　为了保护和改善重点流域水环境，防治水污染，保护水生态，保障公众健康，推进生态文明建设，促进经济社会与环境协调发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff3fc6fe5f77_1 : Rule :=
  ⟨"保护和改善重点流域水环境", "防治水污染", ["保护水生态", "保障公众健康", "推进生态文明建设", "促进经济社会与环境协调发展"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ff3fc6fe5f77_1 (e : Evidence) :
    review check_ff3fc6fe5f77_1 e = .allSupported ↔ aligned check_ff3fc6fe5f77_1 e :=
  allSupported_iff check_ff3fc6fe5f77_1 e
example : tests check_ff3fc6fe5f77_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
