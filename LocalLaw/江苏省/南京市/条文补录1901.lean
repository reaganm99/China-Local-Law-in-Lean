import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第六条（节选）　鼓励和支持再生水、雨水等非常规水资源利用，推广节水新技术、新工艺，发展节水型工业、农业和服务业。
政策表述与事项
-/
def check_489c86034bc0_6 : Rule := ⟨"", [.encourage, .support], .none, "再生水、雨水等非常规水资源利用，推广节水新技术、新工艺，发展节水型工业、农业和服务业"⟩
theorem rule_489c86034bc0_6 (e : Evidence) (cs : List Claim) :
    review check_489c86034bc0_6 e cs = .matchesText ↔ applies check_489c86034bc0_6 e cs :=
  matches_iff check_489c86034bc0_6 e cs
example : tests check_489c86034bc0_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第三十三条（节选）　鼓励在高耗水工业、高耗水服务业、高效节水灌溉、供水管网漏损控制等领域以及公共机构、公共建筑，推行合同节水管理，分享节水效益，降低用水消耗。
政策表述与事项
-/
def check_489c86034bc0_33 : Rule := ⟨"", [.encourage], .none, "在高耗水工业、高耗水服务业、高效节水灌溉、供水管网漏损控制等领域以及公共机构、公共建筑，推行合同节水管理，分享节水效益，降低用水消耗"⟩
theorem rule_489c86034bc0_33 (e : Evidence) (cs : List Claim) :
    review check_489c86034bc0_33 e cs = .matchesText ↔ applies check_489c86034bc0_33 e cs :=
  matches_iff check_489c86034bc0_33 e cs
example : tests check_489c86034bc0_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第十三条（节选）　支持和鼓励社会力量依法举办中医医疗机构，发展具有中医药特色的专科医院、康复医院、护理院（站）等医疗机构以及医养结合机构，提供多层次、多样化中医药服务。
政策表述与事项
-/
def check_afaf7c9fd468_13 : Rule := ⟨"", [.support, .encourage], .none, "社会力量依法举办中医医疗机构，发展具有中医药特色的专科医院、康复医院、护理院（站）等医疗机构以及医养结合机构，提供多层次、多样化中医药服务"⟩
theorem rule_afaf7c9fd468_13 (e : Evidence) (cs : List Claim) :
    review check_afaf7c9fd468_13 e cs = .matchesText ↔ applies check_afaf7c9fd468_13 e cs :=
  matches_iff check_afaf7c9fd468_13 e cs
example : tests check_afaf7c9fd468_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第三十一条（节选）　支持政府举办的中医医疗机构以品牌、技术、人才、管理等优势资源与民政行政主管部门以及社会力量等开展合作，新建、托管、协作举办非营利性医养结合机构，为老年人提供中医药健康养老服务。
政策表述与事项
-/
def check_afaf7c9fd468_31 : Rule := ⟨"", [.support], .none, "政府举办的中医医疗机构以品牌、技术、人才、管理等优势资源与民政行政主管部门以及社会力量等开展合作，新建、托管、协作举办非营利性医养结合机构，为老年人提供中医药健康养老服务"⟩
theorem rule_afaf7c9fd468_31 (e : Evidence) (cs : List Claim) :
    review check_afaf7c9fd468_31 e cs = .matchesText ↔ applies check_afaf7c9fd468_31 e cs :=
  matches_iff check_afaf7c9fd468_31 e cs
example : tests check_afaf7c9fd468_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第十条（节选）　鼓励企业以委托研发、联合开发等多种形式，与高等院校、科研机构开展产学研合作，建立科技企业孵化器和科技企业加速器、产学研合作基地和中间试验基地等科技与产业对接平台，为技术转移提供资金、场地和信息等服务。
政策表述与事项
-/
def check_69fd8b4c0f87_10 : Rule := ⟨"", [.encourage], .none, "企业以委托研发、联合开发等多种形式，与高等院校、科研机构开展产学研合作，建立科技企业孵化器和科技企业加速器、产学研合作基地和中间试验基地等科技与产业对接平台，为技术转移提供资金、场地和信息等服务"⟩
theorem rule_69fd8b4c0f87_10 (e : Evidence) (cs : List Claim) :
    review check_69fd8b4c0f87_10 e cs = .matchesText ↔ applies check_69fd8b4c0f87_10 e cs :=
  matches_iff check_69fd8b4c0f87_10 e cs
example : tests check_69fd8b4c0f87_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第十一条（节选）　鼓励技术转移的供给方和需求方采取技术作价入股等多种对价方式开展技术转移，明确双方的权利义务，建立利益共享、风险共担的合作机制。
政策表述与事项
-/
def check_69fd8b4c0f87_11 : Rule := ⟨"", [.encourage], .none, "技术转移的供给方和需求方采取技术作价入股等多种对价方式开展技术转移，明确双方的权利义务，建立利益共享、风险共担的合作机制"⟩
theorem rule_69fd8b4c0f87_11 (e : Evidence) (cs : List Claim) :
    review check_69fd8b4c0f87_11 e cs = .matchesText ↔ applies check_69fd8b4c0f87_11 e cs :=
  matches_iff check_69fd8b4c0f87_11 e cs
example : tests check_69fd8b4c0f87_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第十四条（节选）　鼓励高等院校、科研机构以市场为导向，增加应用性技术的研发，适应企业需求。
政策表述与事项
-/
def check_69fd8b4c0f87_14 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构以市场为导向，增加应用性技术的研发，适应企业需求"⟩
theorem rule_69fd8b4c0f87_14 (e : Evidence) (cs : List Claim) :
    review check_69fd8b4c0f87_14 e cs = .matchesText ↔ applies check_69fd8b4c0f87_14 e cs :=
  matches_iff check_69fd8b4c0f87_14 e cs
example : tests check_69fd8b4c0f87_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第十五条（节选）　鼓励企业在不涉及国家安全、不损害国家利益的前提下与国外企业进行技术交换，开展技术合作，引进、消化国外先进技术。
政策表述与事项
-/
def check_69fd8b4c0f87_15 : Rule := ⟨"", [.encourage], .none, "企业在不涉及国家安全、不损害国家利益的前提下与国外企业进行技术交换，开展技术合作，引进、消化国外先进技术"⟩
theorem rule_69fd8b4c0f87_15 (e : Evidence) (cs : List Claim) :
    review check_69fd8b4c0f87_15 e cs = .matchesText ↔ applies check_69fd8b4c0f87_15 e cs :=
  matches_iff check_69fd8b4c0f87_15 e cs
example : tests check_69fd8b4c0f87_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第十七条（节选）　鼓励高等院校、科研机构、企业开放实验设备、设施，为技术转移提供服务。
政策表述与事项
-/
def check_69fd8b4c0f87_17 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构、企业开放实验设备、设施，为技术转移提供服务"⟩
theorem rule_69fd8b4c0f87_17 (e : Evidence) (cs : List Claim) :
    review check_69fd8b4c0f87_17 e cs = .matchesText ↔ applies check_69fd8b4c0f87_17 e cs :=
  matches_iff check_69fd8b4c0f87_17 e cs
example : tests check_69fd8b4c0f87_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第十九条（节选）　鼓励建立区域性技术产权交易机构，促进区域技术转移。
政策表述与事项
-/
def check_69fd8b4c0f87_19 : Rule := ⟨"", [.encourage], .none, "建立区域性技术产权交易机构，促进区域技术转移"⟩
theorem rule_69fd8b4c0f87_19 (e : Evidence) (cs : List Claim) :
    review check_69fd8b4c0f87_19 e cs = .matchesText ↔ applies check_69fd8b4c0f87_19 e cs :=
  matches_iff check_69fd8b4c0f87_19 e cs
example : tests check_69fd8b4c0f87_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第二十二条（节选）　鼓励律师事务所、会计师事务所以及资产评估、知识产权、技术经纪等服务机构依法为技术转移提供服务，其合法收益受保护。
政策表述与事项
-/
def check_69fd8b4c0f87_22 : Rule := ⟨"", [.encourage], .none, "律师事务所、会计师事务所以及资产评估、知识产权、技术经纪等服务机构依法为技术转移提供服务，其合法收益受保护"⟩
theorem rule_69fd8b4c0f87_22 (e : Evidence) (cs : List Claim) :
    review check_69fd8b4c0f87_22 e cs = .matchesText ↔ applies check_69fd8b4c0f87_22 e cs :=
  matches_iff check_69fd8b4c0f87_22 e cs
