import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第二条（节选）　本规定所称一件事，是指一个办事事项或者可以一次性提交申请材料的相关联的多个办事事项。
本法规术语与完整定义的双向比对
-/
def check_75335300d542_2 : Rule :=
  ⟨"一件事", "一个办事事项或者可以一次性提交申请材料的相关联的多个办事事项"⟩
theorem rule_75335300d542_2 (e : Review) :
    assess check_75335300d542_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_75335300d542_2.term = .yes ∧
      ((e.description check_75335300d542_2.meaning = .yes ∧ e.usage check_75335300d542_2.term = .no) ∨
       (e.description check_75335300d542_2.meaning = .no ∧ e.usage check_75335300d542_2.term = .yes)) :=
  conflict_iff check_75335300d542_2 e
example : tests check_75335300d542_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第二条（节选）　本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务。
本法规术语与完整定义的双向比对
-/
def check_32640ccc1c9a_2 : Rule :=
  ⟨"公共文化服务", "由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务"⟩
theorem rule_32640ccc1c9a_2 (e : Review) :
    assess check_32640ccc1c9a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_32640ccc1c9a_2.term = .yes ∧
      ((e.description check_32640ccc1c9a_2.meaning = .yes ∧ e.usage check_32640ccc1c9a_2.term = .no) ∨
       (e.description check_32640ccc1c9a_2.meaning = .no ∧ e.usage check_32640ccc1c9a_2.term = .yes)) :=
  conflict_iff check_32640ccc1c9a_2 e
example : tests check_32640ccc1c9a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第二条（节选）　本条例所称华侨捐赠，是指华侨、华侨团体和华侨投资企业（以下统称捐赠人）自愿无偿向本省行政区域内依法成立的慈善组织和其他公益性社会组织、公益性非营利的事业单位（以下统称受赠人）捐赠财产用于教育、科学、文化、卫生、体育、环境保护、社会公共设施建设、救灾、扶贫以及促进社会发展和进步的其他社会公共福利事业的行为和活动。
本法规术语与完整定义的双向比对
-/
def check_2e8ccd247d08_2 : Rule :=
  ⟨"华侨捐赠", "华侨、华侨团体和华侨投资企业（以下统称捐赠人）自愿无偿向本省行政区域内依法成立的慈善组织和其他公益性社会组织、公益性非营利的事业单位（以下统称受赠人）捐赠财产用于教育、科学、文化、卫生、体育、环境保护、社会公共设施建设、救灾、扶贫以及促进社会发展和进步的其他社会公共福利事业的行为和活动"⟩
theorem rule_2e8ccd247d08_2 (e : Review) :
    assess check_2e8ccd247d08_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2e8ccd247d08_2.term = .yes ∧
      ((e.description check_2e8ccd247d08_2.meaning = .yes ∧ e.usage check_2e8ccd247d08_2.term = .no) ∨
       (e.description check_2e8ccd247d08_2.meaning = .no ∧ e.usage check_2e8ccd247d08_2.term = .yes)) :=
  conflict_iff check_2e8ccd247d08_2 e
example : tests check_2e8ccd247d08_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第三条（节选）　本条例所称司法鉴定，是指司法鉴定人运用科学技术或者专门知识，对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动，包括法医类鉴定、物证类鉴定和声像资料鉴定，以及其他类鉴定。
本法规术语与完整定义的双向比对
-/
def check_e4ea9ff0f7c0_3 : Rule :=
  ⟨"司法鉴定", "司法鉴定人运用科学技术或者专门知识，对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动，包括法医类鉴定、物证类鉴定和声像资料鉴定，以及其他类鉴定"⟩
theorem rule_e4ea9ff0f7c0_3 (e : Review) :
    assess check_e4ea9ff0f7c0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e4ea9ff0f7c0_3.term = .yes ∧
      ((e.description check_e4ea9ff0f7c0_3.meaning = .yes ∧ e.usage check_e4ea9ff0f7c0_3.term = .no) ∨
       (e.description check_e4ea9ff0f7c0_3.meaning = .no ∧ e.usage check_e4ea9ff0f7c0_3.term = .yes)) :=
  conflict_iff check_e4ea9ff0f7c0_3 e
