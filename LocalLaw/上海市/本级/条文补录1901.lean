import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第八条（节选）　本市鼓励和支持中医药科学研究与创新发展，完善中医药科研评价体系，推广应用中医药科研成果，保护中医药知识产权，提高中医药科学技术水平。
政策表述与事项
-/
def check_081afdb5775d_8 : Rule := ⟨"本市", [.encourage, .support], .none, "中医药科学研究与创新发展，完善中医药科研评价体系，推广应用中医药科研成果，保护中医药知识产权，提高中医药科学技术水平"⟩
theorem rule_081afdb5775d_8 (e : Evidence) (cs : List Claim) :
    review check_081afdb5775d_8 e cs = .matchesText ↔ applies check_081afdb5775d_8 e cs :=
  matches_iff check_081afdb5775d_8 e cs
example : tests check_081afdb5775d_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第十条（节选）　鼓励中医药学术团体组织开展学术交流、中医药咨询服务，宣传中医药知识，开展中医药人员继续教育。
政策表述与事项
-/
def check_081afdb5775d_10 : Rule := ⟨"", [.encourage], .none, "中医药学术团体组织开展学术交流、中医药咨询服务，宣传中医药知识，开展中医药人员继续教育"⟩
theorem rule_081afdb5775d_10 (e : Evidence) (cs : List Claim) :
    review check_081afdb5775d_10 e cs = .matchesText ↔ applies check_081afdb5775d_10 e cs :=
  matches_iff check_081afdb5775d_10 e cs
example : tests check_081afdb5775d_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第十六条（节选）　鼓励社会力量举办的其他医疗机构综合运用中医诊疗技术和方法，提供中医药服务。
政策表述与事项
-/
def check_081afdb5775d_16 : Rule := ⟨"", [.encourage], .none, "社会力量举办的其他医疗机构综合运用中医诊疗技术和方法，提供中医药服务"⟩
theorem rule_081afdb5775d_16 (e : Evidence) (cs : List Claim) :
    review check_081afdb5775d_16 e cs = .matchesText ↔ applies check_081afdb5775d_16 e cs :=
  matches_iff check_081afdb5775d_16 e cs
example : tests check_081afdb5775d_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第二十一条（节选）　本市鼓励市级中医医院发挥品牌、医疗管理和学科技术人才优势，组建区域性中医医疗联合体或者医疗集团，加强人才一体化和技术、管理标准化建设。
政策表述与事项
-/
def check_081afdb5775d_21 : Rule := ⟨"本市", [.encourage], .none, "市级中医医院发挥品牌、医疗管理和学科技术人才优势，组建区域性中医医疗联合体或者医疗集团，加强人才一体化和技术、管理标准化建设"⟩
theorem rule_081afdb5775d_21 (e : Evidence) (cs : List Claim) :
    review check_081afdb5775d_21 e cs = .matchesText ↔ applies check_081afdb5775d_21 e cs :=
  matches_iff check_081afdb5775d_21 e cs
example : tests check_081afdb5775d_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第二十六条（节选）　鼓励中医医疗机构发挥技术、人才等资源优势，为中医养生保健机构的规范发展提供技术支撑。
政策表述与事项
-/
def check_081afdb5775d_26 : Rule := ⟨"", [.encourage], .none, "中医医疗机构发挥技术、人才等资源优势，为中医养生保健机构的规范发展提供技术支撑"⟩
theorem rule_081afdb5775d_26 (e : Evidence) (cs : List Claim) :
    review check_081afdb5775d_26 e cs = .matchesText ↔ applies check_081afdb5775d_26 e cs :=
  matches_iff check_081afdb5775d_26 e cs
example : tests check_081afdb5775d_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第三十五条（节选）　本市支持实施中医药教育的高等院校发展，按照国家规定加强中医药院校临床和实践教学基地建设。
政策表述与事项
-/
def check_081afdb5775d_35 : Rule := ⟨"本市", [.support], .none, "实施中医药教育的高等院校发展，按照国家规定加强中医药院校临床和实践教学基地建设"⟩
theorem rule_081afdb5775d_35 (e : Evidence) (cs : List Claim) :
    review check_081afdb5775d_35 e cs = .matchesText ↔ applies check_081afdb5775d_35 e cs :=
  matches_iff check_081afdb5775d_35 e cs
example : tests check_081afdb5775d_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第三十八条（节选）　本市鼓励和支持具有丰富临床经验和技术专长的中医医师、中药专业技术人员带徒授业，并作为其职称评审、评优评先的重要依据。
政策表述与事项
-/
def check_081afdb5775d_38 : Rule := ⟨"本市", [.encourage, .support], .none, "具有丰富临床经验和技术专长的中医医师、中药专业技术人员带徒授业，并作为其职称评审、评优评先的重要依据"⟩
theorem rule_081afdb5775d_38 (e : Evidence) (cs : List Claim) :
    review check_081afdb5775d_38 e cs = .matchesText ↔ applies check_081afdb5775d_38 e cs :=
  matches_iff check_081afdb5775d_38 e cs
example : tests check_081afdb5775d_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第四十六条（节选）　鼓励研发中医药文化创意产品，创作中医药文化和科普作品。
政策表述与事项
-/
def check_081afdb5775d_46 : Rule := ⟨"", [.encourage], .none, "研发中医药文化创意产品，创作中医药文化和科普作品"⟩
theorem rule_081afdb5775d_46 (e : Evidence) (cs : List Claim) :
    review check_081afdb5775d_46 e cs = .matchesText ↔ applies check_081afdb5775d_46 e cs :=
  matches_iff check_081afdb5775d_46 e cs
example : tests check_081afdb5775d_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第九条（节选）　本市支持和鼓励企业事业单位、社会组织和公民等社会力量，利用自身资源和优势，拓展功能，开放或者建设其他可供学校开展校外实践教育的场馆、设施。
政策表述与事项
-/
def check_528fa7c693c3_9 : Rule := ⟨"本市", [.support, .encourage], .none, "企业事业单位、社会组织和公民等社会力量，利用自身资源和优势，拓展功能，开放或者建设其他可供学校开展校外实践教育的场馆、设施"⟩
theorem rule_528fa7c693c3_9 (e : Evidence) (cs : List Claim) :
    review check_528fa7c693c3_9 e cs = .matchesText ↔ applies check_528fa7c693c3_9 e cs :=
  matches_iff check_528fa7c693c3_9 e cs
example : tests check_528fa7c693c3_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第十条（节选）　鼓励校外实践教育场所提供延时服务、错时服务，满足学生的校外实践教育需求。
政策表述与事项
-/
def check_528fa7c693c3_10 : Rule := ⟨"", [.encourage], .none, "校外实践教育场所提供延时服务、错时服务，满足学生的校外实践教育需求"⟩
theorem rule_528fa7c693c3_10 (e : Evidence) (cs : List Claim) :
    review check_528fa7c693c3_10 e cs = .matchesText ↔ applies check_528fa7c693c3_10 e cs :=
  matches_iff check_528fa7c693c3_10 e cs
example : tests check_528fa7c693c3_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第十五条（节选）　鼓励校外实践教育场所建设智慧场馆，利用人工智能等现代信息技术，拓展数字化实践体验场景，推动数字化教育资源开放共享，提高校外实践教育效能。
政策表述与事项
-/
def check_528fa7c693c3_15 : Rule := ⟨"", [.encourage], .none, "校外实践教育场所建设智慧场馆，利用人工智能等现代信息技术，拓展数字化实践体验场景，推动数字化教育资源开放共享，提高校外实践教育效能"⟩
theorem rule_528fa7c693c3_15 (e : Evidence) (cs : List Claim) :
    review check_528fa7c693c3_15 e cs = .matchesText ↔ applies check_528fa7c693c3_15 e cs :=
  matches_iff check_528fa7c693c3_15 e cs
example : tests check_528fa7c693c3_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第十六条（节选）　鼓励和支持文艺、体育、科技工作者等个人以及志愿服务组织，为校外实践教育提供志愿服务。
政策表述与事项
-/
def check_528fa7c693c3_16 : Rule := ⟨"", [.encourage, .support], .none, "文艺、体育、科技工作者等个人以及志愿服务组织，为校外实践教育提供志愿服务"⟩
theorem rule_528fa7c693c3_16 (e : Evidence) (cs : List Claim) :
    review check_528fa7c693c3_16 e cs = .matchesText ↔ applies check_528fa7c693c3_16 e cs :=
  matches_iff check_528fa7c693c3_16 e cs
example : tests check_528fa7c693c3_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第二十条（节选）　鼓励高等院校、科研机构等单位开展校外实践教育的理论和应用研究，提供校外实践教育专业化支撑。
政策表述与事项
-/
def check_528fa7c693c3_20 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构等单位开展校外实践教育的理论和应用研究，提供校外实践教育专业化支撑"⟩
theorem rule_528fa7c693c3_20 (e : Evidence) (cs : List Claim) :
    review check_528fa7c693c3_20 e cs = .matchesText ↔ applies check_528fa7c693c3_20 e cs :=
  matches_iff check_528fa7c693c3_20 e cs
example : tests check_528fa7c693c3_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第四条（节选）　本市支持和引导企事业单位、人民团体、社会组织等社会各方面参与乡村振兴促进相关活动。
政策表述与事项
-/
def check_94f4eb59eabd_4 : Rule := ⟨"本市", [.support, .guide], .none, "企事业单位、人民团体、社会组织等社会各方面参与乡村振兴促进相关活动"⟩
theorem rule_94f4eb59eabd_4 (e : Evidence) (cs : List Claim) :
    review check_94f4eb59eabd_4 e cs = .matchesText ↔ applies check_94f4eb59eabd_4 e cs :=
  matches_iff check_94f4eb59eabd_4 e cs
example : tests check_94f4eb59eabd_4 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第九条（节选）　本市支持相关区与江苏省、浙江省的毗邻地区深化合作，打造区域品牌，形成绿色田园、古朴乡村、现代城镇、产业园区和谐共生的空间格局，实现生态优先、绿色发展、乡村振兴的有机结合。
政策表述与事项
-/
def check_94f4eb59eabd_9 : Rule := ⟨"本市", [.support], .none, "相关区与江苏省、浙江省的毗邻地区深化合作，打造区域品牌，形成绿色田园、古朴乡村、现代城镇、产业园区和谐共生的空间格局，实现生态优先、绿色发展、乡村振兴的有机结合"⟩
theorem rule_94f4eb59eabd_9 (e : Evidence) (cs : List Claim) :
    review check_94f4eb59eabd_9 e cs = .matchesText ↔ applies check_94f4eb59eabd_9 e cs :=
  matches_iff check_94f4eb59eabd_9 e cs
example : tests check_94f4eb59eabd_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第二十一条（节选）　鼓励企业、农民专业合作社或者其他社会组织通过技术承包、技术参股等方式，开展农业技术推广服务。
政策表述与事项
-/
def check_94f4eb59eabd_21 : Rule := ⟨"", [.encourage], .none, "企业、农民专业合作社或者其他社会组织通过技术承包、技术参股等方式，开展农业技术推广服务"⟩
theorem rule_94f4eb59eabd_21 (e : Evidence) (cs : List Claim) :
    review check_94f4eb59eabd_21 e cs = .matchesText ↔ applies check_94f4eb59eabd_21 e cs :=
  matches_iff check_94f4eb59eabd_21 e cs
example : tests check_94f4eb59eabd_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第二十四条（节选）　本市支持各类农业经营主体拓展农产品产地市场功能，就近发展中央厨房、净菜加工、主食加工，实现生产加工与物流配送高效对接。
政策表述与事项
-/
def check_94f4eb59eabd_24 : Rule := ⟨"本市", [.support], .none, "各类农业经营主体拓展农产品产地市场功能，就近发展中央厨房、净菜加工、主食加工，实现生产加工与物流配送高效对接"⟩
theorem rule_94f4eb59eabd_24 (e : Evidence) (cs : List Claim) :
    review check_94f4eb59eabd_24 e cs = .matchesText ↔ applies check_94f4eb59eabd_24 e cs :=
  matches_iff check_94f4eb59eabd_24 e cs
