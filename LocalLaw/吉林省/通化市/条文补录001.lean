import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文
第四十二条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_85df2b7f3237_42 := reached 20240801
theorem rule_85df2b7f3237_42 (d : Nat) (h : check_85df2b7f3237_42 d) (later : Nat) (le : d ≤ later) :
    check_85df2b7f3237_42 later := reached_later h le
example : ¬ check_85df2b7f3237_42 20240731 ∧ check_85df2b7f3237_42 20240801 := by
  unfold check_85df2b7f3237_42 reached
  decide

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文
第四十六条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_34d62b761880_46 := reached 20200101
theorem rule_34d62b761880_46 (d : Nat) (h : check_34d62b761880_46 d) (later : Nat) (le : d ≤ later) :
    check_34d62b761880_46 later := reached_later h le
example : ¬ check_34d62b761880_46 20191231 ∧ check_34d62b761880_46 20200101 := by
  unfold check_34d62b761880_46 reached
  decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第三十六条　建设单位应当在物业服务用房备案、划分物业管理区域后，新建物业出售前，通过招投标方式选聘前期物业服务人，签订书面前期物业服务合同。
投标人少于三个或者住宅规模较小的，经县级人民政府物业主管部门批准，可以采用协议方式选聘前期物业服务人。采用协议方式选聘前期物业服务人的住宅规模标准由市人民政府物业主管部门确定并公布。
前期物业服务合同签订之日起十五日内，建设单位应当将前期物业服务合同报送物业所在地的街道办事处、乡镇人民政府备案。
建设单位在出售物业前，应当制定临时管理规约，并报送物业所在地的街道办事处、乡镇人民政府备案。临时管理规约不得侵害物业买受人的合法权益。
日数余量 · 「十五日内」
-/
def check_60b93c32470a_36 := remaining .day 15
theorem rule_60b93c32470a_36 (used : Nat) :
    (∃ r : Int, check_60b93c32470a_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_60b93c32470a_36 .day 14, check_60b93c32470a_36 .day 15, check_60b93c32470a_36 .day 16, check_60b93c32470a_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第三十九条　建设单位通过招投标方式选聘前期物业服务人时，应当在发布招标公告或者发出投标邀请书的十日前，向物业项目所在地的市、县（市）人民政府物业主管部门备案。
物业主管部门发现招标有违反法律法规规定的，应当及时责令招标人改正。
建设单位应当自确定中标人之日起十五日内，向市、县（市）人民政府物业主管部门提交招标投标情况的书面报告。
日数余量 · 「自确定中标人之日起十五日内」
-/
def check_60b93c32470a_39 := remaining .day 15
theorem rule_60b93c32470a_39 (used : Nat) :
    (∃ r : Int, check_60b93c32470a_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_60b93c32470a_39 .day 14, check_60b93c32470a_39 .day 15, check_60b93c32470a_39 .day 16, check_60b93c32470a_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第六十七条　违反本条例第十二条规定，建设单位在物业管理区域内未按照规定配置物业服务用房的，由县级人民政府物业主管部门责令限期改正，给予警告，没收违法所得，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_60b93c32470a_67 := inBand 10000000 50000000
theorem rule_60b93c32470a_67 (fen : Nat) :
    check_60b93c32470a_67 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_60b93c32470a_67 9999999, check_60b93c32470a_67 10000000, check_60b93c32470a_67 50000000, check_60b93c32470a_67 50000001) =
    (false, true, true, false) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第六十八条　违反本条例第十三条第三款规定，未经业主大会决定或者业主共同决定，改变物业服务用房用途的，由县级人民政府物业主管部门责令限期改正，给予警告，处一万元以上十万元以下罚款；转让和抵押物业服务用房的，由县级人民政府物业主管部门责令限期改正，给予警告，对单位处五万元以上二十万元以下罚款，对个人处一千元以上一万元以下罚款；有收益的，所得收益用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主共同决定使用；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_60b93c32470a_68 := inBand 1000000 10000000
theorem rule_60b93c32470a_68 (fen : Nat) :
    check_60b93c32470a_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_60b93c32470a_68 999999, check_60b93c32470a_68 1000000, check_60b93c32470a_68 10000000, check_60b93c32470a_68 10000001) =
    (false, true, true, false) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第七十条　违反本条例第三十六条第四款规定，建设单位未按照规定将临时管理规约报送备案的，由县级人民政府物业主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_60b93c32470a_70 := inBand 500000 1000000
theorem rule_60b93c32470a_70 (fen : Nat) :
    check_60b93c32470a_70 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_60b93c32470a_70 499999, check_60b93c32470a_70 500000, check_60b93c32470a_70 1000000, check_60b93c32470a_70 1000001) =
    (false, true, true, false) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第七十二条　违反本条例第四十五条第一款第一项至第五项规定，物业服务人提供物业服务未遵守相关规定的，由县级人民政府物业主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_60b93c32470a_72 := inBand 100000 500000
theorem rule_60b93c32470a_72 (fen : Nat) :
    check_60b93c32470a_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_60b93c32470a_72 99999, check_60b93c32470a_72 100000, check_60b93c32470a_72 500000, check_60b93c32470a_72 500001) =
    (false, true, true, false) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第七十三条　违反本条例第四十五条第二款规定，物业服务人采取停止供电、供水、供热、供燃气以及限制业主进出小区、入户的方式催交物业费的，由县级人民政府物业主管部门责令限期改正，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_60b93c32470a_73 := inBand 500000 3000000
