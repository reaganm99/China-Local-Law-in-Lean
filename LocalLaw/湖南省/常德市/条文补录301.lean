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

/- 《常德市住宅小区物业服务监督若干规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
原文
第二条　符合成立业主大会条件的住宅小区，应当依法成立业主大会，选举业主委员会。有下列情形之一的，街道办事处、乡镇人民政府应当在三个月内组建物业管理委员会：
（一）住宅小区具备成立业主大会的条件，但确有困难未能成立，持续时间超过一年的；
（二）住宅小区业主委员会任期届满，未能选举产生下一任业主委员会，持续时间超过六个月的。
物业管理委员会负责组织业主共同决定物业管理事项，推动成立业主大会并选举产生业主委员会，监督物业服务企业依法履行合同义务。
列举情形之一 · 「有下列情形之一的，街道办事处、乡镇人民政府应当在三个月内组建物业管理委员会：」
-/
def check_205aa8142ac2_2 := review .alternative 2
theorem rule_205aa8142ac2_2 (xs : List Item) :
    check_205aa8142ac2_2 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_205aa8142ac2_2 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_205aa8142ac2_2 (List.replicate 2 .no) = .clear := by decide
example : check_205aa8142ac2_2 (List.replicate 2 .unknown) = .pending := by decide
example : check_205aa8142ac2_2 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文
第十三条　严格管理区内养犬人携带犬只出户，应当遵守下列规定：
（一）在犬只颈部佩戴公安机关发放的犬牌；
（二）用两米以内的犬绳或者犬链牵领犬只；
（三）在楼道、电梯及其他人员密集场所，怀抱犬只、收紧犬绳，或者为犬只佩戴嘴套；
（四）即时清理犬只排泄的粪便；
（五）法律、法规、规章的其他规定。
分项义务 · 「严格管理区内养犬人携带犬只出户，应当遵守下列规定：」
-/
def check_eb20ec0ccf3c_13 := review .obligation 5
theorem rule_eb20ec0ccf3c_13 (xs : List Item) :
    check_eb20ec0ccf3c_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_eb20ec0ccf3c_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_eb20ec0ccf3c_13 (List.replicate 5 .yes) = .clear := by decide
example : check_eb20ec0ccf3c_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_eb20ec0ccf3c_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文
第三十一条　实行宅基地退出制度。有下列情形之一的，无偿退出宅基地，宅基地由原集体经济组织收回：
（一）宅基地批准后超过许可有效期限未建设住房的；
（二）住房坍塌、拆除两年以上未恢复使用的；
（三）法律、法规、规章规定的其他情形。
集体经济组织成员无偿退出宅基地后，符合申请建设住房条件的，可以重新申请建设住房。
鼓励原集体经济组织成员自愿有偿退出宅基地。自愿有偿退出宅基地的补偿标准，由县（市、区）人民政府根据本地实际作出规定或者由农村集体经济组织与宅基地使用权人协商确定。
列举情形之一 · 「有下列情形之一的，无偿退出宅基地，宅基地由原集体经济组织收回：」
-/
def check_b4cd5f3e43f3_31 := review .alternative 3
theorem rule_b4cd5f3e43f3_31 (xs : List Item) :
    check_b4cd5f3e43f3_31 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b4cd5f3e43f3_31 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b4cd5f3e43f3_31 (List.replicate 3 .no) = .clear := by decide
