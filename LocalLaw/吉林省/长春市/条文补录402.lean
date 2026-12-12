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

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第六条（节选）　市、县（市）区人民政府应当将邮政业发展规划纳入本行政区域国民经济和社会发展规划，并与城乡规划和土地利用规划相衔接。
并列义务
-/
def check_ecc38452e79c_6 : Clause := .both "市、县（市）区人民政府" "将邮政业发展规划纳入本行政区域国民经济和社会发展规划" "与城乡规划和土地利用规划相衔接"
theorem rule_ecc38452e79c_6 (f : Key → Fact) :
    evaluate check_ecc38452e79c_6 f = .opposed ↔ Opposed check_ecc38452e79c_6 f :=
  opposed_iff _ _
example : probes check_ecc38452e79c_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第十四条（节选）　因城市建设等原因需要迁移邮筒等邮政便民服务设施的，应当就近重建或者及时恢复。
条件义务
-/
def check_ecc38452e79c_14 : Clause := .duty "因城市建设等原因需要迁移邮筒等邮政便民服务设施的" "" "就近重建或者及时恢复"
theorem rule_ecc38452e79c_14 (f : Key → Fact) :
    evaluate check_ecc38452e79c_14 f = .opposed ↔ Opposed check_ecc38452e79c_14 f :=
  opposed_iff _ _
example : probes check_ecc38452e79c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第十九条（节选）　快递企业无法以合作协议形式投递或者用户拒绝以合作协议形式投递的，应当与用户协商在指定地点、指定时间提供快递服务。
条件义务
-/
def check_ecc38452e79c_19 : Clause := .duty "快递企业无法以合作协议形式投递或者用户拒绝以合作协议形式投递的" "" "与用户协商在指定地点、指定时间提供快递服务"
theorem rule_ecc38452e79c_19 (f : Key → Fact) :
    evaluate check_ecc38452e79c_19 f = .opposed ↔ Opposed check_ecc38452e79c_19 f :=
  opposed_iff _ _
example : probes check_ecc38452e79c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第二十四条（节选）　人工繁育非国家重点保护野生动物的，应当持有证明野生动物种源的猎捕、进出口、人工繁育或者专用标识等合法来源证明。
条件义务
-/
def check_0c94c44f86b9_24 : Clause := .duty "人工繁育非国家重点保护野生动物的" "" "持有证明野生动物种源的猎捕、进出口、人工繁育或者专用标识等合法来源证明"
theorem rule_0c94c44f86b9_24 (f : Key → Fact) :
    evaluate check_0c94c44f86b9_24 f = .opposed ↔ Opposed check_0c94c44f86b9_24 f :=
  opposed_iff _ _
example : probes check_0c94c44f86b9_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第四条（节选）　未成年人、老年人、残疾人、孕产期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_b285b05dbf89_4 : Clause := .duty "未成年人、老年人、残疾人、孕产期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_b285b05dbf89_4 (f : Key → Fact) :
    evaluate check_b285b05dbf89_4 f = .opposed ↔ Opposed check_b285b05dbf89_4 f :=
  opposed_iff _ _
example : probes check_b285b05dbf89_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第十八条（节选）　未成年人、老年人、残疾人、孕产期和哺乳期的妇女、重病患者因家庭暴力身体受到严重伤害、面临人身安全威胁或者处于无人照料等危险状态的，公安机关应当通知并协助民政部门将其安置到临时庇护场所、救助管理机构或者福利机构。
条件义务
-/
def check_b285b05dbf89_18 : Clause := .duty "未成年人、老年人、残疾人、孕产期和哺乳期的妇女、重病患者因家庭暴力身体受到严重伤害、面临人身安全威胁或者处于无人照料等危险状态的" "公安机关" "通知并协助民政部门将其安置到临时庇护场所、救助管理机构或者福利机构"
theorem rule_b285b05dbf89_18 (f : Key → Fact) :
    evaluate check_b285b05dbf89_18 f = .opposed ↔ Opposed check_b285b05dbf89_18 f :=
  opposed_iff _ _
example : probes check_b285b05dbf89_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第三十一条（节选）　居民委员会、村民委员会等组织发现被申请人具有违反人身安全保护令行为的，应当及时向作出人身安全保护令的人民法院报告或者向公安机关报案。
条件义务
-/
def check_b285b05dbf89_31 : Clause := .duty "居民委员会、村民委员会等组织发现被申请人具有违反人身安全保护令行为的" "" "及时向作出人身安全保护令的人民法院报告或者向公安机关报案"
theorem rule_b285b05dbf89_31 (f : Key → Fact) :
    evaluate check_b285b05dbf89_31 f = .opposed ↔ Opposed check_b285b05dbf89_31 f :=
  opposed_iff _ _
example : probes check_b285b05dbf89_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第十五条（节选）　未经批准建设的，应当依法予以处理。
条件义务
-/
def check_9a4f77c01dfc_15 : Clause := .duty "未经批准建设的" "" "依法予以处理"
theorem rule_9a4f77c01dfc_15 (f : Key → Fact) :
    evaluate check_9a4f77c01dfc_15 f = .opposed ↔ Opposed check_9a4f77c01dfc_15 f :=
  opposed_iff _ _
example : probes check_9a4f77c01dfc_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第十六条（节选）　对逾期未动工建设或者闲置土地的，应当依法予以处理。
条件义务
-/
def check_9a4f77c01dfc_16 : Clause := .duty "对逾期未动工建设或者闲置土地的" "" "依法予以处理"
theorem rule_9a4f77c01dfc_16 (f : Key → Fact) :
    evaluate check_9a4f77c01dfc_16 f = .opposed ↔ Opposed check_9a4f77c01dfc_16 f :=
  opposed_iff _ _
example : probes check_9a4f77c01dfc_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第十一条（节选）　在度假区内进行建筑物、构筑物、道路、管线和其他工程建设的，应当依法办理相关审批手续。
条件义务
-/
def check_1be11c7ab170_11 : Clause := .duty "在度假区内进行建筑物、构筑物、道路、管线和其他工程建设的" "" "依法办理相关审批手续"
theorem rule_1be11c7ab170_11 (f : Key → Fact) :
    evaluate check_1be11c7ab170_11 f = .opposed ↔ Opposed check_1be11c7ab170_11 f :=
  opposed_iff _ _
example : probes check_1be11c7ab170_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