theorem rule_60b93c32470a_73 (fen : Nat) :
    check_60b93c32470a_73 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_60b93c32470a_73 499999, check_60b93c32470a_73 500000, check_60b93c32470a_73 3000000, check_60b93c32470a_73 3000001) =
    (false, true, true, false) := by decide

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文
第七十四条　违反本条例规定，有下列行为的，按照以下规定给予处罚：
（一）违反本条例第五十三条第一款第一项规定，擅自变动建筑主体和承重结构的，由市、县（市）人民政府住房和城乡建设部门责令改正，处五万元以上十万元以下罚款；
（二）违反本条例第五十三条第一款第二项规定，违法搭建建筑物、构筑物或者私挖地下空间的，由城市管理行政执法部门责令改正，并依法给予处罚；
（三）违反本条例第五十三条第一款第三项规定，占用、堵塞、封闭消防车通道、疏散通道、安全出口，损毁消防设施设备的，由县级以上人民政府消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款；
（四）违反本条例第五十三条第一款第四项规定，违反规定制造、储存、使用、处置爆炸性、毒害性、放射性、腐蚀性物质或者传染病病原体等危险物质的，由公安机关依法予以处罚；
（五）违反本条例第五十三条第一款第五项规定，违反规定制造噪声干扰他人正常生活的，由公安机关依法予以处罚；
（六）违反本条例第五十三条第一款第六项规定，侵占、毁坏公共绿地、树木和绿化设施的，由城市管理行政执法部门责令改正，处二百元以上二千元以下罚款；
（七）违反本条例第五十三条第一款第七项规定，饲养动物干扰他人正常生活或者放任动物恐吓他人的，由公安机关依法予以处罚；
（八）违反本条例第五十三条第一款第八项规定，从建筑物中抛掷物品的，由公安机关依法予以处罚；
（九）违反本条例第五十三条第一款第九项规定，违反规定出租房屋的，由公安机关依法予以处罚；
（十）违反本条例第五十三条第一款第十项规定，违反规定私拉电线电缆为电动车辆充电的，由公安、应急、消防救援、电力等部门按照各自职责依法予以处置；
（十一）违反本条例第五十三条第一款第十一项规定，破坏、侵占人民防空设施的，由人民防空主管部门责令改正，并依法予以处罚；
（十二）违反本条例第五十三条第一款第十二项、第十三项、第十四项规定，未经业主大会决定或者业主共同决定，擅自改变物业管理区域内按照规划建设的公共建筑和共用设施用途，或者擅自利用物业共用部位、共用设施设备进行经营，或者擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益的，由县级人民政府物业主管部门责令限期改正，给予警告，对单位处五万元以上二十万元以下罚款；对个人处一千元以上一万元以下罚款；有收益的，所得收益用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主共同决定使用；
前款行为给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_60b93c32470a_74 := inBand 5000000 10000000
theorem rule_60b93c32470a_74 (fen : Nat) :
    check_60b93c32470a_74 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_60b93c32470a_74 4999999, check_60b93c32470a_74 5000000, check_60b93c32470a_74 10000000, check_60b93c32470a_74 10000001) =
    (false, true, true, false) := by decide

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文
第九条　养犬人应当自首次领取狂犬病免疫证明之日起十五日内向城市管理行政执法部门申请办理养犬登记。
个人养犬的，应当携犬并持下列材料办理养犬登记：
（一）本人居民身份证；
（二）房产证明或者房屋租赁合同；
（三）犬只狂犬病免疫证明。
单位养犬的，应当携犬并持下列材料办理养犬登记：
（一）单位营业执照或者统一社会信用代码证；
（二）单位负责人的身份证明；
（三）饲养犬只的场所、设施证明；
（四）犬只狂犬病免疫证明。
城市管理行政执法部门自收到申请材料之日起五个工作日内作出决定。符合条件的，应当予以登记，发放养犬登记证和智能犬只识别牌，根据自愿原则为犬只植入电子识别标识，智能犬只识别牌和电子识别标识成本费用由养犬人承担；不符合条件的，不予登记，书面说明理由，并告知申请人于十五日内将犬只自行处理或者送至犬只留检场所。
日数余量 · 「自首次领取狂犬病免疫证明之日起十五日内」
-/
def check_d1a1f976935f_9 := remaining .day 15
theorem rule_d1a1f976935f_9 (used : Nat) :
    (∃ r : Int, check_d1a1f976935f_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d1a1f976935f_9 .day 14, check_d1a1f976935f_9 .day 15, check_d1a1f976935f_9 .day 16, check_d1a1f976935f_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文
第十条　有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，持养犬登记证及相关材料向城市管理行政执法部门申请办理变更或者注销登记：
（一）转让或者赠予犬只的，变更后的养犬人应当与原养犬人共同办理养犬变更登记；
（二）养犬人的住址、联系方式变更的，应当在变更后，办理养犬变更登记；
（三）放弃饲养犬只的，应当将犬只送交留检场所，并办理养犬注销登记；
（四）犬只死亡的，应当办理养犬注销登记。
任一情形 · 「有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，持养犬登记证及相关材料向城市管理行政执法部门申请办理变更或者注销登记：」
-/
def check_d1a1f976935f_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d1a1f976935f_10 (x1 x2 x3 x4 : Bool) :
    check_d1a1f976935f_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d1a1f976935f_10, and_assoc]
example : (check_d1a1f976935f_10 false false false false, check_d1a1f976935f_10 false false false true, check_d1a1f976935f_10 true false false false) =
    (false, true, true) := by decide

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文
第十三条　携带外来犬只进入本条例施行区域的，应当遵守本条例规定，同时需要携带免疫证明。无犬只狂犬病免疫证明的，应当在五日内接种狂犬病疫苗；停留时间六个月以上的，应当办理养犬登记。
日数余量 · 「五日内」
-/
def check_d1a1f976935f_13 := remaining .day 5
theorem rule_d1a1f976935f_13 (used : Nat) :
    (∃ r : Int, check_d1a1f976935f_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d1a1f976935f_13 .day 4, check_d1a1f976935f_13 .day 5, check_d1a1f976935f_13 .day 6, check_d1a1f976935f_13 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文
第十七条　禁止下列养犬行为：
（一）放任犬吠影响他人正常生活；
（二）放任、驱使犬只恐吓、伤害他人；
（三）在公共通道、楼道、楼顶、绿地、地下室等公共区域饲养犬只；
（四）遗弃、虐待犬只；
（五）法律法规规定不得实施的其他行为。
禁止行为 · 「禁止下列养犬行为：」
-/
def check_d1a1f976935f_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d1a1f976935f_17 (x1 x2 x3 x4 x5 : Bool) :
    check_d1a1f976935f_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d1a1f976935f_17, and_assoc]
example : (check_d1a1f976935f_17 false false false false false, check_d1a1f976935f_17 false false false false true, check_d1a1f976935f_17 true false false false false) =
    (false, true, true) := by decide

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文
第二十九条　违反本条例第八条、第十三条规定，犬只未接受狂犬病免疫接种或者免疫有效期限届满未重新免疫接种，以及携带无犬只免疫证明的外来犬只未在规定期限内免疫接种的，由县级以上地方人民政府农业农村主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由县级以上地方人民政府农业农村主管部门委托动物诊疗机构代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_d1a1f976935f_29 := inBand 100000 500000
theorem rule_d1a1f976935f_29 (fen : Nat) :
    check_d1a1f976935f_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d1a1f976935f_29 99999, check_d1a1f976935f_29 100000, check_d1a1f976935f_29 500000, check_d1a1f976935f_29 500001) =
    (false, true, true, false) := by decide

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文
第三十条　违反本条例第九条、第十条、第十一条第三款、第十二条、第十三条规定，未办理养犬登记、变更登记或者登记有效期届满前未办理养犬延续登记的，智能犬只识别牌损毁或者遗失未按时换发、补发的，以及携带外来犬只停留时间六个月以上未办理养犬登记的，由城市管理行政执法部门责令限期改正；逾期未改正的，没收犬只，并处二百元以上五百元以下罚款。
违反本条例第十一条第二款规定，伪造、变造或者使用伪造、变造犬只狂犬病免疫证明、养犬登记证、智能犬只识别牌、犬只电子识别标识的，由公安机关依照《中华人民共和国治安管理处罚法》有关规定予以处罚。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d1a1f976935f_30 := inBand 20000 50000
theorem rule_d1a1f976935f_30 (fen : Nat) :
    check_d1a1f976935f_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d1a1f976935f_30 19999, check_d1a1f976935f_30 20000, check_d1a1f976935f_30 50000, check_d1a1f976935f_30 50001) =
    (false, true, true, false) := by decide

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文
第三十九条　养犬管理相关部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）无正当理由不予办理或者未在规定的期限内办理犬只登记、变更、注销手续的；
（二）对犬只免疫、检疫、诊疗许可、疫情监测工作组织不力，造成严重后果的；
（三）对举报、发现的依法应当处罚、处理的违法养犬行为未予处罚、处理，造成严重后果的；
（四）其他未依照本条例规定履行职责的行为。
任一情形 · 「养犬管理相关部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_d1a1f976935f_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d1a1f976935f_39 (x1 x2 x3 x4 : Bool) :
    check_d1a1f976935f_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d1a1f976935f_39, and_assoc]