example : tests check_94f4eb59eabd_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第五十五条（节选）　本市支持金融机构创新促进农村集体经济发展的金融产品和服务，拓宽有效担保物范围，探索开发以生产经营设备设施、集体经营性建设用地使用权、集体物业资产、资产资源收益权、应收账款等作为抵押或者质押财产的贷款产品。
政策表述与事项
-/
def check_94f4eb59eabd_55 : Rule := ⟨"本市", [.support], .none, "金融机构创新促进农村集体经济发展的金融产品和服务，拓宽有效担保物范围，探索开发以生产经营设备设施、集体经营性建设用地使用权、集体物业资产、资产资源收益权、应收账款等作为抵押或者质押财产的贷款产品"⟩
theorem rule_94f4eb59eabd_55 (e : Evidence) (cs : List Claim) :
    review check_94f4eb59eabd_55 e cs = .matchesText ↔ applies check_94f4eb59eabd_55 e cs :=
  matches_iff check_94f4eb59eabd_55 e cs
example : tests check_94f4eb59eabd_55 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第六十四条（节选）　本市支持崇明岛深化国家全域旅游示范区建设，打造世界级休闲旅游度假岛。
政策表述与事项
-/
def check_94f4eb59eabd_64 : Rule := ⟨"本市", [.support], .none, "崇明岛深化国家全域旅游示范区建设，打造世界级休闲旅游度假岛"⟩
theorem rule_94f4eb59eabd_64 (e : Evidence) (cs : List Claim) :
    review check_94f4eb59eabd_64 e cs = .matchesText ↔ applies check_94f4eb59eabd_64 e cs :=
  matches_iff check_94f4eb59eabd_64 e cs
example : tests check_94f4eb59eabd_64 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第十九条（节选）　本市鼓励生产者、销售者投保相关产品责任险，以提高产品质量水平和产品质量事故赔付能力。
政策表述与事项
-/
def check_2515c7d45b79_19 : Rule := ⟨"本市", [.encourage], .none, "生产者、销售者投保相关产品责任险，以提高产品质量水平和产品质量事故赔付能力"⟩
theorem rule_2515c7d45b79_19 (e : Evidence) (cs : List Claim) :
    review check_2515c7d45b79_19 e cs = .matchesText ↔ applies check_2515c7d45b79_19 e cs :=
  matches_iff check_2515c7d45b79_19 e cs
example : tests check_2515c7d45b79_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第十五条（节选）　鼓励、支持人民群众积极为本市城市建设和发展建言献策，营造全社会参与人民建议征集的良好氛围。
政策表述与事项
-/
def check_0235666387e4_15 : Rule := ⟨"", [.encourage, .support], .none, "人民群众积极为本市城市建设和发展建言献策，营造全社会参与人民建议征集的良好氛围"⟩
theorem rule_0235666387e4_15 (e : Evidence) (cs : List Claim) :
    review check_0235666387e4_15 e cs = .matchesText ↔ applies check_0235666387e4_15 e cs :=
  matches_iff check_0235666387e4_15 e cs
example : tests check_0235666387e4_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第五十九条（节选）　鼓励和支持高校、科研院所通过建设专业团队、委托第三方服务机构等方式开展技术转移服务，推动科技成果转移转化。
政策表述与事项
-/
def check_9f983cac7d49_59 : Rule := ⟨"", [.encourage, .support], .none, "高校、科研院所通过建设专业团队、委托第三方服务机构等方式开展技术转移服务，推动科技成果转移转化"⟩
theorem rule_9f983cac7d49_59 (e : Evidence) (cs : List Claim) :
    review check_9f983cac7d49_59 e cs = .matchesText ↔ applies check_9f983cac7d49_59 e cs :=
  matches_iff check_9f983cac7d49_59 e cs
example : tests check_9f983cac7d49_59 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第八十三条（节选）　支持境外知名仲裁及争议解决机构按照规定在本市设立业务机构，就国际商事、海事、投资等领域发生的民商事争议开展涉外仲裁业务。
政策表述与事项
-/
def check_9f983cac7d49_83 : Rule := ⟨"", [.support], .none, "境外知名仲裁及争议解决机构按照规定在本市设立业务机构，就国际商事、海事、投资等领域发生的民商事争议开展涉外仲裁业务"⟩
theorem rule_9f983cac7d49_83 (e : Evidence) (cs : List Claim) :
    review check_9f983cac7d49_83 e cs = .matchesText ↔ applies check_9f983cac7d49_83 e cs :=
  matches_iff check_9f983cac7d49_83 e cs
example : tests check_9f983cac7d49_83 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第十六条（节选）　鼓励本市会展行业组织在长三角等区域建立会展业联动发展工作机制，建设长三角等区域特色展览展示平台，举办区域联动主题会展活动。
政策表述与事项
-/
def check_56181f5cf451_16 : Rule := ⟨"", [.encourage], .none, "本市会展行业组织在长三角等区域建立会展业联动发展工作机制，建设长三角等区域特色展览展示平台，举办区域联动主题会展活动"⟩
theorem rule_56181f5cf451_16 (e : Evidence) (cs : List Claim) :
    review check_56181f5cf451_16 e cs = .matchesText ↔ applies check_56181f5cf451_16 e cs :=
  matches_iff check_56181f5cf451_16 e cs
example : tests check_56181f5cf451_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第十九条（节选）　鼓励举办单位、场馆单位和会展服务单位运用现代信息技术，开展服务与管理创新，促进网上会展等新兴业态发展，形成线上线下会展活动的有机融合。
政策表述与事项
-/
def check_56181f5cf451_19 : Rule := ⟨"", [.encourage], .none, "举办单位、场馆单位和会展服务单位运用现代信息技术，开展服务与管理创新，促进网上会展等新兴业态发展，形成线上线下会展活动的有机融合"⟩
theorem rule_56181f5cf451_19 (e : Evidence) (cs : List Claim) :
    review check_56181f5cf451_19 e cs = .matchesText ↔ applies check_56181f5cf451_19 e cs :=
  matches_iff check_56181f5cf451_19 e cs
example : tests check_56181f5cf451_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第三十九条（节选）　支持利用住房公积金计提的相关资金按照国家和本市有关规定，用于相关保障性租赁住房建设、供应。
政策表述与事项
-/
def check_c9246deba8e8_39 : Rule := ⟨"", [.support], .none, "利用住房公积金计提的相关资金按照国家和本市有关规定，用于相关保障性租赁住房建设、供应"⟩
theorem rule_c9246deba8e8_39 (e : Evidence) (cs : List Claim) :
    review check_c9246deba8e8_39 e cs = .matchesText ↔ applies check_c9246deba8e8_39 e cs :=
  matches_iff check_c9246deba8e8_39 e cs
example : tests check_c9246deba8e8_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第四十六条（节选）　倡导通过制定居民公约、村规民约、管理规约等方式，共同推进形成住房租赁共建共治共享格局。
政策表述与方式
-/
def check_c9246deba8e8_46 : Rule := ⟨"", [.advocate], .method "通过制定居民公约、村规民约、管理规约等方式", "共同推进形成住房租赁共建共治共享格局"⟩
theorem rule_c9246deba8e8_46 (e : Evidence) (cs : List Claim) :
    review check_c9246deba8e8_46 e cs = .matchesText ↔ applies check_c9246deba8e8_46 e cs :=
  matches_iff check_c9246deba8e8_46 e cs
example : tests check_c9246deba8e8_46 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第八条（节选）　本市鼓励开展对外体育交往，传播中华体育文化，弘扬奥林匹克精神，积极参与国际体育运动。
政策表述与事项
-/
def check_5ebc768aea75_8 : Rule := ⟨"本市", [.encourage], .none, "开展对外体育交往，传播中华体育文化，弘扬奥林匹克精神，积极参与国际体育运动"⟩
theorem rule_5ebc768aea75_8 (e : Evidence) (cs : List Claim) :
    review check_5ebc768aea75_8 e cs = .matchesText ↔ applies check_5ebc768aea75_8 e cs :=
  matches_iff check_5ebc768aea75_8 e cs
example : tests check_5ebc768aea75_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第四十三条（节选）　本市鼓励发展青少年体育俱乐部、社区健身组织等各类自治性体育组织，扶持体育科学社会团体发展，推动体育基金会规范建设。
政策表述与事项
-/
def check_5ebc768aea75_43 : Rule := ⟨"本市", [.encourage], .none, "发展青少年体育俱乐部、社区健身组织等各类自治性体育组织，扶持体育科学社会团体发展，推动体育基金会规范建设"⟩
theorem rule_5ebc768aea75_43 (e : Evidence) (cs : List Claim) :
    review check_5ebc768aea75_43 e cs = .matchesText ↔ applies check_5ebc768aea75_43 e cs :=
  matches_iff check_5ebc768aea75_43 e cs
example : tests check_5ebc768aea75_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第五十五条（节选）　鼓励社会力量开展体育专业教育和职业技能培训，或者与国外高水平机构联合培养体育专业人才。
政策表述与事项
-/
def check_5ebc768aea75_55 : Rule := ⟨"", [.encourage], .none, "社会力量开展体育专业教育和职业技能培训，或者与国外高水平机构联合培养体育专业人才"⟩
theorem rule_5ebc768aea75_55 (e : Evidence) (cs : List Claim) :
    review check_5ebc768aea75_55 e cs = .matchesText ↔ applies check_5ebc768aea75_55 e cs :=
  matches_iff check_5ebc768aea75_55 e cs
example : tests check_5ebc768aea75_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第十八条（节选）　鼓励电力用户使用节能的用电设备，合理用电、节约用电。
政策表述与事项
-/
def check_bcdf40d25b74_18 : Rule := ⟨"", [.encourage], .none, "电力用户使用节能的用电设备，合理用电、节约用电"⟩
theorem rule_bcdf40d25b74_18 (e : Evidence) (cs : List Claim) :
    review check_bcdf40d25b74_18 e cs = .matchesText ↔ applies check_bcdf40d25b74_18 e cs :=
  matches_iff check_bcdf40d25b74_18 e cs
example : tests check_bcdf40d25b74_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第二十条（节选）　鼓励各区人民政府结合本地区实际，主导设立主要为本辖区内中小企业提供融资担保服务的政策性担保机构，并及时补充资本金，逐步提高担保能力。
政策表述与事项
-/
def check_475433db1909_20 : Rule := ⟨"", [.encourage], .none, "各区人民政府结合本地区实际，主导设立主要为本辖区内中小企业提供融资担保服务的政策性担保机构，并及时补充资本金，逐步提高担保能力"⟩
theorem rule_475433db1909_20 (e : Evidence) (cs : List Claim) :
    review check_475433db1909_20 e cs = .matchesText ↔ applies check_475433db1909_20 e cs :=
  matches_iff check_475433db1909_20 e cs
example : tests check_475433db1909_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第十二条（节选）　鼓励企业事业单位、社会组织和个人积极参与多元化解矛盾纠纷工作，提供捐助或者志愿服务。
政策表述与事项
-/
def check_6fc2556db1f8_12 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会组织和个人积极参与多元化解矛盾纠纷工作，提供捐助或者志愿服务"⟩
theorem rule_6fc2556db1f8_12 (e : Evidence) (cs : List Claim) :
    review check_6fc2556db1f8_12 e cs = .matchesText ↔ applies check_6fc2556db1f8_12 e cs :=
  matches_iff check_6fc2556db1f8_12 e cs
example : tests check_6fc2556db1f8_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第十七条（节选）　本市鼓励登记为社会服务机构的调解组织发展，探索设立市场化运行的调解组织，由司法行政部门进行业务指导和监督。
政策表述与事项
-/
def check_6fc2556db1f8_17 : Rule := ⟨"本市", [.encourage], .none, "登记为社会服务机构的调解组织发展，探索设立市场化运行的调解组织，由司法行政部门进行业务指导和监督"⟩
theorem rule_6fc2556db1f8_17 (e : Evidence) (cs : List Claim) :
    review check_6fc2556db1f8_17 e cs = .matchesText ↔ applies check_6fc2556db1f8_17 e cs :=
  matches_iff check_6fc2556db1f8_17 e cs
example : tests check_6fc2556db1f8_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第四十五条（节选）　鼓励和支持本市仲裁委员会、境外仲裁机构业务机构及其他争议解决机构、优质法律服务机构等入驻本市国际争议解决平台，提供一站式、国际化、便利化争议解决服务。
政策表述与事项
-/
def check_6fc2556db1f8_45 : Rule := ⟨"", [.encourage, .support], .none, "本市仲裁委员会、境外仲裁机构业务机构及其他争议解决机构、优质法律服务机构等入驻本市国际争议解决平台，提供一站式、国际化、便利化争议解决服务"⟩
theorem rule_6fc2556db1f8_45 (e : Evidence) (cs : List Claim) :
    review check_6fc2556db1f8_45 e cs = .matchesText ↔ applies check_6fc2556db1f8_45 e cs :=
  matches_iff check_6fc2556db1f8_45 e cs
