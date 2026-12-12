import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第二十八条（节选）　学校教职工在履行职务中因故意或者重大过失造成学生人身伤害事故的，学校赔偿后，可以依法对该教职工追偿。
事后授权分支核对
-/
def check_44043b58d5e1_28 : Rule := ⟨"学校教职工在履行职务中因故意或者重大过失造成学生人身伤害事故的，学校赔偿后", .after, "", .permission, "依法对该教职工追偿"⟩
theorem rule_44043b58d5e1_28 (e : Evidence) :
    favorable (review check_44043b58d5e1_28 e) ↔ supported check_44043b58d5e1_28 e :=
  review_iff check_44043b58d5e1_28 e
example : tests check_44043b58d5e1_28 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第三十八条（节选）　由政府法制工作机构或者政府有关部门起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_85032ca7f8cb_38 : Rule := ⟨"由政府法制工作机构或者政府有关部门起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作机构", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_85032ca7f8cb_38 (e : Evidence) :
    favorable (review check_85032ca7f8cb_38 e) ↔ supported check_85032ca7f8cb_38 e :=
  review_iff check_85032ca7f8cb_38 e
example : tests check_85032ca7f8cb_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第十四条（节选）　业主委员会连续六个月不依法履行职责，严重损害业主权益的，或者业主委员会成员人数不足业主委员会组成人员总人数二分之一或者五分之一以上业主提出重新选举业主委员会的，街道办事处、乡镇人民政府应当指导业主大会召开会议，重新选举业主委员会。
条件履责分支核对
-/
def check_acefd529c497_14 : Rule := ⟨"业主委员会连续六个月不依法履行职责，严重损害业主权益的，或者业主委员会成员人数不足业主委员会组成人员总人数二分之一或者五分之一以上业主提出重新选举业主委员会的", .caseFact, "街道办事处、乡镇人民政府", .duty, "指导业主大会召开会议，重新选举业主委员会"⟩
theorem rule_acefd529c497_14 (e : Evidence) :
    favorable (review check_acefd529c497_14 e) ↔ supported check_acefd529c497_14 e :=
  review_iff check_acefd529c497_14 e
example : tests check_acefd529c497_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第三十条（节选）　业主大会成立后，租金标准需要调整的，建设单位等产权所有人应当与业主大会按照公平、合理的原则协商确定。
条件履责分支核对
-/
def check_acefd529c497_30 : Rule := ⟨"业主大会成立后，租金标准需要调整的", .caseFact, "建设单位等产权所有人", .duty, "与业主大会按照公平、合理的原则协商确定"⟩
theorem rule_acefd529c497_30 (e : Evidence) :
    favorable (review check_acefd529c497_30 e) ↔ supported check_acefd529c497_30 e :=
  review_iff check_acefd529c497_30 e
example : tests check_acefd529c497_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第十六条（节选）　引进资金、先进技术和先进管理方法，符合国家产业政策和发展方向的，市、县（市）区人民政府应当给予奖励。
条件履责分支核对
-/
def check_a9054735f30c_16 : Rule := ⟨"引进资金、先进技术和先进管理方法，符合国家产业政策和发展方向的", .caseFact, "市、县（市）区人民政府", .duty, "给予奖励"⟩
theorem rule_a9054735f30c_16 (e : Evidence) :
    favorable (review check_a9054735f30c_16 e) ↔ supported check_a9054735f30c_16 e :=
  review_iff check_a9054735f30c_16 e
example : tests check_a9054735f30c_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第二十七条（节选）　噪声敏感建筑物集中区域内，车辆防盗报警装置以鸣响方式报警后，车辆使用人应当及时处理，避免长时间鸣响干扰周围生活环境。
事后履责分支核对
-/
def check_c18dfeedc321_27 : Rule := ⟨"噪声敏感建筑物集中区域内，车辆防盗报警装置以鸣响方式报警后", .after, "车辆使用人", .duty, "及时处理，避免长时间鸣响干扰周围生活环境"⟩
theorem rule_c18dfeedc321_27 (e : Evidence) :
    favorable (review check_c18dfeedc321_27 e) ↔ supported check_c18dfeedc321_27 e :=
  review_iff check_c18dfeedc321_27 e
