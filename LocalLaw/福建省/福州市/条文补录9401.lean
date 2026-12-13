import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第六十条（节选）　常务委员会收到的审查要求和审查建议，按照备案审查有关规定办理。
按明文援引核对办理
-/
def check_9a18f0e06cd7_60 : Rule :=
  ⟨"常务委员会收到的审查要求和审查建议，", "按照", "备案审查有关规定", "办理", .direct⟩
theorem rule_9a18f0e06cd7_60 (e : Evidence) :
    review check_9a18f0e06cd7_60 e = success check_9a18f0e06cd7_60.mode ↔
    e.scope check_9a18f0e06cd7_60.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9a18f0e06cd7_60.authority = .yes ∧ e.version check_9a18f0e06cd7_60.authority = .yes ∧
    route check_9a18f0e06cd7_60 e = .yes ∧ e.performed check_9a18f0e06cd7_60.act = .yes ∧
    e.conformity check_9a18f0e06cd7_60.authority check_9a18f0e06cd7_60.act = .yes :=
  success_iff check_9a18f0e06cd7_60 e
example : tests check_9a18f0e06cd7_60 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第四十一条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_89354d4785b3_41 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_89354d4785b3_41 (e : Evidence) :
    review check_89354d4785b3_41 e = success check_89354d4785b3_41.mode ↔
    e.scope check_89354d4785b3_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_89354d4785b3_41.authority = .yes ∧ e.version check_89354d4785b3_41.authority = .yes ∧
    route check_89354d4785b3_41 e = .yes ∧ e.performed check_89354d4785b3_41.act = .yes ∧
    e.conformity check_89354d4785b3_41.authority check_89354d4785b3_41.act = .yes :=
  success_iff check_89354d4785b3_41 e
example : tests check_89354d4785b3_41 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第三十条（节选）　住宅专项维修资金划转业主大会管理后，在紧急情况下申请使用住宅专项维修资金的，申请人组织编制使用方案，按照本办法第二十八条第二项至第四项的规定办理。
按明文援引核对办理
-/
def check_a7b399073dfb_30 : Rule :=
  ⟨"住宅专项维修资金划转业主大会管理后，在紧急情况下申请使用住宅专项维修资金的，申请人组织编制使用方案，", "按照", "本办法第二十八条第二项至第四项的规定", "办理", .direct⟩
theorem rule_a7b399073dfb_30 (e : Evidence) :
    review check_a7b399073dfb_30 e = success check_a7b399073dfb_30.mode ↔
    e.scope check_a7b399073dfb_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a7b399073dfb_30.authority = .yes ∧ e.version check_a7b399073dfb_30.authority = .yes ∧
    route check_a7b399073dfb_30 e = .yes ∧ e.performed check_a7b399073dfb_30.act = .yes ∧
    e.conformity check_a7b399073dfb_30.authority check_a7b399073dfb_30.act = .yes :=
  success_iff check_a7b399073dfb_30 e
example : tests check_a7b399073dfb_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第十六条（节选）　国家重要湿地和省级重要湿地的管理按照国家和省有关规定执行。
按明文援引核对办理
-/
def check_39f63e2f1184_16 : Rule :=
  ⟨"国家重要湿地和省级重要湿地的管理", "按照", "国家和省有关规定", "执行", .direct⟩
theorem rule_39f63e2f1184_16 (e : Evidence) :
    review check_39f63e2f1184_16 e = success check_39f63e2f1184_16.mode ↔
    e.scope check_39f63e2f1184_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_39f63e2f1184_16.authority = .yes ∧ e.version check_39f63e2f1184_16.authority = .yes ∧
    route check_39f63e2f1184_16 e = .yes ∧ e.performed check_39f63e2f1184_16.act = .yes ∧
    e.conformity check_39f63e2f1184_16.authority check_39f63e2f1184_16.act = .yes :=
  success_iff check_39f63e2f1184_16 e
example : tests check_39f63e2f1184_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第二十八条（节选）　开发区内的企业因不能清偿到期债务而破产的，按照国家有关法律、法规的规定处理。
按明文援引核对办理
-/
def check_de5e858c9b1f_28 : Rule :=
  ⟨"开发区内的企业因不能清偿到期债务而破产的，", "按照", "国家有关法律、法规的规定", "处理", .direct⟩
theorem rule_de5e858c9b1f_28 (e : Evidence) :
    review check_de5e858c9b1f_28 e = success check_de5e858c9b1f_28.mode ↔
    e.scope check_de5e858c9b1f_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_de5e858c9b1f_28.authority = .yes ∧ e.version check_de5e858c9b1f_28.authority = .yes ∧
    route check_de5e858c9b1f_28 e = .yes ∧ e.performed check_de5e858c9b1f_28.act = .yes ∧
    e.conformity check_de5e858c9b1f_28.authority check_de5e858c9b1f_28.act = .yes :=
  success_iff check_de5e858c9b1f_28 e
example : tests check_de5e858c9b1f_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
