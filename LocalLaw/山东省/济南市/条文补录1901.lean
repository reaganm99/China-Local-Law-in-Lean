import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第十四条（节选）　支持符合条件的民营企业、中小企业依法发行股票、债券或者依法通过其他融资方式，扩大直接融资规模。
政策表述与资格
-/
def check_3f81740941e3_14 : Rule := ⟨"", [.support], .qualification "符合条件的", "民营企业、中小企业依法发行股票、债券或者依法通过其他融资方式，扩大直接融资规模"⟩
theorem rule_3f81740941e3_14 (e : Evidence) (cs : List Claim) :
    review check_3f81740941e3_14 e cs = .matchesText ↔ applies check_3f81740941e3_14 e cs :=
  matches_iff check_3f81740941e3_14 e cs
example : tests check_3f81740941e3_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第四十九条（节选）　鼓励仲裁、商事调解等法律服务组织加强国际交流合作，协同解决市场主体的跨境纠纷。
政策表述与事项
-/
def check_3f81740941e3_49 : Rule := ⟨"", [.encourage], .none, "仲裁、商事调解等法律服务组织加强国际交流合作，协同解决市场主体的跨境纠纷"⟩
theorem rule_3f81740941e3_49 (e : Evidence) (cs : List Claim) :
    review check_3f81740941e3_49 e cs = .matchesText ↔ applies check_3f81740941e3_49 e cs :=
  matches_iff check_3f81740941e3_49 e cs
example : tests check_3f81740941e3_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第九条（节选）　支持企业牵头承担科技攻关任务，推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体，提高企业技术创新能力。
政策表述与事项
-/
def check_0a7fa5f7b162_9 : Rule := ⟨"", [.support], .none, "企业牵头承担科技攻关任务，推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体，提高企业技术创新能力"⟩
theorem rule_0a7fa5f7b162_9 (e : Evidence) (cs : List Claim) :
    review check_0a7fa5f7b162_9 e cs = .matchesText ↔ applies check_0a7fa5f7b162_9 e cs :=
  matches_iff check_0a7fa5f7b162_9 e cs
example : tests check_0a7fa5f7b162_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第二十三条（节选）　鼓励企业按照国际通用的质量管理标准，建立健全质量保证体系，逐步采用国内外先进标准，提高产品质量。
政策表述与事项
-/
def check_0a7fa5f7b162_23 : Rule := ⟨"", [.encourage], .none, "企业按照国际通用的质量管理标准，建立健全质量保证体系，逐步采用国内外先进标准，提高产品质量"⟩
theorem rule_0a7fa5f7b162_23 (e : Evidence) (cs : List Claim) :
    review check_0a7fa5f7b162_23 e cs = .matchesText ↔ applies check_0a7fa5f7b162_23 e cs :=
  matches_iff check_0a7fa5f7b162_23 e cs
example : tests check_0a7fa5f7b162_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第二十五条（节选）　鼓励企业在实施技术进步活动中，运用工业互联网、云计算、大数据、人工智能、虚拟现实、区块链等新一代信息技术，推动企业在技术研发、产品质量、业务流程、生产方式等方面加快数字化转型、网络化集成、智能化升级。
政策表述与事项
-/
def check_0a7fa5f7b162_25 : Rule := ⟨"", [.encourage], .none, "企业在实施技术进步活动中，运用工业互联网、云计算、大数据、人工智能、虚拟现实、区块链等新一代信息技术，推动企业在技术研发、产品质量、业务流程、生产方式等方面加快数字化转型、网络化集成、智能化升级"⟩
theorem rule_0a7fa5f7b162_25 (e : Evidence) (cs : List Claim) :
    review check_0a7fa5f7b162_25 e cs = .matchesText ↔ applies check_0a7fa5f7b162_25 e cs :=
  matches_iff check_0a7fa5f7b162_25 e cs
example : tests check_0a7fa5f7b162_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第二十六条（节选）　鼓励、支持企业采用资产置换、合资合作、发行股票债券、私募股权、融资租赁、资产证券化等方式募集资金，加快促进企业技术进步。
政策表述与事项
-/
def check_0a7fa5f7b162_26 : Rule := ⟨"", [.encourage, .support], .none, "企业采用资产置换、合资合作、发行股票债券、私募股权、融资租赁、资产证券化等方式募集资金，加快促进企业技术进步"⟩
theorem rule_0a7fa5f7b162_26 (e : Evidence) (cs : List Claim) :
    review check_0a7fa5f7b162_26 e cs = .matchesText ↔ applies check_0a7fa5f7b162_26 e cs :=
  matches_iff check_0a7fa5f7b162_26 e cs
