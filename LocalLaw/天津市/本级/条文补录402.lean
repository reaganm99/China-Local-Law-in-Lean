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

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第十一条（节选）　客运出租汽车经营许可项目变更或者车辆变更的，应当办理变更手续。
条件义务
-/
def check_1dfc1a041c05_11 : Clause := .duty "客运出租汽车经营许可项目变更或者车辆变更的" "" "办理变更手续"
theorem rule_1dfc1a041c05_11 (f : Key → Fact) :
    evaluate check_1dfc1a041c05_11 f = .opposed ↔ Opposed check_1dfc1a041c05_11 f :=
  opposed_iff _ _
example : probes check_1dfc1a041c05_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第十五条（节选）　各级人民政府对少数民族公民自愿实行丧葬改革的，应当给予支持。
条件义务
-/
def check_ff8bfe264e50_15 : Clause := .duty "各级人民政府对少数民族公民自愿实行丧葬改革的" "" "给予支持"
theorem rule_ff8bfe264e50_15 (f : Key → Fact) :
    evaluate check_ff8bfe264e50_15 f = .opposed ↔ Opposed check_ff8bfe264e50_15 f :=
  opposed_iff _ _
example : probes check_ff8bfe264e50_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第十九条（节选）　民族乡的人均收入低于所在区县的农村人均收入水平的，市和民族乡所在地的区、县人民政府应当采取措施予以扶持。
条件义务
-/
def check_ff8bfe264e50_19 : Clause := .duty "民族乡的人均收入低于所在区县的农村人均收入水平的" "市和民族乡所在地的区、县人民政府" "采取措施予以扶持"
theorem rule_ff8bfe264e50_19 (f : Key → Fact) :
    evaluate check_ff8bfe264e50_19 f = .opposed ↔ Opposed check_ff8bfe264e50_19 f :=
  opposed_iff _ _
example : probes check_ff8bfe264e50_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第十二条（节选）　办理的监督事项与本人或者其近亲属有利害关系的，应当回避。
条件义务
-/
def check_6583d99f1c45_12 : Clause := .duty "办理的监督事项与本人或者其近亲属有利害关系的" "" "回避"
theorem rule_6583d99f1c45_12 (f : Key → Fact) :
    evaluate check_6583d99f1c45_12 f = .opposed ↔ Opposed check_6583d99f1c45_12 f :=
  opposed_iff _ _
example : probes check_6583d99f1c45_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第十六条（节选）　工会劳动法律监督委员会在履行职责中发现或者收到投诉举报反映用人单位存在违反劳动法律法规、侵害劳动者合法权益行为的，应当及时听取劳动者和用人单位意见。
条件义务
-/
def check_6583d99f1c45_16 : Clause := .duty "工会劳动法律监督委员会在履行职责中发现或者收到投诉举报反映用人单位存在违反劳动法律法规、侵害劳动者合法权益行为的" "" "及时听取劳动者和用人单位意见"
theorem rule_6583d99f1c45_16 (f : Key → Fact) :
    evaluate check_6583d99f1c45_16 f = .opposed ↔ Opposed check_6583d99f1c45_16 f :=
  opposed_iff _ _
example : probes check_6583d99f1c45_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第三十八条（节选）　建筑业劳务用工单位应当按月将用工情况进行核对，并予以公布。
并列义务
-/
def check_11269947277d_38 : Clause := .both "建筑业劳务用工单位" "按月将用工情况进行核对" "予以公布"
theorem rule_11269947277d_38 (f : Key → Fact) :
    evaluate check_11269947277d_38 f = .opposed ↔ Opposed check_11269947277d_38 f :=
  opposed_iff _ _
example : probes check_11269947277d_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第二十八条（节选）　涉及结构安全的，应当将验收报告报区、县建设行政主管部门备案。
条件义务
-/
def check_300eb0c46c61_28 : Clause := .duty "涉及结构安全的" "" "将验收报告报区、县建设行政主管部门备案"
theorem rule_300eb0c46c61_28 (f : Key → Fact) :
    evaluate check_300eb0c46c61_28 f = .opposed ↔ Opposed check_300eb0c46c61_28 f :=
  opposed_iff _ _
example : probes check_300eb0c46c61_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第八条（节选）　危险房屋未采取措施解除危险的，不得装饰装修。
条件禁止
-/
def check_e762b438bbcc_8 : Clause := .ban "危险房屋未采取措施解除危险的" "" "装饰装修"
theorem rule_e762b438bbcc_8 (f : Key → Fact) :
    evaluate check_e762b438bbcc_8 f = .opposed ↔ Opposed check_e762b438bbcc_8 f :=
  opposed_iff _ _
example : probes check_e762b438bbcc_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第十条（节选）　装饰装修非住宅房屋涉及拆改房屋结构或者加大房屋荷载的，房屋所有人、使用人应当委托房屋安全鉴定机构进行鉴定。
条件义务
-/
def check_e762b438bbcc_10 : Clause := .duty "装饰装修非住宅房屋涉及拆改房屋结构或者加大房屋荷载的" "房屋所有人、使用人" "委托房屋安全鉴定机构进行鉴定"
theorem rule_e762b438bbcc_10 (f : Key → Fact) :
    evaluate check_e762b438bbcc_10 f = .opposed ↔ Opposed check_e762b438bbcc_10 f :=
  opposed_iff _ _
example : probes check_e762b438bbcc_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第十七条（节选）　因修缮造成房屋所有人、使用人的装饰装修和设备损坏的，修缮责任人应当给予修复或者合理补偿。
条件义务
-/
def check_e762b438bbcc_17 : Clause := .duty "因修缮造成房屋所有人、使用人的装饰装修和设备损坏的" "修缮责任人" "给予修复或者合理补偿"
theorem rule_e762b438bbcc_17 (f : Key → Fact) :
    evaluate check_e762b438bbcc_17 f = .opposed ↔ Opposed check_e762b438bbcc_17 f :=
  opposed_iff _ _
example : probes check_e762b438bbcc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第二十条（节选）　建设工程的桩基、地下建筑物和构筑物等项目的施工可能影响施工区域相邻房屋安全的，建设单位应当采取安全防护措施。
条件义务
-/
def check_e762b438bbcc_20 : Clause := .duty "建设工程的桩基、地下建筑物和构筑物等项目的施工可能影响施工区域相邻房屋安全的" "建设单位" "采取安全防护措施"
theorem rule_e762b438bbcc_20 (f : Key → Fact) :
    evaluate check_e762b438bbcc_20 f = .opposed ↔ Opposed check_e762b438bbcc_20 f :=
  opposed_iff _ _
example : probes check_e762b438bbcc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第二十四条（节选）　招标人需要对潜在投标人进行资格预审的，应当在招标公告或者投标邀请书中载明预审条件、预审方法和获取预审文件的途径。
条件义务
-/
def check_ace1addfd1ec_24 : Clause := .duty "招标人需要对潜在投标人进行资格预审的" "" "在招标公告或者投标邀请书中载明预审条件、预审方法和获取预审文件的途径"
theorem rule_ace1addfd1ec_24 (f : Key → Fact) :
    evaluate check_ace1addfd1ec_24 f = .opposed ↔ Opposed check_ace1addfd1ec_24 f :=
  opposed_iff _ _
example : probes check_ace1addfd1ec_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第二十五条（节选）　招标人要求投标人提供投标保证金或者其他担保的，应当在招标文件中明确。
条件义务
-/
def check_ace1addfd1ec_25 : Clause := .duty "招标人要求投标人提供投标保证金或者其他担保的" "" "在招标文件中明确"
theorem rule_ace1addfd1ec_25 (f : Key → Fact) :
    evaluate check_ace1addfd1ec_25 f = .opposed ↔ Opposed check_ace1addfd1ec_25 f :=
  opposed_iff _ _
example : probes check_ace1addfd1ec_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第三十三条（节选）　招标人授权评标委员会直接确定中标人的，应当按照评标委员会的排序确定中标人。
条件义务
-/
def check_ace1addfd1ec_33 : Clause := .duty "招标人授权评标委员会直接确定中标人的" "" "按照评标委员会的排序确定中标人"
theorem rule_ace1addfd1ec_33 (f : Key → Fact) :
    evaluate check_ace1addfd1ec_33 f = .opposed ↔ Opposed check_ace1addfd1ec_33 f :=
  opposed_iff _ _
example : probes check_ace1addfd1ec_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第二十八条（节选）　符合本市住房保障条件的抚恤优待对象申请公租房的，住房城乡建设部门应当给予优先保障。
条件义务
-/
def check_aa359b6e4a3e_28 : Clause := .duty "符合本市住房保障条件的抚恤优待对象申请公租房的" "住房城乡建设部门" "给予优先保障"
theorem rule_aa359b6e4a3e_28 (f : Key → Fact) :
    evaluate check_aa359b6e4a3e_28 f = .opposed ↔ Opposed check_aa359b6e4a3e_28 f :=
  opposed_iff _ _
example : probes check_aa359b6e4a3e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第三十六条（节选）　市级政府投资项目建成后具备竣工验收条件的，应当按照国家有关规定及时进行竣工验收。
条件义务
-/
def check_b1a2fea0e82d_36 : Clause := .duty "市级政府投资项目建成后具备竣工验收条件的" "" "按照国家有关规定及时进行竣工验收"
theorem rule_b1a2fea0e82d_36 (f : Key → Fact) :
    evaluate check_b1a2fea0e82d_36 f = .opposed ↔ Opposed check_b1a2fea0e82d_36 f :=
  opposed_iff _ _
example : probes check_b1a2fea0e82d_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第十二条（节选）　保护工程方案变更的，不可移动文物的管理人、使用人应当报原批准的文物行政管理部门重新批准。
条件义务
-/
def check_1168d93fa383_12 : Clause := .duty "保护工程方案变更的" "不可移动文物的管理人、使用人" "报原批准的文物行政管理部门重新批准"
theorem rule_1168d93fa383_12 (f : Key → Fact) :
    evaluate check_1168d93fa383_12 f = .opposed ↔ Opposed check_1168d93fa383_12 f :=
  opposed_iff _ _
