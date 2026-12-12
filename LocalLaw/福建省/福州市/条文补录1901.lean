import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第八条（节选）　鼓励企业拥有自主专利技术，政府财政资金优先扶持发明专利及核心专利技术在本市的实施和产业化。
政策表述与事项
-/
def check_d30c9db2523d_8 : Rule := ⟨"", [.encourage], .none, "企业拥有自主专利技术，政府财政资金优先扶持发明专利及核心专利技术在本市的实施和产业化"⟩
theorem rule_d30c9db2523d_8 (e : Evidence) (cs : List Claim) :
    review check_d30c9db2523d_8 e cs = .matchesText ↔ applies check_d30c9db2523d_8 e cs :=
  matches_iff check_d30c9db2523d_8 e cs
example : tests check_d30c9db2523d_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第十一条（节选）　鼓励企事业单位和其他组织开展水资源保护、水污染防治、水环境治理与水生态修复等科学技术研究，推广和应用先进的科学技术，提高全域治水科学技术水平。
政策表述与事项
-/
def check_7b43cc60864e_11 : Rule := ⟨"", [.encourage], .none, "企事业单位和其他组织开展水资源保护、水污染防治、水环境治理与水生态修复等科学技术研究，推广和应用先进的科学技术，提高全域治水科学技术水平"⟩
theorem rule_7b43cc60864e_11 (e : Evidence) (cs : List Claim) :
    review check_7b43cc60864e_11 e cs = .matchesText ↔ applies check_7b43cc60864e_11 e cs :=
  matches_iff check_7b43cc60864e_11 e cs
example : tests check_7b43cc60864e_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第五十八条（节选）　鼓励和支持新建、在建水利工程在规划、设计、建设中融入水文化元素，配建水文化、水利科普展示场所，发掘水利工程文化功能。
政策表述与事项
-/
def check_7b43cc60864e_58 : Rule := ⟨"", [.encourage, .support], .none, "新建、在建水利工程在规划、设计、建设中融入水文化元素，配建水文化、水利科普展示场所，发掘水利工程文化功能"⟩
theorem rule_7b43cc60864e_58 (e : Evidence) (cs : List Claim) :
    review check_7b43cc60864e_58 e cs = .matchesText ↔ applies check_7b43cc60864e_58 e cs :=
  matches_iff check_7b43cc60864e_58 e cs
example : tests check_7b43cc60864e_58 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第三十一条（节选）　鼓励挖掘古树名木、古树群的历史、文化、生态、人文价值，利用森林步道串联古树名木、古树群，建设古树公园、生态文明科普教育基地等，发展生态休闲旅游。
政策表述与事项
-/
def check_b3096f3b2d62_31 : Rule := ⟨"", [.encourage], .none, "挖掘古树名木、古树群的历史、文化、生态、人文价值，利用森林步道串联古树名木、古树群，建设古树公园、生态文明科普教育基地等，发展生态休闲旅游"⟩
theorem rule_b3096f3b2d62_31 (e : Evidence) (cs : List Claim) :
    review check_b3096f3b2d62_31 e cs = .matchesText ↔ applies check_b3096f3b2d62_31 e cs :=
  matches_iff check_b3096f3b2d62_31 e cs
example : tests check_b3096f3b2d62_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第七条（节选）　鼓励单位和个人以捐赠、捐资、认养、植树纪念等方式，参与园林绿化建设和养护。
政策表述与事项
-/
def check_29311054c9b5_7 : Rule := ⟨"", [.encourage], .none, "单位和个人以捐赠、捐资、认养、植树纪念等方式，参与园林绿化建设和养护"⟩
theorem rule_29311054c9b5_7 (e : Evidence) (cs : List Claim) :
    review check_29311054c9b5_7 e cs = .matchesText ↔ applies check_29311054c9b5_7 e cs :=
  matches_iff check_29311054c9b5_7 e cs
example : tests check_29311054c9b5_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第三十一条（节选）　鼓励养犬人投保犬只责任险，对饲养的犬只实行绝育措施。
政策表述与事项
-/
def check_a9d12d9a9870_31 : Rule := ⟨"", [.encourage], .none, "养犬人投保犬只责任险，对饲养的犬只实行绝育措施"⟩
theorem rule_a9d12d9a9870_31 (e : Evidence) (cs : List Claim) :
    review check_a9d12d9a9870_31 e cs = .matchesText ↔ applies check_a9d12d9a9870_31 e cs :=
  matches_iff check_a9d12d9a9870_31 e cs
