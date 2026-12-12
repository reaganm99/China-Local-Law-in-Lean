import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第九条（节选）　鼓励广播、电视、报刊、网络等新闻媒体采取多种形式，开展12345热线办理工作以及相关法律、法规的宣传普及。
政策表述与事项
-/
def check_1880feb9a82f_9 : Rule := ⟨"", [.encourage], .none, "广播、电视、报刊、网络等新闻媒体采取多种形式，开展12345热线办理工作以及相关法律、法规的宣传普及"⟩
theorem rule_1880feb9a82f_9 (e : Evidence) (cs : List Claim) :
    review check_1880feb9a82f_9 e cs = .matchesText ↔ applies check_1880feb9a82f_9 e cs :=
  matches_iff check_1880feb9a82f_9 e cs
example : tests check_1880feb9a82f_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第八条（节选）　支持社会力量和国内外知名企业参与中国北方瓷都振兴促进工作，推动陶瓷文化、陶瓷产业高质量发展。
政策表述与事项
-/
def check_138f7bc1137a_8 : Rule := ⟨"", [.support], .none, "社会力量和国内外知名企业参与中国北方瓷都振兴促进工作，推动陶瓷文化、陶瓷产业高质量发展"⟩
theorem rule_138f7bc1137a_8 (e : Evidence) (cs : List Claim) :
    review check_138f7bc1137a_8 e cs = .matchesText ↔ applies check_138f7bc1137a_8 e cs :=
  matches_iff check_138f7bc1137a_8 e cs
example : tests check_138f7bc1137a_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第十七条（节选）　支持企业对接京津冀创新资源，建立研发机构、工业设计中心和企业技术中心，促进陶瓷新材料、新工艺、新产品应用，推动智能制造和工业设计等创新发展，提升产业核心竞争力。
政策表述与事项
-/
def check_138f7bc1137a_17 : Rule := ⟨"", [.support], .none, "企业对接京津冀创新资源，建立研发机构、工业设计中心和企业技术中心，促进陶瓷新材料、新工艺、新产品应用，推动智能制造和工业设计等创新发展，提升产业核心竞争力"⟩
theorem rule_138f7bc1137a_17 (e : Evidence) (cs : List Claim) :
    review check_138f7bc1137a_17 e cs = .matchesText ↔ applies check_138f7bc1137a_17 e cs :=
  matches_iff check_138f7bc1137a_17 e cs
example : tests check_138f7bc1137a_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第二十四条（节选）　支持企业参加国外大型产品展会，建设境外产品营销平台和跨境电商海外仓。
政策表述与事项
-/
def check_138f7bc1137a_24 : Rule := ⟨"", [.support], .none, "企业参加国外大型产品展会，建设境外产品营销平台和跨境电商海外仓"⟩
theorem rule_138f7bc1137a_24 (e : Evidence) (cs : List Claim) :
    review check_138f7bc1137a_24 e cs = .matchesText ↔ applies check_138f7bc1137a_24 e cs :=
  matches_iff check_138f7bc1137a_24 e cs
example : tests check_138f7bc1137a_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第二十五条（节选）　支持领办、创办、参办大师工作室，完整保存、传承陶瓷技艺，通过师徒传承、家族传承培养后继人才。
政策表述与事项
-/
def check_138f7bc1137a_25 : Rule := ⟨"", [.support], .none, "领办、创办、参办大师工作室，完整保存、传承陶瓷技艺，通过师徒传承、家族传承培养后继人才"⟩
theorem rule_138f7bc1137a_25 (e : Evidence) (cs : List Claim) :
    review check_138f7bc1137a_25 e cs = .matchesText ↔ applies check_138f7bc1137a_25 e cs :=
  matches_iff check_138f7bc1137a_25 e cs
example : tests check_138f7bc1137a_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第三十二条（节选）　支持引进国际会展高端资源，推动会展与陶瓷产业融合发展。
政策表述与事项
-/
def check_138f7bc1137a_32 : Rule := ⟨"", [.support], .none, "引进国际会展高端资源，推动会展与陶瓷产业融合发展"⟩
theorem rule_138f7bc1137a_32 (e : Evidence) (cs : List Claim) :
    review check_138f7bc1137a_32 e cs = .matchesText ↔ applies check_138f7bc1137a_32 e cs :=
  matches_iff check_138f7bc1137a_32 e cs