example : check_b4cd5f3e43f3_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_b4cd5f3e43f3_31 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文
第十三条　在城市蓝线范围内，禁止下列行为：
（一）围湖造田、筑坝拦汊、明河改暗河等填占和分割水体的行为；
（二）建设除防洪、交通、水质水文监测、通讯、取水、排水、文化景观等公共设施以外的建（构）筑物；
（三）炸鱼、毒鱼、电鱼，设置拦网渔具，投放有害水生生物，捕杀野生鸟类；
（四）养殖珍珠，从事网箱、投饵、施肥养殖等污染水体的养殖经营活动；
（五）直接排放生产生活污水，倾倒、填埋垃圾、渣土、工业废渣、畜禽粪便等废弃物；
（六）设置洗车场；
（七）露天烧烤食品或者为露天烧烤食品提供场地、从事水上餐饮经营活动；
（八）开采地下水资源；
（九）法律、法规禁止的其他行为。
在城市蓝线范围内，除防洪、交通、水质水文监测、通讯、取水、排水、文化景观等公共设施以外，其他已经建成的建（构）筑物和设施不得进行改建和扩建。
在城市蓝线范围内，已经依法建成的珍珠养殖场和网箱设施应当依法拆除，由此给公民、法人或者其他组织造成财产损失的，市、区人民政府应当依法给予补偿。
分项禁止 · 「在城市蓝线范围内，禁止下列行为：」
-/
def check_9be2a5f6bec0_13 := review .prohibition 9
theorem rule_9be2a5f6bec0_13 (xs : List Item) :
    check_9be2a5f6bec0_13 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_9be2a5f6bec0_13 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_9be2a5f6bec0_13 (List.replicate 9 .no) = .clear := by decide
example : check_9be2a5f6bec0_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_9be2a5f6bec0_13 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文
第九条　在公共场所应当遵守下列规定：
（一）不使用污言秽语，不喧哗、嬉戏打闹，接打电话音量适度，乘坐公共交通工具使用电子设备时不外放声音；
（二）等候服务时依次排队；
（三）爱护公共设施，不踩踏、躺卧公共座椅；
（四）文明如厕，保持公厕卫生；
（五）咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（六）组织娱乐、健身、促销、庆典等活动时使用音响器材音量符合标准，不干扰他人正常生产生活；
（七）其他应当遵守的公共场所行为规范。
分项义务 · 「在公共场所应当遵守下列规定：」
-/
def check_4abf8979d4ce_9 := review .obligation 7
theorem rule_4abf8979d4ce_9 (xs : List Item) :
    check_4abf8979d4ce_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4abf8979d4ce_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4abf8979d4ce_9 (List.replicate 7 .yes) = .clear := by decide
