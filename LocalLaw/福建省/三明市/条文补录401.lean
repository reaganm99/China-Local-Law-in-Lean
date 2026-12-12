import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第十九条（节选）　单位或者个人需要利用万寿岩遗址作为场景拍摄电影、电视和其他音像资料的，应当依法履行报批手续。
条件义务
-/
def check_c289e5bf08d1_19 : Clause := .duty "单位或者个人需要利用万寿岩遗址作为场景拍摄电影、电视和其他音像资料的" "" "依法履行报批手续"
theorem rule_c289e5bf08d1_19 (f : Key → Fact) :
    evaluate check_c289e5bf08d1_19 f = .opposed ↔ Opposed check_c289e5bf08d1_19 f :=
  opposed_iff _ _
example : probes check_c289e5bf08d1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第七条（节选）　市、三元区人民政府应当加大对山体状况调查、保护规划编制、生态修复治理、应急处置等山体保护工作的资金投入，并纳入年度财政预算。
并列义务
-/
def check_ff7e433215ed_7 : Clause := .both "市、三元区人民政府" "加大对山体状况调查、保护规划编制、生态修复治理、应急处置等山体保护工作的资金投入" "纳入年度财政预算"
theorem rule_ff7e433215ed_7 (f : Key → Fact) :
    evaluate check_ff7e433215ed_7 f = .opposed ↔ Opposed check_ff7e433215ed_7 f :=
  opposed_iff _ _
example : probes check_ff7e433215ed_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第十七条（节选）　经地质灾害危险性评估认定为不适宜建设的，不得进行建设。
条件禁止
-/
def check_ff7e433215ed_17 : Clause := .ban "经地质灾害危险性评估认定为不适宜建设的" "" "进行建设"
theorem rule_ff7e433215ed_17 (f : Key → Fact) :
    evaluate check_ff7e433215ed_17 f = .opposed ↔ Opposed check_ff7e433215ed_17 f :=
  opposed_iff _ _
example : probes check_ff7e433215ed_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第二十一条（节选）　山体保护范围内因人为或者自然因素造成地质灾害、水土流失以及其他山体破损的，应当遵循工程治理和生态修复相结合的原则进行修复治理。
条件义务
-/
def check_ff7e433215ed_21 : Clause := .duty "山体保护范围内因人为或者自然因素造成地质灾害、水土流失以及其他山体破损的" "" "遵循工程治理和生态修复相结合的原则进行修复治理"
theorem rule_ff7e433215ed_21 (f : Key → Fact) :
    evaluate check_ff7e433215ed_21 f = .opposed ↔ Opposed check_ff7e433215ed_21 f :=
  opposed_iff _ _
example : probes check_ff7e433215ed_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第三十四条（节选）　饮用水供水单位应当向市、所在的县级人民政府报告，并向社会公开。
并列义务
-/
def check_c728bf1fa98c_34 : Clause := .both "饮用水供水单位" "向市、所在的县级人民政府报告" "向社会公开"
theorem rule_c728bf1fa98c_34 (f : Key → Fact) :
    evaluate check_c728bf1fa98c_34 f = .opposed ↔ Opposed check_c728bf1fa98c_34 f :=
  opposed_iff _ _
example : probes check_c728bf1fa98c_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第二十条（节选）　不列入常务委员会会议议程的，应当向提案人说明。
条件义务
-/
def check_098a6b3f1848_20 : Clause := .duty "不列入常务委员会会议议程的" "" "向提案人说明"
theorem rule_098a6b3f1848_20 (f : Key → Fact) :
    evaluate check_098a6b3f1848_20 f = .opposed ↔ Opposed check_098a6b3f1848_20 f :=
  opposed_iff _ _
example : probes check_098a6b3f1848_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第六十五条（节选）　法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_098a6b3f1848_65 : Clause := .duty "法规被修改的" "" "公布新的法规文本"
theorem rule_098a6b3f1848_65 (f : Key → Fact) :
    evaluate check_098a6b3f1848_65 f = .opposed ↔ Opposed check_098a6b3f1848_65 f :=
  opposed_iff _ _
example : probes check_098a6b3f1848_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第六十八条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_098a6b3f1848_68 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_098a6b3f1848_68 (f : Key → Fact) :
    evaluate check_098a6b3f1848_68 f = .opposed ↔ Opposed check_098a6b3f1848_68 f :=
  opposed_iff _ _
example : probes check_098a6b3f1848_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第四条（节选）　街道办事处、乡（镇）人民政府应当组织做好本辖区狂犬病防控、文明养犬宣传教育，并配合有关部门做好养犬管理工作。
并列义务
-/
def check_09e3fa417a65_4 : Clause := .both "街道办事处、乡（镇）人民政府" "组织做好本辖区狂犬病防控、文明养犬宣传教育" "配合有关部门做好养犬管理工作"
theorem rule_09e3fa417a65_4 (f : Key → Fact) :
    evaluate check_09e3fa417a65_4 f = .opposed ↔ Opposed check_09e3fa417a65_4 f :=
  opposed_iff _ _
