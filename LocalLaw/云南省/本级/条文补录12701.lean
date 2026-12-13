import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第二条（节选）　本条例所称丽江古城，是指位于丽江市古城区、玉龙纳西族自治县行政区域内，列入联合国教科文组织《世界遗产名录》的大研古城（含黑龙潭）、白沙民居建筑群、束河民居建筑群三片区域。
本法规术语与完整定义的双向比对
-/
def check_94c6a4fb732b_2 : Rule :=
  ⟨"丽江古城", "位于丽江市古城区、玉龙纳西族自治县行政区域内，列入联合国教科文组织《世界遗产名录》的大研古城（含黑龙潭）、白沙民居建筑群、束河民居建筑群三片区域"⟩
theorem rule_94c6a4fb732b_2 (e : Review) :
    assess check_94c6a4fb732b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_94c6a4fb732b_2.term = .yes ∧
      ((e.description check_94c6a4fb732b_2.meaning = .yes ∧ e.usage check_94c6a4fb732b_2.term = .no) ∨
       (e.description check_94c6a4fb732b_2.meaning = .no ∧ e.usage check_94c6a4fb732b_2.term = .yes)) :=
  conflict_iff check_94c6a4fb732b_2 e
example : tests check_94c6a4fb732b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第四十六条（节选）　本条例所称企业代表组织，是指经依法成立的企业联合会、工商业联合会、行业协会、商会。
本法规术语与完整定义的双向比对
-/
def check_0cffaca70271_46 : Rule :=
  ⟨"企业代表组织", "经依法成立的企业联合会、工商业联合会、行业协会、商会"⟩
theorem rule_0cffaca70271_46 (e : Review) :
    assess check_0cffaca70271_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0cffaca70271_46.term = .yes ∧
      ((e.description check_0cffaca70271_46.meaning = .yes ∧ e.usage check_0cffaca70271_46.term = .no) ∨
       (e.description check_0cffaca70271_46.meaning = .no ∧ e.usage check_0cffaca70271_46.term = .yes)) :=
  conflict_iff check_0cffaca70271_46 e
example : tests check_0cffaca70271_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第二条（节选）　本条例所称科学技术进步，是指科学研究和技术开发、科学技术成果的推广和应用、科学技术的管理和服务、科学技未知识的普及和提高。
本法规术语与完整定义的双向比对
-/
def check_7a5747c9611a_2 : Rule :=
  ⟨"科学技术进步", "科学研究和技术开发、科学技术成果的推广和应用、科学技术的管理和服务、科学技未知识的普及和提高"⟩
theorem rule_7a5747c9611a_2 (e : Review) :
    assess check_7a5747c9611a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7a5747c9611a_2.term = .yes ∧
      ((e.description check_7a5747c9611a_2.meaning = .yes ∧ e.usage check_7a5747c9611a_2.term = .no) ∨
       (e.description check_7a5747c9611a_2.meaning = .no ∧ e.usage check_7a5747c9611a_2.term = .yes)) :=
  conflict_iff check_7a5747c9611a_2 e
example : tests check_7a5747c9611a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第三条（节选）　本条例所称司法鉴定，是指在诉讼活动中司法鉴定人运用科学技术或者专门知识，对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动，包括法医类、物证类、声像资料类、环境损害类以及国家规定的其他类鉴定。
本法规术语与完整定义的双向比对
-/
def check_1e78d0a27883_3 : Rule :=
  ⟨"司法鉴定", "在诉讼活动中司法鉴定人运用科学技术或者专门知识，对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动，包括法医类、物证类、声像资料类、环境损害类以及国家规定的其他类鉴定"⟩
theorem rule_1e78d0a27883_3 (e : Review) :
    assess check_1e78d0a27883_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1e78d0a27883_3.term = .yes ∧
      ((e.description check_1e78d0a27883_3.meaning = .yes ∧ e.usage check_1e78d0a27883_3.term = .no) ∨
       (e.description check_1e78d0a27883_3.meaning = .no ∧ e.usage check_1e78d0a27883_3.term = .yes)) :=
  conflict_iff check_1e78d0a27883_3 e
example : tests check_1e78d0a27883_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第三条（节选）　本条例所称的国家通用语言文字，是指普通话和规范汉字。
本法规术语与完整定义的双向比对
-/
def check_9425964b76fa_3 : Rule :=
  ⟨"国家通用语言文字", "普通话和规范汉字"⟩
