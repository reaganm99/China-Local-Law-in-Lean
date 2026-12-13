import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第二条（节选）　本条例所称农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
本法规术语与完整定义的双向比对
-/
def check_3f7d5215997a_2 : Rule :=
  ⟨"农业机械", "用于农业生产及其产品初加工等相关农事活动的机械、设备"⟩
theorem rule_3f7d5215997a_2 (e : Review) :
    assess check_3f7d5215997a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3f7d5215997a_2.term = .yes ∧
      ((e.description check_3f7d5215997a_2.meaning = .yes ∧ e.usage check_3f7d5215997a_2.term = .no) ∨
       (e.description check_3f7d5215997a_2.meaning = .no ∧ e.usage check_3f7d5215997a_2.term = .yes)) :=
  conflict_iff check_3f7d5215997a_2 e
example : tests check_3f7d5215997a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第二条（节选）　本条例所称土地权属是指土地所有权和土地使用权归属。
本法规术语与完整定义的双向比对
-/
def check_21ef2179a007_2 : Rule :=
  ⟨"土地权属", "土地所有权和土地使用权归属"⟩
theorem rule_21ef2179a007_2 (e : Review) :
    assess check_21ef2179a007_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_21ef2179a007_2.term = .yes ∧
      ((e.description check_21ef2179a007_2.meaning = .yes ∧ e.usage check_21ef2179a007_2.term = .no) ∨
       (e.description check_21ef2179a007_2.meaning = .no ∧ e.usage check_21ef2179a007_2.term = .yes)) :=
  conflict_iff check_21ef2179a007_2 e
example : tests check_21ef2179a007_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第二条（节选）　本条例所称的城市市政设施是指城市道路设施、城市桥涵设施、城市排水设施、城市防洪设施、城市道路照明设施。
本法规术语与完整定义的双向比对
-/
def check_814bb514de71_2 : Rule :=
  ⟨"城市市政设施", "城市道路设施、城市桥涵设施、城市排水设施、城市防洪设施、城市道路照明设施"⟩
theorem rule_814bb514de71_2 (e : Review) :
    assess check_814bb514de71_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_814bb514de71_2.term = .yes ∧
      ((e.description check_814bb514de71_2.meaning = .yes ∧ e.usage check_814bb514de71_2.term = .no) ∨
       (e.description check_814bb514de71_2.meaning = .no ∧ e.usage check_814bb514de71_2.term = .yes)) :=
  conflict_iff check_814bb514de71_2 e
example : tests check_814bb514de71_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第二十九条（节选）　本办法所称学校，是指普通中小学、特殊教育学校、中等职业学校和专门学校。
本法规术语与完整定义的双向比对
-/
def check_99cf8c9b3150_29 : Rule :=
  ⟨"学校", "普通中小学、特殊教育学校、中等职业学校和专门学校"⟩
theorem rule_99cf8c9b3150_29 (e : Review) :
    assess check_99cf8c9b3150_29 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_99cf8c9b3150_29.term = .yes ∧
      ((e.description check_99cf8c9b3150_29.meaning = .yes ∧ e.usage check_99cf8c9b3150_29.term = .no) ∨
       (e.description check_99cf8c9b3150_29.meaning = .no ∧ e.usage check_99cf8c9b3150_29.term = .yes)) :=
  conflict_iff check_99cf8c9b3150_29 e
example : tests check_99cf8c9b3150_29 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第二条（节选）　本条例所称少数民族文化是指本省世居的黎族、苗族和回族等少数民族文化。
本法规术语与完整定义的双向比对
-/
def check_a301548b3d4d_2 : Rule :=
  ⟨"少数民族文化", "本省世居的黎族、苗族和回族等少数民族文化"⟩
theorem rule_a301548b3d4d_2 (e : Review) :
    assess check_a301548b3d4d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a301548b3d4d_2.term = .yes ∧
      ((e.description check_a301548b3d4d_2.meaning = .yes ∧ e.usage check_a301548b3d4d_2.term = .no) ∨
       (e.description check_a301548b3d4d_2.meaning = .no ∧ e.usage check_a301548b3d4d_2.term = .yes)) :=
  conflict_iff check_a301548b3d4d_2 e
example : tests check_a301548b3d4d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第二条（节选）　本规定所称松涛水库是指松涛水库的主体工程、库区、渠道（包括尾水渠、总干渠、干渠、分干渠）。
本法规术语与完整定义的双向比对
-/
def check_112288aac7f6_2 : Rule :=
  ⟨"松涛水库", "松涛水库的主体工程、库区、渠道（包括尾水渠、总干渠、干渠、分干渠）"⟩
theorem rule_112288aac7f6_2 (e : Review) :
    assess check_112288aac7f6_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_112288aac7f6_2.term = .yes ∧
      ((e.description check_112288aac7f6_2.meaning = .yes ∧ e.usage check_112288aac7f6_2.term = .no) ∨
       (e.description check_112288aac7f6_2.meaning = .no ∧ e.usage check_112288aac7f6_2.term = .yes)) :=
  conflict_iff check_112288aac7f6_2 e
example : tests check_112288aac7f6_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第三条（节选）　本规定所称违法建筑是指违反城乡规划管理的违法建筑，包括城镇违法建筑和乡村违法建筑。
本法规术语与完整定义的双向比对
-/
def check_6d3e15d1f6f2_3 : Rule :=
  ⟨"违法建筑", "违反城乡规划管理的违法建筑，包括城镇违法建筑和乡村违法建筑"⟩
theorem rule_6d3e15d1f6f2_3 (e : Review) :
    assess check_6d3e15d1f6f2_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6d3e15d1f6f2_3.term = .yes ∧
      ((e.description check_6d3e15d1f6f2_3.meaning = .yes ∧ e.usage check_6d3e15d1f6f2_3.term = .no) ∨
       (e.description check_6d3e15d1f6f2_3.meaning = .no ∧ e.usage check_6d3e15d1f6f2_3.term = .yes)) :=
  conflict_iff check_6d3e15d1f6f2_3 e
example : tests check_6d3e15d1f6f2_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第三条（节选）　本条例所称电信设施，是指组成公用电信网的所有设施，包括光（电）缆、管道、杆路、铁塔、分线箱（盒）、交接箱（间）、基站、机房和供电设备等用于实现电信功能的交换设备、传输设备、配套设备和设施。
本法规术语与完整定义的双向比对
-/
def check_9cae984094d0_3 : Rule :=
  ⟨"电信设施", "组成公用电信网的所有设施，包括光（电）缆、管道、杆路、铁塔、分线箱（盒）、交接箱（间）、基站、机房和供电设备等用于实现电信功能的交换设备、传输设备、配套设备和设施"⟩
theorem rule_9cae984094d0_3 (e : Review) :
    assess check_9cae984094d0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9cae984094d0_3.term = .yes ∧
      ((e.description check_9cae984094d0_3.meaning = .yes ∧ e.usage check_9cae984094d0_3.term = .no) ∨
       (e.description check_9cae984094d0_3.meaning = .no ∧ e.usage check_9cae984094d0_3.term = .yes)) :=
  conflict_iff check_9cae984094d0_3 e
example : tests check_9cae984094d0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
