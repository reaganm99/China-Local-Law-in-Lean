import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第三条（节选）　本条例所称的“景德镇制”陶瓷是指在景德镇市行政区域内按照“景德镇制”陶瓷标准生产制作，由景德镇陶瓷协会授权使用“景德镇制”地理标志证明商标的陶瓷产品。
本法规术语与完整定义的双向比对
-/
def check_efecfacbb795_3 : Rule :=
  ⟨"“景德镇制”陶瓷", "在景德镇市行政区域内按照“景德镇制”陶瓷标准生产制作，由景德镇陶瓷协会授权使用“景德镇制”地理标志证明商标的陶瓷产品"⟩
theorem rule_efecfacbb795_3 (e : Review) :
    assess check_efecfacbb795_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_efecfacbb795_3.term = .yes ∧
      ((e.description check_efecfacbb795_3.meaning = .yes ∧ e.usage check_efecfacbb795_3.term = .no) ∨
       (e.description check_efecfacbb795_3.meaning = .no ∧ e.usage check_efecfacbb795_3.term = .yes)) :=
  conflict_iff check_efecfacbb795_3 e
example : tests check_efecfacbb795_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第五十一条（节选）　本条例所称历史建筑，是指经城市、县人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物。
本法规术语与完整定义的双向比对
-/
def check_c261f9d6802e_51 : Rule :=
  ⟨"历史建筑", "经城市、县人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物"⟩
theorem rule_c261f9d6802e_51 (e : Review) :
    assess check_c261f9d6802e_51 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c261f9d6802e_51.term = .yes ∧
      ((e.description check_c261f9d6802e_51.meaning = .yes ∧ e.usage check_c261f9d6802e_51.term = .no) ∨
       (e.description check_c261f9d6802e_51.meaning = .no ∧ e.usage check_c261f9d6802e_51.term = .yes)) :=
  conflict_iff check_c261f9d6802e_51 e
example : tests check_c261f9d6802e_51 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