example : tests check_a9d12d9a9870_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第二十一条（节选）　鼓励拍卖企业定期举办寿山石雕艺术品拍卖会，拓展寿山石雕作品收藏和拍卖市场，扩大寿山石雕的文化艺术影响力。
政策表述与事项
-/
def check_23bec4089733_21 : Rule := ⟨"", [.encourage], .none, "拍卖企业定期举办寿山石雕艺术品拍卖会，拓展寿山石雕作品收藏和拍卖市场，扩大寿山石雕的文化艺术影响力"⟩
theorem rule_23bec4089733_21 (e : Evidence) (cs : List Claim) :
    review check_23bec4089733_21 e cs = .matchesText ↔ applies check_23bec4089733_21 e cs :=
  matches_iff check_23bec4089733_21 e cs
example : tests check_23bec4089733_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第二十二条（节选）　鼓励和支持寿山石雕企业与国内电商合作建设寿山石雕电商平台，开展线上展示、交易、拍卖、定制等业务。
政策表述与事项
-/
def check_23bec4089733_22 : Rule := ⟨"", [.encourage, .support], .none, "寿山石雕企业与国内电商合作建设寿山石雕电商平台，开展线上展示、交易、拍卖、定制等业务"⟩
theorem rule_23bec4089733_22 (e : Evidence) (cs : List Claim) :
    review check_23bec4089733_22 e cs = .matchesText ↔ applies check_23bec4089733_22 e cs :=
  matches_iff check_23bec4089733_22 e cs
example : tests check_23bec4089733_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第二十三条（节选）　鼓励和支持寿山石雕生产企业和从艺人员在继承传统雕刻技艺的基础上研发新工艺，开发新产品。
政策表述与事项
-/
def check_23bec4089733_23 : Rule := ⟨"", [.encourage, .support], .none, "寿山石雕生产企业和从艺人员在继承传统雕刻技艺的基础上研发新工艺，开发新产品"⟩
theorem rule_23bec4089733_23 (e : Evidence) (cs : List Claim) :
    review check_23bec4089733_23 e cs = .matchesText ↔ applies check_23bec4089733_23 e cs :=
  matches_iff check_23bec4089733_23 e cs
example : tests check_23bec4089733_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第十七条（节选）　倡导婚事新办、喜事俭办、丧事简办，反对高额礼金、高价彩礼、薄养厚葬，推动移风易俗宣传教育进机关、进校园、进企业、进村居、进家庭。
政策表述与事项
-/
def check_f90cb62a7e56_17 : Rule := ⟨"", [.advocate], .none, "婚事新办、喜事俭办、丧事简办，反对高额礼金、高价彩礼、薄养厚葬，推动移风易俗宣传教育进机关、进校园、进企业、进村居、进家庭"⟩
theorem rule_f90cb62a7e56_17 (e : Evidence) (cs : List Claim) :
    review check_f90cb62a7e56_17 e cs = .matchesText ↔ applies check_f90cb62a7e56_17 e cs :=
  matches_iff check_f90cb62a7e56_17 e cs
example : tests check_f90cb62a7e56_17 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第十八条（节选）　鼓励和支持单位和个人开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医和环境保护等慈善公益活动，为空巢老人、留守儿童、困境儿童、失独家庭、残疾人和外来务工人员未成年子女等社会弱势群体提供帮助。
政策表述与事项
-/
def check_f90cb62a7e56_18 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医和环境保护等慈善公益活动，为空巢老人、留守儿童、困境儿童、失独家庭、残疾人和外来务工人员未成年子女等社会弱势群体提供帮助"⟩
theorem rule_f90cb62a7e56_18 (e : Evidence) (cs : List Claim) :
    review check_f90cb62a7e56_18 e cs = .matchesText ↔ applies check_f90cb62a7e56_18 e cs :=
  matches_iff check_f90cb62a7e56_18 e cs
example : tests check_f90cb62a7e56_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第二十二条（节选）　鼓励实施与自身能力相符的见义勇为行为。
政策表述与事项
-/
def check_f90cb62a7e56_22 : Rule := ⟨"", [.encourage], .none, "实施与自身能力相符的见义勇为行为"⟩
theorem rule_f90cb62a7e56_22 (e : Evidence) (cs : List Claim) :
    review check_f90cb62a7e56_22 e cs = .matchesText ↔ applies check_f90cb62a7e56_22 e cs :=
  matches_iff check_f90cb62a7e56_22 e cs
