import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文
第二十八条　在净月潭风景区内禁止下列行为：
（一）乱扔瓜果皮核、食品包装物和其他杂物，随地便溺；
（二）在景物或者设施上刻划、涂污，张贴物品；
（三）携带犬类等可能威胁他人人身安全的动物；
（四）在非指定区域露营过夜；
（五）在非指定区域骑自行车，使用轮滑、滑板；
（六）进入非开放区域；
（七）超标准排放噪声；
（八）破坏围栏、雪雕、冰雕，擅自进入冰面；
（九）野浴、垂钓或者破坏水生植物，跨越护栏涉水、取水；
（十）向水域内排放污水、倾倒垃圾；
（十一）取土，采摘果实、采药；
（十二）攀爬、折损树木以及在树木上栓挂物品；
（十三）携带火种，吸烟、野炊、烧纸钱、烧荒、燃放烟花爆竹；
（十四）开垦、圈占林地、修坟立碑；
（十五）砍伐、放牧、狩猎、捕捞、挖沙；
（十六）其他破坏净月潭风景区环境、设施，影响净月潭风景区秩序的行为。
分项禁止 · 「在净月潭风景区内禁止下列行为：」
-/
def check_af72032b615f_28 := review .prohibition 16
theorem rule_af72032b615f_28 (xs : List Item) :
    check_af72032b615f_28 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_af72032b615f_28 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_af72032b615f_28 (List.replicate 16 .no) = .clear := by decide
example : check_af72032b615f_28 (List.replicate 16 .unknown) = .pending := by decide
example : check_af72032b615f_28 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文
第二十一条　请求市专利管理部门调解和处理专利纠纷的，应当符合下列条件：
（一）请求人是专利权人或者利害关系人；
（二）有明确的被请求人和具体的请求事项、事实、理由；
（三）当事人均未向人民法院起诉；
（四）属于市专利管理部门管辖范围的事项。
请求市专利管理部门调解和处理专利纠纷，请求人应当递交请求书和相应证据。
分项义务 · 「请求市专利管理部门调解和处理专利纠纷的，应当符合下列条件：」
-/
def check_d78400280e99_21 := review .obligation 4
theorem rule_d78400280e99_21 (xs : List Item) :
    check_d78400280e99_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d78400280e99_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d78400280e99_21 (List.replicate 4 .yes) = .clear := by decide