example : tests check_6fc2556db1f8_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第五十八条（节选）　鼓励国有企业通过和解、调解等方式化解矛盾纠纷，维护企业合法权益。
政策表述与事项
-/
def check_6fc2556db1f8_58 : Rule := ⟨"", [.encourage], .none, "国有企业通过和解、调解等方式化解矛盾纠纷，维护企业合法权益"⟩
theorem rule_6fc2556db1f8_58 (e : Evidence) (cs : List Claim) :
    review check_6fc2556db1f8_58 e cs = .matchesText ↔ applies check_6fc2556db1f8_58 e cs :=
  matches_iff check_6fc2556db1f8_58 e cs
example : tests check_6fc2556db1f8_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第三条（节选）　鼓励以非财政资金出资购置、建设的大型科学仪器设施的管理单位，将大型科学仪器设施向社会共享。
政策表述与事项
-/
def check_3530722c2e52_3 : Rule := ⟨"", [.encourage], .none, "以非财政资金出资购置、建设的大型科学仪器设施的管理单位，将大型科学仪器设施向社会共享"⟩
theorem rule_3530722c2e52_3 (e : Evidence) (cs : List Claim) :
    review check_3530722c2e52_3 e cs = .matchesText ↔ applies check_3530722c2e52_3 e cs :=
  matches_iff check_3530722c2e52_3 e cs
example : tests check_3530722c2e52_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第十六条（节选）　支持家庭农场开展绿色食品、有机农产品、农产品地理标志认证，推动品牌建设。
政策表述与事项
-/
def check_b4a32d80851a_16 : Rule := ⟨"", [.support], .none, "家庭农场开展绿色食品、有机农产品、农产品地理标志认证，推动品牌建设"⟩
theorem rule_b4a32d80851a_16 (e : Evidence) (cs : List Claim) :
    review check_b4a32d80851a_16 e cs = .matchesText ↔ applies check_b4a32d80851a_16 e cs :=
  matches_iff check_b4a32d80851a_16 e cs
example : tests check_b4a32d80851a_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第十五条（节选）　本市鼓励研发机构、高等院校建立面向企业的技术服务网络和协同创新平台，推动科技成果与企业需求有效对接。
政策表述与事项
-/
def check_b064a02fb8d5_15 : Rule := ⟨"本市", [.encourage], .none, "研发机构、高等院校建立面向企业的技术服务网络和协同创新平台，推动科技成果与企业需求有效对接"⟩
theorem rule_b064a02fb8d5_15 (e : Evidence) (cs : List Claim) :
    review check_b064a02fb8d5_15 e cs = .matchesText ↔ applies check_b064a02fb8d5_15 e cs :=
  matches_iff check_b064a02fb8d5_15 e cs
example : tests check_b064a02fb8d5_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第二十一条（节选）　本市鼓励社会力量建设符合技术交易规律的科技成果交易网络平台，提供线上与线下相结合的专业化服务。
政策表述与事项
-/
def check_b064a02fb8d5_21 : Rule := ⟨"本市", [.encourage], .none, "社会力量建设符合技术交易规律的科技成果交易网络平台，提供线上与线下相结合的专业化服务"⟩
theorem rule_b064a02fb8d5_21 (e : Evidence) (cs : List Claim) :
    review check_b064a02fb8d5_21 e cs = .matchesText ↔ applies check_b064a02fb8d5_21 e cs :=
  matches_iff check_b064a02fb8d5_21 e cs
example : tests check_b064a02fb8d5_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第二十二条（节选）　本市鼓励和支持各类投资主体利用开发区、高新产业园以及闲置厂房等存量房产建设众创空间等创业服务机构，为初创期科技企业和科技成果转化项目提供孵化场地、创业辅导、投融资对接、技术对接、研究开发与管理咨询。
政策表述与事项
-/
def check_b064a02fb8d5_22 : Rule := ⟨"本市", [.encourage, .support], .none, "各类投资主体利用开发区、高新产业园以及闲置厂房等存量房产建设众创空间等创业服务机构，为初创期科技企业和科技成果转化项目提供孵化场地、创业辅导、投融资对接、技术对接、研究开发与管理咨询"⟩
theorem rule_b064a02fb8d5_22 (e : Evidence) (cs : List Claim) :
    review check_b064a02fb8d5_22 e cs = .matchesText ↔ applies check_b064a02fb8d5_22 e cs :=
  matches_iff check_b064a02fb8d5_22 e cs
example : tests check_b064a02fb8d5_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第二十三条（节选）　本市支持科技成果转化专业服务机构开展跨境、跨区域的科技成果转化服务，在不涉及国家安全、不损害国家利益的前提下开展技术合作、技术贸易，引进、消化和吸收境外先进技术。
政策表述与事项
-/
def check_b064a02fb8d5_23 : Rule := ⟨"本市", [.support], .none, "科技成果转化专业服务机构开展跨境、跨区域的科技成果转化服务，在不涉及国家安全、不损害国家利益的前提下开展技术合作、技术贸易，引进、消化和吸收境外先进技术"⟩
theorem rule_b064a02fb8d5_23 (e : Evidence) (cs : List Claim) :
    review check_b064a02fb8d5_23 e cs = .matchesText ↔ applies check_b064a02fb8d5_23 e cs :=
  matches_iff check_b064a02fb8d5_23 e cs
example : tests check_b064a02fb8d5_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第三十七条（节选）　本市鼓励企业建立有利于促进科技成果转化的考核体系，建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化。
政策表述与事项
-/
def check_b064a02fb8d5_37 : Rule := ⟨"本市", [.encourage], .none, "企业建立有利于促进科技成果转化的考核体系，建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化"⟩
theorem rule_b064a02fb8d5_37 (e : Evidence) (cs : List Claim) :
    review check_b064a02fb8d5_37 e cs = .matchesText ↔ applies check_b064a02fb8d5_37 e cs :=
  matches_iff check_b064a02fb8d5_37 e cs
example : tests check_b064a02fb8d5_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第十九条（节选）　本市支持商务区内的保税仓库、保税物流中心发挥保税物流仓储功能，探索设立与高端商务、会展、交通功能相适应的综合保税区等海关特殊监管区域。
政策表述与事项
-/
def check_303415c401bf_19 : Rule := ⟨"本市", [.support], .none, "商务区内的保税仓库、保税物流中心发挥保税物流仓储功能，探索设立与高端商务、会展、交通功能相适应的综合保税区等海关特殊监管区域"⟩
theorem rule_303415c401bf_19 (e : Evidence) (cs : List Claim) :
    review check_303415c401bf_19 e cs = .matchesText ↔ applies check_303415c401bf_19 e cs :=
  matches_iff check_303415c401bf_19 e cs
example : tests check_303415c401bf_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第二十一条（节选）　本市支持商务区吸引、培育跨国公司地区总部、贸易型总部、中央企业和民营企业总部，实施更有吸引力的开放政策，完善国际化的专业服务，提升总部经济能级，打造高水平的总部经济集聚区。
政策表述与事项
-/
def check_303415c401bf_21 : Rule := ⟨"本市", [.support], .none, "商务区吸引、培育跨国公司地区总部、贸易型总部、中央企业和民营企业总部，实施更有吸引力的开放政策，完善国际化的专业服务，提升总部经济能级，打造高水平的总部经济集聚区"⟩
theorem rule_303415c401bf_21 (e : Evidence) (cs : List Claim) :
    review check_303415c401bf_21 e cs = .matchesText ↔ applies check_303415c401bf_21 e cs :=
  matches_iff check_303415c401bf_21 e cs
example : tests check_303415c401bf_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第二十三条（节选）　本市支持高能级贸易主体在商务区设立贸易型总部，面向国内国际两个市场，提高资金运作能力，提升贸易规模，创新贸易模式。
政策表述与事项
-/
def check_303415c401bf_23 : Rule := ⟨"本市", [.support], .none, "高能级贸易主体在商务区设立贸易型总部，面向国内国际两个市场，提高资金运作能力，提升贸易规模，创新贸易模式"⟩
theorem rule_303415c401bf_23 (e : Evidence) (cs : List Claim) :
    review check_303415c401bf_23 e cs = .matchesText ↔ applies check_303415c401bf_23 e cs :=
  matches_iff check_303415c401bf_23 e cs
example : tests check_303415c401bf_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第二十六条（节选）　本市支持商务区发展会展经济，集聚具有全球影响力的会展和活动，引进国际知名会展企业总部、境内外专业组展机构、国际品牌展会及其上下游配套企业，做大会展经济规模，打造国际会展之都重要承载区。
政策表述与事项
-/
def check_303415c401bf_26 : Rule := ⟨"本市", [.support], .none, "商务区发展会展经济，集聚具有全球影响力的会展和活动，引进国际知名会展企业总部、境内外专业组展机构、国际品牌展会及其上下游配套企业，做大会展经济规模，打造国际会展之都重要承载区"⟩
theorem rule_303415c401bf_26 (e : Evidence) (cs : List Claim) :
    review check_303415c401bf_26 e cs = .matchesText ↔ applies check_303415c401bf_26 e cs :=
  matches_iff check_303415c401bf_26 e cs
example : tests check_303415c401bf_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第二十八条（节选）　鼓励具有国际服务功能的会计、法律、设计、咨询等专业服务机构入驻商务区，强化专业服务业对会展、商贸、航空、金融、医疗健康等产业的支撑功能，打造现代服务业集聚区。
政策表述与事项
-/
def check_303415c401bf_28 : Rule := ⟨"", [.encourage], .none, "具有国际服务功能的会计、法律、设计、咨询等专业服务机构入驻商务区，强化专业服务业对会展、商贸、航空、金融、医疗健康等产业的支撑功能，打造现代服务业集聚区"⟩
theorem rule_303415c401bf_28 (e : Evidence) (cs : List Claim) :
    review check_303415c401bf_28 e cs = .matchesText ↔ applies check_303415c401bf_28 e cs :=
  matches_iff check_303415c401bf_28 e cs
example : tests check_303415c401bf_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第三十二条（节选）　本市支持商务区打造全球数字贸易港，积极对接电子商务新模式、新规则、新标准，推动云服务、数字内容、数字服务的行业应用，跨境电子商务等特色数字贸易。
政策表述与事项
-/
def check_303415c401bf_32 : Rule := ⟨"本市", [.support], .none, "商务区打造全球数字贸易港，积极对接电子商务新模式、新规则、新标准，推动云服务、数字内容、数字服务的行业应用，跨境电子商务等特色数字贸易"⟩
theorem rule_303415c401bf_32 (e : Evidence) (cs : List Claim) :
    review check_303415c401bf_32 e cs = .matchesText ↔ applies check_303415c401bf_32 e cs :=
  matches_iff check_303415c401bf_32 e cs
example : tests check_303415c401bf_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第三十六条（节选）　本市支持各类功能性贸易投资促进平台落户商务区，形成多层次、多功能、开放型的功能性平台体系，为促进商务区创新发展提供支撑。
政策表述与事项
-/
def check_303415c401bf_36 : Rule := ⟨"本市", [.support], .none, "各类功能性贸易投资促进平台落户商务区，形成多层次、多功能、开放型的功能性平台体系，为促进商务区创新发展提供支撑"⟩
theorem rule_303415c401bf_36 (e : Evidence) (cs : List Claim) :
    review check_303415c401bf_36 e cs = .matchesText ↔ applies check_303415c401bf_36 e cs :=
  matches_iff check_303415c401bf_36 e cs
example : tests check_303415c401bf_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第三十七条（节选）　支持公立医院与新虹桥国际医学中心开展医疗合作，探索科学合理的收益分配使用机制。
政策表述与事项
-/
def check_303415c401bf_37 : Rule := ⟨"", [.support], .none, "公立医院与新虹桥国际医学中心开展医疗合作，探索科学合理的收益分配使用机制"⟩
theorem rule_303415c401bf_37 (e : Evidence) (cs : List Claim) :
    review check_303415c401bf_37 e cs = .matchesText ↔ applies check_303415c401bf_37 e cs :=
  matches_iff check_303415c401bf_37 e cs
example : tests check_303415c401bf_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第四十三条（节选）　本市支持商务区发展航空服务业及其配套产业，推进航空服务业重点企业特殊监管方式创新，建设全球航空企业总部基地和高端临空服务业集聚区。
政策表述与事项
-/
def check_303415c401bf_43 : Rule := ⟨"本市", [.support], .none, "商务区发展航空服务业及其配套产业，推进航空服务业重点企业特殊监管方式创新，建设全球航空企业总部基地和高端临空服务业集聚区"⟩
theorem rule_303415c401bf_43 (e : Evidence) (cs : List Claim) :
    review check_303415c401bf_43 e cs = .matchesText ↔ applies check_303415c401bf_43 e cs :=
  matches_iff check_303415c401bf_43 e cs
