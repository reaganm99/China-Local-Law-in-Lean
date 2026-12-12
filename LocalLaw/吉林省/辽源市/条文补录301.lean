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

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文
第二十二条　携带犬只出户，应当遵守下列规定：
（一）为犬只佩戴犬只识别牌；
（二）用长度二米以内的犬绳控制犬只；
（三）避让他人；
（四）即时制止犬只吠叫和攻击行为；
（五）即时清理犬只粪便和呕吐物；
（六）不得由无民事行为能力或者限制民事行为能力人单独携带犬只；
（七）进入楼道、电梯或者乘坐出租汽车，应当将犬只装入犬袋、犬笼或者怀抱犬只，其中乘坐出租汽车还应当征得驾驶员同意。
分项义务 · 「携带犬只出户，应当遵守下列规定：」
-/
def check_3d12b3eb342e_22 := review .obligation 7
theorem rule_3d12b3eb342e_22 (xs : List Item) :
    check_3d12b3eb342e_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3d12b3eb342e_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3d12b3eb342e_22 (List.replicate 7 .yes) = .clear := by decide
example : check_3d12b3eb342e_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_3d12b3eb342e_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文
第二条　本条例适用于本市行政区域内农村人居环境治理及其有关管理活动。
地域和事项 · 「本条例适用于本市行政区域内农村人居环境治理及其有关管理活动。」
-/
def domain_b3804afb5945_2 : Domain := ⟨"吉林省", "辽源市", "农村人居环境治理及其有关管理活动", false⟩
def check_b3804afb5945_2 := route domain_b3804afb5945_2
theorem rule_b3804afb5945_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b3804afb5945_2 p c fact other = .included ↔ territory domain_b3804afb5945_2 p c ∧
    fact domain_b3804afb5945_2.subject = .yes ∧ (domain_b3804afb5945_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b3804afb5945_2 p c fact other
example : check_b3804afb5945_2 "吉林省" "辽源市" (fun _ => .yes) .no = .included := by decide
example : check_b3804afb5945_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b3804afb5945_2 "吉林省" "辽源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文
第十三条　农村生活垃圾的收集、运输应当遵守下列规定：
（一）生活垃圾日产日清；
（二）对已经分类的生活垃圾分装运输；
（三）采取密闭等措施防止运输过程中丢弃、扬撒、遗漏垃圾以及滴漏污水；
（四）及时清理作业场地，保持生活垃圾中转站、生活垃圾收集转运场所及其周边环境干净整洁；
（五）其他法律、法规的规定。
分项义务 · 「农村生活垃圾的收集、运输应当遵守下列规定：」
-/
def check_b3804afb5945_13 := review .obligation 5
theorem rule_b3804afb5945_13 (xs : List Item) :
    check_b3804afb5945_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b3804afb5945_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b3804afb5945_13 (List.replicate 5 .yes) = .clear := by decide
example : check_b3804afb5945_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_b3804afb5945_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文
第二十四条　任何单位和个人都应当自觉维护水源清洁，不得实施下列行为：
（一）向河道、湖泊、湿地、水库、沟渠等水体排放粪便、污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物；
（二）损毁污水管网或者处理设施；
（三）向污水管网或者处理设施倾倒垃圾、渣土、施工泥浆等废弃物；
（四）其他影响水源清洁的行为。
分项禁止 · 「任何单位和个人都应当自觉维护水源清洁，不得实施下列行为：」
-/
def check_b3804afb5945_24 := review .prohibition 4
theorem rule_b3804afb5945_24 (xs : List Item) :
    check_b3804afb5945_24 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_b3804afb5945_24 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_b3804afb5945_24 (List.replicate 4 .no) = .clear := by decide
example : check_b3804afb5945_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_b3804afb5945_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文
第二条　本市行政区域内促进冰雪产业发展的规划、建设、运营、管理及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内促进冰雪产业发展的规划、建设、运营、管理及其相关活动，适用本条例。」
-/
def domain_da4e42fac18c_2 : Domain := ⟨"吉林省", "辽源市", "促进冰雪产业发展的规划、建设、运营、管理及其相关活动", false⟩
def check_da4e42fac18c_2 := route domain_da4e42fac18c_2
theorem rule_da4e42fac18c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_da4e42fac18c_2 p c fact other = .included ↔ territory domain_da4e42fac18c_2 p c ∧
    fact domain_da4e42fac18c_2.subject = .yes ∧ (domain_da4e42fac18c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_da4e42fac18c_2 p c fact other
example : check_da4e42fac18c_2 "吉林省" "辽源市" (fun _ => .yes) .no = .included := by decide
example : check_da4e42fac18c_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_da4e42fac18c_2 "吉林省" "辽源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文
第二条　本条例适用于本市行政区域内城乡社区治理等活动。
地域和事项 · 「本条例适用于本市行政区域内城乡社区治理等活动。」
-/
def domain_81363e7a7b78_2 : Domain := ⟨"吉林省", "辽源市", "城乡社区治理等活动", false⟩
def check_81363e7a7b78_2 := route domain_81363e7a7b78_2
theorem rule_81363e7a7b78_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_81363e7a7b78_2 p c fact other = .included ↔ territory domain_81363e7a7b78_2 p c ∧
    fact domain_81363e7a7b78_2.subject = .yes ∧ (domain_81363e7a7b78_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_81363e7a7b78_2 p c fact other
example : check_81363e7a7b78_2 "吉林省" "辽源市" (fun _ => .yes) .no = .included := by decide
example : check_81363e7a7b78_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_81363e7a7b78_2 "吉林省" "辽源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文
第三条　城乡社区治理工作应当遵守下列原则：
（一）坚持党的领导；
（二）坚持以人民为中心；
（三）坚持社会主义核心价值观；
（四）坚持自治、法治、德治相结合；
（五）坚持共建、共治、共享；
（六）坚持城乡统筹、因地制宜。
分项义务 · 「城乡社区治理工作应当遵守下列原则：」
-/
def check_81363e7a7b78_3 := review .obligation 6
theorem rule_81363e7a7b78_3 (xs : List Item) :
    check_81363e7a7b78_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_81363e7a7b78_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_81363e7a7b78_3 (List.replicate 6 .yes) = .clear := by decide
example : check_81363e7a7b78_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_81363e7a7b78_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文
第二十条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备专用车辆和人员，车辆应当符合国家和省有关生活垃圾收集、运输车辆标准要求，有明显的生活垃圾类别标识；
（二）按照规定的时间、频次将分类收集的生活垃圾运输至规定的转运站或者处理场所；
（三）清理作业场地，保持收集设施和周边环境干净整洁；
（四）收集、运输过程中不得随意倾倒、丢弃、遗撒生活垃圾和滴漏污水；
（五）建立台账记录生活垃圾的来源、种类、数量、去向等信息，并将相关信息定期报送所在地的环境卫生主管部门；
（六）不得擅自停业、歇业；
（七）不得倒卖、转让厨余垃圾；
（八）法律法规的其他规定。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_1b2583f55ed4_20 := review .obligation 8
theorem rule_1b2583f55ed4_20 (xs : List Item) :
    check_1b2583f55ed4_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1b2583f55ed4_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1b2583f55ed4_20 (List.replicate 8 .yes) = .clear := by decide
example : check_1b2583f55ed4_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_1b2583f55ed4_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文
第二十一条　生活垃圾处理单位应当遵守下列规定：
（一）按照规定的分类标准接收生活垃圾；
（二）保持生活垃圾分类处理设施正常运行；
（三）按照技术规范、操作规程和污染控制标准分类处理生活垃圾；
（四）按照规定及时治理生活垃圾分类处理过程中产生的污水、废气、废渣、噪声、粉尘等，防止次生污染；
（五）按照国家有关规定，安装使用监测设备，并与所在地生态环境主管部门的监控设备联网，实时监测污染物的排放情况，将污染排放数据实时公开；
（六）建立台账记录所处理生活垃圾的运输单位、种类、时间、数量等信息，并将相关信息定期报送所在地的环境卫生主管部门；
（七）不得擅自停业、歇业；
（八）法律法规的其他规定。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_1b2583f55ed4_21 := review .obligation 8
theorem rule_1b2583f55ed4_21 (xs : List Item) :
    check_1b2583f55ed4_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1b2583f55ed4_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1b2583f55ed4_21 (List.replicate 8 .yes) = .clear := by decide
example : check_1b2583f55ed4_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_1b2583f55ed4_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文
第二条　本市行政区域内建设于公园、广场、景观绿地和居民住宅区域的公共体育场地、器材和设备的管理，适用本条例。
地域和事项 · 「本市行政区域内建设于公园、广场、景观绿地和居民住宅区域的公共体育场地、器材和设备的管理，适用本条例。」
-/
def domain_bb748823ec89_2 : Domain := ⟨"吉林省", "辽源市", "建设于公园、广场、景观绿地和居民住宅区域的公共体育场地、器材和设备的管理", false⟩
def check_bb748823ec89_2 := route domain_bb748823ec89_2
theorem rule_bb748823ec89_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bb748823ec89_2 p c fact other = .included ↔ territory domain_bb748823ec89_2 p c ∧
    fact domain_bb748823ec89_2.subject = .yes ∧ (domain_bb748823ec89_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bb748823ec89_2 p c fact other
example : check_bb748823ec89_2 "吉林省" "辽源市" (fun _ => .yes) .no = .included := by decide
example : check_bb748823ec89_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bb748823ec89_2 "吉林省" "辽源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_4bd7faafca9d_2 : Domain := ⟨"吉林省", "辽源市", "的文明行为促进工作", false⟩
def check_4bd7faafca9d_2 := route domain_4bd7faafca9d_2
theorem rule_4bd7faafca9d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4bd7faafca9d_2 p c fact other = .included ↔ territory domain_4bd7faafca9d_2 p c ∧
    fact domain_4bd7faafca9d_2.subject = .yes ∧ (domain_4bd7faafca9d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4bd7faafca9d_2 p c fact other
example : check_4bd7faafca9d_2 "吉林省" "辽源市" (fun _ => .yes) .no = .included := by decide
example : check_4bd7faafca9d_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4bd7faafca9d_2 "吉林省" "辽源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文
第二条　本条例适用于本市行政区域内，从事梅花鹿人工养殖、生产加工、经营等产业相关活动以及东丰梅花鹿品种的保护利用。
地域和事项 · 「本条例适用于本市行政区域内，从事梅花鹿人工养殖、生产加工、经营等产业相关活动以及东丰梅花鹿品种的保护利用。」
-/
def domain_4376fc22870e_2 : Domain := ⟨"吉林省", "辽源市", "，从事梅花鹿人工养殖、生产加工、经营等产业相关活动以及东丰梅花鹿品种的保护利用", false⟩
def check_4376fc22870e_2 := route domain_4376fc22870e_2
theorem rule_4376fc22870e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4376fc22870e_2 p c fact other = .included ↔ territory domain_4376fc22870e_2 p c ∧
    fact domain_4376fc22870e_2.subject = .yes ∧ (domain_4376fc22870e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4376fc22870e_2 p c fact other
example : check_4376fc22870e_2 "吉林省" "辽源市" (fun _ => .yes) .no = .included := by decide
example : check_4376fc22870e_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4376fc22870e_2 "吉林省" "辽源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽源市电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
原文
第二条　在本市行政区域内，电动车停放充电消防安全及其监督管理，适用本规定。
地域和事项 · 「在本市行政区域内，电动车停放充电消防安全及其监督管理，适用本规定。」
-/
def domain_cf05b6d92fd0_2 : Domain := ⟨"吉林省", "辽源市", "，电动车停放充电消防安全及其监督管理", false⟩
def check_cf05b6d92fd0_2 := route domain_cf05b6d92fd0_2
theorem rule_cf05b6d92fd0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cf05b6d92fd0_2 p c fact other = .included ↔ territory domain_cf05b6d92fd0_2 p c ∧
    fact domain_cf05b6d92fd0_2.subject = .yes ∧ (domain_cf05b6d92fd0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cf05b6d92fd0_2 p c fact other
example : check_cf05b6d92fd0_2 "吉林省" "辽源市" (fun _ => .yes) .no = .included := by decide
example : check_cf05b6d92fd0_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cf05b6d92fd0_2 "吉林省" "辽源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《辽源市电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
原文
第十三条　使用电动车从事巡逻保洁等公共服务、物流外卖等生产经营活动的单位和企业，应当履行下列职责：
（一）将电动车停放充电管理纳入消防安全管理规章制度，明确消防安全责任人、管理人；
（二）规范电动车停放场所和充电设施设置和管理，配备专门管理人员；
（三）教育、监督员工落实电动车停放充电消防安全管理要求，组织开展消防安全宣传教育；
（四）其他依法应当履行的消防安全职责。
分项义务 · 「使用电动车从事巡逻保洁等公共服务、物流外卖等生产经营活动的单位和企业，应当履行下列职责：」
-/
def check_cf05b6d92fd0_13 := review .obligation 4
theorem rule_cf05b6d92fd0_13 (xs : List Item) :
    check_cf05b6d92fd0_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cf05b6d92fd0_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cf05b6d92fd0_13 (List.replicate 4 .yes) = .clear := by decide
example : check_cf05b6d92fd0_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_cf05b6d92fd0_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《辽源市电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
原文
第十四条　电动车租赁企业，应当履行下列职责：
（一）制定电动车停放场所和充电设施、调运环节消防安全管理规章制度，明确消防安全责任人、管理人；
（二）规范电动车停放和充电场所设置和管理，配备专门管理人员；
（三）落实电动车维修、保养、充电等消防安全管理要求；
（四）在电动车停放处设置醒目标识，标明使用方法、注意事项和报修电话等信息；
（五）及时清理违规停放的电动车；
（六）其他依法应当履行的消防安全职责。
分项义务 · 「电动车租赁企业，应当履行下列职责：」
-/
def check_cf05b6d92fd0_14 := review .obligation 6
theorem rule_cf05b6d92fd0_14 (xs : List Item) :
    check_cf05b6d92fd0_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cf05b6d92fd0_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cf05b6d92fd0_14 (List.replicate 6 .yes) = .clear := by decide
example : check_cf05b6d92fd0_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_cf05b6d92fd0_14 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