example : tests check_69fd8b4c0f87_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第二十三条（节选）　鼓励金融机构开展知识产权质押等金融业务创新，为企业技术转移提供融资服务。
政策表述与事项
-/
def check_69fd8b4c0f87_23 : Rule := ⟨"", [.encourage], .none, "金融机构开展知识产权质押等金融业务创新，为企业技术转移提供融资服务"⟩
theorem rule_69fd8b4c0f87_23 (e : Evidence) (cs : List Claim) :
    review check_69fd8b4c0f87_23 e cs = .matchesText ↔ applies check_69fd8b4c0f87_23 e cs :=
  matches_iff check_69fd8b4c0f87_23 e cs
example : tests check_69fd8b4c0f87_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第二十四条（节选）　鼓励各类资本参与科技企业孵化器等科技创新载体建设，为初创阶段科技型中小企业提供场地、仪器设备、融资、信息、法律等服务，促进技术转移。
政策表述与事项
-/
def check_69fd8b4c0f87_24 : Rule := ⟨"", [.encourage], .none, "各类资本参与科技企业孵化器等科技创新载体建设，为初创阶段科技型中小企业提供场地、仪器设备、融资、信息、法律等服务，促进技术转移"⟩
theorem rule_69fd8b4c0f87_24 (e : Evidence) (cs : List Claim) :
    review check_69fd8b4c0f87_24 e cs = .matchesText ↔ applies check_69fd8b4c0f87_24 e cs :=
  matches_iff check_69fd8b4c0f87_24 e cs
example : tests check_69fd8b4c0f87_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第二十六条（节选）　鼓励技术转移行业协会开展行业信誉评价和标准化服务，优化资源组合，提升技术转移服务机构的服务水平和社会公信力。
政策表述与事项
-/
def check_69fd8b4c0f87_26 : Rule := ⟨"", [.encourage], .none, "技术转移行业协会开展行业信誉评价和标准化服务，优化资源组合，提升技术转移服务机构的服务水平和社会公信力"⟩
theorem rule_69fd8b4c0f87_26 (e : Evidence) (cs : List Claim) :
    review check_69fd8b4c0f87_26 e cs = .matchesText ↔ applies check_69fd8b4c0f87_26 e cs :=
  matches_iff check_69fd8b4c0f87_26 e cs
example : tests check_69fd8b4c0f87_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第三十一条（节选）　支持和鼓励国内外科技人才携带技术成果在本市转化，优先引进掌握关键技术，具有先进管理经验的人才、紧缺的科技创新创业人才、带动重点产业取得重大突破的科技人才，并给予项目资助。
政策表述与事项
-/
def check_69fd8b4c0f87_31 : Rule := ⟨"", [.support, .encourage], .none, "国内外科技人才携带技术成果在本市转化，优先引进掌握关键技术，具有先进管理经验的人才、紧缺的科技创新创业人才、带动重点产业取得重大突破的科技人才，并给予项目资助"⟩
theorem rule_69fd8b4c0f87_31 (e : Evidence) (cs : List Claim) :
    review check_69fd8b4c0f87_31 e cs = .matchesText ↔ applies check_69fd8b4c0f87_31 e cs :=
  matches_iff check_69fd8b4c0f87_31 e cs
example : tests check_69fd8b4c0f87_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第十五条（节选）　鼓励集体经济组织、村民委员会或者村民小组利用闲置的厂房、村办学校、公共设施、集体用房等，设置或者改造为养老服务设施。
政策表述与事项
-/
def check_bec7f38206cb_15 : Rule := ⟨"", [.encourage], .none, "集体经济组织、村民委员会或者村民小组利用闲置的厂房、村办学校、公共设施、集体用房等，设置或者改造为养老服务设施"⟩
theorem rule_bec7f38206cb_15 (e : Evidence) (cs : List Claim) :
    review check_bec7f38206cb_15 e cs = .matchesText ↔ applies check_bec7f38206cb_15 e cs :=
  matches_iff check_bec7f38206cb_15 e cs
example : tests check_bec7f38206cb_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第二十二条（节选）　鼓励国家机关、人民团体和企业事业单位开放所属场所，为邻近社区的老年人提供就餐、文化、娱乐、健身等服务。
政策表述与事项
-/
def check_bec7f38206cb_22 : Rule := ⟨"", [.encourage], .none, "国家机关、人民团体和企业事业单位开放所属场所，为邻近社区的老年人提供就餐、文化、娱乐、健身等服务"⟩
theorem rule_bec7f38206cb_22 (e : Evidence) (cs : List Claim) :
    review check_bec7f38206cb_22 e cs = .matchesText ↔ applies check_bec7f38206cb_22 e cs :=
  matches_iff check_bec7f38206cb_22 e cs
example : tests check_bec7f38206cb_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第二十七条（节选）　鼓励养老服务组织按照养老机构服务内容和标准，在失智、失能、半失能老年人家中，设置家庭照护床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供全天二十四小时规范化、专业化养老服务。
政策表述与事项
-/
def check_bec7f38206cb_27 : Rule := ⟨"", [.encourage], .none, "养老服务组织按照养老机构服务内容和标准，在失智、失能、半失能老年人家中，设置家庭照护床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供全天二十四小时规范化、专业化养老服务"⟩
theorem rule_bec7f38206cb_27 (e : Evidence) (cs : List Claim) :
    review check_bec7f38206cb_27 e cs = .matchesText ↔ applies check_bec7f38206cb_27 e cs :=
  matches_iff check_bec7f38206cb_27 e cs
example : tests check_bec7f38206cb_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第五十一条（节选）　支持职业院校（含技工学校）建设养老服务实训基地，在养老服务组织、医疗机构设立教学实习基地。
政策表述与事项
-/
def check_bec7f38206cb_51 : Rule := ⟨"", [.support], .none, "职业院校（含技工学校）建设养老服务实训基地，在养老服务组织、医疗机构设立教学实习基地"⟩
theorem rule_bec7f38206cb_51 (e : Evidence) (cs : List Claim) :
    review check_bec7f38206cb_51 e cs = .matchesText ↔ applies check_bec7f38206cb_51 e cs :=
  matches_iff check_bec7f38206cb_51 e cs
example : tests check_bec7f38206cb_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第二十六条（节选）　鼓励并支持农田节水灌溉，推行工程节水灌溉措施，推广节水灌溉技术，降低单位面积灌溉用水量，提高水资源利用效率。
政策表述与事项
-/
def check_48671c1c494c_26 : Rule := ⟨"", [.encourage, .support], .none, "农田节水灌溉，推行工程节水灌溉措施，推广节水灌溉技术，降低单位面积灌溉用水量，提高水资源利用效率"⟩
theorem rule_48671c1c494c_26 (e : Evidence) (cs : List Claim) :
    review check_48671c1c494c_26 e cs = .matchesText ↔ applies check_48671c1c494c_26 e cs :=
  matches_iff check_48671c1c494c_26 e cs
example : tests check_48671c1c494c_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第十八条（节选）　鼓励华侨及其投资企业在本市开展专利申请、商标注册和著作权登记等活动，依法维护知识产权申请人、权利人和其他当事人的合法权益。
政策表述与事项
-/
def check_1e1b99f27bb0_18 : Rule := ⟨"", [.encourage], .none, "华侨及其投资企业在本市开展专利申请、商标注册和著作权登记等活动，依法维护知识产权申请人、权利人和其他当事人的合法权益"⟩
theorem rule_1e1b99f27bb0_18 (e : Evidence) (cs : List Claim) :
    review check_1e1b99f27bb0_18 e cs = .matchesText ↔ applies check_1e1b99f27bb0_18 e cs :=
  matches_iff check_1e1b99f27bb0_18 e cs