example : check_d78400280e99_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_d78400280e99_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文
第二条　本市行政区域内人才引进、培养、留住、用好、服务、保障等相关工作，适用本条例。
本条例所称人才，是指具有一定的专业知识或者专门技能，进行创造性劳动并对社会作出贡献，能力和素质较高的劳动者。
地域和事项 · 「本市行政区域内人才引进、培养、留住、用好、服务、保障等相关工作，适用本条例。」
-/
def domain_fd0676113048_2 : Domain := ⟨"吉林省", "长春市", "人才引进、培养、留住、用好、服务、保障等相关工作", false⟩
def check_fd0676113048_2 := route domain_fd0676113048_2
theorem rule_fd0676113048_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fd0676113048_2 p c fact other = .included ↔ territory domain_fd0676113048_2 p c ∧
    fact domain_fd0676113048_2.subject = .yes ∧ (domain_fd0676113048_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fd0676113048_2 p c fact other
example : check_fd0676113048_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_fd0676113048_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fd0676113048_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
本条例所称营商环境，是指企业等经营主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_45549668c7df_2 : Domain := ⟨"吉林省", "长春市", "优化营商环境工作", false⟩
def check_45549668c7df_2 := route domain_45549668c7df_2
theorem rule_45549668c7df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_45549668c7df_2 p c fact other = .included ↔ territory domain_45549668c7df_2 p c ∧
    fact domain_45549668c7df_2.subject = .yes ∧ (domain_45549668c7df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_45549668c7df_2 p c fact other
example : check_45549668c7df_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_45549668c7df_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_45549668c7df_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文
第四十八条　商业银行等金融机构应当依法开展金融服务，规范收费行为，接受社会监督，不得实施下列行为：
（一）未按规定向社会公开开设企业账户的服务标准、资费标准和办理时限；
（二）向经营主体违规收取服务费用；
（三）在授信中对民营企业和中小微企业设置歧视性规定或者限制性条件；
（四）设置其他不合理的限制条件。
分项禁止 · 「商业银行等金融机构应当依法开展金融服务，规范收费行为，接受社会监督，不得实施下列行为：」
-/
def check_45549668c7df_48 := review .prohibition 4
theorem rule_45549668c7df_48 (xs : List Item) :
    check_45549668c7df_48 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_45549668c7df_48 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_45549668c7df_48 (List.replicate 4 .no) = .clear := by decide
example : check_45549668c7df_48 (List.replicate 4 .unknown) = .pending := by decide
example : check_45549668c7df_48 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第二条　本市行政区域内住房公积金的缴存、提取、使用、管理和监督，适用本条例。
地域和事项 · 「本市行政区域内住房公积金的缴存、提取、使用、管理和监督，适用本条例。」
-/
def domain_d5befb561a8b_2 : Domain := ⟨"吉林省", "长春市", "住房公积金的缴存、提取、使用、管理和监督", false⟩
def check_d5befb561a8b_2 := route domain_d5befb561a8b_2
theorem rule_d5befb561a8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5befb561a8b_2 p c fact other = .included ↔ territory domain_d5befb561a8b_2 p c ∧
    fact domain_d5befb561a8b_2.subject = .yes ∧ (domain_d5befb561a8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5befb561a8b_2 p c fact other
example : check_d5befb561a8b_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_d5befb561a8b_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5befb561a8b_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第八条　市住房公积金管理中心是住房公积金的管理运作机构，履行下列职责：
（一）编制、执行住房公积金的归集、使用计划；
（二）编制住房公积金归集、使用计划执行情况的报告；
（三）负责办理住房公积金的缴存登记、变更登记、注销登记和公积金账户的启封、封存；
（四）负责记载职工住房公积金的缴存、提取、使用等情况；
（五）审批住房公积金的提取、使用；
（六）受理单位提高、降低住房公积金缴存比例或者缓缴住房公积金的申请；
（七）负责住房公积金的核算；
（八）负责住房公积金的保值和归还；
（九）承办住房公积金管理委员会决定的其他事项。
市住房公积金管理中心可以设立分支机构，实行统一管理、统一核算。
分项义务 · 「市住房公积金管理中心是住房公积金的管理运作机构，履行下列职责：」
-/
def check_d5befb561a8b_8 := review .obligation 9
theorem rule_d5befb561a8b_8 (xs : List Item) :
    check_d5befb561a8b_8 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_d5befb561a8b_8 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_d5befb561a8b_8 (List.replicate 9 .yes) = .clear := by decide
example : check_d5befb561a8b_8 (List.replicate 9 .unknown) = .pending := by decide
example : check_d5befb561a8b_8 (List.replicate 8 .no) = .wrongCount := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第二十四条　职工有下列情形之一的，可以提取职工住房公积金账户内的存储余额：
（一）购买、建造、翻建、大修自住住房的；
（二）离休、退休的；
（三）完全丧失劳动能力，并与单位终止劳动关系的；
（四）出境定居的；
（五）偿还购房贷款本息的；
（六）按照规定期限连续足额缴存住房公积金，本人及配偶在缴存地无自有住房且租赁住房的；
（七）按照国家有关规定可以提取住房公积金的其他情形。
依照前款第二项至四项规定提取职工住房公积金的，应当同时注销职工住房公积金账户。
职工死亡或者被宣告死亡的，职工的继承人、受遗赠人可以提取职工住房公积金账户内的存储余额；无继承人也无受遗赠人的，职工住房公积金账户内的存储余额纳入住房公积金的增值收益。
列举情形之一 · 「职工有下列情形之一的，可以提取职工住房公积金账户内的存储余额：」
-/
def check_d5befb561a8b_24 := review .alternative 7
theorem rule_d5befb561a8b_24 (xs : List Item) :
    check_d5befb561a8b_24 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_d5befb561a8b_24 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_d5befb561a8b_24 (List.replicate 7 .no) = .clear := by decide
example : check_d5befb561a8b_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_d5befb561a8b_24 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文
第二条　本市行政区域内供水用水及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内供水用水及其相关管理活动，适用本条例。」
-/
def domain_7b8391d0e3f8_2 : Domain := ⟨"吉林省", "长春市", "供水用水及其相关管理活动", false⟩
def check_7b8391d0e3f8_2 := route domain_7b8391d0e3f8_2
theorem rule_7b8391d0e3f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7b8391d0e3f8_2 p c fact other = .included ↔ territory domain_7b8391d0e3f8_2 p c ∧
    fact domain_7b8391d0e3f8_2.subject = .yes ∧ (domain_7b8391d0e3f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7b8391d0e3f8_2 p c fact other
example : check_7b8391d0e3f8_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_7b8391d0e3f8_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7b8391d0e3f8_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文
第二十条　任何单位和个人不得实施下列行为：
（一）在深井泵站外围二十米内、二次供水贮水箱（池）上堆放物品或者修建与供水生产无关的建筑物、构筑物；
（二）向引水渠道内排放污染物；
（三）在露天沉淀池外三十米内设置生活居住区，修建畜禽饲养场、渗水厕所、渗水坑，堆（排）放、储存固体废弃物或者其他污染物，铺设排污渠道；
（四）在引水渠道沿岸防护范围内放牧、挖沙、取土，堆（排）放、储存固体废弃物或者其他污染物，设立有害化学品仓库，施用持久性或者剧毒农药；
（五）在饮用水一级保护区内从事网箱养殖、家畜家禽养殖、旅游、游泳、垂钓、放牧、开矿、采砂或者其他可能污染饮用水水体的活动；
（六）在输水管线两侧五米内或者在配水管线及其他供水设施周围三米内擅自打桩、挖掘，堆放物品，修建建筑物、构筑物等可能损坏供水设施的行为；
（七）在城市公共供水过河管道两侧三十米内挖沙、取土；
（八）在贮水设施内洗涤或者扔杂物；
（九）其他危害或者损坏城市供水设施、污染水质及影响供水管理的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_7b8391d0e3f8_20 := review .prohibition 9
theorem rule_7b8391d0e3f8_20 (xs : List Item) :
    check_7b8391d0e3f8_20 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_7b8391d0e3f8_20 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_7b8391d0e3f8_20 (List.replicate 9 .no) = .clear := by decide
example : check_7b8391d0e3f8_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_7b8391d0e3f8_20 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文
第二条　本市行政区域内促进中小企业发展工作，适用本条例。
本条例所称中小企业，是指依法设立的，人员数量较少、经营规模相对较小的，符合国家划分标准的中型企业、小型企业和微型企业。
地域和事项 · 「本市行政区域内促进中小企业发展工作，适用本条例。」
-/
def domain_4fb0b796d6ac_2 : Domain := ⟨"吉林省", "长春市", "促进中小企业发展工作", false⟩
def check_4fb0b796d6ac_2 := route domain_4fb0b796d6ac_2
theorem rule_4fb0b796d6ac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4fb0b796d6ac_2 p c fact other = .included ↔ territory domain_4fb0b796d6ac_2 p c ∧
    fact domain_4fb0b796d6ac_2.subject = .yes ∧ (domain_4fb0b796d6ac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4fb0b796d6ac_2 p c fact other
example : check_4fb0b796d6ac_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_4fb0b796d6ac_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4fb0b796d6ac_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文
第十条　保护老年人受赡养扶助的权利。赡养人对被其赡养的老年人必须履行下列义务：
（一）保证老年人的基本生活不低于赡养人家庭的平均生活水平；
（二）与老年人共同生活的赡养人，应承担老年人自己无力承担的家庭劳务；与老年人分居的赡养人，如本人承担上述家庭劳务确有困难，应委托他人承担；
（三）对缺乏或者丧失劳动能力的农村老年人的口粮田，应当帮助耕种，收益归老年人；
（四）对患病或者生活自理有困难的老年人，应当负责治疗、照料；
（五）不得强迫老年人从事力所不及的劳动；
（六）不得以放弃继承权或者其他理由，拒绝赡养老年人。
分项义务 · 「赡养人对被其赡养的老年人必须履行下列义务：」
-/
def check_80470668d3a0_10 := review .obligation 6
theorem rule_80470668d3a0_10 (xs : List Item) :
    check_80470668d3a0_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_80470668d3a0_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_80470668d3a0_10 (List.replicate 6 .yes) = .clear := by decide
example : check_80470668d3a0_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_80470668d3a0_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文
第二条　本市行政区域内全民健身工作的规划、组织，以及服务于全民健身的公共体育设施和其他体育设施的建设、使用及管理，适用本条例。
地域和事项 · 「本市行政区域内全民健身工作的规划、组织，以及服务于全民健身的公共体育设施和其他体育设施的建设、使用及管理，适用本条例。」
-/
def domain_a12901c45cbf_2 : Domain := ⟨"吉林省", "长春市", "全民健身工作的规划、组织，以及服务于全民健身的公共体育设施和其他体育设施的建设、使用及管理", false⟩
def check_a12901c45cbf_2 := route domain_a12901c45cbf_2
theorem rule_a12901c45cbf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a12901c45cbf_2 p c fact other = .included ↔ territory domain_a12901c45cbf_2 p c ∧
    fact domain_a12901c45cbf_2.subject = .yes ∧ (domain_a12901c45cbf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a12901c45cbf_2 p c fact other
example : check_a12901c45cbf_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_a12901c45cbf_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a12901c45cbf_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文
第十八条　面向公众开放的体育设施，管理单位应当遵守下列规定：
（一）公布开放时间、服务项目和收费标准；
（二）依法制定管理和安全制度；
（三）健全服务规范；
（四）配备的设施、设备、器材符合国家规定的标准；
（五）在醒目位置标明设施的使用方法、注意事项以及危险提示。
分项义务 · 「面向公众开放的体育设施，管理单位应当遵守下列规定：」
-/
def check_a12901c45cbf_18 := review .obligation 5
theorem rule_a12901c45cbf_18 (xs : List Item) :
    check_a12901c45cbf_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a12901c45cbf_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a12901c45cbf_18 (List.replicate 5 .yes) = .clear := by decide
example : check_a12901c45cbf_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_a12901c45cbf_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
原文
第二条　本市行政区域内公共交通治安管理，适用本条例。
本条例所称公共交通治安管理，是指从事客运经营的公共交通工具和场站范围内的治安管理。
本条例所称公共交通工具是指公共汽电车、长途客车、城市轨道交通和出租汽车（包括巡游出租汽车、网络预约出租汽车）等。
本条例所称场站是指与公共交通工具相关的公共汽电车车站（站点）、汽车客运站和城市轨道交通车辆段、车站及线路等。
地域和事项 · 「本市行政区域内公共交通治安管理，适用本条例。」
-/
def domain_9f34d4ba9c4c_2 : Domain := ⟨"吉林省", "长春市", "公共交通治安管理", false⟩
def check_9f34d4ba9c4c_2 := route domain_9f34d4ba9c4c_2
theorem rule_9f34d4ba9c4c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f34d4ba9c4c_2 p c fact other = .included ↔ territory domain_9f34d4ba9c4c_2 p c ∧
    fact domain_9f34d4ba9c4c_2.subject = .yes ∧ (domain_9f34d4ba9c4c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f34d4ba9c4c_2 p c fact other
example : check_9f34d4ba9c4c_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_9f34d4ba9c4c_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f34d4ba9c4c_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
原文
第二十四条　公共交通从业人员应当遵守下列规定：
（一）服从治安管理，维护公共交通工具、场站治安秩序，保护乘客的人身、财产安全；
（二）参加治安安全防范知识和遵纪守法教育培训；
（三）发现违法犯罪行为，予以制止，并及时向公安机关报告；
（四）驾驶员在公共交通工具行驶过程中，不得违规操作或者擅离职守；
（五）不得利用公共交通工具、场站进行违法犯罪活动或者为违法犯罪活动提供便利条件。
分项义务 · 「公共交通从业人员应当遵守下列规定：」
-/
def check_9f34d4ba9c4c_24 := review .obligation 5
theorem rule_9f34d4ba9c4c_24 (xs : List Item) :
    check_9f34d4ba9c4c_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9f34d4ba9c4c_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9f34d4ba9c4c_24 (List.replicate 5 .yes) = .clear := by decide
example : check_9f34d4ba9c4c_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_9f34d4ba9c4c_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
原文
第二十六条　乘客应当遵守下列规定：
（一）托运、寄存物品时实行实名登记；
（二）进站、乘车时按要求接受安全检查；
（三）不得违法携带国家规定的危险物品或者其他禁止携带的物品进站、乘坐公共交通工具；
（四）在公共交通工具行驶过程中，不得抢夺方向盘、变速杆等驾驶操纵装置，不得殴打、拉拽、辱骂驾驶员，或者实施其他妨害安全驾驶的行为；
（五）不得抢占、霸占为老年人、残疾人、孕妇、携带婴幼儿乘客等设置的专座，以及恶意占座或者以其他方式扰乱公共交通工具内的秩序；
（六）不得实施性骚扰、猥亵或者偷拍、偷窥他人隐私等违法行为；
（七）不得乞讨、卖艺、售卖物品；
（八）精神病患者乘车时，应当有专人监护；
（九）在公共交通工具内发生纠纷应当依法协商解决，不得损毁、占用公共交通工具；
（十）法律、法规关于公共交通治安管理的其他规定。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_9f34d4ba9c4c_26 := review .obligation 10
theorem rule_9f34d4ba9c4c_26 (xs : List Item) :
    check_9f34d4ba9c4c_26 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_9f34d4ba9c4c_26 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_9f34d4ba9c4c_26 (List.replicate 10 .yes) = .clear := by decide
example : check_9f34d4ba9c4c_26 (List.replicate 10 .unknown) = .pending := by decide
example : check_9f34d4ba9c4c_26 (List.replicate 9 .no) = .wrongCount := by decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文
第十二条　新建、改建、扩建公园的规划设计，应当符合下列要求：
（一）公园设计符合设计规范；
（二）公园功能定位符合城市绿地系统规划；
（三）绿化用地面积、建筑物、构筑物占地面积与公园面积的比例符合相关设计规范；
（四）公园内基础设施的设置符合相关设计标准；
（五）公园周边具备与其游人流量相适应的交通集散条件。
分项义务 · 「新建、改建、扩建公园的规划设计，应当符合下列要求：」
-/
def check_5dd8178d2b35_12 := review .obligation 5
theorem rule_5dd8178d2b35_12 (xs : List Item) :
    check_5dd8178d2b35_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5dd8178d2b35_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5dd8178d2b35_12 (List.replicate 5 .yes) = .clear := by decide
example : check_5dd8178d2b35_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_5dd8178d2b35_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文
第二十三条　经批准在公园内从事商业经营活动的经营者，应当遵守下列规定：
（一）从业服务人员佩带服务标识，遵守服务规范，文明经商，礼貌待客；
（二）在指定的地点经营，不得流动叫卖商品；
（三）不得擅自扩大经营面积，搭建经营设施；
（四）商品的陈列、宣传不得影响景观和周围环境；
（五）其他有关法律、法规的规定。
分项义务 · 「经批准在公园内从事商业经营活动的经营者，应当遵守下列规定：」
-/
def check_5dd8178d2b35_23 := review .obligation 5
theorem rule_5dd8178d2b35_23 (xs : List Item) :
    check_5dd8178d2b35_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5dd8178d2b35_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5dd8178d2b35_23 (List.replicate 5 .yes) = .clear := by decide
example : check_5dd8178d2b35_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_5dd8178d2b35_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文
第二十四条　公园的安全管理应当符合下列要求：
（一）安全管理制度健全、完备；
（二）制定突发事件应急预案，并定期组织演练；
（三）按照有关要求配备消防和救护器材并定期保养、更新；
（四）设施设备经有关部门检验合格并定期检测、维修、保养；
（五）游乐、健身设施安全提示标识明显清晰；
（六）设施设备的操作人员需经培训并持证上岗；
（七）在可能发生危险的区域设置安全警示标识，配备视频监控设施；
（八）及时处理枯枝危树；
（九）定期养护湖泊堤坝；
（十）水上活动应当执行国家有关规定和标准；
（十一）冰上活动场地设置规范，安全防护措施完备；
（十二）按照公园容量标准控制游人流量。
分项义务 · 「公园的安全管理应当符合下列要求：」
-/
def check_5dd8178d2b35_24 := review .obligation 12
theorem rule_5dd8178d2b35_24 (xs : List Item) :
    check_5dd8178d2b35_24 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_5dd8178d2b35_24 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_5dd8178d2b35_24 (List.replicate 12 .yes) = .clear := by decide
example : check_5dd8178d2b35_24 (List.replicate 12 .unknown) = .pending := by decide
example : check_5dd8178d2b35_24 (List.replicate 11 .no) = .wrongCount := by decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文
第二十五条　公园园容应当符合下列要求：
（一）环境卫生清新、整洁；
（二）植物长势良好；
（三）建筑物、构筑物外观完好、美观；
（四）设施完备；
（五）水体达到景观用水标准，并保持一定水位；
（六）公共厕所布局合理，保持清洁；
（七）冬季冰雪清理及时，不得使用融雪剂，主要道路广场无残冰积雪。
分项义务 · 「公园园容应当符合下列要求：」
-/
def check_5dd8178d2b35_25 := review .obligation 7
theorem rule_5dd8178d2b35_25 (xs : List Item) :
    check_5dd8178d2b35_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5dd8178d2b35_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5dd8178d2b35_25 (List.replicate 7 .yes) = .clear := by decide
example : check_5dd8178d2b35_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_5dd8178d2b35_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文
第十四条　申请养犬登记，应当提供下列材料：
（一）养犬人身份证明；
（二）房产证明或者房屋租赁证明；
（三）犬只免疫证明；
（四）犬只正面、侧身彩色照片。
养犬人申请养犬登记的，应当填写依法文明养犬承诺书。
分项义务 · 「申请养犬登记，应当提供下列材料：」
-/
def check_f608e370159b_14 := review .obligation 4
theorem rule_f608e370159b_14 (xs : List Item) :
    check_f608e370159b_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f608e370159b_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f608e370159b_14 (List.replicate 4 .yes) = .clear := by decide
example : check_f608e370159b_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_f608e370159b_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文
第二十条　养犬重点管理区内养犬人携犬只出户的，应当遵守下列规定：
（一）给犬只佩戴电子犬牌，束犬绳，犬绳长度不得超过一点五米；
（二）由具有完全民事行为能力的人牵领；
（三）随身携带清洁用具，即时清除犬只粪便；
（四）在楼道、电梯及人员密集场所，应当采取贴身携带犬只或者收紧犬绳等近身约束犬只的安全措施；
（五）主动、及时避让行人；
（六）采取有效措施及时制止犬只持续吠叫、追咬等行为；
（七）法律、法规的其他规定。
分项义务 · 「养犬重点管理区内养犬人携犬只出户的，应当遵守下列规定：」
-/
def check_f608e370159b_20 := review .obligation 7
theorem rule_f608e370159b_20 (xs : List Item) :
    check_f608e370159b_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f608e370159b_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f608e370159b_20 (List.replicate 7 .yes) = .clear := by decide
example : check_f608e370159b_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_f608e370159b_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文
第二条　本条例适用于本市行政区域内养老服务及其监督管理等活动。
本条例所称养老服务，是指在家庭成员以及其他赡养人、扶养人承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文化娱乐、精神慰藉、紧急救援、安宁疗护等服务。
地域和事项 · 「本条例适用于本市行政区域内养老服务及其监督管理等活动。」
-/
def domain_1f7058b70cb9_2 : Domain := ⟨"吉林省", "长春市", "养老服务及其监督管理等活动", false⟩
def check_1f7058b70cb9_2 := route domain_1f7058b70cb9_2
theorem rule_1f7058b70cb9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f7058b70cb9_2 p c fact other = .included ↔ territory domain_1f7058b70cb9_2 p c ∧
    fact domain_1f7058b70cb9_2.subject = .yes ∧ (domain_1f7058b70cb9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f7058b70cb9_2 p c fact other
example : check_1f7058b70cb9_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_1f7058b70cb9_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f7058b70cb9_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第四十六条　实行牌证管理的农业机械驾驶人员有下列行为之一的，由农业机械安全监理机构给予警告，责令改正，并处以五十元罚款：
（一）驾驶无号牌、无行驶证的实行牌证管理的农业机械的；
（二）驾驶证未经审验的；
（三）驾驶未经检验或者检验不合格的实行牌证管理的农业机械的；
（四）违反安全操作规程的；
（五）上道路行驶的实行牌证管理的农业机械挂车未喷涂放大牌号或者未安装灯光显示装置的；
（六）使用转借的实行牌证管理的农业机械登记证书、号牌、行驶证、驾驶证的。
对驾驶无号牌、无行驶证实行牌证管理的农业机械的，农业机械安全监理机构可以就地暂扣该农业机械，待查验证件或者补办相应手续后准予放行。
列举情形之一 · 「实行牌证管理的农业机械驾驶人员有下列行为之一的，由农业机械安全监理机构给予警告，责令改正，并处以五十元罚款：」
-/
def check_9a302beea501_46 := review .alternative 6
theorem rule_9a302beea501_46 (xs : List Item) :
    check_9a302beea501_46 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_9a302beea501_46 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_9a302beea501_46 (List.replicate 6 .no) = .clear := by decide
example : check_9a302beea501_46 (List.replicate 6 .unknown) = .pending := by decide
example : check_9a302beea501_46 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文
第二十四条　用水户应当履行下列义务：
（一）按时足额缴纳水费；
（二）不得擅自改变用水性质；
（三）不得擅自改装、迁移、拆除结算水表之前的供水设施设备；
（四）不得盗用或者擅自向其他单位和个人转供水；
（五）变更或者终止用水的，应当到供水单位办理相关手续；
（六）保证计量设施的正常使用，负责户内供水设施设备管护工作，防止漏水、冻管、爆管等情况发生；
（七）承担新增集中供水工程的入户管网部分所需费用；
（八）法律、法规规定的其他义务。
分项义务 · 「用水户应当履行下列义务：」
-/
def check_6c3174938729_24 := review .obligation 8
theorem rule_6c3174938729_24 (xs : List Item) :
    check_6c3174938729_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6c3174938729_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6c3174938729_24 (List.replicate 8 .yes) = .clear := by decide
example : check_6c3174938729_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_6c3174938729_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文
第二条　本市行政区域内农村环境治理及其有关管理活动，适用本条例。
本条例所称农村环境治理是指以农村垃圾治理、污水治理、厕所改造、农业废弃物处理和利用及村容村貌提升为主要内容，对农村人居环境进行规划、建设、治理、管护和监督的活动。
地域和事项 · 「本市行政区域内农村环境治理及其有关管理活动，适用本条例。」
-/
def domain_b66879de6dcf_2 : Domain := ⟨"吉林省", "长春市", "农村环境治理及其有关管理活动", false⟩
def check_b66879de6dcf_2 := route domain_b66879de6dcf_2
theorem rule_b66879de6dcf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b66879de6dcf_2 p c fact other = .included ↔ territory domain_b66879de6dcf_2 p c ∧
    fact domain_b66879de6dcf_2.subject = .yes ∧ (domain_b66879de6dcf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b66879de6dcf_2 p c fact other
example : check_b66879de6dcf_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_b66879de6dcf_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b66879de6dcf_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文
第二十五条　农村生活垃圾的运输应当遵守下列规定：
（一）定期清运；
（二）对已经分类的生活垃圾分装运输；
（三）采取密闭等措施防止运输过程中丢弃、扬撒、遗漏垃圾以及滴漏污水；
（四）及时清理作业场地，保持生活垃圾中转站、生活垃圾收集转运场所及其周边环境干净整洁；
（五）其他法律、法规的有关规定。
分项义务 · 「农村生活垃圾的运输应当遵守下列规定：」
-/
def check_b66879de6dcf_25 := review .obligation 5
theorem rule_b66879de6dcf_25 (xs : List Item) :
    check_b66879de6dcf_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b66879de6dcf_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b66879de6dcf_25 (List.replicate 5 .yes) = .clear := by decide
example : check_b66879de6dcf_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_b66879de6dcf_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文
第三十六条　任何单位和个人都应当自觉维护水源清洁，不得实施下列行为：
（一）向河道、湖泊、湿地、水库、沟渠等水体排放粪便、污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物；
（二）向公共场所、村庄街道倾倒生活污水；
（三）损毁污水管网或者处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物；
（四）其他影响水源清洁的行为。
分项禁止 · 「任何单位和个人都应当自觉维护水源清洁，不得实施下列行为：」
-/
def check_b66879de6dcf_36 := review .prohibition 4
theorem rule_b66879de6dcf_36 (xs : List Item) :
    check_b66879de6dcf_36 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_b66879de6dcf_36 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_b66879de6dcf_36 (List.replicate 4 .no) = .clear := by decide
example : check_b66879de6dcf_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_b66879de6dcf_36 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文
第二条　本市行政区域内从事动物诊疗活动的机构，适用本条例。
地域和事项 · 「本市行政区域内从事动物诊疗活动的机构，适用本条例。」
-/
def domain_05eda03d566b_2 : Domain := ⟨"吉林省", "长春市", "从事动物诊疗活动的机构", false⟩
def check_05eda03d566b_2 := route domain_05eda03d566b_2
theorem rule_05eda03d566b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_05eda03d566b_2 p c fact other = .included ↔ territory domain_05eda03d566b_2 p c ∧
    fact domain_05eda03d566b_2.subject = .yes ∧ (domain_05eda03d566b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_05eda03d566b_2 p c fact other
example : check_05eda03d566b_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_05eda03d566b_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_05eda03d566b_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文
第二条　本条例适用于本市行政区域内危险废物的产生、收集、贮存、运输、利用、处置等污染环境防治和监督管理活动。
本条例所称危险废物，是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的固体废物。
地域和事项 · 「本条例适用于本市行政区域内危险废物的产生、收集、贮存、运输、利用、处置等污染环境防治和监督管理活动。」
-/
def domain_2f418fe841d4_2 : Domain := ⟨"吉林省", "长春市", "危险废物的产生、收集、贮存、运输、利用、处置等污染环境防治和监督管理活动", false⟩
def check_2f418fe841d4_2 := route domain_2f418fe841d4_2
theorem rule_2f418fe841d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2f418fe841d4_2 p c fact other = .included ↔ territory domain_2f418fe841d4_2 p c ∧
    fact domain_2f418fe841d4_2.subject = .yes ∧ (domain_2f418fe841d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2f418fe841d4_2 p c fact other
example : check_2f418fe841d4_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_2f418fe841d4_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2f418fe841d4_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文
第二条　本市行政区域内历史文化名城的保护、管理及相关活动，适用本条例。
地域和事项 · 「本市行政区域内历史文化名城的保护、管理及相关活动，适用本条例。」
-/
def domain_f7ea3c4dc2b8_2 : Domain := ⟨"吉林省", "长春市", "历史文化名城的保护、管理及相关活动", false⟩
def check_f7ea3c4dc2b8_2 := route domain_f7ea3c4dc2b8_2
theorem rule_f7ea3c4dc2b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7ea3c4dc2b8_2 p c fact other = .included ↔ territory domain_f7ea3c4dc2b8_2 p c ∧
    fact domain_f7ea3c4dc2b8_2.subject = .yes ∧ (domain_f7ea3c4dc2b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7ea3c4dc2b8_2 p c fact other
example : check_f7ea3c4dc2b8_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_f7ea3c4dc2b8_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7ea3c4dc2b8_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文
第三十条　在历史文化名镇、历史文化名村、传统村落、历史文化街区核心保护范围内，建设必要的基础设施和公共服务设施的，应当遵守下列要求：
（一）不得新建污染环境的设施；
（二）修建道路、地下工程以及其他市政公用设施的，应当采取有效的保护措施，不得损害保护对象；
（三）新建、改造城市管线应当入地埋设，因条件限制无法入地埋设或者需要采用沿墙敷设方式的，应当进行隐蔽或者技术处理，确保符合保护要求。
分项义务 · 「在历史文化名镇、历史文化名村、传统村落、历史文化街区核心保护范围内，建设必要的基础设施和公共服务设施的，应当遵守下列要求：」
-/
def check_f7ea3c4dc2b8_30 := review .obligation 3
theorem rule_f7ea3c4dc2b8_30 (xs : List Item) :
    check_f7ea3c4dc2b8_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f7ea3c4dc2b8_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f7ea3c4dc2b8_30 (List.replicate 3 .yes) = .clear := by decide
example : check_f7ea3c4dc2b8_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_f7ea3c4dc2b8_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文
第二条　本条例适用于本市行政区域内预防和制止餐饮浪费行为及其宣传教育、监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内预防和制止餐饮浪费行为及其宣传教育、监督管理活动。」
-/
def domain_30883d445a01_2 : Domain := ⟨"吉林省", "长春市", "预防和制止餐饮浪费行为及其宣传教育、监督管理活动", false⟩
def check_30883d445a01_2 := route domain_30883d445a01_2
theorem rule_30883d445a01_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_30883d445a01_2 p c fact other = .included ↔ territory domain_30883d445a01_2 p c ∧
    fact domain_30883d445a01_2.subject = .yes ∧ (domain_30883d445a01_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_30883d445a01_2 p c fact other
example : check_30883d445a01_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_30883d445a01_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_30883d445a01_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文
第五条　市房屋征收部门应当履行下列职责：
（一）负责拟定全市房屋征收与补偿政策及相关制度；
（二）负责组织实施由市人民政府作出房屋征收决定的征收与补偿工作；
（三）负责对县（市）区房屋征收部门进行业务指导、监督管理、工作考核、人员培训；
（四）负责对县（市）区人民政府作出的房屋征收决定、房屋征收补偿决定的执行情况进行监督检查；
（五）负责全市房屋征收信息系统的建设、管理与维护；
（六）法律、法规规定的其他职责。
分项义务 · 「市房屋征收部门应当履行下列职责：」
-/
def check_71d2fef7b361_5 := review .obligation 6
theorem rule_71d2fef7b361_5 (xs : List Item) :
    check_71d2fef7b361_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_71d2fef7b361_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_71d2fef7b361_5 (List.replicate 6 .yes) = .clear := by decide
example : check_71d2fef7b361_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_71d2fef7b361_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文
第六条　县（市）区房屋征收部门应当履行下列职责：
（一）负责组织实施由县（市）区人民政府作出房屋征收决定的征收与补偿工作；
（二）负责向市房屋征收部门报送房屋征收与补偿信息，并确保信息真实准确；
（三）负责建立房屋征收与补偿档案，依法进行政务公开公示；
（四）负责征收资产的管理和移交，组织拆除被征收房屋，办理房屋灭籍手续；
（五）法律、法规规定的其他职责。
分项义务 · 「县（市）区房屋征收部门应当履行下列职责：」
-/
def check_71d2fef7b361_6 := review .obligation 5
theorem rule_71d2fef7b361_6 (xs : List Item) :
    check_71d2fef7b361_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_71d2fef7b361_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_71d2fef7b361_6 (List.replicate 5 .yes) = .clear := by decide
example : check_71d2fef7b361_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_71d2fef7b361_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文
第七条　市、县（市）区人民政府有关部门在房屋征收与补偿工作中应当履行下列职责：
（一）发展和改革部门负责出具确需征收房屋的建设活动是否符合国民经济和社会发展规划的书面审查意见；
（二）规划和自然资源部门负责出具确需征收房屋的建设活动是否符合国土空间规划的书面审查意见；对征收范围内的未经登记建筑是否取得规划和土地手续进行核查，并出具书面核查意见；
（三）住房保障和房屋管理部门负责提供房产登记信息，办理公有房屋出售，配合征收部门对被征收房屋进行灭籍，对房地产价格评估机构的征收评估行为进行监督管理；
（四）民政部门负责认定房屋征收范围内的城市最低生活保障和特困救助供养人员；
（五）城市管理部门负责依法查处房屋征收范围内的违法建筑；
（六）公安机关负责提供相关户籍信息；
（七）市场监督管理部门负责提供相关市场主体登记信息；
（八）税务部门负责依法提供相关纳税信息；
（九）审计部门负责依法对房屋征收补偿费用使用情况进行监督和审计，可以向有关部门通报或者向社会公布审计结果。
分项义务 · 「市、县（市）区人民政府有关部门在房屋征收与补偿工作中应当履行下列职责：」
-/
def check_71d2fef7b361_7 := review .obligation 9
theorem rule_71d2fef7b361_7 (xs : List Item) :
    check_71d2fef7b361_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_71d2fef7b361_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_71d2fef7b361_7 (List.replicate 9 .yes) = .clear := by decide
example : check_71d2fef7b361_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_71d2fef7b361_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文
第二条　本条例适用于本市行政区域内地名的命名、更名、销名、使用、标志设置、档案管理、公共服务和地名文化保护等活动。
地域和事项 · 「本条例适用于本市行政区域内地名的命名、更名、销名、使用、标志设置、档案管理、公共服务和地名文化保护等活动。」
-/
def domain_9a81fb0719e0_2 : Domain := ⟨"吉林省", "长春市", "地名的命名、更名、销名、使用、标志设置、档案管理、公共服务和地名文化保护等活动", false⟩
def check_9a81fb0719e0_2 := route domain_9a81fb0719e0_2
theorem rule_9a81fb0719e0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a81fb0719e0_2 p c fact other = .included ↔ territory domain_9a81fb0719e0_2 p c ∧
    fact domain_9a81fb0719e0_2.subject = .yes ∧ (domain_9a81fb0719e0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a81fb0719e0_2 p c fact other
example : check_9a81fb0719e0_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_9a81fb0719e0_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a81fb0719e0_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文
第六条　地名的命名、更名应当遵循下列原则：
（一）维护国家主权、领土完整和民族尊严；
（二）符合城乡规划、地名规划要求，体现当地历史、文化、民俗和地理特征；
（三）尊重群众意愿，方便群众使用。
分项义务 · 「地名的命名、更名应当遵循下列原则：」
-/
def check_9a81fb0719e0_6 := review .obligation 3
theorem rule_9a81fb0719e0_6 (xs : List Item) :
    check_9a81fb0719e0_6 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9a81fb0719e0_6 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9a81fb0719e0_6 (List.replicate 3 .yes) = .clear := by decide
example : check_9a81fb0719e0_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_9a81fb0719e0_6 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文
第二十二条　任何单位和个人不得有下列行为：
（一）涂改、玷污或者遮挡地名标志；
（二）在地名标志上悬挂各类物品；
（三）损坏或者擅自移动地名标志；
（四）私设地名标志。
因施工等原因需要移动或者拆除地名标志的，应当事先报民政部门或者专业主管部门同意，并在施工结束时负责恢复原状。
分项禁止 · 「任何单位和个人不得有下列行为：」
-/
def check_9a81fb0719e0_22 := review .prohibition 4
theorem rule_9a81fb0719e0_22 (xs : List Item) :
    check_9a81fb0719e0_22 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_9a81fb0719e0_22 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_9a81fb0719e0_22 (List.replicate 4 .no) = .clear := by decide
example : check_9a81fb0719e0_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_9a81fb0719e0_22 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文
第二条　本市行政区域内地震安全性评价及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内地震安全性评价及其相关管理活动，适用本条例。」
-/
def domain_2a6b89065aaa_2 : Domain := ⟨"吉林省", "长春市", "地震安全性评价及其相关管理活动", false⟩
def check_2a6b89065aaa_2 := route domain_2a6b89065aaa_2
theorem rule_2a6b89065aaa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2a6b89065aaa_2 p c fact other = .included ↔ territory domain_2a6b89065aaa_2 p c ∧
    fact domain_2a6b89065aaa_2.subject = .yes ∧ (domain_2a6b89065aaa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2a6b89065aaa_2 p c fact other
example : check_2a6b89065aaa_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_2a6b89065aaa_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2a6b89065aaa_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第二条　本条例适用于本市行政区域内城乡规划的制定和实施以及在规划区内进行的建设活动。
本条例所称城乡规划，包括城市规划、镇规划、乡规划和村庄规划。城市规划、镇规划分为总体规划和详细规划。详细规划分为控制性详细规划和修建性详细规划。
本条例所称规划区，是指城市、镇和村庄的建成区以及因城乡建设和发展需要，必须实行规划控制的区域。
地域和事项 · 「本条例适用于本市行政区域内城乡规划的制定和实施以及在规划区内进行的建设活动。」
-/
def domain_5152916e18a2_2 : Domain := ⟨"吉林省", "长春市", "城乡规划的制定和实施以及在规划区内进行的建设活动", false⟩
def check_5152916e18a2_2 := route domain_5152916e18a2_2
theorem rule_5152916e18a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5152916e18a2_2 p c fact other = .included ↔ territory domain_5152916e18a2_2 p c ∧
    fact domain_5152916e18a2_2.subject = .yes ∧ (domain_5152916e18a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5152916e18a2_2 p c fact other
example : check_5152916e18a2_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_5152916e18a2_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5152916e18a2_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第二十四条　有下列情形之一的，城乡规划组织编制机关可以按照规定的权限和程序修改总体规划：
（一）上级人民政府制定的城乡规划发生变更，提出修改规划要求或者导致规划依据发生重大变化的；
（二）行政区划调整确需修改规划的；
（三）因国家重大建设工程确需修改规划的；
（四）经评估确需修改规划的；
（五）城乡规划的审批机关认为应当修改规划的其他情形。
修改总体规划强制性内容的，组织编制机关应当组织有关部门和专家对规划实施情况进行总结评估，并向原审批机关提出专题报告，经同意后，方可编制修改方案，并按原审批程序报批。
修改城市总体规划非强制性内容的，由城乡规划主管部门编制修改方案，报同级人民政府审批，并报原审批机关备案；修改镇总体规划非强制性内容的，由镇人民政府组织编制修改方案，按原审批程序报批。
列举情形之一 · 「有下列情形之一的，城乡规划组织编制机关可以按照规定的权限和程序修改总体规划：」
-/
def check_5152916e18a2_24 := review .alternative 5
theorem rule_5152916e18a2_24 (xs : List Item) :
    check_5152916e18a2_24 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_5152916e18a2_24 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_5152916e18a2_24 (List.replicate 5 .no) = .clear := by decide
example : check_5152916e18a2_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_5152916e18a2_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第二十五条　有下列情形之一的，城乡规划组织编制机关可以按照规定的权限和程序修改控制性详细规划：
(一)因总体规划修改导致控制性详细规划必须相应修改的；
（二）因有关专项、专业规划、城市设计的编制，需要对控制性详细规划进行相应修改的；
(三)因实施国家、省、市重点工程项目需要修改的；
(四)规划实施中经组织编制机关组织论证认为确需修改的。
修改控制性详细规划强制性内容的，组织编制机关应当对修改的必要性进行论证，征求规划地段内利害关系人的意见，并向原审批机关提出专题报告，经原审批机关同意后，方可编制修改方案。修改后的控制性详细规划，应当依照原审批程序报批。控制性详细规划修改涉及总体规划的强制性内容的，应当先修改总体规划。
修改控制性详细规划非强制性内容的，由组织编制机关对修改方案进行论证、审查，征求规划地段内利害关系人的意见后，报原审批机关审批。
修改乡规划、村庄规划的，应当依照本条例第十三条、第十六条规定的审批程序报批。
列举情形之一 · 「有下列情形之一的，城乡规划组织编制机关可以按照规定的权限和程序修改控制性详细规划：」
-/
def check_5152916e18a2_25 := review .alternative 4
theorem rule_5152916e18a2_25 (xs : List Item) :
    check_5152916e18a2_25 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_5152916e18a2_25 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_5152916e18a2_25 (List.replicate 4 .no) = .clear := by decide
example : check_5152916e18a2_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_5152916e18a2_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第二条　本条例适用于本市行政区域内城市公共汽电车客运的规划、建设、经营、管理活动。
本条例所称城市公共汽电车客运，是指运用符合国家有关标准和规定的公共汽电车车辆，按照核定的线路、站点、时间和票价，为社会公众提供客运服务的经营活动。
本条例所称城市公共汽电车客运服务设施，是指保障城市公共汽电车客运服务的停车场、保养场、站务用房、候车亭、站台、站牌以及加油（气）站、电车触线网、整流站和电动公交车充电设施等相关设施。
地域和事项 · 「本条例适用于本市行政区域内城市公共汽电车客运的规划、建设、经营、管理活动。」
-/
def domain_73c706626289_2 : Domain := ⟨"吉林省", "长春市", "城市公共汽电车客运的规划、建设、经营、管理活动", false⟩
def check_73c706626289_2 := route domain_73c706626289_2
theorem rule_73c706626289_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_73c706626289_2 p c fact other = .included ↔ territory domain_73c706626289_2 p c ∧
    fact domain_73c706626289_2.subject = .yes ∧ (domain_73c706626289_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_73c706626289_2 p c fact other
example : check_73c706626289_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_73c706626289_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_73c706626289_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第二十六条　经营企业应当遵守下列规定：
（一）按照核定的线路、站点、车辆配备数量及车型、首末班次时间、行车间隔组织运营，保证运行质量和安全；
（二）建立健全运营管理、运营标准、安全行驶、职工培训、劳动保护、投诉处理等制度；
（三）按照规定统一设置车辆线路标牌，保持车辆服务设施和标志完好，保持车辆整洁卫生；
（四）执行价格主管部门确定的票价；
（五）执行国家和省、市有关优惠乘车的规定；
（六）不得安排不符合规定条件的人员从事运营；
（七）按照线路运营协议的约定运营；
（八）有关法律、法规的其他规定。
分项义务 · 「经营企业应当遵守下列规定：」
-/
def check_73c706626289_26 := review .obligation 8
theorem rule_73c706626289_26 (xs : List Item) :
    check_73c706626289_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_73c706626289_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_73c706626289_26 (List.replicate 8 .yes) = .clear := by decide
example : check_73c706626289_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_73c706626289_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第三十三条　驾驶员在城市公共汽电车运营中应当遵守下列规定：
（一）按照核定的线路、站点、行车间隔、时间运营；
（二）统一佩戴服务标志，使用文明用语，讲普通话；
（三）为老、幼、病、残、孕乘客提供必要的帮助；
（四）执行优惠乘车规定；
（五）严格执行各项安全操作规程，禁止在车厢内吸烟、接打电话、使用与运营无关的电子设备、与乘客攀谈或者实施其他影响安全驾驶的行为；
（六）不得拒载、甩客、站外上下客、到站不停、滞站揽客；
（七）车辆运行中因故障不能正常行驶时，及时向乘客说明，并安排乘客免费换乘同线路同方向车辆，后续车辆驾驶员不得拒载或者额外收取费用；
（八）维护车厢内的正常秩序，发现有违法犯罪行为时及时报警，配合公安机关调查取证；
（九）根据季节变化，夏季车厢内温度二十六摄氏度以上时开启空调制冷，冬季供热期间开启暖风制热；
（十）有关法律、法规的其他规定。
分项义务 · 「驾驶员在城市公共汽电车运营中应当遵守下列规定：」
-/
def check_73c706626289_33 := review .obligation 10
theorem rule_73c706626289_33 (xs : List Item) :
    check_73c706626289_33 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_73c706626289_33 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_73c706626289_33 (List.replicate 10 .yes) = .clear := by decide
example : check_73c706626289_33 (List.replicate 10 .unknown) = .pending := by decide
example : check_73c706626289_33 (List.replicate 9 .no) = .wrongCount := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第三十五条　乘坐城市公共汽电车应当遵守下列规定：
（一）按顺序等候乘车，同一车门先下后上；
（二）主动购票或者出示本人有效优惠乘车凭证；
（三）不得违反有关规定携带动物乘车；
（四）不得携带易燃、易爆、毒害性、放射性、腐蚀性及其他可能危及人身和财产安全的危险物品乘车；
（五）醉酒者、精神病患者、行为不能自理者和学龄前儿童应当有专人监护陪同方可乘车；
（六）乘车期间不得将身体伸出车外，不得妨碍他人正常乘坐或者影响他人人身和财产安全；
（七）不得在车厢内吸烟、向车内外吐痰、乱扔杂物；
（八）不得在车厢内从事营销活动；
（九）其他有关乘车规定。
乘客违反前款规定的，驾驶员有权进行劝阻和制止，经劝阻拒不改正的，驾驶员可以拒绝为其提供客运服务。乘客违反前款第二项规定，不符合优惠乘车条件，且未支付全额车费的，驾驶员可以要求其补交车费，乘客拒不补交的，驾驶员可以拒绝为其提供客运服务。
分项义务 · 「乘坐城市公共汽电车应当遵守下列规定：」
-/
def check_73c706626289_35 := review .obligation 9
theorem rule_73c706626289_35 (xs : List Item) :
    check_73c706626289_35 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_73c706626289_35 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_73c706626289_35 (List.replicate 9 .yes) = .clear := by decide
example : check_73c706626289_35 (List.replicate 9 .unknown) = .pending := by decide
example : check_73c706626289_35 (List.replicate 8 .no) = .wrongCount := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第三十六条　任何单位和个人不得实施下列危害城市公共汽电车运营安全的行为：
（一）非法拦截或者强行上下城市公共汽电车车辆；
（二）非法占用城市公共汽电车场站或者出入口；
（三）向城市公共汽电车车辆投掷物品；
（四）干扰、阻碍驾驶员安全驾驶；
（五）其他危害城市公共汽电车运营安全的行为。
经营企业发现前款规定行为的，应当及时予以制止，并采取措施消除安全隐患，必要时报请有关部门依法处理。
分项禁止 · 「任何单位和个人不得实施下列危害城市公共汽电车运营安全的行为：」
-/
def check_73c706626289_36 := review .prohibition 5
theorem rule_73c706626289_36 (xs : List Item) :
    check_73c706626289_36 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_73c706626289_36 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_73c706626289_36 (List.replicate 5 .no) = .clear := by decide
example : check_73c706626289_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_73c706626289_36 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文
第十八条　出租汽车经营者应当遵守下列规定：
（一）遵守有关法律、法规，接受监督管理；
（二）执行物价部门制定的收费标准，并使用税务部门监制的客运出租汽车专用发票；
（三）按照规定缴纳有关税、费；
（四）不得擅自将出租汽车改作他用；
（五）安全营运，规范服务；
（六）遇有抢险、救灾等特殊需要，应当服从指挥调度；
（七）依法与驾驶员、承包人、承租人签订合同，明确双方权利义务；
（八）不得调改计价器；
（九）按照规定对车辆进行报废、更新。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_8fad988accee_18 := review .obligation 9
theorem rule_8fad988accee_18 (xs : List Item) :
    check_8fad988accee_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8fad988accee_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8fad988accee_18 (List.replicate 9 .yes) = .clear := by decide
example : check_8fad988accee_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_8fad988accee_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文
第二十条　用于客运服务的出租汽车应当符合下列要求：
（一）在车辆前部和尾部安装经营权号牌；
（二）车辆上固定装置顶灯和显示空车待租的明显标志；
（三）车辆两侧有出租汽车管理办公室喷涂的标志；
（四）在出租汽车管理办公室指定的位置上安装计价器；
（五）张贴运价标签、乘客须知和服务卡；
（六）车辆内外整洁；
（七）按规定进行二级保养，保证车辆技术性能完好；
（八）车体广告必须按出租汽车管理办公室统一规范设置；
（九）客运出租汽车尾气排放应该符合标准，并定期进行检验；
（十）符合客运服务规范的其他要求。
分项义务 · 「用于客运服务的出租汽车应当符合下列要求：」
-/
def check_8fad988accee_20 := review .obligation 10
theorem rule_8fad988accee_20 (xs : List Item) :
    check_8fad988accee_20 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_8fad988accee_20 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_8fad988accee_20 (List.replicate 10 .yes) = .clear := by decide
example : check_8fad988accee_20 (List.replicate 10 .unknown) = .pending := by decide
example : check_8fad988accee_20 (List.replicate 9 .no) = .wrongCount := by decide

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文
第二十三条　乘客应当遵守下列规定：
（一）支付计价器显示的车费及过桥、过路费用；
（二）不在禁止停车的地方拦车，不在遇红灯停驶时上、下车；
（三）不向车外乱扔废弃物，不在车内吸烟，不污损车辆；
（四）不携带易燃、易爆等危险品；
（五）不向驾驶员提出违反本条例和交通管理规定的要求；
（六）精神病患者乘车须有人监护；
（七）遵守其他有关法律、法规规定。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_8fad988accee_23 := review .obligation 7
theorem rule_8fad988accee_23 (xs : List Item) :
    check_8fad988accee_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8fad988accee_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8fad988accee_23 (List.replicate 7 .yes) = .clear := by decide
example : check_8fad988accee_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_8fad988accee_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文
第二条　本条例适用于本市行政区域内城市建设档案的管理。
本条例所称城市建设档案（以下简称城建档案），是指在城市规划、建设、管理活动中直接形成的对国家和社会具有保存价值的文字、图纸、图表、声像、电子文件等各种载体的文件材料。
地域和事项 · 「本条例适用于本市行政区域内城市建设档案的管理。」
-/
def domain_36271675561a_2 : Domain := ⟨"吉林省", "长春市", "城市建设档案的管理", false⟩
def check_36271675561a_2 := route domain_36271675561a_2
theorem rule_36271675561a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_36271675561a_2 p c fact other = .included ↔ territory domain_36271675561a_2 p c ∧
    fact domain_36271675561a_2.subject = .yes ∧ (domain_36271675561a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_36271675561a_2 p c fact other
example : check_36271675561a_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_36271675561a_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_36271675561a_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文
第十条　建设单位报送建设工程档案应当符合下列要求：
（一）档案资料应当是原件；依照有关规定可以报送副本或者复制件的，复制件上应当注明原件的保存处，并加盖原件保存单位印章；
（二）建设工程文件、图纸签字应当符合国家相关标准、规范要求；
（三）档案资料应当真实、齐全、完整、字迹清楚、规格统一；
（四）建设工程竣工图应当符合国家相关归档标准、规范要求；
（五）各种管线工程竣工图应当以竣工测量成果为依据。
分项义务 · 「建设单位报送建设工程档案应当符合下列要求：」
-/
def check_36271675561a_10 := review .obligation 5
theorem rule_36271675561a_10 (xs : List Item) :
    check_36271675561a_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_36271675561a_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_36271675561a_10 (List.replicate 5 .yes) = .clear := by decide
example : check_36271675561a_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_36271675561a_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文
第二十五条　城建档案管理机构应当遵守下列规定：
（一）选址、设计、建设档案馆馆库，符合国家规定的建设标准；
（二）配置适宜安全保存档案的专门库房，配备恒温、恒湿、防盗、防火、防虫、防磁、防尘、防渍、防有害生物和防污染等必要设施；
（三）需要永久保存的档案，采取光盘、磁盘及其他现代技术手段备份保存和保护；
（四）电子档案的存放，符合信息安全要求，按照国家和相关行业有关磁性载体、光载体等保管和保护的要求进行存放，同时进行异地备份；
（五）建立档案资料信息库、目录库，汇编档案综合信息。
分项义务 · 「城建档案管理机构应当遵守下列规定：」
-/
def check_36271675561a_25 := review .obligation 5
theorem rule_36271675561a_25 (xs : List Item) :
    check_36271675561a_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_36271675561a_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_36271675561a_25 (List.replicate 5 .yes) = .clear := by decide
example : check_36271675561a_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_36271675561a_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第二条　在本市行政区域内的城市规划区国有土地范围内从事房地产交易活动，适用本条例。
本条例所称房地产交易，包括房地产转让、房屋租赁和房地产抵押。
地域和事项 · 「在本市行政区域内的城市规划区国有土地范围内从事房地产交易活动，适用本条例。」
-/
def domain_264a0976f5e9_2 : Domain := ⟨"吉林省", "长春市", "的城市规划区国有土地范围内从事房地产交易活动", false⟩
def check_264a0976f5e9_2 := route domain_264a0976f5e9_2
theorem rule_264a0976f5e9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_264a0976f5e9_2 p c fact other = .included ↔ territory domain_264a0976f5e9_2 p c ∧
    fact domain_264a0976f5e9_2.subject = .yes ∧ (domain_264a0976f5e9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_264a0976f5e9_2 p c fact other
example : check_264a0976f5e9_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_264a0976f5e9_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_264a0976f5e9_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第二十条　房地产预售广告，应当载明下列事项：
（一）房地产开发企业名称；
（二）中介服务机构代理销售的，载明该机构名称；
（三）预售许可证书号。
广告中仅介绍房地产项目名称的，可以不必载明上述事项。
分项义务 · 「房地产预售广告，应当载明下列事项：」
-/
def check_264a0976f5e9_20 := review .obligation 3
theorem rule_264a0976f5e9_20 (xs : List Item) :
    check_264a0976f5e9_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_264a0976f5e9_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_264a0976f5e9_20 (List.replicate 3 .yes) = .clear := by decide
example : check_264a0976f5e9_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_264a0976f5e9_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第四十三条　房地产价格评估机构应当遵守下列规定：
（一）在其备案等级范围内从事价格评估业务；
（二）房地产价格评估业务由房地产价格评估机构统一接受委托，统一收取费用；
（三）设立分支机构的，应当以设立该分支机构的房地产价格评估机构名义承揽估价业务；
（四）房地产价格评估机构及价格评估人员与委托人或者价格评估业务相对人有利害关系的，应当回避；
（五）承揽房地产价格评估业务，应当与委托人签订书面价格评估委托合同；
（六）未经委托人书面同意，不得转让受托的价格评估业务；
（七）除法律、法规另有规定外，未经委托人书面同意，不得对外提供价格评估过程中获知的当事人的商业秘密和业务资料。
分项义务 · 「房地产价格评估机构应当遵守下列规定：」
-/
def check_264a0976f5e9_43 := review .obligation 7
theorem rule_264a0976f5e9_43 (xs : List Item) :
    check_264a0976f5e9_43 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_264a0976f5e9_43 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_264a0976f5e9_43 (List.replicate 7 .yes) = .clear := by decide
example : check_264a0976f5e9_43 (List.replicate 7 .unknown) = .pending := by decide
example : check_264a0976f5e9_43 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第二十四条　以出让方式取得土地使用权的，转让房地产时，应当符合下列条件：
（一）按照出让合同约定已经支付全部土地使用权出让金，并取得土地使用权证书；
（二）按照出让合同约定进行投资开发，属于房屋建设工程的，完成开发投资总额的百分之二十五以上，属于成片开发土地的，形成工业用地或者其他建设用地条件。
转让房地产时房屋已经建成的，还应当持有房屋所有权证书。
分项义务 · 「以出让方式取得土地使用权的，转让房地产时，应当符合下列条件：」
-/
def check_f1305c0c50b3_24 := review .obligation 2
theorem rule_f1305c0c50b3_24 (xs : List Item) :
    check_f1305c0c50b3_24 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_f1305c0c50b3_24 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_f1305c0c50b3_24 (List.replicate 2 .yes) = .clear := by decide
example : check_f1305c0c50b3_24 (List.replicate 2 .unknown) = .pending := by decide
example : check_f1305c0c50b3_24 (List.replicate 1 .no) = .wrongCount := by decide

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文
第九条　禁止实施下列危害房屋结构安全的行为：
（一）拆改房屋承重墙、剪力墙、梁、柱、楼板、基础结构等；
（二）在承重墙上开挖门、窗或者改变承重墙上原有的门、窗尺寸；
（三）超过设计标准增加房屋使用荷载；
（四）在房屋楼面结构层开凿或者扩大洞口；
（五）挖建地下室或者降低房屋地坪标高；
（六）在房屋顶面上加层建房搭棚；
（七）其他危害房屋结构安全的行为。
分项禁止 · 「禁止实施下列危害房屋结构安全的行为：」
-/
def check_f9676546c285_9 := review .prohibition 7
theorem rule_f9676546c285_9 (xs : List Item) :
    check_f9676546c285_9 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_f9676546c285_9 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_f9676546c285_9 (List.replicate 7 .no) = .clear := by decide
example : check_f9676546c285_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_f9676546c285_9 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文
第十六条　委托房屋安全鉴定机构进行房屋安全鉴定的，委托人应当提供下列材料：
（一）委托人的身份证明材料；
（二）房屋权属证书或者证明其合法权益的其他有效凭证，或者证明与被鉴定房屋有相关民事权利义务关系的其他有效凭证；
（三）法律、法规规定应当提供的其他材料。
分项义务 · 「委托房屋安全鉴定机构进行房屋安全鉴定的，委托人应当提供下列材料：」
-/
def check_f9676546c285_16 := review .obligation 3
theorem rule_f9676546c285_16 (xs : List Item) :
    check_f9676546c285_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f9676546c285_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f9676546c285_16 (List.replicate 3 .yes) = .clear := by decide
example : check_f9676546c285_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_f9676546c285_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文
第二十五条　市房屋安全主管部门履行下列职责：
（一）负责全市房屋安全管理工作的统筹和政策研究，制定相关政策和标准；
（二）建立房屋安全鉴定机构备案名录库，并及时更新向社会公开；
（三）组织编制全市房屋安全应急预案，配合市、区人民政府做好重大房屋安全应急处置工作；
（四）指导、服务和监督各区开展房屋安全管理工作；
（五）法律、法规规定的其他职责。
分项义务 · 「市房屋安全主管部门履行下列职责：」
-/
def check_f9676546c285_25 := review .obligation 5
theorem rule_f9676546c285_25 (xs : List Item) :
    check_f9676546c285_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f9676546c285_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f9676546c285_25 (List.replicate 5 .yes) = .clear := by decide
example : check_f9676546c285_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_f9676546c285_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文
第二十六条　区房屋安全主管部门在辖区内履行下列职责：
（一）定期组织房屋安全检查；
（二）组织开展危险房屋巡查，督促房屋安全责任人及时进行危险房屋治理；
（三）督促物业服务企业、房屋管理单位或者其他管理人开展日常维护巡查工作；
（四）组织编制房屋安全应急预案，按照规定做好房屋安全应急处置工作；
（五）依法查处房屋安全违法违规行为；
（六）宣传房屋安全知识；
（七）指导和监督乡（镇）人民政府、街道办事处开展房屋安全的管理、服务工作；
（八）法律、法规规定的其他职责。
分项义务 · 「区房屋安全主管部门在辖区内履行下列职责：」
-/
def check_f9676546c285_26 := review .obligation 8
theorem rule_f9676546c285_26 (xs : List Item) :
    check_f9676546c285_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f9676546c285_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f9676546c285_26 (List.replicate 8 .yes) = .clear := by decide
example : check_f9676546c285_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_f9676546c285_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文
第十八条　公共停车场、道路的停车泊位管理，应当符合下列要求：
（一）施划的停车泊位不影响行人、车辆通行及消防安全；
（二）停车指引标志清晰、醒目；
（三）停车泊位标线陈旧、破损的，及时修复；
（四）车辆在泊位线内按指示标志停放；
（五）停车泊位内无障碍物、堆放物，无废弃车辆停放。
分项义务 · 「公共停车场、道路的停车泊位管理，应当符合下列要求：」
-/
def check_0b4d06f02c98_18 := review .obligation 5
theorem rule_0b4d06f02c98_18 (xs : List Item) :
    check_0b4d06f02c98_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0b4d06f02c98_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0b4d06f02c98_18 (List.replicate 5 .yes) = .clear := by decide
example : check_0b4d06f02c98_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_0b4d06f02c98_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文
第三十三条　有下列情形之一，确需修剪树木的，应当在区园林绿化主管部门技术指导下，按照相关规定和规范进行修剪：
（一） 城市公共基础设施建设需要的；
（二） 危及管线、架空线、交通设施等公共设施安全的；
（三） 对人身安全或者其他设施存在安全隐患的；
（四） 严重影响居民住宅通风采光的；
（五） 其他需要修剪树木的情形。
因不可抗力致使树木倾斜危及管线和其他公用设施安全的，管线和其他公用设施管理单位可以先行处理，但应当及时报告市园林绿化主管部门和绿地管理单位。
符合本条第一款规定情形进行树木修剪的，树木所有者或者管理者应当予以支持。
列举情形之一 · 「有下列情形之一，确需修剪树木的，应当在区园林绿化主管部门技术指导下，按照相关规定和规范进行修剪：」
-/
def check_6bf7c35e6774_33 := review .alternative 5
theorem rule_6bf7c35e6774_33 (xs : List Item) :
    check_6bf7c35e6774_33 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_6bf7c35e6774_33 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_6bf7c35e6774_33 (List.replicate 5 .no) = .clear := by decide
example : check_6bf7c35e6774_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_6bf7c35e6774_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文
第二条　本条例适用于本市行政区域内妇女权益保障工作。
地域和事项 · 「本条例适用于本市行政区域内妇女权益保障工作。」
-/
def domain_9f45e7c83c59_2 : Domain := ⟨"吉林省", "长春市", "妇女权益保障工作", false⟩
def check_9f45e7c83c59_2 := route domain_9f45e7c83c59_2
theorem rule_9f45e7c83c59_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f45e7c83c59_2 p c fact other = .included ↔ territory domain_9f45e7c83c59_2 p c ∧
    fact domain_9f45e7c83c59_2.subject = .yes ∧ (domain_9f45e7c83c59_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f45e7c83c59_2 p c fact other
example : check_9f45e7c83c59_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_9f45e7c83c59_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f45e7c83c59_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第十八条　生产经营单位主要负责人以外的其他负责人应当履行下列职责：
（一）在分管工作范围内落实安全生产责任制，定期向主要负责人汇报分管工作范围内的安全生产情况；
（二）督促、检查分管范围内的安全生产工作，及时消除事故隐患；
（三）发生生产安全事故后，应当及时赶赴现场，组织抢救，防止事故扩大，防止发生次生衍生事故，保护现场，做好善后工作；
（四）法律、法规规定的其他安全生产工作职责。
分项义务 · 「生产经营单位主要负责人以外的其他负责人应当履行下列职责：」
-/
def check_df78ac8642fc_18 := review .obligation 4
theorem rule_df78ac8642fc_18 (xs : List Item) :
    check_df78ac8642fc_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_df78ac8642fc_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_df78ac8642fc_18 (List.replicate 4 .yes) = .clear := by decide
example : check_df78ac8642fc_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_df78ac8642fc_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第二十条　生产经营单位的安全生产管理机构或者安全生产管理人员应当履行下列职责：
（一）组织或者参与拟订本单位安全生产规章制度、操作规程和生产安全事故应急救援预案；
（二）组织或者参与本单位安全生产宣传、教育和培训，如实记录安全生产宣传、教育和培训情况；
（三）督促落实本单位重大危险源的安全管理措施；
（四）组织或者参与本单位应急救援演练；
（五）制定安全生产检查计划，检查本单位的安全生产状况，及时排查事故隐患，提出改进安全生产管理的建议，如实记录检查情况；
（六）督促落实本单位安全生产整改措施，如实记录整改情况；
（七）制止和纠正违章指挥、强令冒险作业、违反操作规程的行为；
（八）发现有危及从业人员人身安全的紧急情况，指令从业人员暂停作业或者在采取必要的应急措施后撤离作业现场；
（九）组织安全生产考核，提出奖惩意见；
（十）法律、法规规定的其他安全生产职责。
分项义务 · 「生产经营单位的安全生产管理机构或者安全生产管理人员应当履行下列职责：」
-/
def check_df78ac8642fc_20 := review .obligation 10
theorem rule_df78ac8642fc_20 (xs : List Item) :
    check_df78ac8642fc_20 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_df78ac8642fc_20 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_df78ac8642fc_20 (List.replicate 10 .yes) = .clear := by decide
example : check_df78ac8642fc_20 (List.replicate 10 .unknown) = .pending := by decide
example : check_df78ac8642fc_20 (List.replicate 9 .no) = .wrongCount := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第二十一条　生产经营单位不得实施下列行为：
（一）超定员生产、超能力生产、超劳动强度生产；
（二）违反定置管理规定；
（三）使用未经检验检测合格的特种设备、设施；
（四）生产经营单位管理人员在生产经营活动中违章作业、违章指挥，强令或者放任从业人员冒险作业。
从业人员对前款违规行为有权拒绝，并有权向有关部门检举、控告。
分项禁止 · 「生产经营单位不得实施下列行为：」
-/
def check_df78ac8642fc_21 := review .prohibition 4
theorem rule_df78ac8642fc_21 (xs : List Item) :
    check_df78ac8642fc_21 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_df78ac8642fc_21 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_df78ac8642fc_21 (List.replicate 4 .no) = .clear := by decide
example : check_df78ac8642fc_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_df78ac8642fc_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第三十二条　生产经营单位的生产经营场所应当遵守下列规定：
（一）通风系统、疏散通道、消防车通道、安全出口符合有关法律、法规和国家标准或者行业标准的规定，符合紧急疏散、救援要求；
（二）安全警示标志和标识明显、保持完好，符合有关法律、法规和国家标准或者行业标准的规定，便于从业人员和社会公众识别以及应急救援；
（三）根据生产、使用、储存危险化学品的种类设置相应的通风、防火、防爆、防毒、防静电、防泄漏和隔离操作等安全设施；
（四）生产作业场所、仓库严禁住宿和从事与生产经营无关的活动；
（五）同一生产经营场所和员工宿舍由两个以上单位管理和使用的，明确各方的安全责任，并确定责任人对公用的疏散通道、安全出口进行统一管理；
（六）生产经营区域和员工宿舍的安全距离、安全出口数目、安全疏散距离、疏散门和疏散通道的宽度符合国家标准或者行业标准；
（七）按照规定设置检测报警等装置；
（八）按照国家标准或者行业标准选用、安装电气设备设施，规范敷设电气线路，不得私搭乱接、超负荷运行；
（九）按照规定配备消防设施和器材并保证正常使用；
（十）禁止违法、违规存放易燃易爆、剧毒、强腐蚀性和放射性等危险物品；
（十一）从业人员能够熟练使用消防器材，了解安全出口和疏散通道的位置及本岗位的应急救援职责；
（十二）实际容纳人员不得超过规定的容纳人数；
（十三）有关法律、法规和国家标准或者行业标准规定的其他安全生产要求。
分项义务 · 「生产经营单位的生产经营场所应当遵守下列规定：」
-/
def check_df78ac8642fc_32 := review .obligation 13
theorem rule_df78ac8642fc_32 (xs : List Item) :
    check_df78ac8642fc_32 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_df78ac8642fc_32 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_df78ac8642fc_32 (List.replicate 13 .yes) = .clear := by decide
example : check_df78ac8642fc_32 (List.replicate 13 .unknown) = .pending := by decide
example : check_df78ac8642fc_32 (List.replicate 12 .no) = .wrongCount := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第四十条　生产经营单位的主要负责人对本单位事故隐患排查治理工作全面负责，履行下列职责：
（一）组织制定本单位事故隐患排查治理制度；
（二）督促、检查本单位事故隐患排查治理工作，及时消除事故隐患；
（三）保证事故隐患排查治理投入的有效实施。
分项义务 · 「生产经营单位的主要负责人对本单位事故隐患排查治理工作全面负责，履行下列职责：」
-/
def check_df78ac8642fc_40 := review .obligation 3
theorem rule_df78ac8642fc_40 (xs : List Item) :
    check_df78ac8642fc_40 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_df78ac8642fc_40 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_df78ac8642fc_40 (List.replicate 3 .yes) = .clear := by decide
example : check_df78ac8642fc_40 (List.replicate 3 .unknown) = .pending := by decide
example : check_df78ac8642fc_40 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第二条　本条例适用于本市行政区域内客运出租汽车经营服务及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内客运出租汽车经营服务及其监督管理等活动。」
-/
def domain_b03e8c085231_2 : Domain := ⟨"吉林省", "长春市", "客运出租汽车经营服务及其监督管理等活动", false⟩
def check_b03e8c085231_2 := route domain_b03e8c085231_2
theorem rule_b03e8c085231_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b03e8c085231_2 p c fact other = .included ↔ territory domain_b03e8c085231_2 p c ∧
    fact domain_b03e8c085231_2.subject = .yes ∧ (domain_b03e8c085231_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b03e8c085231_2 p c fact other
example : check_b03e8c085231_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_b03e8c085231_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b03e8c085231_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第十八条　网络预约出租汽车车辆应当符合下列要求：
（一）七座及七座以下乘用车，车辆登记使用性质为“预约出租客运”；
（二）安装具有行驶记录功能的车辆卫星定位装置、应急报警装置；
（三）车辆技术性能符合运营安全相关标准要求。
车辆的具体标准和运营要求，由交通运输主管部门按照高品质服务、差异化经营的发展原则，结合本市实际情况确定。
分项义务 · 「网络预约出租汽车车辆应当符合下列要求：」
-/
def check_b03e8c085231_18 := review .obligation 3
theorem rule_b03e8c085231_18 (xs : List Item) :
    check_b03e8c085231_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b03e8c085231_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b03e8c085231_18 (List.replicate 3 .yes) = .clear := by decide
example : check_b03e8c085231_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_b03e8c085231_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第二十二条　从事巡游出租汽车或者网络预约出租汽车服务的驾驶员，应当符合下列条件：
（一）年龄不超过65周岁；
（二）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历；
（三）无交通肇事犯罪、危险驾驶犯罪和暴力犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录；
（四）身体健康；
（五）通过出租汽车驾驶员从业资格考试；
（六）法律、法规规定的其他条件。
出租汽车驾驶员从业资格证被吊销的，自吊销之日起五年内不得申请。
分项义务 · 「从事巡游出租汽车或者网络预约出租汽车服务的驾驶员，应当符合下列条件：」
-/
def check_b03e8c085231_22 := review .obligation 6
theorem rule_b03e8c085231_22 (xs : List Item) :
    check_b03e8c085231_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b03e8c085231_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b03e8c085231_22 (List.replicate 6 .yes) = .clear := by decide
example : check_b03e8c085231_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_b03e8c085231_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第二十五条　巡游出租汽车车辆应当符合下列要求：
（一）具有本市机动车号牌的七座及七座以下乘用车，车辆登记使用性质为“出租客运”；
（二）符合安全和环保标准，有关参数、性能、要求符合交通运输主管部门的规定；
（三）车辆内外整洁；
（四）安装配置符合行业管理规范要求的集成有行驶记录、应急报警、服务评价、录音录像等功能并可实时传输信息至交通运输主管部门监管系统的智能终端；
（五）利用巡游出租汽车设置广告的，应当符合国家有关法律、法规规定和市交通运输主管部门制定的客运服务规范；
（六）车身按照要求喷涂颜色和标志，两侧明显位置标明经营者名称和监督电话，安装顶灯和能显示空车、暂停运营、电召等运营状态的明显标志；
（七）车内张贴运价标签、乘客须知，通过智能终端显示运营驾驶员的服务监督卡信息，安装符合规定的计程计价设备；
（八）法律、法规规定的其他要求。
分项义务 · 「巡游出租汽车车辆应当符合下列要求：」
-/
def check_b03e8c085231_25 := review .obligation 8
theorem rule_b03e8c085231_25 (xs : List Item) :
    check_b03e8c085231_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b03e8c085231_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b03e8c085231_25 (List.replicate 8 .yes) = .clear := by decide
example : check_b03e8c085231_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_b03e8c085231_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第二十九条　依托互联网技术、与网约车平台公司合作、面向乘客并匹配供需信息，共同提供网络预约出租汽车服务的第三方聚合平台，应当遵守下列规定：
（一）对接入的网约车平台公司进行核验登记，不得接入未取得经营许可的网约车平台公司，提供服务的车辆、驾驶员均应当办理相应许可；
（二）在移动互联网应用程序显著位置展示接入网约车平台公司的名称、经营许可、投诉举报方式以及服务协议、服务规则等信息；
（三）及时处置运营安全事故，保障驾驶员和乘客合法权益；
（四）未取得网络预约出租汽车经营许可，不得从事或者变相从事网络预约出租汽车经营活动；
（五）不得干预网约车平台公司的运营服务价格；
（六）不得直接参与接入的网约车平台公司的车辆调度及驾驶员管理；
（七）法律、法规的其他规定。
分项义务 · 「依托互联网技术、与网约车平台公司合作、面向乘客并匹配供需信息，共同提供网络预约出租汽车服务的第三方聚合平台，应当遵守下列规定：」
-/
def check_b03e8c085231_29 := review .obligation 7
theorem rule_b03e8c085231_29 (xs : List Item) :
    check_b03e8c085231_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b03e8c085231_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b03e8c085231_29 (List.replicate 7 .yes) = .clear := by decide
example : check_b03e8c085231_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_b03e8c085231_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第三十条　出租汽车经营者应当遵守下列规定：
（一）遵守有关法律、法规，接受监督管理，为乘客提供安全、便捷、舒适的出租汽车服务及购买承运人责任险等相关保险，保障乘客权益；
（二）提供符合税务部门规定的发票；
（三）使用性能良好的合法运营车辆，建立完善的车辆档案，保证运营过程中设施设备完好；
（四）不得将运营车辆交给未取得出租汽车驾驶员从业资格证的人员运营；
（五）按照规定维护智能终端、计程计价设备等服务设施，保障其正常使用；
（六）按照规定向交通运输等部门提供运营数据以及其他必要的运营资料，实时传送车辆卫星定位装置记录和生成的数据，实时准确传输车辆运营信息至交通运输主管部门监管系统；
（七）维护和保障驾驶员合法权益，依法与驾驶员签订劳动合同、协议或者经营合同，建立驾驶员管理档案；
（八）定期对出租汽车和经营场所进行卫生、防疫消杀，定期组织驾驶员进行职业健康体检；
（九）法律、法规规定的其他要求。
出租汽车经营者应当按照国家和省有关规定维护、检测车辆，禁止使用报废车辆和擅自改装车辆从事出租汽车运营。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_b03e8c085231_30 := review .obligation 9
theorem rule_b03e8c085231_30 (xs : List Item) :
    check_b03e8c085231_30 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_b03e8c085231_30 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_b03e8c085231_30 (List.replicate 9 .yes) = .clear := by decide
example : check_b03e8c085231_30 (List.replicate 9 .unknown) = .pending := by decide
example : check_b03e8c085231_30 (List.replicate 8 .no) = .wrongCount := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第三十三条　出租汽车驾驶员应当遵守下列规定：
（一）不得将车辆交给未取得出租汽车驾驶员从业资格证、未进行从业资格注册、无服务监督卡的人员运营；
（二）不得以欺骗、威胁等方式强行拉客；
（三）不得破坏、遮挡、关闭车载设施设备；
（四）运营服务时不得显示空车待租的明显标志；
（五）根据乘客意愿升降车窗玻璃及使用空调、音响、视频等服务设备；
（六）不得进行售卖等与运营服务无关的活动；
（七）保持车内清洁和卫生，不得在车内吸烟；
（八）按照合理路线或者乘客要求的路线行驶，不得绕行，不得拒载、议价、途中甩客；
（九）凡设有巡游出租汽车停车场（站）的，巡游出租汽车应当在停车场（站）内停车待租，并遵守停车场（站）的有关规定；
（十）未经乘客同意不得搭载他人乘车；
（十一）巡游出租汽车按照计程计价设备显示金额收取车费，使用符合税务部门规定的发票，按照规定使用顶灯、计程计价设备等服务设施；
（十二）提示乘客下车时带好随身物品，对遗失在运营车辆上的物品应当及时归还或者上交公安机关、所在经营企业；
（十三）对需要帮助的乘客提供必要的乘车服务；
（十四）严格遵守道路交通安全法律、法规和职业道德；
（十五）不得以欺骗、威胁乘客等方式高额收取费用；
（十六）法律、法规规定的其他要求。
分项义务 · 「出租汽车驾驶员应当遵守下列规定：」
-/
def check_b03e8c085231_33 := review .obligation 16
theorem rule_b03e8c085231_33 (xs : List Item) :
    check_b03e8c085231_33 xs = .unmet ↔ xs.length = 16 ∧ Item.no ∈ xs :=
  finding_iff .obligation 16 xs
example : check_b03e8c085231_33 (.no :: List.replicate 15 .unknown) = .unmet := by decide
example : check_b03e8c085231_33 (List.replicate 16 .yes) = .clear := by decide
example : check_b03e8c085231_33 (List.replicate 16 .unknown) = .pending := by decide
example : check_b03e8c085231_33 (List.replicate 15 .no) = .wrongCount := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第三十四条　从事巡游出租汽车运营的驾驶员在服务过程中，应当遵守下列规定：
（一）在车辆空车待租状态下，不得在得知乘客去向后拒绝载客，不得在乘客集散点或者路边待租时拒绝载客；
（二）接受电召等预约服务后，应当按照承诺提供服务；
（三）不得以其他非正当理由拒绝载客。
分项义务 · 「从事巡游出租汽车运营的驾驶员在服务过程中，应当遵守下列规定：」
-/
def check_b03e8c085231_34 := review .obligation 3
theorem rule_b03e8c085231_34 (xs : List Item) :
    check_b03e8c085231_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b03e8c085231_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b03e8c085231_34 (List.replicate 3 .yes) = .clear := by decide
example : check_b03e8c085231_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_b03e8c085231_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第三十五条　从事网络预约出租汽车运营的驾驶员在服务过程中，应当遵守下列规定：
（一）约车成功后主动与乘客联系，确认上车时间、地点等信息；
（二）按照服务平台生成的订单提供运营服务；
（三）不得通过未取得经营许可的网约车平台或者使用未取得车辆运营许可的车辆提供运营服务；
（四）不得巡游揽客，不得在巡游出租汽车停车场（站）排队候客；
（五）法律、法规规定的其他要求。
分项义务 · 「从事网络预约出租汽车运营的驾驶员在服务过程中，应当遵守下列规定：」
-/
def check_b03e8c085231_35 := review .obligation 5
theorem rule_b03e8c085231_35 (xs : List Item) :
    check_b03e8c085231_35 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b03e8c085231_35 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b03e8c085231_35 (List.replicate 5 .yes) = .clear := by decide
example : check_b03e8c085231_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_b03e8c085231_35 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第三十七条　乘客应当文明乘车。有下列情形之一的，出租汽车驾驶员有权拒绝或者终止服务：
（一）携带易燃、易爆、有毒等危害公共安全的物品乘车的；
（二）携带无约束措施的动物乘车，导盲犬除外；
（三）向车外乱扔废弃物，在车内吸烟，损坏、污损车辆或者车载设施设备的；
（四）无看护陪同的醉酒者和精神病患者要求乘车的；
（五）在禁止停车的路段要求乘车，遇红灯停驶时上、下车的；
（六）未按照规定支付车费及过桥、过路等费用的；
（七）乘客的要求违反交通管理、治安管理法律、法规的。
列举情形之一 · 「有下列情形之一的，出租汽车驾驶员有权拒绝或者终止服务：」
-/
def check_b03e8c085231_37 := review .alternative 7
theorem rule_b03e8c085231_37 (xs : List Item) :
    check_b03e8c085231_37 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_b03e8c085231_37 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_b03e8c085231_37 (List.replicate 7 .no) = .clear := by decide
example : check_b03e8c085231_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_b03e8c085231_37 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第三十条　在公共场所利用条幅、旗帜、气球、充气式装置、实物造型等载体形式设置标语、宣传品的，应当符合下列规定：
（一）按照批准的范围、地点、数量、规格、内容和期限设置；
（二）保持整洁美观、内容健康、文字规范、字迹清晰，无破损、无残缺。
违反前款规定的，责令限期清理或者采取其他补救措施。
分项义务 · 「在公共场所利用条幅、旗帜、气球、充气式装置、实物造型等载体形式设置标语、宣传品的，应当符合下列规定：」
-/
def check_19bd959a2791_30 := review .obligation 2
theorem rule_19bd959a2791_30 (xs : List Item) :
    check_19bd959a2791_30 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_19bd959a2791_30 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_19bd959a2791_30 (List.replicate 2 .yes) = .clear := by decide
example : check_19bd959a2791_30 (List.replicate 2 .unknown) = .pending := by decide
example : check_19bd959a2791_30 (List.replicate 1 .no) = .wrongCount := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第二条　本条例适用于本市行政区域内市政设施的规划、建设、使用、维修养护及其管理活动。
地域和事项 · 「本条例适用于本市行政区域内市政设施的规划、建设、使用、维修养护及其管理活动。」
-/
def domain_232aed0c9b24_2 : Domain := ⟨"吉林省", "长春市", "市政设施的规划、建设、使用、维修养护及其管理活动", false⟩
def check_232aed0c9b24_2 := route domain_232aed0c9b24_2
theorem rule_232aed0c9b24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_232aed0c9b24_2 p c fact other = .included ↔ territory domain_232aed0c9b24_2 p c ∧
    fact domain_232aed0c9b24_2.subject = .yes ∧ (domain_232aed0c9b24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_232aed0c9b24_2 p c fact other
example : check_232aed0c9b24_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_232aed0c9b24_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_232aed0c9b24_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第二十三条　经批准挖掘城市道路的单位和个人应当遵守下列规定：
（一）在挖掘现场公示挖掘许可证；
（二）按照批准的位置、面积、用途、期限挖掘，需要移动位置、扩大面积、延长时间的，应当提前办理变更审批手续；
（三）挖掘现场应当设置护栏、明显标志等安全防护设施；
（四）挖掘施工发现不明的地下管线、构筑物和文物等，应当立即停止挖掘，报有关部门处理；
（五）挖掘施工竣工后，应当及时拆除障碍物，清理平整场地，通知市政设施主管部门检查验收；
（六）服从有关部门依法做出的变更或者中止挖掘许可的决定。
分项义务 · 「经批准挖掘城市道路的单位和个人应当遵守下列规定：」
-/
def check_232aed0c9b24_23 := review .obligation 6
theorem rule_232aed0c9b24_23 (xs : List Item) :
    check_232aed0c9b24_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_232aed0c9b24_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_232aed0c9b24_23 (List.replicate 6 .yes) = .clear := by decide
example : check_232aed0c9b24_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_232aed0c9b24_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第三十一条　在城市道路上，禁止下列行为：
（一）擅自占用、挖掘；
（二）擅自进行有损道路设施的各种作业；
（三）擅自在道路上摆摊设亭，开办市场；
（四）擅自行驶履带车、铁轮车、超重、超高、超长车；
（五）擅自在人行道上行驶、停放机动车、畜力车；
（六）在非指定路段上停放、清洗、练试、修理机动车；
（七）机动车在非指定的城市道路上试刹车；
（八）擅自建设建筑物、构筑物；
（九）擅自在道路及其设施上设置、悬挂、张贴广告或标语；
（十）擅自取消缘石坡道和盲道；
（十一）搅拌混凝土和砂浆；
（十二）排放污水、倾倒垃圾、渣土以及撒漏其他固体、流体物质；
（十三）其他侵占、损害城市道路设施的行为。
分项禁止 · 「在城市道路上，禁止下列行为：」
-/
def check_232aed0c9b24_31 := review .prohibition 13
theorem rule_232aed0c9b24_31 (xs : List Item) :
    check_232aed0c9b24_31 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_232aed0c9b24_31 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_232aed0c9b24_31 (List.replicate 13 .no) = .clear := by decide
example : check_232aed0c9b24_31 (List.replicate 13 .unknown) = .pending := by decide
example : check_232aed0c9b24_31 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第二条　本市行政区域内的房屋登记，适用本条例。
地域和事项 · 「本市行政区域内的房屋登记，适用本条例。」
-/
def domain_d00e61dcbfa1_2 : Domain := ⟨"吉林省", "长春市", "的房屋登记", false⟩
def check_d00e61dcbfa1_2 := route domain_d00e61dcbfa1_2
theorem rule_d00e61dcbfa1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d00e61dcbfa1_2 p c fact other = .included ↔ territory domain_d00e61dcbfa1_2 p c ∧
    fact domain_d00e61dcbfa1_2.subject = .yes ∧ (domain_d00e61dcbfa1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d00e61dcbfa1_2 p c fact other
example : check_d00e61dcbfa1_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_d00e61dcbfa1_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d00e61dcbfa1_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第八条　申请房屋登记，应当由有关当事人共同申请。
有下列情形之一的，可以单方申请：
（一）依法建造房屋取得房屋权利的；
（二）经公证的继承、遗赠、赠与、买卖取得房屋权利的；
（三）因人民法院、仲裁委员会生效的法律文书取得房屋权利的；
（四）有本条例所列变更登记情形之一的；
（五）房屋灭失的；
（六）放弃房屋权利的；
（七）法律、法规规定的其他情形。
因协议离婚分割房屋权利的，权利人可以凭离婚证书、民政部门备案的财产分割协议书单方申请房屋登记。
列举情形之一 · 「有下列情形之一的，可以单方申请：」
-/
def check_d00e61dcbfa1_8 := review .alternative 7
theorem rule_d00e61dcbfa1_8 (xs : List Item) :
    check_d00e61dcbfa1_8 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_d00e61dcbfa1_8 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_d00e61dcbfa1_8 (List.replicate 7 .no) = .clear := by decide
example : check_d00e61dcbfa1_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_8 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第二十四条　有下列情形之一的，登记机构不予登记：
（一）未依法取得土地使用权证明、规划许可的；
（二）申请人不能提供合法有效的房屋权属证明材料的；
（三）申请登记事项与房屋登记簿记载冲突的；
（四）被依法查封或者限制房屋权利的；
（五）申请人申请登记的权属内容与权利来源证明材料不一致的；
（六）房屋已被依法征收、没收，原权利人申请登记的；
（七）申请登记房屋不能特定或者不具有独立利用价值的；
（八）法律、法规和本条例规定的其他情形。
在房屋拆迁冻结期限内的继承、初始登记、法院裁判、仲裁裁决、房改售房、企业改制等情形准予登记。
列举情形之一 · 「有下列情形之一的，登记机构不予登记：」
-/
def check_d00e61dcbfa1_24 := review .alternative 8
theorem rule_d00e61dcbfa1_24 (xs : List Item) :
    check_d00e61dcbfa1_24 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_d00e61dcbfa1_24 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_d00e61dcbfa1_24 (List.replicate 8 .no) = .clear := by decide
example : check_d00e61dcbfa1_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_24 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第二十六条　依法建造房屋申请房屋所有权初始登记，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）土地使用权证明；
（四）建设工程符合规划的证明；
（五）房屋已竣工的证明；
（六）房屋测绘报告；
（七）其他必要材料。
分项义务 · 「依法建造房屋申请房屋所有权初始登记，应当提交下列材料：」
-/
def check_d00e61dcbfa1_26 := review .obligation 7
theorem rule_d00e61dcbfa1_26 (xs : List Item) :
    check_d00e61dcbfa1_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d00e61dcbfa1_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_26 (List.replicate 7 .yes) = .clear := by decide
example : check_d00e61dcbfa1_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第三十六条　以房屋设定抵押，申请抵押权登记的，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）主债权合同；
（四）抵押合同；
（五）房屋所有权证书；
（六）土地使用权证明；
（七）其他必要材料。
以居民住宅房屋和独立成幢且有多个所有权人的非住宅房屋申请抵押权登记的，可以不提交土地使用权证明。
分项义务 · 「以房屋设定抵押，申请抵押权登记的，应当提交下列材料：」
-/
def check_d00e61dcbfa1_36 := review .obligation 7
theorem rule_d00e61dcbfa1_36 (xs : List Item) :
    check_d00e61dcbfa1_36 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d00e61dcbfa1_36 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_36 (List.replicate 7 .yes) = .clear := by decide
example : check_d00e61dcbfa1_36 (List.replicate 7 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_36 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第三十七条　以在建房屋设立抵押权登记的，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）主债权合同；
（四）抵押合同；
（五）土地使用权证明；
（六）建设工程规划许可证；
（七）建筑工程施工许可证；
（八）其他必要材料。
分项义务 · 「以在建房屋设立抵押权登记的，应当提交下列材料：」
-/
def check_d00e61dcbfa1_37 := review .obligation 8
theorem rule_d00e61dcbfa1_37 (xs : List Item) :
    check_d00e61dcbfa1_37 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d00e61dcbfa1_37 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_37 (List.replicate 8 .yes) = .clear := by decide
example : check_d00e61dcbfa1_37 (List.replicate 8 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_37 (List.replicate 7 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第四十三条　申请抵押权注销登记，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）房屋他项权证书；
（四）证明房屋抵押权消灭的材料；
（五）其他必要材料。
分项义务 · 「申请抵押权注销登记，应当提交下列材料：」
-/
def check_d00e61dcbfa1_43 := review .obligation 5
theorem rule_d00e61dcbfa1_43 (xs : List Item) :
    check_d00e61dcbfa1_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d00e61dcbfa1_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_43 (List.replicate 5 .yes) = .clear := by decide
example : check_d00e61dcbfa1_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第四十四条　已经登记的在建房屋抵押权变更、转让或者消灭的，申请变更登记、转移登记、注销登记，当事人应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）登记证明；
（四）证明在建房屋抵押权发生变更、转移或者消灭的材料；
（五）其他必要材料。
分项义务 · 「已经登记的在建房屋抵押权变更、转让或者消灭的，申请变更登记、转移登记、注销登记，当事人应当提交下列材料：」
-/
def check_d00e61dcbfa1_44 := review .obligation 5
theorem rule_d00e61dcbfa1_44 (xs : List Item) :
    check_d00e61dcbfa1_44 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d00e61dcbfa1_44 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_44 (List.replicate 5 .yes) = .clear := by decide
example : check_d00e61dcbfa1_44 (List.replicate 5 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_44 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第四十五条　以房屋设定最高额抵押，申请最高额抵押权登记的，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）房屋所有权证书；
（四）土地使用权证明；
（五）最高额抵押合同；
（六）一定期间内将要连续发生的债权的合同或者其他登记原因证明材料；
（七）其他必要材料。
分项义务 · 「以房屋设定最高额抵押，申请最高额抵押权登记的，应当提交下列材料：」
-/
def check_d00e61dcbfa1_45 := review .obligation 7
theorem rule_d00e61dcbfa1_45 (xs : List Item) :
    check_d00e61dcbfa1_45 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d00e61dcbfa1_45 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_45 (List.replicate 7 .yes) = .clear := by decide
example : check_d00e61dcbfa1_45 (List.replicate 7 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_45 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第四十六条　当事人将最高额抵押权设立前已存在债权转入最高额抵押担保的债权范围，申请登记的，应当提交下列材料：
（一）已存在债权的合同；
（二）抵押人与抵押权人同意将该债权纳入最高额抵押权担保范围的书面材料。
分项义务 · 「当事人将最高额抵押权设立前已存在债权转入最高额抵押担保的债权范围，申请登记的，应当提交下列材料：」
-/
def check_d00e61dcbfa1_46 := review .obligation 2
theorem rule_d00e61dcbfa1_46 (xs : List Item) :
    check_d00e61dcbfa1_46 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_d00e61dcbfa1_46 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_46 (List.replicate 2 .yes) = .clear := by decide
example : check_d00e61dcbfa1_46 (List.replicate 2 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_46 (List.replicate 1 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第四十九条　申请最高额抵押权变更登记，抵押人和抵押权人应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）房屋他项权证书；
（四）最高额抵押权担保的债权尚未确定的证明材料；
（五）最高额抵押权发生变更的证明材料；
（六）其他必要材料。
因最高债权额、债权确定的期间发生变更申请变更登记的，还应当提交其他抵押权人书面同意文件。
分项义务 · 「申请最高额抵押权变更登记，抵押人和抵押权人应当提交下列材料：」
-/
def check_d00e61dcbfa1_49 := review .obligation 6
theorem rule_d00e61dcbfa1_49 (xs : List Item) :
    check_d00e61dcbfa1_49 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d00e61dcbfa1_49 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_49 (List.replicate 6 .yes) = .clear := by decide
example : check_d00e61dcbfa1_49 (List.replicate 6 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_49 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第五十条　最高额抵押权担保的债权确定前，最高额抵押权发生转移，申请最高额抵押权转移登记的，转让人和受让人应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）房屋他项权证书；
（四）最高额抵押权担保的债权尚未确定的证明材料；
（五）最高额抵押权发生转移的证明材料；
（六）其他必要材料。
最高额抵押权担保的债权确定前，债权人转让部分债权的，除当事人另有约定外，登记机构不得办理最高额抵押权转移登记。当事人约定最高额抵押权随同部分债权的转让而转移的，应当在办理最高额抵押权确定登记之后，依据本条例第四十一条的规定办理抵押权转移登记。
分项义务 · 「最高额抵押权担保的债权确定前，最高额抵押权发生转移，申请最高额抵押权转移登记的，转让人和受让人应当提交下列材料：」
-/
def check_d00e61dcbfa1_50 := review .obligation 6
theorem rule_d00e61dcbfa1_50 (xs : List Item) :
    check_d00e61dcbfa1_50 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d00e61dcbfa1_50 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_50 (List.replicate 6 .yes) = .clear := by decide
example : check_d00e61dcbfa1_50 (List.replicate 6 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_50 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第五十一条　经依法登记的最高额抵押权担保的债权确定，申请最高额抵押权确定登记的，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）房屋他项权证书；
（四）最高额抵押权担保的债权已经确定的证明材料；
（五）其他必要材料。
分项义务 · 「经依法登记的最高额抵押权担保的债权确定，申请最高额抵押权确定登记的，应当提交下列材料：」
-/
def check_d00e61dcbfa1_51 := review .obligation 5
theorem rule_d00e61dcbfa1_51 (xs : List Item) :
    check_d00e61dcbfa1_51 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d00e61dcbfa1_51 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_51 (List.replicate 5 .yes) = .clear := by decide
example : check_d00e61dcbfa1_51 (List.replicate 5 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_51 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第五十三条　在房屋上设立地役权的，当事人可以申请地役权登记。
申请地役权登记的，申请人应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）房屋所有权证书；
（四）设定地役权的合同；
（五）其他必要材料。
分项义务 · 「申请地役权登记的，申请人应当提交下列材料：」
-/
def check_d00e61dcbfa1_53 := review .obligation 5
theorem rule_d00e61dcbfa1_53 (xs : List Item) :
    check_d00e61dcbfa1_53 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d00e61dcbfa1_53 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_53 (List.replicate 5 .yes) = .clear := by decide
example : check_d00e61dcbfa1_53 (List.replicate 5 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_53 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第五十六条　有下列情形之一的，当事人可以申请预告登记：
（一）预购商品房的；
（二）以预购商品房设定抵押的；
（三）房屋所有权转让、抵押的；
（四）法律、法规规定的其他情形。
预告登记后，未经预告登记的权利人书面同意，处分该房屋申请登记的，登记机构不予办理。
预告登记后，债权消灭或者自能够进行相应的房屋登记之日起三个月内，当事人未申请登记的，预告登记失效；当事人在办理相应房屋登记时，应当同时申请注销预告登记。
列举情形之一 · 「有下列情形之一的，当事人可以申请预告登记：」
-/
def check_d00e61dcbfa1_56 := review .alternative 4
theorem rule_d00e61dcbfa1_56 (xs : List Item) :
    check_d00e61dcbfa1_56 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_d00e61dcbfa1_56 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_d00e61dcbfa1_56 (List.replicate 4 .no) = .clear := by decide
example : check_d00e61dcbfa1_56 (List.replicate 4 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_56 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
