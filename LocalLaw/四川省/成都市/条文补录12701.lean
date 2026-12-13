import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第二条（节选）　本规定所称宗教活动场所，是指在本市行政区域内依法登记并开展宗教活动的寺院、宫观、清真寺、教堂及其他固定宗教活动处所。
本法规术语与完整定义的双向比对
-/
def check_6703b884312d_2 : Rule :=
  ⟨"宗教活动场所", "在本市行政区域内依法登记并开展宗教活动的寺院、宫观、清真寺、教堂及其他固定宗教活动处所"⟩
theorem rule_6703b884312d_2 (e : Review) :
    assess check_6703b884312d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6703b884312d_2.term = .yes ∧
      ((e.description check_6703b884312d_2.meaning = .yes ∧ e.usage check_6703b884312d_2.term = .no) ∨
       (e.description check_6703b884312d_2.meaning = .no ∧ e.usage check_6703b884312d_2.term = .yes)) :=
  conflict_iff check_6703b884312d_2 e
example : tests check_6703b884312d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第二条（节选）　本条例所称烟草专卖品，是指卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械。
本法规术语与完整定义的双向比对
-/
def check_ccabcc784b16_2 : Rule :=
  ⟨"烟草专卖品", "卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械"⟩
theorem rule_ccabcc784b16_2 (e : Review) :
    assess check_ccabcc784b16_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ccabcc784b16_2.term = .yes ∧
      ((e.description check_ccabcc784b16_2.meaning = .yes ∧ e.usage check_ccabcc784b16_2.term = .no) ∨
       (e.description check_ccabcc784b16_2.meaning = .no ∧ e.usage check_ccabcc784b16_2.term = .yes)) :=
  conflict_iff check_ccabcc784b16_2 e
example : tests check_ccabcc784b16_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第三条（节选）　本条例所称环城生态区，是指由成都市城市总体规划确定的，沿中心城区绕城高速公路两侧各五百米范围及周边七大楔形地块内的生态用地和建设用地所构成的控制区，其具体范围由环城生态区总体规划确定。
本法规术语与完整定义的双向比对
-/
def check_ab30fc61aa5b_3 : Rule :=
  ⟨"环城生态区", "由成都市城市总体规划确定的，沿中心城区绕城高速公路两侧各五百米范围及周边七大楔形地块内的生态用地和建设用地所构成的控制区，其具体范围由环城生态区总体规划确定"⟩
theorem rule_ab30fc61aa5b_3 (e : Review) :
    assess check_ab30fc61aa5b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ab30fc61aa5b_3.term = .yes ∧
      ((e.description check_ab30fc61aa5b_3.meaning = .yes ∧ e.usage check_ab30fc61aa5b_3.term = .no) ∨
       (e.description check_ab30fc61aa5b_3.meaning = .no ∧ e.usage check_ab30fc61aa5b_3.term = .yes)) :=
  conflict_iff check_ab30fc61aa5b_3 e
example : tests check_ab30fc61aa5b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第三条（节选）　本条例所称公园城市，是指以人民为中心、以生态文明为引领，将公园形态与城市空间有机融合，生产生活生态空间相宜、自然经济社会人文相融、人城境业高度和谐统一的现代化城市，是开辟未来城市发展新境界、全面体现新发展理念的城市发展高级形态和新时代可持续发展城市建设的新模式。
本法规术语与完整定义的双向比对
-/
def check_959632bbfd68_3 : Rule :=
  ⟨"公园城市", "以人民为中心、以生态文明为引领，将公园形态与城市空间有机融合，生产生活生态空间相宜、自然经济社会人文相融、人城境业高度和谐统一的现代化城市，是开辟未来城市发展新境界、全面体现新发展理念的城市发展高级形态和新时代可持续发展城市建设的新模式"⟩
theorem rule_959632bbfd68_3 (e : Review) :
    assess check_959632bbfd68_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_959632bbfd68_3.term = .yes ∧
      ((e.description check_959632bbfd68_3.meaning = .yes ∧ e.usage check_959632bbfd68_3.term = .no) ∨
       (e.description check_959632bbfd68_3.meaning = .no ∧ e.usage check_959632bbfd68_3.term = .yes)) :=
  conflict_iff check_959632bbfd68_3 e
example : tests check_959632bbfd68_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第三十九条（节选）　本条例所称居民用户，是指在居住场所因日常生活需要发生用水行为的居民用户。
本法规术语与完整定义的双向比对
-/
def check_62f076ed3d17_39 : Rule :=
  ⟨"居民用户", "在居住场所因日常生活需要发生用水行为的居民用户"⟩
theorem rule_62f076ed3d17_39 (e : Review) :
    assess check_62f076ed3d17_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_62f076ed3d17_39.term = .yes ∧
      ((e.description check_62f076ed3d17_39.meaning = .yes ∧ e.usage check_62f076ed3d17_39.term = .no) ∨
       (e.description check_62f076ed3d17_39.meaning = .no ∧ e.usage check_62f076ed3d17_39.term = .yes)) :=
  conflict_iff check_62f076ed3d17_39 e
example : tests check_62f076ed3d17_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第四十七条（节选）　本条例所称的川西林盘，是指成都平原特有的，以“山水林田湖草”为主要生态本底要素，并由竹林、树木、水塘或者农田与一个或者多个川西民居建筑围合形成的自然村落或者院落群。
本法规术语与完整定义的双向比对
-/
def check_54ccddac04ca_47 : Rule :=
  ⟨"川西林盘", "成都平原特有的，以“山水林田湖草”为主要生态本底要素，并由竹林、树木、水塘或者农田与一个或者多个川西民居建筑围合形成的自然村落或者院落群"⟩
theorem rule_54ccddac04ca_47 (e : Review) :
    assess check_54ccddac04ca_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_54ccddac04ca_47.term = .yes ∧
      ((e.description check_54ccddac04ca_47.meaning = .yes ∧ e.usage check_54ccddac04ca_47.term = .no) ∨
       (e.description check_54ccddac04ca_47.meaning = .no ∧ e.usage check_54ccddac04ca_47.term = .yes)) :=
  conflict_iff check_54ccddac04ca_47 e
example : tests check_54ccddac04ca_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