example : tests check_138f7bc1137a_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第二十三条（节选）　支持唐山国际化仲裁平台建设，探索建立与国际贸易投资规则和国际惯例接轨的商事争端解决机制，加强与境外调解机构、仲裁机构交流合作，为经营主体提供涉外法律服务。
政策表述与事项
-/
def check_e0e297951f33_23 : Rule := ⟨"", [.support], .none, "唐山国际化仲裁平台建设，探索建立与国际贸易投资规则和国际惯例接轨的商事争端解决机制，加强与境外调解机构、仲裁机构交流合作，为经营主体提供涉外法律服务"⟩
theorem rule_e0e297951f33_23 (e : Evidence) (cs : List Claim) :
    review check_e0e297951f33_23 e cs = .matchesText ↔ applies check_e0e297951f33_23 e cs :=
  matches_iff check_e0e297951f33_23 e cs
example : tests check_e0e297951f33_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第十三条（节选）　鼓励引导企业开发和应用高技术含量、高市场容量、高附加值，有利于节能、环保、增效的新产品、新技术、新工艺、新材料、新装备；
政策表述与事项
-/
def check_e5b6c16f48c5_13 : Rule := ⟨"", [.encourage, .guide], .none, "企业开发和应用高技术含量、高市场容量、高附加值，有利于节能、环保、增效的新产品、新技术、新工艺、新材料、新装备"⟩
theorem rule_e5b6c16f48c5_13 (e : Evidence) (cs : List Claim) :
    review check_e5b6c16f48c5_13 e cs = .matchesText ↔ applies check_e5b6c16f48c5_13 e cs :=
  matches_iff check_e5b6c16f48c5_13 e cs
example : tests check_e5b6c16f48c5_13 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第二十一条（节选）　支持和鼓励科技中介服务体系的建立和完善，为企业在科技进步活动中提供技术引进、人员培训、信息咨询、对外合作等方面的服务。
政策表述与事项
-/
def check_e5b6c16f48c5_21 : Rule := ⟨"", [.support, .encourage], .none, "科技中介服务体系的建立和完善，为企业在科技进步活动中提供技术引进、人员培训、信息咨询、对外合作等方面的服务"⟩
theorem rule_e5b6c16f48c5_21 (e : Evidence) (cs : List Claim) :
    review check_e5b6c16f48c5_21 e cs = .matchesText ↔ applies check_e5b6c16f48c5_21 e cs :=
  matches_iff check_e5b6c16f48c5_21 e cs
example : tests check_e5b6c16f48c5_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第十六条（节选）　鼓励和支持本地历史文化和民俗文化的研究、保护和利用，推进博物馆体系建设和展示服务，开发文化创意、演出演艺等旅游产品，促进本地各民族优秀传统文化与旅游融合发展。
政策表述与事项
-/
def check_7d91180beef9_16 : Rule := ⟨"", [.encourage, .support], .none, "本地历史文化和民俗文化的研究、保护和利用，推进博物馆体系建设和展示服务，开发文化创意、演出演艺等旅游产品，促进本地各民族优秀传统文化与旅游融合发展"⟩
theorem rule_7d91180beef9_16 (e : Evidence) (cs : List Claim) :
    review check_7d91180beef9_16 e cs = .matchesText ↔ applies check_7d91180beef9_16 e cs :=
  matches_iff check_7d91180beef9_16 e cs
example : tests check_7d91180beef9_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第十八条（节选）　鼓励兴办旅游休闲综合体、开发休闲度假旅游产品、培育旅游特色街区，建设具有不同主题和特点的旅游休闲度假城镇。
政策表述与事项
-/
def check_7d91180beef9_18 : Rule := ⟨"", [.encourage], .none, "兴办旅游休闲综合体、开发休闲度假旅游产品、培育旅游特色街区，建设具有不同主题和特点的旅游休闲度假城镇"⟩
theorem rule_7d91180beef9_18 (e : Evidence) (cs : List Claim) :
    review check_7d91180beef9_18 e cs = .matchesText ↔ applies check_7d91180beef9_18 e cs :=
  matches_iff check_7d91180beef9_18 e cs