example : (check_d1a1f976935f_39 false false false false, check_d1a1f976935f_39 false false false true, check_d1a1f976935f_39 true false false false) =
    (false, true, true) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第十七条　在准保护区内，禁止下列行为：
（一）新建、扩建严重污染水环境的建设项目；改建增加排污量的建设项目；
（二）擅自围垦、填埋、筑坝造塘、占用湿地，改变湿地用途，非法采挖湿地中的泥炭；
（三）采砂；
（四）探矿、采矿；
（五）使用剧毒农药灭鼠、灭虫；
（六）丢弃农药、农药包装物或者清洗施药器械；
（七）破坏水源涵养林、护岸林，擅自采伐林木，毁林、毁草开垦以及其他破坏植被的活动；
（八）以炸鱼、电鱼、毒鱼等方式捕杀鱼类；
（九）法律法规禁止的其他行为。
禁止行为 · 「在准保护区内，禁止下列行为：」
-/
def check_b376b9c9558a_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_b376b9c9558a_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_b376b9c9558a_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_b376b9c9558a_17, and_assoc]
example : (check_b376b9c9558a_17 false false false false false false false false false, check_b376b9c9558a_17 false false false false false false false false true, check_b376b9c9558a_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第三十八条　以拖延、围堵、滞留执法人员等方式拒绝、阻挠生态环境主管部门或者其他依法行使监督管理权的部门的监督检查，或者在接受监督检查时弄虚作假的，由生态环境主管部门或者其他依法行使监督管理权的部门责令改正，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_b376b9c9558a_38 := inBand 2000000 20000000
theorem rule_b376b9c9558a_38 (fen : Nat) :
    check_b376b9c9558a_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b376b9c9558a_38 1999999, check_b376b9c9558a_38 2000000, check_b376b9c9558a_38 20000000, check_b376b9c9558a_38 20000001) =
    (false, true, true, false) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第三十九条　违反本条例第十二条第二款规定，由设置标志或者设施的部门责令停止违法行为，限期恢复原状；逾期不恢复的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b376b9c9558a_39 := inBand 100000 500000
theorem rule_b376b9c9558a_39 (fen : Nat) :
    check_b376b9c9558a_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b376b9c9558a_39 99999, check_b376b9c9558a_39 100000, check_b376b9c9558a_39 500000, check_b376b9c9558a_39 500001) =
    (false, true, true, false) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第四十二条　违反本条例第十七条第五项、第六项规定，由市、县、区人民政府农业农村部门责令停止违法行为，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b376b9c9558a_42 := inBand 5000000 10000000
theorem rule_b376b9c9558a_42 (fen : Nat) :
    check_b376b9c9558a_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b376b9c9558a_42 4999999, check_b376b9c9558a_42 5000000, check_b376b9c9558a_42 10000000, check_b376b9c9558a_42 10000001) =
    (false, true, true, false) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第四十五条　违反本条例第十八条规定，由市、县、区人民政府水行政部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦或者开发面积，可以对单位处每平方米二元以上十元以下罚款，对个人处每平方米一元以上二元以下罚款。
罚款区间 · 「二元以上十元以下罚款」
-/
def check_b376b9c9558a_45 := inBand 200 1000
theorem rule_b376b9c9558a_45 (fen : Nat) :
    check_b376b9c9558a_45 fen = true ↔ 200 ≤ fen ∧ fen - 200 ≤ 800 :=
  offset_iff 200 1000 fen (by decide)
example : (check_b376b9c9558a_45 199, check_b376b9c9558a_45 200, check_b376b9c9558a_45 1000, check_b376b9c9558a_45 1001) =
    (false, true, true, false) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第四十六条　违反本条例第十九条第一款第一项规定，由市、县、区人民政府责令限期拆除，处十万元以上五十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下罚款，并可以责令停产整治。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_b376b9c9558a_46 := inBand 10000000 50000000
theorem rule_b376b9c9558a_46 (fen : Nat) :
    check_b376b9c9558a_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_b376b9c9558a_46 9999999, check_b376b9c9558a_46 10000000, check_b376b9c9558a_46 50000000, check_b376b9c9558a_46 50000001) =
    (false, true, true, false) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第四十八条　违反本条例第十九条第一款第四项规定，由市、县、区人民政府农业农村部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款。
违反本条例第十九条第一款第五项规定，由市、县、区人民政府农业农村部门责令停止违法行为，处十万元以上五十万元以下罚款，并报有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b376b9c9558a_48 := inBand 5000000 10000000
theorem rule_b376b9c9558a_48 (fen : Nat) :
    check_b376b9c9558a_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b376b9c9558a_48 4999999, check_b376b9c9558a_48 5000000, check_b376b9c9558a_48 10000000, check_b376b9c9558a_48 10000001) =
    (false, true, true, false) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第四十九条　违反本条例第十九条第一款第六项规定，由渔政渔港监督管理机构责令停止违法行为，处二万元以上五万元以下罚款。
违反本条例第十九条第一款第七项规定，由市人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，依据法律、行政法规相关规定进行处罚。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_b376b9c9558a_49 := inBand 2000000 5000000
theorem rule_b376b9c9558a_49 (fen : Nat) :
    check_b376b9c9558a_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_b376b9c9558a_49 1999999, check_b376b9c9558a_49 2000000, check_b376b9c9558a_49 5000000, check_b376b9c9558a_49 5000001) =
    (false, true, true, false) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第五十一条　违反本条例第十七条第一项、第十九条第一款第二项、第二十条第一款第一项规定，由市人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_b376b9c9558a_51 := inBand 10000000 50000000
theorem rule_b376b9c9558a_51 (fen : Nat) :
    check_b376b9c9558a_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_b376b9c9558a_51 9999999, check_b376b9c9558a_51 10000000, check_b376b9c9558a_51 50000000, check_b376b9c9558a_51 50000001) =
    (false, true, true, false) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第五十二条　违反本条例第二十条第一款第二项、第三项、第四项规定，由市人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_b376b9c9558a_52 := inBand 2000000 10000000
