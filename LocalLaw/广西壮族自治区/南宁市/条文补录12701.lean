import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第三十三条（节选）　本条例所称公益林林权权利人是指依法取得公益林森林、林木、林地所有权、使用权、经营权和收益权的自然人、法人和其他组织。
本法规术语与完整定义的双向比对
-/
def check_849f0217b32c_33 : Rule :=
  ⟨"公益林林权权利人", "依法取得公益林森林、林木、林地所有权、使用权、经营权和收益权的自然人、法人和其他组织"⟩
theorem rule_849f0217b32c_33 (e : Review) :
    assess check_849f0217b32c_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_849f0217b32c_33.term = .yes ∧
      ((e.description check_849f0217b32c_33.meaning = .yes ∧ e.usage check_849f0217b32c_33.term = .no) ∨
       (e.description check_849f0217b32c_33.meaning = .no ∧ e.usage check_849f0217b32c_33.term = .yes)) :=
  conflict_iff check_849f0217b32c_33 e
example : tests check_849f0217b32c_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第五十三条（节选）　本条例所称道路是指城市建成区、乡（镇）建成区范围内的市政道路和城市建成区、乡（镇）建成区范围内的村庄中供公众通行、低于市政道路标准的村庄主要、次要道路。
本法规术语与完整定义的双向比对
-/
def check_51533e75f860_53 : Rule :=
  ⟨"道路", "城市建成区、乡（镇）建成区范围内的市政道路和城市建成区、乡（镇）建成区范围内的村庄中供公众通行、低于市政道路标准的村庄主要、次要道路"⟩
theorem rule_51533e75f860_53 (e : Review) :
    assess check_51533e75f860_53 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_51533e75f860_53.term = .yes ∧
      ((e.description check_51533e75f860_53.meaning = .yes ∧ e.usage check_51533e75f860_53.term = .no) ∨
       (e.description check_51533e75f860_53.meaning = .no ∧ e.usage check_51533e75f860_53.term = .yes)) :=
  conflict_iff check_51533e75f860_53 e
example : tests check_51533e75f860_53 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第四十五条（节选）　本条例所称消落区，是指南宁市大王滩水库正常水位（85国家高程基准）从105.12米逐步消退至最低水位线之间形成的滩涂区域，以及该区域范围内的孤岛、库岸岸线和新增淤积陆地。
本法规术语与完整定义的双向比对
-/
def check_73f5c7c48a90_45 : Rule :=
  ⟨"消落区", "南宁市大王滩水库正常水位（85国家高程基准）从105.12米逐步消退至最低水位线之间形成的滩涂区域，以及该区域范围内的孤岛、库岸岸线和新增淤积陆地"⟩
theorem rule_73f5c7c48a90_45 (e : Review) :
    assess check_73f5c7c48a90_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_73f5c7c48a90_45.term = .yes ∧
      ((e.description check_73f5c7c48a90_45.meaning = .yes ∧ e.usage check_73f5c7c48a90_45.term = .no) ∨
       (e.description check_73f5c7c48a90_45.meaning = .no ∧ e.usage check_73f5c7c48a90_45.term = .yes)) :=
  conflict_iff check_73f5c7c48a90_45 e
example : tests check_73f5c7c48a90_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第二条（节选）　本条例所称民族教育，是指本市行政区域内对少数民族和在少数民族聚居与散、杂居的地区（以下总称民族地区）实施的初等和中等教育。
本法规术语与完整定义的双向比对
-/
def check_e5cc2164df2d_2 : Rule :=
  ⟨"民族教育", "本市行政区域内对少数民族和在少数民族聚居与散、杂居的地区（以下总称民族地区）实施的初等和中等教育"⟩
theorem rule_e5cc2164df2d_2 (e : Review) :
    assess check_e5cc2164df2d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e5cc2164df2d_2.term = .yes ∧
      ((e.description check_e5cc2164df2d_2.meaning = .yes ∧ e.usage check_e5cc2164df2d_2.term = .no) ∨
       (e.description check_e5cc2164df2d_2.meaning = .no ∧ e.usage check_e5cc2164df2d_2.term = .yes)) :=
  conflict_iff check_e5cc2164df2d_2 e
example : tests check_e5cc2164df2d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
