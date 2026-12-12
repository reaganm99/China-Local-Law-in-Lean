import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第六条（节选）　鼓励乡村旅游经营者依法成立行业组织，实行自律管理。
政策表述与事项
-/
def check_3e788260db51_6 : Rule := ⟨"", [.encourage], .none, "乡村旅游经营者依法成立行业组织，实行自律管理"⟩
theorem rule_3e788260db51_6 (e : Evidence) (cs : List Claim) :
    review check_3e788260db51_6 e cs = .matchesText ↔ applies check_3e788260db51_6 e cs :=
  matches_iff check_3e788260db51_6 e cs
example : tests check_3e788260db51_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第九条（节选）　鼓励开发个性化、多样化、定制化乡村旅游产品和服务，发展乡村旅游夜间经济、低空旅游业态。
政策表述与事项
-/
def check_3e788260db51_9 : Rule := ⟨"", [.encourage], .none, "开发个性化、多样化、定制化乡村旅游产品和服务，发展乡村旅游夜间经济、低空旅游业态"⟩
theorem rule_3e788260db51_9 (e : Evidence) (cs : List Claim) :
    review check_3e788260db51_9 e cs = .matchesText ↔ applies check_3e788260db51_9 e cs :=
  matches_iff check_3e788260db51_9 e cs
example : tests check_3e788260db51_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第十二条（节选）　鼓励乡村旅游新技术场景的开发应用，打造智慧景区、智慧酒店、智慧文旅创客基地，发展云旅游、云演艺、云直播、云展览等创新业态，增强乡村旅游科技体验。
政策表述与事项
-/
def check_3e788260db51_12 : Rule := ⟨"", [.encourage], .none, "乡村旅游新技术场景的开发应用，打造智慧景区、智慧酒店、智慧文旅创客基地，发展云旅游、云演艺、云直播、云展览等创新业态，增强乡村旅游科技体验"⟩
theorem rule_3e788260db51_12 (e : Evidence) (cs : List Claim) :
    review check_3e788260db51_12 e cs = .matchesText ↔ applies check_3e788260db51_12 e cs :=
  matches_iff check_3e788260db51_12 e cs
example : tests check_3e788260db51_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第十八条（节选）　鼓励金融机构主动对接服务，创新信贷模式，拓宽担保物范围，依法开展集体经营性建设用地使用权、土地经营权、林地经营权、集体经营性财产股权等抵押、质押融资业务，开发适合乡村旅游特点的金融产品。
政策表述与事项
-/
def check_3e788260db51_18 : Rule := ⟨"", [.encourage], .none, "金融机构主动对接服务，创新信贷模式，拓宽担保物范围，依法开展集体经营性建设用地使用权、土地经营权、林地经营权、集体经营性财产股权等抵押、质押融资业务，开发适合乡村旅游特点的金融产品"⟩
theorem rule_3e788260db51_18 (e : Evidence) (cs : List Claim) :
    review check_3e788260db51_18 e cs = .matchesText ↔ applies check_3e788260db51_18 e cs :=
  matches_iff check_3e788260db51_18 e cs
example : tests check_3e788260db51_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第十九条（节选）　鼓励农贸市场集聚社区食堂、家政、家电维修、洗衣缝补、快递、外卖配送等便民服务，打造便民综合体和邻里中心。
政策表述与事项
-/
def check_c6dcdc1f69a7_19 : Rule := ⟨"", [.encourage], .none, "农贸市场集聚社区食堂、家政、家电维修、洗衣缝补、快递、外卖配送等便民服务，打造便民综合体和邻里中心"⟩
theorem rule_c6dcdc1f69a7_19 (e : Evidence) (cs : List Claim) :
    review check_c6dcdc1f69a7_19 e cs = .matchesText ↔ applies check_c6dcdc1f69a7_19 e cs :=
  matches_iff check_c6dcdc1f69a7_19 e cs