theorem rule_b376b9c9558a_52 (fen : Nat) :
    check_b376b9c9558a_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b376b9c9558a_52 1999999, check_b376b9c9558a_52 2000000, check_b376b9c9558a_52 10000000, check_b376b9c9558a_52 10000001) =
    (false, true, true, false) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文
第十八条　市、区人民政府应当在作出房屋征收决定后3日内予以公告，房屋征收决定自公告之日起生效。公告应当载明以下内容：
（一）征收的目的和依据；
（二）征收的地点和范围；
（三）征收补偿方案；
（四）达不成协议或者被征收人不明确的处理办法；
（五）申请行政复议、行政诉讼权利；
（六）房屋征收部门及房屋征收实施单位名称；
（七）征收办公地点和联系方式；
（八）监督举报方式；
（九）其他应当公告的事项。
区人民政府房屋征收决定及征收补偿方案应当报市人民政府房屋征收部门备案。
日数余量 · 「3日内」
-/
def check_bd5c2bb2fe08_18 := remaining .day 3
theorem rule_bd5c2bb2fe08_18 (used : Nat) :
    (∃ r : Int, check_bd5c2bb2fe08_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_bd5c2bb2fe08_18 .day 2, check_bd5c2bb2fe08_18 .day 3, check_bd5c2bb2fe08_18 .day 4, check_bd5c2bb2fe08_18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文
第二十七条　被征收人或者房屋征收部门对评估机构的复核结果有异议的，自收到复核结果之日起10日内，可以向市房地产价格评估专家委员会申请鉴定。
市房地产价格评估专家委员会应当自收到鉴定申请之日起10日内，对申请鉴定评估报告的评估程序、评估依据、评估假设、评估技术路线、评估方法选用、参数选取、评估结果确定方式等评估技术问题进行审核，并出具书面鉴定意见。经评估专家委员会鉴定，评估报告不存在技术问题的，应当维持原评估报告；评估报告存在技术问题的，出具评估报告的评估机构应当在10日内重新出具评估报告。被征收人对补偿仍有异议的，按照本条例第四十七条规定处理。
日数余量 · 「自收到复核结果之日起10日内」
-/
def check_bd5c2bb2fe08_27 := remaining .day 10
theorem rule_bd5c2bb2fe08_27 (used : Nat) :
    (∃ r : Int, check_bd5c2bb2fe08_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_bd5c2bb2fe08_27 .day 9, check_bd5c2bb2fe08_27 .day 10, check_bd5c2bb2fe08_27 .day 11, check_bd5c2bb2fe08_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文
第十一条　拟列入年度立法计划的立法项目，应当开展立法项目评估。常务委员会法制工作机构根据立法项目评估情况，提出年度立法计划草案。
有下列情形之一的，不予列入年度立法计划：
（一）不属于地方立法权限的；
（二）不适应本市经济社会发展和全面深化改革要求的；
（三）立法时机不成熟的；
（四）其他重大原因可能影响立法项目完成的。
任一情形 · 「有下列情形之一的，不予列入年度立法计划：」
-/
def check_1eeca84e8c15_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1eeca84e8c15_11 (x1 x2 x3 x4 : Bool) :
    check_1eeca84e8c15_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1eeca84e8c15_11, and_assoc]
example : (check_1eeca84e8c15_11 false false false false, check_1eeca84e8c15_11 false false false true, check_1eeca84e8c15_11 true false false false) =
    (false, true, true) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文
第五十三条　市人民代表大会及其常务委员会通过的地方性法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。并于批准后十日内在通化市人民政府网站和《通化日报》上刊载，批准后二十日内在常务委员会公报上刊登。
公告应当注明制定机关、通过时间、批准机关、批准时间和施行日期。
市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_1eeca84e8c15_53 := remaining .day 20
theorem rule_1eeca84e8c15_53 (used : Nat) :
    (∃ r : Int, check_1eeca84e8c15_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1eeca84e8c15_53 .day 19, check_1eeca84e8c15_53 .day 20, check_1eeca84e8c15_53 .day 21, check_1eeca84e8c15_53 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文
第二十六条　建设工程竣工验收前，建设单位或者个人应当向城乡规划主管部门提交书面申请、建设工程竣工测绘报告等相关材料办理规划核实手续。
城乡规划主管部门应当自受理规划核实申请之日起十个工作日内，根据规划条件、建设工程规划许可证的要求和监督检查情况进行核实。对符合要求的，出具建设工程规划核实通知书；对不符合要求的，出具整改通知书。建设单位或者个人按照整改通知书的要求整改完毕后，重新申请办理规划核实手续。
建设工程未经规划核实或者经核实不符合规划条件的，建设单位不得组织竣工验收，不动产登记机关不予办理不动产登记手续。
工作日数余量 · 「自受理规划核实申请之日起十个工作日内」
-/
def check_b6e1b55a61ba_26 := remaining .workday 10
theorem rule_b6e1b55a61ba_26 (used : Nat) :
    (∃ r : Int, check_b6e1b55a61ba_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b6e1b55a61ba_26 .workday 9, check_b6e1b55a61ba_26 .workday 10, check_b6e1b55a61ba_26 .workday 11, check_b6e1b55a61ba_26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文
第四十七条　建设单位未在施工现场设置或者不按照建设规划许可内容设置建设工程规划公示牌的，由城乡规划主管部门责令限期改正，逾期不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_b6e1b55a61ba_47 := inBand 500000 1000000
theorem rule_b6e1b55a61ba_47 (fen : Nat) :
    check_b6e1b55a61ba_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b6e1b55a61ba_47 499999, check_b6e1b55a61ba_47 500000, check_b6e1b55a61ba_47 1000000, check_b6e1b55a61ba_47 1000001) =
    (false, true, true, false) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文
第四十八条　建设单位未经城乡规划主管部门验线，擅自开工建设的，由城乡规划主管部门责令停止建设，并处一万元以上二万元以下的罚款。 
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_b6e1b55a61ba_48 := inBand 1000000 2000000
theorem rule_b6e1b55a61ba_48 (fen : Nat) :
    check_b6e1b55a61ba_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_b6e1b55a61ba_48 999999, check_b6e1b55a61ba_48 1000000, check_b6e1b55a61ba_48 2000000, check_b6e1b55a61ba_48 2000001) =
    (false, true, true, false) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文
第四十九条　建设单位未在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料的，由城乡规划主管部门责令限期补报；逾期不补报的，处一万元以上三万元以下的罚款。
对未经验收核实即投入使用的工程项目，由城乡规划主管部门责令当事人暂停使用，限期内未补报竣工验收资料的，处二万元以上五万元以下的罚款。 
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_b6e1b55a61ba_49 := inBand 1000000 3000000
theorem rule_b6e1b55a61ba_49 (fen : Nat) :
    check_b6e1b55a61ba_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b6e1b55a61ba_49 999999, check_b6e1b55a61ba_49 1000000, check_b6e1b55a61ba_49 3000000, check_b6e1b55a61ba_49 3000001) =
    (false, true, true, false) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第十五条　申请从事供热经营的企业应当具备下列条件：