example : check_4abf8979d4ce_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_4abf8979d4ce_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文
第二条　本条例适用于本市行政区域内生活垃圾的分类、投放、清扫、收集、运输、处理以及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内生活垃圾的分类、投放、清扫、收集、运输、处理以及相关管理活动。」
-/
def domain_b9067eec8956_2 : Domain := ⟨"湖南省", "常德市", "生活垃圾的分类、投放、清扫、收集、运输、处理以及相关管理活动", false⟩
def check_b9067eec8956_2 := route domain_b9067eec8956_2
theorem rule_b9067eec8956_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b9067eec8956_2 p c fact other = .included ↔ territory domain_b9067eec8956_2 p c ∧
    fact domain_b9067eec8956_2.subject = .yes ∧ (domain_b9067eec8956_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b9067eec8956_2 p c fact other
example : check_b9067eec8956_2 "湖南省" "常德市" (fun _ => .yes) .no = .included := by decide
example : check_b9067eec8956_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b9067eec8956_2 "湖南省" "常德市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文
第六条　相关部门应当履行下列职责：
（一）城市管理部门主管生活垃圾管理工作，制定生活垃圾分类指南和管理目标，建设与管理生活垃圾基础设施，对生活垃圾管理工作进行指导、考核和监督；
（二）农业农村部门指导农村开展生活垃圾分类处理，监督农村地区垃圾中转站之前的生活垃圾分类投放、清扫、收集、运输工作；
（三）生态环境部门负责审批生活垃圾基础设施建设项目环境影响评价文件，监督管理有害垃圾收集、贮存、运输、处置过程中的污染防治；
（四）商务部门负责编制并实施可回收物回收发展规划和其他具体措施；
（五）教育部门负责将生活垃圾分类知识等纳入学校教育内容，指导生活垃圾分类教育和实践等；
（六）机关事务管理部门负责指导、督促、考核机关和企事业单位的生活垃圾分类工作；
（七）发展改革、工业和信息化、公安、财政、自然资源规划、住房和城乡建设、交通运输、卫生健康、市场监督管理、旅游等部门按照各自职责，开展生活垃圾管理的相关工作。
分项义务 · 「相关部门应当履行下列职责：」
-/
def check_b9067eec8956_6 := review .obligation 7
theorem rule_b9067eec8956_6 (xs : List Item) :
    check_b9067eec8956_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b9067eec8956_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b9067eec8956_6 (List.replicate 7 .yes) = .clear := by decide
example : check_b9067eec8956_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_b9067eec8956_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文
第七条　乡镇人民政府、街道办事处组织开展辖区内生活垃圾管理工作，履行下列职责：
（一）实施县（市、区）人民政府生活垃圾治理规划；
（二）组织、调度本辖区内生活垃圾的分类、收集、运输；
（三）指导、督促村民委员会、居民委员会开展生活垃圾管理工作；
（四）协助开展生活垃圾中转站建设、维护和管理工作；
（五）法律法规规定的其他职责。
分项义务 · 「乡镇人民政府、街道办事处组织开展辖区内生活垃圾管理工作，履行下列职责：」
-/
def check_b9067eec8956_7 := review .obligation 5
theorem rule_b9067eec8956_7 (xs : List Item) :
    check_b9067eec8956_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b9067eec8956_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b9067eec8956_7 (List.replicate 5 .yes) = .clear := by decide
example : check_b9067eec8956_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_b9067eec8956_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文
第二十一条　生活垃圾的收集、运输单位，应当遵守下列规定：
（一）使用符合国家规定和本市生活垃圾类别标志、标识的密闭化车辆，防止污水滴漏、扬尘等；
（二）按照规定的时间、地点、路线，分类收集、运输至指定场所；
（三）收集、运输过程中不得沿途丢弃、遗撒生活垃圾；
（四）建立台账，如实记录生活垃圾来源、种类、数量、去向等；
（五）将收集、运输的生活垃圾交由具备相应资质条件的单位进行资源化利用或者无害化处理；
（六）法律、法规的其他规定和行业规范、操作规程。
分项义务 · 「生活垃圾的收集、运输单位，应当遵守下列规定：」
-/
def check_b9067eec8956_21 := review .obligation 6
theorem rule_b9067eec8956_21 (xs : List Item) :
    check_b9067eec8956_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b9067eec8956_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b9067eec8956_21 (List.replicate 6 .yes) = .clear := by decide
example : check_b9067eec8956_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_b9067eec8956_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文
第五条　西洞庭湖国家级自然保护区管理局是西洞庭湖国际重要湿地的保护管理机构。湿地保护管理机构应当履行下列职责：
（一）贯彻执行有关法律、法规、规章；
（二）组织实施保护区总体规划和生态旅游等专项规划；
（三）开展保护区自然资源调查和环境监测，建立湿地生态预警机制；
（四）开展保护区相关科学研究和公众宣传教育工作，参与国际、国内相关学术交流与技术合作，建立保护区档案和信息管理系统；
（五）对保护区范围内单位和个人的相关活动进行监督管理，依法制止和查处破坏湿地生态环境的违法行为；
（六）会同有关部门组织实施保护区生态修复，依法保护野生动植物；
（七）会同有关部门组织实施保护区生态补偿工作；
（八）法律、法规、规章规定的其他职责。
分项义务 · 「湿地保护管理机构应当履行下列职责：」
-/
def check_721238442bfd_5 := review .obligation 8
theorem rule_721238442bfd_5 (xs : List Item) :
    check_721238442bfd_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_721238442bfd_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_721238442bfd_5 (List.replicate 8 .yes) = .clear := by decide
example : check_721238442bfd_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_721238442bfd_5 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