example : tests check_c18dfeedc321_27 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第三十一条（节选）　使用家用电器、乐器或者进行其他家庭娱乐活动的，应当控制音量或者采取其他有效措施，避免干扰他人正常生活、工作和学习。
条件履责分支核对
-/
def check_c18dfeedc321_31 : Rule := ⟨"使用家用电器、乐器或者进行其他家庭娱乐活动的", .caseFact, "", .duty, "控制音量或者采取其他有效措施，避免干扰他人正常生活、工作和学习"⟩
theorem rule_c18dfeedc321_31 (e : Evidence) :
    favorable (review check_c18dfeedc321_31 e) ↔ supported check_c18dfeedc321_31 e :=
  review_iff check_c18dfeedc321_31 e
example : tests check_c18dfeedc321_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第三十七条（节选）　车站、机场、码头等交通枢纽使用广播喇叭的，应当控制音量，降低噪声。
条件履责分支核对
-/
def check_c18dfeedc321_37 : Rule := ⟨"车站、机场、码头等交通枢纽使用广播喇叭的", .caseFact, "", .duty, "控制音量，降低噪声"⟩
theorem rule_c18dfeedc321_37 (e : Evidence) :
    favorable (review check_c18dfeedc321_37 e) ↔ supported check_c18dfeedc321_37 e :=
  review_iff check_c18dfeedc321_37 e
example : tests check_c18dfeedc321_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第十九条（节选）　建设项目绿化用地面积达不到本条例规定比例的，城乡规划部门不得审定建设工程项目修建性详细规划。
条件禁令分支核对
-/
def check_b01603cd0151_19 : Rule := ⟨"建设项目绿化用地面积达不到本条例规定比例的", .caseFact, "城乡规划部门", .ban, "审定建设工程项目修建性详细规划"⟩
theorem rule_b01603cd0151_19 (e : Evidence) :
    favorable (review check_b01603cd0151_19 e) ↔ supported check_b01603cd0151_19 e :=
  review_iff check_b01603cd0151_19 e
example : tests check_b01603cd0151_19 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第三十五条（节选）　因工程建设需要，确需改拆、移动的，建设单位应当征求供热企业或者热源企业的意见。
条件履责分支核对
-/
def check_ee7cbd50941c_35 : Rule := ⟨"因工程建设需要，确需改拆、移动的", .caseFact, "建设单位", .duty, "征求供热企业或者热源企业的意见"⟩
theorem rule_ee7cbd50941c_35 (e : Evidence) :
    favorable (review check_ee7cbd50941c_35 e) ↔ supported check_ee7cbd50941c_35 e :=
  review_iff check_ee7cbd50941c_35 e
example : tests check_ee7cbd50941c_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第二十二条（节选）　在用机动车船、新购或从外地迁入的机动车船（包括国产和进口的新、旧车船），在年检、申领牌证前，应当到所在地已取得法定资质认定的机动车船检测机构接受车船排放污染物检测。
事前履责分支核对
-/
def check_efcd18cdaea5_22 : Rule := ⟨"在用机动车船、新购或从外地迁入的机动车船（包括国产和进口的新、旧车船），在年检、申领牌证前", .before, "", .duty, "到所在地已取得法定资质认定的机动车船检测机构接受车船排放污染物检测"⟩
theorem rule_efcd18cdaea5_22 (e : Evidence) :
    favorable (review check_efcd18cdaea5_22 e) ↔ supported check_efcd18cdaea5_22 e :=
  review_iff check_efcd18cdaea5_22 e
example : tests check_efcd18cdaea5_22 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第二十条（节选）　工会劳动法律监督员违反本条例的规定，不依法履行职责的，应当对其予以解聘并收回监督员证件。
条件履责分支核对
-/
def check_d12ec12d1618_20 : Rule := ⟨"工会劳动法律监督员违反本条例的规定，不依法履行职责的", .caseFact, "", .duty, "对其予以解聘并收回监督员证件"⟩
theorem rule_d12ec12d1618_20 (e : Evidence) :
    favorable (review check_d12ec12d1618_20 e) ↔ supported check_d12ec12d1618_20 e :=
  review_iff check_d12ec12d1618_20 e
