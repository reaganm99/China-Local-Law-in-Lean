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

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文
第二条　本市行政区域内的住宅物业管理活动及其监督管理，适用本条例。
本条例所称物业管理，是指业主通过自行管理或者共同决定委托物业服务人的形式，对物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护，管理、维护环境卫生和相关秩序的活动。物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内的住宅物业管理活动及其监督管理，适用本条例。」
-/
def domain_8b1d0031dabf_2 : Domain := ⟨"吉林省", "吉林市", "的住宅物业管理活动及其监督管理", false⟩
def check_8b1d0031dabf_2 := route domain_8b1d0031dabf_2
theorem rule_8b1d0031dabf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8b1d0031dabf_2 p c fact other = .included ↔ territory domain_8b1d0031dabf_2 p c ∧
    fact domain_8b1d0031dabf_2.subject = .yes ∧ (domain_8b1d0031dabf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8b1d0031dabf_2 p c fact other
example : check_8b1d0031dabf_2 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_8b1d0031dabf_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8b1d0031dabf_2 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文
第十五条　有下列情形之一的，物业所在地的街道办事处、乡镇人民政府负责组建物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件，但是因各种原因未能成立的；
（三）召开业主大会会议，未能选举产生业主委员会的；
（四）需要重新选举业主委员会，但是因各种原因未能选举产生的。
物业管理委员会作为临时机构，依法承担业主委员会的相关职责，组织业主共同决定物业管理事项，推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
列举情形之一 · 「有下列情形之一的，物业所在地的街道办事处、乡镇人民政府负责组建物业管理委员会：」
-/
def check_8b1d0031dabf_15 := review .alternative 4
theorem rule_8b1d0031dabf_15 (xs : List Item) :
    check_8b1d0031dabf_15 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8b1d0031dabf_15 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8b1d0031dabf_15 (List.replicate 4 .no) = .clear := by decide
example : check_8b1d0031dabf_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_8b1d0031dabf_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文
第二条　本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督工作。
地域和事项 · 「本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督工作。」
-/
def domain_47b0e6591889_2 : Domain := ⟨"吉林省", "吉林市", "住房公积金的缴存、提取、使用、管理和监督工作", false⟩
def check_47b0e6591889_2 := route domain_47b0e6591889_2
theorem rule_47b0e6591889_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_47b0e6591889_2 p c fact other = .included ↔ territory domain_47b0e6591889_2 p c ∧
    fact domain_47b0e6591889_2.subject = .yes ∧ (domain_47b0e6591889_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_47b0e6591889_2 p c fact other
example : check_47b0e6591889_2 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_47b0e6591889_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_47b0e6591889_2 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文
第二十二条　职工有下列情形之一的，可以提取住房公积金：
（一）购买、建造、翻建、大修自住住房的；
（二）离休、退休的；
（三）完全丧失劳动能力，并与单位终止劳动关系的；
（四）与单位终止劳动关系、住房公积金封存期满未重新就业的；
（五）出境定居的；
（六）偿还购房贷款本息的；
（七）房租超出家庭工资收入的规定比例的。
符合前款规定之一的，管理中心不得拒绝职工提取住房公积金。依照前款第二、三、四、五项规定，提取住房公积金的，应当同时注销职工住房公积金账户。
职工死亡或被宣告死亡的，其继承人、受遗赠人可以提取职工住房公积金账户内的存储余额；无继承人也无受遗赠人的，其住房公积金账户内的存储余额纳入住房公积金的增值收益。
列举情形之一 · 「职工有下列情形之一的，可以提取住房公积金：」
-/
def check_47b0e6591889_22 := review .alternative 7
theorem rule_47b0e6591889_22 (xs : List Item) :
    check_47b0e6591889_22 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_47b0e6591889_22 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_47b0e6591889_22 (List.replicate 7 .no) = .clear := by decide
example : check_47b0e6591889_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_47b0e6591889_22 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文
第十二条　房屋征收部门根据房屋征收专项计划拟定征收补偿方案，报本级人民政府通过。
市、县级人民政府组织对征收补偿方案征求公众意见时，被征收人应当以书面形式提交意见。
因旧城区改建需要征收房屋，百分之五十以上被征收人认为征收补偿方案不符合本条例相关规定的，房屋征收部门应当组织由被征收人和公众代表参加的听证会，并根据听证会情况修改方案。
征收补偿方案应当包括下列事项：
（一）房屋征收的区域范围；
（二）房屋价值的确定原则及程序；
（三）补偿方式；
（四）补助及奖励政策；
（五）搬迁费、安置费标准；
（六）经济损失补偿标准；
（七）房屋所有权人认定方式；
（八）房屋性质、用途、面积确定方式；
（九）无法达成协议的处理方式；
（十）其他事项。
分项义务 · 「征收补偿方案应当包括下列事项：」
-/
def check_8504fb5c92d5_12 := review .obligation 10
theorem rule_8504fb5c92d5_12 (xs : List Item) :
    check_8504fb5c92d5_12 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_8504fb5c92d5_12 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_8504fb5c92d5_12 (List.replicate 10 .yes) = .clear := by decide
example : check_8504fb5c92d5_12 (List.replicate 10 .unknown) = .pending := by decide
example : check_8504fb5c92d5_12 (List.replicate 9 .no) = .wrongCount := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文
第二十五条　供热经营企业应当履行下列义务：
（一）按照安全生产法律法规和行业安全生产标准规范，组织安全生产，制定事故抢修和应急处理预案；
（二）向社会承诺并公布服务质量和标准，设置并公开报修、服务、投诉电话，及时处理热用户反映的问题；
（三）供热期前做好供热设施的检查、检修、更新改造，保证设施正常运转，供热前应进行注水、打压、冷运等工作，注水时应提前通知热用户；
（四）按照规定实行错峰启炉；
（五）建立完善供热管线等设施档案，对不明确的供热管线进行探测，配合做好市政管网统计普查工作；
（六）按照规定设置固定测温点，并将供热监测温度等供热运行参数上传至市供热监管和服务信息平台；
（七）做好供热能耗监测与分析，提高供热计量及科学调控能力；
（八）建立并妥善保管热用户档案；
（九）接受供热主管部门对其服务质量的监督检查；
（十）法律、法规规定的其他义务。
分项义务 · 「供热经营企业应当履行下列义务：」
-/
def check_2e87e7ba3a0c_25 := review .obligation 10
theorem rule_2e87e7ba3a0c_25 (xs : List Item) :
    check_2e87e7ba3a0c_25 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_2e87e7ba3a0c_25 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_2e87e7ba3a0c_25 (List.replicate 10 .yes) = .clear := by decide
example : check_2e87e7ba3a0c_25 (List.replicate 10 .unknown) = .pending := by decide
example : check_2e87e7ba3a0c_25 (List.replicate 9 .no) = .wrongCount := by decide

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文
第十一条　客运出租汽车驾驶员，应当具备下列条件：
（一）有本市常住户籍或者暂住证；
（二）具有初中以上文化程度，身体健康；
（三）有公安部门核发的机动车驾驶证，驾龄满3年以上；
（四）经客运服务培训合格，领取《城市出租汽车驾驶员客运资格证》。
被取消营运资格的客运出租汽车驾驶员，从取消之日起5年内不得从事客运出租汽车经营活动。
分项义务 · 「客运出租汽车驾驶员，应当具备下列条件：」
-/
def check_0c7313950453_11 := review .obligation 4
theorem rule_0c7313950453_11 (xs : List Item) :
    check_0c7313950453_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0c7313950453_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0c7313950453_11 (List.replicate 4 .yes) = .clear := by decide
example : check_0c7313950453_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_0c7313950453_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文
第十九条　客运出租汽车经营者应当遵守下列规定：
（一）执行由价格主管部门会同交通行政管理部门制定的收费标准，并使用市客运出租汽车管理机构会同税务部门印制的票据；
（二）按规定缴纳有关税费；
（三）未经客运出租汽车管理机构批准，不得将出租汽车改作他用；
（四）按时向客运出租汽车管理机构填报有关报表，如实报送营运资料，接受对营运资料的审查；
（五）遇有抢险救灾等特殊情况，应当服从客运出租汽车管理机构的统一调度指挥；
（六）依法与承租者、从业人员签订有关合同，明确双方权利义务。除另有书面约定外，不得向承租者或者从业人员收取其它费用。
分项义务 · 「客运出租汽车经营者应当遵守下列规定：」
-/
def check_0c7313950453_19 := review .obligation 6
theorem rule_0c7313950453_19 (xs : List Item) :
    check_0c7313950453_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0c7313950453_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0c7313950453_19 (List.replicate 6 .yes) = .clear := by decide
example : check_0c7313950453_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_0c7313950453_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文
第二条　本条例适用于本市行政区域内城市国有土地上已建成并交付使用房屋（以下简称房屋）的安全管理。
地域和事项 · 「本条例适用于本市行政区域内城市国有土地上已建成并交付使用房屋（以下简称房屋）的安全管理。」
-/
def domain_2b4bde82e44b_2 : Domain := ⟨"吉林省", "吉林市", "城市国有土地上已建成并交付使用房屋（以下简称房屋）的安全管理", false⟩
def check_2b4bde82e44b_2 := route domain_2b4bde82e44b_2
theorem rule_2b4bde82e44b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b4bde82e44b_2 p c fact other = .included ↔ territory domain_2b4bde82e44b_2 p c ∧
    fact domain_2b4bde82e44b_2.subject = .yes ∧ (domain_2b4bde82e44b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b4bde82e44b_2 p c fact other
example : check_2b4bde82e44b_2 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_2b4bde82e44b_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b4bde82e44b_2 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文
第三条　本条例适用于本市行政区域内的房屋权属登记。
地域和事项 · 「本条例适用于本市行政区域内的房屋权属登记。」
-/
def domain_eb81c31c59b4_3 : Domain := ⟨"吉林省", "吉林市", "的房屋权属登记", false⟩
def check_eb81c31c59b4_3 := route domain_eb81c31c59b4_3
theorem rule_eb81c31c59b4_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb81c31c59b4_3 p c fact other = .included ↔ territory domain_eb81c31c59b4_3 p c ∧
    fact domain_eb81c31c59b4_3.subject = .yes ∧ (domain_eb81c31c59b4_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb81c31c59b4_3 p c fact other
example : check_eb81c31c59b4_3 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_eb81c31c59b4_3 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb81c31c59b4_3 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文
第十九条　有下列情形之一的，登记机关应当公告征询异议：
（一）权利人声明房屋权属证书灭失，申请补证的；
（二）可能存在房屋权属争议的。
公告应当在本市主要报纸发布，期限为30日。
公告期满无人提出异议的，视为无异议。
列举情形之一 · 「有下列情形之一的，登记机关应当公告征询异议：」
-/
def check_eb81c31c59b4_19 := review .alternative 2
theorem rule_eb81c31c59b4_19 (xs : List Item) :
    check_eb81c31c59b4_19 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_eb81c31c59b4_19 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_eb81c31c59b4_19 (List.replicate 2 .no) = .clear := by decide
example : check_eb81c31c59b4_19 (List.replicate 2 .unknown) = .pending := by decide
example : check_eb81c31c59b4_19 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文
第三十七条　有下列情形之一的，登记机关可以直接注销房屋权属登记：
（一）当事人申报不实的；
（二）当事人隐瞒真实情况或者持伪造的文件、证件登记的；
（三）司法机关判决、裁定予以注销的；
（四）房屋灭失，权利人未办理房屋权属注销登记的；
（五）其他依法应当注销登记的。
直接注销房屋权属登记的，登记机关应当作出书面决定，送达原权利人，收回房屋权属证书或者公告房屋权属证书作废。
列举情形之一 · 「有下列情形之一的，登记机关可以直接注销房屋权属登记：」
-/
def check_eb81c31c59b4_37 := review .alternative 5
theorem rule_eb81c31c59b4_37 (xs : List Item) :
    check_eb81c31c59b4_37 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_eb81c31c59b4_37 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_eb81c31c59b4_37 (List.replicate 5 .no) = .clear := by decide
example : check_eb81c31c59b4_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_eb81c31c59b4_37 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文
第三条　本市行政区域内旅游资源的保护、开发、建设和旅游业经营、旅游活动及其管理，适用本条例。
地域和事项 · 「本市行政区域内旅游资源的保护、开发、建设和旅游业经营、旅游活动及其管理，适用本条例。」
-/
def domain_ef06595ad1cd_3 : Domain := ⟨"吉林省", "吉林市", "旅游资源的保护、开发、建设和旅游业经营、旅游活动及其管理", false⟩
def check_ef06595ad1cd_3 := route domain_ef06595ad1cd_3
theorem rule_ef06595ad1cd_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ef06595ad1cd_3 p c fact other = .included ↔ territory domain_ef06595ad1cd_3 p c ∧
    fact domain_ef06595ad1cd_3.subject = .yes ∧ (domain_ef06595ad1cd_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_ef06595ad1cd_3 p c fact other
example : check_ef06595ad1cd_3 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_ef06595ad1cd_3 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ef06595ad1cd_3 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文
第四十五条　旅游者进行旅游活动时，应当履行下列义务：
（一）遵守有关法律、法规和规章的规定；
（二）尊重社会公德，尊重旅游地的民族风俗习惯；
（三）爱护旅游资源、环境和设施；
（四）遵守旅游秩序，注意人身安全；
（五）信守旅游合同。
分项义务 · 「旅游者进行旅游活动时，应当履行下列义务：」
-/
def check_ef06595ad1cd_45 := review .obligation 5
theorem rule_ef06595ad1cd_45 (xs : List Item) :
    check_ef06595ad1cd_45 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ef06595ad1cd_45 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ef06595ad1cd_45 (List.replicate 5 .yes) = .clear := by decide
example : check_ef06595ad1cd_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_ef06595ad1cd_45 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文
第三条　本条例适用于本市行政区域内民办教育的促进及管理。
地域和事项 · 「本条例适用于本市行政区域内民办教育的促进及管理。」
-/
def domain_a3f4c0a03ef0_3 : Domain := ⟨"吉林省", "吉林市", "民办教育的促进及管理", false⟩
def check_a3f4c0a03ef0_3 := route domain_a3f4c0a03ef0_3
theorem rule_a3f4c0a03ef0_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3f4c0a03ef0_3 p c fact other = .included ↔ territory domain_a3f4c0a03ef0_3 p c ∧
    fact domain_a3f4c0a03ef0_3.subject = .yes ∧ (domain_a3f4c0a03ef0_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3f4c0a03ef0_3 p c fact other
example : check_a3f4c0a03ef0_3 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_a3f4c0a03ef0_3 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3f4c0a03ef0_3 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文
第二条　本条例适用于本市行政区域内河道（含湖泊、人工水道，行洪区、蓄洪区、滞洪区）的管理。
地域和事项 · 「本条例适用于本市行政区域内河道（含湖泊、人工水道，行洪区、蓄洪区、滞洪区）的管理。」
-/
def domain_1730cf77969b_2 : Domain := ⟨"吉林省", "吉林市", "河道（含湖泊、人工水道，行洪区、蓄洪区、滞洪区）的管理", false⟩
def check_1730cf77969b_2 := route domain_1730cf77969b_2
theorem rule_1730cf77969b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1730cf77969b_2 p c fact other = .included ↔ territory domain_1730cf77969b_2 p c ∧
    fact domain_1730cf77969b_2.subject = .yes ∧ (domain_1730cf77969b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1730cf77969b_2 p c fact other
example : check_1730cf77969b_2 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_1730cf77969b_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1730cf77969b_2 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文
第二十一条　城镇环境卫生治理应当符合下列要求：
（一）街道、广场、车站、绿地等公共区域路面平整，干净整洁，无乱张贴、乱涂写、乱摆摊设点、乱扔垃圾、乱倒污水、随地吐痰现象；
（二）河道、湖泊、湿地等水域水面清洁，岸坡整洁；
（三）城市建筑外立面、商铺等悬挂牌匾规范，敷设线网有序、整齐；
（四）公共厕所、环卫设施满足需要，布局合理，管理规范；
（五）垃圾、污水、粪便无害化处理设施齐备，运行管理符合国家有关规定；
（六）生活饮用水水质符合国家卫生标准；
（七）农贸市场环境卫生、活禽交易、整体布局和标准化建设等符合国家有关规定；
（八）食品生产经营场所环境卫生达标，推动实现餐饮业明厨亮灶；
（九）建筑施工现场环境卫生符合国家有关规定，待建工地管理到位，围挡规范；
（十）居民区庭院、楼道干净整洁，无乱堆乱放，无违规饲养禽畜；
（十一）法律、法规、规章规定的其他环境卫生要求。
分项义务 · 「城镇环境卫生治理应当符合下列要求：」
-/
def check_331f7a43daa4_21 := review .obligation 11
theorem rule_331f7a43daa4_21 (xs : List Item) :
    check_331f7a43daa4_21 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_331f7a43daa4_21 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_331f7a43daa4_21 (List.replicate 11 .yes) = .clear := by decide
example : check_331f7a43daa4_21 (List.replicate 11 .unknown) = .pending := by decide
example : check_331f7a43daa4_21 (List.replicate 10 .no) = .wrongCount := by decide

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文
第二十二条　农村环境卫生治理应当符合下列要求：
（一）路边、河边、桥边等公共环境无暴露的生活垃圾和建筑废弃物；
（二）河道、水塘、水沟等水体无漂浮垃圾；
（三）农户庭院整洁干净，无乱堆乱放、乱搭乱建；
（四）生活饮用水水质符合国家卫生标准；
（五）主干道路无土堆、粪堆、柴草堆及污水坑；
（六）建立垃圾收运处置体系，逐步实现垃圾源头减量、就地分类和资源化利用；
（七）墙壁、电线杆、门面、树木无乱贴乱画；
（八）法律、法规、规章规定的其他环境卫生要求。
分项义务 · 「农村环境卫生治理应当符合下列要求：」
-/
def check_331f7a43daa4_22 := review .obligation 8
theorem rule_331f7a43daa4_22 (xs : List Item) :
    check_331f7a43daa4_22 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_331f7a43daa4_22 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_331f7a43daa4_22 (List.replicate 8 .yes) = .clear := by decide
example : check_331f7a43daa4_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_331f7a43daa4_22 (List.replicate 7 .no) = .wrongCount := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文
第二条　本条例适用于本市行政区域内的物业管理活动。
地域和事项 · 「本条例适用于本市行政区域内的物业管理活动。」
-/
def domain_eb7a7c354e0f_2 : Domain := ⟨"吉林省", "吉林市", "的物业管理活动", false⟩
def check_eb7a7c354e0f_2 := route domain_eb7a7c354e0f_2
theorem rule_eb7a7c354e0f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb7a7c354e0f_2 p c fact other = .included ↔ territory domain_eb7a7c354e0f_2 p c ∧
    fact domain_eb7a7c354e0f_2.subject = .yes ∧ (domain_eb7a7c354e0f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb7a7c354e0f_2 p c fact other
example : check_eb7a7c354e0f_2 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_eb7a7c354e0f_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb7a7c354e0f_2 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文
第二条　本市行政区域内的电梯安装、改造、修理、销售、使用、检验、检测、应急处置和电梯安全的监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内的电梯安装、改造、修理、销售、使用、检验、检测、应急处置和电梯安全的监督管理等活动，适用本条例。」
-/
def domain_757531087719_2 : Domain := ⟨"吉林省", "吉林市", "的电梯安装、改造、修理、销售、使用、检验、检测、应急处置和电梯安全的监督管理等活动", false⟩
def check_757531087719_2 := route domain_757531087719_2
theorem rule_757531087719_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_757531087719_2 p c fact other = .included ↔ territory domain_757531087719_2 p c ∧
    fact domain_757531087719_2.subject = .yes ∧ (domain_757531087719_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_757531087719_2 p c fact other
example : check_757531087719_2 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_757531087719_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_757531087719_2 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文
第十四条　电梯使用单位应当遵守下列规定：
（一）根据本单位电梯的数量、用途、使用环境等情况，依法设置或者明确电梯安全管理机构，配备电梯安全总监和足够数量的电梯安全员，逐台明确负责的电梯安全员，建立健全日管控、周排查、月调度工作制度和机制；
（二）定期组织电梯维护保养，保障电梯安全运行；
（三）每年年底做好下一年度电梯检验、检测计划，在检验有效期届满前，按照有关规定向检验机构申报检验；
（四）在电梯轿厢显著位置标明使用登记标志、安全使用说明、应急救援标志和警示标志；
（五）电梯停用的应当及时公示停用原因；
（六）建立电梯安全技术档案；
（七）电梯使用单位发生变更的，原使用单位应当按照安全技术规范的要求办理变更；
（八）加强电梯机房管理，不得允许无关人员入内；
（九）制定电梯事故应急预案，并定期进行应急演练；
（十）法律、法规和安全技术规范的其他相关规定。
分项义务 · 「电梯使用单位应当遵守下列规定：」
-/
def check_757531087719_14 := review .obligation 10
theorem rule_757531087719_14 (xs : List Item) :
    check_757531087719_14 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_757531087719_14 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_757531087719_14 (List.replicate 10 .yes) = .clear := by decide
example : check_757531087719_14 (List.replicate 10 .unknown) = .pending := by decide
example : check_757531087719_14 (List.replicate 9 .no) = .wrongCount := by decide

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文
第十七条　电梯乘用人应当遵守电梯安全注意事项和警示标志的要求，乘用人不得实施下列行为：
（一）乘用明示处于非正常状态或者超过额定载荷的电梯；
（二）使用载人电梯运载电动车或者其蓄电池；
（三）非法携带易燃易爆、有毒有害等危害电梯安全和乘用人安全的物品；
（四）在电梯内打闹、蹦跳、吸烟，或者在运行的自动扶梯、自动人行道攀爬、逆行以及在其出入口滞留；
（五）采用非正常手段开启电梯层门、轿厢门；
（六）破坏电梯安全标识、救援标识、零部件或者其他附属设施；
（七）非紧急状态下使用紧急停止装置、紧急报警装置或者拨打救援电话；
（八）其他影响电梯安全运行的行为。
监护人应当履行对被监护人安全乘用电梯的监护职责。
分项禁止 · 「电梯乘用人应当遵守电梯安全注意事项和警示标志的要求，乘用人不得实施下列行为：」
-/
def check_757531087719_17 := review .prohibition 8
theorem rule_757531087719_17 (xs : List Item) :
    check_757531087719_17 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_757531087719_17 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_757531087719_17 (List.replicate 8 .no) = .clear := by decide
example : check_757531087719_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_757531087719_17 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文
第十八条　电梯维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行。电梯维护保养单位应当对其维护保养的电梯安全性能负责。
开展电梯日常维护保养工作应当遵守下列规定：
（一）配备与其工作量相适应的作业人员、施工设备、检测仪器，建立并保证质量保证体系正常运转；
（二）与电梯使用单位签订电梯的日常维护保养合同应当包含安全技术规范规定的维护保养内容和要求、时间频次和期限，以及双方的权利、义务等内容；
（三）现场作业人员应当取得相应作业资格证书，作业现场应当设立警示标志，采取安全防护措施，保证作业安全；
（四）如实记载维护保养和故障处置情况，建立维护保养和故障处置记录，记录可以采取电子化方式，并至少保存四年；
（五）维护保养现场作业应当全程进行音像记录；
（六）不得将电梯日常维护保养业务转包、分包；
（七）不得出租、出借电梯维护保养资质；
（八）不得设置影响电梯正常运行的技术障碍；
（九）法律、法规和安全技术规范的其他规定。
分项义务 · 「开展电梯日常维护保养工作应当遵守下列规定：」
-/
def check_757531087719_18 := review .obligation 9
theorem rule_757531087719_18 (xs : List Item) :
    check_757531087719_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_757531087719_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_757531087719_18 (List.replicate 9 .yes) = .clear := by decide
example : check_757531087719_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_757531087719_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文
第二十二条　电梯有下列情形之一的，电梯使用管理单位可以委托具有相应能力、能对电梯实施安全评估并出具安全评估报告的机构或组织进行安全评估：
（一）发生安全事故或者故障率高；
（二）遭受水灾、火灾、雷击、地震等灾害，影响电梯安全运行；
（三）其他需要进行安全评估的。
受委托的安全评估机构或组织进行安全评估作业应当全程进行音像记录。
列举情形之一 · 「电梯有下列情形之一的，电梯使用管理单位可以委托具有相应能力、能对电梯实施安全评估并出具安全评估报告的机构或组织进行安全评估：」
-/
def check_757531087719_22 := review .alternative 3
theorem rule_757531087719_22 (xs : List Item) :
    check_757531087719_22 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_757531087719_22 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_757531087719_22 (List.replicate 3 .no) = .clear := by decide
example : check_757531087719_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_757531087719_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文
第二条　本条例适用于本市行政区域内的各级国家机关、企业事业单位、社会团体、其他组织和公民的科学技术进步活动及其管理。
地域和事项 · 「本条例适用于本市行政区域内的各级国家机关、企业事业单位、社会团体、其他组织和公民的科学技术进步活动及其管理。」
-/
def domain_86bf61c1e355_2 : Domain := ⟨"吉林省", "吉林市", "的各级国家机关、企业事业单位、社会团体、其他组织和公民的科学技术进步活动及其管理", false⟩
def check_86bf61c1e355_2 := route domain_86bf61c1e355_2
theorem rule_86bf61c1e355_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_86bf61c1e355_2 p c fact other = .included ↔ territory domain_86bf61c1e355_2 p c ∧
    fact domain_86bf61c1e355_2.subject = .yes ∧ (domain_86bf61c1e355_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_86bf61c1e355_2 p c fact other
example : check_86bf61c1e355_2 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_86bf61c1e355_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_86bf61c1e355_2 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文
第三条　本条例适用于本市行政区域内的绿化规划、建设、保护和管理。
地域和事项 · 「本条例适用于本市行政区域内的绿化规划、建设、保护和管理。」
-/
def domain_97a3e3e7b107_3 : Domain := ⟨"吉林省", "吉林市", "的绿化规划、建设、保护和管理", false⟩
def check_97a3e3e7b107_3 := route domain_97a3e3e7b107_3
theorem rule_97a3e3e7b107_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97a3e3e7b107_3 p c fact other = .included ↔ territory domain_97a3e3e7b107_3 p c ∧
    fact domain_97a3e3e7b107_3.subject = .yes ∧ (domain_97a3e3e7b107_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_97a3e3e7b107_3 p c fact other
example : check_97a3e3e7b107_3 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_97a3e3e7b107_3 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97a3e3e7b107_3 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文
第二条　本条例适用于本市行政区域内防洪及与其有关的一切活动。
地域和事项 · 「本条例适用于本市行政区域内防洪及与其有关的一切活动。」
-/
def domain_79a6d7b4b86b_2 : Domain := ⟨"吉林省", "吉林市", "防洪及与其有关的一切活动", false⟩
def check_79a6d7b4b86b_2 := route domain_79a6d7b4b86b_2
theorem rule_79a6d7b4b86b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_79a6d7b4b86b_2 p c fact other = .included ↔ territory domain_79a6d7b4b86b_2 p c ∧
    fact domain_79a6d7b4b86b_2.subject = .yes ∧ (domain_79a6d7b4b86b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_79a6d7b4b86b_2 p c fact other
example : check_79a6d7b4b86b_2 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_79a6d7b4b86b_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_79a6d7b4b86b_2 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文
第十条　餐厨垃圾排放单位应当遵守下列规定：
（一）与餐厨垃圾收运企业签订餐厨垃圾收运协议，并将协议报区环境卫生行政主管部门备案；
（二）餐厨垃圾产生后24小时内将其交给餐厨垃圾收运企业，产生量发生较大变化时，应当提前或者及时通知餐厨垃圾收运企业；
（三）将餐厨垃圾单独收集，不得混入餐具、玻璃、废纸、塑料等其它垃圾；
（四）餐厨垃圾收集容器应当保持完好、密闭、整洁，按照规定设置的油水分离设施应当保持正常使用；
（五）不得将餐厨垃圾随意倾倒、堆放，或者直接排放到生活垃圾收集设施、污水排水管道、雨水管道等市政公共设施及河道、渠道、湖泊、水库等场所。
分项义务 · 「餐厨垃圾排放单位应当遵守下列规定：」
-/
def check_dd1d8ebdf679_10 := review .obligation 5
theorem rule_dd1d8ebdf679_10 (xs : List Item) :
    check_dd1d8ebdf679_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dd1d8ebdf679_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dd1d8ebdf679_10 (List.replicate 5 .yes) = .clear := by decide
example : check_dd1d8ebdf679_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_dd1d8ebdf679_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文
第十二条　餐厨垃圾收运企业应当遵守下列规定：
（一）按照环境卫生作业标准、规范和收运协议，及时收运餐厨垃圾；
（二）收集餐厨垃圾作业后，应当对收集容器进行复位，清理作业场所，并向餐厨垃圾排放单位了解次日餐厨垃圾产生量可能变化情况，及时调整收运时间和频次；
（三）使用专用密闭车辆收运餐厨垃圾，保持运输车辆及相关设施完好、整洁，在运输过程中不得撒落、滴漏；
（四）在收集餐厨垃圾后，按照规定的时间和路线运至餐厨垃圾处置企业，不得将其他物质混入餐厨垃圾或者擅自倾倒、买卖、处置餐厨垃圾。
分项义务 · 「餐厨垃圾收运企业应当遵守下列规定：」
-/
def check_dd1d8ebdf679_12 := review .obligation 4
theorem rule_dd1d8ebdf679_12 (xs : List Item) :
    check_dd1d8ebdf679_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dd1d8ebdf679_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dd1d8ebdf679_12 (List.replicate 4 .yes) = .clear := by decide
example : check_dd1d8ebdf679_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_dd1d8ebdf679_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文
第十四条　餐厨垃圾处置企业应当遵守下列规定：
（一）按照要求配备餐厨垃圾处置设施、设备，并保证设施、设备运行良好；
（二）按照规定设立安全机构，配备安全管理人员，执行安全管理制度；
（三）按照国家有关规定和技术标准处置餐厨垃圾，不得转交其他单位和个人处置；
（四）严格遵守环境保护的有关规定，采取有效措施防止处置过程中造成二次污染；
（五）按照要求进行环境影响监测，定期对餐厨垃圾处置设施的性能和环保指标进行检测、评价，并向市环境卫生行政主管部门报告检测、评价结果。
分项义务 · 「餐厨垃圾处置企业应当遵守下列规定：」
-/
def check_dd1d8ebdf679_14 := review .obligation 5
theorem rule_dd1d8ebdf679_14 (xs : List Item) :
    check_dd1d8ebdf679_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dd1d8ebdf679_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dd1d8ebdf679_14 (List.replicate 5 .yes) = .clear := by decide
example : check_dd1d8ebdf679_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_dd1d8ebdf679_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文
第十六条　任何单位和个人不得实施下列行为：
(一)以餐厨垃圾为原料生产加工食品；
(二)使用未经无害化处理的餐厨垃圾喂养畜禽；
(三)利用废弃食用油脂生产食用油；
(四)非法掏捞、交易餐厨垃圾；
（五）其他利用餐厨垃圾危害食品安全的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_dd1d8ebdf679_16 := review .prohibition 5
theorem rule_dd1d8ebdf679_16 (xs : List Item) :
    check_dd1d8ebdf679_16 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_dd1d8ebdf679_16 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_dd1d8ebdf679_16 (List.replicate 5 .no) = .clear := by decide
example : check_dd1d8ebdf679_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_dd1d8ebdf679_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文
第三条　本条例适用于本市行政区域内的高危体育经营活动及管理。
地域和事项 · 「本条例适用于本市行政区域内的高危体育经营活动及管理。」
-/
def domain_d67817f844a9_3 : Domain := ⟨"吉林省", "吉林市", "的高危体育经营活动及管理", false⟩
def check_d67817f844a9_3 := route domain_d67817f844a9_3
theorem rule_d67817f844a9_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d67817f844a9_3 p c fact other = .included ↔ territory domain_d67817f844a9_3 p c ∧
    fact domain_d67817f844a9_3.subject = .yes ∧ (domain_d67817f844a9_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_d67817f844a9_3 p c fact other
example : check_d67817f844a9_3 "吉林省" "吉林市" (fun _ => .yes) .no = .included := by decide
example : check_d67817f844a9_3 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d67817f844a9_3 "吉林省" "吉林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文
第十条　从事高危体育经营活动的经营者，必须遵守下列规定：
（一）执行有关治安、消防、卫生、环境保护、救护等安全保障方面的管理规定；
（二）禁止利用体育经营活动及其场所进行赌博、暴力、淫秽、迷信以及其他危害健康的活动；
（三）从业人员应当佩戴标志，履行职责；
（四）保证服务质量，不得欺骗消费者。
分项义务 · 「从事高危体育经营活动的经营者，必须遵守下列规定：」
-/
def check_d67817f844a9_10 := review .obligation 4
theorem rule_d67817f844a9_10 (xs : List Item) :
    check_d67817f844a9_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d67817f844a9_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d67817f844a9_10 (List.replicate 4 .yes) = .clear := by decide
example : check_d67817f844a9_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_d67817f844a9_10 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