example : probes check_1168d93fa383_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第十四条（节选）　因自然或者意外原因损毁的，应当实行遗址保护。
条件义务
-/
def check_1168d93fa383_14 : Clause := .duty "因自然或者意外原因损毁的" "" "实行遗址保护"
theorem rule_1168d93fa383_14 (f : Key → Fact) :
    evaluate check_1168d93fa383_14 f = .opposed ↔ Opposed check_1168d93fa383_14 f :=
  opposed_iff _ _
example : probes check_1168d93fa383_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第二十条（节选）　核定为文物保护单位的国有纪念建筑物、古建筑向社会开放的，其管理人、使用人应当保证建筑物的正常开放。
条件义务
-/
def check_1168d93fa383_20 : Clause := .duty "核定为文物保护单位的国有纪念建筑物、古建筑向社会开放的" "其管理人、使用人" "保证建筑物的正常开放"
theorem rule_1168d93fa383_20 (f : Key → Fact) :
    evaluate check_1168d93fa383_20 f = .opposed ↔ Opposed check_1168d93fa383_20 f :=
  opposed_iff _ _
example : probes check_1168d93fa383_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第二十八条（节选）　更改拍摄方案或者活动计划的，应当报原批准的文物行政管理部门重新批准。
条件义务
-/
def check_1168d93fa383_28 : Clause := .duty "更改拍摄方案或者活动计划的" "" "报原批准的文物行政管理部门重新批准"
theorem rule_1168d93fa383_28 (f : Key → Fact) :
    evaluate check_1168d93fa383_28 f = .opposed ↔ Opposed check_1168d93fa383_28 f :=
  opposed_iff _ _
example : probes check_1168d93fa383_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第二十三条（节选）　市无线电管理部门应当设置无线电监测设施警示标识，并公布保护电话。
并列义务
-/
def check_a9f4e770646b_23 : Clause := .both "市无线电管理部门" "设置无线电监测设施警示标识" "公布保护电话"
theorem rule_a9f4e770646b_23 (f : Key → Fact) :
    evaluate check_a9f4e770646b_23 f = .opposed ↔ Opposed check_a9f4e770646b_23 f :=
  opposed_iff _ _
example : probes check_a9f4e770646b_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第十六条（节选）　被委托人应当依法履行照护职责，并将未成年人的有关情况及时告知委托人和所在学校、幼儿园。
并列义务
-/
def check_e3984df81cb9_16 : Clause := .both "被委托人" "依法履行照护职责" "将未成年人的有关情况及时告知委托人和所在学校、幼儿园"
theorem rule_e3984df81cb9_16 (f : Key → Fact) :
    evaluate check_e3984df81cb9_16 f = .opposed ↔ Opposed check_e3984df81cb9_16 f :=
  opposed_iff _ _
example : probes check_e3984df81cb9_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第三十条（节选）　学校、幼儿园及教职员工发现未成年人遭受或者疑似遭受家庭暴力、虐待、遗弃、长期无人照料、失踪等不法侵害以及面临不法侵害危险的，应当及时向公安、民政、教育等有关部门报告。
条件义务
-/
def check_e3984df81cb9_30 : Clause := .duty "学校、幼儿园及教职员工发现未成年人遭受或者疑似遭受家庭暴力、虐待、遗弃、长期无人照料、失踪等不法侵害以及面临不法侵害危险的" "" "及时向公安、民政、教育等有关部门报告"
theorem rule_e3984df81cb9_30 (f : Key → Fact) :
    evaluate check_e3984df81cb9_30 f = .opposed ↔ Opposed check_e3984df81cb9_30 f :=
  opposed_iff _ _
example : probes check_e3984df81cb9_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第四十三条（节选）　个人留宿未成年人的，应当征得未成年人的父母或者其他监护人的同意。
条件义务
-/
def check_e3984df81cb9_43 : Clause := .duty "个人留宿未成年人的" "" "征得未成年人的父母或者其他监护人的同意"
theorem rule_e3984df81cb9_43 (f : Key → Fact) :
    evaluate check_e3984df81cb9_43 f = .opposed ↔ Opposed check_e3984df81cb9_43 f :=
  opposed_iff _ _
example : probes check_e3984df81cb9_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第四十七条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
条件义务
-/
def check_e3984df81cb9_47 : Clause := .duty "通过查询或者其他方式发现其工作人员具有上述行为的" "" "及时解聘"
theorem rule_e3984df81cb9_47 (f : Key → Fact) :
    evaluate check_e3984df81cb9_47 f = .opposed ↔ Opposed check_e3984df81cb9_47 f :=
  opposed_iff _ _
example : probes check_e3984df81cb9_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第十七条（节选）　在用柴油车的所有人或者使用人向污染控制装置添加车用氮氧化物还原剂等的，应当符合有关标准和要求。
条件义务
-/
def check_2f951d25b636_17 : Clause := .duty "在用柴油车的所有人或者使用人向污染控制装置添加车用氮氧化物还原剂等的" "" "符合有关标准和要求"
theorem rule_2f951d25b636_17 (f : Key → Fact) :
    evaluate check_2f951d25b636_17 f = .opposed ↔ Opposed check_2f951d25b636_17 f :=
  opposed_iff _ _
example : probes check_2f951d25b636_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第二十六条（节选）　在用机动车定期检验不合格或者监督抽测不合格的，应当及时维修并按照要求进行复检。
条件义务
-/
def check_2f951d25b636_26 : Clause := .duty "在用机动车定期检验不合格或者监督抽测不合格的" "" "及时维修并按照要求进行复检"
theorem rule_2f951d25b636_26 (f : Key → Fact) :
    evaluate check_2f951d25b636_26 f = .opposed ↔ Opposed check_2f951d25b636_26 f :=
  opposed_iff _ _
example : probes check_2f951d25b636_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第三十四条（节选）　非道路移动机械进出工程施工现场的，施工单位应当在非道路移动机械信息管理平台上进行记录。
条件义务
-/
def check_2f951d25b636_34 : Clause := .duty "非道路移动机械进出工程施工现场的" "施工单位" "在非道路移动机械信息管理平台上进行记录"
theorem rule_2f951d25b636_34 (f : Key → Fact) :
    evaluate check_2f951d25b636_34 f = .opposed ↔ Opposed check_2f951d25b636_34 f :=
  opposed_iff _ _
example : probes check_2f951d25b636_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第十条（节选）　村民选举委员会成员被提名为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_86e101a0c174_10 : Clause := .duty "村民选举委员会成员被提名为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_86e101a0c174_10 (f : Key → Fact) :
    evaluate check_86e101a0c174_10 f = .opposed ↔ Opposed check_86e101a0c174_10 f :=
  opposed_iff _ _
example : probes check_86e101a0c174_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第十五条（节选）　对死亡、依照法律被剥夺政治权利的，应当从选民名单上除名。
条件义务
-/
def check_86e101a0c174_15 : Clause := .duty "对死亡、依照法律被剥夺政治权利的" "" "从选民名单上除名"
theorem rule_86e101a0c174_15 (f : Key → Fact) :
    evaluate check_86e101a0c174_15 f = .opposed ↔ Opposed check_86e101a0c174_15 f :=
  opposed_iff _ _
example : probes check_86e101a0c174_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第四十条（节选）　罢免要求未能通过的，不得以同一事实和理由再次提出罢免要求。
条件禁止
-/
def check_86e101a0c174_40 : Clause := .ban "罢免要求未能通过的" "" "以同一事实和理由再次提出罢免要求"
theorem rule_86e101a0c174_40 (f : Key → Fact) :
    evaluate check_86e101a0c174_40 f = .opposed ↔ Opposed check_86e101a0c174_40 f :=
  opposed_iff _ _
example : probes check_86e101a0c174_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第二十四条（节选）　企业实际执行标准发生变化的，应当即时更新自我声明公开的标准。
条件义务
-/
def check_59b6e4cc1dc8_24 : Clause := .duty "企业实际执行标准发生变化的" "" "即时更新自我声明公开的标准"
theorem rule_59b6e4cc1dc8_24 (f : Key → Fact) :
    evaluate check_59b6e4cc1dc8_24 f = .opposed ↔ Opposed check_59b6e4cc1dc8_24 f :=
  opposed_iff _ _
example : probes check_59b6e4cc1dc8_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第四十七条（节选）　档案馆和机关、团体、企业事业单位以及其他组织发现本单位存在档案安全隐患的，应当及时采取补救措施消除隐患。
条件义务
-/
def check_a01d2347a516_47 : Clause := .duty "档案馆和机关、团体、企业事业单位以及其他组织发现本单位存在档案安全隐患的" "" "及时采取补救措施消除隐患"
theorem rule_a01d2347a516_47 (f : Key → Fact) :
    evaluate check_a01d2347a516_47 f = .opposed ↔ Opposed check_a01d2347a516_47 f :=
  opposed_iff _ _
example : probes check_a01d2347a516_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第三十条（节选）　用人单位应当按照残疾职工的需求进行无障碍环境改造、改善劳动条件和实施岗位技能培训，并按照本市有关规定享受补贴。
并列义务
-/
def check_f1feda06fcc4_30 : Clause := .both "用人单位" "按照残疾职工的需求进行无障碍环境改造、改善劳动条件和实施岗位技能培训" "按照本市有关规定享受补贴"
theorem rule_f1feda06fcc4_30 (f : Key → Fact) :
    evaluate check_f1feda06fcc4_30 f = .opposed ↔ Opposed check_f1feda06fcc4_30 f :=
  opposed_iff _ _
example : probes check_f1feda06fcc4_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第三十三条（节选）　残疾人参加区、县级以上人民政府和有关部门组织的文化、体育活动的，所在单位应当给予支持和帮助。
条件义务
-/
def check_f1feda06fcc4_33 : Clause := .duty "残疾人参加区、县级以上人民政府和有关部门组织的文化、体育活动的" "所在单位" "给予支持和帮助"
theorem rule_f1feda06fcc4_33 (f : Key → Fact) :
    evaluate check_f1feda06fcc4_33 f = .opposed ↔ Opposed check_f1feda06fcc4_33 f :=
  opposed_iff _ _