example : tests check_d12ec12d1618_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第七条（节选）　公务员在同一部门、单位或者同一岗位工作时间达到规定年限的，或者按规定需要任职回避的，应当按照本办法转任。
条件履责分支核对
-/
def check_0f53aeecd945_7 : Rule := ⟨"公务员在同一部门、单位或者同一岗位工作时间达到规定年限的，或者按规定需要任职回避的", .caseFact, "", .duty, "按照本办法转任"⟩
theorem rule_0f53aeecd945_7 (e : Evidence) :
    favorable (review check_0f53aeecd945_7 e) ↔ supported check_0f53aeecd945_7 e :=
  review_iff check_0f53aeecd945_7 e
example : tests check_0f53aeecd945_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第三十条（节选）　部队离休、退休干部和无军籍职工移交地方后，各级人民政府应当做好接收安置工作，落实其政治、生活待遇。
事后履责分支核对
-/
def check_2947e2d52673_30 : Rule := ⟨"部队离休、退休干部和无军籍职工移交地方后", .after, "各级人民政府", .duty, "做好接收安置工作，落实其政治、生活待遇"⟩
theorem rule_2947e2d52673_30 (e : Evidence) :
    favorable (review check_2947e2d52673_30 e) ↔ supported check_2947e2d52673_30 e :=
  review_iff check_2947e2d52673_30 e
example : tests check_2947e2d52673_30 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第十一条（节选）　已经取得其他省市确认的安全性自我声明或者试验用机动车临时行驶车号牌的，在本市申请安全性自我声明确认时，应当简化有关测试流程和项目。
当时履责分支核对
-/
def check_58d4255729b2_11 : Rule := ⟨"已经取得其他省市确认的安全性自我声明或者试验用机动车临时行驶车号牌的，在本市申请安全性自我声明确认时", .atEvent, "", .duty, "简化有关测试流程和项目"⟩
theorem rule_58d4255729b2_11 (e : Evidence) :
    favorable (review check_58d4255729b2_11 e) ↔ supported check_58d4255729b2_11 e :=
  review_iff check_58d4255729b2_11 e
example : tests check_58d4255729b2_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第二十条（节选）　展会举办时间三天以上的，展会主办单位或者承办单位应当在展会举办期间设立展会知识产权纠纷处理机构，公布纠纷处理机构的联系方式、纠纷处理规则等信息，并接受知识产权主管部门的指导、监督。
条件履责分支核对
-/
def check_f5d3abf38a96_20 : Rule := ⟨"展会举办时间三天以上的", .caseFact, "展会主办单位或者承办单位", .duty, "在展会举办期间设立展会知识产权纠纷处理机构，公布纠纷处理机构的联系方式、纠纷处理规则等信息，并接受知识产权主管部门的指导、监督"⟩
theorem rule_f5d3abf38a96_20 (e : Evidence) :
    favorable (review check_f5d3abf38a96_20 e) ↔ supported check_f5d3abf38a96_20 e :=
  review_iff check_f5d3abf38a96_20 e
example : tests check_f5d3abf38a96_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第三十条（节选）　发生突发性事件，造成或者可能造成饮用水水源污染事故的，责任单位或者个人应当采取应急措施，排除或者减轻污染危害，并立即报告所在地人民政府或者生态环境主管部门。
条件履责分支核对
-/
def check_a377b3df02c0_30 : Rule := ⟨"发生突发性事件，造成或者可能造成饮用水水源污染事故的", .caseFact, "责任单位或者个人", .duty, "采取应急措施，排除或者减轻污染危害，并立即报告所在地人民政府或者生态环境主管部门"⟩
theorem rule_a377b3df02c0_30 (e : Evidence) :
    favorable (review check_a377b3df02c0_30 e) ↔ supported check_a377b3df02c0_30 e :=
  review_iff check_a377b3df02c0_30 e
example : tests check_a377b3df02c0_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
