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

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第二十三条（节选）　犬只患有狂犬病的，应当立即捕杀。
条件义务
-/
def check_3d12b3eb342e_23 : Clause := .duty "犬只患有狂犬病的" "" "立即捕杀"
theorem rule_3d12b3eb342e_23 (f : Key → Fact) :
    evaluate check_3d12b3eb342e_23 f = .opposed ↔ Opposed check_3d12b3eb342e_23 f :=
  opposed_iff _ _
example : probes check_3d12b3eb342e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第五条（节选）　农村环境监督员发现有危害农村人居环境行为的，应当及时向乡（镇）人民政府、村民委员会报告。
条件义务
-/
def check_b3804afb5945_5 : Clause := .duty "农村环境监督员发现有危害农村人居环境行为的" "" "及时向乡（镇）人民政府、村民委员会报告"
theorem rule_b3804afb5945_5 (f : Key → Fact) :
    evaluate check_b3804afb5945_5 f = .opposed ↔ Opposed check_b3804afb5945_5 f :=
  opposed_iff _ _
example : probes check_b3804afb5945_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第十八条（节选）　未建设收集、贮存设施的，应当及时将畜禽粪污运送至养殖所在地的畜禽粪污集中收集点。
条件义务
-/
def check_b3804afb5945_18 : Clause := .duty "未建设收集、贮存设施的" "" "及时将畜禽粪污运送至养殖所在地的畜禽粪污集中收集点"
theorem rule_b3804afb5945_18 (f : Key → Fact) :
    evaluate check_b3804afb5945_18 f = .opposed ↔ Opposed check_b3804afb5945_18 f :=
  opposed_iff _ _
example : probes check_b3804afb5945_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第二十条（节选）　居（村）民委员会应当保证所公开事项的真实性，并接受居（村）民的查询。
并列义务
-/
def check_81363e7a7b78_20 : Clause := .both "居（村）民委员会" "保证所公开事项的真实性" "接受居（村）民的查询"
theorem rule_81363e7a7b78_20 (f : Key → Fact) :
    evaluate check_81363e7a7b78_20 f = .opposed ↔ Opposed check_81363e7a7b78_20 f :=
  opposed_iff _ _
example : probes check_81363e7a7b78_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第二十条（节选）　供热设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_8899824e13c3_20 : Clause := .ban "供热设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_8899824e13c3_20 (f : Key → Fact) :
    evaluate check_8899824e13c3_20 f = .opposed ↔ Opposed check_8899824e13c3_20 f :=
  opposed_iff _ _
example : probes check_8899824e13c3_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第二十七条（节选）　供热经营企业发生名称变更、法定代表人变更、分立、合并等情形的，应当到市城市供热主管部门办理供热经营许可证变更手续。
条件义务
-/
def check_8899824e13c3_27 : Clause := .duty "供热经营企业发生名称变更、法定代表人变更、分立、合并等情形的" "" "到市城市供热主管部门办理供热经营许可证变更手续"
theorem rule_8899824e13c3_27 (f : Key → Fact) :
    evaluate check_8899824e13c3_27 f = .opposed ↔ Opposed check_8899824e13c3_27 f :=
  opposed_iff _ _
example : probes check_8899824e13c3_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第三十二条（节选）　供热经营企业按照市人民政府的决定提前供热或者延期停热的，市人民政府应当给予适当补偿。
条件义务
-/
def check_8899824e13c3_32 : Clause := .duty "供热经营企业按照市人民政府的决定提前供热或者延期停热的" "市人民政府" "给予适当补偿"
theorem rule_8899824e13c3_32 (f : Key → Fact) :
    evaluate check_8899824e13c3_32 f = .opposed ↔ Opposed check_8899824e13c3_32 f :=
  opposed_iff _ _
example : probes check_8899824e13c3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第三十六条（节选）　居民热用户室内供热温度低于十八摄氏度的，供热经营企业应当退还相应热费。
条件义务
-/
def check_8899824e13c3_36 : Clause := .duty "居民热用户室内供热温度低于十八摄氏度的" "供热经营企业" "退还相应热费"
theorem rule_8899824e13c3_36 (f : Key → Fact) :
    evaluate check_8899824e13c3_36 f = .opposed ↔ Opposed check_8899824e13c3_36 f :=
  opposed_iff _ _