example : probes check_f1feda06fcc4_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第八条（节选）　少数民族按照本民族丧葬习俗实行土葬的，应当在民政部门指定的地点埋葬。
条件义务
-/
def check_64835e543afa_8 : Clause := .duty "少数民族按照本民族丧葬习俗实行土葬的" "" "在民政部门指定的地点埋葬"
theorem rule_64835e543afa_8 (f : Key → Fact) :
    evaluate check_64835e543afa_8 f = .opposed ↔ Opposed check_64835e543afa_8 f :=
  opposed_iff _ _
example : probes check_64835e543afa_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第十条（节选）　外地人员在本市死亡的，应当尽快在本市的殡仪馆火化。
条件义务
-/
def check_64835e543afa_10 : Clause := .duty "外地人员在本市死亡的" "" "尽快在本市的殡仪馆火化"
theorem rule_64835e543afa_10 (f : Key → Fact) :
    evaluate check_64835e543afa_10 f = .opposed ↔ Opposed check_64835e543afa_10 f :=
  opposed_iff _ _
example : probes check_64835e543afa_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第十四条（节选）　有关政策措施未经公平竞争审查或者未通过公平竞争审查的，不得出台。
条件禁止
-/
def check_faf73ea8e947_14 : Clause := .ban "有关政策措施未经公平竞争审查或者未通过公平竞争审查的" "" "出台"
theorem rule_faf73ea8e947_14 (f : Key → Fact) :
    evaluate check_faf73ea8e947_14 f = .opposed ↔ Opposed check_faf73ea8e947_14 f :=
  opposed_iff _ _
example : probes check_faf73ea8e947_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第六十二条（节选）　办理案件需要异地执法的，应当遵守法定权限、条件和程序。
条件义务
-/
def check_faf73ea8e947_62 : Clause := .duty "办理案件需要异地执法的" "" "遵守法定权限、条件和程序"
theorem rule_faf73ea8e947_62 (f : Key → Fact) :
    evaluate check_faf73ea8e947_62 f = .opposed ↔ Opposed check_faf73ea8e947_62 f :=
  opposed_iff _ _
example : probes check_faf73ea8e947_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第六十三条（节选）　发现存在违法情形的，应当依法提出抗诉、纠正意见、检察建议。
条件义务
-/
def check_faf73ea8e947_63 : Clause := .duty "发现存在违法情形的" "" "依法提出抗诉、纠正意见、检察建议"
theorem rule_faf73ea8e947_63 (f : Key → Fact) :
    evaluate check_faf73ea8e947_63 f = .opposed ↔ Opposed check_faf73ea8e947_63 f :=
  opposed_iff _ _
example : probes check_faf73ea8e947_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第七十一条（节选）　高等学校毕业生、退役军人、失业人员、残疾人员等创办民营经济组织的，有关部门应当按照规定给予政策优惠。
条件义务
-/
def check_faf73ea8e947_71 : Clause := .duty "高等学校毕业生、退役军人、失业人员、残疾人员等创办民营经济组织的" "有关部门" "按照规定给予政策优惠"
theorem rule_faf73ea8e947_71 (f : Key → Fact) :
    evaluate check_faf73ea8e947_71 f = .opposed ↔ Opposed check_faf73ea8e947_71 f :=
  opposed_iff _ _
example : probes check_faf73ea8e947_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第七十四条（节选）　对违法行为依法需要实施行政处罚或者其他措施的，应当与违法行为的事实、性质、情节以及社会危害程度相当。
条件义务
-/
def check_faf73ea8e947_74 : Clause := .duty "对违法行为依法需要实施行政处罚或者其他措施的" "" "与违法行为的事实、性质、情节以及社会危害程度相当"
theorem rule_faf73ea8e947_74 (f : Key → Fact) :
    evaluate check_faf73ea8e947_74 f = .opposed ↔ Opposed check_faf73ea8e947_74 f :=
  opposed_iff _ _
example : probes check_faf73ea8e947_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第七条（节选）　市和区、县人民政府应当依法对列入本市气象站网的气象台站划定气象探测环境保护范围，并纳入城市规划。
并列义务
-/
def check_791c271d9640_7 : Clause := .both "市和区、县人民政府" "依法对列入本市气象站网的气象台站划定气象探测环境保护范围" "纳入城市规划"
theorem rule_791c271d9640_7 (f : Key → Fact) :
    evaluate check_791c271d9640_7 f = .opposed ↔ Opposed check_791c271d9640_7 f :=
  opposed_iff _ _
example : probes check_791c271d9640_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第十三条（节选）　排放重点水污染物的，应当符合总量控制指标。
条件义务
-/
def check_6796228f520e_13 : Clause := .duty "排放重点水污染物的" "" "符合总量控制指标"
theorem rule_6796228f520e_13 (f : Key → Fact) :
    evaluate check_6796228f520e_13 f = .opposed ↔ Opposed check_6796228f520e_13 f :=
  opposed_iff _ _
example : probes check_6796228f520e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第二十条（节选）　建设项目的环境影响评价文件未经批准的，不得开工建设。
条件禁止
-/
def check_6796228f520e_20 : Clause := .ban "建设项目的环境影响评价文件未经批准的" "" "开工建设"
theorem rule_6796228f520e_20 (f : Key → Fact) :
    evaluate check_6796228f520e_20 f = .opposed ↔ Opposed check_6796228f520e_20 f :=
  opposed_iff _ _
example : probes check_6796228f520e_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第三十条（节选）　人工回灌补给地下水的，不得恶化地下水水质。
条件禁止
-/
def check_6796228f520e_30 : Clause := .ban "人工回灌补给地下水的" "" "恶化地下水水质"
theorem rule_6796228f520e_30 (f : Key → Fact) :
    evaluate check_6796228f520e_30 f = .opposed ↔ Opposed check_6796228f520e_30 f :=
  opposed_iff _ _
example : probes check_6796228f520e_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第六十一条（节选）　水产养殖排水直接排入水体的，应当符合受纳水体水功能区的水环境质量标准。
条件义务
-/
def check_6796228f520e_61 : Clause := .duty "水产养殖排水直接排入水体的" "" "符合受纳水体水功能区的水环境质量标准"
theorem rule_6796228f520e_61 (f : Key → Fact) :
    evaluate check_6796228f520e_61 f = .opposed ↔ Opposed check_6796228f520e_61 f :=
  opposed_iff _ _
example : probes check_6796228f520e_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第八条（节选）　其他各类专业规划涉及河道的，应当与河道专业规划相协调。
条件义务
-/
def check_f3f9cd133403_8 : Clause := .duty "其他各类专业规划涉及河道的" "" "与河道专业规划相协调"
theorem rule_f3f9cd133403_8 (f : Key → Fact) :
    evaluate check_f3f9cd133403_8 f = .opposed ↔ Opposed check_f3f9cd133403_8 f :=
  opposed_iff _ _
example : probes check_f3f9cd133403_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第二十五条（节选）　单位和个人对河道的水体、堤防、护岸和其他水工程设施等造成损害或者造成河道淤积的，应当负责修复、清淤或者承担修复、清淤费用。
条件义务
-/
def check_f3f9cd133403_25 : Clause := .duty "单位和个人对河道的水体、堤防、护岸和其他水工程设施等造成损害或者造成河道淤积的" "" "负责修复、清淤或者承担修复、清淤费用"
theorem rule_f3f9cd133403_25 (f : Key → Fact) :
    evaluate check_f3f9cd133403_25 f = .opposed ↔ Opposed check_f3f9cd133403_25 f :=
  opposed_iff _ _
example : probes check_f3f9cd133403_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第二十八条（节选）　壅水、阻水严重的桥梁、引道、码头和其他跨河工程设施须依法改建或者拆除的，产权单位或者设施管理单位应当在规定的期限内改建或者拆除。
条件义务
-/
def check_f3f9cd133403_28 : Clause := .duty "壅水、阻水严重的桥梁、引道、码头和其他跨河工程设施须依法改建或者拆除的" "产权单位或者设施管理单位" "在规定的期限内改建或者拆除"
theorem rule_f3f9cd133403_28 (f : Key → Fact) :
    evaluate check_f3f9cd133403_28 f = .opposed ↔ Opposed check_f3f9cd133403_28 f :=
  opposed_iff _ _
example : probes check_f3f9cd133403_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第三十条（节选）　建设项目性质、规模、地点需要变更的，建设单位应当事先向原审查同意的水行政主管部门重新办理审查手续。
条件义务
-/
def check_f3f9cd133403_30 : Clause := .duty "建设项目性质、规模、地点需要变更的" "建设单位" "事先向原审查同意的水行政主管部门重新办理审查手续"
theorem rule_f3f9cd133403_30 (f : Key → Fact) :
    evaluate check_f3f9cd133403_30 f = .opposed ↔ Opposed check_f3f9cd133403_30 f :=
  opposed_iff _ _
example : probes check_f3f9cd133403_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第三十二条（节选）　工程施工影响堤防安全和河道行洪、排灌等功能正常发挥的，建设单位应当采取补救措施或者停止施工。
条件义务
-/
def check_f3f9cd133403_32 : Clause := .duty "工程施工影响堤防安全和河道行洪、排灌等功能正常发挥的" "建设单位" "采取补救措施或者停止施工"
theorem rule_f3f9cd133403_32 (f : Key → Fact) :
    evaluate check_f3f9cd133403_32 f = .opposed ↔ Opposed check_f3f9cd133403_32 f :=
  opposed_iff _ _
example : probes check_f3f9cd133403_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第三十三条（节选）　城市、村镇建设规划涉及河道管理范围的，应当事先征求水行政主管部门的意见。
条件义务
-/
def check_f3f9cd133403_33 : Clause := .duty "城市、村镇建设规划涉及河道管理范围的" "" "事先征求水行政主管部门的意见"
theorem rule_f3f9cd133403_33 (f : Key → Fact) :
    evaluate check_f3f9cd133403_33 f = .opposed ↔ Opposed check_f3f9cd133403_33 f :=
  opposed_iff _ _