example : tests check_0a7fa5f7b162_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第二十八条（节选）　鼓励支持企业与科研机构、高等院校、职业院校等联合建立实习、实训基地，定向培养专业技术人才和技能人才。
政策表述与事项
-/
def check_0a7fa5f7b162_28 : Rule := ⟨"", [.encourage, .support], .none, "企业与科研机构、高等院校、职业院校等联合建立实习、实训基地，定向培养专业技术人才和技能人才"⟩
theorem rule_0a7fa5f7b162_28 (e : Evidence) (cs : List Claim) :
    review check_0a7fa5f7b162_28 e cs = .matchesText ↔ applies check_0a7fa5f7b162_28 e cs :=
  matches_iff check_0a7fa5f7b162_28 e cs
example : tests check_0a7fa5f7b162_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第二十四条（节选）　鼓励社会组织和个人为残疾人提供捐助和志愿服务，健全完善志愿助残服务机制，发展助残志愿服务队伍，建设志愿助残服务平台，开展志愿助残公益服务活动。
政策表述与事项
-/
def check_1f90cda263ef_24 : Rule := ⟨"", [.encourage], .none, "社会组织和个人为残疾人提供捐助和志愿服务，健全完善志愿助残服务机制，发展助残志愿服务队伍，建设志愿助残服务平台，开展志愿助残公益服务活动"⟩
theorem rule_1f90cda263ef_24 (e : Evidence) (cs : List Claim) :
    review check_1f90cda263ef_24 e cs = .matchesText ↔ applies check_1f90cda263ef_24 e cs :=
  matches_iff check_1f90cda263ef_24 e cs
example : tests check_1f90cda263ef_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第六条（节选）　倡导绿色出行、合理用车、有位购车，组织开展维护停车秩序等志愿服务活动。
政策表述与事项
-/
def check_097c51d32d21_6 : Rule := ⟨"", [.advocate], .none, "绿色出行、合理用车、有位购车，组织开展维护停车秩序等志愿服务活动"⟩
theorem rule_097c51d32d21_6 (e : Evidence) (cs : List Claim) :
    review check_097c51d32d21_6 e cs = .matchesText ↔ applies check_097c51d32d21_6 e cs :=
  matches_iff check_097c51d32d21_6 e cs
example : tests check_097c51d32d21_6 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第四十八条（节选）　鼓励、支持、引导单位和个人在符合相关保护要求的基础上，合理利用历史建筑进行文化遗产展示，发展文化旅游产业、地方文化研究，开设博物馆、陈列馆、纪念馆、传统作坊以及开展商业、民宿等活动。
政策表述与事项
-/
def check_bf198918c95b_48 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人在符合相关保护要求的基础上，合理利用历史建筑进行文化遗产展示，发展文化旅游产业、地方文化研究，开设博物馆、陈列馆、纪念馆、传统作坊以及开展商业、民宿等活动"⟩
theorem rule_bf198918c95b_48 (e : Evidence) (cs : List Claim) :
    review check_bf198918c95b_48 e cs = .matchesText ↔ applies check_bf198918c95b_48 e cs :=
  matches_iff check_bf198918c95b_48 e cs
example : tests check_bf198918c95b_48 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第八条（节选）　引导和鼓励社会资金参与城市公共交通设施建设和运营，实现城市公共交通经营主体的多元化和市场运营的有序竞争。
政策表述与事项
-/
def check_480ef3e46de0_8 : Rule := ⟨"", [.guide, .encourage], .none, "社会资金参与城市公共交通设施建设和运营，实现城市公共交通经营主体的多元化和市场运营的有序竞争"⟩
theorem rule_480ef3e46de0_8 (e : Evidence) (cs : List Claim) :
    review check_480ef3e46de0_8 e cs = .matchesText ↔ applies check_480ef3e46de0_8 e cs :=
  matches_iff check_480ef3e46de0_8 e cs