example : tests check_c6dcdc1f69a7_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第二十一条（节选）　鼓励市场开办者在市场管理、交易支付以及计量、检测、监测等各环节运用数字化技术，设置场内智慧大屏、商位电子屏、电子溯源秤等智能终端设备。
政策表述与事项
-/
def check_c6dcdc1f69a7_21 : Rule := ⟨"", [.encourage], .none, "市场开办者在市场管理、交易支付以及计量、检测、监测等各环节运用数字化技术，设置场内智慧大屏、商位电子屏、电子溯源秤等智能终端设备"⟩
theorem rule_c6dcdc1f69a7_21 (e : Evidence) (cs : List Claim) :
    review check_c6dcdc1f69a7_21 e cs = .matchesText ↔ applies check_c6dcdc1f69a7_21 e cs :=
  matches_iff check_c6dcdc1f69a7_21 e cs
example : tests check_c6dcdc1f69a7_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第二十五条（节选）　支持人民检察院、法律规定的社会组织就排放大气污染物损害社会公共利益的行为，依法向人民法院提起公益诉讼。
政策表述与事项
-/
def check_7dcdbfa21c99_25 : Rule := ⟨"", [.support], .none, "人民检察院、法律规定的社会组织就排放大气污染物损害社会公共利益的行为，依法向人民法院提起公益诉讼"⟩
theorem rule_7dcdbfa21c99_25 (e : Evidence) (cs : List Claim) :
    review check_7dcdbfa21c99_25 e cs = .matchesText ↔ applies check_7dcdbfa21c99_25 e cs :=
  matches_iff check_7dcdbfa21c99_25 e cs
example : tests check_7dcdbfa21c99_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第二十七条（节选）　鼓励保险业金融机构创新相关保险产品，实施差异化保险费率，为客运出租汽车营运提供风险保障。
政策表述与事项
-/
def check_7a0e1e066337_27 : Rule := ⟨"", [.encourage], .none, "保险业金融机构创新相关保险产品，实施差异化保险费率，为客运出租汽车营运提供风险保障"⟩
theorem rule_7a0e1e066337_27 (e : Evidence) (cs : List Claim) :
    review check_7a0e1e066337_27 e cs = .matchesText ↔ applies check_7a0e1e066337_27 e cs :=
  matches_iff check_7a0e1e066337_27 e cs
example : tests check_7a0e1e066337_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第二十八条（节选）　支持客运出租汽车经营者使用无障碍客运出租汽车、电话召车系统，为老年人、残疾人等道路候车困难群体和运用智能技术困难群体提供便利服务。
政策表述与事项
-/
def check_7a0e1e066337_28 : Rule := ⟨"", [.support], .none, "客运出租汽车经营者使用无障碍客运出租汽车、电话召车系统，为老年人、残疾人等道路候车困难群体和运用智能技术困难群体提供便利服务"⟩
theorem rule_7a0e1e066337_28 (e : Evidence) (cs : List Claim) :
    review check_7a0e1e066337_28 e cs = .matchesText ↔ applies check_7a0e1e066337_28 e cs :=
  matches_iff check_7a0e1e066337_28 e cs
example : tests check_7a0e1e066337_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第八条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_0f1d40b64078_8 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_0f1d40b64078_8 (e : Evidence) (cs : List Claim) :
    review check_0f1d40b64078_8 e cs = .matchesText ↔ applies check_0f1d40b64078_8 e cs :=
  matches_iff check_0f1d40b64078_8 e cs
example : tests check_0f1d40b64078_8 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第二十六条（节选）　支持养老服务机构、医疗卫生机构、社会组织、物业企业、家政企业、志愿者等参与养老共同体建设，为老年人提供精准、便利、多元的居家养老服务。
政策表述与事项
-/
def check_0f1d40b64078_26 : Rule := ⟨"", [.support], .none, "养老服务机构、医疗卫生机构、社会组织、物业企业、家政企业、志愿者等参与养老共同体建设，为老年人提供精准、便利、多元的居家养老服务"⟩
theorem rule_0f1d40b64078_26 (e : Evidence) (cs : List Claim) :
    review check_0f1d40b64078_26 e cs = .matchesText ↔ applies check_0f1d40b64078_26 e cs :=
  matches_iff check_0f1d40b64078_26 e cs