example : probes check_f3f9cd133403_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第十四条（节选）　证件丢失或者损毁的，船舶所有人和出海作业人员应当及时补办。
条件义务
-/
def check_93b9635b56c0_14 : Clause := .duty "证件丢失或者损毁的" "船舶所有人和出海作业人员" "及时补办"
theorem rule_93b9635b56c0_14 (f : Key → Fact) :
    evaluate check_93b9635b56c0_14 f = .opposed ↔ Opposed check_93b9635b56c0_14 f :=
  opposed_iff _ _
example : probes check_93b9635b56c0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第二十六条（节选）　案件双方当事人同为受援人的，法律援助机构不得指派或者安排同一单位的人员承办。
条件禁止
-/
def check_8a4910fa2c92_26 : Clause := .ban "案件双方当事人同为受援人的" "法律援助机构" "指派或者安排同一单位的人员承办"
theorem rule_8a4910fa2c92_26 (f : Key → Fact) :
    evaluate check_8a4910fa2c92_26 f = .opposed ↔ Opposed check_8a4910fa2c92_26 f :=
  opposed_iff _ _
example : probes check_8a4910fa2c92_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第二十八条（节选）　受援人为未成年人的，法律援助机构应当指派熟悉未成年人身心特点的法律援助人员提供法律援助服务。
条件义务
-/
def check_8a4910fa2c92_28 : Clause := .duty "受援人为未成年人的" "法律援助机构" "指派熟悉未成年人身心特点的法律援助人员提供法律援助服务"
theorem rule_8a4910fa2c92_28 (f : Key → Fact) :
    evaluate check_8a4910fa2c92_28 f = .opposed ↔ Opposed check_8a4910fa2c92_28 f :=
  opposed_iff _ _
example : probes check_8a4910fa2c92_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第二十九条（节选）　人民法院、人民检察院、公安机关依法通知法律援助机构指派律师提供法律援助的，应当根据案件需要为法律援助机构和律师预留阅卷、会见、调取证据等所需的工作时间。
条件义务
-/
def check_8a4910fa2c92_29 : Clause := .duty "人民法院、人民检察院、公安机关依法通知法律援助机构指派律师提供法律援助的" "" "根据案件需要为法律援助机构和律师预留阅卷、会见、调取证据等所需的工作时间"
theorem rule_8a4910fa2c92_29 (f : Key → Fact) :
    evaluate check_8a4910fa2c92_29 f = .opposed ↔ Opposed check_8a4910fa2c92_29 f :=
  opposed_iff _ _
example : probes check_8a4910fa2c92_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第三十五条（节选）　情况属实的，法律援助机构应当按照有关规定更换法律援助人员。
条件义务
-/
def check_8a4910fa2c92_35 : Clause := .duty "情况属实的" "法律援助机构" "按照有关规定更换法律援助人员"
theorem rule_8a4910fa2c92_35 (f : Key → Fact) :
    evaluate check_8a4910fa2c92_35 f = .opposed ↔ Opposed check_8a4910fa2c92_35 f :=
  opposed_iff _ _
example : probes check_8a4910fa2c92_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第七条（节选）　市和区人民政府应当将法治宣传教育纳入国民经济和社会发展规划，并组织实施。
并列义务
-/
def check_aac27703cae1_7 : Clause := .both "市和区人民政府" "将法治宣传教育纳入国民经济和社会发展规划" "组织实施"
theorem rule_aac27703cae1_7 (f : Key → Fact) :
    evaluate check_aac27703cae1_7 f = .opposed ↔ Opposed check_aac27703cae1_7 f :=
  opposed_iff _ _
example : probes check_aac27703cae1_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第三十五条（节选）　有关部门和单位应当按照整改建议书的要求进行整改，并反馈整改情况。
并列义务
-/
def check_aac27703cae1_35 : Clause := .both "有关部门和单位" "按照整改建议书的要求进行整改" "反馈整改情况"
theorem rule_aac27703cae1_35 (f : Key → Fact) :
    evaluate check_aac27703cae1_35 f = .opposed ↔ Opposed check_aac27703cae1_35 f :=
  opposed_iff _ _
example : probes check_aac27703cae1_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第八条（节选）　确需建立其他相对独立的平面坐标系统的，应当依法履行报批程序。
条件义务
-/
def check_fdd73ddfb5d6_8 : Clause := .duty "确需建立其他相对独立的平面坐标系统的" "" "依法履行报批程序"
theorem rule_fdd73ddfb5d6_8 (f : Key → Fact) :
    evaluate check_fdd73ddfb5d6_8 f = .opposed ↔ Opposed check_fdd73ddfb5d6_8 f :=
  opposed_iff _ _
example : probes check_fdd73ddfb5d6_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第十条（节选）　在本市行政区域内建设卫星导航定位基准站的，建设单位应当按照国家有关规定进行备案。
条件义务
-/
def check_fdd73ddfb5d6_10 : Clause := .duty "在本市行政区域内建设卫星导航定位基准站的" "建设单位" "按照国家有关规定进行备案"
theorem rule_fdd73ddfb5d6_10 (f : Key → Fact) :
    evaluate check_fdd73ddfb5d6_10 f = .opposed ↔ Opposed check_fdd73ddfb5d6_10 f :=
  opposed_iff _ _
example : probes check_fdd73ddfb5d6_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第二十二条（节选）　测绘项目实行招投标或者政府采购的，应当依照有关法律法规进行。
条件义务
-/
def check_fdd73ddfb5d6_22 : Clause := .duty "测绘项目实行招投标或者政府采购的" "" "依照有关法律法规进行"
theorem rule_fdd73ddfb5d6_22 (f : Key → Fact) :
    evaluate check_fdd73ddfb5d6_22 f = .opposed ↔ Opposed check_fdd73ddfb5d6_22 f :=
  opposed_iff _ _
example : probes check_fdd73ddfb5d6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第二十九条（节选）　地理信息生产、利用单位和互联网地图服务提供者收集、使用用户个人信息的，应当遵守法律、行政法规关于个人信息保护的规定。
条件义务
-/
def check_fdd73ddfb5d6_29 : Clause := .duty "地理信息生产、利用单位和互联网地图服务提供者收集、使用用户个人信息的" "" "遵守法律、行政法规关于个人信息保护的规定"
theorem rule_fdd73ddfb5d6_29 (f : Key → Fact) :
    evaluate check_fdd73ddfb5d6_29 f = .opposed ↔ Opposed check_fdd73ddfb5d6_29 f :=
  opposed_iff _ _
example : probes check_fdd73ddfb5d6_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第五条（节选）　因经济社会发展需要确需修改的，应当依法履行原批准程序。
条件义务
-/
def check_8d1b01266d62_5 : Clause := .duty "因经济社会发展需要确需修改的" "" "依法履行原批准程序"
theorem rule_8d1b01266d62_5 (f : Key → Fact) :
    evaluate check_8d1b01266d62_5 f = .opposed ↔ Opposed check_8d1b01266d62_5 f :=
  opposed_iff _ _
example : probes check_8d1b01266d62_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第九条（节选）　按照规定需要审批、核准的建设项目使用海域的，应当向海洋行政主管部门提出海域使用申请。
条件义务
-/
def check_8d1b01266d62_9 : Clause := .duty "按照规定需要审批、核准的建设项目使用海域的" "" "向海洋行政主管部门提出海域使用申请"
theorem rule_8d1b01266d62_9 (f : Key → Fact) :
    evaluate check_8d1b01266d62_9 f = .opposed ↔ Opposed check_8d1b01266d62_9 f :=
  opposed_iff _ _
example : probes check_8d1b01266d62_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第十九条（节选）　转让海域使用权的，应当符合法律、行政法规和国家有关规定。
条件义务
-/
def check_8d1b01266d62_19 : Clause := .duty "转让海域使用权的" "" "符合法律、行政法规和国家有关规定"
theorem rule_8d1b01266d62_19 (f : Key → Fact) :
    evaluate check_8d1b01266d62_19 f = .opposed ↔ Opposed check_8d1b01266d62_19 f :=
  opposed_iff _ _
example : probes check_8d1b01266d62_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第三十三条（节选）　经营性临时使用海域的，应当按照国家和本市有关规定缴纳海域使用金。
条件义务
-/
def check_8d1b01266d62_33 : Clause := .duty "经营性临时使用海域的" "" "按照国家和本市有关规定缴纳海域使用金"
theorem rule_8d1b01266d62_33 (f : Key → Fact) :
    evaluate check_8d1b01266d62_33 f = .opposed ↔ Opposed check_8d1b01266d62_33 f :=
  opposed_iff _ _
example : probes check_8d1b01266d62_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第十八条（节选）　因商品质量问题给消费者造成损失的，应当赔偿损失。
条件义务
-/
def check_25aa9dd86caf_18 : Clause := .duty "因商品质量问题给消费者造成损失的" "" "赔偿损失"
theorem rule_25aa9dd86caf_18 (f : Key → Fact) :
    evaluate check_25aa9dd86caf_18 f = .opposed ↔ Opposed check_25aa9dd86caf_18 f :=
  opposed_iff _ _
example : probes check_25aa9dd86caf_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第二十五条（节选）　对非因消费者原因造成计量增加的，公共服务企业不得要求消费者承担由此产生的费用。
条件禁止
-/
def check_25aa9dd86caf_25 : Clause := .ban "对非因消费者原因造成计量增加的" "公共服务企业" "要求消费者承担由此产生的费用"
theorem rule_25aa9dd86caf_25 (f : Key → Fact) :
    evaluate check_25aa9dd86caf_25 f = .opposed ↔ Opposed check_25aa9dd86caf_25 f :=
  opposed_iff _ _
example : probes check_25aa9dd86caf_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第二十九条（节选）　单位承租房屋作为集体宿舍供本单位职工居住的，应当按照规定履行消防安全管理职责。
条件义务
-/
def check_cc42897975d9_29 : Clause := .duty "单位承租房屋作为集体宿舍供本单位职工居住的" "" "按照规定履行消防安全管理职责"
theorem rule_cc42897975d9_29 (f : Key → Fact) :
    evaluate check_cc42897975d9_29 f = .opposed ↔ Opposed check_cc42897975d9_29 f :=
  opposed_iff _ _