example : tests check_1e1b99f27bb0_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第十六条（节选）　鼓励和支持文化科研机构、高等学校、组织以及专家学者开展与南朝陵墓石刻相关的科学研究，撰写、收集、整理、编纂和出版与南朝陵墓石刻相关的研究成果。
政策表述与事项
-/
def check_d871679cdd1c_16 : Rule := ⟨"", [.encourage, .support], .none, "文化科研机构、高等学校、组织以及专家学者开展与南朝陵墓石刻相关的科学研究，撰写、收集、整理、编纂和出版与南朝陵墓石刻相关的研究成果"⟩
theorem rule_d871679cdd1c_16 (e : Evidence) (cs : List Claim) :
    review check_d871679cdd1c_16 e cs = .matchesText ↔ applies check_d871679cdd1c_16 e cs :=
  matches_iff check_d871679cdd1c_16 e cs
example : tests check_d871679cdd1c_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第三十四条（节选）　鼓励生产者开展产品生态设计，加强资源回收利用。
政策表述与事项
-/
def check_121b064c85d5_34 : Rule := ⟨"", [.encourage], .none, "生产者开展产品生态设计，加强资源回收利用"⟩
theorem rule_121b064c85d5_34 (e : Evidence) (cs : List Claim) :
    review check_121b064c85d5_34 e cs = .matchesText ↔ applies check_121b064c85d5_34 e cs :=
  matches_iff check_121b064c85d5_34 e cs
example : tests check_121b064c85d5_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第三十八条（节选）　鼓励和支持以南京大屠杀历史为题材，弘扬爱国主义精神的优秀文学艺术作品、广播电视节目以及其他出版物的创作和宣传推广。
政策表述与事项
-/
def check_b818cb4a569f_38 : Rule := ⟨"", [.encourage, .support], .none, "以南京大屠杀历史为题材，弘扬爱国主义精神的优秀文学艺术作品、广播电视节目以及其他出版物的创作和宣传推广"⟩
theorem rule_b818cb4a569f_38 (e : Evidence) (cs : List Claim) :
    review check_b818cb4a569f_38 e cs = .matchesText ↔ applies check_b818cb4a569f_38 e cs :=
  matches_iff check_b818cb4a569f_38 e cs
example : tests check_b818cb4a569f_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第三十一条（节选）　鼓励社会力量参与地下文物保护工程、技术保护、文物监控监测、检查巡查、安全保卫等工作，通过政府购买服务方式引入第三方社会服务，提高地下文物保护水平。
政策表述与事项
-/
def check_e5fb432bb24b_31 : Rule := ⟨"", [.encourage], .none, "社会力量参与地下文物保护工程、技术保护、文物监控监测、检查巡查、安全保卫等工作，通过政府购买服务方式引入第三方社会服务，提高地下文物保护水平"⟩
theorem rule_e5fb432bb24b_31 (e : Evidence) (cs : List Claim) :
    review check_e5fb432bb24b_31 e cs = .matchesText ↔ applies check_e5fb432bb24b_31 e cs :=
  matches_iff check_e5fb432bb24b_31 e cs
example : tests check_e5fb432bb24b_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第十一条（节选）　鼓励单位和个人为最低生活保障提供捐赠、资助，开展扶贫济困活动，对最低生活保障对象给予关心和帮助。
政策表述与事项
-/
def check_70a9780dd790_11 : Rule := ⟨"", [.encourage], .none, "单位和个人为最低生活保障提供捐赠、资助，开展扶贫济困活动，对最低生活保障对象给予关心和帮助"⟩
theorem rule_70a9780dd790_11 (e : Evidence) (cs : List Claim) :
    review check_70a9780dd790_11 e cs = .matchesText ↔ applies check_70a9780dd790_11 e cs :=
  matches_iff check_70a9780dd790_11 e cs
example : tests check_70a9780dd790_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第十三条（节选）　鼓励城市管理相关部门创新机制，吸收公众参与城市治理，采取定期召开联席会议等形式与社会组织之间建立经常、有效的沟通和联系。
政策表述与事项
-/
def check_d8a6dd6de064_13 : Rule := ⟨"", [.encourage], .none, "城市管理相关部门创新机制，吸收公众参与城市治理，采取定期召开联席会议等形式与社会组织之间建立经常、有效的沟通和联系"⟩
theorem rule_d8a6dd6de064_13 (e : Evidence) (cs : List Claim) :
    review check_d8a6dd6de064_13 e cs = .matchesText ↔ applies check_d8a6dd6de064_13 e cs :=
  matches_iff check_d8a6dd6de064_13 e cs
example : tests check_d8a6dd6de064_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第二十六条（节选）　鼓励采取政府主导、市场运作的方式，对风景名胜区内不可移动文物、历史建筑、规划控制建筑及其他风貌建筑开展保护性利用，对其他建（构）筑物和配套设施进行更新改造，保持建筑原有格局和风貌，并提供体验式居住、特色手工、展示陈列、旅游体验等服务。
政策表述与事项
-/
def check_76c6519fcf02_26 : Rule := ⟨"", [.encourage], .none, "采取政府主导、市场运作的方式，对风景名胜区内不可移动文物、历史建筑、规划控制建筑及其他风貌建筑开展保护性利用，对其他建（构）筑物和配套设施进行更新改造，保持建筑原有格局和风貌，并提供体验式居住、特色手工、展示陈列、旅游体验等服务"⟩
theorem rule_76c6519fcf02_26 (e : Evidence) (cs : List Claim) :
    review check_76c6519fcf02_26 e cs = .matchesText ↔ applies check_76c6519fcf02_26 e cs :=
  matches_iff check_76c6519fcf02_26 e cs
example : tests check_76c6519fcf02_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第二十五条（节选）　鼓励女性人才的培养、成长发展，发挥女性在人才强市建设中的作用。
政策表述与事项
-/
def check_b4f23f7b5c93_25 : Rule := ⟨"", [.encourage], .none, "女性人才的培养、成长发展，发挥女性在人才强市建设中的作用"⟩
theorem rule_b4f23f7b5c93_25 (e : Evidence) (cs : List Claim) :
    review check_b4f23f7b5c93_25 e cs = .matchesText ↔ applies check_b4f23f7b5c93_25 e cs :=
  matches_iff check_b4f23f7b5c93_25 e cs
example : tests check_b4f23f7b5c93_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第四十五条（节选）　鼓励男女双方在结婚登记前，共同进行医学检查或者相关健康体检。
政策表述与事项
-/
def check_b4f23f7b5c93_45 : Rule := ⟨"", [.encourage], .none, "男女双方在结婚登记前，共同进行医学检查或者相关健康体检"⟩
theorem rule_b4f23f7b5c93_45 (e : Evidence) (cs : List Claim) :
    review check_b4f23f7b5c93_45 e cs = .matchesText ↔ applies check_b4f23f7b5c93_45 e cs :=
  matches_iff check_b4f23f7b5c93_45 e cs
example : tests check_b4f23f7b5c93_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第二十二条（节选）　鼓励通过跨界合作、连锁经营、挂牌上市等方式，加快培育具有行业标杆和引领效应的品牌员工制家政服务机构。
政策表述与方式
-/
def check_592ed8f3fb06_22 : Rule := ⟨"", [.encourage], .method "通过跨界合作、连锁经营、挂牌上市等方式", "加快培育具有行业标杆和引领效应的品牌员工制家政服务机构"⟩
theorem rule_592ed8f3fb06_22 (e : Evidence) (cs : List Claim) :
    review check_592ed8f3fb06_22 e cs = .matchesText ↔ applies check_592ed8f3fb06_22 e cs :=
  matches_iff check_592ed8f3fb06_22 e cs
example : tests check_592ed8f3fb06_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第三十三条（节选）　支持家政服务机构与社区载体融合共享，结合城乡社区服务体系建设，推进社区家政服务发展。
政策表述与事项
-/
def check_592ed8f3fb06_33 : Rule := ⟨"", [.support], .none, "家政服务机构与社区载体融合共享，结合城乡社区服务体系建设，推进社区家政服务发展"⟩
theorem rule_592ed8f3fb06_33 (e : Evidence) (cs : List Claim) :
    review check_592ed8f3fb06_33 e cs = .matchesText ↔ applies check_592ed8f3fb06_33 e cs :=
  matches_iff check_592ed8f3fb06_33 e cs