example : tests check_480ef3e46de0_8 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第十八条（节选）　支持利用泉水资源依法建设泉水院落、生态住区，打造独具泉城特色的城市空间。
政策表述与事项
-/
def check_ee104240cedd_18 : Rule := ⟨"", [.support], .none, "利用泉水资源依法建设泉水院落、生态住区，打造独具泉城特色的城市空间"⟩
theorem rule_ee104240cedd_18 (e : Evidence) (cs : List Claim) :
    review check_ee104240cedd_18 e cs = .matchesText ↔ applies check_ee104240cedd_18 e cs :=
  matches_iff check_ee104240cedd_18 e cs
example : tests check_ee104240cedd_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第十九条（节选）　鼓励对历史文化资源在保护的基础上进行活化利用，传承和弘扬优秀历史文化。
政策表述与事项
-/
def check_ee104240cedd_19 : Rule := ⟨"", [.encourage], .none, "对历史文化资源在保护的基础上进行活化利用，传承和弘扬优秀历史文化"⟩
theorem rule_ee104240cedd_19 (e : Evidence) (cs : List Claim) :
    review check_ee104240cedd_19 e cs = .matchesText ↔ applies check_ee104240cedd_19 e cs :=
  matches_iff check_ee104240cedd_19 e cs
example : tests check_ee104240cedd_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第二十一条（节选）　支持对老旧厂房进行改造利用，发展创新创意产业。
政策表述与事项
-/
def check_ee104240cedd_21 : Rule := ⟨"", [.support], .none, "对老旧厂房进行改造利用，发展创新创意产业"⟩
theorem rule_ee104240cedd_21 (e : Evidence) (cs : List Claim) :
    review check_ee104240cedd_21 e cs = .matchesText ↔ applies check_ee104240cedd_21 e cs :=
  matches_iff check_ee104240cedd_21 e cs
example : tests check_ee104240cedd_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第二十六条（节选）　鼓励物业权利人实施自主更新，依法合理利用土地，改善工作和生活环境，推动存量资源提质增效、城市功能提升。
政策表述与事项
-/
def check_ee104240cedd_26 : Rule := ⟨"", [.encourage], .none, "物业权利人实施自主更新，依法合理利用土地，改善工作和生活环境，推动存量资源提质增效、城市功能提升"⟩
theorem rule_ee104240cedd_26 (e : Evidence) (cs : List Claim) :
    review check_ee104240cedd_26 e cs = .matchesText ↔ applies check_ee104240cedd_26 e cs :=
  matches_iff check_ee104240cedd_26 e cs
example : tests check_ee104240cedd_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第三十九条（节选）　引导社会资本通过直接投资、间接投资、委托代建等多种方式参与更新改造、项目运营和物业管理等活动。
政策表述与事项
-/
def check_ee104240cedd_39 : Rule := ⟨"", [.guide], .none, "社会资本通过直接投资、间接投资、委托代建等多种方式参与更新改造、项目运营和物业管理等活动"⟩
theorem rule_ee104240cedd_39 (e : Evidence) (cs : List Claim) :
    review check_ee104240cedd_39 e cs = .matchesText ↔ applies check_ee104240cedd_39 e cs :=
  matches_iff check_ee104240cedd_39 e cs
example : tests check_ee104240cedd_39 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第四十条（节选）　鼓励依法通过发行地方政府债券、企业债券等方式，筹集城市更新所需资金。
政策表述与事项
-/
def check_ee104240cedd_40 : Rule := ⟨"", [.encourage], .none, "依法通过发行地方政府债券、企业债券等方式，筹集城市更新所需资金"⟩
theorem rule_ee104240cedd_40 (e : Evidence) (cs : List Claim) :
    review check_ee104240cedd_40 e cs = .matchesText ↔ applies check_ee104240cedd_40 e cs :=
  matches_iff check_ee104240cedd_40 e cs
example : tests check_ee104240cedd_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第七条（节选）　鼓励城市集中供热新技术、新工艺、新设备、新材料的研究、开发和应用，限制、改造分散供热燃煤锅炉，推广热、电、冷联供。
政策表述与事项
-/
def check_85792f03d51e_7 : Rule := ⟨"", [.encourage], .none, "城市集中供热新技术、新工艺、新设备、新材料的研究、开发和应用，限制、改造分散供热燃煤锅炉，推广热、电、冷联供"⟩
theorem rule_85792f03d51e_7 (e : Evidence) (cs : List Claim) :
    review check_85792f03d51e_7 e cs = .matchesText ↔ applies check_85792f03d51e_7 e cs :=
  matches_iff check_85792f03d51e_7 e cs