（一）有稳定、安全的热源；
（二）有与其经营规模相适应的资金；
（三）有健全的服务和安全管理制度；
（四）有具备相应从业资格的供热技术人员和安全管理人员；
（五）法律法规规定的其他条件。
全部条件 · 「申请从事供热经营的企业应当具备下列条件：」
-/
def check_46eb281add11_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_46eb281add11_15 (x1 x2 x3 x4 x5 : Bool) :
    check_46eb281add11_15 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_46eb281add11_15, and_assoc]
example : (check_46eb281add11_15 true true true true true, check_46eb281add11_15 true true true true false, check_46eb281add11_15 false true true true true) =
    (true, false, false) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第二十条　热经营企业不得有下列行为：
（一）擅自转让、出租供热经营项目；
（二）擅自将运行的主要供热设施变卖；
（三）擅自停业、歇业、弃管；
（四）擅自转让、移交、接管供热设施、供热区域；
（五）对供热设施不履行养护、维修和更新改造义务；
（六）供热设施不符合环保、节能、安全技术规范和标准要求；
（七）法律法规禁止的其他行为。
禁止行为 · 「热经营企业不得有下列行为：」
-/
def check_46eb281add11_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_46eb281add11_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_46eb281add11_20 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_46eb281add11_20, and_assoc]
example : (check_46eb281add11_20 false false false false false false false, check_46eb281add11_20 false false false false false false true, check_46eb281add11_20 true false false false false false false) =
    (false, true, true) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第二十一条　用户不得有下列行为：
（一）擅自安装循环泵及换热设施；
（二）擅自开启、改动、拆除室外供热设施；
（三）擅自排放供热设施内的热水；
（四）私接供热设施扩大供热面积；
（五）法律法规禁止的其他行为。
禁止行为 · 「用户不得有下列行为：」
-/
def check_46eb281add11_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_46eb281add11_21 (x1 x2 x3 x4 x5 : Bool) :
    check_46eb281add11_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_46eb281add11_21, and_assoc]
example : (check_46eb281add11_21 false false false false false, check_46eb281add11_21 false false false false true, check_46eb281add11_21 true false false false false) =
    (false, true, true) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第二十七条　用户可以申请停止或者恢复用热。用户应当在每年9月30日前到热经营企业办理停止或者恢复整个供热期用热的手续。
有下列情形之一的，用户不得申请停止用热：
（一）非分户控制的；
（二）新建建筑供热设施保修期内的首个供热期；
（三）其他可能危害公共设施运行安全的情形。
任一情形 · 「有下列情形之一的，用户不得申请停止用热：」
-/
def check_46eb281add11_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_46eb281add11_27 (x1 x2 x3 : Bool) :
    check_46eb281add11_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_46eb281add11_27, and_assoc]
example : (check_46eb281add11_27 false false false, check_46eb281add11_27 false false true, check_46eb281add11_27 true false false) =
    (false, true, true) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第四十三条　热经营企业违反本条例第十条第四款规定，未配套建设调峰锅炉的，由市、区城市供热主管部门责令按规定建设，并处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_46eb281add11_43 := inBand 3000000 5000000
theorem rule_46eb281add11_43 (fen : Nat) :
    check_46eb281add11_43 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_46eb281add11_43 2999999, check_46eb281add11_43 3000000, check_46eb281add11_43 5000000, check_46eb281add11_43 5000001) =
    (false, true, true, false) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第四十四条　违反本条例第十四条规定，未取得供热经营许可证擅自经营供热的，由市、区城市供热主管部门责令停止经营，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_46eb281add11_44 := inBand 5000000 10000000
theorem rule_46eb281add11_44 (fen : Nat) :
    check_46eb281add11_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_46eb281add11_44 4999999, check_46eb281add11_44 5000000, check_46eb281add11_44 10000000, check_46eb281add11_44 10000001) =
    (false, true, true, false) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第四十六条　用户违反本条例第二十一条规定情形之一的，由市城市供热主管部门给予警告，并责令限期改正；逾期未改正的，对个人处五百元以上三千元以下罚款，对单位处三千元以上一万元以下罚款；造成经济损失的，应当依法赔偿。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_46eb281add11_46 := inBand 50000 300000
theorem rule_46eb281add11_46 (fen : Nat) :
    check_46eb281add11_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_46eb281add11_46 49999, check_46eb281add11_46 50000, check_46eb281add11_46 300000, check_46eb281add11_46 300001) =
    (false, true, true, false) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第四十八条　违反本条例第三十条规定，由市、区城市供热主管部门责令限期改正；逾期未改正的，对个人处以五百元以上三千元以下罚款，对单位处以三千元以上一万元以下罚款；造成经济损失的，应当依法赔偿。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_46eb281add11_48 := inBand 50000 300000
theorem rule_46eb281add11_48 (fen : Nat) :
    check_46eb281add11_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_46eb281add11_48 49999, check_46eb281add11_48 50000, check_46eb281add11_48 300000, check_46eb281add11_48 300001) =
    (false, true, true, false) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第五十二条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_46eb281add11_52 := reached 20230901
theorem rule_46eb281add11_52 (d : Nat) (h : check_46eb281add11_52 d) (later : Nat) (le : d ≤ later) :
    check_46eb281add11_52 later := reached_later h le
example : ¬ check_46eb281add11_52 20230831 ∧ check_46eb281add11_52 20230901 := by
  unfold check_46eb281add11_52 reached
  decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第十五条　建筑物、构筑物的容貌应当符合下列规定：
（一）建筑物、构筑物的造型、装饰等与周边环境协调；
（二）建筑物、构筑物外立面保持整洁和完好，并按照城市容貌标准定期粉刷、修饰、修复；
（三）主要街道两侧建筑物的阳台外、窗外、屋顶不得吊挂或者堆放有碍市容的物品，临街建筑搭建或者封闭阳台应当符合城市市容和环境卫生主管部门的规定；
（四）依附建筑物设置的电力、通信等线路应当摆放整齐、有序。
违反前款第三项规定在主要街道两侧建筑物的阳台外、窗外、屋顶吊挂或者堆放有碍市容物品的，由城市市容和环境卫生主管部门责令限期改正，处五十元以上二百元以下罚款。违反第四项规定的，由城市市容和环境卫生主管部门责令限期改造；逾期未改造的，对个人处一千元以上三千元以下罚款，对单位处五千元以上二万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_9af5cc345bba_15 := inBand 5000 20000
theorem rule_9af5cc345bba_15 (fen : Nat) :
    check_9af5cc345bba_15 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_9af5cc345bba_15 4999, check_9af5cc345bba_15 5000, check_9af5cc345bba_15 20000, check_9af5cc345bba_15 20001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第十六条　任何单位和个人不得在街道两侧、公共场地堆放物料、搭建建筑物、构筑物或者其他设施，确需临时占用街道两侧或者公共场地的，应当征得城市市容和环境卫生主管部门同意后，按照有关规定办理审批手续，并保持周围城市市容和环境卫生整洁。