example : tests check_592ed8f3fb06_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第三十四条（节选）　支持依托社区综合服务、居家养老服务、日间照料、托育、老年人助餐、残疾人托养等现有社区服务设施开展家政服务，推动家政服务延展行业范围，与社区养老托幼、生活服务、商业服务等融合发展，满足居民对身边家政服务的需求。
政策表述与事项
-/
def check_592ed8f3fb06_34 : Rule := ⟨"", [.support], .none, "依托社区综合服务、居家养老服务、日间照料、托育、老年人助餐、残疾人托养等现有社区服务设施开展家政服务，推动家政服务延展行业范围，与社区养老托幼、生活服务、商业服务等融合发展，满足居民对身边家政服务的需求"⟩
theorem rule_592ed8f3fb06_34 (e : Evidence) (cs : List Claim) :
    review check_592ed8f3fb06_34 e cs = .matchesText ↔ applies check_592ed8f3fb06_34 e cs :=
  matches_iff check_592ed8f3fb06_34 e cs
example : tests check_592ed8f3fb06_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第三十六条（节选）　支持家政服务机构通过社区信息平台，提供具有社区特点的菜单式家政服务产品。
政策表述与事项
-/
def check_592ed8f3fb06_36 : Rule := ⟨"", [.support], .none, "家政服务机构通过社区信息平台，提供具有社区特点的菜单式家政服务产品"⟩
theorem rule_592ed8f3fb06_36 (e : Evidence) (cs : List Claim) :
    review check_592ed8f3fb06_36 e cs = .matchesText ↔ applies check_592ed8f3fb06_36 e cs :=
  matches_iff check_592ed8f3fb06_36 e cs
example : tests check_592ed8f3fb06_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第九条（节选）　鼓励律师创新开发法律服务产品，为经济和社会发展提供优质法律服务。
政策表述与事项
-/
def check_b837f99564d0_9 : Rule := ⟨"", [.encourage], .none, "律师创新开发法律服务产品，为经济和社会发展提供优质法律服务"⟩
theorem rule_b837f99564d0_9 (e : Evidence) (cs : List Claim) :
    review check_b837f99564d0_9 e cs = .matchesText ↔ applies check_b837f99564d0_9 e cs :=
  matches_iff check_b837f99564d0_9 e cs
example : tests check_b837f99564d0_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第十七条（节选）　鼓励和支持律师参与基层社会治理，为基层群众、组织提供法律咨询、法律援助指引、矛盾纠纷化解等法律服务，推动基层治理法治化。
政策表述与事项
-/
def check_b837f99564d0_17 : Rule := ⟨"", [.encourage, .support], .none, "律师参与基层社会治理，为基层群众、组织提供法律咨询、法律援助指引、矛盾纠纷化解等法律服务，推动基层治理法治化"⟩
theorem rule_b837f99564d0_17 (e : Evidence) (cs : List Claim) :
    review check_b837f99564d0_17 e cs = .matchesText ↔ applies check_b837f99564d0_17 e cs :=
  matches_iff check_b837f99564d0_17 e cs
example : tests check_b837f99564d0_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第十九条（节选）　鼓励律师参与法治化营商环境建设，协助制定优化营商环境有关政策和措施，在公平竞争审查、知识产权保护、国际商事调解等方面发挥作用，推动构建公平诚信的市场竞争环境。
政策表述与事项
-/
def check_b837f99564d0_19 : Rule := ⟨"", [.encourage], .none, "律师参与法治化营商环境建设，协助制定优化营商环境有关政策和措施，在公平竞争审查、知识产权保护、国际商事调解等方面发挥作用，推动构建公平诚信的市场竞争环境"⟩
theorem rule_b837f99564d0_19 (e : Evidence) (cs : List Claim) :
    review check_b837f99564d0_19 e cs = .matchesText ↔ applies check_b837f99564d0_19 e cs :=
  matches_iff check_b837f99564d0_19 e cs
example : tests check_b837f99564d0_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第十条（节选）　鼓励通过技术交易会、技术信息发布会、网上技术信息发布或者交易等途径，采用技术成果入股、技术产权转让、技术招标投标、技术拍卖等形式开展技术交易活动。
政策表述与方式
-/
def check_6746d94ace10_10 : Rule := ⟨"", [.encourage], .method "通过技术交易会、技术信息发布会、网上技术信息发布或者交易等途径", "采用技术成果入股、技术产权转让、技术招标投标、技术拍卖等形式开展技术交易活动"⟩
theorem rule_6746d94ace10_10 (e : Evidence) (cs : List Claim) :
    review check_6746d94ace10_10 e cs = .matchesText ↔ applies check_6746d94ace10_10 e cs :=
  matches_iff check_6746d94ace10_10 e cs
example : tests check_6746d94ace10_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第十五条（节选）　鼓励技术交易服务机构为技术成果入股、高新技术企业技术产权转让以及有技术参与的并购等提供服务，促进技术成果与其他要素的结合。
政策表述与事项
-/
def check_6746d94ace10_15 : Rule := ⟨"", [.encourage], .none, "技术交易服务机构为技术成果入股、高新技术企业技术产权转让以及有技术参与的并购等提供服务，促进技术成果与其他要素的结合"⟩
theorem rule_6746d94ace10_15 (e : Evidence) (cs : List Claim) :
    review check_6746d94ace10_15 e cs = .matchesText ↔ applies check_6746d94ace10_15 e cs :=
  matches_iff check_6746d94ace10_15 e cs
example : tests check_6746d94ace10_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第二十八条（节选）　鼓励利用财政性资金设立的科学技术基金项目或者科学技术计划项目的授权承担者依法取得的科学技术成果，依法进入技术市场交易。
政策表述与事项
-/
def check_6746d94ace10_28 : Rule := ⟨"", [.encourage], .none, "利用财政性资金设立的科学技术基金项目或者科学技术计划项目的授权承担者依法取得的科学技术成果，依法进入技术市场交易"⟩
theorem rule_6746d94ace10_28 (e : Evidence) (cs : List Claim) :
    review check_6746d94ace10_28 e cs = .matchesText ↔ applies check_6746d94ace10_28 e cs :=
  matches_iff check_6746d94ace10_28 e cs
example : tests check_6746d94ace10_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第六条（节选）　鼓励开展排水和污水处理科学技术研究，推广应用先进技术、工艺、设备和材料，促进污水的再生利用和污泥、雨水的资源化利用，提高排水和污水处理能力。
政策表述与事项
-/
def check_6c0d80ebec7c_6 : Rule := ⟨"", [.encourage], .none, "开展排水和污水处理科学技术研究，推广应用先进技术、工艺、设备和材料，促进污水的再生利用和污泥、雨水的资源化利用，提高排水和污水处理能力"⟩
theorem rule_6c0d80ebec7c_6 (e : Evidence) (cs : List Claim) :
    review check_6c0d80ebec7c_6 e cs = .matchesText ↔ applies check_6c0d80ebec7c_6 e cs :=
  matches_iff check_6c0d80ebec7c_6 e cs
example : tests check_6c0d80ebec7c_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第四十五条（节选）　鼓励和支持国家机关、企事业单位和其他组织利用本单位场所和设施设立爱心服务点、公益阅读点、漂流书箱，为环卫工人等户外劳动者提供饮用水、餐食加热、遮风避雨、看书读报等便利服务。
政策表述与事项
-/
def check_df0d94c62513_45 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企事业单位和其他组织利用本单位场所和设施设立爱心服务点、公益阅读点、漂流书箱，为环卫工人等户外劳动者提供饮用水、餐食加热、遮风避雨、看书读报等便利服务"⟩
theorem rule_df0d94c62513_45 (e : Evidence) (cs : List Claim) :
    review check_df0d94c62513_45 e cs = .matchesText ↔ applies check_df0d94c62513_45 e cs :=
  matches_iff check_df0d94c62513_45 e cs