example : tests check_85792f03d51e_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第三十六条（节选）　鼓励引导企业、科研机构、行业组织等单位开放自有数据，推动公共数据与非公共数据融合应用。
政策表述与事项
-/
def check_bc4d8377eac5_36 : Rule := ⟨"", [.encourage, .guide], .none, "企业、科研机构、行业组织等单位开放自有数据，推动公共数据与非公共数据融合应用"⟩
theorem rule_bc4d8377eac5_36 (e : Evidence) (cs : List Claim) :
    review check_bc4d8377eac5_36 e cs = .matchesText ↔ applies check_bc4d8377eac5_36 e cs :=
  matches_iff check_bc4d8377eac5_36 e cs
example : tests check_bc4d8377eac5_36 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第四十九条（节选）　鼓励高等院校、科研机构和职业学校设置数字经济领域相关专业，推动校企合作培养人才；
政策表述与事项
-/
def check_bc4d8377eac5_49 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构和职业学校设置数字经济领域相关专业，推动校企合作培养人才"⟩
theorem rule_bc4d8377eac5_49 (e : Evidence) (cs : List Claim) :
    review check_bc4d8377eac5_49 e cs = .matchesText ↔ applies check_bc4d8377eac5_49 e cs :=
  matches_iff check_bc4d8377eac5_49 e cs
example : tests check_bc4d8377eac5_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第五十二条（节选）　鼓励数字经济相关产业领域的社会组织、行业协会商会加强行业服务，依法开展信息交流、企业合作、产业研究等活动。
政策表述与事项
-/
def check_bc4d8377eac5_52 : Rule := ⟨"", [.encourage], .none, "数字经济相关产业领域的社会组织、行业协会商会加强行业服务，依法开展信息交流、企业合作、产业研究等活动"⟩
theorem rule_bc4d8377eac5_52 (e : Evidence) (cs : List Claim) :
    review check_bc4d8377eac5_52 e cs = .matchesText ↔ applies check_bc4d8377eac5_52 e cs :=
  matches_iff check_bc4d8377eac5_52 e cs
example : tests check_bc4d8377eac5_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第十条（节选）　鼓励和支持扶贫济困、扶老救孤、助残优抚、助学赈灾、医疗救助等慈善公益活动，依法保护慈善活动参与者的合法权益。
政策表述与事项
-/
def check_4a785150e67e_10 : Rule := ⟨"", [.encourage, .support], .none, "扶贫济困、扶老救孤、助残优抚、助学赈灾、医疗救助等慈善公益活动，依法保护慈善活动参与者的合法权益"⟩
theorem rule_4a785150e67e_10 (e : Evidence) (cs : List Claim) :
    review check_4a785150e67e_10 e cs = .matchesText ↔ applies check_4a785150e67e_10 e cs :=
  matches_iff check_4a785150e67e_10 e cs
example : tests check_4a785150e67e_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第十二条（节选）　鼓励和支持公民采取适当的、与自身能力相适应的方式实施见义勇为行为。
政策表述与事项
-/
def check_4a785150e67e_12 : Rule := ⟨"", [.encourage, .support], .none, "公民采取适当的、与自身能力相适应的方式实施见义勇为行为"⟩
theorem rule_4a785150e67e_12 (e : Evidence) (cs : List Claim) :
    review check_4a785150e67e_12 e cs = .matchesText ↔ applies check_4a785150e67e_12 e cs :=
  matches_iff check_4a785150e67e_12 e cs
example : tests check_4a785150e67e_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第十五条（节选）　鼓励有关单位在招聘时，同等条件下优先录用、聘用道德模范、见义勇为人员、优秀志愿者等先进人物。
政策表述与事项
-/
def check_4a785150e67e_15 : Rule := ⟨"", [.encourage], .none, "有关单位在招聘时，同等条件下优先录用、聘用道德模范、见义勇为人员、优秀志愿者等先进人物"⟩
theorem rule_4a785150e67e_15 (e : Evidence) (cs : List Claim) :
    review check_4a785150e67e_15 e cs = .matchesText ↔ applies check_4a785150e67e_15 e cs :=
  matches_iff check_4a785150e67e_15 e cs
