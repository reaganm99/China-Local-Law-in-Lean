import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第二条（节选）　本条例所称民营经济组织，是指在本市依法设立或者开展投资、经营的，除国有及国有控股以外的内资企业法人、非法人企业以及个体工商户等各类经济组织。
本法规术语与完整定义的双向比对
-/
def check_80aaaaa7d9dc_2 : Rule :=
  ⟨"民营经济组织", "在本市依法设立或者开展投资、经营的，除国有及国有控股以外的内资企业法人、非法人企业以及个体工商户等各类经济组织"⟩
theorem rule_80aaaaa7d9dc_2 (e : Review) :
    assess check_80aaaaa7d9dc_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_80aaaaa7d9dc_2.term = .yes ∧
      ((e.description check_80aaaaa7d9dc_2.meaning = .yes ∧ e.usage check_80aaaaa7d9dc_2.term = .no) ∨
       (e.description check_80aaaaa7d9dc_2.meaning = .no ∧ e.usage check_80aaaaa7d9dc_2.term = .yes)) :=
  conflict_iff check_80aaaaa7d9dc_2 e
example : tests check_80aaaaa7d9dc_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第二条（节选）　本条例所称环境卫生是指城市道路、桥梁、居住区和国铁、电铁、公路沿线以及公共场所、水域等公共环境卫生。
本法规术语与完整定义的双向比对
-/
def check_06e405dce61d_2 : Rule :=
  ⟨"环境卫生", "城市道路、桥梁、居住区和国铁、电铁、公路沿线以及公共场所、水域等公共环境卫生"⟩
theorem rule_06e405dce61d_2 (e : Review) :
    assess check_06e405dce61d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_06e405dce61d_2.term = .yes ∧
      ((e.description check_06e405dce61d_2.meaning = .yes ∧ e.usage check_06e405dce61d_2.term = .no) ∨
       (e.description check_06e405dce61d_2.meaning = .no ∧ e.usage check_06e405dce61d_2.term = .yes)) :=
  conflict_iff check_06e405dce61d_2 e
example : tests check_06e405dce61d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第二条（节选）　本条例所称客运出租汽车是指依法取得经营资格，按照乘客意愿提供运送服务，按里程或者时间计费的5座以下小型客运汽车。
本法规术语与完整定义的双向比对
-/
def check_b84f5c8a54a7_2 : Rule :=
  ⟨"客运出租汽车", "依法取得经营资格，按照乘客意愿提供运送服务，按里程或者时间计费的5座以下小型客运汽车"⟩
theorem rule_b84f5c8a54a7_2 (e : Review) :
    assess check_b84f5c8a54a7_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b84f5c8a54a7_2.term = .yes ∧
      ((e.description check_b84f5c8a54a7_2.meaning = .yes ∧ e.usage check_b84f5c8a54a7_2.term = .no) ∨
       (e.description check_b84f5c8a54a7_2.meaning = .no ∧ e.usage check_b84f5c8a54a7_2.term = .yes)) :=
  conflict_iff check_b84f5c8a54a7_2 e
example : tests check_b84f5c8a54a7_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第二十六条（节选）　本条例所称矿山地质环境，是指因矿产资源勘查、开采等活动影响到的岩石圈表层系统，主要由岩土体、地下水等基本要素组成。
本法规术语与完整定义的双向比对
-/
def check_c77d50ab62f6_26 : Rule :=
  ⟨"矿山地质环境", "因矿产资源勘查、开采等活动影响到的岩石圈表层系统，主要由岩土体、地下水等基本要素组成"⟩
theorem rule_c77d50ab62f6_26 (e : Review) :
    assess check_c77d50ab62f6_26 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c77d50ab62f6_26.term = .yes ∧
      ((e.description check_c77d50ab62f6_26.meaning = .yes ∧ e.usage check_c77d50ab62f6_26.term = .no) ∨
       (e.description check_c77d50ab62f6_26.meaning = .no ∧ e.usage check_c77d50ab62f6_26.term = .yes)) :=
  conflict_iff check_c77d50ab62f6_26 e
example : tests check_c77d50ab62f6_26 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