example : tests check_df0d94c62513_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第六条（节选）　鼓励和支持旅游行业组织制定行业经营规范和服务标准，加强行业自律，促进旅游经营者诚信经营；
政策表述与事项
-/
def check_f4392cc579cb_6 : Rule := ⟨"", [.encourage, .support], .none, "旅游行业组织制定行业经营规范和服务标准，加强行业自律，促进旅游经营者诚信经营"⟩
theorem rule_f4392cc579cb_6 (e : Evidence) (cs : List Claim) :
    review check_f4392cc579cb_6 e cs = .matchesText ↔ applies check_f4392cc579cb_6 e cs :=
  matches_iff check_f4392cc579cb_6 e cs
example : tests check_f4392cc579cb_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第十一条（节选）　鼓励和支持有条件的景区发展旅游演艺项目、开放夜间旅游，丰富秦淮灯会、国际梅花节等品牌节庆活动。
政策表述与资格
-/
def check_f4392cc579cb_11 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "景区发展旅游演艺项目、开放夜间旅游，丰富秦淮灯会、国际梅花节等品牌节庆活动"⟩
theorem rule_f4392cc579cb_11 (e : Evidence) (cs : List Claim) :
    review check_f4392cc579cb_11 e cs = .matchesText ↔ applies check_f4392cc579cb_11 e cs :=
  matches_iff check_f4392cc579cb_11 e cs
example : tests check_f4392cc579cb_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第十二条（节选）　鼓励、支持单位和个人依托本市资源优势举办文化演出，创作文学、影视、音乐、戏剧等文化艺术作品。
政策表述与事项
-/
def check_f4392cc579cb_12 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人依托本市资源优势举办文化演出，创作文学、影视、音乐、戏剧等文化艺术作品"⟩
theorem rule_f4392cc579cb_12 (e : Evidence) (cs : List Claim) :
    review check_f4392cc579cb_12 e cs = .matchesText ↔ applies check_f4392cc579cb_12 e cs :=
  matches_iff check_f4392cc579cb_12 e cs
example : tests check_f4392cc579cb_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第十九条（节选）　引导社会资本进入旅游领域，开发旅游资源，兴办旅游企业。
政策表述与事项
-/
def check_f4392cc579cb_19 : Rule := ⟨"", [.guide], .none, "社会资本进入旅游领域，开发旅游资源，兴办旅游企业"⟩
theorem rule_f4392cc579cb_19 (e : Evidence) (cs : List Claim) :
    review check_f4392cc579cb_19 e cs = .matchesText ↔ applies check_f4392cc579cb_19 e cs :=
  matches_iff check_f4392cc579cb_19 e cs
example : tests check_f4392cc579cb_19 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第二十六条（节选）　鼓励旅游经营者实行服务质量标准化管理，按照有关规定取得质量标准等级。
政策表述与事项
-/
def check_f4392cc579cb_26 : Rule := ⟨"", [.encourage], .none, "旅游经营者实行服务质量标准化管理，按照有关规定取得质量标准等级"⟩
theorem rule_f4392cc579cb_26 (e : Evidence) (cs : List Claim) :
    review check_f4392cc579cb_26 e cs = .matchesText ↔ applies check_f4392cc579cb_26 e cs :=
  matches_iff check_f4392cc579cb_26 e cs
example : tests check_f4392cc579cb_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第八条（节选）　鼓励、支持社会力量为残疾人提供捐助和服务，发展残疾人事业。
政策表述与事项
-/
def check_b6dd69a2af10_8 : Rule := ⟨"", [.encourage, .support], .none, "社会力量为残疾人提供捐助和服务，发展残疾人事业"⟩
theorem rule_b6dd69a2af10_8 (e : Evidence) (cs : List Claim) :
    review check_b6dd69a2af10_8 e cs = .matchesText ↔ applies check_b6dd69a2af10_8 e cs :=
  matches_iff check_b6dd69a2af10_8 e cs
example : tests check_b6dd69a2af10_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第六条（节选）　鼓励行业协会、中介服务机构、科研机构、高等院校等利用自身优势和特点，开展民用建筑节能技术推广、宣传培训和咨询、合同能源管理等服务活动。
政策表述与事项
-/
def check_4ac63fd6c002_6 : Rule := ⟨"", [.encourage], .none, "行业协会、中介服务机构、科研机构、高等院校等利用自身优势和特点，开展民用建筑节能技术推广、宣传培训和咨询、合同能源管理等服务活动"⟩
theorem rule_4ac63fd6c002_6 (e : Evidence) (cs : List Claim) :
    review check_4ac63fd6c002_6 e cs = .matchesText ↔ applies check_4ac63fd6c002_6 e cs :=
  matches_iff check_4ac63fd6c002_6 e cs
example : tests check_4ac63fd6c002_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第十二条（节选）　鼓励科研机构、高等院校、生产企业等进行民用建筑节能产品、节能墙体材料的技术开发、创新，促进节能技术成果转化与应用。
政策表述与事项
-/
def check_4ac63fd6c002_12 : Rule := ⟨"", [.encourage], .none, "科研机构、高等院校、生产企业等进行民用建筑节能产品、节能墙体材料的技术开发、创新，促进节能技术成果转化与应用"⟩
theorem rule_4ac63fd6c002_12 (e : Evidence) (cs : List Claim) :
    review check_4ac63fd6c002_12 e cs = .matchesText ↔ applies check_4ac63fd6c002_12 e cs :=
  matches_iff check_4ac63fd6c002_12 e cs
example : tests check_4ac63fd6c002_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第十四条（节选）　鼓励建设单位按照民用建筑节能和环境保护的要求，建造绿色建筑，提供成品房。
政策表述与事项
-/
def check_4ac63fd6c002_14 : Rule := ⟨"", [.encourage], .none, "建设单位按照民用建筑节能和环境保护的要求，建造绿色建筑，提供成品房"⟩
theorem rule_4ac63fd6c002_14 (e : Evidence) (cs : List Claim) :
    review check_4ac63fd6c002_14 e cs = .matchesText ↔ applies check_4ac63fd6c002_14 e cs :=
  matches_iff check_4ac63fd6c002_14 e cs
example : tests check_4ac63fd6c002_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第二十六条（节选）　鼓励和支持流动人口集中的开发区、工业园区、企业，建设流动人口集体宿舍或者租赁住房。
政策表述与事项
-/
def check_7554387f4172_26 : Rule := ⟨"", [.encourage, .support], .none, "流动人口集中的开发区、工业园区、企业，建设流动人口集体宿舍或者租赁住房"⟩
theorem rule_7554387f4172_26 (e : Evidence) (cs : List Claim) :
    review check_7554387f4172_26 e cs = .matchesText ↔ applies check_7554387f4172_26 e cs :=
  matches_iff check_7554387f4172_26 e cs
example : tests check_7554387f4172_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第五十三条（节选）　鼓励采用电气火灾监控、物联网技术等技防、物防措施，提升消防安全管理水平。
政策表述与事项
-/
def check_46663b52e1c9_53 : Rule := ⟨"", [.encourage], .none, "采用电气火灾监控、物联网技术等技防、物防措施，提升消防安全管理水平"⟩
theorem rule_46663b52e1c9_53 (e : Evidence) (cs : List Claim) :
    review check_46663b52e1c9_53 e cs = .matchesText ↔ applies check_46663b52e1c9_53 e cs :=
  matches_iff check_46663b52e1c9_53 e cs
example : tests check_46663b52e1c9_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第五十四条（节选）　鼓励和支持消防科普基地和场所、消防体验馆等公益性消防宣传教育培训场所，通过多样化的教学演练和实践活动，帮助公众掌握应对火灾的基本知识和技能。
政策表述与事项
-/
def check_46663b52e1c9_54 : Rule := ⟨"", [.encourage, .support], .none, "消防科普基地和场所、消防体验馆等公益性消防宣传教育培训场所，通过多样化的教学演练和实践活动，帮助公众掌握应对火灾的基本知识和技能"⟩
theorem rule_46663b52e1c9_54 (e : Evidence) (cs : List Claim) :
    review check_46663b52e1c9_54 e cs = .matchesText ↔ applies check_46663b52e1c9_54 e cs :=
  matches_iff check_46663b52e1c9_54 e cs