example : tests check_0f1d40b64078_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第八条（节选）　鼓励新闻媒体、社会组织和智能网联车辆企业等开展科普、体验活动，为智能网联车辆产业创新发展营造良好氛围。
政策表述与事项
-/
def check_88b65eb38de8_8 : Rule := ⟨"", [.encourage], .none, "新闻媒体、社会组织和智能网联车辆企业等开展科普、体验活动，为智能网联车辆产业创新发展营造良好氛围"⟩
theorem rule_88b65eb38de8_8 (e : Evidence) (cs : List Claim) :
    review check_88b65eb38de8_8 e cs = .matchesText ↔ applies check_88b65eb38de8_8 e cs :=
  matches_iff check_88b65eb38de8_8 e cs
example : tests check_88b65eb38de8_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第十七条（节选）　鼓励和支持符合法律规定的机关、有关组织就破坏桑基鱼塘系统构成污染环境等损害社会公共利益的行为，依法向人民法院提起公益诉讼。
政策表述与事项
-/
def check_84f01610e703_17 : Rule := ⟨"", [.encourage, .support], .none, "符合法律规定的机关、有关组织就破坏桑基鱼塘系统构成污染环境等损害社会公共利益的行为，依法向人民法院提起公益诉讼"⟩
theorem rule_84f01610e703_17 (e : Evidence) (cs : List Claim) :
    review check_84f01610e703_17 e cs = .matchesText ↔ applies check_84f01610e703_17 e cs :=
  matches_iff check_84f01610e703_17 e cs
example : tests check_84f01610e703_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第二十条（节选）　支持湖笔生产经营者与高等院校、科研机构开展技术合作交流，推进新材料、新设备、新工艺、新产品等方面攻关，构建技术、专利、标准联动创新体系。
政策表述与事项
-/
def check_c360b4b296aa_20 : Rule := ⟨"", [.support], .none, "湖笔生产经营者与高等院校、科研机构开展技术合作交流，推进新材料、新设备、新工艺、新产品等方面攻关，构建技术、专利、标准联动创新体系"⟩
theorem rule_c360b4b296aa_20 (e : Evidence) (cs : List Claim) :
    review check_c360b4b296aa_20 e cs = .matchesText ↔ applies check_c360b4b296aa_20 e cs :=
  matches_iff check_c360b4b296aa_20 e cs
example : tests check_c360b4b296aa_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第二十二条（节选）　支持湖笔生产经营者通过网站销售、直播带货、场景体验、跨境电商等新业态新模式扩大营销，促进线上线下融合，拓展国内外市场。
政策表述与事项
-/
def check_c360b4b296aa_22 : Rule := ⟨"", [.support], .none, "湖笔生产经营者通过网站销售、直播带货、场景体验、跨境电商等新业态新模式扩大营销，促进线上线下融合，拓展国内外市场"⟩
theorem rule_c360b4b296aa_22 (e : Evidence) (cs : List Claim) :
    review check_c360b4b296aa_22 e cs = .matchesText ↔ applies check_c360b4b296aa_22 e cs :=
  matches_iff check_c360b4b296aa_22 e cs
example : tests check_c360b4b296aa_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第十条（节选）　鼓励开发、采用新技术、新方法，促进互联网、物联网等技术与物业管理的融合，提高物业管理、服务的智能化水平，并依法保护个人信息安全。
政策表述与事项
-/
def check_4b20664d0edc_10 : Rule := ⟨"", [.encourage], .none, "开发、采用新技术、新方法，促进互联网、物联网等技术与物业管理的融合，提高物业管理、服务的智能化水平，并依法保护个人信息安全"⟩
theorem rule_4b20664d0edc_10 (e : Evidence) (cs : List Claim) :
    review check_4b20664d0edc_10 e cs = .matchesText ↔ applies check_4b20664d0edc_10 e cs :=
  matches_iff check_4b20664d0edc_10 e cs