example : tests check_f90cb62a7e56_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第二十四条（节选）　鼓励公民践行低碳、环保、绿色生活方式，优先选择公共交通工具出行，节约使用水、电力、燃油、天然气等资源，减少使用塑料制品。
政策表述与事项
-/
def check_f90cb62a7e56_24 : Rule := ⟨"", [.encourage], .none, "公民践行低碳、环保、绿色生活方式，优先选择公共交通工具出行，节约使用水、电力、燃油、天然气等资源，减少使用塑料制品"⟩
theorem rule_f90cb62a7e56_24 (e : Evidence) (cs : List Claim) :
    review check_f90cb62a7e56_24 e cs = .matchesText ↔ applies check_f90cb62a7e56_24 e cs :=
  matches_iff check_f90cb62a7e56_24 e cs
example : tests check_f90cb62a7e56_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第二十五条（节选）　鼓励国家机关、企业事业单位、村（居）民委员会和其他社会组织利用本单位场所、设施设立爱心服务点，为环卫工人、户外工作人员以及其他需要帮助的人员提供饮用水、饭菜加热、遮风避雨和便携设备充电等便利服务。
政策表述与事项
-/
def check_f90cb62a7e56_25 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、村（居）民委员会和其他社会组织利用本单位场所、设施设立爱心服务点，为环卫工人、户外工作人员以及其他需要帮助的人员提供饮用水、饭菜加热、遮风避雨和便携设备充电等便利服务"⟩
theorem rule_f90cb62a7e56_25 (e : Evidence) (cs : List Claim) :
    review check_f90cb62a7e56_25 e cs = .matchesText ↔ applies check_f90cb62a7e56_25 e cs :=
  matches_iff check_f90cb62a7e56_25 e cs
example : tests check_f90cb62a7e56_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第十五条（节选）　鼓励行业协会和科研机构开展重点单位气象灾害防御能力研究，为重点单位提供气象服务。
政策表述与事项
-/
def check_f0340ce2a788_15 : Rule := ⟨"", [.encourage], .none, "行业协会和科研机构开展重点单位气象灾害防御能力研究，为重点单位提供气象服务"⟩
theorem rule_f0340ce2a788_15 (e : Evidence) (cs : List Claim) :
    review check_f0340ce2a788_15 e cs = .matchesText ↔ applies check_f0340ce2a788_15 e cs :=
  matches_iff check_f0340ce2a788_15 e cs
example : tests check_f0340ce2a788_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第六条（节选）　鼓励、引导海丝史迹所在地村（居）民委员会依法制定村规民约，建立群众性保护组织，参与保护海丝史迹。
政策表述与事项
-/
def check_04200050cec4_6 : Rule := ⟨"", [.encourage, .guide], .none, "海丝史迹所在地村（居）民委员会依法制定村规民约，建立群众性保护组织，参与保护海丝史迹"⟩
theorem rule_04200050cec4_6 (e : Evidence) (cs : List Claim) :
    review check_04200050cec4_6 e cs = .matchesText ↔ applies check_04200050cec4_6 e cs :=
  matches_iff check_04200050cec4_6 e cs
example : tests check_04200050cec4_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第四十一条（节选）　支持福州马祖两地合作建立湿地生态自然教育基地，开展湿地保护科学技术、管理模式、生态自然教育等方面交流，促进海峡两岸湿地生态保护融合发展。
政策表述与事项
-/
def check_39f63e2f1184_41 : Rule := ⟨"", [.support], .none, "福州马祖两地合作建立湿地生态自然教育基地，开展湿地保护科学技术、管理模式、生态自然教育等方面交流，促进海峡两岸湿地生态保护融合发展"⟩
theorem rule_39f63e2f1184_41 (e : Evidence) (cs : List Claim) :
    review check_39f63e2f1184_41 e cs = .matchesText ↔ applies check_39f63e2f1184_41 e cs :=
  matches_iff check_39f63e2f1184_41 e cs
example : tests check_39f63e2f1184_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第十条（节选）　鼓励和支持生活垃圾处置科技创新，促进生活垃圾处置先进技术、工艺的研究开发和转化应用，提高生活垃圾处置的科技水平。
政策表述与事项
-/
def check_f7489d76a3d3_10 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾处置科技创新，促进生活垃圾处置先进技术、工艺的研究开发和转化应用，提高生活垃圾处置的科技水平"⟩
theorem rule_f7489d76a3d3_10 (e : Evidence) (cs : List Claim) :
    review check_f7489d76a3d3_10 e cs = .matchesText ↔ applies check_f7489d76a3d3_10 e cs :=
  matches_iff check_f7489d76a3d3_10 e cs