example : tests check_46663b52e1c9_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第十八条（节选）　鼓励合理利用渔业资源，发展休闲垂钓、观光旅游等休闲渔业。
政策表述与事项
-/
def check_1e05d82c6c55_18 : Rule := ⟨"", [.encourage], .none, "合理利用渔业资源，发展休闲垂钓、观光旅游等休闲渔业"⟩
theorem rule_1e05d82c6c55_18 (e : Evidence) (cs : List Claim) :
    review check_1e05d82c6c55_18 e cs = .matchesText ↔ applies check_1e05d82c6c55_18 e cs :=
  matches_iff check_1e05d82c6c55_18 e cs
example : tests check_1e05d82c6c55_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第三十条（节选）　鼓励单位和个人结合本地区人文元素、历史文化、自然景观等，开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，拓展湿地生态产品价值实现路径。
政策表述与事项
-/
def check_917950f65257_30 : Rule := ⟨"", [.encourage], .none, "单位和个人结合本地区人文元素、历史文化、自然景观等，开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，拓展湿地生态产品价值实现路径"⟩
theorem rule_917950f65257_30 (e : Evidence) (cs : List Claim) :
    review check_917950f65257_30 e cs = .matchesText ↔ applies check_917950f65257_30 e cs :=
  matches_iff check_917950f65257_30 e cs
example : tests check_917950f65257_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第三十二条（节选）　鼓励再生资源回收经营者在住宅区、商场、超市、便利店等设置便民回收网点，建立预约回收平台，公开交易目录、价格和联系方式，开展定点回收、上门回收和旧货捐赠、义卖以及交易等活动。
政策表述与事项
-/
def check_ed9d801dc2e4_32 : Rule := ⟨"", [.encourage], .none, "再生资源回收经营者在住宅区、商场、超市、便利店等设置便民回收网点，建立预约回收平台，公开交易目录、价格和联系方式，开展定点回收、上门回收和旧货捐赠、义卖以及交易等活动"⟩
theorem rule_ed9d801dc2e4_32 (e : Evidence) (cs : List Claim) :
    review check_ed9d801dc2e4_32 e cs = .matchesText ↔ applies check_ed9d801dc2e4_32 e cs :=
  matches_iff check_ed9d801dc2e4_32 e cs
example : tests check_ed9d801dc2e4_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第八条（节选）　鼓励相关行业协会开展电梯安全宣传、咨询和教育培训，收集、发布电梯主要零部件、维护保养参考价格等行业信息，参与相关标准制定、信用评价等工作，促进行业规范经营。
政策表述与事项
-/
def check_f55a0c3ff2b0_8 : Rule := ⟨"", [.encourage], .none, "相关行业协会开展电梯安全宣传、咨询和教育培训，收集、发布电梯主要零部件、维护保养参考价格等行业信息，参与相关标准制定、信用评价等工作，促进行业规范经营"⟩
theorem rule_f55a0c3ff2b0_8 (e : Evidence) (cs : List Claim) :
    review check_f55a0c3ff2b0_8 e cs = .matchesText ↔ applies check_f55a0c3ff2b0_8 e cs :=
  matches_iff check_f55a0c3ff2b0_8 e cs
example : tests check_f55a0c3ff2b0_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第十一条（节选）　鼓励使用单位对在用电梯机房采取加装空气调节器等环境温度控制措施，保障电梯正常运行。
政策表述与事项
-/
def check_f55a0c3ff2b0_11 : Rule := ⟨"", [.encourage], .none, "使用单位对在用电梯机房采取加装空气调节器等环境温度控制措施，保障电梯正常运行"⟩
theorem rule_f55a0c3ff2b0_11 (e : Evidence) (cs : List Claim) :
    review check_f55a0c3ff2b0_11 e cs = .matchesText ↔ applies check_f55a0c3ff2b0_11 e cs :=
  matches_iff check_f55a0c3ff2b0_11 e cs
example : tests check_f55a0c3ff2b0_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第三十七条（节选）　鼓励电梯维护保养单位主动向社会公开服务标准、收费和主要零部件价格，开展服务标准自我声明和服务质量公开承诺，提供优于国家标准的服务。
政策表述与事项
-/
def check_f55a0c3ff2b0_37 : Rule := ⟨"", [.encourage], .none, "电梯维护保养单位主动向社会公开服务标准、收费和主要零部件价格，开展服务标准自我声明和服务质量公开承诺，提供优于国家标准的服务"⟩
theorem rule_f55a0c3ff2b0_37 (e : Evidence) (cs : List Claim) :
    review check_f55a0c3ff2b0_37 e cs = .matchesText ↔ applies check_f55a0c3ff2b0_37 e cs :=
  matches_iff check_f55a0c3ff2b0_37 e cs
example : tests check_f55a0c3ff2b0_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第三十八条（节选）　鼓励电梯使用单位、维护保养单位利用物联网、大数据等新技术，开展电梯按需维护保养，提升电梯质量安全管理水平。
政策表述与事项
-/
def check_f55a0c3ff2b0_38 : Rule := ⟨"", [.encourage], .none, "电梯使用单位、维护保养单位利用物联网、大数据等新技术，开展电梯按需维护保养，提升电梯质量安全管理水平"⟩
theorem rule_f55a0c3ff2b0_38 (e : Evidence) (cs : List Claim) :
    review check_f55a0c3ff2b0_38 e cs = .matchesText ↔ applies check_f55a0c3ff2b0_38 e cs :=
  matches_iff check_f55a0c3ff2b0_38 e cs
example : tests check_f55a0c3ff2b0_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第七条（节选）　鼓励和支持中国（江苏）自由贸易试验区南京片区、江北新区等各类园区在知识产权促进和保护工作机制、知识产权转移转化和运营模式等方面先行先试，完善相关政策措施，形成可复制可推广的改革创新经验和成果。
政策表述与事项
-/
def check_719bc0378481_7 : Rule := ⟨"", [.encourage, .support], .none, "中国（江苏）自由贸易试验区南京片区、江北新区等各类园区在知识产权促进和保护工作机制、知识产权转移转化和运营模式等方面先行先试，完善相关政策措施，形成可复制可推广的改革创新经验和成果"⟩
theorem rule_719bc0378481_7 (e : Evidence) (cs : List Claim) :
    review check_719bc0378481_7 e cs = .matchesText ↔ applies check_719bc0378481_7 e cs :=
  matches_iff check_719bc0378481_7 e cs
example : tests check_719bc0378481_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第十七条（节选）　支持企业与高等学校、科研机构协同推进地理标志产业科技成果转化，推动地理标志与特色产业绿色发展、历史文化传承以及乡村振兴的有机融合。
政策表述与事项
-/
def check_719bc0378481_17 : Rule := ⟨"", [.support], .none, "企业与高等学校、科研机构协同推进地理标志产业科技成果转化，推动地理标志与特色产业绿色发展、历史文化传承以及乡村振兴的有机融合"⟩
theorem rule_719bc0378481_17 (e : Evidence) (cs : List Claim) :
    review check_719bc0378481_17 e cs = .matchesText ↔ applies check_719bc0378481_17 e cs :=
  matches_iff check_719bc0378481_17 e cs
example : tests check_719bc0378481_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第三十二条（节选）　鼓励企业自建保护体系，运用全程商业秘密公证保护等模式，形成企业自我保护、行政保护和司法保护共治的保护体系。
政策表述与事项
-/
def check_719bc0378481_32 : Rule := ⟨"", [.encourage], .none, "企业自建保护体系，运用全程商业秘密公证保护等模式，形成企业自我保护、行政保护和司法保护共治的保护体系"⟩
theorem rule_719bc0378481_32 (e : Evidence) (cs : List Claim) :
    review check_719bc0378481_32 e cs = .matchesText ↔ applies check_719bc0378481_32 e cs :=
  matches_iff check_719bc0378481_32 e cs