example : probes check_cc42897975d9_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第四十一条（节选）　社会力量参加火灾扑救的，应当服从现场总指挥的统一指挥调度。
条件义务
-/
def check_cc42897975d9_41 : Clause := .duty "社会力量参加火灾扑救的" "" "服从现场总指挥的统一指挥调度"
theorem rule_cc42897975d9_41 (f : Key → Fact) :
    evaluate check_cc42897975d9_41 f = .opposed ↔ Opposed check_cc42897975d9_41 f :=
  opposed_iff _ _
example : probes check_cc42897975d9_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第二十条（节选）　不具备国家规定条件的，不得从事渔业船舶制造、维修。
条件禁止
-/
def check_d30e0f7c973c_20 : Clause := .ban "不具备国家规定条件的" "" "从事渔业船舶制造、维修"
theorem rule_d30e0f7c973c_20 (f : Key → Fact) :
    evaluate check_d30e0f7c973c_20 f = .opposed ↔ Opposed check_d30e0f7c973c_20 f :=
  opposed_iff _ _
example : probes check_d30e0f7c973c_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第六条（节选）　燃气经营企业应当对燃气供应安全负责，并加强对燃气使用安全的服务指导和技术保障。
并列义务
-/
def check_df29656f29ec_6 : Clause := .both "燃气经营企业" "对燃气供应安全负责" "加强对燃气使用安全的服务指导和技术保障"
theorem rule_df29656f29ec_6 (f : Key → Fact) :
    evaluate check_df29656f29ec_6 f = .opposed ↔ Opposed check_df29656f29ec_6 f :=
  opposed_iff _ _
example : probes check_df29656f29ec_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第三十七条（节选）　市场监管部门应当加强对燃气燃烧器具、连接管等燃气相关产品质量的监督管理，并向社会公布监督检查结果。
并列义务
-/
def check_df29656f29ec_37 : Clause := .both "市场监管部门" "加强对燃气燃烧器具、连接管等燃气相关产品质量的监督管理" "向社会公布监督检查结果"
theorem rule_df29656f29ec_37 (f : Key → Fact) :
    evaluate check_df29656f29ec_37 f = .opposed ↔ Opposed check_df29656f29ec_37 f :=
  opposed_iff _ _
example : probes check_df29656f29ec_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第四十五条（节选）　建设工程施工范围内有地下燃气管线等燃气设施的，建设单位应当会同施工单位与管道燃气经营企业共同制定燃气设施保护方案。
条件义务
-/
def check_df29656f29ec_45 : Clause := .duty "建设工程施工范围内有地下燃气管线等燃气设施的" "建设单位" "会同施工单位与管道燃气经营企业共同制定燃气设施保护方案"
theorem rule_df29656f29ec_45 (f : Key → Fact) :
    evaluate check_df29656f29ec_45 f = .opposed ↔ Opposed check_df29656f29ec_45 f :=
  opposed_iff _ _
example : probes check_df29656f29ec_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第五十条（节选）　造成直接经济损失的，应当给予合理补偿。
条件义务
-/
def check_df29656f29ec_50 : Clause := .duty "造成直接经济损失的" "" "给予合理补偿"
theorem rule_df29656f29ec_50 (f : Key → Fact) :
    evaluate check_df29656f29ec_50 f = .opposed ↔ Opposed check_df29656f29ec_50 f :=
  opposed_iff _ _
example : probes check_df29656f29ec_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第十七条（节选）　符合成立业主大会条件的，业主、开发建设单位或者物业服务企业应当书面告知物业所在地的街道办事处或者乡镇人民政府。
条件义务
-/
def check_d020bc3e5b24_17 : Clause := .duty "符合成立业主大会条件的" "业主、开发建设单位或者物业服务企业" "书面告知物业所在地的街道办事处或者乡镇人民政府"
theorem rule_d020bc3e5b24_17 (f : Key → Fact) :
    evaluate check_d020bc3e5b24_17 f = .opposed ↔ Opposed check_d020bc3e5b24_17 f :=
  opposed_iff _ _
example : probes check_d020bc3e5b24_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第十九条（节选）　特种设备承租、借用单位经查验相关证明文件不齐全的，不得将租赁、借用的特种设备投入使用。
条件禁止
-/
def check_d171608ee244_19 : Clause := .ban "特种设备承租、借用单位经查验相关证明文件不齐全的" "" "将租赁、借用的特种设备投入使用"
theorem rule_d171608ee244_19 (f : Key → Fact) :
    evaluate check_d171608ee244_19 f = .opposed ↔ Opposed check_d171608ee244_19 f :=
  opposed_iff _ _
example : probes check_d171608ee244_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第二十条（节选）　证明文件不齐全的，场地的经营管理单位不得允许进场使用。
条件禁止
-/
def check_d171608ee244_20 : Clause := .ban "证明文件不齐全的" "场地的经营管理单位" "允许进场使用"
theorem rule_d171608ee244_20 (f : Key → Fact) :
    evaluate check_d171608ee244_20 f = .opposed ↔ Opposed check_d171608ee244_20 f :=
  opposed_iff _ _
example : probes check_d171608ee244_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第二十一条（节选）　进口特种设备的，应当按照规定向市特种设备安全监督管理部门履行提前告知义务。
条件义务
-/
def check_d171608ee244_21 : Clause := .duty "进口特种设备的" "" "按照规定向市特种设备安全监督管理部门履行提前告知义务"
theorem rule_d171608ee244_21 (f : Key → Fact) :
    evaluate check_d171608ee244_21 f = .opposed ↔ Opposed check_d171608ee244_21 f :=
  opposed_iff _ _
example : probes check_d171608ee244_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第二十九条（节选）　隐患未消除的，不得继续使用。
条件禁止
-/
def check_d171608ee244_29 : Clause := .ban "隐患未消除的" "" "继续使用"
theorem rule_d171608ee244_29 (f : Key → Fact) :
    evaluate check_d171608ee244_29 f = .opposed ↔ Opposed check_d171608ee244_29 f :=
  opposed_iff _ _
example : probes check_d171608ee244_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第三十五条（节选）　特种设备安全监督管理部门因监督管理需要对电梯实施监控或者安全预警的，电梯制造、使用和维护保养单位应当配合并提供必要的数据或者材料。
条件义务
-/
def check_d171608ee244_35 : Clause := .duty "特种设备安全监督管理部门因监督管理需要对电梯实施监控或者安全预警的" "电梯制造、使用和维护保养单位" "配合并提供必要的数据或者材料"
theorem rule_d171608ee244_35 (f : Key → Fact) :
    evaluate check_d171608ee244_35 f = .opposed ↔ Opposed check_d171608ee244_35 f :=
  opposed_iff _ _
example : probes check_d171608ee244_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第三十九条（节选）　电梯发生一般等级以上事故的，使用单位应当委托安全评估机构实施安全评估。
条件义务
-/
def check_d171608ee244_39 : Clause := .duty "电梯发生一般等级以上事故的" "使用单位" "委托安全评估机构实施安全评估"
theorem rule_d171608ee244_39 (f : Key → Fact) :
    evaluate check_d171608ee244_39 f = .opposed ↔ Opposed check_d171608ee244_39 f :=
  opposed_iff _ _
example : probes check_d171608ee244_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第十条（节选）　各级人民政府、有关单位应当将献血工作纳入目标管理责任制，并作为其主要负责人任期目标管理考核的重要内容。
并列义务
-/
def check_56e5d664e1ad_10 : Clause := .both "各级人民政府、有关单位" "将献血工作纳入目标管理责任制" "作为其主要负责人任期目标管理考核的重要内容"
theorem rule_56e5d664e1ad_10 (f : Key → Fact) :
    evaluate check_56e5d664e1ad_10 f = .opposed ↔ Opposed check_56e5d664e1ad_10 f :=
  opposed_iff _ _
example : probes check_56e5d664e1ad_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第三十五条（节选）　产生生活垃圾的区跨区处理生活垃圾的，区人民政府应当根据跨区处理的生活垃圾量交纳环境补偿费用。
条件义务
-/
def check_97e8557f0368_35 : Clause := .duty "产生生活垃圾的区跨区处理生活垃圾的" "区人民政府" "根据跨区处理的生活垃圾量交纳环境补偿费用"
theorem rule_97e8557f0368_35 (f : Key → Fact) :
    evaluate check_97e8557f0368_35 f = .opposed ↔ Opposed check_97e8557f0368_35 f :=
  opposed_iff _ _
example : probes check_97e8557f0368_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第二十二条（节选）　铁路、公路、水利、电信、航运、城市道路、桥梁、涵道、管线等设施后于电力设施建设的，不得危及电力设施安全。
条件禁止
-/
def check_42d4e63e4bc2_22 : Clause := .ban "铁路、公路、水利、电信、航运、城市道路、桥梁、涵道、管线等设施后于电力设施建设的" "" "危及电力设施安全"
theorem rule_42d4e63e4bc2_22 (f : Key → Fact) :
    evaluate check_42d4e63e4bc2_22 f = .opposed ↔ Opposed check_42d4e63e4bc2_22 f :=
  opposed_iff _ _
example : probes check_42d4e63e4bc2_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第十条（节选）　变更生产经营内容的，应当按原审批程序办理变更手续。
条件义务
-/
def check_51f6bbf57ecc_10 : Clause := .duty "变更生产经营内容的" "" "按原审批程序办理变更手续"
theorem rule_51f6bbf57ecc_10 (f : Key → Fact) :
    evaluate check_51f6bbf57ecc_10 f = .opposed ↔ Opposed check_51f6bbf57ecc_10 f :=
  opposed_iff _ _
example : probes check_51f6bbf57ecc_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第二十条（节选）　未达到养殖场规模标准的，应当建立畜禽养殖记录。
条件义务
-/
def check_51f6bbf57ecc_20 : Clause := .duty "未达到养殖场规模标准的" "" "建立畜禽养殖记录"
theorem rule_51f6bbf57ecc_20 (f : Key → Fact) :
    evaluate check_51f6bbf57ecc_20 f = .opposed ↔ Opposed check_51f6bbf57ecc_20 f :=
  opposed_iff _ _