example : probes check_8899824e13c3_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第三十七条（节选）　双方对测温结果没有异议的，应当共同签字确认。
条件义务
-/
def check_8899824e13c3_37 : Clause := .duty "双方对测温结果没有异议的" "" "共同签字确认"
theorem rule_8899824e13c3_37 (f : Key → Fact) :
    evaluate check_8899824e13c3_37 f = .opposed ↔ Opposed check_8899824e13c3_37 f :=
  opposed_iff _ _
example : probes check_8899824e13c3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第三十九条（节选）　供热经营企业提前收取热费的，应当扣除相当于同期银行活期存款利息的钱款。
条件义务
-/
def check_8899824e13c3_39 : Clause := .duty "供热经营企业提前收取热费的" "" "扣除相当于同期银行活期存款利息的钱款"
theorem rule_8899824e13c3_39 (f : Key → Fact) :
    evaluate check_8899824e13c3_39 f = .opposed ↔ Opposed check_8899824e13c3_39 f :=
  opposed_iff _ _
example : probes check_8899824e13c3_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第四十五条（节选）　建设工程涉及供热管网及设施安全的，开工前建设单位或者施工单位应当与供热经营企业商定保护措施。
条件义务
-/
def check_8899824e13c3_45 : Clause := .duty "建设工程涉及供热管网及设施安全的" "开工前建设单位或者施工单位" "与供热经营企业商定保护措施"
theorem rule_8899824e13c3_45 (f : Key → Fact) :
    evaluate check_8899824e13c3_45 f = .opposed ↔ Opposed check_8899824e13c3_45 f :=
  opposed_iff _ _
example : probes check_8899824e13c3_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第二十一条（节选）　建筑外立面整修施工达到工程报建要求的，应当按照建筑工程施工管理的有关规定进行。
条件义务
-/
def check_6e7b49deac7d_21 : Clause := .duty "建筑外立面整修施工达到工程报建要求的" "" "按照建筑工程施工管理的有关规定进行"
theorem rule_6e7b49deac7d_21 (f : Key → Fact) :
    evaluate check_6e7b49deac7d_21 f = .opposed ↔ Opposed check_6e7b49deac7d_21 f :=
  opposed_iff _ _
example : probes check_6e7b49deac7d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第十条（节选）　市、县（区）人民政府应当统筹生活垃圾分类运输、处理设施与收集设施的有效衔接，并加强生活垃圾分类体系和再生资源回收体系在规划、建设、运营等方面的融合。
并列义务
-/
def check_1b2583f55ed4_10 : Clause := .both "市、县（区）人民政府" "统筹生活垃圾分类运输、处理设施与收集设施的有效衔接" "加强生活垃圾分类体系和再生资源回收体系在规划、建设、运营等方面的融合"
theorem rule_1b2583f55ed4_10 (f : Key → Fact) :
    evaluate check_1b2583f55ed4_10 f = .opposed ↔ Opposed check_1b2583f55ed4_10 f :=
  opposed_iff _ _
example : probes check_1b2583f55ed4_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第二十六条（节选）　市、县（区）人民政府环境卫生主管部门应当建立生活垃圾分类管理全流程监管信息系统，并与有关部门实现信息共享。
并列义务
-/
def check_1b2583f55ed4_26 : Clause := .both "市、县（区）人民政府环境卫生主管部门" "建立生活垃圾分类管理全流程监管信息系统" "与有关部门实现信息共享"
theorem rule_1b2583f55ed4_26 (f : Key → Fact) :
    evaluate check_1b2583f55ed4_26 f = .opposed ↔ Opposed check_1b2583f55ed4_26 f :=
  opposed_iff _ _
example : probes check_1b2583f55ed4_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第十八条（节选）　城市室外公共停车场、停车位具备绿化条件的，应当配置庇荫乔木、铺设植草地坪。
条件义务
-/
def check_d5bbabc1c327_18 : Clause := .duty "城市室外公共停车场、停车位具备绿化条件的" "" "配置庇荫乔木、铺设植草地坪"
theorem rule_d5bbabc1c327_18 (f : Key → Fact) :
    evaluate check_d5bbabc1c327_18 f = .opposed ↔ Opposed check_d5bbabc1c327_18 f :=
  opposed_iff _ _