违反前款规定未经批准擅自在街道两侧、公共场地堆放物料影响市容的，由城市市容和环境卫生主管部门责令改正；拒不改正的，处一百元以上一千元以下罚款。未经批准擅自在街道两侧和公共场地搭建建筑物、构筑物或者其他设施影响市容的，由城市市容和环境卫生主管部门责令停止违法行为、限期清理、拆除或者采取其他补救措施，对个人处一千元以上三千元以下罚款，对单位处五千元以上二万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_9af5cc345bba_16 := inBand 10000 100000
theorem rule_9af5cc345bba_16 (fen : Nat) :
    check_9af5cc345bba_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_9af5cc345bba_16 9999, check_9af5cc345bba_16 10000, check_9af5cc345bba_16 100000, check_9af5cc345bba_16 100001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第十七条　市、县两级人民政府应当按照不影响安全、道路通行和方便居民生活的原则，设置餐饮、集市、季节性农副产品销售等摊点疏导点，划定经营区域，明确经营时间、经营范围。摊点疏导点的设置应当征求公众意见后确定，并向社会公布。
任何单位和个人不得擅自占用道路、公共广场、人行地下通道等公共场地从事摆设摊点、生产加工、车辆维修、清洗、废品收购、废弃物接纳、销售车辆、开办集市等经营活动。经批准或者疏导临时占用公共场地摆摊设点的，经营者应当按照规定的时间、区域经营并保持场地及周围环境整洁、有序。
违反第二款规定擅自占用公共场地从事摆设摊点、生产加工、车辆维修、清洗、废品收购、废弃物接纳的，由城市市容和环境卫生主管部门责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。擅自占用公共场地销售车辆、开办集市等经营活动的，由城市市容和环境卫生主管部门责令限期改正；逾期不改正的，处一万元以上二万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_9af5cc345bba_17 := inBand 10000 100000
theorem rule_9af5cc345bba_17 (fen : Nat) :
    check_9af5cc345bba_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_9af5cc345bba_17 9999, check_9af5cc345bba_17 10000, check_9af5cc345bba_17 100000, check_9af5cc345bba_17 100001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第十八条　城市市容和环境卫生主管部门可以根据需要，确定并公布允许经营者超出商铺门窗、外墙进行店外经营、作业或者展示商品的区域范围、时段、业态，明确其市容和环境卫生责任。
沿街和公共广场周围建（构）筑物内的经营者应当按照市容和环境卫生责任要求履行相应责任，不得违反市容和环境卫生、道路通行等规定，擅自超出门窗、外墙进行店外经营、作业或者展示商品。
违反第二款规定的，由城市市容和环境卫生主管部门责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_9af5cc345bba_18 := inBand 10000 100000
theorem rule_9af5cc345bba_18 (fen : Nat) :
    check_9af5cc345bba_18 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_9af5cc345bba_18 9999, check_9af5cc345bba_18 10000, check_9af5cc345bba_18 100000, check_9af5cc345bba_18 100001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第十九条　未经城市市容和环境卫生主管部门批准不得在建筑物、构筑物和其他设施上悬挂、张贴宣传品，利用条幅、旗帜、充气装置、实物造型等载体设置宣传品。
橱窗广告应当内容健康、外型美观。
违反第一款规定的，由城市市容和环境卫生主管部门责令限期改正、予以警告；逾期不改正的，处二百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_9af5cc345bba_19 := inBand 20000 200000
theorem rule_9af5cc345bba_19 (fen : Nat) :
    check_9af5cc345bba_19 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9af5cc345bba_19 19999, check_9af5cc345bba_19 20000, check_9af5cc345bba_19 200000, check_9af5cc345bba_19 200001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第二十条　任何单位和个人不得在街道两侧和公共场地擅自设置车挡、地桩、地锁、放置障碍物或者圈占公共停车泊位。
违反前款规定的，由城市市容和环境卫生主管部门责令停止违法行为，恢复原状；拒不改正的，由城市市容和环境卫生主管部门拆除障碍物，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_9af5cc345bba_20 := inBand 10000 100000
theorem rule_9af5cc345bba_20 (fen : Nat) :
    check_9af5cc345bba_20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_9af5cc345bba_20 9999, check_9af5cc345bba_20 10000, check_9af5cc345bba_20 100000, check_9af5cc345bba_20 100001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第二十一条　设置大型户外广告设施，应当征得城市市容和环境卫生主管部门同意，按照有关规定办理审批手续。
在城市建成区内设置的户外广告招牌、电子显示屏、灯箱、画廊、实物造型等户外设施，应当符合城市市容和环境卫生主管部门的规定。
户外广告设施的设置者，应当负责日常维护保养，对影响市容市貌或者存在安全隐患的设施，应当及时整修或者拆除。
违反第一款规定的，由城市市容和环境卫生主管部门责令停止违法行为、限期清理或者采取其他补救措施，处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
违反第二款规定的，由城市市容和环境卫生主管部门责令有关单位和个人限期清理或者采取其他补救措施。
违反第三款规定的，由城市市容和环境卫生主管部门责令限期清理或者采取其他补救措施。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9af5cc345bba_21 := inBand 100000 500000
theorem rule_9af5cc345bba_21 (fen : Nat) :
    check_9af5cc345bba_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9af5cc345bba_21 99999, check_9af5cc345bba_21 100000, check_9af5cc345bba_21 500000, check_9af5cc345bba_21 500001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第二十二条　除经批准的自设广告外，禁止采用刻画、喷涂、胶贴等难以清除的方式进行广告宣传。
禁止在建筑物、构筑物、树木、地面、线杆或者其他设施上任意刻画、涂写。
违反第一款规定的，由城市市容和环境卫生主管部门责令清除，对行为人处一千元以上五千元以下罚款；对组织者处五千元以上一万元以下罚款，情节严重的，处一万元以上五万元以下罚款。
在上述违法广告中标明其通信工具号码的，由城市市容和环境卫生主管部门通知违法行为人到指定地点接受处理，并通知电信部门暂停该通信工具号码的使用，有关电信部门应当在接到通知后予以暂停使用。违法行为人接受处理的，城市市容和环境卫生主管部门应当及时通知有关电信部门予以恢复使用。暂停及重新开通号码等所需费用由违法行为人承担。
违反第二款规定的，由城市市容和环境卫生主管部门责令清除，处五十元以上二百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9af5cc345bba_22 := inBand 100000 500000
theorem rule_9af5cc345bba_22 (fen : Nat) :
    check_9af5cc345bba_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9af5cc345bba_22 99999, check_9af5cc345bba_22 100000, check_9af5cc345bba_22 500000, check_9af5cc345bba_22 500001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第二十六条　在公共场所禁止下列行为：