example : tests check_7d91180beef9_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第二十七条（节选）　鼓励发展旅游教育，加强相关院校旅游专业建设和对旅游从业人员的培训，加大旅游专业人才引进和培养力度。
政策表述与事项
-/
def check_7d91180beef9_27 : Rule := ⟨"", [.encourage], .none, "发展旅游教育，加强相关院校旅游专业建设和对旅游从业人员的培训，加大旅游专业人才引进和培养力度"⟩
theorem rule_7d91180beef9_27 (e : Evidence) (cs : List Claim) :
    review check_7d91180beef9_27 e cs = .matchesText ↔ applies check_7d91180beef9_27 e cs :=
  matches_iff check_7d91180beef9_27 e cs
example : tests check_7d91180beef9_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第二十九条（节选）　鼓励旅游经营者建立电子商务平台，开展旅游经营和服务；
政策表述与事项
-/
def check_7d91180beef9_29 : Rule := ⟨"", [.encourage], .none, "旅游经营者建立电子商务平台，开展旅游经营和服务"⟩
theorem rule_7d91180beef9_29 (e : Evidence) (cs : List Claim) :
    review check_7d91180beef9_29 e cs = .matchesText ↔ applies check_7d91180beef9_29 e cs :=
  matches_iff check_7d91180beef9_29 e cs
example : tests check_7d91180beef9_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第二十四条（节选）　鼓励单位建设的非公共健身设施向驻地居民开放，实现健身设施资源共享。
政策表述与事项
-/
def check_3a09da08384f_24 : Rule := ⟨"", [.encourage], .none, "单位建设的非公共健身设施向驻地居民开放，实现健身设施资源共享"⟩
theorem rule_3a09da08384f_24 (e : Evidence) (cs : List Claim) :
    review check_3a09da08384f_24 e cs = .matchesText ↔ applies check_3a09da08384f_24 e cs :=
  matches_iff check_3a09da08384f_24 e cs
example : tests check_3a09da08384f_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第六条（节选）　鼓励出租汽车行业数智化发展，推进新技术、新能源、新设备的应用，推广使用安全、环保、节能车辆，为社会公众提供品质化、多样化的运输服务。
政策表述与事项
-/
def check_339beb2e424b_6 : Rule := ⟨"", [.encourage], .none, "出租汽车行业数智化发展，推进新技术、新能源、新设备的应用，推广使用安全、环保、节能车辆，为社会公众提供品质化、多样化的运输服务"⟩
theorem rule_339beb2e424b_6 (e : Evidence) (cs : List Claim) :
    review check_339beb2e424b_6 e cs = .matchesText ↔ applies check_339beb2e424b_6 e cs :=
  matches_iff check_339beb2e424b_6 e cs
example : tests check_339beb2e424b_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第二十七条（节选）　鼓励居民使用节水型生活器具，循环利用水资源，提高用水效率。
政策表述与事项
-/
def check_8f7c494d0a49_27 : Rule := ⟨"", [.encourage], .none, "居民使用节水型生活器具，循环利用水资源，提高用水效率"⟩
theorem rule_8f7c494d0a49_27 (e : Evidence) (cs : List Claim) :
    review check_8f7c494d0a49_27 e cs = .matchesText ↔ applies check_8f7c494d0a49_27 e cs :=
  matches_iff check_8f7c494d0a49_27 e cs
example : tests check_8f7c494d0a49_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第四十二条（节选）　鼓励二次供水设施新技术、新设备、新工艺的研发、推广和应用，逐步淘汰不符合国家标准的二次供水设施，保证用水安全。
政策表述与事项
-/
def check_8f7c494d0a49_42 : Rule := ⟨"", [.encourage], .none, "二次供水设施新技术、新设备、新工艺的研发、推广和应用，逐步淘汰不符合国家标准的二次供水设施，保证用水安全"⟩
theorem rule_8f7c494d0a49_42 (e : Evidence) (cs : List Claim) :
    review check_8f7c494d0a49_42 e cs = .matchesText ↔ applies check_8f7c494d0a49_42 e cs :=
  matches_iff check_8f7c494d0a49_42 e cs