example : tests check_e4ea9ff0f7c0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第三十条（节选）　本条例所称用人单位，是指企业、个体经济组织、民办非企业单位及依法成立的合伙组织和基金会等组织，以及与劳动者建立劳动关系的国家机关、事业单位和社会团体。
本法规术语与完整定义的双向比对
-/
def check_27b8b8410cb3_30 : Rule :=
  ⟨"用人单位", "企业、个体经济组织、民办非企业单位及依法成立的合伙组织和基金会等组织，以及与劳动者建立劳动关系的国家机关、事业单位和社会团体"⟩
theorem rule_27b8b8410cb3_30 (e : Review) :
    assess check_27b8b8410cb3_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_27b8b8410cb3_30.term = .yes ∧
      ((e.description check_27b8b8410cb3_30.meaning = .yes ∧ e.usage check_27b8b8410cb3_30.term = .no) ∨
       (e.description check_27b8b8410cb3_30.meaning = .no ∧ e.usage check_27b8b8410cb3_30.term = .yes)) :=
  conflict_iff check_27b8b8410cb3_30 e
example : tests check_27b8b8410cb3_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第三条（节选）　本条例所称的建筑业活动，是指建设工程勘察、设计和施工及其承发包、中介服务等活动。
本法规术语与完整定义的双向比对
-/
def check_f1f575bc8621_3 : Rule :=
  ⟨"建筑业活动", "建设工程勘察、设计和施工及其承发包、中介服务等活动"⟩
theorem rule_f1f575bc8621_3 (e : Review) :
    assess check_f1f575bc8621_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f1f575bc8621_3.term = .yes ∧
      ((e.description check_f1f575bc8621_3.meaning = .yes ∧ e.usage check_f1f575bc8621_3.term = .no) ∨
       (e.description check_f1f575bc8621_3.meaning = .no ∧ e.usage check_f1f575bc8621_3.term = .yes)) :=
  conflict_iff check_f1f575bc8621_3 e
example : tests check_f1f575bc8621_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第二十八条（节选）　本条例所称产业数字化，是指利用现代信息技术对工业、农业、服务业等产业进行全方位、全角度、全链条改造，提高全要素生产率，实现工业、农业、服务业等产业的数字化、网络化、智能化。
本法规术语与完整定义的双向比对
-/
def check_8874c67ea657_28 : Rule :=
  ⟨"产业数字化", "利用现代信息技术对工业、农业、服务业等产业进行全方位、全角度、全链条改造，提高全要素生产率，实现工业、农业、服务业等产业的数字化、网络化、智能化"⟩
theorem rule_8874c67ea657_28 (e : Review) :
    assess check_8874c67ea657_28 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8874c67ea657_28.term = .yes ∧
      ((e.description check_8874c67ea657_28.meaning = .yes ∧ e.usage check_8874c67ea657_28.term = .no) ∨
       (e.description check_8874c67ea657_28.meaning = .no ∧ e.usage check_8874c67ea657_28.term = .yes)) :=
  conflict_iff check_8874c67ea657_28 e
example : tests check_8874c67ea657_28 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第三条（节选）　本条例所称燃气，是指供给生活、生产使用的天然气（含煤层气）、液化石油气和人工煤气等气体燃料的总称。
本法规术语与完整定义的双向比对
-/
def check_f8c3d578aea2_3 : Rule :=
  ⟨"燃气", "供给生活、生产使用的天然气（含煤层气）、液化石油气和人工煤气等气体燃料的总称"⟩
theorem rule_f8c3d578aea2_3 (e : Review) :
    assess check_f8c3d578aea2_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f8c3d578aea2_3.term = .yes ∧
      ((e.description check_f8c3d578aea2_3.meaning = .yes ∧ e.usage check_f8c3d578aea2_3.term = .no) ∨
       (e.description check_f8c3d578aea2_3.meaning = .no ∧ e.usage check_f8c3d578aea2_3.term = .yes)) :=
  conflict_iff check_f8c3d578aea2_3 e