example : tests check_4a785150e67e_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第十六条（节选）　鼓励和支持国家机关、企事业单位和社会组织利用本单位场所、设施设立学雷锋志愿服务站、公益阅读点、爱心服务点，为环卫工人和其他需要帮助的人员提供饮用水、加热饭菜、遮风避雨、看书读报等便利服务。
政策表述与事项
-/
def check_4a785150e67e_16 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企事业单位和社会组织利用本单位场所、设施设立学雷锋志愿服务站、公益阅读点、爱心服务点，为环卫工人和其他需要帮助的人员提供饮用水、加热饭菜、遮风避雨、看书读报等便利服务"⟩
theorem rule_4a785150e67e_16 (e : Evidence) (cs : List Claim) :
    review check_4a785150e67e_16 e cs = .matchesText ↔ applies check_4a785150e67e_16 e cs :=
  matches_iff check_4a785150e67e_16 e cs
example : tests check_4a785150e67e_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第十七条（节选）　鼓励机场、车站、商场、医疗卫生机构等公共场所配备独立的母婴室，并为老年人、残疾人、儿童等特殊群体配建更为安全便利的通行、卫生设施。
政策表述与事项
-/
def check_4a785150e67e_17 : Rule := ⟨"", [.encourage], .none, "机场、车站、商场、医疗卫生机构等公共场所配备独立的母婴室，并为老年人、残疾人、儿童等特殊群体配建更为安全便利的通行、卫生设施"⟩
theorem rule_4a785150e67e_17 (e : Evidence) (cs : List Claim) :
    review check_4a785150e67e_17 e cs = .matchesText ↔ applies check_4a785150e67e_17 e cs :=
  matches_iff check_4a785150e67e_17 e cs
example : tests check_4a785150e67e_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第十七条（节选）　支持黄河主题影视制作、文化会展、演艺娱乐等活动，加强黄河文化旅游产品创意研发。
政策表述与事项
-/
def check_ea6bed7598ef_17 : Rule := ⟨"", [.support], .none, "黄河主题影视制作、文化会展、演艺娱乐等活动，加强黄河文化旅游产品创意研发"⟩
theorem rule_ea6bed7598ef_17 (e : Evidence) (cs : List Claim) :
    review check_ea6bed7598ef_17 e cs = .matchesText ↔ applies check_ea6bed7598ef_17 e cs :=
  matches_iff check_ea6bed7598ef_17 e cs
example : tests check_ea6bed7598ef_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第二十六条（节选）　鼓励在符合生态环境保护要求和相关规划的前提下，依法利用荒山、荒地、荒坡、荒滩、废弃矿山、荒废厂区等进行旅游项目开发。
政策表述与事项
-/
def check_ea6bed7598ef_26 : Rule := ⟨"", [.encourage], .none, "在符合生态环境保护要求和相关规划的前提下，依法利用荒山、荒地、荒坡、荒滩、废弃矿山、荒废厂区等进行旅游项目开发"⟩
theorem rule_ea6bed7598ef_26 (e : Evidence) (cs : List Claim) :
    review check_ea6bed7598ef_26 e cs = .matchesText ↔ applies check_ea6bed7598ef_26 e cs :=
  matches_iff check_ea6bed7598ef_26 e cs
example : tests check_ea6bed7598ef_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第三十五条（节选）　鼓励和支持利用工业遗产、工业博物馆、现代工厂等工业文化特色资源，开发工业文化认知和体验、工业科普等旅游项目和产品。
政策表述与事项
-/
def check_ea6bed7598ef_35 : Rule := ⟨"", [.encourage, .support], .none, "利用工业遗产、工业博物馆、现代工厂等工业文化特色资源，开发工业文化认知和体验、工业科普等旅游项目和产品"⟩
theorem rule_ea6bed7598ef_35 (e : Evidence) (cs : List Claim) :
    review check_ea6bed7598ef_35 e cs = .matchesText ↔ applies check_ea6bed7598ef_35 e cs :=
  matches_iff check_ea6bed7598ef_35 e cs