example : tests check_8f7c494d0a49_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第二十四条（节选）　支持利用工业遗产资源，开发具有生产流程体验、历史人文与科普教育、特色产品推广等功能的工业旅游项目，完善基础设施和配套服务，打造具有地域和行业特色的工业旅游线路。
政策表述与事项
-/
def check_ea45c1d5c9d0_24 : Rule := ⟨"", [.support], .none, "利用工业遗产资源，开发具有生产流程体验、历史人文与科普教育、特色产品推广等功能的工业旅游项目，完善基础设施和配套服务，打造具有地域和行业特色的工业旅游线路"⟩
theorem rule_ea45c1d5c9d0_24 (e : Evidence) (cs : List Claim) :
    review check_ea45c1d5c9d0_24 e cs = .matchesText ↔ applies check_ea45c1d5c9d0_24 e cs :=
  matches_iff check_ea45c1d5c9d0_24 e cs
example : tests check_ea45c1d5c9d0_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第二十五条（节选）　鼓励利用工业遗产资源，建设工业文化产业园区、特色小镇（街区）、创新创业基地等，培育工业设计、工艺美术、工业创意等业态。
政策表述与事项
-/
def check_ea45c1d5c9d0_25 : Rule := ⟨"", [.encourage], .none, "利用工业遗产资源，建设工业文化产业园区、特色小镇（街区）、创新创业基地等，培育工业设计、工艺美术、工业创意等业态"⟩
theorem rule_ea45c1d5c9d0_25 (e : Evidence) (cs : List Claim) :
    review check_ea45c1d5c9d0_25 e cs = .matchesText ↔ applies check_ea45c1d5c9d0_25 e cs :=
  matches_iff check_ea45c1d5c9d0_25 e cs
example : tests check_ea45c1d5c9d0_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第六条（节选）　倡导和鼓励单位、个人宣传志愿精神，尊重志愿者和志愿服务组织。
政策表述与事项
-/
def check_871dc37d252a_6 : Rule := ⟨"", [.advocate, .encourage], .none, "单位、个人宣传志愿精神，尊重志愿者和志愿服务组织"⟩
theorem rule_871dc37d252a_6 (e : Evidence) (cs : List Claim) :
    review check_871dc37d252a_6 e cs = .matchesText ↔ applies check_871dc37d252a_6 e cs :=
  matches_iff check_871dc37d252a_6 e cs
example : tests check_871dc37d252a_6 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第二十九条（节选）　鼓励国家机关、人民团体、企业事业单位等，在同等条件下优先录用、聘用和录取有志愿服务经历且有良好志愿服务记录者。
政策表述与事项
-/
def check_871dc37d252a_29 : Rule := ⟨"", [.encourage], .none, "国家机关、人民团体、企业事业单位等，在同等条件下优先录用、聘用和录取有志愿服务经历且有良好志愿服务记录者"⟩
theorem rule_871dc37d252a_29 (e : Evidence) (cs : List Claim) :
    review check_871dc37d252a_29 e cs = .matchesText ↔ applies check_871dc37d252a_29 e cs :=
  matches_iff check_871dc37d252a_29 e cs
example : tests check_871dc37d252a_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第十四条（节选）　鼓励和支持高等院校、党校（干部学院）、科研院所、文博单位、社会团体等与截瘫疗养院管理单位合作，研究、挖掘、阐释其精神内涵和时代价值。
政策表述与事项
-/
def check_b49eaeb42fd1_14 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、党校（干部学院）、科研院所、文博单位、社会团体等与截瘫疗养院管理单位合作，研究、挖掘、阐释其精神内涵和时代价值"⟩
theorem rule_b49eaeb42fd1_14 (e : Evidence) (cs : List Claim) :
    review check_b49eaeb42fd1_14 e cs = .matchesText ↔ applies check_b49eaeb42fd1_14 e cs :=
  matches_iff check_b49eaeb42fd1_14 e cs