example : probes check_09e3fa417a65_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第二十一条（节选）　其他单位和个人发现犬只染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_09e3fa417a65_21 : Clause := .duty "其他单位和个人发现犬只染疫或者疑似染疫的" "" "及时报告"
theorem rule_09e3fa417a65_21 (f : Key → Fact) :
    evaluate check_09e3fa417a65_21 f = .opposed ↔ Opposed check_09e3fa417a65_21 f :=
  opposed_iff _ _
example : probes check_09e3fa417a65_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第二十四条（节选）　养犬人放弃饲养犬只且无法自行处理的，应当将犬只送交犬只收容留检场所。
条件义务
-/
def check_09e3fa417a65_24 : Clause := .duty "养犬人放弃饲养犬只且无法自行处理的" "" "将犬只送交犬只收容留检场所"
theorem rule_09e3fa417a65_24 (f : Key → Fact) :
    evaluate check_09e3fa417a65_24 f = .opposed ↔ Opposed check_09e3fa417a65_24 f :=
  opposed_iff _ _
example : probes check_09e3fa417a65_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第二十五条（节选）　养犬人认领其犬只的，应当承担犬只在收容留检场所发生的费用。
条件义务
-/
def check_09e3fa417a65_25 : Clause := .duty "养犬人认领其犬只的" "" "承担犬只在收容留检场所发生的费用"
theorem rule_09e3fa417a65_25 (f : Key → Fact) :
    evaluate check_09e3fa417a65_25 f = .opposed ↔ Opposed check_09e3fa417a65_25 f :=
  opposed_iff _ _
example : probes check_09e3fa417a65_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第十九条（节选）　室外公共停车场具备绿化条件的，应当配植庇荫乔木、建设绿化隔离带、铺设植草地坪。
条件义务
-/
def check_44748d93c05a_19 : Clause := .duty "室外公共停车场具备绿化条件的" "" "配植庇荫乔木、建设绿化隔离带、铺设植草地坪"
theorem rule_44748d93c05a_19 (f : Key → Fact) :
    evaluate check_44748d93c05a_19 f = .opposed ↔ Opposed check_44748d93c05a_19 f :=
  opposed_iff _ _
example : probes check_44748d93c05a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第二十七条（节选）　因施工活动造成树木倒伏、死亡或者园林绿化其他损害的，施工单位应当恢复原状或者承担相应的赔偿责任。
条件义务
-/
def check_44748d93c05a_27 : Clause := .duty "因施工活动造成树木倒伏、死亡或者园林绿化其他损害的" "施工单位" "恢复原状或者承担相应的赔偿责任"
theorem rule_44748d93c05a_27 (f : Key → Fact) :
    evaluate check_44748d93c05a_27 f = .opposed ↔ Opposed check_44748d93c05a_27 f :=
  opposed_iff _ _
example : probes check_44748d93c05a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市杂交水稻种子生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
原文节选
第五条（节选）　种子生产经营者委托生产种子的，应当与受托人签订书面委托生产合同。
条件义务
-/
def check_a9d9939181bd_5 : Clause := .duty "种子生产经营者委托生产种子的" "" "与受托人签订书面委托生产合同"
theorem rule_a9d9939181bd_5 (f : Key → Fact) :
    evaluate check_a9d9939181bd_5 f = .opposed ↔ Opposed check_a9d9939181bd_5 f :=
  opposed_iff _ _
example : probes check_a9d9939181bd_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第十四条（节选）　对不符合海绵城市建设控制指标和强制性标准要求的，不得出具审查合格书。
条件禁止
-/
def check_53a1c2d03c6e_14 : Clause := .ban "对不符合海绵城市建设控制指标和强制性标准要求的" "" "出具审查合格书"
theorem rule_53a1c2d03c6e_14 (f : Key → Fact) :
    evaluate check_53a1c2d03c6e_14 f = .opposed ↔ Opposed check_53a1c2d03c6e_14 f :=
  opposed_iff _ _
example : probes check_53a1c2d03c6e_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第十七条（节选）　未经竣工验收或者竣工验收不合格的，不得交付使用。
条件禁止
-/
def check_53a1c2d03c6e_17 : Clause := .ban "未经竣工验收或者竣工验收不合格的" "" "交付使用"
theorem rule_53a1c2d03c6e_17 (f : Key → Fact) :
    evaluate check_53a1c2d03c6e_17 f = .opposed ↔ Opposed check_53a1c2d03c6e_17 f :=
  opposed_iff _ _
example : probes check_53a1c2d03c6e_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