example : probes check_d5bbabc1c327_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第二十条（节选）　城市绿化行政主管部门应当监督检查，并给予技术指导。
并列义务
-/
def check_d5bbabc1c327_20 : Clause := .both "城市绿化行政主管部门" "监督检查" "给予技术指导"
theorem rule_d5bbabc1c327_20 (f : Key → Fact) :
    evaluate check_d5bbabc1c327_20 f = .opposed ↔ Opposed check_d5bbabc1c327_20 f :=
  opposed_iff _ _
example : probes check_d5bbabc1c327_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第二十六条（节选）　为保证管线安全使用或者居住区内因严重影响居住采光、通风、安全需要修剪树木的，应当在专业技术人员指导下修剪。
条件义务
-/
def check_d5bbabc1c327_26 : Clause := .duty "为保证管线安全使用或者居住区内因严重影响居住采光、通风、安全需要修剪树木的" "" "在专业技术人员指导下修剪"
theorem rule_d5bbabc1c327_26 (f : Key → Fact) :
    evaluate check_d5bbabc1c327_26 f = .opposed ↔ Opposed check_d5bbabc1c327_26 f :=
  opposed_iff _ _
example : probes check_d5bbabc1c327_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第十条（节选）　村镇和城市未进行改造的老旧居民住宅区域未配建体育健身器材或者已配备体育健身器材不符合标准的，应当自行配建或者更换。
条件义务
-/
def check_bb748823ec89_10 : Clause := .duty "村镇和城市未进行改造的老旧居民住宅区域未配建体育健身器材或者已配备体育健身器材不符合标准的" "" "自行配建或者更换"
theorem rule_bb748823ec89_10 (f : Key → Fact) :
    evaluate check_bb748823ec89_10 f = .opposed ↔ Opposed check_bb748823ec89_10 f :=
  opposed_iff _ _
example : probes check_bb748823ec89_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第三十六条（节选）　水源污染事故可能影响其他地区的，市、县人民政府应当及时将有关情况通报可能受到污染事故影响地区的人民政府和双方共同的上一级人民政府。
条件义务
-/
def check_84ac870ae1df_36 : Clause := .duty "水源污染事故可能影响其他地区的" "市、县人民政府" "及时将有关情况通报可能受到污染事故影响地区的人民政府和双方共同的上一级人民政府"
theorem rule_84ac870ae1df_36 (f : Key → Fact) :
    evaluate check_84ac870ae1df_36 f = .opposed ↔ Opposed check_84ac870ae1df_36 f :=
  opposed_iff _ _
example : probes check_84ac870ae1df_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第二十四条（节选）　未到期限的，不得轮伐更新。
条件禁止
-/
def check_70e8aa592c56_24 : Clause := .ban "未到期限的" "" "轮伐更新"
theorem rule_70e8aa592c56_24 (f : Key → Fact) :
    evaluate check_70e8aa592c56_24 f = .opposed ↔ Opposed check_70e8aa592c56_24 f :=
  opposed_iff _ _
example : probes check_70e8aa592c56_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第十六条（节选）　因特殊情况不能避开的，应当对煤矿文化遗产实施原址保护。
条件义务
-/
def check_734a06b70d45_16 : Clause := .duty "因特殊情况不能避开的" "" "对煤矿文化遗产实施原址保护"
theorem rule_734a06b70d45_16 (f : Key → Fact) :
    evaluate check_734a06b70d45_16 f = .opposed ↔ Opposed check_734a06b70d45_16 f :=
  opposed_iff _ _
example : probes check_734a06b70d45_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第二十七条（节选）　需要变更已经批准的修缮方案的，应当重新报市人民政府文化主管部门批准。
条件义务
-/
def check_734a06b70d45_27 : Clause := .duty "需要变更已经批准的修缮方案的" "" "重新报市人民政府文化主管部门批准"
theorem rule_734a06b70d45_27 (f : Key → Fact) :
    evaluate check_734a06b70d45_27 f = .opposed ↔ Opposed check_734a06b70d45_27 f :=
  opposed_iff _ _
example : probes check_734a06b70d45_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