example : tests check_b49eaeb42fd1_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第十五条（节选）　鼓励和支持国家机关、企业事业单位、社会团体、公共媒体、各级各类教育机构在截瘫疗养院开展现场教学、主题教育、社会实践等活动，弘扬爱国主义精神，培育社会主义核心价值观。
政策表述与事项
-/
def check_b49eaeb42fd1_15 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、社会团体、公共媒体、各级各类教育机构在截瘫疗养院开展现场教学、主题教育、社会实践等活动，弘扬爱国主义精神，培育社会主义核心价值观"⟩
theorem rule_b49eaeb42fd1_15 (e : Evidence) (cs : List Claim) :
    review check_b49eaeb42fd1_15 e cs = .matchesText ↔ applies check_b49eaeb42fd1_15 e cs :=
  matches_iff check_b49eaeb42fd1_15 e cs
example : tests check_b49eaeb42fd1_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第二十七条（节选）　鼓励支持公民采取合法、适当的方式实施见义勇为行为。
政策表述与事项
-/
def check_0630051f09c8_27 : Rule := ⟨"", [.encourage, .support], .none, "公民采取合法、适当的方式实施见义勇为行为"⟩
theorem rule_0630051f09c8_27 (e : Evidence) (cs : List Claim) :
    review check_0630051f09c8_27 e cs = .matchesText ↔ applies check_0630051f09c8_27 e cs :=
  matches_iff check_0630051f09c8_27 e cs
example : tests check_0630051f09c8_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第三十条（节选）　鼓励用人单位在招聘工作人员时，同等条件下优先录用和聘用道德模范、文明市民、优秀志愿者等先进人物。
政策表述与事项
-/
def check_0630051f09c8_30 : Rule := ⟨"", [.encourage], .none, "用人单位在招聘工作人员时，同等条件下优先录用和聘用道德模范、文明市民、优秀志愿者等先进人物"⟩
theorem rule_0630051f09c8_30 (e : Evidence) (cs : List Claim) :
    review check_0630051f09c8_30 e cs = .matchesText ↔ applies check_0630051f09c8_30 e cs :=
  matches_iff check_0630051f09c8_30 e cs
example : tests check_0630051f09c8_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第七条（节选）　鼓励应用先进适用的环保技术，优先使用新能源、清洁能源设施设备，建设节能、降耗、减污、增效的绿色港口。
政策表述与事项
-/
def check_931d96bd138a_7 : Rule := ⟨"", [.encourage], .none, "应用先进适用的环保技术，优先使用新能源、清洁能源设施设备，建设节能、降耗、减污、增效的绿色港口"⟩
theorem rule_931d96bd138a_7 (e : Evidence) (cs : List Claim) :
    review check_931d96bd138a_7 e cs = .matchesText ↔ applies check_931d96bd138a_7 e cs :=
  matches_iff check_931d96bd138a_7 e cs
example : tests check_931d96bd138a_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第七十二条（节选）　支持既有住宅加装电梯或者其他无障碍设施，改善居住条件。
政策表述与事项
-/
def check_25c00395baee_72 : Rule := ⟨"", [.support], .none, "既有住宅加装电梯或者其他无障碍设施，改善居住条件"⟩
theorem rule_25c00395baee_72 (e : Evidence) (cs : List Claim) :
    review check_25c00395baee_72 e cs = .matchesText ↔ applies check_25c00395baee_72 e cs :=
  matches_iff check_25c00395baee_72 e cs
example : tests check_25c00395baee_72 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第二十二条（节选）　倡导和鼓励公众选择公共交通、自行车、步行等绿色低碳方式出行。
政策表述与事项
-/
def check_f9474c35c808_22 : Rule := ⟨"", [.advocate, .encourage], .none, "公众选择公共交通、自行车、步行等绿色低碳方式出行"⟩
theorem rule_f9474c35c808_22 (e : Evidence) (cs : List Claim) :
    review check_f9474c35c808_22 e cs = .matchesText ↔ applies check_f9474c35c808_22 e cs :=
  matches_iff check_f9474c35c808_22 e cs