example : tests check_ea6bed7598ef_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第三十六条（节选）　鼓励和支持建设星级饭店以及其他主题、类型的高品质旅游饭店，推进智慧饭店、绿色饭店建设，满足旅游市场多样化需求。
政策表述与事项
-/
def check_ea6bed7598ef_36 : Rule := ⟨"", [.encourage, .support], .none, "建设星级饭店以及其他主题、类型的高品质旅游饭店，推进智慧饭店、绿色饭店建设，满足旅游市场多样化需求"⟩
theorem rule_ea6bed7598ef_36 (e : Evidence) (cs : List Claim) :
    review check_ea6bed7598ef_36 e cs = .matchesText ↔ applies check_ea6bed7598ef_36 e cs :=
  matches_iff check_ea6bed7598ef_36 e cs
example : tests check_ea6bed7598ef_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第四十一条（节选）　鼓励和支持利用医疗康养资源、温泉资源、生态资源和中医药资源，依法开发健康管理、银发旅游、休闲养生等特色项目和产品，推动医养健康与旅游融合发展。
政策表述与事项
-/
def check_ea6bed7598ef_41 : Rule := ⟨"", [.encourage, .support], .none, "利用医疗康养资源、温泉资源、生态资源和中医药资源，依法开发健康管理、银发旅游、休闲养生等特色项目和产品，推动医养健康与旅游融合发展"⟩
theorem rule_ea6bed7598ef_41 (e : Evidence) (cs : List Claim) :
    review check_ea6bed7598ef_41 e cs = .matchesText ↔ applies check_ea6bed7598ef_41 e cs :=
  matches_iff check_ea6bed7598ef_41 e cs
example : tests check_ea6bed7598ef_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第五十三条（节选）　支持市场主体参与政府采购和服务外包，按照有关规定接受国家机关、企业事业单位和社会团体的委托，为有关公务活动、商务活动提供交通、住宿、餐饮、会议、展览等服务。
政策表述与事项
-/
def check_ea6bed7598ef_53 : Rule := ⟨"", [.support], .none, "市场主体参与政府采购和服务外包，按照有关规定接受国家机关、企业事业单位和社会团体的委托，为有关公务活动、商务活动提供交通、住宿、餐饮、会议、展览等服务"⟩
theorem rule_ea6bed7598ef_53 (e : Evidence) (cs : List Claim) :
    review check_ea6bed7598ef_53 e cs = .matchesText ↔ applies check_ea6bed7598ef_53 e cs :=
  matches_iff check_ea6bed7598ef_53 e cs
example : tests check_ea6bed7598ef_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第八条（节选）　鼓励支持气象灾害防御科学技术研究，推广采用先进科学技术，加强互联网、云计算、大数据、人工智能等现代技术手段的应用，提高气象灾害防御水平。
政策表述与事项
-/
def check_556720ee47d8_8 : Rule := ⟨"", [.encourage, .support], .none, "气象灾害防御科学技术研究，推广采用先进科学技术，加强互联网、云计算、大数据、人工智能等现代技术手段的应用，提高气象灾害防御水平"⟩
theorem rule_556720ee47d8_8 (e : Evidence) (cs : List Claim) :
    review check_556720ee47d8_8 e cs = .matchesText ↔ applies check_556720ee47d8_8 e cs :=
  matches_iff check_556720ee47d8_8 e cs
example : tests check_556720ee47d8_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第六条（节选）　鼓励、支持燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品，扩大燃气在生产、生活中的应用领域。
政策表述与事项
-/
def check_828f9557fba9_6 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品，扩大燃气在生产、生活中的应用领域"⟩
theorem rule_828f9557fba9_6 (e : Evidence) (cs : List Claim) :
    review check_828f9557fba9_6 e cs = .matchesText ↔ applies check_828f9557fba9_6 e cs :=
  matches_iff check_828f9557fba9_6 e cs
example : tests check_828f9557fba9_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第十六条（节选）　倡导家庭和个人减少使用一次性生活用品。
政策表述与事项
-/
def check_5792722dfe78_16 : Rule := ⟨"", [.advocate], .none, "家庭和个人减少使用一次性生活用品"⟩
theorem rule_5792722dfe78_16 (e : Evidence) (cs : List Claim) :
    review check_5792722dfe78_16 e cs = .matchesText ↔ applies check_5792722dfe78_16 e cs :=
  matches_iff check_5792722dfe78_16 e cs
