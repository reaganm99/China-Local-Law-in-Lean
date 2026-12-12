import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第三十八条（节选）　根据涠洲岛、斜阳岛生态环境保护的需要，市人民政府可以依法对涠洲岛、斜阳岛有关单位和岛上现有居民实行搬迁安置。
许可条件与完整事项
-/
def check_f3bf2095b7ad_38 : Rule := ⟨.may, some "根据涠洲岛、斜阳岛生态环境保护的需要", some "市人民政府", .none, "依法对涠洲岛、斜阳岛有关单位和岛上现有居民实行搬迁安置"⟩
theorem rule_f3bf2095b7ad_38 (e : Evidence) :
    review check_f3bf2095b7ad_38 e = .allowed ↔ established check_f3bf2095b7ad_38 e :=
  established_iff check_f3bf2095b7ad_38 e
example : tests check_f3bf2095b7ad_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第十八条（节选）　土地权利人明确的，可以采取扶持、优惠措施，鼓励土地权利人自行治理恢复和复垦。
许可条件与方式
-/
def check_acc68d3d4573_18 : Rule := ⟨.may, some "土地权利人明确的", none, .method "采取扶持、优惠措施", "鼓励土地权利人自行治理恢复和复垦"⟩
theorem rule_acc68d3d4573_18 (e : Evidence) :
    review check_acc68d3d4573_18 e = .allowed ↔ established check_acc68d3d4573_18 e :=
  established_iff check_acc68d3d4573_18 e
example : tests check_acc68d3d4573_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第六十条（节选）　常务委员会法制工作机构可以对地方性法规有关具体问题的询问进行研究，予以答复。
许可条件与完整事项
-/
def check_321b9ca12ad7_60 : Rule := ⟨.may, none, some "常务委员会法制工作机构", .none, "对地方性法规有关具体问题的询问进行研究，予以答复"⟩
theorem rule_321b9ca12ad7_60 (e : Evidence) :
    review check_321b9ca12ad7_60 e = .allowed ↔ established check_321b9ca12ad7_60 e :=
  established_iff check_321b9ca12ad7_60 e
example : tests check_321b9ca12ad7_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第七十六条（节选）　市人民代表大会常务委员会根据立法工作需要，可以与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务；
许可条件与完整事项
-/
def check_321b9ca12ad7_76 : Rule := ⟨.may, some "市人民代表大会常务委员会根据立法工作需要", none, .none, "与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务"⟩
theorem rule_321b9ca12ad7_76 (e : Evidence) :
    review check_321b9ca12ad7_76 e = .allowed ↔ established check_321b9ca12ad7_76 e :=
  established_iff check_321b9ca12ad7_76 e
example : tests check_321b9ca12ad7_76 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第二十八条（节选）　市、县（区）人民政府可以通过政策引导、资金扶持、减免国有历史建筑租金等方式，促进历史建筑和传统风貌建筑的合理利用。
许可条件与方式
-/
def check_8ac48433caf4_28 : Rule := ⟨.may, none, some "市、县（区）人民政府", .method "通过政策引导、资金扶持、减免国有历史建筑租金等方式", "促进历史建筑和传统风貌建筑的合理利用"⟩
theorem rule_8ac48433caf4_28 (e : Evidence) :
    review check_8ac48433caf4_28 e = .allowed ↔ established check_8ac48433caf4_28 e :=
  established_iff check_8ac48433caf4_28 e
example : tests check_8ac48433caf4_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