example : tests check_f9474c35c808_22 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第七条（节选）　鼓励、引导社会力量参与社会信用建设，增强守法履约意识，弘扬诚信文化，共同提升全社会诚信意识和信用水平。
政策表述与事项
-/
def check_a34b40b41280_7 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量参与社会信用建设，增强守法履约意识，弘扬诚信文化，共同提升全社会诚信意识和信用水平"⟩
theorem rule_a34b40b41280_7 (e : Evidence) (cs : List Claim) :
    review check_a34b40b41280_7 e cs = .matchesText ↔ applies check_a34b40b41280_7 e cs :=
  matches_iff check_a34b40b41280_7 e cs
example : tests check_a34b40b41280_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第十三条（节选）　支持有条件的高等学校、中等职业院校设置相关专业或者开设相关课程，开展信用建设理论、技术、标准等方面研究。
政策表述与资格
-/
def check_a34b40b41280_13 : Rule := ⟨"", [.support], .qualification "有条件的", "高等学校、中等职业院校设置相关专业或者开设相关课程，开展信用建设理论、技术、标准等方面研究"⟩
theorem rule_a34b40b41280_13 (e : Evidence) (cs : List Claim) :
    review check_a34b40b41280_13 e cs = .matchesText ↔ applies check_a34b40b41280_13 e cs :=
  matches_iff check_a34b40b41280_13 e cs
example : tests check_a34b40b41280_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第三十八条（节选）　鼓励成立信用服务行业组织，加强行业自律管理，参与制定行业标准和技术规范，开展宣传培训和行业信息发布等活动，提升行业服务能力和公信力。
政策表述与事项
-/
def check_a34b40b41280_38 : Rule := ⟨"", [.encourage], .none, "成立信用服务行业组织，加强行业自律管理，参与制定行业标准和技术规范，开展宣传培训和行业信息发布等活动，提升行业服务能力和公信力"⟩
theorem rule_a34b40b41280_38 (e : Evidence) (cs : List Claim) :
    review check_a34b40b41280_38 e cs = .matchesText ↔ applies check_a34b40b41280_38 e cs :=
  matches_iff check_a34b40b41280_38 e cs
example : tests check_a34b40b41280_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第四十一条（节选）　引导行业协会、商会等参与矛盾纠纷化解，促进市场主体自觉履约，降低因违约造成的信用风险。
政策表述与事项
-/
def check_a34b40b41280_41 : Rule := ⟨"", [.guide], .none, "行业协会、商会等参与矛盾纠纷化解，促进市场主体自觉履约，降低因违约造成的信用风险"⟩
theorem rule_a34b40b41280_41 (e : Evidence) (cs : List Claim) :
    review check_a34b40b41280_41 e cs = .matchesText ↔ applies check_a34b40b41280_41 e cs :=
  matches_iff check_a34b40b41280_41 e cs
example : tests check_a34b40b41280_41 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第四十八条（节选）　鼓励非公共信用信息提供主体建立健全信用修复机制，结合行业特点和实际开展信用修复活动。
政策表述与事项
-/
def check_a34b40b41280_48 : Rule := ⟨"", [.encourage], .none, "非公共信用信息提供主体建立健全信用修复机制，结合行业特点和实际开展信用修复活动"⟩
theorem rule_a34b40b41280_48 (e : Evidence) (cs : List Claim) :
    review check_a34b40b41280_48 e cs = .matchesText ↔ applies check_a34b40b41280_48 e cs :=
  matches_iff check_a34b40b41280_48 e cs
example : tests check_a34b40b41280_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第二十一条（节选）　鼓励快递企业采取多种形式优化投递服务，提高投递效率。
政策表述与事项
-/
def check_6489091798a8_21 : Rule := ⟨"", [.encourage], .none, "快递企业采取多种形式优化投递服务，提高投递效率"⟩
theorem rule_6489091798a8_21 (e : Evidence) (cs : List Claim) :
    review check_6489091798a8_21 e cs = .matchesText ↔ applies check_6489091798a8_21 e cs :=
  matches_iff check_6489091798a8_21 e cs
