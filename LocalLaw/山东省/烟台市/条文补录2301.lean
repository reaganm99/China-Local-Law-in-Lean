import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第九条（节选）　市、县（市、区）人民政府应当根据国家基本公共文化服务指导标准和省基本公共文化服务实施标准，结合本行政区域内人口规模、分布和服务需要，科学合理地规划公共图书馆、农家书屋、社区书屋、职工书屋、城市书房等公共阅读设施，并将本行政区域内的公共阅读设施目录及有关信息予以公布。
并列行为核对
-/
def check_0c6c2b6f14c4_9 : Rule := ⟨"市、县（市、区）人民政府", "根据国家基本公共文化服务指导标准和省基本公共文化服务实施标准，结合本行政区域内人口规模、分布和服务需要，科学合理地规划公共图书馆、农家书屋、社区书屋、职工书屋、城市书房等公共阅读设施", .none, "将本行政区域内的公共阅读设施目录及有关信息予以公布"⟩
theorem rule_0c6c2b6f14c4_9 (e : Evidence) :
    review check_0c6c2b6f14c4_9 e = .met ↔ fulfilled check_0c6c2b6f14c4_9 e :=
  met_iff check_0c6c2b6f14c4_9 e
example : tests check_0c6c2b6f14c4_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第十三条（节选）　市、县（市、区）公共图书馆和乡镇、街道综合文化站以及有条件的村、社区综合性文化服务中心应当设置公共电子阅览室，并提供免费互联网上网服务。
并列行为核对
-/
def check_0c6c2b6f14c4_13 : Rule := ⟨"市、县（市、区）公共图书馆和乡镇、街道综合文化站以及有条件的村、社区综合性文化服务中心", "设置公共电子阅览室", .none, "提供免费互联网上网服务"⟩
theorem rule_0c6c2b6f14c4_13 (e : Evidence) :
    review check_0c6c2b6f14c4_13 e = .met ↔ fulfilled check_0c6c2b6f14c4_13 e :=
  met_iff check_0c6c2b6f14c4_13 e
example : tests check_0c6c2b6f14c4_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第二十四条（节选）　城市书房应当利用信息化技术，免费提供图书自助借还、通借通还等全民阅读服务，并定期举办全民阅读推广活动。
并列时效核对
-/
def check_0c6c2b6f14c4_24 : Rule := ⟨"城市书房", "利用信息化技术，免费提供图书自助借还、通借通还等全民阅读服务", .timing "定期", "举办全民阅读推广活动"⟩
theorem rule_0c6c2b6f14c4_24 (e : Evidence) :
    review check_0c6c2b6f14c4_24 e = .met ↔ fulfilled check_0c6c2b6f14c4_24 e :=
  met_iff check_0c6c2b6f14c4_24 e
example : tests check_0c6c2b6f14c4_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第七条（节选）　新建、改建、扩建城市供水工程应当符合城市供水专项规划和年度建设改造计划，并依法履行基本建设程序。
并列依据核对
-/
def check_331ac3496683_7 : Rule := ⟨"新建、改建、扩建城市供水工程", "符合城市供水专项规划和年度建设改造计划", .legalBasis "依法", "履行基本建设程序"⟩
theorem rule_331ac3496683_7 (e : Evidence) :
    review check_331ac3496683_7 e = .met ↔ fulfilled check_331ac3496683_7 e :=
  met_iff check_331ac3496683_7 e
example : tests check_331ac3496683_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第九条（节选）　广播、电视、报刊、网络等媒体应当加强安全生产公益宣传，并对安全生产违法行为进行舆论监督。
并列行为核对
-/
def check_a3518b1c0700_9 : Rule := ⟨"广播、电视、报刊、网络等媒体", "加强安全生产公益宣传", .none, "对安全生产违法行为进行舆论监督"⟩
theorem rule_a3518b1c0700_9 (e : Evidence) :
    review check_a3518b1c0700_9 e = .met ↔ fulfilled check_a3518b1c0700_9 e :=
  met_iff check_a3518b1c0700_9 e
example : tests check_a3518b1c0700_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第十条（节选）　市、县（市、区）人民政府应当对本行政区域内的山体进行统一登记，建立山体保护名录，划定山体保护控制线，并向社会公布。
并列公开核对
-/
def check_7fc810291c8b_10 : Rule := ⟨"市、县（市、区）人民政府", "对本行政区域内的山体进行统一登记，建立山体保护名录，划定山体保护控制线", .audience "向社会", "公布"⟩
theorem rule_7fc810291c8b_10 (e : Evidence) :
    review check_7fc810291c8b_10 e = .met ↔ fulfilled check_7fc810291c8b_10 e :=
  met_iff check_7fc810291c8b_10 e
example : tests check_7fc810291c8b_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第二十五条（节选）　山体修复治理责任人应当依据山体保护规划和相关设计规范、技术标准编制山体修复治理方案，经论证并报自然资源和规划部门备案后组织实施。
并列行为核对
-/
def check_7fc810291c8b_25 : Rule := ⟨"山体修复治理责任人", "依据山体保护规划和相关设计规范、技术标准编制山体修复治理方案，经论证", .none, "报自然资源和规划部门备案后组织实施"⟩
theorem rule_7fc810291c8b_25 (e : Evidence) :
    review check_7fc810291c8b_25 e = .met ↔ fulfilled check_7fc810291c8b_25 e :=
  met_iff check_7fc810291c8b_25 e
example : tests check_7fc810291c8b_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第九条（节选）　船舶操作人员应当具备与所操作船舶、航行水域相适应的专业知识和技能，依法取得相关部门颁发的相应船员证书、技术证书，并接受发证机构管理。
并列行为核对
-/
def check_f8f28f0c95a6_9 : Rule := ⟨"船舶操作人员", "具备与所操作船舶、航行水域相适应的专业知识和技能，依法取得相关部门颁发的相应船员证书、技术证书", .none, "接受发证机构管理"⟩
theorem rule_f8f28f0c95a6_9 (e : Evidence) :
    review check_f8f28f0c95a6_9 e = .met ↔ fulfilled check_f8f28f0c95a6_9 e :=
  met_iff check_f8f28f0c95a6_9 e
example : tests check_f8f28f0c95a6_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第二十一条（节选）　从事海上养殖生产的，应当依法取得养殖证，并在养殖证许可范围内从事养殖生产，
并列行为核对
-/
def check_f8f28f0c95a6_21 : Rule := ⟨"从事海上养殖生产的，", "依法取得养殖证", .none, "在养殖证许可范围内从事养殖生产"⟩
theorem rule_f8f28f0c95a6_21 (e : Evidence) :
    review check_f8f28f0c95a6_21 e = .met ↔ fulfilled check_f8f28f0c95a6_21 e :=
  met_iff check_f8f28f0c95a6_21 e
example : tests check_f8f28f0c95a6_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第十四条（节选）　市、沿海县（市、区）人民政府应当保障公众近海亲海需求，规划海洋休闲娱乐区、沙滩浴场等公共利用区域，配套建设公共服务设施，并向公众开放。
并列行为核对
-/
def check_3b89890049c7_14 : Rule := ⟨"市、沿海县（市、区）人民政府", "保障公众近海亲海需求，规划海洋休闲娱乐区、沙滩浴场等公共利用区域，配套建设公共服务设施", .none, "向公众开放"⟩
theorem rule_3b89890049c7_14 (e : Evidence) :
    review check_3b89890049c7_14 e = .met ↔ fulfilled check_3b89890049c7_14 e :=
  met_iff check_3b89890049c7_14 e
example : tests check_3b89890049c7_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