example : tests check_719bc0378481_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第四十五条（节选）　支持引导企业完善知识产权规范管理体系，开展知识产权管理规范认证，推动企业在并购、股权流转、对外投资等活动中加强知识产权资产管理。
政策表述与事项
-/
def check_719bc0378481_45 : Rule := ⟨"", [.support, .guide], .none, "企业完善知识产权规范管理体系，开展知识产权管理规范认证，推动企业在并购、股权流转、对外投资等活动中加强知识产权资产管理"⟩
theorem rule_719bc0378481_45 (e : Evidence) (cs : List Claim) :
    review check_719bc0378481_45 e cs = .matchesText ↔ applies check_719bc0378481_45 e cs :=
  matches_iff check_719bc0378481_45 e cs
example : tests check_719bc0378481_45 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第四十九条（节选）　鼓励行业协会商会、交易平台与信用服务机构等合作，开展信用等级分类和信用评价，依据章程、约定对守信主体采取重点推荐、提升信用级别等激励措施，对失信主体采取警告、通报批评、降低信用级别、取消会员资格等惩戒措施，并共享相关信息。
政策表述与事项
-/
def check_515e0fb155dc_49 : Rule := ⟨"", [.encourage], .none, "行业协会商会、交易平台与信用服务机构等合作，开展信用等级分类和信用评价，依据章程、约定对守信主体采取重点推荐、提升信用级别等激励措施，对失信主体采取警告、通报批评、降低信用级别、取消会员资格等惩戒措施，并共享相关信息"⟩
theorem rule_515e0fb155dc_49 (e : Evidence) (cs : List Claim) :
    review check_515e0fb155dc_49 e cs = .matchesText ↔ applies check_515e0fb155dc_49 e cs :=
  matches_iff check_515e0fb155dc_49 e cs
example : tests check_515e0fb155dc_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第六十六条（节选）　鼓励信用服务机构利用大数据、人工智能、云计算、区块链等技术开发和创新具有自主知识产权的信用产品，扩大信用产品使用范围，为企业提供信用报告咨询、调查评价、风险控制、管理培训等服务。
政策表述与事项
-/
def check_515e0fb155dc_66 : Rule := ⟨"", [.encourage], .none, "信用服务机构利用大数据、人工智能、云计算、区块链等技术开发和创新具有自主知识产权的信用产品，扩大信用产品使用范围，为企业提供信用报告咨询、调查评价、风险控制、管理培训等服务"⟩
theorem rule_515e0fb155dc_66 (e : Evidence) (cs : List Claim) :
    review check_515e0fb155dc_66 e cs = .matchesText ↔ applies check_515e0fb155dc_66 e cs :=
  matches_iff check_515e0fb155dc_66 e cs
example : tests check_515e0fb155dc_66 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第六十八条（节选）　支持信用服务机构和相关单位按照国家、省有关规定，在不损害有关权利人合法权益的情况下将市公共信用信息归集和服务平台归集、存储的公共信用信息数据进行市场开发与运用。
政策表述与事项
-/
def check_515e0fb155dc_68 : Rule := ⟨"", [.support], .none, "信用服务机构和相关单位按照国家、省有关规定，在不损害有关权利人合法权益的情况下将市公共信用信息归集和服务平台归集、存储的公共信用信息数据进行市场开发与运用"⟩
theorem rule_515e0fb155dc_68 (e : Evidence) (cs : List Claim) :
    review check_515e0fb155dc_68 e cs = .matchesText ↔ applies check_515e0fb155dc_68 e cs :=
  matches_iff check_515e0fb155dc_68 e cs
example : tests check_515e0fb155dc_68 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第三十二条（节选）　鼓励支持社会力量参与群防群治工作，扶持动员社会组织、企业事业单位等参与平安建设。
政策表述与事项
-/
def check_5567adcc145b_32 : Rule := ⟨"", [.encourage, .support], .none, "社会力量参与群防群治工作，扶持动员社会组织、企业事业单位等参与平安建设"⟩
theorem rule_5567adcc145b_32 (e : Evidence) (cs : List Claim) :
    review check_5567adcc145b_32 e cs = .matchesText ↔ applies check_5567adcc145b_32 e cs :=
  matches_iff check_5567adcc145b_32 e cs
example : tests check_5567adcc145b_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
原文节选
第十二条（节选）　各级人民政府鼓励和支持科协兴办社会公益性事业，开展科学技术普及等服务活动。
政策表述与事项
-/
def check_eadd4a8c392f_12 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "科协兴办社会公益性事业，开展科学技术普及等服务活动"⟩
theorem rule_eadd4a8c392f_12 (e : Evidence) (cs : List Claim) :
    review check_eadd4a8c392f_12 e cs = .matchesText ↔ applies check_eadd4a8c392f_12 e cs :=
  matches_iff check_eadd4a8c392f_12 e cs
example : tests check_eadd4a8c392f_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第二十五条（节选）　鼓励个人参加科普志愿服务活动，发挥自身专长，撰写科普文章，编写科普读物，传播科学技术知识。
政策表述与事项
-/
def check_f49981c16bb1_25 : Rule := ⟨"", [.encourage], .none, "个人参加科普志愿服务活动，发挥自身专长，撰写科普文章，编写科普读物，传播科学技术知识"⟩
theorem rule_f49981c16bb1_25 (e : Evidence) (cs : List Claim) :
    review check_f49981c16bb1_25 e cs = .matchesText ↔ applies check_f49981c16bb1_25 e cs :=
  matches_iff check_f49981c16bb1_25 e cs
example : tests check_f49981c16bb1_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第三十六条（节选）　鼓励企事业单位根据自身特点建立面向社会开放的专业科普场馆和电子科普画屏，制作公益性科普广告。
政策表述与事项
-/
def check_f49981c16bb1_36 : Rule := ⟨"", [.encourage], .none, "企事业单位根据自身特点建立面向社会开放的专业科普场馆和电子科普画屏，制作公益性科普广告"⟩
theorem rule_f49981c16bb1_36 (e : Evidence) (cs : List Claim) :
    review check_f49981c16bb1_36 e cs = .matchesText ↔ applies check_f49981c16bb1_36 e cs :=
  matches_iff check_f49981c16bb1_36 e cs
example : tests check_f49981c16bb1_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第四条（节选）　鼓励科学技术研究开发，推动科学技术应用和科技成果转化，对接国家战略科技力量，构建区域科技创新体系。
政策表述与事项
-/
def check_3287e27298cb_4 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发，推动科学技术应用和科技成果转化，对接国家战略科技力量，构建区域科技创新体系"⟩
theorem rule_3287e27298cb_4 (e : Evidence) (cs : List Claim) :
    review check_3287e27298cb_4 e cs = .matchesText ↔ applies check_3287e27298cb_4 e cs :=
  matches_iff check_3287e27298cb_4 e cs
example : tests check_3287e27298cb_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第十二条（节选）　鼓励科学技术研究开发机构、高等学校以及科技人员联合企业围绕服务国家战略和本市产业需要，集聚力量进行原创性、引领性科技攻关，开展基础研究和应用基础研究、前沿技术研究和社会公益性技术研究。
政策表述与事项
-/
def check_3287e27298cb_12 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构、高等学校以及科技人员联合企业围绕服务国家战略和本市产业需要，集聚力量进行原创性、引领性科技攻关，开展基础研究和应用基础研究、前沿技术研究和社会公益性技术研究"⟩
theorem rule_3287e27298cb_12 (e : Evidence) (cs : List Claim) :
    review check_3287e27298cb_12 e cs = .matchesText ↔ applies check_3287e27298cb_12 e cs :=
  matches_iff check_3287e27298cb_12 e cs
example : tests check_3287e27298cb_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第十三条（节选）　鼓励科学技术研究开发机构、高等学校、企业等发挥自身优势，加强基础研究，加大基础研究人才培养力度，强化基础研究基地建设；
政策表述与事项
-/
def check_3287e27298cb_13 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构、高等学校、企业等发挥自身优势，加强基础研究，加大基础研究人才培养力度，强化基础研究基地建设"⟩
theorem rule_3287e27298cb_13 (e : Evidence) (cs : List Claim) :
    review check_3287e27298cb_13 e cs = .matchesText ↔ applies check_3287e27298cb_13 e cs :=
  matches_iff check_3287e27298cb_13 e cs