example : tests check_4b20664d0edc_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第二十一条（节选）　鼓励和引导大宗货物和中长距离运输采用水路、铁路和集装箱运输，提高多式联运衔接水平。
政策表述与事项
-/
def check_8e345b48dcf6_21 : Rule := ⟨"", [.encourage, .guide], .none, "大宗货物和中长距离运输采用水路、铁路和集装箱运输，提高多式联运衔接水平"⟩
theorem rule_8e345b48dcf6_21 (e : Evidence) (cs : List Claim) :
    review check_8e345b48dcf6_21 e cs = .matchesText ↔ applies check_8e345b48dcf6_21 e cs :=
  matches_iff check_8e345b48dcf6_21 e cs
example : tests check_8e345b48dcf6_21 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第五十三条（节选）　支持金融机构将生态环境、社会、治理要求纳入绿色金融业务管理流程和风险管理体系，推进融资主体绿色低碳可持续发展。
政策表述与事项
-/
def check_8e345b48dcf6_53 : Rule := ⟨"", [.support], .none, "金融机构将生态环境、社会、治理要求纳入绿色金融业务管理流程和风险管理体系，推进融资主体绿色低碳可持续发展"⟩
theorem rule_8e345b48dcf6_53 (e : Evidence) (cs : List Claim) :
    review check_8e345b48dcf6_53 e cs = .matchesText ↔ applies check_8e345b48dcf6_53 e cs :=
  matches_iff check_8e345b48dcf6_53 e cs
example : tests check_8e345b48dcf6_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第五十四条（节选）　本市倡导绿色低碳生活，培育城市生态品牌，弘扬生态文化，推动全社会积极传播和模范践行生态文明理念。
政策表述与事项
-/
def check_8e345b48dcf6_54 : Rule := ⟨"本市", [.advocate], .none, "绿色低碳生活，培育城市生态品牌，弘扬生态文化，推动全社会积极传播和模范践行生态文明理念"⟩
theorem rule_8e345b48dcf6_54 (e : Evidence) (cs : List Claim) :
    review check_8e345b48dcf6_54 e cs = .matchesText ↔ applies check_8e345b48dcf6_54 e cs :=
  matches_iff check_8e345b48dcf6_54 e cs
example : tests check_8e345b48dcf6_54 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第五十九条（节选）　鼓励依托节庆民俗、文化走亲、旅游推介、展示展览等活动，推介湖州生态文化。
政策表述与事项
-/
def check_8e345b48dcf6_59 : Rule := ⟨"", [.encourage], .none, "依托节庆民俗、文化走亲、旅游推介、展示展览等活动，推介湖州生态文化"⟩
theorem rule_8e345b48dcf6_59 (e : Evidence) (cs : List Claim) :
    review check_8e345b48dcf6_59 e cs = .matchesText ↔ applies check_8e345b48dcf6_59 e cs :=
  matches_iff check_8e345b48dcf6_59 e cs
example : tests check_8e345b48dcf6_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第六十八条（节选）　支持人民法院、人民检察院依法办理公益诉讼案件，通过司法建议、检察建议等方式加强监督，推进生态环境治理。
政策表述与事项
-/
def check_8e345b48dcf6_68 : Rule := ⟨"", [.support], .none, "人民法院、人民检察院依法办理公益诉讼案件，通过司法建议、检察建议等方式加强监督，推进生态环境治理"⟩
theorem rule_8e345b48dcf6_68 (e : Evidence) (cs : List Claim) :
    review check_8e345b48dcf6_68 e cs = .matchesText ↔ applies check_8e345b48dcf6_68 e cs :=
  matches_iff check_8e345b48dcf6_68 e cs