theorem rule_9425964b76fa_3 (e : Review) :
    assess check_9425964b76fa_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9425964b76fa_3.term = .yes ∧
      ((e.description check_9425964b76fa_3.meaning = .yes ∧ e.usage check_9425964b76fa_3.term = .no) ∨
       (e.description check_9425964b76fa_3.meaning = .no ∧ e.usage check_9425964b76fa_3.term = .yes)) :=
  conflict_iff check_9425964b76fa_3 e
example : tests check_9425964b76fa_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第二条（节选）　本条例所称的外来投资是指国外和香港特别行政区、澳门特别行政区、台湾地区以及其他省、市、自治区的自然人、法人和其他组织在本省行政区域内的直接投资。
本法规术语与完整定义的双向比对
-/
def check_29ddc9b31494_2 : Rule :=
  ⟨"外来投资", "国外和香港特别行政区、澳门特别行政区、台湾地区以及其他省、市、自治区的自然人、法人和其他组织在本省行政区域内的直接投资"⟩
theorem rule_29ddc9b31494_2 (e : Review) :
    assess check_29ddc9b31494_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_29ddc9b31494_2.term = .yes ∧
      ((e.description check_29ddc9b31494_2.meaning = .yes ∧ e.usage check_29ddc9b31494_2.term = .no) ∨
       (e.description check_29ddc9b31494_2.meaning = .no ∧ e.usage check_29ddc9b31494_2.term = .yes)) :=
  conflict_iff check_29ddc9b31494_2 e
example : tests check_29ddc9b31494_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第二条（节选）　本办法所称的民族自治地方是指自治州、自治县。
本法规术语与完整定义的双向比对
-/
def check_f6470282491c_2 : Rule :=
  ⟨"民族自治地方", "自治州、自治县"⟩
theorem rule_f6470282491c_2 (e : Review) :
    assess check_f6470282491c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f6470282491c_2.term = .yes ∧
      ((e.description check_f6470282491c_2.meaning = .yes ∧ e.usage check_f6470282491c_2.term = .no) ∨
       (e.description check_f6470282491c_2.meaning = .no ∧ e.usage check_f6470282491c_2.term = .yes)) :=
  conflict_iff check_f6470282491c_2 e
example : tests check_f6470282491c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第二条（节选）　本条例所称家庭教育，是指父母或者其他监护人为促进未成年人全面健康成长，对其实施的道德品质、身体素质、心理健康、生活技能、文化修养、行为习惯等方面的培育、引导和影响。
本法规术语与完整定义的双向比对
-/
def check_d0a85bb772f3_2 : Rule :=
  ⟨"家庭教育", "父母或者其他监护人为促进未成年人全面健康成长，对其实施的道德品质、身体素质、心理健康、生活技能、文化修养、行为习惯等方面的培育、引导和影响"⟩
theorem rule_d0a85bb772f3_2 (e : Review) :
    assess check_d0a85bb772f3_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d0a85bb772f3_2.term = .yes ∧
      ((e.description check_d0a85bb772f3_2.meaning = .yes ∧ e.usage check_d0a85bb772f3_2.term = .no) ∨
       (e.description check_d0a85bb772f3_2.meaning = .no ∧ e.usage check_d0a85bb772f3_2.term = .yes)) :=
  conflict_iff check_d0a85bb772f3_2 e
example : tests check_d0a85bb772f3_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第四十三条（节选）　本条例所称学校，是指普通中小学校、中等职业学校、特殊教育学校、专门学校。
本法规术语与完整定义的双向比对
-/
def check_d0a85bb772f3_43 : Rule :=
  ⟨"学校", "普通中小学校、中等职业学校、特殊教育学校、专门学校"⟩
theorem rule_d0a85bb772f3_43 (e : Review) :
    assess check_d0a85bb772f3_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d0a85bb772f3_43.term = .yes ∧
      ((e.description check_d0a85bb772f3_43.meaning = .yes ∧ e.usage check_d0a85bb772f3_43.term = .no) ∨
       (e.description check_d0a85bb772f3_43.meaning = .no ∧ e.usage check_d0a85bb772f3_43.term = .yes)) :=
  conflict_iff check_d0a85bb772f3_43 e