example : tests check_303415c401bf_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第四十九条（节选）　鼓励企业在商务区设立中高端消费品发布展示中心，发展智慧零售、跨界零售、绿色零售等新业态，服务上海国际消费中心城市建设，打造联系亚太、面向世界、辐射国内的重要商贸流通中心。
政策表述与事项
-/
def check_303415c401bf_49 : Rule := ⟨"", [.encourage], .none, "企业在商务区设立中高端消费品发布展示中心，发展智慧零售、跨界零售、绿色零售等新业态，服务上海国际消费中心城市建设，打造联系亚太、面向世界、辐射国内的重要商贸流通中心"⟩
theorem rule_303415c401bf_49 (e : Evidence) (cs : List Claim) :
    review check_303415c401bf_49 e cs = .matchesText ↔ applies check_303415c401bf_49 e cs :=
  matches_iff check_303415c401bf_49 e cs
example : tests check_303415c401bf_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第八条（节选）　鼓励邮轮公司和旅行社等相关企业加强邮轮旅游产品供给，开发多种类、多层次的邮轮旅游线路，丰富多业态融合的消费场景，提升船上消费服务功能，优化岸上游体验。
政策表述与事项
-/
def check_233745c2c5d5_8 : Rule := ⟨"", [.encourage], .none, "邮轮公司和旅行社等相关企业加强邮轮旅游产品供给，开发多种类、多层次的邮轮旅游线路，丰富多业态融合的消费场景，提升船上消费服务功能，优化岸上游体验"⟩
theorem rule_233745c2c5d5_8 (e : Evidence) (cs : List Claim) :
    review check_233745c2c5d5_8 e cs = .matchesText ↔ applies check_233745c2c5d5_8 e cs :=
  matches_iff check_233745c2c5d5_8 e cs
example : tests check_233745c2c5d5_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第十条（节选）　鼓励邮轮公司开展多母港运行，增加访问港邮轮艘次，吸引更多境外游客乘坐邮轮入境。
政策表述与事项
-/
def check_233745c2c5d5_10 : Rule := ⟨"", [.encourage], .none, "邮轮公司开展多母港运行，增加访问港邮轮艘次，吸引更多境外游客乘坐邮轮入境"⟩
theorem rule_233745c2c5d5_10 (e : Evidence) (cs : List Claim) :
    review check_233745c2c5d5_10 e cs = .matchesText ↔ applies check_233745c2c5d5_10 e cs :=
  matches_iff check_233745c2c5d5_10 e cs
example : tests check_233745c2c5d5_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第二十四条（节选）　鼓励邮轮公司加大创新力度，打造具有中华优秀传统文化和地方特色的主题航次，促进邮轮旅游与文化深度融合。
政策表述与事项
-/
def check_233745c2c5d5_24 : Rule := ⟨"", [.encourage], .none, "邮轮公司加大创新力度，打造具有中华优秀传统文化和地方特色的主题航次，促进邮轮旅游与文化深度融合"⟩
theorem rule_233745c2c5d5_24 (e : Evidence) (cs : List Claim) :
    review check_233745c2c5d5_24 e cs = .matchesText ↔ applies check_233745c2c5d5_24 e cs :=
  matches_iff check_233745c2c5d5_24 e cs
example : tests check_233745c2c5d5_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第十条（节选）　鼓励银行、邮政等单位将政务服务事项接入其自助服务终端等，方便企业和个人就近办理。
政策表述与事项
-/
def check_a03b36f81274_10 : Rule := ⟨"", [.encourage], .none, "银行、邮政等单位将政务服务事项接入其自助服务终端等，方便企业和个人就近办理"⟩
theorem rule_a03b36f81274_10 (e : Evidence) (cs : List Claim) :
    review check_a03b36f81274_10 e cs = .matchesText ↔ applies check_a03b36f81274_10 e cs :=
  matches_iff check_a03b36f81274_10 e cs
example : tests check_a03b36f81274_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第六条（节选）　支持示范区率先在改革开放重要领域和关键环节创新探索、先行先试，形成可复制可推广经验，为长三角更高质量一体化发展提供示范。
政策表述与事项
-/
def check_5179785fa92b_6 : Rule := ⟨"", [.support], .none, "示范区率先在改革开放重要领域和关键环节创新探索、先行先试，形成可复制可推广经验，为长三角更高质量一体化发展提供示范"⟩
theorem rule_5179785fa92b_6 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_6 e cs = .matchesText ↔ applies check_5179785fa92b_6 e cs :=
  matches_iff check_5179785fa92b_6 e cs
example : tests check_5179785fa92b_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第七条（节选）　鼓励企业事业单位、社会组织等社会力量参与示范区建设，发挥其在科技创新、生态环境保护、产业发展、乡村振兴等领域中的作用，推动形成多方参与、协同推进的发展机制。
政策表述与事项
-/
def check_5179785fa92b_7 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会组织等社会力量参与示范区建设，发挥其在科技创新、生态环境保护、产业发展、乡村振兴等领域中的作用，推动形成多方参与、协同推进的发展机制"⟩
theorem rule_5179785fa92b_7 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_7 e cs = .matchesText ↔ applies check_5179785fa92b_7 e cs :=
  matches_iff check_5179785fa92b_7 e cs
example : tests check_5179785fa92b_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第十五条（节选）　支持示范区探索建立跨区域投入共担、利益共享的财税分享机制和水乡客厅区域共同账管理机制，探索财政资金的跨区域统筹使用。
政策表述与事项
-/
def check_5179785fa92b_15 : Rule := ⟨"", [.support], .none, "示范区探索建立跨区域投入共担、利益共享的财税分享机制和水乡客厅区域共同账管理机制，探索财政资金的跨区域统筹使用"⟩
theorem rule_5179785fa92b_15 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_15 e cs = .matchesText ↔ applies check_5179785fa92b_15 e cs :=
  matches_iff check_5179785fa92b_15 e cs
example : tests check_5179785fa92b_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第二十三条（节选）　支持示范区开展全域土地综合整治，依据国土空间规划和相关专项规划，在确保耕地总量不减、质量提升、结构优化前提下，推进省际毗邻区域空间布局优化、永久基本农田集中连片、生态功能提升、农村资源要素盘活，促进乡村振兴和城乡融合发展。
政策表述与事项
-/
def check_5179785fa92b_23 : Rule := ⟨"", [.support], .none, "示范区开展全域土地综合整治，依据国土空间规划和相关专项规划，在确保耕地总量不减、质量提升、结构优化前提下，推进省际毗邻区域空间布局优化、永久基本农田集中连片、生态功能提升、农村资源要素盘活，促进乡村振兴和城乡融合发展"⟩
theorem rule_5179785fa92b_23 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_23 e cs = .matchesText ↔ applies check_5179785fa92b_23 e cs :=
  matches_iff check_5179785fa92b_23 e cs
example : tests check_5179785fa92b_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第二十八条（节选）　支持示范区实施联合河湖长制，协调统一太浦河、淀山湖、元荡、汾湖等主要水体的环境要素功能目标、污染防治机制和评估考核制度，加强跨界水体共保联治，推进周边以及沿岸地区综合整治和生态保护修复。
政策表述与事项
-/
def check_5179785fa92b_28 : Rule := ⟨"", [.support], .none, "示范区实施联合河湖长制，协调统一太浦河、淀山湖、元荡、汾湖等主要水体的环境要素功能目标、污染防治机制和评估考核制度，加强跨界水体共保联治，推进周边以及沿岸地区综合整治和生态保护修复"⟩
theorem rule_5179785fa92b_28 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_28 e cs = .matchesText ↔ applies check_5179785fa92b_28 e cs :=
  matches_iff check_5179785fa92b_28 e cs
example : tests check_5179785fa92b_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第二十九条（节选）　支持在示范区建立固体废物污染环境联防联控机制，统筹规划编制、设施建设、固体废物转移等工作，提高工业固体废物、生活垃圾、建筑垃圾和农业固体废物等源头减量和综合利用水平。
政策表述与事项
-/
def check_5179785fa92b_29 : Rule := ⟨"", [.support], .none, "在示范区建立固体废物污染环境联防联控机制，统筹规划编制、设施建设、固体废物转移等工作，提高工业固体废物、生活垃圾、建筑垃圾和农业固体废物等源头减量和综合利用水平"⟩
theorem rule_5179785fa92b_29 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_29 e cs = .matchesText ↔ applies check_5179785fa92b_29 e cs :=
  matches_iff check_5179785fa92b_29 e cs
example : tests check_5179785fa92b_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第三十条（节选）　支持在示范区建立生态环境保护治理多元化资金投入机制，推进绿色金融产品和服务创新。
政策表述与事项
-/
def check_5179785fa92b_30 : Rule := ⟨"", [.support], .none, "在示范区建立生态环境保护治理多元化资金投入机制，推进绿色金融产品和服务创新"⟩
theorem rule_5179785fa92b_30 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_30 e cs = .matchesText ↔ applies check_5179785fa92b_30 e cs :=
  matches_iff check_5179785fa92b_30 e cs
example : tests check_5179785fa92b_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第三十一条（节选）　支持示范区按照国家规定的绿色产品标准、认证和标识体系，推动示范区绿色认证协同发展，加快长三角绿色认证先行区建设。
政策表述与事项
-/
def check_5179785fa92b_31 : Rule := ⟨"", [.support], .none, "示范区按照国家规定的绿色产品标准、认证和标识体系，推动示范区绿色认证协同发展，加快长三角绿色认证先行区建设"⟩
theorem rule_5179785fa92b_31 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_31 e cs = .matchesText ↔ applies check_5179785fa92b_31 e cs :=
  matches_iff check_5179785fa92b_31 e cs
example : tests check_5179785fa92b_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第三十二条（节选）　支持示范区积极稳妥推进碳达峰碳中和工作，推动能源消耗总量和强度双控逐步转向碳排放总量和强度双控，开展减污降碳协同增效、产品碳标识认证等试点示范；
政策表述与事项
-/
def check_5179785fa92b_32 : Rule := ⟨"", [.support], .none, "示范区积极稳妥推进碳达峰碳中和工作，推动能源消耗总量和强度双控逐步转向碳排放总量和强度双控，开展减污降碳协同增效、产品碳标识认证等试点示范"⟩
theorem rule_5179785fa92b_32 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_32 e cs = .matchesText ↔ applies check_5179785fa92b_32 e cs :=
  matches_iff check_5179785fa92b_32 e cs
example : tests check_5179785fa92b_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第三十四条（节选）　支持示范区聚焦农村人居环境提升、农村土地制度改革、现代乡村产业体系构建、新型农村集体经济发展、农村精神文明建设等重点领域，率先建成宜居宜业和美乡村。
政策表述与事项
-/
def check_5179785fa92b_34 : Rule := ⟨"", [.support], .none, "示范区聚焦农村人居环境提升、农村土地制度改革、现代乡村产业体系构建、新型农村集体经济发展、农村精神文明建设等重点领域，率先建成宜居宜业和美乡村"⟩
theorem rule_5179785fa92b_34 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_34 e cs = .matchesText ↔ applies check_5179785fa92b_34 e cs :=
  matches_iff check_5179785fa92b_34 e cs
example : tests check_5179785fa92b_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第三十五条（节选）　支持示范区对符合产业发展方向的传统产业实施改造提升，推进产业高端化智能化绿色化发展。
政策表述与事项
-/
def check_5179785fa92b_35 : Rule := ⟨"", [.support], .none, "示范区对符合产业发展方向的传统产业实施改造提升，推进产业高端化智能化绿色化发展"⟩
theorem rule_5179785fa92b_35 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_35 e cs = .matchesText ↔ applies check_5179785fa92b_35 e cs :=
  matches_iff check_5179785fa92b_35 e cs
example : tests check_5179785fa92b_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第三十七条（节选）　支持高等学校、科研机构、企业等创新主体深化产学研合作机制，推动示范区科技创新与产业创新深度融合；
政策表述与事项
-/
def check_5179785fa92b_37 : Rule := ⟨"", [.support], .none, "高等学校、科研机构、企业等创新主体深化产学研合作机制，推动示范区科技创新与产业创新深度融合"⟩
theorem rule_5179785fa92b_37 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_37 e cs = .matchesText ↔ applies check_5179785fa92b_37 e cs :=
  matches_iff check_5179785fa92b_37 e cs