example : probes check_51f6bbf57ecc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第二十五条（节选）　未取得生鲜乳收购许可证的，任何单位或者个人不得收购生鲜乳。
条件禁止
-/
def check_51f6bbf57ecc_25 : Clause := .ban "未取得生鲜乳收购许可证的" "任何单位或者个人" "收购生鲜乳"
theorem rule_51f6bbf57ecc_25 (f : Key → Fact) :
    evaluate check_51f6bbf57ecc_25 f = .opposed ↔ Opposed check_51f6bbf57ecc_25 f :=
  opposed_iff _ _
example : probes check_51f6bbf57ecc_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第二十七条（节选）　从事屠宰加工的企业或者个人出售畜禽内脏的，应当包装上市。
条件义务
-/
def check_51f6bbf57ecc_27 : Clause := .duty "从事屠宰加工的企业或者个人出售畜禽内脏的" "" "包装上市"
theorem rule_51f6bbf57ecc_27 (f : Key → Fact) :
    evaluate check_51f6bbf57ecc_27 f = .opposed ↔ Opposed check_51f6bbf57ecc_27 f :=
  opposed_iff _ _
example : probes check_51f6bbf57ecc_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第三十五条（节选）　畜牧兽医行政主管部门发现不安全畜禽产品的，应当及时责令生产者、销售者召回或者立即停止销售不安全畜禽产品。
条件义务
-/
def check_51f6bbf57ecc_35 : Clause := .duty "畜牧兽医行政主管部门发现不安全畜禽产品的" "" "及时责令生产者、销售者召回或者立即停止销售不安全畜禽产品"
theorem rule_51f6bbf57ecc_35 (f : Key → Fact) :
    evaluate check_51f6bbf57ecc_35 f = .opposed ↔ Opposed check_51f6bbf57ecc_35 f :=
  opposed_iff _ _
example : probes check_51f6bbf57ecc_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第十三条（节选）　相关单位主要负责人应当组织推动化解矛盾纠纷，并对办理结果负责。
并列义务
-/
def check_2aa8d306f41a_13 : Clause := .both "相关单位主要负责人" "组织推动化解矛盾纠纷" "对办理结果负责"
theorem rule_2aa8d306f41a_13 (f : Key → Fact) :
    evaluate check_2aa8d306f41a_13 f = .opposed ↔ Opposed check_2aa8d306f41a_13 f :=
  opposed_iff _ _
example : probes check_2aa8d306f41a_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第三十五条（节选）　调解不成的，人民法院应当依法审理并作出裁判。
条件义务
-/
def check_2aa8d306f41a_35 : Clause := .duty "调解不成的" "人民法院" "依法审理并作出裁判"
theorem rule_2aa8d306f41a_35 (f : Key → Fact) :
    evaluate check_2aa8d306f41a_35 f = .opposed ↔ Opposed check_2aa8d306f41a_35 f :=
  opposed_iff _ _
example : probes check_2aa8d306f41a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第十三条（节选）　建设项目需要压覆矿产资源的，应当按照国家规定的审批权限履行报批手续。
条件义务
-/
def check_f9fb3963a707_13 : Clause := .duty "建设项目需要压覆矿产资源的" "" "按照国家规定的审批权限履行报批手续"
theorem rule_f9fb3963a707_13 (f : Key → Fact) :
    evaluate check_f9fb3963a707_13 f = .opposed ↔ Opposed check_f9fb3963a707_13 f :=
  opposed_iff _ _
example : probes check_f9fb3963a707_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第二十九条（节选）　采矿权人在采矿许可证有效期内需要变更采矿范围、主要开采矿种、开采方式、采矿权人名称的，应当向地质矿产主管部门申请办理变更手续。
条件义务
-/
def check_f9fb3963a707_29 : Clause := .duty "采矿权人在采矿许可证有效期内需要变更采矿范围、主要开采矿种、开采方式、采矿权人名称的" "" "向地质矿产主管部门申请办理变更手续"
theorem rule_f9fb3963a707_29 (f : Key → Fact) :
    evaluate check_f9fb3963a707_29 f = .opposed ↔ Opposed check_f9fb3963a707_29 f :=
  opposed_iff _ _
example : probes check_f9fb3963a707_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第三十一条（节选）　未出示采矿许可证的，收购单位和个人不得收购。
条件禁止
-/
def check_f9fb3963a707_31 : Clause := .ban "未出示采矿许可证的" "收购单位和个人" "收购"
theorem rule_f9fb3963a707_31 (f : Key → Fact) :
    evaluate check_f9fb3963a707_31 f = .opposed ↔ Opposed check_f9fb3963a707_31 f :=
  opposed_iff _ _
example : probes check_f9fb3963a707_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第四十六条（节选）　信用主体完成信用修复的，本市有关行政机关应当将其从严重失信名单、失信联合惩戒对象名单中及时删除。
条件义务
-/
def check_3f085cebdfae_46 : Clause := .duty "信用主体完成信用修复的" "本市有关行政机关" "将其从严重失信名单、失信联合惩戒对象名单中及时删除"
theorem rule_3f085cebdfae_46 (f : Key → Fact) :
    evaluate check_3f085cebdfae_46 f = .opposed ↔ Opposed check_3f085cebdfae_46 f :=
  opposed_iff _ _
example : probes check_3f085cebdfae_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第六十五条（节选）　公共信用管理机构、信用服务机构以及其他企业事业单位等在社会信用信息采集、归集、应用等过程中侵犯信用主体合法权益造成损害的，应当依法承担相应的民事责任。
条件义务
-/
def check_3f085cebdfae_65 : Clause := .duty "公共信用管理机构、信用服务机构以及其他企业事业单位等在社会信用信息采集、归集、应用等过程中侵犯信用主体合法权益造成损害的" "" "依法承担相应的民事责任"
theorem rule_3f085cebdfae_65 (f : Key → Fact) :
    evaluate check_3f085cebdfae_65 f = .opposed ↔ Opposed check_3f085cebdfae_65 f :=
  opposed_iff _ _
example : probes check_3f085cebdfae_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第十条（节选）　各级人民政府应当对禁毒社会工作者和志愿者进行指导、培训，并提供必要的工作条件。
并列义务
-/
def check_059695ed251c_10 : Clause := .both "各级人民政府" "对禁毒社会工作者和志愿者进行指导、培训" "提供必要的工作条件"
theorem rule_059695ed251c_10 (f : Key → Fact) :
    evaluate check_059695ed251c_10 f = .opposed ↔ Opposed check_059695ed251c_10 f :=
  opposed_iff _ _
example : probes check_059695ed251c_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第五条（节选）　有关人民政府和部门发现影响或者可能影响社会稳定、扰乱社会和经济管理秩序的虚假或者不完整信息的，应当及时发布准确的信息予以澄清。
条件义务
-/
def check_17aebc376d83_5 : Clause := .duty "有关人民政府和部门发现影响或者可能影响社会稳定、扰乱社会和经济管理秩序的虚假或者不完整信息的" "" "及时发布准确的信息予以澄清"
theorem rule_17aebc376d83_5 (f : Key → Fact) :
    evaluate check_17aebc376d83_5 f = .opposed ↔ Opposed check_17aebc376d83_5 f :=
  opposed_iff _ _
example : probes check_17aebc376d83_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第十二条（节选）　应急管理、卫生健康、公安等有关部门应当在各自职责范围内做好有关突发事件应对管理工作，并指导、协助下级人民政府及其相应部门做好有关突发事件的应对管理工作。
并列义务
-/
def check_17aebc376d83_12 : Clause := .both "应急管理、卫生健康、公安等有关部门" "在各自职责范围内做好有关突发事件应对管理工作" "指导、协助下级人民政府及其相应部门做好有关突发事件的应对管理工作"
theorem rule_17aebc376d83_12 (f : Key → Fact) :
    evaluate check_17aebc376d83_12 f = .opposed ↔ Opposed check_17aebc376d83_12 f :=
  opposed_iff _ _
example : probes check_17aebc376d83_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第二十七条（节选）　应急救援队伍的组建单位应当为应急救援人员购买人身意外伤害保险，并按照国家相关标准和要求配备必要的防护装备和器材。
并列义务
-/
def check_17aebc376d83_27 : Clause := .both "应急救援队伍的组建单位" "为应急救援人员购买人身意外伤害保险" "按照国家相关标准和要求配备必要的防护装备和器材"
theorem rule_17aebc376d83_27 (f : Key → Fact) :
    evaluate check_17aebc376d83_27 f = .opposed ↔ Opposed check_17aebc376d83_27 f :=
  opposed_iff _ _
example : probes check_17aebc376d83_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第三十六条（节选）　市和区人民政府应当为自然灾害易发、多发地区的乡镇、街道、村、社区配备卫星电话、应急无线指挥网对讲机等通信终端，并指导其加强管理和使用。
并列义务
-/
def check_17aebc376d83_36 : Clause := .both "市和区人民政府" "为自然灾害易发、多发地区的乡镇、街道、村、社区配备卫星电话、应急无线指挥网对讲机等通信终端" "指导其加强管理和使用"
theorem rule_17aebc376d83_36 (f : Key → Fact) :
    evaluate check_17aebc376d83_36 f = .opposed ↔ Opposed check_17aebc376d83_36 f :=
  opposed_iff _ _
example : probes check_17aebc376d83_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第四十三条（节选）　市和区人民政府有关主管部门应当及时向本级人民政府相关部门通报突发事件信息，并报告上级人民政府主管部门。
并列义务
-/
def check_17aebc376d83_43 : Clause := .both "市和区人民政府有关主管部门" "及时向本级人民政府相关部门通报突发事件信息" "报告上级人民政府主管部门"
theorem rule_17aebc376d83_43 (f : Key → Fact) :
    evaluate check_17aebc376d83_43 f = .opposed ↔ Opposed check_17aebc376d83_43 f :=
  opposed_iff _ _
example : probes check_17aebc376d83_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第十四条（节选）　市人民政府应当组织市规划资源、农业农村部门对补充耕地的数量进行认定、对补充耕地的质量进行验收，并加强耕地质量跟踪评价。
并列义务
-/
def check_23a30bbbffe6_14 : Clause := .both "市人民政府" "组织市规划资源、农业农村部门对补充耕地的数量进行认定、对补充耕地的质量进行验收" "加强耕地质量跟踪评价"
theorem rule_23a30bbbffe6_14 (f : Key → Fact) :
    evaluate check_23a30bbbffe6_14 f = .opposed ↔ Opposed check_23a30bbbffe6_14 f :=
  opposed_iff _ _
