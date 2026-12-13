import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第一条（节选）　为了加强铜仁古城保护，传承优秀历史文化，根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规的规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e55d11009e5_1 : Rule :=
  ⟨"加强铜仁古城保护", "传承优秀历史文化", [], (some "根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规的规定"), (some "结合实际")⟩
theorem rule_4e55d11009e5_1 (e : Evidence) :
    review check_4e55d11009e5_1 e = .allSupported ↔ aligned check_4e55d11009e5_1 e :=
  allSupported_iff check_4e55d11009e5_1 e
example : tests check_4e55d11009e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第一条（节选）　为了加强传统村落保护，传承和弘扬中华优秀传统文化，促进传统村落可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_04718a3f0212_1 : Rule :=
  ⟨"加强传统村落保护", "传承和弘扬中华优秀传统文化", ["促进传统村落可持续发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_04718a3f0212_1 (e : Evidence) :
    review check_04718a3f0212_1 e = .allSupported ↔ aligned check_04718a3f0212_1 e :=
  allSupported_iff check_04718a3f0212_1 e
example : tests check_04718a3f0212_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护业主、物业服务人等相关主体的合法权益，提升基层社会治理水平，促进文明卫生城镇建设，营造安全和谐的人居环境，根据《中华人民共和国民法典》《物业管理条例》《贵州省物业管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_adebd5adb14a_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护业主、物业服务人等相关主体的合法权益", ["提升基层社会治理水平", "促进文明卫生城镇建设", "营造安全和谐的人居环境"], (some "根据《中华人民共和国民法典》《物业管理条例》《贵州省物业管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_adebd5adb14a_1 (e : Evidence) :
    review check_adebd5adb14a_1 e = .allSupported ↔ aligned check_adebd5adb14a_1 e :=
  allSupported_iff check_adebd5adb14a_1 e
example : tests check_adebd5adb14a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第一条（节选）　为了规范农村饮用水管理，保障农村居民饮用水安全，维护人民群众身体健康，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d65ba0f938fb_1 : Rule :=
  ⟨"规范农村饮用水管理", "保障农村居民饮用水安全", ["维护人民群众身体健康"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d65ba0f938fb_1 (e : Evidence) :
    review check_d65ba0f938fb_1 e = .allSupported ↔ aligned check_d65ba0f938fb_1 e :=
  allSupported_iff check_d65ba0f938fb_1 e
example : tests check_d65ba0f938fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dfa8fd5d6c45_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_dfa8fd5d6c45_1 (e : Evidence) :
    review check_dfa8fd5d6c45_1 e = .allSupported ↔ aligned check_dfa8fd5d6c45_1 e :=
  allSupported_iff check_dfa8fd5d6c45_1 e
example : tests check_dfa8fd5d6c45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第一条（节选）　为了规范电动摩托车管理，维护道路通行秩序，保障人民群众生命财产安全，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a1ac5bac45f4_1 : Rule :=
  ⟨"规范电动摩托车管理", "维护道路通行秩序", ["保障人民群众生命财产安全"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a1ac5bac45f4_1 (e : Evidence) :
    review check_a1ac5bac45f4_1 e = .allSupported ↔ aligned check_a1ac5bac45f4_1 e :=
  allSupported_iff check_a1ac5bac45f4_1 e
example : tests check_a1ac5bac45f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第一条（节选）　为了规范锦江干流大江沿岸建设管理，推进山水相依、景田相望、农旅相生、文产相融的美丽乡村生态景观带建设，促进农业、文化、体育、旅游、康养等业态融合发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fb2863c7aff1_1 : Rule :=
  ⟨"规范锦江干流大江沿岸建设管理", "推进山水相依、景田相望、农旅相生、文产相融的美丽乡村生态景观带建设", ["促进农业、文化、体育、旅游、康养等业态融合发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_fb2863c7aff1_1 (e : Evidence) :
    review check_fb2863c7aff1_1 e = .allSupported ↔ aligned check_fb2863c7aff1_1 e :=
  allSupported_iff check_fb2863c7aff1_1 e
example : tests check_fb2863c7aff1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第一条（节选）　为了保护锦江流域生态环境，保障饮用水水源安全，促进宜居宜业宜游生态铜仁建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规的规定，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93fc3bbf704f_1 : Rule :=
  ⟨"保护锦江流域生态环境", "保障饮用水水源安全", ["促进宜居宜业宜游生态铜仁建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规的规定"), (some "结合我市实际")⟩
theorem rule_93fc3bbf704f_1 (e : Evidence) :
    review check_93fc3bbf704f_1 e = .allSupported ↔ aligned check_93fc3bbf704f_1 e :=
  allSupported_iff check_93fc3bbf704f_1 e
example : tests check_93fc3bbf704f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第一条（节选）　为了加强非物质文化遗产保护，继承和弘扬优秀传统文化，促进经济社会发展，根据《中华人民共和国非物质文化遗产法》《贵州省非物质文化遗产保护条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_98f66b22d8a6_1 : Rule :=
  ⟨"加强非物质文化遗产保护", "继承和弘扬优秀传统文化", ["促进经济社会发展"], (some "根据《中华人民共和国非物质文化遗产法》《贵州省非物质文化遗产保护条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_98f66b22d8a6_1 (e : Evidence) :
    review check_98f66b22d8a6_1 e = .allSupported ↔ aligned check_98f66b22d8a6_1 e :=
  allSupported_iff check_98f66b22d8a6_1 e
example : tests check_98f66b22d8a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