example : tests check_d0a85bb772f3_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第三十三条（节选）　本条例所称用人单位，是指企业、个体经济组织、民办非企业单位及依法成立的合伙组织和基金会等组织，以及与职工建立了劳动关系的国家机关、事业单位和社会团体。
本法规术语与完整定义的双向比对
-/
def check_b1b055269ebd_33 : Rule :=
  ⟨"用人单位", "企业、个体经济组织、民办非企业单位及依法成立的合伙组织和基金会等组织，以及与职工建立了劳动关系的国家机关、事业单位和社会团体"⟩
theorem rule_b1b055269ebd_33 (e : Review) :
    assess check_b1b055269ebd_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b1b055269ebd_33.term = .yes ∧
      ((e.description check_b1b055269ebd_33.meaning = .yes ∧ e.usage check_b1b055269ebd_33.term = .no) ∨
       (e.description check_b1b055269ebd_33.meaning = .no ∧ e.usage check_b1b055269ebd_33.term = .yes)) :=
  conflict_iff check_b1b055269ebd_33 e
example : tests check_b1b055269ebd_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第三条（节选）　本条例所称建设工程质量，是指在法律、法规、规章、技术标准、批准的设计文件和依法订立的合同中，对建设工程以及建设工程中使用的建筑材料、建筑构配件、设备的安全、适用、耐久、经济、美观，体现地方特点和民族特色等综合要求。
本法规术语与完整定义的双向比对
-/
def check_4b13c7f8c6f2_3 : Rule :=
  ⟨"建设工程质量", "在法律、法规、规章、技术标准、批准的设计文件和依法订立的合同中，对建设工程以及建设工程中使用的建筑材料、建筑构配件、设备的安全、适用、耐久、经济、美观，体现地方特点和民族特色等综合要求"⟩
theorem rule_4b13c7f8c6f2_3 (e : Review) :
    assess check_4b13c7f8c6f2_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4b13c7f8c6f2_3.term = .yes ∧
      ((e.description check_4b13c7f8c6f2_3.meaning = .yes ∧ e.usage check_4b13c7f8c6f2_3.term = .no) ∨
       (e.description check_4b13c7f8c6f2_3.meaning = .no ∧ e.usage check_4b13c7f8c6f2_3.term = .yes)) :=
  conflict_iff check_4b13c7f8c6f2_3 e
example : tests check_4b13c7f8c6f2_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第三条（节选）　本条例所称建设工程造价，是指建设工程从立项到竣工验收交付使用所需的全部费用，包括项目前期费、建筑安装工程费、设备及工器具购置费、预备费、工程建设移民安迁等其他费、建设期银行贷款利息和固定资产投资方向调节税等。
本法规术语与完整定义的双向比对
-/
def check_1822cd00a144_3 : Rule :=
  ⟨"建设工程造价", "建设工程从立项到竣工验收交付使用所需的全部费用，包括项目前期费、建筑安装工程费、设备及工器具购置费、预备费、工程建设移民安迁等其他费、建设期银行贷款利息和固定资产投资方向调节税等"⟩
theorem rule_1822cd00a144_3 (e : Review) :
    assess check_1822cd00a144_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1822cd00a144_3.term = .yes ∧
      ((e.description check_1822cd00a144_3.meaning = .yes ∧ e.usage check_1822cd00a144_3.term = .no) ∨
       (e.description check_1822cd00a144_3.meaning = .no ∧ e.usage check_1822cd00a144_3.term = .yes)) :=
  conflict_iff check_1822cd00a144_3 e
example : tests check_1822cd00a144_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第七十四条（节选）　本条例所称原住居民已拆迁待安置的项目是指小凹下坝隔河、明星、孤山牛摩、海关海镜、海口5个片区棚改暨生态移民项目。
本法规术语与完整定义的双向比对
-/
def check_825220ef7a38_74 : Rule :=
  ⟨"原住居民已拆迁待安置的项目", "小凹下坝隔河、明星、孤山牛摩、海关海镜、海口5个片区棚改暨生态移民项目"⟩