example : tests check_6489091798a8_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第十九条（节选）　鼓励各级人民政府、村（居）民委员会、企事业单位等按照就近原则与经登记的社会应急救援队伍签订救援协议，提高应急救援能力。
政策表述与事项
-/
def check_bd806be771ec_19 : Rule := ⟨"", [.encourage], .none, "各级人民政府、村（居）民委员会、企事业单位等按照就近原则与经登记的社会应急救援队伍签订救援协议，提高应急救援能力"⟩
theorem rule_bd806be771ec_19 (e : Evidence) (cs : List Claim) :
    review check_bd806be771ec_19 e cs = .matchesText ↔ applies check_bd806be771ec_19 e cs :=
  matches_iff check_bd806be771ec_19 e cs
example : tests check_bd806be771ec_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第二十三条（节选）　鼓励和引导村（居）民委员会、企事业单位和家庭储备基本的应急自救物资和生活必需品。
政策表述与事项
-/
def check_bd806be771ec_23 : Rule := ⟨"", [.encourage, .guide], .none, "村（居）民委员会、企事业单位和家庭储备基本的应急自救物资和生活必需品"⟩
theorem rule_bd806be771ec_23 (e : Evidence) (cs : List Claim) :
    review check_bd806be771ec_23 e cs = .matchesText ↔ applies check_bd806be771ec_23 e cs :=
  matches_iff check_bd806be771ec_23 e cs
example : tests check_bd806be771ec_23 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第二十七条（节选）　鼓励和支持高校、科研机构、企业研究开发用于防灾减灾救灾的新技术、新装备、新材料，大力推进高新技术在防灾减灾救灾中的应用。
政策表述与事项
-/
def check_bd806be771ec_27 : Rule := ⟨"", [.encourage, .support], .none, "高校、科研机构、企业研究开发用于防灾减灾救灾的新技术、新装备、新材料，大力推进高新技术在防灾减灾救灾中的应用"⟩
theorem rule_bd806be771ec_27 (e : Evidence) (cs : List Claim) :
    review check_bd806be771ec_27 e cs = .matchesText ↔ applies check_bd806be771ec_27 e cs :=
  matches_iff check_bd806be771ec_27 e cs
example : tests check_bd806be771ec_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第三十六条（节选）　鼓励公民、法人和其他社会组织建立地震灾害应急救援志愿者队伍，开展地震应急救援知识培训和技能演练，提高救助能力。
政策表述与事项
-/
def check_514c960d3cd1_36 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他社会组织建立地震灾害应急救援志愿者队伍，开展地震应急救援知识培训和技能演练，提高救助能力"⟩
theorem rule_514c960d3cd1_36 (e : Evidence) (cs : List Claim) :
    review check_514c960d3cd1_36 e cs = .matchesText ↔ applies check_514c960d3cd1_36 e cs :=
  matches_iff check_514c960d3cd1_36 e cs
example : tests check_514c960d3cd1_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第十九条（节选）　支持各级共产主义青年团、妇女联合会、残疾人联合会等组织通过志愿服务队伍和帮扶联系机制，对未成年人开展思想教育、法治宣传、心理疏导和特殊帮扶。
政策表述与事项
-/
def check_81ba530044de_19 : Rule := ⟨"", [.support], .none, "各级共产主义青年团、妇女联合会、残疾人联合会等组织通过志愿服务队伍和帮扶联系机制，对未成年人开展思想教育、法治宣传、心理疏导和特殊帮扶"⟩
theorem rule_81ba530044de_19 (e : Evidence) (cs : List Claim) :
    review check_81ba530044de_19 e cs = .matchesText ↔ applies check_81ba530044de_19 e cs :=
  matches_iff check_81ba530044de_19 e cs
example : tests check_81ba530044de_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第三十九条（节选）　鼓励和支持人民法院开展社会调查、心理辅导、判后回访等司法延伸服务，积极预防未成年人重新犯罪。
政策表述与事项
-/
def check_81ba530044de_39 : Rule := ⟨"", [.encourage, .support], .none, "人民法院开展社会调查、心理辅导、判后回访等司法延伸服务，积极预防未成年人重新犯罪"⟩
theorem rule_81ba530044de_39 (e : Evidence) (cs : List Claim) :
    review check_81ba530044de_39 e cs = .matchesText ↔ applies check_81ba530044de_39 e cs :=
  matches_iff check_81ba530044de_39 e cs
example : tests check_81ba530044de_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