example : tests check_5179785fa92b_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第三十八条（节选）　支持示范区科技创新载体建设，加大知识创新型总部培育和基地建设；
政策表述与事项
-/
def check_5179785fa92b_38 : Rule := ⟨"", [.support], .none, "示范区科技创新载体建设，加大知识创新型总部培育和基地建设"⟩
theorem rule_5179785fa92b_38 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_38 e cs = .matchesText ↔ applies check_5179785fa92b_38 e cs :=
  matches_iff check_5179785fa92b_38 e cs
example : tests check_5179785fa92b_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第四十二条（节选）　支持在示范区建立统一的产业人才评价体系和高端人才评价标准，开展职称联合评审。
政策表述与事项
-/
def check_5179785fa92b_42 : Rule := ⟨"", [.support], .none, "在示范区建立统一的产业人才评价体系和高端人才评价标准，开展职称联合评审"⟩
theorem rule_5179785fa92b_42 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_42 e cs = .matchesText ↔ applies check_5179785fa92b_42 e cs :=
  matches_iff check_5179785fa92b_42 e cs
example : tests check_5179785fa92b_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第四十三条（节选）　支持示范区建设全国一体化算力网络长三角国家枢纽节点，加快示范区数据中心集群建设，优化数据中心和存算资源布局，推动算力、数据、应用资源集约和服务创新。
政策表述与事项
-/
def check_5179785fa92b_43 : Rule := ⟨"", [.support], .none, "示范区建设全国一体化算力网络长三角国家枢纽节点，加快示范区数据中心集群建设，优化数据中心和存算资源布局，推动算力、数据、应用资源集约和服务创新"⟩
theorem rule_5179785fa92b_43 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_43 e cs = .matchesText ↔ applies check_5179785fa92b_43 e cs :=
  matches_iff check_5179785fa92b_43 e cs
example : tests check_5179785fa92b_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第四十四条（节选）　支持示范区根据镇水相依的水乡聚落特征和吴根越角的历史文化特色，推动建设江南运河、太湖－黄浦江、嘉兴－吴淞江等历史文化带，塑造新江南水乡风貌，打造体现江南水乡特色的文化标识地。
政策表述与事项
-/
def check_5179785fa92b_44 : Rule := ⟨"", [.support], .none, "示范区根据镇水相依的水乡聚落特征和吴根越角的历史文化特色，推动建设江南运河、太湖－黄浦江、嘉兴－吴淞江等历史文化带，塑造新江南水乡风貌，打造体现江南水乡特色的文化标识地"⟩
theorem rule_5179785fa92b_44 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_44 e cs = .matchesText ↔ applies check_5179785fa92b_44 e cs :=
  matches_iff check_5179785fa92b_44 e cs
example : tests check_5179785fa92b_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第四十五条（节选）　鼓励、支持单位和个人举办昆曲、嘉善田歌、江南丝竹、芦墟山歌等传统戏曲和音乐表演活动，经营传统手工艺和特色食品，研究发掘名镇名村、传统村落历史文化价值，展示江南水乡独特的文化内涵，传承和保护江南水乡文化。
政策表述与事项
-/
def check_5179785fa92b_45 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人举办昆曲、嘉善田歌、江南丝竹、芦墟山歌等传统戏曲和音乐表演活动，经营传统手工艺和特色食品，研究发掘名镇名村、传统村落历史文化价值，展示江南水乡独特的文化内涵，传承和保护江南水乡文化"⟩
theorem rule_5179785fa92b_45 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_45 e cs = .matchesText ↔ applies check_5179785fa92b_45 e cs :=
  matches_iff check_5179785fa92b_45 e cs
example : tests check_5179785fa92b_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第四十六条（节选）　支持在示范区开展江南水乡文化相关文艺作品创作和文化产品开发，共同策划品牌主题推介活动，培育示范区江南水乡文化品牌。
政策表述与事项
-/
def check_5179785fa92b_46 : Rule := ⟨"", [.support], .none, "在示范区开展江南水乡文化相关文艺作品创作和文化产品开发，共同策划品牌主题推介活动，培育示范区江南水乡文化品牌"⟩
theorem rule_5179785fa92b_46 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_46 e cs = .matchesText ↔ applies check_5179785fa92b_46 e cs :=
  matches_iff check_5179785fa92b_46 e cs
example : tests check_5179785fa92b_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第四十七条（节选）　支持示范区拓展民间民俗文化旅游服务，推动古镇群落文化休闲和旅游资源的联动开发，打造文商旅体融合、区域品牌鲜明、营商环境优良的文旅服务、消费和产业集聚区。
政策表述与事项
-/
def check_5179785fa92b_47 : Rule := ⟨"", [.support], .none, "示范区拓展民间民俗文化旅游服务，推动古镇群落文化休闲和旅游资源的联动开发，打造文商旅体融合、区域品牌鲜明、营商环境优良的文旅服务、消费和产业集聚区"⟩
theorem rule_5179785fa92b_47 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_47 e cs = .matchesText ↔ applies check_5179785fa92b_47 e cs :=
  matches_iff check_5179785fa92b_47 e cs
example : tests check_5179785fa92b_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第四十八条（节选）　支持示范区构建跨区域公共数据共享机制，提升公共数据资源利用效率。
政策表述与事项
-/
def check_5179785fa92b_48 : Rule := ⟨"", [.support], .none, "示范区构建跨区域公共数据共享机制，提升公共数据资源利用效率"⟩
theorem rule_5179785fa92b_48 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_48 e cs = .matchesText ↔ applies check_5179785fa92b_48 e cs :=
  matches_iff check_5179785fa92b_48 e cs
example : tests check_5179785fa92b_48 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第四十九条（节选）　支持示范区引进优质教育资源，开展教师一体化培养，建立智库共享、课程共建、名师联训、品牌联建机制，建设优质教育资源线上共享平台，共建优质教育资源库。
政策表述与事项
-/
def check_5179785fa92b_49 : Rule := ⟨"", [.support], .none, "示范区引进优质教育资源，开展教师一体化培养，建立智库共享、课程共建、名师联训、品牌联建机制，建设优质教育资源线上共享平台，共建优质教育资源库"⟩
theorem rule_5179785fa92b_49 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_49 e cs = .matchesText ↔ applies check_5179785fa92b_49 e cs :=
  matches_iff check_5179785fa92b_49 e cs
example : tests check_5179785fa92b_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第五十条（节选）　支持在示范区推进医疗保障同城化，实行示范区内异地就医免备案直接结算，推动医疗保障经办政务服务事项统一，推行医保电子凭证一码通。
政策表述与事项
-/
def check_5179785fa92b_50 : Rule := ⟨"", [.support], .none, "在示范区推进医疗保障同城化，实行示范区内异地就医免备案直接结算，推动医疗保障经办政务服务事项统一，推行医保电子凭证一码通"⟩
theorem rule_5179785fa92b_50 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_50 e cs = .matchesText ↔ applies check_5179785fa92b_50 e cs :=
  matches_iff check_5179785fa92b_50 e cs
example : tests check_5179785fa92b_50 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第五十一条（节选）　支持在示范区加强养老服务合作，建设康养基地，推动实现跨区域养老服务补贴和长期护理保险异地结算，为异地养老提供便利。
政策表述与事项
-/
def check_5179785fa92b_51 : Rule := ⟨"", [.support], .none, "在示范区加强养老服务合作，建设康养基地，推动实现跨区域养老服务补贴和长期护理保险异地结算，为异地养老提供便利"⟩
theorem rule_5179785fa92b_51 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_51 e cs = .matchesText ↔ applies check_5179785fa92b_51 e cs :=
  matches_iff check_5179785fa92b_51 e cs
example : tests check_5179785fa92b_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第五十二条（节选）　支持在示范区以社会保障卡为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域实现同城化服务。
政策表述与事项
-/
def check_5179785fa92b_52 : Rule := ⟨"", [.support], .none, "在示范区以社会保障卡为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域实现同城化服务"⟩
theorem rule_5179785fa92b_52 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_52 e cs = .matchesText ↔ applies check_5179785fa92b_52 e cs :=
  matches_iff check_5179785fa92b_52 e cs
example : tests check_5179785fa92b_52 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第五十三条（节选）　支持在示范区建立统一的公共信用信息归集标准，促进公共信用信息跨区域共享；
政策表述与事项
-/
def check_5179785fa92b_53 : Rule := ⟨"", [.support], .none, "在示范区建立统一的公共信用信息归集标准，促进公共信用信息跨区域共享"⟩
theorem rule_5179785fa92b_53 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_53 e cs = .matchesText ↔ applies check_5179785fa92b_53 e cs :=
  matches_iff check_5179785fa92b_53 e cs
example : tests check_5179785fa92b_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第五十五条（节选）　支持示范区推进生态环境、营商环境、公共服务、工程及服务等领域的标准化建设，探索建立示范区协同团体标准采信机制。
政策表述与事项
-/
def check_5179785fa92b_55 : Rule := ⟨"", [.support], .none, "示范区推进生态环境、营商环境、公共服务、工程及服务等领域的标准化建设，探索建立示范区协同团体标准采信机制"⟩
theorem rule_5179785fa92b_55 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_55 e cs = .matchesText ↔ applies check_5179785fa92b_55 e cs :=
  matches_iff check_5179785fa92b_55 e cs
example : tests check_5179785fa92b_55 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第五十六条（节选）　支持示范区通过信息共享、业务协同、简化审批流程等方式，探索生产经营相关许可证件、资质资格等跨区域互认通用。
政策表述与事项
-/
def check_5179785fa92b_56 : Rule := ⟨"", [.support], .none, "示范区通过信息共享、业务协同、简化审批流程等方式，探索生产经营相关许可证件、资质资格等跨区域互认通用"⟩
theorem rule_5179785fa92b_56 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_56 e cs = .matchesText ↔ applies check_5179785fa92b_56 e cs :=
  matches_iff check_5179785fa92b_56 e cs
example : tests check_5179785fa92b_56 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第六十二条（节选）　支持在示范区创新司法协作机制，在跨区域诉讼服务、调查取证、诉讼保全、执行联动、文书送达、信息共享、审判交流等方面加强协作。
政策表述与事项
-/
def check_5179785fa92b_62 : Rule := ⟨"", [.support], .none, "在示范区创新司法协作机制，在跨区域诉讼服务、调查取证、诉讼保全、执行联动、文书送达、信息共享、审判交流等方面加强协作"⟩
theorem rule_5179785fa92b_62 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_62 e cs = .matchesText ↔ applies check_5179785fa92b_62 e cs :=
  matches_iff check_5179785fa92b_62 e cs
example : tests check_5179785fa92b_62 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第六十三条（节选）　支持在示范区推动律师、公证、司法鉴定、调解、仲裁、法律援助等法律服务协作，保障示范区一体化高质量发展的法律服务需求。
政策表述与事项
-/
def check_5179785fa92b_63 : Rule := ⟨"", [.support], .none, "在示范区推动律师、公证、司法鉴定、调解、仲裁、法律援助等法律服务协作，保障示范区一体化高质量发展的法律服务需求"⟩
theorem rule_5179785fa92b_63 (e : Evidence) (cs : List Claim) :
    review check_5179785fa92b_63 e cs = .matchesText ↔ applies check_5179785fa92b_63 e cs :=
  matches_iff check_5179785fa92b_63 e cs
example : tests check_5179785fa92b_63 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第十九条（节选）　鼓励公共图书馆与高等院校、科研机构联合开展古籍保护和修复研究，培养古籍保护人才，传承古籍修复技艺。
政策表述与事项
-/
def check_c502f98652d6_19 : Rule := ⟨"", [.encourage], .none, "公共图书馆与高等院校、科研机构联合开展古籍保护和修复研究，培养古籍保护人才，传承古籍修复技艺"⟩
theorem rule_c502f98652d6_19 (e : Evidence) (cs : List Claim) :
    review check_c502f98652d6_19 e cs = .matchesText ↔ applies check_c502f98652d6_19 e cs :=
  matches_iff check_c502f98652d6_19 e cs
example : tests check_c502f98652d6_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第二十四条（节选）　鼓励公共图书馆开展图书借还线上预订服务，依托物流体系线下配送图书。
政策表述与事项
-/
def check_c502f98652d6_24 : Rule := ⟨"", [.encourage], .none, "公共图书馆开展图书借还线上预订服务，依托物流体系线下配送图书"⟩
theorem rule_c502f98652d6_24 (e : Evidence) (cs : List Claim) :
    review check_c502f98652d6_24 e cs = .matchesText ↔ applies check_c502f98652d6_24 e cs :=
  matches_iff check_c502f98652d6_24 e cs