theorem rule_825220ef7a38_74 (e : Review) :
    assess check_825220ef7a38_74 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_825220ef7a38_74.term = .yes ∧
      ((e.description check_825220ef7a38_74.meaning = .yes ∧ e.usage check_825220ef7a38_74.term = .no) ∨
       (e.description check_825220ef7a38_74.meaning = .no ∧ e.usage check_825220ef7a38_74.term = .yes)) :=
  conflict_iff check_825220ef7a38_74 e
example : tests check_825220ef7a38_74 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第二条（节选）　本条例所称人员编制，是指机构编制管理机关核定的国家机关和事业单位的人员数额和领导职数。
本法规术语与完整定义的双向比对
-/
def check_9e3bf129cc3b_2 : Rule :=
  ⟨"人员编制", "机构编制管理机关核定的国家机关和事业单位的人员数额和领导职数"⟩
theorem rule_9e3bf129cc3b_2 (e : Review) :
    assess check_9e3bf129cc3b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9e3bf129cc3b_2.term = .yes ∧
      ((e.description check_9e3bf129cc3b_2.meaning = .yes ∧ e.usage check_9e3bf129cc3b_2.term = .no) ∨
       (e.description check_9e3bf129cc3b_2.meaning = .no ∧ e.usage check_9e3bf129cc3b_2.term = .yes)) :=
  conflict_iff check_9e3bf129cc3b_2 e
example : tests check_9e3bf129cc3b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第三条（节选）　本条例所称气候资源，是指能被人类生产和生活所利用的太阳光照、热量、云水、风、大气成分等自然物质和能量。
本法规术语与完整定义的双向比对
-/
def check_4ee527aa9bcb_3 : Rule :=
  ⟨"气候资源", "能被人类生产和生活所利用的太阳光照、热量、云水、风、大气成分等自然物质和能量"⟩
theorem rule_4ee527aa9bcb_3 (e : Review) :
    assess check_4ee527aa9bcb_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4ee527aa9bcb_3.term = .yes ∧
      ((e.description check_4ee527aa9bcb_3.meaning = .yes ∧ e.usage check_4ee527aa9bcb_3.term = .no) ∨
       (e.description check_4ee527aa9bcb_3.meaning = .no ∧ e.usage check_4ee527aa9bcb_3.term = .yes)) :=
  conflict_iff check_4ee527aa9bcb_3 e
example : tests check_4ee527aa9bcb_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第二条（节选）　本条例所称清洁生产，是指不断采取改进设计、使用清洁的能源和原料、采用先进的工艺技术与设备、改善管理、综合利用等措施，从源头削减污染，提高资源利用效率，减少或者避免生产、服务和产品使用过程中污染物的产生和排放，以减轻或者消除对人类健康和环境的危害。
本法规术语与完整定义的双向比对
-/
def check_a63e96a1814e_2 : Rule :=
  ⟨"清洁生产", "不断采取改进设计、使用清洁的能源和原料、采用先进的工艺技术与设备、改善管理、综合利用等措施，从源头削减污染，提高资源利用效率，减少或者避免生产、服务和产品使用过程中污染物的产生和排放，以减轻或者消除对人类健康和环境的危害"⟩
theorem rule_a63e96a1814e_2 (e : Review) :
    assess check_a63e96a1814e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a63e96a1814e_2.term = .yes ∧
      ((e.description check_a63e96a1814e_2.meaning = .yes ∧ e.usage check_a63e96a1814e_2.term = .no) ∨
       (e.description check_a63e96a1814e_2.meaning = .no ∧ e.usage check_a63e96a1814e_2.term = .yes)) :=
  conflict_iff check_a63e96a1814e_2 e
example : tests check_a63e96a1814e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第三条（节选）　本条例所称的纳西族东巴文化是指纳西族世代相传的物质和非物质东巴文化表现形式，以及与之相关的实物和场所。
本法规术语与完整定义的双向比对
-/
def check_74fbb3b67dc7_3 : Rule :=
  ⟨"纳西族东巴文化", "纳西族世代相传的物质和非物质东巴文化表现形式，以及与之相关的实物和场所"⟩
theorem rule_74fbb3b67dc7_3 (e : Review) :
    assess check_74fbb3b67dc7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_74fbb3b67dc7_3.term = .yes ∧
      ((e.description check_74fbb3b67dc7_3.meaning = .yes ∧ e.usage check_74fbb3b67dc7_3.term = .no) ∨
       (e.description check_74fbb3b67dc7_3.meaning = .no ∧ e.usage check_74fbb3b67dc7_3.term = .yes)) :=
  conflict_iff check_74fbb3b67dc7_3 e