example : tests check_f7489d76a3d3_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第十五条（节选）　鼓励私营企业参与能源、交通、水利等基础设施的投资，参加公益事业建设和公益活动；
政策表述与事项
-/
def check_25865606be1a_15 : Rule := ⟨"", [.encourage], .none, "私营企业参与能源、交通、水利等基础设施的投资，参加公益事业建设和公益活动"⟩
theorem rule_25865606be1a_15 (e : Evidence) (cs : List Claim) :
    review check_25865606be1a_15 e cs = .matchesText ↔ applies check_25865606be1a_15 e cs :=
  matches_iff check_25865606be1a_15 e cs
example : tests check_25865606be1a_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第十一条（节选）　鼓励和支持企业实施技术标准化战略，参与国际标准、国家标准、行业标准和地方标准的制订。
政策表述与事项
-/
def check_22c06a0b0122_11 : Rule := ⟨"", [.encourage, .support], .none, "企业实施技术标准化战略，参与国际标准、国家标准、行业标准和地方标准的制订"⟩
theorem rule_22c06a0b0122_11 (e : Evidence) (cs : List Claim) :
    review check_22c06a0b0122_11 e cs = .matchesText ↔ applies check_22c06a0b0122_11 e cs :=
  matches_iff check_22c06a0b0122_11 e cs
example : tests check_22c06a0b0122_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第十一条（节选）　支持市老年大学、市开放大学和市社区大学通过建立分校、设置教学点或者举办培训班等方式，构建市、县（市、区）、乡（镇）、村（居）四级老年教育办学网络。
政策表述与事项
-/
def check_d7bf4fdee09a_11 : Rule := ⟨"", [.support], .none, "市老年大学、市开放大学和市社区大学通过建立分校、设置教学点或者举办培训班等方式，构建市、县（市、区）、乡（镇）、村（居）四级老年教育办学网络"⟩
theorem rule_d7bf4fdee09a_11 (e : Evidence) (cs : List Claim) :
    review check_d7bf4fdee09a_11 e cs = .matchesText ↔ applies check_d7bf4fdee09a_11 e cs :=
  matches_iff check_d7bf4fdee09a_11 e cs
example : tests check_d7bf4fdee09a_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第十六条（节选）　支持符合条件的教育、卫生健康、体育、文艺、科技、法律等工作者和非物质文化遗产代表性项目的代表性传承人进入老年教育师资信息库，参与老年教学活动。
政策表述与资格
-/
def check_d7bf4fdee09a_16 : Rule := ⟨"", [.support], .qualification "符合条件的", "教育、卫生健康、体育、文艺、科技、法律等工作者和非物质文化遗产代表性项目的代表性传承人进入老年教育师资信息库，参与老年教学活动"⟩
theorem rule_d7bf4fdee09a_16 (e : Evidence) (cs : List Claim) :
    review check_d7bf4fdee09a_16 e cs = .matchesText ↔ applies check_d7bf4fdee09a_16 e cs :=
  matches_iff check_d7bf4fdee09a_16 e cs
example : tests check_d7bf4fdee09a_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第十八条（节选）　鼓励有条件的高等学校、中等职业学校加强老年教育相关学科和专业建设，培养老年教育教学和管理人才，开展老年教育基础理论及其应用的研究和学术交流。
政策表述与资格
-/
def check_d7bf4fdee09a_18 : Rule := ⟨"", [.encourage], .qualification "有条件的", "高等学校、中等职业学校加强老年教育相关学科和专业建设，培养老年教育教学和管理人才，开展老年教育基础理论及其应用的研究和学术交流"⟩
theorem rule_d7bf4fdee09a_18 (e : Evidence) (cs : List Claim) :
    review check_d7bf4fdee09a_18 e cs = .matchesText ↔ applies check_d7bf4fdee09a_18 e cs :=
  matches_iff check_d7bf4fdee09a_18 e cs
example : tests check_d7bf4fdee09a_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第二十二条（节选）　鼓励老年教育机构与各类养老服务机构合作，通过开设课程、举办讲座等形式开展老年教育活动。
政策表述与事项
-/
def check_d7bf4fdee09a_22 : Rule := ⟨"", [.encourage], .none, "老年教育机构与各类养老服务机构合作，通过开设课程、举办讲座等形式开展老年教育活动"⟩
theorem rule_d7bf4fdee09a_22 (e : Evidence) (cs : List Claim) :
    review check_d7bf4fdee09a_22 e cs = .matchesText ↔ applies check_d7bf4fdee09a_22 e cs :=
  matches_iff check_d7bf4fdee09a_22 e cs