example : tests check_c502f98652d6_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第二十六条（节选）　鼓励公共图书馆建立数字阅读服务平台，增加电子图书、电子有声读物等数字资源的品种和数量，并配备相应的数字阅读设施设备；
政策表述与事项
-/
def check_c502f98652d6_26 : Rule := ⟨"", [.encourage], .none, "公共图书馆建立数字阅读服务平台，增加电子图书、电子有声读物等数字资源的品种和数量，并配备相应的数字阅读设施设备"⟩
theorem rule_c502f98652d6_26 (e : Evidence) (cs : List Claim) :
    review check_c502f98652d6_26 e cs = .matchesText ↔ applies check_c502f98652d6_26 e cs :=
  matches_iff check_c502f98652d6_26 e cs
example : tests check_c502f98652d6_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第二十九条（节选）　鼓励有条件的公共图书馆增加外文文献藏量，提供多语种的读者咨询服务，提升多元文化服务水平。
政策表述与资格
-/
def check_c502f98652d6_29 : Rule := ⟨"", [.encourage], .qualification "有条件的", "公共图书馆增加外文文献藏量，提供多语种的读者咨询服务，提升多元文化服务水平"⟩
theorem rule_c502f98652d6_29 (e : Evidence) (cs : List Claim) :
    review check_c502f98652d6_29 e cs = .matchesText ↔ applies check_c502f98652d6_29 e cs :=
  matches_iff check_c502f98652d6_29 e cs
example : tests check_c502f98652d6_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第三十一条（节选）　鼓励和支持公共图书馆与学校图书馆、科研机构图书馆、专业图书馆以及其他类型图书馆加强跨系统协同发展、互联互通，通过馆际互借、文献传递、联合参考咨询等方式开展联合服务。
政策表述与事项
-/
def check_c502f98652d6_31 : Rule := ⟨"", [.encourage, .support], .none, "公共图书馆与学校图书馆、科研机构图书馆、专业图书馆以及其他类型图书馆加强跨系统协同发展、互联互通，通过馆际互借、文献传递、联合参考咨询等方式开展联合服务"⟩
theorem rule_c502f98652d6_31 (e : Evidence) (cs : List Claim) :
    review check_c502f98652d6_31 e cs = .matchesText ↔ applies check_c502f98652d6_31 e cs :=
  matches_iff check_c502f98652d6_31 e cs
example : tests check_c502f98652d6_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第三十二条（节选）　鼓励公共图书馆在重大节庆、会展活动期间，结合主题特色馆藏开展阅读推广活动。
政策表述与事项
-/
def check_c502f98652d6_32 : Rule := ⟨"", [.encourage], .none, "公共图书馆在重大节庆、会展活动期间，结合主题特色馆藏开展阅读推广活动"⟩
theorem rule_c502f98652d6_32 (e : Evidence) (cs : List Claim) :
    review check_c502f98652d6_32 e cs = .matchesText ↔ applies check_c502f98652d6_32 e cs :=
  matches_iff check_c502f98652d6_32 e cs
example : tests check_c502f98652d6_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第三十三条（节选）　鼓励公共图书馆与学校、博物馆、美术馆、文化馆、产业园区、商务楼宇、景区景点等合作，互相开放设施场地，拓展阅读推广活动类型与形式。
政策表述与事项
-/
def check_c502f98652d6_33 : Rule := ⟨"", [.encourage], .none, "公共图书馆与学校、博物馆、美术馆、文化馆、产业园区、商务楼宇、景区景点等合作，互相开放设施场地，拓展阅读推广活动类型与形式"⟩
theorem rule_c502f98652d6_33 (e : Evidence) (cs : List Claim) :
    review check_c502f98652d6_33 e cs = .matchesText ↔ applies check_c502f98652d6_33 e cs :=
  matches_iff check_c502f98652d6_33 e cs
example : tests check_c502f98652d6_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第十四条（节选）　鼓励控烟志愿者组织、其他社会组织和个人开展控烟宣传教育活动，组织开展社会监督，为吸烟者提供戒烟帮助，对控烟工作提出意见和建议。
政策表述与事项
-/
def check_e3130a318148_14 : Rule := ⟨"", [.encourage], .none, "控烟志愿者组织、其他社会组织和个人开展控烟宣传教育活动，组织开展社会监督，为吸烟者提供戒烟帮助，对控烟工作提出意见和建议"⟩
theorem rule_e3130a318148_14 (e : Evidence) (cs : List Claim) :
    review check_e3130a318148_14 e cs = .matchesText ↔ applies check_e3130a318148_14 e cs :=
  matches_iff check_e3130a318148_14 e cs
example : tests check_e3130a318148_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第九条（节选）　本市鼓励和支持公共文化服务与教育、科技等融合发展，实现资源共享，发挥公共文化服务的社会教育功能，提高公众思想道德修养和科学文化素质。
政策表述与事项
-/
def check_59b5edb871ff_9 : Rule := ⟨"本市", [.encourage, .support], .none, "公共文化服务与教育、科技等融合发展，实现资源共享，发挥公共文化服务的社会教育功能，提高公众思想道德修养和科学文化素质"⟩
theorem rule_59b5edb871ff_9 (e : Evidence) (cs : List Claim) :
    review check_59b5edb871ff_9 e cs = .matchesText ↔ applies check_59b5edb871ff_9 e cs :=
  matches_iff check_59b5edb871ff_9 e cs
example : tests check_59b5edb871ff_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第二十五条（节选）　鼓励和支持在养老服务机构设置公共文化活动区域，为老年人开展文化活动提供便利。
政策表述与事项
-/
def check_59b5edb871ff_25 : Rule := ⟨"", [.encourage, .support], .none, "在养老服务机构设置公共文化活动区域，为老年人开展文化活动提供便利"⟩
theorem rule_59b5edb871ff_25 (e : Evidence) (cs : List Claim) :
    review check_59b5edb871ff_25 e cs = .matchesText ↔ applies check_59b5edb871ff_25 e cs :=
  matches_iff check_59b5edb871ff_25 e cs
example : tests check_59b5edb871ff_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第四十二条（节选）　本市支持举办中国上海国际艺术节、上海国际电影节、上海电视节、上海书展、上海之春国际音乐节、上海旅游节等重大品牌节庆活动，通过提供公益场次、公益票等方式，放大文化惠民效应。
政策表述与事项
-/
def check_59b5edb871ff_42 : Rule := ⟨"本市", [.support], .none, "举办中国上海国际艺术节、上海国际电影节、上海电视节、上海书展、上海之春国际音乐节、上海旅游节等重大品牌节庆活动，通过提供公益场次、公益票等方式，放大文化惠民效应"⟩
theorem rule_59b5edb871ff_42 (e : Evidence) (cs : List Claim) :
    review check_59b5edb871ff_42 e cs = .matchesText ↔ applies check_59b5edb871ff_42 e cs :=
  matches_iff check_59b5edb871ff_42 e cs
example : tests check_59b5edb871ff_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第四十五条（节选）　鼓励根据乡村文化传统和农民文化需求开展乡土特色艺术创作，推动具有本市特点的美丽乡村文化建设。
政策表述与事项
-/
def check_59b5edb871ff_45 : Rule := ⟨"", [.encourage], .none, "根据乡村文化传统和农民文化需求开展乡土特色艺术创作，推动具有本市特点的美丽乡村文化建设"⟩
theorem rule_59b5edb871ff_45 (e : Evidence) (cs : List Claim) :
    review check_59b5edb871ff_45 e cs = .matchesText ↔ applies check_59b5edb871ff_45 e cs :=
  matches_iff check_59b5edb871ff_45 e cs
example : tests check_59b5edb871ff_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第四十八条（节选）　鼓励和支持各地区、各行业结合自身文化资源，开展富有区域或者行业特色的公共文化活动，实施品牌培育工程，扩大公共文化服务影响力。
政策表述与事项
-/
def check_59b5edb871ff_48 : Rule := ⟨"", [.encourage, .support], .none, "各地区、各行业结合自身文化资源，开展富有区域或者行业特色的公共文化活动，实施品牌培育工程，扩大公共文化服务影响力"⟩
theorem rule_59b5edb871ff_48 (e : Evidence) (cs : List Claim) :
    review check_59b5edb871ff_48 e cs = .matchesText ↔ applies check_59b5edb871ff_48 e cs :=
  matches_iff check_59b5edb871ff_48 e cs
example : tests check_59b5edb871ff_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第五十条（节选）　本市鼓励和支持综合利用外事、旅游、商务、教育等对外交流渠道，开展公共文化领域国际合作与交流，提升公共文化服务品牌的影响力。
政策表述与事项
-/
def check_59b5edb871ff_50 : Rule := ⟨"本市", [.encourage, .support], .none, "综合利用外事、旅游、商务、教育等对外交流渠道，开展公共文化领域国际合作与交流，提升公共文化服务品牌的影响力"⟩
theorem rule_59b5edb871ff_50 (e : Evidence) (cs : List Claim) :
    review check_59b5edb871ff_50 e cs = .matchesText ↔ applies check_59b5edb871ff_50 e cs :=
  matches_iff check_59b5edb871ff_50 e cs
example : tests check_59b5edb871ff_50 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第五十二条（节选）　鼓励机关、企业事业单位在确保正常工作、生产秩序的前提下，创造条件向公众开放文化体育设施。
政策表述与事项
-/
def check_59b5edb871ff_52 : Rule := ⟨"", [.encourage], .none, "机关、企业事业单位在确保正常工作、生产秩序的前提下，创造条件向公众开放文化体育设施"⟩
theorem rule_59b5edb871ff_52 (e : Evidence) (cs : List Claim) :
    review check_59b5edb871ff_52 e cs = .matchesText ↔ applies check_59b5edb871ff_52 e cs :=
  matches_iff check_59b5edb871ff_52 e cs
example : tests check_59b5edb871ff_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第五十三条（节选）　鼓励公园绿地、广场、景区景点、商场、交通站点等公共场所的管理单位，为利用其公共空间开展公共文化活动提供便利。
政策表述与事项
-/
def check_59b5edb871ff_53 : Rule := ⟨"", [.encourage], .none, "公园绿地、广场、景区景点、商场、交通站点等公共场所的管理单位，为利用其公共空间开展公共文化活动提供便利"⟩
theorem rule_59b5edb871ff_53 (e : Evidence) (cs : List Claim) :
    review check_59b5edb871ff_53 e cs = .matchesText ↔ applies check_59b5edb871ff_53 e cs :=
  matches_iff check_59b5edb871ff_53 e cs
example : tests check_59b5edb871ff_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第五十六条（节选）　本市鼓励和支持公民、法人和其他组织兴办的博物馆、美术馆、图书馆等文化设施，以及电影院、剧院等经营性文化单位，通过设施免费、优惠开放或者提供公益场次、公益票等方式，向公众提供公共文化服务。
政策表述与事项
-/
def check_59b5edb871ff_56 : Rule := ⟨"本市", [.encourage, .support], .none, "公民、法人和其他组织兴办的博物馆、美术馆、图书馆等文化设施，以及电影院、剧院等经营性文化单位，通过设施免费、优惠开放或者提供公益场次、公益票等方式，向公众提供公共文化服务"⟩
theorem rule_59b5edb871ff_56 (e : Evidence) (cs : List Claim) :
    review check_59b5edb871ff_56 e cs = .matchesText ↔ applies check_59b5edb871ff_56 e cs :=
  matches_iff check_59b5edb871ff_56 e cs
example : tests check_59b5edb871ff_56 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第八条（节选）　本市鼓励和支持社会力量提供养老服务，激发市场主体活力，健全开放、竞争、公平、有序的养老服务市场，发挥社会力量在养老服务中的主体作用。
政策表述与事项
-/
def check_47edc0560861_8 : Rule := ⟨"本市", [.encourage, .support], .none, "社会力量提供养老服务，激发市场主体活力，健全开放、竞争、公平、有序的养老服务市场，发挥社会力量在养老服务中的主体作用"⟩
theorem rule_47edc0560861_8 (e : Evidence) (cs : List Claim) :
    review check_47edc0560861_8 e cs = .matchesText ↔ applies check_47edc0560861_8 e cs :=
  matches_iff check_47edc0560861_8 e cs
