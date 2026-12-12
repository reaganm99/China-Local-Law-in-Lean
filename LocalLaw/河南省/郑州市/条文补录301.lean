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

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文
第二条　本条例适用于本市行政区域内土地所有权、使用权的确认和土地权属争议的处理。
地域和事项 · 「本条例适用于本市行政区域内土地所有权、使用权的确认和土地权属争议的处理。」
-/
def domain_3a24525bf72e_2 : Domain := ⟨"河南省", "郑州市", "土地所有权、使用权的确认和土地权属争议的处理", false⟩
def check_3a24525bf72e_2 := route domain_3a24525bf72e_2
theorem rule_3a24525bf72e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a24525bf72e_2 p c fact other = .included ↔ territory domain_3a24525bf72e_2 p c ∧
    fact domain_3a24525bf72e_2.subject = .yes ∧ (domain_3a24525bf72e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a24525bf72e_2 p c fact other
example : check_3a24525bf72e_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_3a24525bf72e_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a24525bf72e_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文
第十三条　有下列情形之一的，不动产登记机构可以进行实地查看，填写并保存实地查看记录：
（一）在建建筑物抵押权登记；
（二）因不动产灭失导致的注销登记；
（三）不动产登记机构认为需要实地查看的其他情形。
不动产登记机构进行实地查看时，申请人应当予以配合。
列举情形之一 · 「有下列情形之一的，不动产登记机构可以进行实地查看，填写并保存实地查看记录：」
-/
def check_6aed884532a2_13 := review .alternative 3
theorem rule_6aed884532a2_13 (xs : List Item) :
    check_6aed884532a2_13 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_6aed884532a2_13 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_6aed884532a2_13 (List.replicate 3 .no) = .clear := by decide
example : check_6aed884532a2_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_6aed884532a2_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文
第二条　本市行政区域内的专利促进和保护工作，适用本条例。
地域和事项 · 「本市行政区域内的专利促进和保护工作，适用本条例。」
-/
def domain_9e9baa383560_2 : Domain := ⟨"河南省", "郑州市", "的专利促进和保护工作", false⟩
def check_9e9baa383560_2 := route domain_9e9baa383560_2
theorem rule_9e9baa383560_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e9baa383560_2 p c fact other = .included ↔ territory domain_9e9baa383560_2 p c ∧
    fact domain_9e9baa383560_2.subject = .yes ∧ (domain_9e9baa383560_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e9baa383560_2 p c fact other
example : check_9e9baa383560_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_9e9baa383560_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e9baa383560_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文
第二条　本条例适用于本市行政区域内中小学校（以下简称学校）教育教学活动期间学生人身伤害事故的预防与处理。
地域和事项 · 「本条例适用于本市行政区域内中小学校（以下简称学校）教育教学活动期间学生人身伤害事故的预防与处理。」
-/
def domain_5aca8cfa0025_2 : Domain := ⟨"河南省", "郑州市", "中小学校（以下简称学校）教育教学活动期间学生人身伤害事故的预防与处理", false⟩
def check_5aca8cfa0025_2 := route domain_5aca8cfa0025_2
theorem rule_5aca8cfa0025_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5aca8cfa0025_2 p c fact other = .included ↔ territory domain_5aca8cfa0025_2 p c ∧
    fact domain_5aca8cfa0025_2.subject = .yes ∧ (domain_5aca8cfa0025_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5aca8cfa0025_2 p c fact other
example : check_5aca8cfa0025_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_5aca8cfa0025_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5aca8cfa0025_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文
第七条　市、县（市、区）教育行政部门应当履行下列职责：
（一）督促学校实施有关安全法律、法规；
（二）会同有关部门制定中小学校学生人身伤害事故预防与处理的具体办法和应急预案；
（三）将学校安全工作纳入学校目标管理内容；
（四）定期检查学校落实预防措施情况；
（五）法律、法规规定的其他职责。
分项义务 · 「市、县（市、区）教育行政部门应当履行下列职责：」
-/
def check_5aca8cfa0025_7 := review .obligation 5
theorem rule_5aca8cfa0025_7 (xs : List Item) :
    check_5aca8cfa0025_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5aca8cfa0025_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5aca8cfa0025_7 (List.replicate 5 .yes) = .clear := by decide
example : check_5aca8cfa0025_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_5aca8cfa0025_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文
第二十七条　参展单位在会展活动期间不得有下列行为：
（一）从事与会展名称、内容不符的展览活动；
（二）进行虚假或者引人误解的宣传；
（三）展示、展销假冒伪劣商品；
（四）侵犯他人知识产权；
（五）扰乱会展活动秩序的其他行为。
举办单位应当在会展现场设置投诉处理点，或者委托律师事务所、仲裁机构、调解组织、公证机构等法律服务机构进驻现场处理纠纷。
分项禁止 · 「参展单位在会展活动期间不得有下列行为：」
-/
def check_a8758115b564_27 := review .prohibition 5
theorem rule_a8758115b564_27 (xs : List Item) :
    check_a8758115b564_27 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_a8758115b564_27 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_a8758115b564_27 (List.replicate 5 .no) = .clear := by decide
example : check_a8758115b564_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_a8758115b564_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文
第十条　出租住房应当遵守下列规定：
（一）房屋符合建筑、消防、治安、防灾、卫生、环保、房屋安全等方面的标准和要求；
（二）具备供水、供电等基本居住条件；
（三）以原始设计的房间为最小出租单位，不得以分割、搭建形式改变住房内部结构；
（四）单间租住人数和人均租住面积符合市人民政府有关规定；
（五）起居室（厅）不得单独出租，厨房、卫生间、阳台、储藏室等非居住空间不得出租用于居住；
（六）法律、法规的其他规定。
禁止将违法建筑以及其他依法不得出租的房屋用于出租。
分项义务 · 「出租住房应当遵守下列规定：」
-/
def check_607d4feb01b4_10 := review .obligation 6
theorem rule_607d4feb01b4_10 (xs : List Item) :
    check_607d4feb01b4_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_607d4feb01b4_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_607d4feb01b4_10 (List.replicate 6 .yes) = .clear := by decide
example : check_607d4feb01b4_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_607d4feb01b4_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文
第十三条　出租人应当遵守下列规定：
（一）向承租人出示房屋权属证明、身份证明材料；出租共有住房的，需经其他共有人同意；
（二）不得向未提供身份证明材料的自然人、法人或者非法人组织出租住房；
（三）提供符合出租条件的住房和符合安全标准的设施、设备，告知承租人安全使用事项，与承租人约定进行安全检查；
（四）发现承租人在住房内有违法违规行为的，及时报告有关部门，并配合相关工作；
（五）不得采取停止供水、供电、供热、供燃气以及其他故意降低服务标准等方式，或者采取暴力、威胁等非法方式，强迫承租人变更、解除住房租赁合同，提前收回租赁住房；
（六）法律、法规的其他规定。
分项义务 · 「出租人应当遵守下列规定：」
-/
def check_607d4feb01b4_13 := review .obligation 6
theorem rule_607d4feb01b4_13 (xs : List Item) :
    check_607d4feb01b4_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_607d4feb01b4_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_607d4feb01b4_13 (List.replicate 6 .yes) = .clear := by decide
example : check_607d4feb01b4_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_607d4feb01b4_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文
第十四条　承租人应当遵守下列规定：
（一）向出租人提供承租人、共同居住人员的身份证明材料；
（二）合理、安全使用住房及设施、设备，不得擅自改变住房用途、结构、设施或者实施违法搭建行为；
（三）装修住房或者增设设施、设备的，应当征得出租人同意；
（四）遵守管理规约，不得损害相关权利人的合法权益；
（五）法律、法规的其他规定。
分项义务 · 「承租人应当遵守下列规定：」
-/
def check_607d4feb01b4_14 := review .obligation 5
theorem rule_607d4feb01b4_14 (xs : List Item) :
    check_607d4feb01b4_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_607d4feb01b4_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_607d4feb01b4_14 (List.replicate 5 .yes) = .clear := by decide
example : check_607d4feb01b4_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_607d4feb01b4_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第二十六条　停车场经营者应当遵守下列规定：
（一）在停车场出入口设置醒目的停车场标志，标明经营者信息、开放时间、停车泊位数量、收费标准和监督电话；
（二）实行停车场智能化管理，将相关信息实时接入全市统一的停车信息管理和服务系统；
（三）实行电子收费的停车场，同时提供现金收费服务，满足多元化支付需求；
（四）按照规定收取停车费用，出具合法的收费票据；
（五）保持停车场标志、标线及交通安全设施正常使用；
（六）维护停车场内车辆停放秩序和行驶秩序，不得在停车场内从事影响车辆行驶和停放的活动；
（七）配备相应的工作人员，统一着装，佩带明显标识；
（八）做好停车场防火、防盗等安全防范工作，发生火险、盗窃、抢劫及场内交通事故等情况时，应当依法采取紧急措施并及时向有关部门报告；
（九）按照规定填报停车场使用情况等相关资料；
（十）定期清点停车场内车辆，发现长期停放或者状况异常的车辆，应当及时向公安机关报告。
分项义务 · 「停车场经营者应当遵守下列规定：」
-/
def check_35b11c7e1a24_26 := review .obligation 10
theorem rule_35b11c7e1a24_26 (xs : List Item) :
    check_35b11c7e1a24_26 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_35b11c7e1a24_26 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_35b11c7e1a24_26 (List.replicate 10 .yes) = .clear := by decide
example : check_35b11c7e1a24_26 (List.replicate 10 .unknown) = .pending := by decide
example : check_35b11c7e1a24_26 (List.replicate 9 .no) = .wrongCount := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第二十七条　机动车停放者在停车场内应当遵守下列规定：
（一）听从停车场工作人员引导，在规定的停车位停车；
（二）按照规定缴纳停车服务费用；
（三）不得损坏停车场设施、设备；
（四）不得装载易燃、易爆、有毒、有害等危险物品进入停车场；
（五）不得在停车场内使用明火、试车、乱扔垃圾；
（六）不得在停车场内从事仓储、售卖、展览等与停车无关的活动；
（七）法律、法规规定的其他情形。
分项义务 · 「机动车停放者在停车场内应当遵守下列规定：」
-/
def check_35b11c7e1a24_27 := review .obligation 7
theorem rule_35b11c7e1a24_27 (xs : List Item) :
    check_35b11c7e1a24_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_35b11c7e1a24_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_35b11c7e1a24_27 (List.replicate 7 .yes) = .clear := by decide
example : check_35b11c7e1a24_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_35b11c7e1a24_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第三十三条　机动车停放者使用城市道路路内停车泊位时应当遵守下列规定：
（一）在允许停放的时段和范围停放车辆；
（二）按照标示方向在标线内停放车辆，不得压线、跨线或者逆向停放车辆；
（三）因交通管制、突发事件处置、应急抢险等需要车辆立即驶离的，应当按照要求驶离；
（四）法律、法规规定的其他情形。
分项义务 · 「机动车停放者使用城市道路路内停车泊位时应当遵守下列规定：」
-/
def check_35b11c7e1a24_33 := review .obligation 4
theorem rule_35b11c7e1a24_33 (xs : List Item) :
    check_35b11c7e1a24_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_35b11c7e1a24_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_35b11c7e1a24_33 (List.replicate 4 .yes) = .clear := by decide
example : check_35b11c7e1a24_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_35b11c7e1a24_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文
第七条　禁止吸烟的公共场所的所在单位应当遵守下列规定：
（一）建立健全禁止吸烟的管理责任制度；
（二）在禁止吸烟的公共场所设置明显的禁止吸烟标志，不得摆放烟具；
（三）禁止在公共场所设置烟草广告；
（四）做好公共场所禁止吸烟和吸烟有害健康的宣传教育工作。
前款第三项规定的公共场所不包括商场。
分项义务 · 「禁止吸烟的公共场所的所在单位应当遵守下列规定：」
-/
def check_c7120acc21f7_7 := review .obligation 4
theorem rule_c7120acc21f7_7 (xs : List Item) :
    check_c7120acc21f7_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c7120acc21f7_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c7120acc21f7_7 (List.replicate 4 .yes) = .clear := by decide
example : check_c7120acc21f7_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_c7120acc21f7_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文
第五条　本条例适用于本市行政区域内国道、省道、县道和乡道的公路路政管理。
地域和事项 · 「本条例适用于本市行政区域内国道、省道、县道和乡道的公路路政管理。」
-/
def domain_af0f8ff53a8a_5 : Domain := ⟨"河南省", "郑州市", "国道、省道、县道和乡道的公路路政管理", false⟩
def check_af0f8ff53a8a_5 := route domain_af0f8ff53a8a_5
theorem rule_af0f8ff53a8a_5 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_af0f8ff53a8a_5 p c fact other = .included ↔ territory domain_af0f8ff53a8a_5 p c ∧
    fact domain_af0f8ff53a8a_5.subject = .yes ∧ (domain_af0f8ff53a8a_5.hasReferral = false ∨ other = .no) :=
  included_iff domain_af0f8ff53a8a_5 p c fact other
example : check_af0f8ff53a8a_5 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_af0f8ff53a8a_5 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_af0f8ff53a8a_5 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文
第三条　本市行政区域内农业投资的筹集、使用、管理和监督，适用本条例。
地域和事项 · 「本市行政区域内农业投资的筹集、使用、管理和监督，适用本条例。」
-/
def domain_d4abce5eb44e_3 : Domain := ⟨"河南省", "郑州市", "农业投资的筹集、使用、管理和监督", false⟩
def check_d4abce5eb44e_3 := route domain_d4abce5eb44e_3
theorem rule_d4abce5eb44e_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d4abce5eb44e_3 p c fact other = .included ↔ territory domain_d4abce5eb44e_3 p c ∧
    fact domain_d4abce5eb44e_3.subject = .yes ∧ (domain_d4abce5eb44e_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_d4abce5eb44e_3 p c fact other
example : check_d4abce5eb44e_3 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_d4abce5eb44e_3 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d4abce5eb44e_3 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第二条　本市行政区域内的劳动用工及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的劳动用工及其相关活动，适用本条例。」
-/
def domain_2dff372d98cb_2 : Domain := ⟨"河南省", "郑州市", "的劳动用工及其相关活动", false⟩
def check_2dff372d98cb_2 := route domain_2dff372d98cb_2
theorem rule_2dff372d98cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2dff372d98cb_2 p c fact other = .included ↔ territory domain_2dff372d98cb_2 p c ∧
    fact domain_2dff372d98cb_2.subject = .yes ∧ (domain_2dff372d98cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2dff372d98cb_2 p c fact other
example : check_2dff372d98cb_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_2dff372d98cb_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2dff372d98cb_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第二十八条　古树名木树冠垂直投影以及树冠垂直投影以外五米范围内不得有下列行为：
（一）修建建筑物、构筑物；
（二）在距地面三米以内进行地下空间开发、敷设管线；
（三）倾倒垃圾、堆放物料、挖坑取土、建坟；
（四）倾倒或者排放有毒有害的废渣、废液、废气；
（五）使用明火或者焚烧；
（六）危害古树名木正常生长的其他行为。
古树名木属于个人所有，因家庭生活必需且不危害古树名木生长的，不适用前款规定。
分项禁止 · 「古树名木树冠垂直投影以及树冠垂直投影以外五米范围内不得有下列行为：」
-/
def check_c7ab1e3d7b23_28 := review .prohibition 6
theorem rule_c7ab1e3d7b23_28 (xs : List Item) :
    check_c7ab1e3d7b23_28 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_c7ab1e3d7b23_28 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_c7ab1e3d7b23_28 (List.replicate 6 .no) = .clear := by decide
example : check_c7ab1e3d7b23_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_c7ab1e3d7b23_28 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第三十一条　对古树名木及古树后备资源应当坚持原地保护。任何单位和个人不得擅自移植古树名木及古树后备资源。
因重大基础设施或者重点工程项目建设施工，确实无法避让且无法对古树名木及古树后备资源进行有效保护的，在具有可行的移植方案和成熟的移植技术，且移植以及后期养护费用已经落实的情况下，建设单位可以申请移植。
申请移植应当提交下列材料：
（一）树木移植申请表（附现场、公示图片）；
（二）建设工程立项审批文件、规划许可手续；
（三）移植方案，包括移植地点、移植技术、移植养护单位、移植以及养护费用保障等事项。
申请移植的古树名木或者古树后备资源属于集体或者个人所有的，还应当提交与树木所有权人签订的补偿协议。
分项义务 · 「申请移植应当提交下列材料：」
-/
def check_c7ab1e3d7b23_31 := review .obligation 3
theorem rule_c7ab1e3d7b23_31 (xs : List Item) :
    check_c7ab1e3d7b23_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c7ab1e3d7b23_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c7ab1e3d7b23_31 (List.replicate 3 .yes) = .clear := by decide
example : check_c7ab1e3d7b23_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_c7ab1e3d7b23_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第三条　制定和实施城乡规划，应当遵循下列原则：
（一）坚持城乡统筹、合理布局、节约土地、集约发展，正确处理近期建设与远景发展的关系；
（二）注重改善城乡生态环境，促进资源、能源节约和综合利用，保护耕地等自然资源；
（三）妥善保护历史文化遗产，保持地方特色、民族特色和传统风貌；
（四）坚持先规划后建设，合理确定建设规模和时序，优先发展基础设施和公共服务设施，科学开发和利用地下空间；
（五）符合区域人口发展、国防建设、防灾减灾和公共卫生、公共安全的需要。
分项义务 · 「制定和实施城乡规划，应当遵循下列原则：」
-/
def check_61601bbe5521_3 := review .obligation 5
theorem rule_61601bbe5521_3 (xs : List Item) :
    check_61601bbe5521_3 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_61601bbe5521_3 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_61601bbe5521_3 (List.replicate 5 .yes) = .clear := by decide
example : check_61601bbe5521_3 (List.replicate 5 .unknown) = .pending := by decide
example : check_61601bbe5521_3 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第四十二条　在城市、镇规划区内国有土地上新建、改建、扩建建筑物、构筑物以及进行道路、管线和其他工程建设的，建设单位或者个人向城乡规划主管部门申请办理建设工程规划许可证应当提交下列材料：
（一）书面申请；
（二）使用土地的有关权属证明文件；
（三）建设项目批准、核准、备案文件或者相关文件；
（四）建设工程设计方案；
（五）法律、法规、规章规定的其他材料。
需编制修建性详细规划的建设工程，还应当提交修建性详细规划；对区域交通影响较大的建设工程还应当提交交通影响评价报告；对区域市政管网影响较大的建设工程还应当提交市政管网承载能力评价报告。
分项义务 · 「在城市、镇规划区内国有土地上新建、改建、扩建建筑物、构筑物以及进行道路、管线和其他工程建设的，建设单位或者个人向城乡规划主管部门申请办理建设工程规划许可证应当提交下列材料：」
-/
def check_61601bbe5521_42 := review .obligation 5
theorem rule_61601bbe5521_42 (xs : List Item) :
    check_61601bbe5521_42 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_61601bbe5521_42 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_61601bbe5521_42 (List.replicate 5 .yes) = .clear := by decide
example : check_61601bbe5521_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_61601bbe5521_42 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第四十三条　在城市、镇总体规划确定的建设用地范围内集体土地上，确需进行公益事业、公共服务设施、村民住宅建设的，建设单位或者个人向城乡规划主管部门申请办理建设工程规划许可证应当提交下列材料：
（一）书面申请；
（二）集体建设用地使用权属证明或者宅基地证；
（三）村（居）民委员会的意见；
（四）建设工程设计方案；
（五）法律、法规、规章规定的其他材料。
村民住宅建设应当严格控制建筑高度、建筑层数和建筑面积。未取得建设工程规划许可证或者未按照建设工程规划许可证进行建设的，建设单位或者个人应当无条件自行拆除，其费用自负。
分项义务 · 「在城市、镇总体规划确定的建设用地范围内集体土地上，确需进行公益事业、公共服务设施、村民住宅建设的，建设单位或者个人向城乡规划主管部门申请办理建设工程规划许可证应当提交下列材料：」
-/
def check_61601bbe5521_43 := review .obligation 5
theorem rule_61601bbe5521_43 (xs : List Item) :
    check_61601bbe5521_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_61601bbe5521_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_61601bbe5521_43 (List.replicate 5 .yes) = .clear := by decide
example : check_61601bbe5521_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_61601bbe5521_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文
第九条　城市规划预留中小学校、幼儿园建设用地，应当符合下列标准：
（一）每二万人口区域内预留一所三十六个班规模的中学建设用地；
（二）每一万人口区域内预留一所二十四个班规模的小学建设用地；
（三）国家规定的预留幼儿园建设用地标准。
城市规划预留中小学校、幼儿园建设用地的面积，应当符合国家有关建设标准的规定。
分项义务 · 「城市规划预留中小学校、幼儿园建设用地，应当符合下列标准：」
-/
def check_8967444abba4_9 := review .obligation 3
theorem rule_8967444abba4_9 (xs : List Item) :
    check_8967444abba4_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8967444abba4_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8967444abba4_9 (List.replicate 3 .yes) = .clear := by decide
example : check_8967444abba4_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_8967444abba4_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第二条　本市行政区域内城市供水及其相关活动，适用本条例。
本条例所称城市供水，包括城市公共供水和自建设施供水。
地域和事项 · 「本市行政区域内城市供水及其相关活动，适用本条例。」
-/
def domain_9ce0e58db64b_2 : Domain := ⟨"河南省", "郑州市", "城市供水及其相关活动", false⟩
def check_9ce0e58db64b_2 := route domain_9ce0e58db64b_2
theorem rule_9ce0e58db64b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9ce0e58db64b_2 p c fact other = .included ↔ territory domain_9ce0e58db64b_2 p c ∧
    fact domain_9ce0e58db64b_2.subject = .yes ∧ (domain_9ce0e58db64b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9ce0e58db64b_2 p c fact other
example : check_9ce0e58db64b_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_9ce0e58db64b_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9ce0e58db64b_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文
第二条　本市行政区域内城市公共汽车客运的规划、建设、运营、管理等活动，适用本条例。
地域和事项 · 「本市行政区域内城市公共汽车客运的规划、建设、运营、管理等活动，适用本条例。」
-/
def domain_30f08d120002_2 : Domain := ⟨"河南省", "郑州市", "城市公共汽车客运的规划、建设、运营、管理等活动", false⟩
def check_30f08d120002_2 := route domain_30f08d120002_2
theorem rule_30f08d120002_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_30f08d120002_2 p c fact other = .included ↔ territory domain_30f08d120002_2 p c ∧
    fact domain_30f08d120002_2.subject = .yes ∧ (domain_30f08d120002_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_30f08d120002_2 p c fact other
example : check_30f08d120002_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_30f08d120002_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_30f08d120002_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文
第三十五条　驾驶员、乘务员从事运营服务时，应当遵守下列规定：
（一）着装整洁，文明、安全行车，规范作业；
（二）遵守道路交通安全法律、法规，按照规定携带、佩戴相关证件和标识；
（三）准确播报线路名称、车辆开往方向和停靠站点名称；
（四）在规定的区域停靠，依次进出站；
（五）按照运营路线、班次、时间发车和行车，不得滞站、甩站、拒载，不得无故半途返回；
（六）不得要求乘客超出政府制定的票价标准购票、刷卡或者投币；
（七）为老、幼、病、残、孕等特殊乘客提供必要的帮助；
（八）维护乘车秩序，保护乘客安全，发现盗窃、诈骗等违法行为应当予以制止并报警；
（九）提供合法有效的车票。
分项义务 · 「驾驶员、乘务员从事运营服务时，应当遵守下列规定：」
-/
def check_30f08d120002_35 := review .obligation 9
theorem rule_30f08d120002_35 (xs : List Item) :
    check_30f08d120002_35 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_30f08d120002_35 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_30f08d120002_35 (List.replicate 9 .yes) = .clear := by decide
example : check_30f08d120002_35 (List.replicate 9 .unknown) = .pending := by decide
example : check_30f08d120002_35 (List.replicate 8 .no) = .wrongCount := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文
第三十七条　乘客应当遵守下列规定：
（一）在规定的停靠站（点）依次排队上下车；
（二）足额购票或者主动出示乘车票证；
（三）不得在运营车辆内吸烟、随地吐痰或者向车内外抛撒废弃物，以及从事营销活动、散发宣传品等行为；
（四）醉酒者、传染病患者、无人监护的精神病患者以及无成年人带领的学龄前儿童不得乘车；
（五）不得携带畜禽、猫、狗等动物乘车，有识别标识的服务犬除外；
（六）配合驾驶员、乘务员接受票证检验。
乘客违反前款规定的，驾驶员、乘务员应当及时制止或者劝阻；经制止或者劝阻拒不改正的，驾驶员、乘务员可以拒绝为其提供运营服务。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_30f08d120002_37 := review .obligation 6
theorem rule_30f08d120002_37 (xs : List Item) :
    check_30f08d120002_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_30f08d120002_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_30f08d120002_37 (List.replicate 6 .yes) = .clear := by decide
example : check_30f08d120002_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_30f08d120002_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文
第三十四条　承租人或其他非产权人的使用人对使用的公有房屋不得有下列行为：
（一）擅自拆除；
（二）擅自开设门、窗及改变房屋结构；
（三）故意损坏公有房屋的设施、设备；
（四）擅自加层；
（五）在公有房屋用地范围内建造私房或其他违法建筑。
承租人或其他非产权人的使用人确需改变公有房屋结构或变动附属设施、设备的，应征得出租人同意。
分项禁止 · 「承租人或其他非产权人的使用人对使用的公有房屋不得有下列行为：」
-/
def check_412aa4014a8c_34 := review .prohibition 5
theorem rule_412aa4014a8c_34 (xs : List Item) :
    check_412aa4014a8c_34 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_412aa4014a8c_34 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_412aa4014a8c_34 (List.replicate 5 .no) = .clear := by decide
example : check_412aa4014a8c_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_412aa4014a8c_34 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文
第十八条　携犬出户应当遵守下列规定：
（一）携带养犬证，具备犬只标识，犬只束犬链并由完全民事行为能力人牵领，犬链全长不得超过1.5米；
（二）避让老年人、残疾人、孕妇和儿童；
（三）不得让犬只在庭院、楼道大小便；
（四）携带清洁用具，及时清除犬只户外排泄物；
（五）乘坐电梯时应当采取怀抱或者为犬只戴嘴套等措施；
（六）不得乘坐公共汽车、地铁、电车、营运客船、出租汽车等公共交通工具；
（七）不得进入火车站、地铁站、汽车站、机场、广场、公园、运动场馆、博物馆、图书馆、美术馆、文化馆、科技馆、档案馆、城市展览馆、游园、商场、饭店、露天餐饮夜市、影剧院、歌舞厅、浴池等公共场所；
（八）不得进入机关、幼儿园、学校、医院（不含动物医院）等单位。
前款规定以外的公共场所，可以禁止携犬进入，并设置明显标识。
残疾人携带导盲犬、扶助犬的，不受本条第一款第六项至第八项规定的限制。
分项义务 · 「携犬出户应当遵守下列规定：」
-/
def check_09c82f26625d_18 := review .obligation 8
theorem rule_09c82f26625d_18 (xs : List Item) :
    check_09c82f26625d_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_09c82f26625d_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_09c82f26625d_18 (List.replicate 8 .yes) = .clear := by decide
example : check_09c82f26625d_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_09c82f26625d_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文
第四十一条　清运垃圾应当遵守下列规定：
（一）当日产生的垃圾当日清运，不得积存；
（二）装运现场必须清除干净；
（三）运输时应当密封、包扎、覆盖；
（四）不得沿途撒漏；
（五）倾倒在市容和环境卫生行政主管部门指定的地点，不得随意倾倒、抛撒。
分项义务 · 「清运垃圾应当遵守下列规定：」
-/
def check_6c397e3ba8c3_41 := review .obligation 5
theorem rule_6c397e3ba8c3_41 (xs : List Item) :
    check_6c397e3ba8c3_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6c397e3ba8c3_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6c397e3ba8c3_41 (List.replicate 5 .yes) = .clear := by decide
example : check_6c397e3ba8c3_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_6c397e3ba8c3_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文
第十五条　以出让方式取得国有土地使用权的，转让房地产时，必须符合下列条件：
（一）按照出让合同约定已经支付全部国有土地使用权出让金，并取得国有土地使用证；
（二）按照出让合同约定进行投资开发，属于房屋建设工程的，必须已经按出让合同约定完成投资总额的百分之二十五以上；
（三）按照出让合同约定属于成片开发土地的，必须形成工业用地、其他建设用地条件。
转让房地产时房屋已经建成的，还应当持有房屋所有权证书。
分项义务 · 「以出让方式取得国有土地使用权的，转让房地产时，必须符合下列条件：」
-/
def check_1f60d6f30c91_15 := review .obligation 3
theorem rule_1f60d6f30c91_15 (xs : List Item) :
    check_1f60d6f30c91_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1f60d6f30c91_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1f60d6f30c91_15 (List.replicate 3 .yes) = .clear := by decide
example : check_1f60d6f30c91_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_1f60d6f30c91_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文
第四十条　房地产中介服务机构应当具备下列条件：
（一）有自己的名称和组织机构；
（二）有固定的服务场所；
（三）有必要的财产和经费，能够独立承担民事责任；
（四）有足够数量具备相应资格的专业人员；
（五）法律、法规规定的其他条件。
凡符合前款规定设立房地产中介服务机构，应当到工商行政管理部门申请登记，办理营业执照。
房地产价格评估机构领取营业执照后三十日内，应当到房地产市场行政主管部门办理资质等级核定。
房地产咨询机构、房地产经纪机构、房屋置业担保机构在领取营业执照后三十日内，应当到房地产市场行政主管部门备案。
分项义务 · 「房地产中介服务机构应当具备下列条件：」
-/
def check_1f60d6f30c91_40 := review .obligation 5
theorem rule_1f60d6f30c91_40 (xs : List Item) :
    check_1f60d6f30c91_40 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1f60d6f30c91_40 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1f60d6f30c91_40 (List.replicate 5 .yes) = .clear := by decide
example : check_1f60d6f30c91_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_1f60d6f30c91_40 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文
第十四条　房地产开发项目的交付使用应当符合下列条件：
（一）建设工程已经验收合格并依法向有关部门备案；
（二）配套的基础设施和公共设施已经按照规划设计建成，并经验收合格；
（三）前期物业管理已经落实；
（四）法律、法规规定和当事人约定的其他条件。
不符合前款规定条件的房地产开发项目，不得交付使用。
分项义务 · 「房地产开发项目的交付使用应当符合下列条件：」
-/
def check_5ff23682b654_14 := review .obligation 4
theorem rule_5ff23682b654_14 (xs : List Item) :
    check_5ff23682b654_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5ff23682b654_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5ff23682b654_14 (List.replicate 4 .yes) = .clear := by decide
example : check_5ff23682b654_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_5ff23682b654_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文
第二条　本市行政区域内的城市更新活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内的城市更新活动及其监督管理，适用本条例。」
-/
def domain_acfc08276f16_2 : Domain := ⟨"河南省", "郑州市", "的城市更新活动及其监督管理", false⟩
def check_acfc08276f16_2 := route domain_acfc08276f16_2
theorem rule_acfc08276f16_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_acfc08276f16_2 p c fact other = .included ↔ territory domain_acfc08276f16_2 p c ∧
    fact domain_acfc08276f16_2.subject = .yes ∧ (domain_acfc08276f16_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_acfc08276f16_2 p c fact other
example : check_acfc08276f16_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_acfc08276f16_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_acfc08276f16_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文
第三十九条　施工现场应当采取下列措施：
（一）在施工现场出入口公示扬尘污染控制措施、施工现场负责人、环保监督员、监督管理部门、举报电话等信息；
（二）按照规定安装远程视频监控系统；
（三）在施工现场周边设置硬质密闭围挡，工地内暂未施工的区域应当覆盖、硬化或者绿化；
（四）土石方、拆除、洗刨工程作业时应当分段作业，采取洒水压尘措施，缩短起尘操作时间；
（五）气象预报风速达到四级以上或者出现重污染天气状况时，应当停止土石方作业、拆除工程以及其他可能产生扬尘污染的施工；
（六）建筑施工工地出口处应当设置车辆清洗设施及配套的排水、泥浆沉淀设施，防止泥水溢流；施工车辆经除泥、冲洗后方能驶出工地，不得带泥上路行驶；
（七）国家、省、市规定的其他措施。
分项义务 · 「施工现场应当采取下列措施：」
-/
def check_9879d3c21ec6_39 := review .obligation 7
theorem rule_9879d3c21ec6_39 (xs : List Item) :
    check_9879d3c21ec6_39 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9879d3c21ec6_39 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9879d3c21ec6_39 (List.replicate 7 .yes) = .clear := by decide
example : check_9879d3c21ec6_39 (List.replicate 7 .unknown) = .pending := by decide
example : check_9879d3c21ec6_39 (List.replicate 6 .no) = .wrongCount := by decide

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文
第二条　本市行政区域内家庭教育的实施、指导、支持和服务等，适用本办法。
地域和事项 · 「本市行政区域内家庭教育的实施、指导、支持和服务等，适用本办法。」
-/
def domain_b447e5185fd3_2 : Domain := ⟨"河南省", "郑州市", "家庭教育的实施、指导、支持和服务等", false⟩
def check_b447e5185fd3_2 := route domain_b447e5185fd3_2
theorem rule_b447e5185fd3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b447e5185fd3_2 p c fact other = .included ↔ territory domain_b447e5185fd3_2 p c ∧
    fact domain_b447e5185fd3_2.subject = .yes ∧ (domain_b447e5185fd3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b447e5185fd3_2 p c fact other
example : check_b447e5185fd3_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_b447e5185fd3_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b447e5185fd3_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文
第十一条　未成年人的父母或者其他监护人应当与未成年人共同生活，提高亲子陪伴质量，保持良好的亲子沟通。
未成年人的父母或者其他监护人，因外出务工或者其他原因依法委托他人代为照护时，应当听取未成年人的意见并做好心理疏导。
未成年人的父母或者其他监护人依法委托他人代为照护的，应当履行下列义务：
（一）及时将委托情况、外出地点和联系方式等信息告知未成年人就读学校及其住所地的村（居）民委员会，并加强沟通；
（二）定期与未成年人、被委托人联系，及时了解未成年人生活、学习、心理等情况；
（三）发现未成年人心理、行为异常时，应当及时采取相应措施。
被委托人应当依法履行照护职责，并将未成年人的有关情况及时告知委托人、未成年人就读学校及其住所地的村（居）民委员会。
分项义务 · 「未成年人的父母或者其他监护人依法委托他人代为照护的，应当履行下列义务：」
-/
def check_b447e5185fd3_11 := review .obligation 3
theorem rule_b447e5185fd3_11 (xs : List Item) :
    check_b447e5185fd3_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b447e5185fd3_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b447e5185fd3_11 (List.replicate 3 .yes) = .clear := by decide
example : check_b447e5185fd3_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_b447e5185fd3_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文
第四十五条　本办法适用于本市行政区域内的企业、事业单位和机关。
地域和事项 · 「本办法适用于本市行政区域内的企业、事业单位和机关。」
-/
def domain_f4fa7755f77a_45 : Domain := ⟨"河南省", "郑州市", "的企业、事业单位和机关", false⟩
def check_f4fa7755f77a_45 := route domain_f4fa7755f77a_45
theorem rule_f4fa7755f77a_45 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4fa7755f77a_45 p c fact other = .included ↔ territory domain_f4fa7755f77a_45 p c ∧
    fact domain_f4fa7755f77a_45.subject = .yes ∧ (domain_f4fa7755f77a_45.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4fa7755f77a_45 p c fact other
example : check_f4fa7755f77a_45 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_f4fa7755f77a_45 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4fa7755f77a_45 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第七条　市客运出租汽车行政主管部门及其客运出租汽车管理机构应当履行下列职责：
（一）会同有关方面编制行业发展规划；
（二）会同有关部门在机场、火车站、长途汽车站等乘客比较集中的场所设置客运出租汽车停车场，并做好管理工作；
（三）制定行业服务标准和有关管理制度；
（四）受理消费者投诉，维护消费者权益；
（五）开展法制教育，做好行业培训工作；
（六）依法查处违法行为，维护客运出租汽车市场秩序；
（七）法规、规章规定的其他职责。
分项义务 · 「市客运出租汽车行政主管部门及其客运出租汽车管理机构应当履行下列职责：」
-/
def check_ab3eb89e0c19_7 := review .obligation 7
theorem rule_ab3eb89e0c19_7 (xs : List Item) :
    check_ab3eb89e0c19_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ab3eb89e0c19_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ab3eb89e0c19_7 (List.replicate 7 .yes) = .clear := by decide
example : check_ab3eb89e0c19_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_ab3eb89e0c19_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第十一条　从事出租汽车经营的驾驶员，应当符合下列条件：
（一）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历；
（二）身体健康，无重大疾病或者职业禁忌症；
（三）年龄不超过六十五周岁；
（四）无交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录，机动车驾驶证最近连续三个记分周期内没有记满十二分记录；
（五）无暴力犯罪记录；
（六）按照规定经出租汽车驾驶员从业资格考试合格；
（七）法律、法规规定的其他条件。
符合条件的申请人，由市交通运输行政主管部门核发出租汽车驾驶员从业资格证。出租汽车驾驶员从业资格证经注册后，方可从事出租汽车营运。
被吊销从业资格证的驾驶员，自吊销之日起满五年的，可以重新申请出租汽车驾驶员从业资格证。
分项义务 · 「从事出租汽车经营的驾驶员，应当符合下列条件：」
-/
def check_ab3eb89e0c19_11 := review .obligation 7
theorem rule_ab3eb89e0c19_11 (xs : List Item) :
    check_ab3eb89e0c19_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ab3eb89e0c19_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ab3eb89e0c19_11 (List.replicate 7 .yes) = .clear := by decide
example : check_ab3eb89e0c19_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_ab3eb89e0c19_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第十六条　客运出租汽车经营者应当遵守下列规定：
（一）遵守法律、法规和规章，接受客运出租汽车行业管理；
（二）建立健全客运管理、车辆检修、安全行车、投诉受理、客运票据登记台帐等规章制度，制定服务规程、驾驶员守则；
（三）执行发展改革部门制定的收费标准，使用税务部门监制的专用票据，不得擅自增加收费项目、改变收费标准或使用其他收费凭证；
（四）不得允许无客运出租汽车客运资格证的驾驶员或被注销服务资格的驾驶员从事出租汽车营运；
（五）不得允许无车辆运营证或被暂扣车辆运营证的车辆从事客运出租营运；
（六）加强从业人员法制教育、职业道德教育和专业培训，建立学习和业务培训制度；
（七）为出租汽车驾驶员提供服务，办理有关客运营运手续，配合有关部门做好客运车辆的交通事故处理等事宜；
（八）按规定向客运出租汽车管理机构报送营运报表，接受客运出租汽车管理机构对其营运资料和票据的查阅。
分项义务 · 「客运出租汽车经营者应当遵守下列规定：」
-/
def check_ab3eb89e0c19_16 := review .obligation 8
theorem rule_ab3eb89e0c19_16 (xs : List Item) :
    check_ab3eb89e0c19_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ab3eb89e0c19_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ab3eb89e0c19_16 (List.replicate 8 .yes) = .clear := by decide
example : check_ab3eb89e0c19_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_ab3eb89e0c19_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文
第十九条　掘动道路施工应当遵守下列规定：
（一）能采取顶管过路的采取顶管施工；
（二）动工前报市政工程管理机构验线，竣工后报市政工程管理机构和公安机关交通管理部门验收；
（三）在限定的时间内施工和完工，并在施工现场的公示牌上标明工期和施工单位；
（四）施工现场设置明显的安全警示标志和防护设施；
（五）在指定的地点弃土、堆放材料；
（六）在不能断行的路段设置临时通行设施；
（七）施工中遇到管线冲突时，与有关部门协商一致后再行施工；
（八）分层夯实回填土，不得混入垃圾、泥浆及其他杂物；
（九）施工结束后，及时清运所积存垃圾、余土、废旧料、多余材料等，清除道路上的障碍，消除安全隐患。
分项义务 · 「掘动道路施工应当遵守下列规定：」
-/
def check_dacd27a390c5_19 := review .obligation 9
theorem rule_dacd27a390c5_19 (xs : List Item) :
    check_dacd27a390c5_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_dacd27a390c5_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_dacd27a390c5_19 (List.replicate 9 .yes) = .clear := by decide
example : check_dacd27a390c5_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_dacd27a390c5_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文
第四十九条　市、区市政工程管理机构应当履行下列义务：
（一）宣传、贯彻市政工程设施管理的法律、法规、规章；
（二）组织养护维修市政工程设施并使其发挥正常功能；
（三）及时组织排除市政工程设施故障；
（四）保护单位和公民使用市政工程设施的合法权益；
（五）提供有关市政工程设施方面的咨询服务。
分项义务 · 「市、区市政工程管理机构应当履行下列义务：」
-/
def check_dacd27a390c5_49 := review .obligation 5
theorem rule_dacd27a390c5_49 (xs : List Item) :
    check_dacd27a390c5_49 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dacd27a390c5_49 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dacd27a390c5_49 (List.replicate 5 .yes) = .clear := by decide
example : check_dacd27a390c5_49 (List.replicate 5 .unknown) = .pending := by decide
example : check_dacd27a390c5_49 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文
第二条　在本市行政区域内从事建筑市场活动，实施建筑市场监督管理，适用本条例。
地域和事项 · 「在本市行政区域内从事建筑市场活动，实施建筑市场监督管理，适用本条例。」
-/
def domain_3cff60a6dfe5_2 : Domain := ⟨"河南省", "郑州市", "从事建筑市场活动，实施建筑市场监督管理", false⟩
def check_3cff60a6dfe5_2 := route domain_3cff60a6dfe5_2
theorem rule_3cff60a6dfe5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3cff60a6dfe5_2 p c fact other = .included ↔ territory domain_3cff60a6dfe5_2 p c ∧
    fact domain_3cff60a6dfe5_2.subject = .yes ∧ (domain_3cff60a6dfe5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3cff60a6dfe5_2 p c fact other
example : check_3cff60a6dfe5_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_3cff60a6dfe5_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3cff60a6dfe5_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文
第七条　建设工程按照国家和省有关规定实行招标发包或者直接发包。
建设工程发包应当具备下列条件：
（一）发包单位为依法成立的法人或者其他组织；
（二）依法办理工程立项审批、核准或者备案手续；
（三）依法取得建设用地规划许可证或者土地使用权证；
（四）法律、法规规定的其他条件。
建设单位在取得建设工程规划许可证后，方可进行施工发包和监理发包。
分项义务 · 「建设工程发包应当具备下列条件：」
-/
def check_3cff60a6dfe5_7 := review .obligation 4
theorem rule_3cff60a6dfe5_7 (xs : List Item) :
    check_3cff60a6dfe5_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3cff60a6dfe5_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3cff60a6dfe5_7 (List.replicate 4 .yes) = .clear := by decide
example : check_3cff60a6dfe5_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_3cff60a6dfe5_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文
第二十八条　施工人员应当依法履行下列义务：
（一）依法取得相应的岗位证书；
（二）遵守安全生产的强制性标准、规章制度和操作规程；
（三）正确使用安全防护用品、机械设备；
（四）服从安全生产管理，接受安全生产、消防教育和培训；
（五）参加安全应急演练。
分项义务 · 「施工人员应当依法履行下列义务：」
-/
def check_679eae8673c3_28 := review .obligation 5
theorem rule_679eae8673c3_28 (xs : List Item) :
    check_679eae8673c3_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_679eae8673c3_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_679eae8673c3_28 (List.replicate 5 .yes) = .clear := by decide
example : check_679eae8673c3_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_679eae8673c3_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文
第二十九条　施工现场管理应当遵守下列规定：
（一）做好节水、节能、节材以及保护环境工作；
（二）实行物业化管理；
（三）按照规定安装远程视频监控系统；
（四）按照规定采取封闭围挡措施并设置警示标志，在工程危险部位采取防护措施；
（五）在主要出入口采取措施，保证车辆清洁，清洗污水应当综合循环利用，或者经处理达标后排入公共排水设施以及河道、水库、湖泊、渠道；
（六）拆除作业时采取安全防护措施；
（七）采取硬化、固化、绿化、覆盖、喷淋等综合降尘措施；
（八）临时用房应当采用不燃材料建造，采取防火分隔和安全疏散等防火技术措施；
（九）设置消防通道、消防水源，配备消防设施和灭火器材，并在施工现场入口处设置明显标志；
（十）采用密闭式运输车辆，及时清运施工废弃物；施工现场禁止焚烧垃圾和物料；
（十一）遇高温、暴风雨、冰雹等天气时，对施工人员和现场临时设施、起重机械、脚手架、围堰等重点部位采取必要的安全保障措施；
（十二）其他应当依法遵守的规定。
分项义务 · 「施工现场管理应当遵守下列规定：」
-/
def check_679eae8673c3_29 := review .obligation 12
theorem rule_679eae8673c3_29 (xs : List Item) :
    check_679eae8673c3_29 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_679eae8673c3_29 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_679eae8673c3_29 (List.replicate 12 .yes) = .clear := by decide
example : check_679eae8673c3_29 (List.replicate 12 .unknown) = .pending := by decide
example : check_679eae8673c3_29 (List.replicate 11 .no) = .wrongCount := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文
第十条　户外广告应当精心设计，符合城市美观和夜景要求。
户外广告设置应当符合下列规定：
（一）户外广告专项规划、户外广告设置技术规范；
（二）道路交通安全规范；
（三）环保和节能要求；
（四）安全技术规范和标准。
分项义务 · 「户外广告设置应当符合下列规定：」
-/
def check_f317c6cba3f7_10 := review .obligation 4
theorem rule_f317c6cba3f7_10 (xs : List Item) :
    check_f317c6cba3f7_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f317c6cba3f7_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f317c6cba3f7_10 (List.replicate 4 .yes) = .clear := by decide
example : check_f317c6cba3f7_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_f317c6cba3f7_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文
第十二条　招牌设置应当符合下列规定：
（一）设置位置、高度和宽度等技术规范和标准；
（二）内容限于本单位的名称、字号、商号、标识；
（三）与建（构）筑物和周围环境相协调；
（四）其他技术规范和标准。
多个单位共用一个场所或者一个建筑物内有多个单位的，设置招牌应当由该场所、建筑物的所有权人或者管理人统一规划，规范制作。
分项义务 · 「招牌设置应当符合下列规定：」
-/
def check_f317c6cba3f7_12 := review .obligation 4
theorem rule_f317c6cba3f7_12 (xs : List Item) :
    check_f317c6cba3f7_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f317c6cba3f7_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f317c6cba3f7_12 (List.replicate 4 .yes) = .clear := by decide
example : check_f317c6cba3f7_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_f317c6cba3f7_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文
第十二条　禁止实施下列危害房屋使用安全的行为：
（一）未经原设计单位或者具有相应资质等级的设计单位提出设计方案，擅自变动建筑主体和承重结构的；
（二）在承重墙上开挖壁柜、门窗等洞口或者扩大房屋承重墙上原有门窗尺寸的；
（三）超过设计标准增大荷载使用房屋的；
（四）降低房屋底层室内标高的；
（五）擅自改变房屋原建筑设计用途的；
（六）拆除或者改变商场、宾馆、饭店、影剧院、体育场馆等大型建筑中具有房屋抗震、防火、人防等整体功能的主体结构的；
（七）法律、法规禁止的其他危害房屋使用安全的行为。
分项禁止 · 「禁止实施下列危害房屋使用安全的行为：」
-/
def check_46296775661d_12 := review .prohibition 7
theorem rule_46296775661d_12 (xs : List Item) :
    check_46296775661d_12 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_46296775661d_12 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_46296775661d_12 (List.replicate 7 .no) = .clear := by decide
example : check_46296775661d_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_46296775661d_12 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文
第十九条　有下列情形之一，危及公共安全的，房屋使用安全责任人应当委托进行房屋安全鉴定：
（一）房屋地基基础、墙体或者其他承重构件出现明显下沉、裂缝、变形、腐蚀等情形；
（二）因自然灾害或者火灾、爆炸等事故造成房屋出现裂缝、变形、不均匀沉降等情形；
（三）房屋达到设计使用年限存在安全隐患仍需继续使用的；
（四）学校、医院、体育场馆等人员密集的公共建筑，不符合相关标准和规范且存在重大房屋安全隐患的；
（五）其他可能影响房屋安全需要鉴定的情形。
有前款规定的情形之一，房屋使用安全责任人不委托进行房屋安全鉴定的，县（市）、区房屋使用安全管理部门可以根据公共安全需要委托鉴定。经鉴定属于危险房屋的，鉴定费用由房屋使用安全责任人承担，特殊困难家庭可以申请房屋使用安全救助专项资金。
列举情形之一 · 「有下列情形之一，危及公共安全的，房屋使用安全责任人应当委托进行房屋安全鉴定：」
-/
def check_46296775661d_19 := review .alternative 5
theorem rule_46296775661d_19 (xs : List Item) :
    check_46296775661d_19 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_46296775661d_19 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_46296775661d_19 (List.replicate 5 .no) = .clear := by decide
example : check_46296775661d_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_46296775661d_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文
第二十条　既有建筑幕墙有下列情形之一，危及公共安全的，房屋使用安全责任人应当及时委托具有建筑幕墙检测能力的房屋安全鉴定单位进行鉴定：
（一）面板、连接构件或者局部墙面出现异常变形、脱落、爆裂等现象的；
（二）遭受风暴、地震、雷击、火灾、爆炸等自然灾害或者事故造成损坏的；
（三）相关建筑主体结构经检测、鉴定存在安全隐患的；
（四）其他存在安全隐患的情形。
既有建筑幕墙使用安全的监督管理按照有关规定执行。
列举情形之一 · 「既有建筑幕墙有下列情形之一，危及公共安全的，房屋使用安全责任人应当及时委托具有建筑幕墙检测能力的房屋安全鉴定单位进行鉴定：」
-/
def check_46296775661d_20 := review .alternative 4
theorem rule_46296775661d_20 (xs : List Item) :
    check_46296775661d_20 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_46296775661d_20 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_46296775661d_20 (List.replicate 4 .no) = .clear := by decide
example : check_46296775661d_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_46296775661d_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文
第四十三条　有下列情形之一的，县（市）、区房屋使用安全管理部门应当及时进行现场查勘：
（一）接到房屋安全隐患报告的；
（二）有关部门和单位在巡查检查中发现房屋安全隐患的；
（三）接到关于房屋使用安全举报、投诉的；
（四）通过其他途径获知房屋可能存在安全隐患的。
县（市）、区房屋使用安全管理部门经现场查勘后发现房屋存在安全隐患的，应当依法及时处理。市住房保障和房地产管理部门应当给予政策指导，提供必要的技术支持。
列举情形之一 · 「有下列情形之一的，县（市）、区房屋使用安全管理部门应当及时进行现场查勘：」
-/
def check_46296775661d_43 := review .alternative 4
theorem rule_46296775661d_43 (xs : List Item) :
    check_46296775661d_43 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_46296775661d_43 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_46296775661d_43 (List.replicate 4 .no) = .clear := by decide
example : check_46296775661d_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_46296775661d_43 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文
第二十九条　机动车维修使用的配件及材料必须符合下列要求：
（一）产品符合国家规定标准，并有质量检验合格证明；
（二）标明产品名称、生产厂名和地址；
（三）包装和商标符合国家有关规定和标准要求；
（四）实施生产许可证或者使用产品质量认证标志的产品，应有许可证或质量认证的编号、批准日期和有效日期。
禁止使用假冒伪劣和报废配件及材料。使用的旧件必须合格，并须征得托修方同意。
分项义务 · 「机动车维修使用的配件及材料必须符合下列要求：」
-/
def check_cb80a7714523_29 := review .obligation 4
theorem rule_cb80a7714523_29 (xs : List Item) :
    check_cb80a7714523_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cb80a7714523_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cb80a7714523_29 (List.replicate 4 .yes) = .clear := by decide
example : check_cb80a7714523_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_cb80a7714523_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文
第二十二条　具有餐饮、住宿功能的农家乐、民宿等农村经营场所应当遵守下列规定：
（一）配备灭火器、手电、逃生用口罩或者自救呼吸器等消防器材，按照规定设置独立式火灾探测报警器或者火灾自动报警系统，并保持完好有效；
（二）在安全出口、疏散通道、楼梯间设置消防安全疏散指示标志，安装应急照明设施；
（三）不得在客房内使用明火加热、取暖；在其他场所使用明火的，应当设置单独区域，并远离易燃易爆危险品存放地和柴草、饲草、农作物等可燃物堆放地，以及车辆停放区域；
（四）其他应当遵守的消防安全规定。
分项义务 · 「具有餐饮、住宿功能的农家乐、民宿等农村经营场所应当遵守下列规定：」
-/
def check_7c90de807578_22 := review .obligation 4
theorem rule_7c90de807578_22 (xs : List Item) :
    check_7c90de807578_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7c90de807578_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7c90de807578_22 (List.replicate 4 .yes) = .clear := by decide
example : check_7c90de807578_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_7c90de807578_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第三条　本条例适用于本市行政区域内燃气发展规划，燃气工程建设，燃气的生产、供应和使用，燃气设施保护，燃气器具的销售、安装、维修，燃气安全管理等活动。
地域和事项 · 「本条例适用于本市行政区域内燃气发展规划，燃气工程建设，燃气的生产、供应和使用，燃气设施保护，燃气器具的销售、安装、维修，燃气安全管理等活动。」
-/
def domain_c436ee3d9097_3 : Domain := ⟨"河南省", "郑州市", "燃气发展规划，燃气工程建设，燃气的生产、供应和使用，燃气设施保护，燃气器具的销售、安装、维修，燃气安全管理等活动", false⟩
def check_c436ee3d9097_3 := route domain_c436ee3d9097_3
theorem rule_c436ee3d9097_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c436ee3d9097_3 p c fact other = .included ↔ territory domain_c436ee3d9097_3 p c ∧
    fact domain_c436ee3d9097_3.subject = .yes ∧ (domain_c436ee3d9097_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_c436ee3d9097_3 p c fact other
example : check_c436ee3d9097_3 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_c436ee3d9097_3 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c436ee3d9097_3 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第十九条　管道燃气企业在燃气经营中应当遵守下列规定：
（一）无正当理由不得拒绝供气；
（二）建立健全用户档案；
（三）按照规定及时为用户安装、改装管道燃气设施，保证质量；
（四）检修燃气设施以及进行燃气设施安全检查，应事先通知用户；
（五）工作人员入户检修、检查、抄表，应佩戴统一的标志，文明作业，用语规范。
分项义务 · 「管道燃气企业在燃气经营中应当遵守下列规定：」
-/
def check_c436ee3d9097_19 := review .obligation 5
theorem rule_c436ee3d9097_19 (xs : List Item) :
    check_c436ee3d9097_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c436ee3d9097_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c436ee3d9097_19 (List.replicate 5 .yes) = .clear := by decide
example : check_c436ee3d9097_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_c436ee3d9097_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第二十三条　瓶装燃气企业应当遵守下列规定：
（一）初次使用或者重新检验后的燃气钢瓶应当抽取真空后再充装燃气；
（二）在用燃气钢瓶灌装前必须按规定抽取残液和进行瓶体检查，不符合规定的，不得灌装；
（三）燃气钢瓶灌装量应当与该瓶标识灌装量相符，其误差不得超过国家规定标准，充气后应当有记录，并粘贴检验合格标志；
（四）燃气企业应当将燃气钢瓶中的空重瓶分别存放；发现漏气瓶、超重瓶等不符合规定的燃气钢瓶，应当妥善处置，不得放入瓶库；
（五）严禁从槽车或贮灌上直接灌装燃气钢瓶；
（六）禁止灌装超过检验期限或检验不合格的燃气钢瓶。
分项义务 · 「瓶装燃气企业应当遵守下列规定：」
-/
def check_c436ee3d9097_23 := review .obligation 6
theorem rule_c436ee3d9097_23 (xs : List Item) :
    check_c436ee3d9097_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c436ee3d9097_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c436ee3d9097_23 (List.replicate 6 .yes) = .clear := by decide
example : check_c436ee3d9097_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_c436ee3d9097_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文
第二条　本条例适用于本市行政区域内的物业管理及其监督管理活动。
本条例所称物业管理，是指业主通过选聘物业服务人或者自行管理等方式，对物业服务区域内的建筑物及其附属设施和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本市行政区域内的物业管理及其监督管理活动。」
-/
def domain_b41c2e8766ba_2 : Domain := ⟨"河南省", "郑州市", "的物业管理及其监督管理活动", false⟩
def check_b41c2e8766ba_2 := route domain_b41c2e8766ba_2
theorem rule_b41c2e8766ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b41c2e8766ba_2 p c fact other = .included ↔ territory domain_b41c2e8766ba_2 p c ∧
    fact domain_b41c2e8766ba_2.subject = .yes ∧ (domain_b41c2e8766ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b41c2e8766ba_2 p c fact other
example : check_b41c2e8766ba_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_b41c2e8766ba_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b41c2e8766ba_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文
第三条　本条例适用于本市行政区域内的社会急救医疗活动。
地域和事项 · 「本条例适用于本市行政区域内的社会急救医疗活动。」
-/
def domain_1fed1a9eb02e_3 : Domain := ⟨"河南省", "郑州市", "的社会急救医疗活动", false⟩
def check_1fed1a9eb02e_3 := route domain_1fed1a9eb02e_3
theorem rule_1fed1a9eb02e_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1fed1a9eb02e_3 p c fact other = .included ↔ territory domain_1fed1a9eb02e_3 p c ∧
    fact domain_1fed1a9eb02e_3.subject = .yes ∧ (domain_1fed1a9eb02e_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_1fed1a9eb02e_3 p c fact other
example : check_1fed1a9eb02e_3 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_1fed1a9eb02e_3 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1fed1a9eb02e_3 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文
第九条　紧急医疗救援机构应当履行下列职责：
（一）社会急救医疗的组织、指挥、调度；
（二）建立健全社会急救医疗制度，对急救医疗中心（站）进行业务指导、考核和监督；
（三）接受同级人民政府或者卫生行政部门指派参与大型群众性活动的急救医疗保障及突发公共事件紧急医疗救援工作；
（四）实行二十四小时值班制度，随时接受急救医疗呼救，按照规定登记、保存和报告急救信息；
（五）定期组织急救医疗业务培训和应急演练，开展急救医学科研活动；
（六）宣传社会急救医疗知识，对各类专业性救护组织和社会性救护组织进行业务指导；
（七）保障通讯指挥调度平台、网络设备、通讯信息集成设备的运行；
（八）法律、法规规定的其他职责。
分项义务 · 「紧急医疗救援机构应当履行下列职责：」
-/
def check_1fed1a9eb02e_9 := review .obligation 8
theorem rule_1fed1a9eb02e_9 (xs : List Item) :
    check_1fed1a9eb02e_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1fed1a9eb02e_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1fed1a9eb02e_9 (List.replicate 8 .yes) = .clear := by decide
example : check_1fed1a9eb02e_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_1fed1a9eb02e_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文
第十条　急救医疗中心（站）应当履行下列职责：
（一）实行二十四小时应诊制度；
（二）服从紧急医疗救援机构的统一指挥、调度；
（三）负责急、危、重伤病员及灾害性、突发性事件伤病员的现场救护和转运工作，与接诊医疗机构办理交接手续；
（四）及时反馈急救医疗信息；
（五）开展急救技能培训、急救知识宣传工作；
（六）按照规定配备急救人员，配置并及时维护更新急救设备、器械；
（七）法律、法规规定的其他职责。
分项义务 · 「急救医疗中心（站）应当履行下列职责：」
-/
def check_1fed1a9eb02e_10 := review .obligation 7
theorem rule_1fed1a9eb02e_10 (xs : List Item) :
    check_1fed1a9eb02e_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1fed1a9eb02e_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1fed1a9eb02e_10 (List.replicate 7 .yes) = .clear := by decide
example : check_1fed1a9eb02e_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_1fed1a9eb02e_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文
第三条　本条例适用于本市行政区域内的国家机关、社会团体、企事业单位、其他组织以及公民的科普活动。
地域和事项 · 「本条例适用于本市行政区域内的国家机关、社会团体、企事业单位、其他组织以及公民的科普活动。」
-/
def domain_0ed205d25778_3 : Domain := ⟨"河南省", "郑州市", "的国家机关、社会团体、企事业单位、其他组织以及公民的科普活动", false⟩
def check_0ed205d25778_3 := route domain_0ed205d25778_3
theorem rule_0ed205d25778_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ed205d25778_3 p c fact other = .included ↔ territory domain_0ed205d25778_3 p c ∧
    fact domain_0ed205d25778_3.subject = .yes ∧ (domain_0ed205d25778_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ed205d25778_3 p c fact other
example : check_0ed205d25778_3 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_0ed205d25778_3 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ed205d25778_3 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文
第三十一条　科普工作者应当履行下列义务：
（一）坚持科学精神，遵守职业道德；
（二）学习现代科学知识，提高自身业务水平；
（三）面向公众开展科普活动；
（四）抵制反科学、伪科学，同封建迷信、愚昧落后现象作斗争；
（五）法律、法规规定的其他义务。
分项义务 · 「科普工作者应当履行下列义务：」
-/
def check_0ed205d25778_31 := review .obligation 5
theorem rule_0ed205d25778_31 (xs : List Item) :
    check_0ed205d25778_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0ed205d25778_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0ed205d25778_31 (List.replicate 5 .yes) = .clear := by decide
example : check_0ed205d25778_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_0ed205d25778_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文
第二条　本市行政区域内的节约用水及其管理活动，适用本条例。
地域和事项 · 「本市行政区域内的节约用水及其管理活动，适用本条例。」
-/
def domain_93431f97273a_2 : Domain := ⟨"河南省", "郑州市", "的节约用水及其管理活动", false⟩
def check_93431f97273a_2 := route domain_93431f97273a_2
theorem rule_93431f97273a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93431f97273a_2 p c fact other = .included ↔ territory domain_93431f97273a_2 p c ∧
    fact domain_93431f97273a_2.subject = .yes ∧ (domain_93431f97273a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93431f97273a_2 p c fact other
example : check_93431f97273a_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_93431f97273a_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93431f97273a_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文
第二十条　贾鲁河综合规划是贾鲁河干流区域内规划、建设、保护和管理的重要依据，由市人民政府组织有关部门编制，并向社会公布。
贾鲁河综合规划编制应当遵循下列要求：
（一）符合本市国民经济和社会发展规划、国土空间规划、流域综合规划及流域专项规划；
（二）结合贾鲁河水资源条件及其生态环境承载能力，正确处理生态环境保护、经济社会发展、开发利用之间的关系，制定贾鲁河水体、生态保育、生态品质、土壤等生态环境指标；
（三）完善贾鲁河防洪和公共服务功能，加强对贾鲁河保护管理区域内防洪设施和公共文化、体育健身、配套服务等便民服务设施的布局与引导；
（四）科学处理业态发展布局、开发建设项目、生态游憩设施等与贾鲁河整体风貌之间的关系；
（五）注重历史文化保护与传承，提升贾鲁河文化品位。
分项义务 · 「贾鲁河综合规划编制应当遵循下列要求：」
-/
def check_630ed554cab9_20 := review .obligation 5
theorem rule_630ed554cab9_20 (xs : List Item) :
    check_630ed554cab9_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_630ed554cab9_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_630ed554cab9_20 (List.replicate 5 .yes) = .clear := by decide
example : check_630ed554cab9_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_630ed554cab9_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文
第二十九条　贾鲁河保护管理区域内禁止下列行为：
（一）倾倒、抛撒垃圾、渣土或者其他废弃物，排放污染物；
（二）捕捞水生野生动物；擅自引进、释放或者丢弃外来物种；在禁止区域游泳、垂钓、野炊、烧烤；
（三）擅自堆放物料；
（四）擅自搭建建（构）筑物、设置户外广告；
（五）在景物、建（构）筑物或者设施上刻画、涂污、张贴；
（六）损毁树木、草坪、花坛、围栏，折采花果；
（七）擅自取土、取水、排水、阻水；
（八）清洗车辆；擅自乘用木筏、橡皮艇等浮动设施进入水域；
（九）法律、法规规定的其他行为。
前款第二项规定的禁止区域由市水行政主管部门会同贾鲁河干流区域县级人民政府划定，并向社会公布。
分项禁止 · 「贾鲁河保护管理区域内禁止下列行为：」
-/
def check_630ed554cab9_29 := review .prohibition 9
theorem rule_630ed554cab9_29 (xs : List Item) :
    check_630ed554cab9_29 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_630ed554cab9_29 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_630ed554cab9_29 (List.replicate 9 .no) = .clear := by decide
example : check_630ed554cab9_29 (List.replicate 9 .unknown) = .pending := by decide
example : check_630ed554cab9_29 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文
第十条　集会游行示威申请书应当载明下列事项：
（一）集会、游行、示威的目的、方式；
（二）集会、游行、示威的开始和结束时间、集合地点、解散地点及途经路线；
（三）参加集会、游行、示威的人数和人员构成；
（四）集会、游行、示威使用的标语、口号及其他宣传内容；
（五）集会、游行、示威使用的车辆及其牌照号码、音响设备及其他器材的种类和数量；
（六）负责人的姓名、职业、工作单位、住址、联系地址和电话号码；
（七）需要说明的其他事项。
以国家机关、社会团体、企业事业组织的名义申请组织或者参加集会、游行、示威的，必须经本单位负责人批准。申请书除载明前款规定的事项外，还必须经本单位负责人签名，并加盖公章。
分项义务 · 「集会游行示威申请书应当载明下列事项：」
-/
def check_7acf1d803c0b_10 := review .obligation 7
theorem rule_7acf1d803c0b_10 (xs : List Item) :
    check_7acf1d803c0b_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7acf1d803c0b_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7acf1d803c0b_10 (List.replicate 7 .yes) = .clear := by decide
example : check_7acf1d803c0b_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_7acf1d803c0b_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文
第九条　国家机关、人民团体、国有企事业单位在预防职务犯罪工作中应当履行下列职责：
（一）制定预防职务犯罪工作的具体措施并组织实施；
（二）严格执行法律、法规和廉政建设规定，建立健全重大事项集体决策和决策失误责任追究制度、重点部门和重点岗位权力制衡和人员轮岗制度、行政事业性收费及罚没收入等非税资金财务监管和审计制度、重大投资和资产处理及资金调配监督制度，对易发职务犯罪的岗位和环节加强监督和制约；
（三）对所管理的工作人员进行法制和纪律教育；
（四）对下级单位的预防职务犯罪工作进行指导、监督和检查；
（五）查处或协助查处职务违法违纪行为，对涉嫌职务犯罪的案件或线索，及时移送检察机关；
（六）加强商业道德和社会信用系统的建设，建立预防商业贿赂的有效机制，预防商业活动中的回扣、提成等贿赂犯罪行为；
（七）接受检察机关对预防职务犯罪工作的指导、监督，并如实提供有关资料；
（八）预防职务犯罪的其他职责。
国家机关、人民团体、国有企事业单位应当确定相应机构，并明确专人负责预防职务犯罪工作。
分项义务 · 「国家机关、人民团体、国有企事业单位在预防职务犯罪工作中应当履行下列职责：」
-/
def check_16219c7d61df_9 := review .obligation 8
theorem rule_16219c7d61df_9 (xs : List Item) :
    check_16219c7d61df_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_16219c7d61df_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_16219c7d61df_9 (List.replicate 8 .yes) = .clear := by decide
example : check_16219c7d61df_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_16219c7d61df_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文
第十一条　检察机关在预防职务犯罪工作中应当履行下列职责：
（一）结合实际制定预防职务犯罪工作计划；
（二）指导、督促、协调有关部门或单位开展预防职务犯罪工作；
（三）调查研究职务犯罪发生的原因、特点和规律，提出预防职务犯罪的意见和建议；
（四）与职务犯罪易发、多发的重点行业和单位联系协调，指导开展系统预防和专项预防活动；
（五）对预防职务犯罪工作中发现的涉嫌犯罪的线索进行预防调查；
（六）组织开展预防职务犯罪的宣传、咨询和教育活动，建立警示教育基地，分类、分层次对国家工作人员进行经常性的预防职务犯罪教育；
（七）建立预防职务犯罪信息网络，掌握职务犯罪动态，适时向社会发布预防职务犯罪工作的有关信息；
（八）会同有关部门建立预防职务犯罪联席会议、通报、协调等工作制度，推广预防职务犯罪工作的经验和做法；
（九）预防职务犯罪的其他职责。
分项义务 · 「检察机关在预防职务犯罪工作中应当履行下列职责：」
-/
def check_16219c7d61df_11 := review .obligation 9
theorem rule_16219c7d61df_11 (xs : List Item) :
    check_16219c7d61df_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_16219c7d61df_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_16219c7d61df_11 (List.replicate 9 .yes) = .clear := by decide
example : check_16219c7d61df_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_16219c7d61df_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文
第二条　本市行政区域内高效能社会治理网格化服务管理及其监督活动，适用本条例。
本条例所称网格，是指在城市社区、农村以及其他特定空间区域之内，按照有关规定划分的基层综合服务管理单元，分为城市社区网格、农村网格和专属网格。
本条例所称高效能社会治理网格化服务管理（以下简称网格化服务管理），是指在社会治理工作中，以网格为单元，整合各级各类治理资源，综合运用数字化智能化手段，将党的组织优势与数字技术优势深度融合，在网格内提供社会服务和进行社会管理的活动。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内高效能社会治理网格化服务管理及其监督活动，适用本条例。」
-/
def domain_a143e5bd4fff_2 : Domain := ⟨"河南省", "郑州市", "高效能社会治理网格化服务管理及其监督活动", false⟩
def check_a143e5bd4fff_2 := route domain_a143e5bd4fff_2
theorem rule_a143e5bd4fff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a143e5bd4fff_2 p c fact other = .included ↔ territory domain_a143e5bd4fff_2 p c ∧
    fact domain_a143e5bd4fff_2.subject = .yes ∧ (domain_a143e5bd4fff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a143e5bd4fff_2 p c fact other
example : check_a143e5bd4fff_2 "河南省" "郑州市" (fun _ => .yes) .no = .included := by decide
example : check_a143e5bd4fff_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a143e5bd4fff_2 "河南省" "郑州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