example : tests check_74fbb3b67dc7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第二条（节选）　本条例所称职业技能鉴定，是指按照国家职业技能标准，对劳动者职业技能进行考试、考核，认定其职业资格。
本法规术语与完整定义的双向比对
-/
def check_e4a7f96d9fec_2 : Rule :=
  ⟨"职业技能鉴定", "按照国家职业技能标准，对劳动者职业技能进行考试、考核，认定其职业资格"⟩
theorem rule_e4a7f96d9fec_2 (e : Review) :
    assess check_e4a7f96d9fec_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e4a7f96d9fec_2.term = .yes ∧
      ((e.description check_e4a7f96d9fec_2.meaning = .yes ∧ e.usage check_e4a7f96d9fec_2.term = .no) ∨
       (e.description check_e4a7f96d9fec_2.meaning = .no ∧ e.usage check_e4a7f96d9fec_2.term = .yes)) :=
  conflict_iff check_e4a7f96d9fec_2 e
example : tests check_e4a7f96d9fec_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第三条（节选）　本条例所称职工劳动权益，是指职工与用人单位建立、存续、解除、终止劳动人事关系中，依法享有的劳动权利及其相关的权利和利益。
本法规术语与完整定义的双向比对
-/
def check_64f566872831_3 : Rule :=
  ⟨"职工劳动权益", "职工与用人单位建立、存续、解除、终止劳动人事关系中，依法享有的劳动权利及其相关的权利和利益"⟩
theorem rule_64f566872831_3 (e : Review) :
    assess check_64f566872831_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_64f566872831_3.term = .yes ∧
      ((e.description check_64f566872831_3.meaning = .yes ∧ e.usage check_64f566872831_3.term = .no) ∨
       (e.description check_64f566872831_3.meaning = .no ∧ e.usage check_64f566872831_3.term = .yes)) :=
  conflict_iff check_64f566872831_3 e
example : tests check_64f566872831_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第五十八条（节选）　本条例所称的生命线工程，是指对社会生活、生产有重大影响的交通、通信、供水、排水、供电、供气、输油等工程。
本法规术语与完整定义的双向比对
-/
def check_d4cbab675a47_58 : Rule :=
  ⟨"生命线工程", "对社会生活、生产有重大影响的交通、通信、供水、排水、供电、供气、输油等工程"⟩
theorem rule_d4cbab675a47_58 (e : Review) :
    assess check_d4cbab675a47_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d4cbab675a47_58.term = .yes ∧
      ((e.description check_d4cbab675a47_58.meaning = .yes ∧ e.usage check_d4cbab675a47_58.term = .no) ∨
       (e.description check_d4cbab675a47_58.meaning = .no ∧ e.usage check_d4cbab675a47_58.term = .yes)) :=
  conflict_iff check_d4cbab675a47_58 e
example : tests check_d4cbab675a47_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文节选
第二条（节选）　本条例所称龙陵黄龙玉资源，是指蕴藏于云南省龙陵县境内，由地质作用形成的以二氧化硅为主的隐晶质、微显晶质矿物集合体，包括黄龙玉矿石及其加工产品。
本法规术语与完整定义的双向比对
-/
def check_abaa2ad4b8a0_2 : Rule :=
  ⟨"龙陵黄龙玉资源", "蕴藏于云南省龙陵县境内，由地质作用形成的以二氧化硅为主的隐晶质、微显晶质矿物集合体，包括黄龙玉矿石及其加工产品"⟩
theorem rule_abaa2ad4b8a0_2 (e : Review) :
    assess check_abaa2ad4b8a0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_abaa2ad4b8a0_2.term = .yes ∧
      ((e.description check_abaa2ad4b8a0_2.meaning = .yes ∧ e.usage check_abaa2ad4b8a0_2.term = .no) ∨
       (e.description check_abaa2ad4b8a0_2.meaning = .no ∧ e.usage check_abaa2ad4b8a0_2.term = .yes)) :=
  conflict_iff check_abaa2ad4b8a0_2 e
example : tests check_abaa2ad4b8a0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