example : tests check_47edc0560861_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第二十三条（节选）　本市支持运用互联网、物联网等技术手段，为老年人提供紧急救援服务，即时接收和处理老年人的紧急呼叫，协助联系救援。
政策表述与事项
-/
def check_47edc0560861_23 : Rule := ⟨"本市", [.support], .none, "运用互联网、物联网等技术手段，为老年人提供紧急救援服务，即时接收和处理老年人的紧急呼叫，协助联系救援"⟩
theorem rule_47edc0560861_23 (e : Evidence) (cs : List Claim) :
    review check_47edc0560861_23 e cs = .matchesText ↔ applies check_47edc0560861_23 e cs :=
  matches_iff check_47edc0560861_23 e cs
example : tests check_47edc0560861_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第二十八条（节选）　本市支持养老服务机构开展社区短期托养服务，为失能、认知障碍、术后康复等老年人，提供阶段性的全日集中住宿和照料护理、精神慰藉、文化娱乐等服务。
政策表述与事项
-/
def check_47edc0560861_28 : Rule := ⟨"本市", [.support], .none, "养老服务机构开展社区短期托养服务，为失能、认知障碍、术后康复等老年人，提供阶段性的全日集中住宿和照料护理、精神慰藉、文化娱乐等服务"⟩
theorem rule_47edc0560861_28 (e : Evidence) (cs : List Claim) :
    review check_47edc0560861_28 e cs = .matchesText ↔ applies check_47edc0560861_28 e cs :=
  matches_iff check_47edc0560861_28 e cs
example : tests check_47edc0560861_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第三十九条（节选）　支持符合条件的养老服务机构在老年人住所设立家庭照护床位，提供连续、稳定、专业的养老服务。
政策表述与资格
-/
def check_47edc0560861_39 : Rule := ⟨"", [.support], .qualification "符合条件的", "养老服务机构在老年人住所设立家庭照护床位，提供连续、稳定、专业的养老服务"⟩
theorem rule_47edc0560861_39 (e : Evidence) (cs : List Claim) :
    review check_47edc0560861_39 e cs = .matchesText ↔ applies check_47edc0560861_39 e cs :=
  matches_iff check_47edc0560861_39 e cs
example : tests check_47edc0560861_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第四十二条（节选）　本市鼓励和支持老年人开展社区邻里服务、低龄健康老年人与高龄老年人结对关爱等互助性养老服务，探索建立互助性养老服务时间储蓄、兑换等激励、保障机制。
政策表述与事项
-/
def check_47edc0560861_42 : Rule := ⟨"本市", [.encourage, .support], .none, "老年人开展社区邻里服务、低龄健康老年人与高龄老年人结对关爱等互助性养老服务，探索建立互助性养老服务时间储蓄、兑换等激励、保障机制"⟩
theorem rule_47edc0560861_42 (e : Evidence) (cs : List Claim) :
    review check_47edc0560861_42 e cs = .matchesText ↔ applies check_47edc0560861_42 e cs :=
  matches_iff check_47edc0560861_42 e cs
example : tests check_47edc0560861_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第四十四条（节选）　鼓励和支持养老服务机构和其他组织发挥专业优势，开展社会化的养老顾问服务。
政策表述与事项
-/
def check_47edc0560861_44 : Rule := ⟨"", [.encourage, .support], .none, "养老服务机构和其他组织发挥专业优势，开展社会化的养老顾问服务"⟩
theorem rule_47edc0560861_44 (e : Evidence) (cs : List Claim) :
    review check_47edc0560861_44 e cs = .matchesText ↔ applies check_47edc0560861_44 e cs :=
  matches_iff check_47edc0560861_44 e cs
example : tests check_47edc0560861_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第四十八条（节选）　鼓励养老服务机构为医疗机构入驻提供场地和设施，方便老年人获取医疗服务。
政策表述与事项
-/
def check_47edc0560861_48 : Rule := ⟨"", [.encourage], .none, "养老服务机构为医疗机构入驻提供场地和设施，方便老年人获取医疗服务"⟩
theorem rule_47edc0560861_48 (e : Evidence) (cs : List Claim) :
    review check_47edc0560861_48 e cs = .matchesText ↔ applies check_47edc0560861_48 e cs :=
  matches_iff check_47edc0560861_48 e cs
example : tests check_47edc0560861_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第五十二条（节选）　支持医疗机构为老年人提供中医健康咨询评估、干预调理、随访管理等治未病服务，并与养老机构开展合作，提供中医药服务。
政策表述与事项
-/
def check_47edc0560861_52 : Rule := ⟨"", [.support], .none, "医疗机构为老年人提供中医健康咨询评估、干预调理、随访管理等治未病服务，并与养老机构开展合作，提供中医药服务"⟩
theorem rule_47edc0560861_52 (e : Evidence) (cs : List Claim) :
    review check_47edc0560861_52 e cs = .matchesText ↔ applies check_47edc0560861_52 e cs :=
  matches_iff check_47edc0560861_52 e cs
example : tests check_47edc0560861_52 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第七十六条（节选）　本市支持老年社会工作者发挥专业优势，维持和改善老年人的社会功能，提高老年人生活质量。
政策表述与事项
-/
def check_47edc0560861_76 : Rule := ⟨"本市", [.support], .none, "老年社会工作者发挥专业优势，维持和改善老年人的社会功能，提高老年人生活质量"⟩
theorem rule_47edc0560861_76 (e : Evidence) (cs : List Claim) :
    review check_47edc0560861_76 e cs = .matchesText ↔ applies check_47edc0560861_76 e cs :=
  matches_iff check_47edc0560861_76 e cs
example : tests check_47edc0560861_76 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第八十一条（节选）　支持企业加大研发设计和智能制造力度，开发更多适合老年人需求的康复辅助器具产品；
政策表述与事项
-/
def check_47edc0560861_81 : Rule := ⟨"", [.support], .none, "企业加大研发设计和智能制造力度，开发更多适合老年人需求的康复辅助器具产品"⟩
theorem rule_47edc0560861_81 (e : Evidence) (cs : List Claim) :
    review check_47edc0560861_81 e cs = .matchesText ↔ applies check_47edc0560861_81 e cs :=
  matches_iff check_47edc0560861_81 e cs
example : tests check_47edc0560861_81 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第九十一条（节选）　支持高等院校和中等职业学校开设养老服务、康复护理等专业，扩大养老服务专业招生规模。
政策表述与事项
-/
def check_47edc0560861_91 : Rule := ⟨"", [.support], .none, "高等院校和中等职业学校开设养老服务、康复护理等专业，扩大养老服务专业招生规模"⟩
theorem rule_47edc0560861_91 (e : Evidence) (cs : List Claim) :
    review check_47edc0560861_91 e cs = .matchesText ↔ applies check_47edc0560861_91 e cs :=
  matches_iff check_47edc0560861_91 e cs
example : tests check_47edc0560861_91 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第八条（节选）　鼓励医药相关专业机构和行业专家发挥决策咨询和技术支撑作用，协助提高医疗保障治理专业化水平。
政策表述与事项
-/
def check_ce5b2d44e722_8 : Rule := ⟨"", [.encourage], .none, "医药相关专业机构和行业专家发挥决策咨询和技术支撑作用，协助提高医疗保障治理专业化水平"⟩
theorem rule_ce5b2d44e722_8 (e : Evidence) (cs : List Claim) :
    review check_ce5b2d44e722_8 e cs = .matchesText ↔ applies check_ce5b2d44e722_8 e cs :=
  matches_iff check_ce5b2d44e722_8 e cs
example : tests check_ce5b2d44e722_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第四十四条（节选）　鼓励社会力量参与罕见病的诊治、研究和用药保障，以满足患者医药服务需求。
政策表述与事项
-/
def check_ce5b2d44e722_44 : Rule := ⟨"", [.encourage], .none, "社会力量参与罕见病的诊治、研究和用药保障，以满足患者医药服务需求"⟩
theorem rule_ce5b2d44e722_44 (e : Evidence) (cs : List Claim) :
    review check_ce5b2d44e722_44 e cs = .matchesText ↔ applies check_ce5b2d44e722_44 e cs :=
  matches_iff check_ce5b2d44e722_44 e cs
example : tests check_ce5b2d44e722_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第八条（节选）　鼓励华侨发挥海内外联系广泛的资源优势，参与和服务国家发展战略，在本市对外开展的经济、科技、文化、教育、卫生、体育等领域的合作交流和民间友好往来中发挥桥梁纽带作用。
政策表述与事项
-/
def check_16b1c498444e_8 : Rule := ⟨"", [.encourage], .none, "华侨发挥海内外联系广泛的资源优势，参与和服务国家发展战略，在本市对外开展的经济、科技、文化、教育、卫生、体育等领域的合作交流和民间友好往来中发挥桥梁纽带作用"⟩
theorem rule_16b1c498444e_8 (e : Evidence) (cs : List Claim) :
    review check_16b1c498444e_8 e cs = .matchesText ↔ applies check_16b1c498444e_8 e cs :=
  matches_iff check_16b1c498444e_8 e cs
example : tests check_16b1c498444e_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第二十四条（节选）　支持非物质文化遗产代表性传承人在历史文化名镇中开展授徒、传习、展示和传播、交流等活动，促进非物质文化遗产的活态保护传承。
政策表述与事项
-/
def check_7bb476508a3b_24 : Rule := ⟨"", [.support], .none, "非物质文化遗产代表性传承人在历史文化名镇中开展授徒、传习、展示和传播、交流等活动，促进非物质文化遗产的活态保护传承"⟩
theorem rule_7bb476508a3b_24 (e : Evidence) (cs : List Claim) :
    review check_7bb476508a3b_24 e cs = .matchesText ↔ applies check_7bb476508a3b_24 e cs :=
  matches_iff check_7bb476508a3b_24 e cs
example : tests check_7bb476508a3b_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第二十七条（节选）　鼓励运用大数据、人工智能、虚拟现实等现代信息技术，加强虚拟展示、智慧导览、互动体验等产品和场景的开发创新，提升历史文化名镇传承利用数字化、智能化水平。
政策表述与事项
-/
def check_7bb476508a3b_27 : Rule := ⟨"", [.encourage], .none, "运用大数据、人工智能、虚拟现实等现代信息技术，加强虚拟展示、智慧导览、互动体验等产品和场景的开发创新，提升历史文化名镇传承利用数字化、智能化水平"⟩
theorem rule_7bb476508a3b_27 (e : Evidence) (cs : List Claim) :
    review check_7bb476508a3b_27 e cs = .matchesText ↔ applies check_7bb476508a3b_27 e cs :=
  matches_iff check_7bb476508a3b_27 e cs
example : tests check_7bb476508a3b_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第二十六条（节选）　本市支持通过绿色电力交易、绿色电力证书交易等市场化方式优化电力资源配置，促进绿色电力消纳。
政策表述与事项
-/
def check_0805a830aefd_26 : Rule := ⟨"本市", [.support], .none, "通过绿色电力交易、绿色电力证书交易等市场化方式优化电力资源配置，促进绿色电力消纳"⟩
theorem rule_0805a830aefd_26 (e : Evidence) (cs : List Claim) :
    review check_0805a830aefd_26 e cs = .matchesText ↔ applies check_0805a830aefd_26 e cs :=
  matches_iff check_0805a830aefd_26 e cs
example : tests check_0805a830aefd_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第二十七条（节选）　本市鼓励和支持企业通过节能降碳、购买绿色电力、与上下游产业链企业合作减排等方式，减少能源资源消耗和碳足迹。
政策表述与事项
-/
def check_0805a830aefd_27 : Rule := ⟨"本市", [.encourage, .support], .none, "企业通过节能降碳、购买绿色电力、与上下游产业链企业合作减排等方式，减少能源资源消耗和碳足迹"⟩
theorem rule_0805a830aefd_27 (e : Evidence) (cs : List Claim) :
    review check_0805a830aefd_27 e cs = .matchesText ↔ applies check_0805a830aefd_27 e cs :=
  matches_iff check_0805a830aefd_27 e cs
example : tests check_0805a830aefd_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第三十条（节选）　本市支持资源循环利用，推动循环经济发展。
政策表述与事项
-/
def check_0805a830aefd_30 : Rule := ⟨"本市", [.support], .none, "资源循环利用，推动循环经济发展"⟩
theorem rule_0805a830aefd_30 (e : Evidence) (cs : List Claim) :
    review check_0805a830aefd_30 e cs = .matchesText ↔ applies check_0805a830aefd_30 e cs :=
  matches_iff check_0805a830aefd_30 e cs