example : tests check_5792722dfe78_16 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第二十三条（节选）　鼓励管理责任人设置智能化收集容器，方便市民分类投放生活垃圾。
政策表述与事项
-/
def check_5792722dfe78_23 : Rule := ⟨"", [.encourage], .none, "管理责任人设置智能化收集容器，方便市民分类投放生活垃圾"⟩
theorem rule_5792722dfe78_23 (e : Evidence) (cs : List Claim) :
    review check_5792722dfe78_23 e cs = .matchesText ↔ applies check_5792722dfe78_23 e cs :=
  matches_iff check_5792722dfe78_23 e cs
example : tests check_5792722dfe78_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第三十五条（节选）　鼓励厨余垃圾处置单位优化处理工艺，提高非厨余垃圾自动识别、分拣效率，提升处置能力和综合利用水平。
政策表述与事项
-/
def check_5792722dfe78_35 : Rule := ⟨"", [.encourage], .none, "厨余垃圾处置单位优化处理工艺，提高非厨余垃圾自动识别、分拣效率，提升处置能力和综合利用水平"⟩
theorem rule_5792722dfe78_35 (e : Evidence) (cs : List Claim) :
    review check_5792722dfe78_35 e cs = .matchesText ↔ applies check_5792722dfe78_35 e cs :=
  matches_iff check_5792722dfe78_35 e cs
example : tests check_5792722dfe78_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第四十七条（节选）　鼓励和支持生活垃圾分类相关的科技创新，推动新技术、新工艺的引进、研发与应用。
政策表述与事项
-/
def check_5792722dfe78_47 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾分类相关的科技创新，推动新技术、新工艺的引进、研发与应用"⟩
theorem rule_5792722dfe78_47 (e : Evidence) (cs : List Claim) :
    review check_5792722dfe78_47 e cs = .matchesText ↔ applies check_5792722dfe78_47 e cs :=
  matches_iff check_5792722dfe78_47 e cs
example : tests check_5792722dfe78_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第七条（节选）　鼓励国内外的经济组织和个人依法投资电厂和电力设施建设，其投资权益受法律保护。
政策表述与事项
-/
def check_65a54c721f6f_7 : Rule := ⟨"", [.encourage], .none, "国内外的经济组织和个人依法投资电厂和电力设施建设，其投资权益受法律保护"⟩
theorem rule_65a54c721f6f_7 (e : Evidence) (cs : List Claim) :
    review check_65a54c721f6f_7 e cs = .matchesText ↔ applies check_65a54c721f6f_7 e cs :=
  matches_iff check_65a54c721f6f_7 e cs
example : tests check_65a54c721f6f_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第三十一条（节选）　鼓励有条件的地区和单位设立见义勇为奖励基金，奖励同违法犯罪行为作斗争的公民。
政策表述与资格
-/
def check_fae13ab59e26_31 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区和单位设立见义勇为奖励基金，奖励同违法犯罪行为作斗争的公民"⟩
theorem rule_fae13ab59e26_31 (e : Evidence) (cs : List Claim) :
    review check_fae13ab59e26_31 e cs = .matchesText ↔ applies check_fae13ab59e26_31 e cs :=
  matches_iff check_fae13ab59e26_31 e cs
example : tests check_fae13ab59e26_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第五条（节选）　鼓励国（境）内外的组织和个人来本市投资、捐资，进行科学研究和技术开发，其合法权益受法律保护。
政策表述与事项
-/
def check_a73b39daba73_5 : Rule := ⟨"", [.encourage], .none, "国（境）内外的组织和个人来本市投资、捐资，进行科学研究和技术开发，其合法权益受法律保护"⟩
theorem rule_a73b39daba73_5 (e : Evidence) (cs : List Claim) :
    review check_a73b39daba73_5 e cs = .matchesText ↔ applies check_a73b39daba73_5 e cs :=
  matches_iff check_a73b39daba73_5 e cs