example : tests check_d7bf4fdee09a_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第二十三条（节选）　鼓励老年教育机构与港澳台地区老年教育机构交流，合作开展教学研究、成果应用和人才培训等活动。
政策表述与事项
-/
def check_d7bf4fdee09a_23 : Rule := ⟨"", [.encourage], .none, "老年教育机构与港澳台地区老年教育机构交流，合作开展教学研究、成果应用和人才培训等活动"⟩
theorem rule_d7bf4fdee09a_23 (e : Evidence) (cs : List Claim) :
    review check_d7bf4fdee09a_23 e cs = .matchesText ↔ applies check_d7bf4fdee09a_23 e cs :=
  matches_iff check_d7bf4fdee09a_23 e cs
example : tests check_d7bf4fdee09a_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第十五条（节选）　支持脱胎漆器专业检验检测机构建设，为脱胎漆器产品检验检测提供公共平台。
政策表述与事项
-/
def check_2ad1c08051fc_15 : Rule := ⟨"", [.support], .none, "脱胎漆器专业检验检测机构建设，为脱胎漆器产品检验检测提供公共平台"⟩
theorem rule_2ad1c08051fc_15 (e : Evidence) (cs : List Claim) :
    review check_2ad1c08051fc_15 e cs = .matchesText ↔ applies check_2ad1c08051fc_15 e cs :=
  matches_iff check_2ad1c08051fc_15 e cs
example : tests check_2ad1c08051fc_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第二十条（节选）　鼓励拍卖企业举办脱胎漆器拍卖会，拓展脱胎漆器作品收藏和拍卖市场。
政策表述与事项
-/
def check_2ad1c08051fc_20 : Rule := ⟨"", [.encourage], .none, "拍卖企业举办脱胎漆器拍卖会，拓展脱胎漆器作品收藏和拍卖市场"⟩
theorem rule_2ad1c08051fc_20 (e : Evidence) (cs : List Claim) :
    review check_2ad1c08051fc_20 e cs = .matchesText ↔ applies check_2ad1c08051fc_20 e cs :=
  matches_iff check_2ad1c08051fc_20 e cs
example : tests check_2ad1c08051fc_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第二十一条（节选）　鼓励脱胎漆器生产企业和从艺人员在继承传统制作技艺的基础上，研发新品种、新工艺，开发衍生品、宣传品、文化创意产品以及适应现代生活需求的工艺美术品，促进产业创新发展。
政策表述与事项
-/
def check_2ad1c08051fc_21 : Rule := ⟨"", [.encourage], .none, "脱胎漆器生产企业和从艺人员在继承传统制作技艺的基础上，研发新品种、新工艺，开发衍生品、宣传品、文化创意产品以及适应现代生活需求的工艺美术品，促进产业创新发展"⟩
theorem rule_2ad1c08051fc_21 (e : Evidence) (cs : List Claim) :
    review check_2ad1c08051fc_21 e cs = .matchesText ↔ applies check_2ad1c08051fc_21 e cs :=
  matches_iff check_2ad1c08051fc_21 e cs
example : tests check_2ad1c08051fc_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第十九条（节选）　鼓励和支持研发软木画新品种、新工艺，开发软木画衍生品、宣传品和适应现代生活需求的工艺美术品。
政策表述与事项
-/
def check_458bcebead27_19 : Rule := ⟨"", [.encourage, .support], .none, "研发软木画新品种、新工艺，开发软木画衍生品、宣传品和适应现代生活需求的工艺美术品"⟩
theorem rule_458bcebead27_19 (e : Evidence) (cs : List Claim) :
    review check_458bcebead27_19 e cs = .matchesText ↔ applies check_458bcebead27_19 e cs :=
  matches_iff check_458bcebead27_19 e cs
example : tests check_458bcebead27_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第二十条（节选）　鼓励和支持举办软木画创新创意等工艺美术赛事，促进软木画技艺创新发展。
政策表述与事项
-/
def check_458bcebead27_20 : Rule := ⟨"", [.encourage, .support], .none, "举办软木画创新创意等工艺美术赛事，促进软木画技艺创新发展"⟩
theorem rule_458bcebead27_20 (e : Evidence) (cs : List Claim) :
    review check_458bcebead27_20 e cs = .matchesText ↔ applies check_458bcebead27_20 e cs :=
  matches_iff check_458bcebead27_20 e cs
