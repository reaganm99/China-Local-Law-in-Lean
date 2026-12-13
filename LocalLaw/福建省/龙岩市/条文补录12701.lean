import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第四十八条（节选）　本条例所称公共绿地，是指向社会公众开放的各种公益性质公园绿地、街旁绿地、道路绿地、广场绿地、河道绿地等。
本法规术语与完整定义的双向比对
-/
def check_27b322dc3cb1_48 : Rule :=
  ⟨"公共绿地", "向社会公众开放的各种公益性质公园绿地、街旁绿地、道路绿地、广场绿地、河道绿地等"⟩
theorem rule_27b322dc3cb1_48 (e : Review) :
    assess check_27b322dc3cb1_48 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_27b322dc3cb1_48.term = .yes ∧
      ((e.description check_27b322dc3cb1_48.meaning = .yes ∧ e.usage check_27b322dc3cb1_48.term = .no) ∨
       (e.description check_27b322dc3cb1_48.meaning = .no ∧ e.usage check_27b322dc3cb1_48.term = .yes)) :=
  conflict_iff check_27b322dc3cb1_48 e
example : tests check_27b322dc3cb1_48 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第三条（节选）　本条例所称奇和洞遗址，是指位于漳平市象湖镇灶头村，经国务院公布为全国重点文物保护单位的旧石器时代晚期向新石器时代早期过渡的史前洞穴遗迹，具体范围由奇和洞遗址保护规划确定并公告。
本法规术语与完整定义的双向比对
-/
def check_dc40a8f26159_3 : Rule :=
  ⟨"奇和洞遗址", "位于漳平市象湖镇灶头村，经国务院公布为全国重点文物保护单位的旧石器时代晚期向新石器时代早期过渡的史前洞穴遗迹，具体范围由奇和洞遗址保护规划确定并公告"⟩
theorem rule_dc40a8f26159_3 (e : Review) :
    assess check_dc40a8f26159_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dc40a8f26159_3.term = .yes ∧
      ((e.description check_dc40a8f26159_3.meaning = .yes ∧ e.usage check_dc40a8f26159_3.term = .no) ∨
       (e.description check_dc40a8f26159_3.meaning = .no ∧ e.usage check_dc40a8f26159_3.term = .yes)) :=
  conflict_iff check_dc40a8f26159_3 e
example : tests check_dc40a8f26159_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第三条（节选）　本条例所称客家文化，是指南迁的中原汉人在社会历史活动过程中，将中原文化与闽粤赣边原住民文化相互交流、融合、积淀而形成的，以客家方言为母语，具有鲜明汉族客家民系特色，体现客家人文的物质财富和精神财富的总称。
本法规术语与完整定义的双向比对
-/
def check_c731c0733e39_3 : Rule :=
  ⟨"客家文化", "南迁的中原汉人在社会历史活动过程中，将中原文化与闽粤赣边原住民文化相互交流、融合、积淀而形成的，以客家方言为母语，具有鲜明汉族客家民系特色，体现客家人文的物质财富和精神财富的总称"⟩
theorem rule_c731c0733e39_3 (e : Review) :
    assess check_c731c0733e39_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c731c0733e39_3.term = .yes ∧
      ((e.description check_c731c0733e39_3.meaning = .yes ∧ e.usage check_c731c0733e39_3.term = .no) ∨
       (e.description check_c731c0733e39_3.meaning = .no ∧ e.usage check_c731c0733e39_3.term = .yes)) :=
  conflict_iff check_c731c0733e39_3 e
example : tests check_c731c0733e39_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第三条（节选）　本条例所称饮用水水源，是指本市行政区域内用于集中式供水的河流、湖泊、水库、山塘、水井等地表水体和地下水体，包括现有和备用的饮用水水源。
本法规术语与完整定义的双向比对
-/
def check_c2062644816b_3 : Rule :=
  ⟨"饮用水水源", "本市行政区域内用于集中式供水的河流、湖泊、水库、山塘、水井等地表水体和地下水体，包括现有和备用的饮用水水源"⟩
theorem rule_c2062644816b_3 (e : Review) :
    assess check_c2062644816b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c2062644816b_3.term = .yes ∧
      ((e.description check_c2062644816b_3.meaning = .yes ∧ e.usage check_c2062644816b_3.term = .no) ∨
       (e.description check_c2062644816b_3.meaning = .no ∧ e.usage check_c2062644816b_3.term = .yes)) :=
  conflict_iff check_c2062644816b_3 e
example : tests check_c2062644816b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