example : probes check_23a30bbbffe6_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第十六条（节选）　村民委员会、农村集体经济组织发现违反耕地种植用途管控要求行为的，应当及时向乡镇人民政府、街道办事处或者区农业农村部门报告。
条件义务
-/
def check_23a30bbbffe6_16 : Clause := .duty "村民委员会、农村集体经济组织发现违反耕地种植用途管控要求行为的" "" "及时向乡镇人民政府、街道办事处或者区农业农村部门报告"
theorem rule_23a30bbbffe6_16 (f : Key → Fact) :
    evaluate check_23a30bbbffe6_16 f = .opposed ↔ Opposed check_23a30bbbffe6_16 f :=
  opposed_iff _ _
example : probes check_23a30bbbffe6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第五十六条（节选）　因执行粮食应急处置措施给他人造成损失的，市和区人民政府应当按照规定予以公平、合理补偿。
条件义务
-/
def check_23a30bbbffe6_56 : Clause := .duty "因执行粮食应急处置措施给他人造成损失的" "市和区人民政府" "按照规定予以公平、合理补偿"
theorem rule_23a30bbbffe6_56 (f : Key → Fact) :
    evaluate check_23a30bbbffe6_56 f = .opposed ↔ Opposed check_23a30bbbffe6_56 f :=
  opposed_iff _ _
example : probes check_23a30bbbffe6_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第二十五条（节选）　实施临时绿化的建设用地开工建设的，土地使用人应当告知城市管理主管部门。
条件义务
-/
def check_99faa2112e8c_25 : Clause := .duty "实施临时绿化的建设用地开工建设的" "土地使用人" "告知城市管理主管部门"
theorem rule_99faa2112e8c_25 (f : Key → Fact) :
    evaluate check_99faa2112e8c_25 f = .opposed ↔ Opposed check_99faa2112e8c_25 f :=
  opposed_iff _ _
example : probes check_99faa2112e8c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第三十五条（节选）　城市管理主管部门、林业行政主管部门应当对绿化养护管理责任人履行养护管理责任情况进行监督，并给予技术指导。
并列义务
-/
def check_99faa2112e8c_35 : Clause := .both "城市管理主管部门、林业行政主管部门" "对绿化养护管理责任人履行养护管理责任情况进行监督" "给予技术指导"
theorem rule_99faa2112e8c_35 (f : Key → Fact) :
    evaluate check_99faa2112e8c_35 f = .opposed ↔ Opposed check_99faa2112e8c_35 f :=
  opposed_iff _ _
example : probes check_99faa2112e8c_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第四十五条（节选）　新建、改建各类管线的，应当保证树木与管线间的安全距离或者采取有效保护措施。
条件义务
-/
def check_99faa2112e8c_45 : Clause := .duty "新建、改建各类管线的" "" "保证树木与管线间的安全距离或者采取有效保护措施"
theorem rule_99faa2112e8c_45 (f : Key → Fact) :
    evaluate check_99faa2112e8c_45 f = .opposed ↔ Opposed check_99faa2112e8c_45 f :=
  opposed_iff _ _
example : probes check_99faa2112e8c_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第三十三条（节选）　企业有撤回投资和转让股权等行为的，应当补缴已经抵免的教育费附加和地方教育附加。
条件义务
-/
def check_d81165adba48_33 : Clause := .duty "企业有撤回投资和转让股权等行为的" "" "补缴已经抵免的教育费附加和地方教育附加"
theorem rule_d81165adba48_33 (f : Key → Fact) :
    evaluate check_d81165adba48_33 f = .opposed ↔ Opposed check_d81165adba48_33 f :=
  opposed_iff _ _
example : probes check_d81165adba48_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第二十二条（节选）　外地肥料产品进入本市销售的，其生产企业或者经营者应当向市农业行政主管部门备案。
条件义务
-/
def check_f226822ee1b4_22 : Clause := .duty "外地肥料产品进入本市销售的" "其生产企业或者经营者" "向市农业行政主管部门备案"
theorem rule_f226822ee1b4_22 (f : Key → Fact) :
    evaluate check_f226822ee1b4_22 f = .opposed ↔ Opposed check_f226822ee1b4_22 f :=
  opposed_iff _ _
example : probes check_f226822ee1b4_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第二十七条（节选）　广告主不能提供相关文件的，广告经营者不得为其提供设计、制作、代理服务。
条件禁止
-/
def check_f226822ee1b4_27 : Clause := .ban "广告主不能提供相关文件的" "广告经营者" "为其提供设计、制作、代理服务"
theorem rule_f226822ee1b4_27 (f : Key → Fact) :
    evaluate check_f226822ee1b4_27 f = .opposed ↔ Opposed check_f226822ee1b4_27 f :=
  opposed_iff _ _
example : probes check_f226822ee1b4_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第四十六条（节选）　利用再生水的，应当给予价格优惠。
条件义务
-/
def check_4d01c3ceb63c_46 : Clause := .duty "利用再生水的" "" "给予价格优惠"
theorem rule_4d01c3ceb63c_46 (f : Key → Fact) :
    evaluate check_4d01c3ceb63c_46 f = .opposed ↔ Opposed check_4d01c3ceb63c_46 f :=
  opposed_iff _ _
example : probes check_4d01c3ceb63c_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第四条（节选）　市和区、县人民政府应当将节能工作纳入国民经济和社会发展规划、年度计划，并组织编制和实施节能中长期专项规划、年度节能计划。
并列义务
-/
def check_bd5974a5473a_4 : Clause := .both "市和区、县人民政府" "将节能工作纳入国民经济和社会发展规划、年度计划" "组织编制和实施节能中长期专项规划、年度节能计划"
theorem rule_bd5974a5473a_4 (f : Key → Fact) :
    evaluate check_bd5974a5473a_4 f = .opposed ↔ Opposed check_bd5974a5473a_4 f :=
  opposed_iff _ _
example : probes check_bd5974a5473a_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第十八条（节选）　固定资产投资项目的建设单位应当按照国家规定开展节能评估，并按规定报市和区、县节能行政主管部门进行节能审查。
并列义务
-/
def check_bd5974a5473a_18 : Clause := .both "固定资产投资项目的建设单位" "按照国家规定开展节能评估" "按规定报市和区、县节能行政主管部门进行节能审查"
theorem rule_bd5974a5473a_18 (f : Key → Fact) :
    evaluate check_bd5974a5473a_18 f = .opposed ↔ Opposed check_bd5974a5473a_18 f :=
  opposed_iff _ _
example : probes check_bd5974a5473a_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第九条（节选）　蓄滞洪区内现有的建筑物未达到防洪标准的，应当进行加固或者采取其他补救措施。
条件义务
-/
def check_0445e0254d69_9 : Clause := .duty "蓄滞洪区内现有的建筑物未达到防洪标准的" "" "进行加固或者采取其他补救措施"
theorem rule_0445e0254d69_9 (f : Key → Fact) :
    evaluate check_0445e0254d69_9 f = .opposed ↔ Opposed check_0445e0254d69_9 f :=
  opposed_iff _ _
example : probes check_0445e0254d69_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第十条（节选）　公安机关发现见义勇为的，应当主动予以确认。
条件义务
-/
def check_43572fc1f7f1_10 : Clause := .duty "公安机关发现见义勇为的" "" "主动予以确认"
theorem rule_43572fc1f7f1_10 (f : Key → Fact) :
    evaluate check_43572fc1f7f1_10 f = .opposed ↔ Opposed check_43572fc1f7f1_10 f :=
  opposed_iff _ _
example : probes check_43572fc1f7f1_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第二十二条（节选）　对符合农村危房改造条件的，应当给予优先安排。
条件义务
-/
def check_43572fc1f7f1_22 : Clause := .duty "对符合农村危房改造条件的" "" "给予优先安排"
theorem rule_43572fc1f7f1_22 (f : Key → Fact) :
    evaluate check_43572fc1f7f1_22 f = .opposed ↔ Opposed check_43572fc1f7f1_22 f :=
  opposed_iff _ _
example : probes check_43572fc1f7f1_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第十五条（节选）　单位和个人使用强制检定计量器具的，应当向市场监督管理部门备案。
条件义务
-/
def check_7a93d9ae69e7_15 : Clause := .duty "单位和个人使用强制检定计量器具的" "" "向市场监督管理部门备案"
theorem rule_7a93d9ae69e7_15 (f : Key → Fact) :
    evaluate check_7a93d9ae69e7_15 f = .opposed ↔ Opposed check_7a93d9ae69e7_15 f :=
  opposed_iff _ _
example : probes check_7a93d9ae69e7_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第十八条（节选）　强制检定的计量器具需要封存或者启封使用的，必须到区市场监督管理部门办理封存或者启封手续。
条件义务
-/
def check_7a93d9ae69e7_18 : Clause := .duty "强制检定的计量器具需要封存或者启封使用的" "" "到区市场监督管理部门办理封存或者启封手续"
theorem rule_7a93d9ae69e7_18 (f : Key → Fact) :
    evaluate check_7a93d9ae69e7_18 f = .opposed ↔ Opposed check_7a93d9ae69e7_18 f :=
  opposed_iff _ _
example : probes check_7a93d9ae69e7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第十八条（节选）　地下管线检查维护或者抢修抢险作业需要轨道交通运营单位配合的，运营单位应当提供便利。
条件义务
-/
def check_c1d7edb43805_18 : Clause := .duty "地下管线检查维护或者抢修抢险作业需要轨道交通运营单位配合的" "运营单位" "提供便利"
theorem rule_c1d7edb43805_18 (f : Key → Fact) :
    evaluate check_c1d7edb43805_18 f = .opposed ↔ Opposed check_c1d7edb43805_18 f :=
  opposed_iff _ _