example : tests check_458bcebead27_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第十一条（节选）　鼓励和支持闽剧代表性传承人、闽剧名家设立闽剧传习所、工作室等，开展带徒授艺、参与闽剧艺术教学、演出等活动。
政策表述与事项
-/
def check_1087593c9d7e_11 : Rule := ⟨"", [.encourage, .support], .none, "闽剧代表性传承人、闽剧名家设立闽剧传习所、工作室等，开展带徒授艺、参与闽剧艺术教学、演出等活动"⟩
theorem rule_1087593c9d7e_11 (e : Evidence) (cs : List Claim) :
    review check_1087593c9d7e_11 e cs = .matchesText ↔ applies check_1087593c9d7e_11 e cs :=
  matches_iff check_1087593c9d7e_11 e cs
example : tests check_1087593c9d7e_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第二十条（节选）　鼓励和支持闽剧演出团体在海外华人华侨聚居地进行展演，依法开展闽剧对外文化合作和交流活动，提高闽剧艺术的影响力。
政策表述与事项
-/
def check_1087593c9d7e_20 : Rule := ⟨"", [.encourage, .support], .none, "闽剧演出团体在海外华人华侨聚居地进行展演，依法开展闽剧对外文化合作和交流活动，提高闽剧艺术的影响力"⟩
theorem rule_1087593c9d7e_20 (e : Evidence) (cs : List Claim) :
    review check_1087593c9d7e_20 e cs = .matchesText ↔ applies check_1087593c9d7e_20 e cs :=
  matches_iff check_1087593c9d7e_20 e cs
example : tests check_1087593c9d7e_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第十五条（节选）　鼓励、支持餐饮烹饪行业协会制定闽菜团体标准，促进行业发展。
政策表述与事项
-/
def check_00618cc66b09_15 : Rule := ⟨"", [.encourage, .support], .none, "餐饮烹饪行业协会制定闽菜团体标准，促进行业发展"⟩
theorem rule_00618cc66b09_15 (e : Evidence) (cs : List Claim) :
    review check_00618cc66b09_15 e cs = .matchesText ↔ applies check_00618cc66b09_15 e cs :=
  matches_iff check_00618cc66b09_15 e cs
example : tests check_00618cc66b09_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第十七条（节选）　鼓励、支持餐饮企业开展闽菜品牌建设，发展连锁经营。
政策表述与事项
-/
def check_00618cc66b09_17 : Rule := ⟨"", [.encourage, .support], .none, "餐饮企业开展闽菜品牌建设，发展连锁经营"⟩
theorem rule_00618cc66b09_17 (e : Evidence) (cs : List Claim) :
    review check_00618cc66b09_17 e cs = .matchesText ↔ applies check_00618cc66b09_17 e cs :=
  matches_iff check_00618cc66b09_17 e cs
example : tests check_00618cc66b09_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第十八条（节选）　鼓励、支持利用闽菜技艺资源开发适应市场需求的菜肴（点心）新品，创新产业运作模式，创作与闽菜技艺文化有关的书籍、影视、戏曲等文艺作品。
政策表述与事项
-/
def check_00618cc66b09_18 : Rule := ⟨"", [.encourage, .support], .none, "利用闽菜技艺资源开发适应市场需求的菜肴（点心）新品，创新产业运作模式，创作与闽菜技艺文化有关的书籍、影视、戏曲等文艺作品"⟩
theorem rule_00618cc66b09_18 (e : Evidence) (cs : List Claim) :
    review check_00618cc66b09_18 e cs = .matchesText ↔ applies check_00618cc66b09_18 e cs :=
  matches_iff check_00618cc66b09_18 e cs
example : tests check_00618cc66b09_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第八条（节选）　鼓励公民、法人和其他组织依法进行非物质文化遗产调查，并将实物图片、资料复制件等送交所在地县（市、区）文化主管部门。
政策表述与事项
-/
def check_f3a21e21da68_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依法进行非物质文化遗产调查，并将实物图片、资料复制件等送交所在地县（市、区）文化主管部门"⟩
theorem rule_f3a21e21da68_8 (e : Evidence) (cs : List Claim) :
    review check_f3a21e21da68_8 e cs = .matchesText ↔ applies check_f3a21e21da68_8 e cs :=
  matches_iff check_f3a21e21da68_8 e cs
example : tests check_f3a21e21da68_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