（一）随地吐痰、便溺，乱扔瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等；
（二）乱倒污水、粪便；
（三）在露天场所或者垃圾收集容器内焚烧树叶、枯草。
违反前款规定的，由城市市容和环境卫生主管部门责令改正。违反第一项规定拒不改正的，处二十元以上一百元以下罚款；违反第二项规定的，处一百元以上五百元以下罚款；违反第三项规定的，可以处五百元以上二千元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_9af5cc345bba_26 := inBand 2000 10000
theorem rule_9af5cc345bba_26 (fen : Nat) :
    check_9af5cc345bba_26 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_9af5cc345bba_26 1999, check_9af5cc345bba_26 2000, check_9af5cc345bba_26 10000, check_9af5cc345bba_26 10001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第二十八条　街道及其他公共场所的清扫保洁作业单位，应当按照作业规范定时清扫，保证街道及其他公共场所的整洁。
机关、企业事业单位、社会团体、个体工商户等应当按照划定的责任区域进行清扫保洁。
违反第二款规定的，由城市市容和环境卫生主管部门予以警告、责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9af5cc345bba_28 := inBand 20000 100000
theorem rule_9af5cc345bba_28 (fen : Nat) :
    check_9af5cc345bba_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9af5cc345bba_28 19999, check_9af5cc345bba_28 20000, check_9af5cc345bba_28 100000, check_9af5cc345bba_28 100001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第二十九条　露天市场应当划设经营摊位，经营者应当按照规定经营，保持场地整洁。
露天市场的具体管理办法由市、县两级人民政府制定。
违反第一款规定卫生责任人未履行清扫保洁责任的，由城市市容和环境卫生主管部门予以警告、责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9af5cc345bba_29 := inBand 20000 100000
theorem rule_9af5cc345bba_29 (fen : Nat) :
    check_9af5cc345bba_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9af5cc345bba_29 19999, check_9af5cc345bba_29 20000, check_9af5cc345bba_29 100000, check_9af5cc345bba_29 100001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第三十一条　运输垃圾、渣土、砂石、土方、灰浆、煤炭等散装、流体物料的车辆应当采取密闭或者其他有效措施防止物料遗撒，并按照规定路线行驶。
禁止施工车辆带泥上路行驶。
违反第一款规定的，由城市市容和环境卫生主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
违反第二款规定影响市容和环境卫生的，由城市市容和环境卫生主管部门责令改正，处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_9af5cc345bba_31 := inBand 200000 2000000
theorem rule_9af5cc345bba_31 (fen : Nat) :
    check_9af5cc345bba_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_9af5cc345bba_31 199999, check_9af5cc345bba_31 200000, check_9af5cc345bba_31 2000000, check_9af5cc345bba_31 2000001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第三十二条　从事喷漆、车辆清洗、修理和废品收购、废弃物接纳作业的单位和个人应当保持经营场所及周围环境卫生整洁，采取措施防止污水、油污外流或者废弃物向外散落。
违反前款规定造成污水、油污外流或者废弃物向外散落的，由城市市容和环境卫生主管部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_9af5cc345bba_32 := inBand 20000 200000
theorem rule_9af5cc345bba_32 (fen : Nat) :
    check_9af5cc345bba_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9af5cc345bba_32 19999, check_9af5cc345bba_32 20000, check_9af5cc345bba_32 200000, check_9af5cc345bba_32 200001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第三十三条　禁止在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜。因教学、科研以及其他特殊需要饲养的，依照有关规定执行。
饲养宠物应当遵守有关规定，并采取措施防止影响城市市容和环境卫生，对宠物在公共道路和其他公共场所产生的粪便应当即时自行清除。禁止在住宅楼外立面、楼顶等搭建鸽舍。
违反第一款规定影响市容和环境卫生的，由城市市容和环境卫生主管部门责令限期改正；逾期不改正的，可以没收饲养的畜禽，并可以处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_9af5cc345bba_33 := inBand 5000 50000
theorem rule_9af5cc345bba_33 (fen : Nat) :
    check_9af5cc345bba_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_9af5cc345bba_33 4999, check_9af5cc345bba_33 5000, check_9af5cc345bba_33 50000, check_9af5cc345bba_33 50001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第三十六条　产生、收集厨余垃圾的单位和其他生产经营者应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。
违反前款规定的，由城市市容和环境卫生主管部门责令改正，没收违法所得，对单位处十万元以上一百万元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_9af5cc345bba_36 := inBand 10000000 100000000
theorem rule_9af5cc345bba_36 (fen : Nat) :
    check_9af5cc345bba_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_9af5cc345bba_36 9999999, check_9af5cc345bba_36 10000000, check_9af5cc345bba_36 100000000, check_9af5cc345bba_36 100000001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第三十八条　不得擅自倾倒、抛撒、遗撒、堆放、丢弃、焚烧个人产生的生活垃圾、建筑垃圾。
装饰装修房屋过程中产生的建筑垃圾应当单独收集，并放置到城市市容和环境卫生主管部门指定的地点。
违反第一款规定的，由城市市容和环境卫生主管部门责令改正，对个人处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_9af5cc345bba_38 := inBand 10000 100000
theorem rule_9af5cc345bba_38 (fen : Nat) :
    check_9af5cc345bba_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_9af5cc345bba_38 9999, check_9af5cc345bba_38 10000, check_9af5cc345bba_38 100000, check_9af5cc345bba_38 100001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第四十条　城市建设工程施工现场的环境卫生应当符合下列要求：
（一）设置硬质围挡，保持整洁、美观，符合国家城市容貌标准；
（二）采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施；
（三）禁止违法排放泥浆、污水。
临街门市装修改造应当保持室外环境卫生整洁。
违反第一款第一项、第二项规定的，由住房和城乡建设部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。违反第三项规定的，依据国家、省有关规定处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9af5cc345bba_40 := inBand 1000000 10000000
theorem rule_9af5cc345bba_40 (fen : Nat) :
    check_9af5cc345bba_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9af5cc345bba_40 999999, check_9af5cc345bba_40 1000000, check_9af5cc345bba_40 10000000, check_9af5cc345bba_40 10000001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第四十三条　环境卫生设施应当及时修饰、洗刷、消毒，保持整洁完好。
不得损毁、擅自拆除环境卫生设施。因建设需要应当拆除的，建设单位应当事先提出拆迁方案，报城市市容和环境卫生主管部门批准。
违反第二款规定损毁、擅自拆除一般环境卫生设施的，由城市市容和环境卫生主管部门责令改正，恢复原状，没收违法所得；拒不改正的，处五百元以上一千元以下罚款；单位擅自拆除生活垃圾处理设施、场所的，责令改正，没收违法所得，处十万元以上一百万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9af5cc345bba_43 := inBand 50000 100000
theorem rule_9af5cc345bba_43 (fen : Nat) :
    check_9af5cc345bba_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9af5cc345bba_43 49999, check_9af5cc345bba_43 50000, check_9af5cc345bba_43 100000, check_9af5cc345bba_43 100001) =
    (false, true, true, false) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第四十五条　从事城市生活垃圾经营性处置、城市建筑垃圾处置，应当具备规定的专业技术条件，按照国家有关规定取得许可。