example : tests check_0805a830aefd_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第三十八条（节选）　本市倡导在衣、食、住、行、用等各方面践行简约适度、绿色低碳、文明健康的生活理念和消费方式。
政策表述与事项
-/
def check_0805a830aefd_38 : Rule := ⟨"本市", [.advocate], .none, "在衣、食、住、行、用等各方面践行简约适度、绿色低碳、文明健康的生活理念和消费方式"⟩
theorem rule_0805a830aefd_38 (e : Evidence) (cs : List Claim) :
    review check_0805a830aefd_38 e cs = .matchesText ↔ applies check_0805a830aefd_38 e cs :=
  matches_iff check_0805a830aefd_38 e cs
example : tests check_0805a830aefd_38 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第四十六条（节选）　本市支持结合区域特征和实际需要，制定转型金融目录。
政策表述与事项
-/
def check_0805a830aefd_46 : Rule := ⟨"本市", [.support], .none, "结合区域特征和实际需要，制定转型金融目录"⟩
theorem rule_0805a830aefd_46 (e : Evidence) (cs : List Claim) :
    review check_0805a830aefd_46 e cs = .matchesText ↔ applies check_0805a830aefd_46 e cs :=
  matches_iff check_0805a830aefd_46 e cs
example : tests check_0805a830aefd_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市商品包装物减量若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5
原文节选
第七条（节选）　本市倡导生产者、销售者在商品外包装上明示包装物回收利用及包装成本等信息，开展包装物的回收再利用。
政策表述与事项
-/
def check_53a8a738416f_7 : Rule := ⟨"本市", [.advocate], .none, "生产者、销售者在商品外包装上明示包装物回收利用及包装成本等信息，开展包装物的回收再利用"⟩
theorem rule_53a8a738416f_7 (e : Evidence) (cs : List Claim) :
    review check_53a8a738416f_7 e cs = .matchesText ↔ applies check_53a8a738416f_7 e cs :=
  matches_iff check_53a8a738416f_7 e cs
example : tests check_53a8a738416f_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第十条（节选）　本市支持土壤污染防治方面的基础研究和共性关键技术、前沿引领技术、现代工程技术研究，推进产学研用深度融合，加强专业技术人才培养，提升科技创新能力，促进土壤污染防治科学技术进步。
政策表述与事项
-/
def check_8b94bdea824c_10 : Rule := ⟨"本市", [.support], .none, "土壤污染防治方面的基础研究和共性关键技术、前沿引领技术、现代工程技术研究，推进产学研用深度融合，加强专业技术人才培养，提升科技创新能力，促进土壤污染防治科学技术进步"⟩
theorem rule_8b94bdea824c_10 (e : Evidence) (cs : List Claim) :
    review check_8b94bdea824c_10 e cs = .matchesText ↔ applies check_8b94bdea824c_10 e cs :=
  matches_iff check_8b94bdea824c_10 e cs
example : tests check_8b94bdea824c_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第二十三条（节选）　鼓励和支持有关单位开展新污染物对土壤生态环境危害的跟踪监测和环境风险评估，开展相关监测、风险评估与管控关键技术的研究。
政策表述与事项
-/
def check_8b94bdea824c_23 : Rule := ⟨"", [.encourage, .support], .none, "有关单位开展新污染物对土壤生态环境危害的跟踪监测和环境风险评估，开展相关监测、风险评估与管控关键技术的研究"⟩
theorem rule_8b94bdea824c_23 (e : Evidence) (cs : List Claim) :
    review check_8b94bdea824c_23 e cs = .matchesText ↔ applies check_8b94bdea824c_23 e cs :=
  matches_iff check_8b94bdea824c_23 e cs
example : tests check_8b94bdea824c_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第三十六条（节选）　鼓励通过发行地方政府债券等方式，筹集改造资金。
政策表述与方式
-/
def check_6b4826a0ef79_36 : Rule := ⟨"", [.encourage], .method "通过发行地方政府债券等方式", "筹集改造资金"⟩
theorem rule_6b4826a0ef79_36 (e : Evidence) (cs : List Claim) :
    review check_6b4826a0ef79_36 e cs = .matchesText ↔ applies check_6b4826a0ef79_36 e cs :=
  matches_iff check_6b4826a0ef79_36 e cs
example : tests check_6b4826a0ef79_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第三十七条（节选）　鼓励金融机构依法开展多样化金融产品和服务创新，满足城市更新融资需求。
政策表述与事项
-/
def check_6b4826a0ef79_37 : Rule := ⟨"", [.encourage], .none, "金融机构依法开展多样化金融产品和服务创新，满足城市更新融资需求"⟩
theorem rule_6b4826a0ef79_37 (e : Evidence) (cs : List Claim) :
    review check_6b4826a0ef79_37 e cs = .matchesText ↔ applies check_6b4826a0ef79_37 e cs :=
  matches_iff check_6b4826a0ef79_37 e cs
example : tests check_6b4826a0ef79_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第四十一条（节选）　鼓励在符合法律规定的前提下，创新土地供应政策，激发市场主体参与城市更新活动的积极性。
政策表述与事项
-/
def check_6b4826a0ef79_41 : Rule := ⟨"", [.encourage], .none, "在符合法律规定的前提下，创新土地供应政策，激发市场主体参与城市更新活动的积极性"⟩
theorem rule_6b4826a0ef79_41 (e : Evidence) (cs : List Claim) :
    review check_6b4826a0ef79_41 e cs = .matchesText ↔ applies check_6b4826a0ef79_41 e cs :=
  matches_iff check_6b4826a0ef79_41 e cs
example : tests check_6b4826a0ef79_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第四十八条（节选）　鼓励存量产业用地根据区域功能定位和产业导向实施更新，通过合理确定开发强度、创新土地收储管理等方式，完善利益平衡机制。
政策表述与事项
-/
def check_6b4826a0ef79_48 : Rule := ⟨"", [.encourage], .none, "存量产业用地根据区域功能定位和产业导向实施更新，通过合理确定开发强度、创新土地收储管理等方式，完善利益平衡机制"⟩
theorem rule_6b4826a0ef79_48 (e : Evidence) (cs : List Claim) :
    review check_6b4826a0ef79_48 e cs = .matchesText ↔ applies check_6b4826a0ef79_48 e cs :=
  matches_iff check_6b4826a0ef79_48 e cs
example : tests check_6b4826a0ef79_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第七条（节选）　本市鼓励国内外企业、其他组织和个人按照城市道路规划和年度建设计划，投资建设城市道路。
政策表述与事项
-/
def check_228b198d9dc6_7 : Rule := ⟨"本市", [.encourage], .none, "国内外企业、其他组织和个人按照城市道路规划和年度建设计划，投资建设城市道路"⟩
theorem rule_228b198d9dc6_7 (e : Evidence) (cs : List Claim) :
    review check_228b198d9dc6_7 e cs = .matchesText ↔ applies check_228b198d9dc6_7 e cs :=
  matches_iff check_228b198d9dc6_7 e cs
example : tests check_228b198d9dc6_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第二十二条（节选）　鼓励外国投资者在本市设立外资研发中心，并升级为全球研发中心。
政策表述与事项
-/
def check_c9d2e14e3855_22 : Rule := ⟨"", [.encourage], .none, "外国投资者在本市设立外资研发中心，并升级为全球研发中心"⟩
theorem rule_c9d2e14e3855_22 (e : Evidence) (cs : List Claim) :
    review check_c9d2e14e3855_22 e cs = .matchesText ↔ applies check_c9d2e14e3855_22 e cs :=
  matches_iff check_c9d2e14e3855_22 e cs
example : tests check_c9d2e14e3855_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第四条（节选）　鼓励妇女自尊、自信、自立、自强，运用法律维护自身合法权益。
政策表述与事项
-/
def check_60170d42a2fb_4 : Rule := ⟨"", [.encourage], .none, "妇女自尊、自信、自立、自强，运用法律维护自身合法权益"⟩
theorem rule_60170d42a2fb_4 (e : Evidence) (cs : List Claim) :
    review check_60170d42a2fb_4 e cs = .matchesText ↔ applies check_60170d42a2fb_4 e cs :=
  matches_iff check_60170d42a2fb_4 e cs
example : tests check_60170d42a2fb_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第五十六条（节选）　鼓励男女双方在结婚登记前，共同进行医学检查或者相关健康体检。
政策表述与事项
-/
def check_60170d42a2fb_56 : Rule := ⟨"", [.encourage], .none, "男女双方在结婚登记前，共同进行医学检查或者相关健康体检"⟩
theorem rule_60170d42a2fb_56 (e : Evidence) (cs : List Claim) :
    review check_60170d42a2fb_56 e cs = .matchesText ↔ applies check_60170d42a2fb_56 e cs :=
  matches_iff check_60170d42a2fb_56 e cs
example : tests check_60170d42a2fb_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第六十三条（节选）　本市鼓励和支持社会力量多渠道筹集资源，为生活困难的妇女提供救助帮扶。
政策表述与事项
-/
def check_60170d42a2fb_63 : Rule := ⟨"本市", [.encourage, .support], .none, "社会力量多渠道筹集资源，为生活困难的妇女提供救助帮扶"⟩
theorem rule_60170d42a2fb_63 (e : Evidence) (cs : List Claim) :
    review check_60170d42a2fb_63 e cs = .matchesText ↔ applies check_60170d42a2fb_63 e cs :=
  matches_iff check_60170d42a2fb_63 e cs
example : tests check_60170d42a2fb_63 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第九条（节选）　鼓励相关行业协会通过制定学前教育与托育服务行业标准和规范、参与服务质量评估、开展从业人员培训等方式，规范行业行为，加强行业自律，推动学前教育与托育服务规范健康发展。
政策表述与事项
-/
def check_c1af9d7fab8a_9 : Rule := ⟨"", [.encourage], .none, "相关行业协会通过制定学前教育与托育服务行业标准和规范、参与服务质量评估、开展从业人员培训等方式，规范行业行为，加强行业自律，推动学前教育与托育服务规范健康发展"⟩
theorem rule_c1af9d7fab8a_9 (e : Evidence) (cs : List Claim) :
    review check_c1af9d7fab8a_9 e cs = .matchesText ↔ applies check_c1af9d7fab8a_9 e cs :=
  matches_iff check_c1af9d7fab8a_9 e cs
example : tests check_c1af9d7fab8a_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第五十四条（节选）　鼓励和支持幼儿园和托育机构利用信息技术进行管理和保育教育，提升信息化应用水平。
政策表述与事项
-/
def check_c1af9d7fab8a_54 : Rule := ⟨"", [.encourage, .support], .none, "幼儿园和托育机构利用信息技术进行管理和保育教育，提升信息化应用水平"⟩
theorem rule_c1af9d7fab8a_54 (e : Evidence) (cs : List Claim) :
    review check_c1af9d7fab8a_54 e cs = .matchesText ↔ applies check_c1af9d7fab8a_54 e cs :=
  matches_iff check_c1af9d7fab8a_54 e cs
example : tests check_c1af9d7fab8a_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第七十六条（节选）　本市鼓励和支持生产经营单位和其他社会力量建立提供社会化救援服务的应急救援队伍，配备相应的应急救援装备和物资，定期开展应急救援演练，提高应急救援的专业化水平。
政策表述与事项
-/
def check_52431c4bad2c_76 : Rule := ⟨"本市", [.encourage, .support], .none, "生产经营单位和其他社会力量建立提供社会化救援服务的应急救援队伍，配备相应的应急救援装备和物资，定期开展应急救援演练，提高应急救援的专业化水平"⟩
theorem rule_52431c4bad2c_76 (e : Evidence) (cs : List Claim) :
    review check_52431c4bad2c_76 e cs = .matchesText ↔ applies check_52431c4bad2c_76 e cs :=
  matches_iff check_52431c4bad2c_76 e cs
example : tests check_52431c4bad2c_76 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文节选
第五条（节选）　鼓励公民、法人和其他组织通过提供就业岗位、志愿服务、捐赠等多种形式，参与安置帮教工作。
政策表述与事项
-/
def check_892a2dba3afb_5 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织通过提供就业岗位、志愿服务、捐赠等多种形式，参与安置帮教工作"⟩
theorem rule_892a2dba3afb_5 (e : Evidence) (cs : List Claim) :
    review check_892a2dba3afb_5 e cs = .matchesText ↔ applies check_892a2dba3afb_5 e cs :=
  matches_iff check_892a2dba3afb_5 e cs
example : tests check_892a2dba3afb_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