example : tests check_8e345b48dcf6_68 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第十二条（节选）　支持研发应用电池、甲醇等绿色动力和智能航行等技术，开发满足不同应用场景需求的标准化船舶系列产品，提升绿色智能船舶技术水平和市场竞争力。
政策表述与事项
-/
def check_52f1fd04151d_12 : Rule := ⟨"", [.support], .none, "研发应用电池、甲醇等绿色动力和智能航行等技术，开发满足不同应用场景需求的标准化船舶系列产品，提升绿色智能船舶技术水平和市场竞争力"⟩
theorem rule_52f1fd04151d_12 (e : Evidence) (cs : List Claim) :
    review check_52f1fd04151d_12 e cs = .matchesText ↔ applies check_52f1fd04151d_12 e cs :=
  matches_iff check_52f1fd04151d_12 e cs
example : tests check_52f1fd04151d_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第二十七条（节选）　鼓励推广应用新技术、新工艺、新设备和新材料，推进停车场的绿色低碳建设。
政策表述与事项
-/
def check_613df14624c2_27 : Rule := ⟨"", [.encourage], .none, "推广应用新技术、新工艺、新设备和新材料，推进停车场的绿色低碳建设"⟩
theorem rule_613df14624c2_27 (e : Evidence) (cs : List Claim) :
    review check_613df14624c2_27 e cs = .matchesText ↔ applies check_613df14624c2_27 e cs :=
  matches_iff check_613df14624c2_27 e cs
example : tests check_613df14624c2_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第二十三条（节选）　鼓励和引导保险机构开发适应青年创新创业特点的保险产品，扩大科技创新增信服务覆盖面，提供信用保证、风险补偿等保险服务。
政策表述与事项
-/
def check_ffaaabdffade_23 : Rule := ⟨"", [.encourage, .guide], .none, "保险机构开发适应青年创新创业特点的保险产品，扩大科技创新增信服务覆盖面，提供信用保证、风险补偿等保险服务"⟩
theorem rule_ffaaabdffade_23 (e : Evidence) (cs : List Claim) :
    review check_ffaaabdffade_23 e cs = .matchesText ↔ applies check_ffaaabdffade_23 e cs :=
  matches_iff check_ffaaabdffade_23 e cs
example : tests check_ffaaabdffade_23 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第二十条（节选）　鼓励和支持公证机构开展家事、商事、行政执法、司法、金融等领域服务，通过开展在线电子证据保全保管、司法辅助等公证活动，推进矛盾纠纷预防。
政策表述与事项
-/
def check_eaa655a05615_20 : Rule := ⟨"", [.encourage, .support], .none, "公证机构开展家事、商事、行政执法、司法、金融等领域服务，通过开展在线电子证据保全保管、司法辅助等公证活动，推进矛盾纠纷预防"⟩
theorem rule_eaa655a05615_20 (e : Evidence) (cs : List Claim) :
    review check_eaa655a05615_20 e cs = .matchesText ↔ applies check_eaa655a05615_20 e cs :=
  matches_iff check_eaa655a05615_20 e cs
example : tests check_eaa655a05615_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第三十六条（节选）　鼓励调解组织和人民调解员协会为人民调解员购买人身意外伤害保险等，为其履职提供保障。
政策表述与事项
-/
def check_eaa655a05615_36 : Rule := ⟨"", [.encourage], .none, "调解组织和人民调解员协会为人民调解员购买人身意外伤害保险等，为其履职提供保障"⟩
theorem rule_eaa655a05615_36 (e : Evidence) (cs : List Claim) :
    review check_eaa655a05615_36 e cs = .matchesText ↔ applies check_eaa655a05615_36 e cs :=
  matches_iff check_eaa655a05615_36 e cs
example : tests check_eaa655a05615_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