禁止涂改、倒卖、出租、出借或者以其他形式非法转让涉及城市市容和环境卫生管理的许可文件。
违反第一款规定的，由城市市容和环境卫生主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
违反第二款规定的，由城市市容和环境卫生主管部门予以警告、责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_9af5cc345bba_45 := inBand 1000000 3000000
theorem rule_9af5cc345bba_45 (fen : Nat) :
    check_9af5cc345bba_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9af5cc345bba_45 999999, check_9af5cc345bba_45 1000000, check_9af5cc345bba_45 3000000, check_9af5cc345bba_45 3000001) =
    (false, true, true, false) := by decide

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文
第三十五条　违反本条例第十九条规定，实行排污许可管理的企业事业单位和其他生产经营者未按照规定对所排放的水污染物自行监测、保存原始监测记录的；未按照规定安装水污染物排放自动监测设备、与生态环境主管部门的监控设备联网、保证监测设备正常运行的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_8f5c0d76b74b_35 := inBand 2000000 20000000
theorem rule_8f5c0d76b74b_35 (fen : Nat) :
    check_8f5c0d76b74b_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8f5c0d76b74b_35 1999999, check_8f5c0d76b74b_35 2000000, check_8f5c0d76b74b_35 20000000, check_8f5c0d76b74b_35 20000001) =
    (false, true, true, false) := by decide

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文
第三十六条　违反本条例第二十二条第三款规定，通过雨水收集口、雨水管道排放污水的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_8f5c0d76b74b_36 := inBand 10000000 20000000
theorem rule_8f5c0d76b74b_36 (fen : Nat) :
    check_8f5c0d76b74b_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_8f5c0d76b74b_36 9999999, check_8f5c0d76b74b_36 10000000, check_8f5c0d76b74b_36 20000000, check_8f5c0d76b74b_36 20000001) =
    (false, true, true, false) := by decide

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文
第三十九条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_8f5c0d76b74b_39 := reached 20210701
theorem rule_8f5c0d76b74b_39 (d : Nat) (h : check_8f5c0d76b74b_39 d) (later : Nat) (le : d ≤ later) :
    check_8f5c0d76b74b_39 later := reached_later h le
example : ¬ check_8f5c0d76b74b_39 20210630 ∧ check_8f5c0d76b74b_39 20210701 := by
  unfold check_8f5c0d76b74b_39 reached
  decide

/- 《通化市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a047723b56cda
原文
第十三条　违反本条例第七条、第八条第三款、第十条、第十一条规定燃放烟花爆竹的，由公安机关责令停止违法行为，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_4d41473c0382_13 := inBand 10000 50000
theorem rule_4d41473c0382_13 (fen : Nat) :
    check_4d41473c0382_13 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4d41473c0382_13 9999, check_4d41473c0382_13 10000, check_4d41473c0382_13 50000, check_4d41473c0382_13 50001) =
    (false, true, true, false) := by decide

/- 《通化市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a047723b56cda
原文
第十四条　违反本条例第八条第二款规定经营烟花爆竹的，由应急管理部门责令停止非法经营活动，处二万元以上十万元以下罚款，并没收非法经营的物品及违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_4d41473c0382_14 := inBand 2000000 10000000
theorem rule_4d41473c0382_14 (fen : Nat) :
    check_4d41473c0382_14 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4d41473c0382_14 1999999, check_4d41473c0382_14 2000000, check_4d41473c0382_14 10000000, check_4d41473c0382_14 10000001) =
    (false, true, true, false) := by decide

/- 《通化市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a047723b56cda
原文
第十五条　违反本条例第九条第一款规定举办焰火活动的，由公安机关责令停止违法行为，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4d41473c0382_15 := inBand 1000000 5000000
theorem rule_4d41473c0382_15 (fen : Nat) :
    check_4d41473c0382_15 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4d41473c0382_15 999999, check_4d41473c0382_15 1000000, check_4d41473c0382_15 5000000, check_4d41473c0382_15 5000001) =
    (false, true, true, false) := by decide

/- 《通化市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a047723b56cda
原文
第十六条　违反本条例第十二条规定，由公安机关没收非法携带的烟花爆竹；违反第一款、第二款规定，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_4d41473c0382_16 := inBand 20000 100000
theorem rule_4d41473c0382_16 (fen : Nat) :
    check_4d41473c0382_16 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4d41473c0382_16 19999, check_4d41473c0382_16 20000, check_4d41473c0382_16 100000, check_4d41473c0382_16 100001) =
    (false, true, true, false) := by decide

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文
第四十五条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_4c18786bd49a_45 := reached 20230701
theorem rule_4c18786bd49a_45 (d : Nat) (h : check_4c18786bd49a_45 d) (later : Nat) (le : d ≤ later) :
    check_4c18786bd49a_45 later := reached_later h le
example : ¬ check_4c18786bd49a_45 20230630 ∧ check_4c18786bd49a_45 20230701 := by
  unfold check_4c18786bd49a_45 reached
  decide

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文
第三十四条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_910aefe264df_34 := reached 20250901
theorem rule_910aefe264df_34 (d : Nat) (h : check_910aefe264df_34 d) (later : Nat) (le : d ≤ later) :
    check_910aefe264df_34 later := reached_later h le
example : ¬ check_910aefe264df_34 20250831 ∧ check_910aefe264df_34 20250901 := by
  unfold check_910aefe264df_34 reached
  decide

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文
第二十三条　网络信息内容服务平台违反本办法第十三条第二款规定，未要求用户提供真实身份信息，或者对不提供真实身份信息的用户提供相关服务的，由有关主管部门责令改正；拒不改正或者情节严重的，处五万元以上五十万元以下罚款，并可以责令暂停相关业务、停业整顿、关闭网站、吊销相关业务许可证或者吊销营业执照，对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_c0d975ff62b2_23 := inBand 5000000 50000000
theorem rule_c0d975ff62b2_23 (fen : Nat) :
    check_c0d975ff62b2_23 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c0d975ff62b2_23 4999999, check_c0d975ff62b2_23 5000000, check_c0d975ff62b2_23 50000000, check_c0d975ff62b2_23 50000001) =
    (false, true, true, false) := by decide

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文
第二十四条　网络信息内容服务平台违反本办法第十六条规定，对法律、行政法规禁止发布或者传输的信息未依法采取处置措施、保存有关记录的，由有关主管部门责令改正，给予警告，没收违法所得；拒不改正或者情节严重的，处十万元以上五十万元以下罚款，并可以责令暂停相关业务、停业整顿、关闭网站、吊销相关业务许可证或者吊销营业执照，对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_c0d975ff62b2_24 := inBand 10000000 50000000
theorem rule_c0d975ff62b2_24 (fen : Nat) :
    check_c0d975ff62b2_24 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c0d975ff62b2_24 9999999, check_c0d975ff62b2_24 10000000, check_c0d975ff62b2_24 50000000, check_c0d975ff62b2_24 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