example : tests check_3287e27298cb_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第二十五条（节选）　支持科学技术研究开发机构、高等学校、企业和社会组织参与国际标准、国家标准、行业标准、地方标准和团体标准的起草和修订，推动科技创新成果形成有关技术标准。
政策表述与事项
-/
def check_3287e27298cb_25 : Rule := ⟨"", [.support], .none, "科学技术研究开发机构、高等学校、企业和社会组织参与国际标准、国家标准、行业标准、地方标准和团体标准的起草和修订，推动科技创新成果形成有关技术标准"⟩
theorem rule_3287e27298cb_25 (e : Evidence) (cs : List Claim) :
    review check_3287e27298cb_25 e cs = .matchesText ↔ applies check_3287e27298cb_25 e cs :=
  matches_iff check_3287e27298cb_25 e cs
example : tests check_3287e27298cb_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第五十五条（节选）　鼓励国内外创业投资基金、股权投资基金及其运营机构在本市发展，吸引社会资本参与设立投资子基金，对重点产业领域的种子期科技型企业、初创期科技型企业、科技创新平台以及科技创新创业项目实施投资。
政策表述与事项
-/
def check_3287e27298cb_55 : Rule := ⟨"", [.encourage], .none, "国内外创业投资基金、股权投资基金及其运营机构在本市发展，吸引社会资本参与设立投资子基金，对重点产业领域的种子期科技型企业、初创期科技型企业、科技创新平台以及科技创新创业项目实施投资"⟩
theorem rule_3287e27298cb_55 (e : Evidence) (cs : List Claim) :
    review check_3287e27298cb_55 e cs = .matchesText ↔ applies check_3287e27298cb_55 e cs :=
  matches_iff check_3287e27298cb_55 e cs
example : tests check_3287e27298cb_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第五十八条（节选）　鼓励金融机构设立科技金融专营机构，创新科技金融产品。
政策表述与事项
-/
def check_3287e27298cb_58 : Rule := ⟨"", [.encourage], .none, "金融机构设立科技金融专营机构，创新科技金融产品"⟩
theorem rule_3287e27298cb_58 (e : Evidence) (cs : List Claim) :
    review check_3287e27298cb_58 e cs = .matchesText ↔ applies check_3287e27298cb_58 e cs :=
  matches_iff check_3287e27298cb_58 e cs
example : tests check_3287e27298cb_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第三十四条（节选）　鼓励和支持社会公众参与红色文化学习、研究、宣传活动，培育爱国情怀、敬业精神、诚信意识、友善品格，形成传承和弘扬红色文化的良好社会风尚。
政策表述与事项
-/
def check_95c5d8b0a110_34 : Rule := ⟨"", [.encourage, .support], .none, "社会公众参与红色文化学习、研究、宣传活动，培育爱国情怀、敬业精神、诚信意识、友善品格，形成传承和弘扬红色文化的良好社会风尚"⟩
theorem rule_95c5d8b0a110_34 (e : Evidence) (cs : List Claim) :
    review check_95c5d8b0a110_34 e cs = .matchesText ↔ applies check_95c5d8b0a110_34 e cs :=
  matches_iff check_95c5d8b0a110_34 e cs
example : tests check_95c5d8b0a110_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第三十六条（节选）　鼓励利用移动终端应用软件等媒介，方便公众查询停车泊位信息和预定车位，实现自动计费支付等功能。
政策表述与事项
-/
def check_e3b6f3942ad4_36 : Rule := ⟨"", [.encourage], .none, "利用移动终端应用软件等媒介，方便公众查询停车泊位信息和预定车位，实现自动计费支付等功能"⟩
theorem rule_e3b6f3942ad4_36 (e : Evidence) (cs : List Claim) :
    review check_e3b6f3942ad4_36 e cs = .matchesText ↔ applies check_e3b6f3942ad4_36 e cs :=
  matches_iff check_e3b6f3942ad4_36 e cs
example : tests check_e3b6f3942ad4_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第七条（节选）　鼓励志愿服务组织和志愿者参与遗体和器官捐献宣传、咨询服务等工作，维护志愿服务组织和志愿者的合法权益。
政策表述与事项
-/
def check_54df3155a453_7 : Rule := ⟨"", [.encourage], .none, "志愿服务组织和志愿者参与遗体和器官捐献宣传、咨询服务等工作，维护志愿服务组织和志愿者的合法权益"⟩
theorem rule_54df3155a453_7 (e : Evidence) (cs : List Claim) :
    review check_54df3155a453_7 e cs = .matchesText ↔ applies check_54df3155a453_7 e cs :=
  matches_iff check_54df3155a453_7 e cs
example : tests check_54df3155a453_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第十条（节选）　鼓励有条件的地区将村邮站纳入社区（村）便民服务平台，提供快递包裹自提、小额存取款等服务。
政策表述与资格
-/
def check_263f170233a2_10 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区将村邮站纳入社区（村）便民服务平台，提供快递包裹自提、小额存取款等服务"⟩
theorem rule_263f170233a2_10 (e : Evidence) (cs : List Claim) :
    review check_263f170233a2_10 e cs = .matchesText ↔ applies check_263f170233a2_10 e cs :=
  matches_iff check_263f170233a2_10 e cs
example : tests check_263f170233a2_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第十三条（节选）　鼓励经营快递业务的企业开展末端服务创新，在保障用户合法权益、服务质量和寄递安全的前提下，通过智能快件箱等自助服务设备开展投递服务。
政策表述与事项
-/
def check_263f170233a2_13 : Rule := ⟨"", [.encourage], .none, "经营快递业务的企业开展末端服务创新，在保障用户合法权益、服务质量和寄递安全的前提下，通过智能快件箱等自助服务设备开展投递服务"⟩
theorem rule_263f170233a2_13 (e : Evidence) (cs : List Claim) :
    review check_263f170233a2_13 e cs = .matchesText ↔ applies check_263f170233a2_13 e cs :=
  matches_iff check_263f170233a2_13 e cs
example : tests check_263f170233a2_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第十七条（节选）　鼓励邮政企业参与相关基本公共服务项目建设，开放邮政设施，拓展业务范围，开办各类代理业务，建设综合服务平台。
政策表述与事项
-/
def check_263f170233a2_17 : Rule := ⟨"", [.encourage], .none, "邮政企业参与相关基本公共服务项目建设，开放邮政设施，拓展业务范围，开办各类代理业务，建设综合服务平台"⟩
theorem rule_263f170233a2_17 (e : Evidence) (cs : List Claim) :
    review check_263f170233a2_17 e cs = .matchesText ↔ applies check_263f170233a2_17 e cs :=
  matches_iff check_263f170233a2_17 e cs
example : tests check_263f170233a2_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第五十二条（节选）　鼓励和支持行政机关、司法机关、社会团体、公益组织、高等院校、企事业单位等建立长江生态环境资源保护联盟等组织，实现信息资源共享，完善长江生态环境资源保护综合治理体系。
政策表述与事项
-/
def check_44474dc3f795_52 : Rule := ⟨"", [.encourage, .support], .none, "行政机关、司法机关、社会团体、公益组织、高等院校、企事业单位等建立长江生态环境资源保护联盟等组织，实现信息资源共享，完善长江生态环境资源保护综合治理体系"⟩
theorem rule_44474dc3f795_52 (e : Evidence) (cs : List Claim) :
    review check_44474dc3f795_52 e cs = .matchesText ↔ applies check_44474dc3f795_52 e cs :=
  matches_iff check_44474dc3f795_52 e cs
example : tests check_44474dc3f795_52 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织通过收藏、展示、捐赠、资助、志愿服务以及设立保护基金、开发文化产品等方式，参与非物质文化遗产保护。
政策表述与事项
-/
def check_d17ffa001aa2_9 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过收藏、展示、捐赠、资助、志愿服务以及设立保护基金、开发文化产品等方式，参与非物质文化遗产保护"⟩
theorem rule_d17ffa001aa2_9 (e : Evidence) (cs : List Claim) :
    review check_d17ffa001aa2_9 e cs = .matchesText ↔ applies check_d17ffa001aa2_9 e cs :=
  matches_iff check_d17ffa001aa2_9 e cs
example : tests check_d17ffa001aa2_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