example : tests check_a73b39daba73_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第十六条（节选）　鼓励研究开发机构和科学技术工作者同国内外的组织和个人进行科学技术交流与合作，设立联合科技开发机构，创办科技企业。
政策表述与事项
-/
def check_a73b39daba73_16 : Rule := ⟨"", [.encourage], .none, "研究开发机构和科学技术工作者同国内外的组织和个人进行科学技术交流与合作，设立联合科技开发机构，创办科技企业"⟩
theorem rule_a73b39daba73_16 (e : Evidence) (cs : List Claim) :
    review check_a73b39daba73_16 e cs = .matchesText ↔ applies check_a73b39daba73_16 e cs :=
  matches_iff check_a73b39daba73_16 e cs
example : tests check_a73b39daba73_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第十八条（节选）　鼓励村民将个人所有的历代各种史志、圣旨、诏书、嘉奖令、家史、家（族）谱及国家领导人、著名人物的手迹、手稿、信札、日记、照片等档案资料，向有关档案馆、室捐赠或寄存。
政策表述与事项
-/
def check_3e43724c290b_18 : Rule := ⟨"", [.encourage], .none, "村民将个人所有的历代各种史志、圣旨、诏书、嘉奖令、家史、家（族）谱及国家领导人、著名人物的手迹、手稿、信札、日记、照片等档案资料，向有关档案馆、室捐赠或寄存"⟩
theorem rule_3e43724c290b_18 (e : Evidence) (cs : List Claim) :
    review check_3e43724c290b_18 e cs = .matchesText ↔ applies check_3e43724c290b_18 e cs :=
  matches_iff check_3e43724c290b_18 e cs
example : tests check_3e43724c290b_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第二十条（节选）　鼓励具备急救能力的公民在院前医疗急救人员到达前，按照急救操作规范对需要急救的患者实施紧急现场救助。
政策表述与事项
-/
def check_cbf5d8cc7190_20 : Rule := ⟨"", [.encourage], .none, "具备急救能力的公民在院前医疗急救人员到达前，按照急救操作规范对需要急救的患者实施紧急现场救助"⟩
theorem rule_cbf5d8cc7190_20 (e : Evidence) (cs : List Claim) :
    review check_cbf5d8cc7190_20 e cs = .matchesText ↔ applies check_cbf5d8cc7190_20 e cs :=
  matches_iff check_cbf5d8cc7190_20 e cs
example : tests check_cbf5d8cc7190_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第十九条（节选）　鼓励金融机构开展节水贷业务，探索开展节水项目小额贷款贴息试点。
政策表述与事项
-/
def check_52433873a7c3_19 : Rule := ⟨"", [.encourage], .none, "金融机构开展节水贷业务，探索开展节水项目小额贷款贴息试点"⟩
theorem rule_52433873a7c3_19 (e : Evidence) (cs : List Claim) :
    review check_52433873a7c3_19 e cs = .matchesText ↔ applies check_52433873a7c3_19 e cs :=
  matches_iff check_52433873a7c3_19 e cs
example : tests check_52433873a7c3_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第二十条（节选）　鼓励高新区的企业和科研机构，进行国际经济、技术、人才的交流与合作。
政策表述与事项
-/
def check_83f3af86cb9d_20 : Rule := ⟨"", [.encourage], .none, "高新区的企业和科研机构，进行国际经济、技术、人才的交流与合作"⟩
theorem rule_83f3af86cb9d_20 (e : Evidence) (cs : List Claim) :
    review check_83f3af86cb9d_20 e cs = .matchesText ↔ applies check_83f3af86cb9d_20 e cs :=
  matches_iff check_83f3af86cb9d_20 e cs
example : tests check_83f3af86cb9d_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第四十一条（节选）　鼓励企业、高等学校、科研机构以及其他组织和个人，在高新区兴办大学科技园、创业园、创业服务中心以及其他形式的综合孵化器或者专业孵化器，为在孵企业提供创业服务。
政策表述与事项
-/
def check_83f3af86cb9d_41 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研机构以及其他组织和个人，在高新区兴办大学科技园、创业园、创业服务中心以及其他形式的综合孵化器或者专业孵化器，为在孵企业提供创业服务"⟩
theorem rule_83f3af86cb9d_41 (e : Evidence) (cs : List Claim) :
    review check_83f3af86cb9d_41 e cs = .matchesText ↔ applies check_83f3af86cb9d_41 e cs :=
  matches_iff check_83f3af86cb9d_41 e cs
example : tests check_83f3af86cb9d_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