example : probes check_c1d7edb43805_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第三十一条（节选）　发现非法携带法律、法规规定的违禁物品的，安全检查人员应当按照规定处置并及时报告公安机关依法处理。
条件义务
-/
def check_c1d7edb43805_31 : Clause := .duty "发现非法携带法律、法规规定的违禁物品的" "安全检查人员" "按照规定处置并及时报告公安机关依法处理"
theorem rule_c1d7edb43805_31 (f : Key → Fact) :
    evaluate check_c1d7edb43805_31 f = .opposed ↔ Opposed check_c1d7edb43805_31 f :=
  opposed_iff _ _
example : probes check_c1d7edb43805_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第三十六条（节选）　交通运输管理部门应当立即采取应急处置措施，并向同级人民政府报告。
并列义务
-/
def check_c1d7edb43805_36 : Clause := .both "交通运输管理部门" "立即采取应急处置措施" "向同级人民政府报告"
theorem rule_c1d7edb43805_36 (f : Key → Fact) :
    evaluate check_c1d7edb43805_36 f = .opposed ↔ Opposed check_c1d7edb43805_36 f :=
  opposed_iff _ _
example : probes check_c1d7edb43805_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第二十六条（节选）　新建、改建、扩建道路的，应当科学、合理设置公交专用车道和港湾式停靠站台等公共交通设施。
条件义务
-/
def check_a97898b6f428_26 : Clause := .duty "新建、改建、扩建道路的" "" "科学、合理设置公交专用车道和港湾式停靠站台等公共交通设施"
theorem rule_a97898b6f428_26 (f : Key → Fact) :
    evaluate check_a97898b6f428_26 f = .opposed ↔ Opposed check_a97898b6f428_26 f :=
  opposed_iff _ _
example : probes check_a97898b6f428_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第五十一条（节选）　发生道路交通事故后当事人报警的，应当按照公安机关交通管理部门的指令处理。
条件义务
-/
def check_a97898b6f428_51 : Clause := .duty "发生道路交通事故后当事人报警的" "" "按照公安机关交通管理部门的指令处理"
theorem rule_a97898b6f428_51 (f : Key → Fact) :
    evaluate check_a97898b6f428_51 f = .opposed ↔ Opposed check_a97898b6f428_51 f :=
  opposed_iff _ _
example : probes check_a97898b6f428_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第九条（节选）　从事道路运输经营以及道路运输相关业务的，应当具备法律、法规、规章规定的与其经营业务相适应的条件。
条件义务
-/
def check_b31ded5f9ff3_9 : Clause := .duty "从事道路运输经营以及道路运输相关业务的" "" "具备法律、法规、规章规定的与其经营业务相适应的条件"
theorem rule_b31ded5f9ff3_9 (f : Key → Fact) :
    evaluate check_b31ded5f9ff3_9 f = .opposed ↔ Opposed check_b31ded5f9ff3_9 f :=
  opposed_iff _ _
example : probes check_b31ded5f9ff3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第九条（节选）　市和区野生动物保护主管部门应当鼓励、支持野生动物保护社会组织发挥野生动物保护、宣传、教育等方面的作用，并加强工作指导。
并列义务
-/
def check_898ca07b41fa_9 : Clause := .both "市和区野生动物保护主管部门" "鼓励、支持野生动物保护社会组织发挥野生动物保护、宣传、教育等方面的作用" "加强工作指导"
theorem rule_898ca07b41fa_9 (f : Key → Fact) :
    evaluate check_898ca07b41fa_9 f = .opposed ↔ Opposed check_898ca07b41fa_9 f :=
  opposed_iff _ _
example : probes check_898ca07b41fa_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第二十七条（节选）　人工繁育有重要生态、科学、社会价值的陆生野生动物和市重点保护野生动物的，应当向野生动物保护主管部门备案。
条件义务
-/
def check_898ca07b41fa_27 : Clause := .duty "人工繁育有重要生态、科学、社会价值的陆生野生动物和市重点保护野生动物的" "" "向野生动物保护主管部门备案"
theorem rule_898ca07b41fa_27 (f : Key → Fact) :
    evaluate check_898ca07b41fa_27 f = .opposed ↔ Opposed check_898ca07b41fa_27 f :=
  opposed_iff _ _
example : probes check_898ca07b41fa_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第二十八条（节选）　取土、占地、砍伐林木的，应当依法向有关部门补办手续。
条件义务
-/
def check_9a1738c56eb8_28 : Clause := .duty "取土、占地、砍伐林木的" "" "依法向有关部门补办手续"
theorem rule_9a1738c56eb8_28 (f : Key → Fact) :
    evaluate check_9a1738c56eb8_28 f = .opposed ↔ Opposed check_9a1738c56eb8_28 f :=
  opposed_iff _ _
example : probes check_9a1738c56eb8_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第十条（节选）　院前医疗急救机构应当符合国家和本市规定的标准和规范，并依法取得医疗机构执业许可证。
并列义务
-/
def check_846e66bfed8a_10 : Clause := .both "院前医疗急救机构" "符合国家和本市规定的标准和规范" "依法取得医疗机构执业许可证"
theorem rule_846e66bfed8a_10 (f : Key → Fact) :
    evaluate check_846e66bfed8a_10 f = .opposed ↔ Opposed check_846e66bfed8a_10 f :=
  opposed_iff _ _
example : probes check_846e66bfed8a_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第十四条（节选）　院前医疗急救机构应当规范开展院前医疗急救服务相关工作，并对所属人员和车辆进行管理。
并列义务
-/
def check_846e66bfed8a_14 : Clause := .both "院前医疗急救机构" "规范开展院前医疗急救服务相关工作" "对所属人员和车辆进行管理"
theorem rule_846e66bfed8a_14 (f : Key → Fact) :
    evaluate check_846e66bfed8a_14 f = .opposed ↔ Opposed check_846e66bfed8a_14 f :=
  opposed_iff _ _
example : probes check_846e66bfed8a_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第十八条（节选）　患者为传染病病人、疑似传染病病人或者具有其他法定情形的，应当按照国家有关规定执行。
条件义务
-/
def check_846e66bfed8a_18 : Clause := .duty "患者为传染病病人、疑似传染病病人或者具有其他法定情形的" "" "按照国家有关规定执行"
theorem rule_846e66bfed8a_18 (f : Key → Fact) :
    evaluate check_846e66bfed8a_18 f = .opposed ↔ Opposed check_846e66bfed8a_18 f :=
  opposed_iff _ _
example : probes check_846e66bfed8a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第二十二条（节选）　院前医疗急救人员应当与接诊医师、护士交接患者病情、初步诊疗及用药情况等信息，并按照规定填写、保存病情交接单。
并列义务
-/
def check_846e66bfed8a_22 : Clause := .both "院前医疗急救人员" "与接诊医师、护士交接患者病情、初步诊疗及用药情况等信息" "按照规定填写、保存病情交接单"
theorem rule_846e66bfed8a_22 (f : Key → Fact) :
    evaluate check_846e66bfed8a_22 f = .opposed ↔ Opposed check_846e66bfed8a_22 f :=
  opposed_iff _ _
example : probes check_846e66bfed8a_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第二十七条（节选）　实行区域性整体保护的，应当设立非物质文化遗产展示场所。
条件义务
-/
def check_15cc1f10c5cf_27 : Clause := .duty "实行区域性整体保护的" "" "设立非物质文化遗产展示场所"
theorem rule_15cc1f10c5cf_27 (f : Key → Fact) :
    evaluate check_15cc1f10c5cf_27 f = .opposed ↔ Opposed check_15cc1f10c5cf_27 f :=
  opposed_iff _ _
example : probes check_15cc1f10c5cf_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第二十二条（节选）　市、区人大常委会财经预算工作机构应当听取本级人民政府财政等部门落实预算决议的工作安排情况，并将有关情况发送本级人大代表。
并列义务
-/
def check_83d7a4b95db2_22 : Clause := .both "市、区人大常委会财经预算工作机构" "听取本级人民政府财政等部门落实预算决议的工作安排情况" "将有关情况发送本级人大代表"
theorem rule_83d7a4b95db2_22 (f : Key → Fact) :
    evaluate check_83d7a4b95db2_22 f = .opposed ↔ Opposed check_83d7a4b95db2_22 f :=
  opposed_iff _ _
example : probes check_83d7a4b95db2_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第二十五条（节选）　市、区人民政府财政部门应当建立健全政府债务统计分析报告制度，并于每年七月向本级人大财经委员会和本级人大常委会财经预算工作机构报告政府债务管理情况。
并列义务
-/
def check_83d7a4b95db2_25 : Clause := .both "市、区人民政府财政部门" "建立健全政府债务统计分析报告制度" "于每年七月向本级人大财经委员会和本级人大常委会财经预算工作机构报告政府债务管理情况"
theorem rule_83d7a4b95db2_25 (f : Key → Fact) :
    evaluate check_83d7a4b95db2_25 f = .opposed ↔ Opposed check_83d7a4b95db2_25 f :=
  opposed_iff _ _
example : probes check_83d7a4b95db2_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第三十五条（节选）　市、区人大常委会财经预算工作机构应当听取本级人民政府财政等部门落实决算决议的工作安排情况，并将有关情况发送本级人大代表。
并列义务
-/
def check_83d7a4b95db2_35 : Clause := .both "市、区人大常委会财经预算工作机构" "听取本级人民政府财政等部门落实决算决议的工作安排情况" "将有关情况发送本级人大代表"
theorem rule_83d7a4b95db2_35 (f : Key → Fact) :
    evaluate check_83d7a4b95db2_35 f = .opposed ↔ Opposed check_83d7a4b95db2_35 f :=
  opposed_iff _ _
example : probes check_83d7a4b95db2_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第三十条（节选）　未成年人的父母或者其他监护人、学校、居民委员会、村民委员会发现有人教唆、胁迫、引诱未成年人实施严重不良行为的，应当立即向公安机关报告。
条件义务
-/
def check_7748fcb17c58_30 : Clause := .duty "未成年人的父母或者其他监护人、学校、居民委员会、村民委员会发现有人教唆、胁迫、引诱未成年人实施严重不良行为的" "" "立即向公安机关报告"
theorem rule_7748fcb17c58_30 (f : Key → Fact) :
    evaluate check_7748fcb17c58_30 f = .opposed ↔ Opposed check_7748fcb17c58_30 f :=
  opposed_iff _ _
example : probes check_7748fcb17c58_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