example : tests check_f8c3d578aea2_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第四十八条（节选）　本章所称违法所得，是指从事计量违法行为获利的数额。
本法规术语与完整定义的双向比对
-/
def check_1bc26374fed5_48 : Rule :=
  ⟨"违法所得", "从事计量违法行为获利的数额"⟩
theorem rule_1bc26374fed5_48 (e : Review) :
    assess check_1bc26374fed5_48 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1bc26374fed5_48.term = .yes ∧
      ((e.description check_1bc26374fed5_48.meaning = .yes ∧ e.usage check_1bc26374fed5_48.term = .no) ∨
       (e.description check_1bc26374fed5_48.meaning = .no ∧ e.usage check_1bc26374fed5_48.term = .yes)) :=
  conflict_iff check_1bc26374fed5_48 e
example : tests check_1bc26374fed5_48 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第四十七条（节选）　本条例所称的文化空间，是指定期举行传统文化活动或者集中展现传统文化表现形式的场所，兼具空间性和时间性。
本法规术语与完整定义的双向比对
-/
def check_27d97e437ab1_47 : Rule :=
  ⟨"文化空间", "定期举行传统文化活动或者集中展现传统文化表现形式的场所，兼具空间性和时间性"⟩
theorem rule_27d97e437ab1_47 (e : Review) :
    assess check_27d97e437ab1_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_27d97e437ab1_47.term = .yes ∧
      ((e.description check_27d97e437ab1_47.meaning = .yes ∧ e.usage check_27d97e437ab1_47.term = .no) ∨
       (e.description check_27d97e437ab1_47.meaning = .no ∧ e.usage check_27d97e437ab1_47.term = .yes)) :=
  conflict_iff check_27d97e437ab1_47 e
example : tests check_27d97e437ab1_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第三条（节选）　本条例所称家庭成员，是指配偶、父母、子女以及其他共同生活的家庭组成人员。
本法规术语与完整定义的双向比对
-/
def check_87c4c658a4ee_3 : Rule :=
  ⟨"家庭成员", "配偶、父母、子女以及其他共同生活的家庭组成人员"⟩
theorem rule_87c4c658a4ee_3 (e : Review) :
    assess check_87c4c658a4ee_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_87c4c658a4ee_3.term = .yes ∧
      ((e.description check_87c4c658a4ee_3.meaning = .yes ∧ e.usage check_87c4c658a4ee_3.term = .no) ∨
       (e.description check_87c4c658a4ee_3.meaning = .no ∧ e.usage check_87c4c658a4ee_3.term = .yes)) :=
  conflict_iff check_87c4c658a4ee_3 e
example : tests check_87c4c658a4ee_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第三条（节选）　本条例所称的风景名胜区，是指依法设立的具有观赏、文化或者科学价值，自然景观、人文景观比较集中，环境优美，可供人们游览或者进行文化、科学活动的区域，包括国家级风景名胜区和省级风景名胜区。
本法规术语与完整定义的双向比对
-/
def check_5e3d94522811_3 : Rule :=
  ⟨"风景名胜区", "依法设立的具有观赏、文化或者科学价值，自然景观、人文景观比较集中，环境优美，可供人们游览或者进行文化、科学活动的区域，包括国家级风景名胜区和省级风景名胜区"⟩
theorem rule_5e3d94522811_3 (e : Review) :
    assess check_5e3d94522811_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5e3d94522811_3.term = .yes ∧
      ((e.description check_5e3d94522811_3.meaning = .yes ∧ e.usage check_5e3d94522811_3.term = .no) ∨
       (e.description check_5e3d94522811_3.meaning = .no ∧ e.usage check_5e3d94522811_3.term = .yes)) :=
  conflict_iff check_5e3d94522811_3 e
example : tests check_5e3d94522811_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
