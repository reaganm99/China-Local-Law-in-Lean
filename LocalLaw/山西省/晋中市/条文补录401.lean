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

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第十二条（节选）　市、县人民政府应当开展平遥推光漆器髹饰技艺生产性保护示范基地认定工作，并给予示范基地政策支持。
并列义务
-/
def check_bee3c3390662_12 : Clause := .both "市、县人民政府" "开展平遥推光漆器髹饰技艺生产性保护示范基地认定工作" "给予示范基地政策支持"
theorem rule_bee3c3390662_12 (f : Key → Fact) :
    evaluate check_bee3c3390662_12 f = .opposed ↔ Opposed check_bee3c3390662_12 f :=
  opposed_iff _ _
example : probes check_bee3c3390662_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第十三条（节选）　原有面积低于国家和省、市相关标准的，应当在拆迁改造时优先补足建设用地。
条件义务
-/
def check_0515e26b9ec8_13 : Clause := .duty "原有面积低于国家和省、市相关标准的" "" "在拆迁改造时优先补足建设用地"
theorem rule_0515e26b9ec8_13 (f : Key → Fact) :
    evaluate check_0515e26b9ec8_13 f = .opposed ↔ Opposed check_0515e26b9ec8_13 f :=
  opposed_iff _ _
example : probes check_0515e26b9ec8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第二十五条（节选）　配建的居民住宅小区幼儿园建设用地以划拨方式供应的，应当办成公办幼儿园。
条件义务
-/
def check_0515e26b9ec8_25 : Clause := .duty "配建的居民住宅小区幼儿园建设用地以划拨方式供应的" "" "办成公办幼儿园"
theorem rule_0515e26b9ec8_25 (f : Key → Fact) :
    evaluate check_0515e26b9ec8_25 f = .opposed ↔ Opposed check_0515e26b9ec8_25 f :=
  opposed_iff _ _
example : probes check_0515e26b9ec8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当支持和鼓励社会组织、个人捐资兴建中小学校、幼儿园，并及时落实国家、省、市有关优惠政策。
并列义务
-/
def check_0515e26b9ec8_28 : Clause := .both "市、县（市、区）人民政府" "支持和鼓励社会组织、个人捐资兴建中小学校、幼儿园" "及时落实国家、省、市有关优惠政策"
theorem rule_0515e26b9ec8_28 (f : Key → Fact) :
    evaluate check_0515e26b9ec8_28 f = .opposed ↔ Opposed check_0515e26b9ec8_28 f :=
  opposed_iff _ _
example : probes check_0515e26b9ec8_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第二十七条（节选）　养犬人、养犬单位放弃饲养犬只或者因不符合条件无法办理养犬登记的，应当将犬只交由犬只收容留检场所或者转让他人饲养。
条件义务
-/
def check_f11c667e11e8_27 : Clause := .duty "养犬人、养犬单位放弃饲养犬只或者因不符合条件无法办理养犬登记的" "" "将犬只交由犬只收容留检场所或者转让他人饲养"
theorem rule_f11c667e11e8_27 (f : Key → Fact) :
    evaluate check_f11c667e11e8_27 f = .opposed ↔ Opposed check_f11c667e11e8_27 f :=
  opposed_iff _ _
example : probes check_f11c667e11e8_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第二十八条（节选）　犬只因病死亡或者死因不明的，应当按照动物防疫相关规定处理。
条件义务
-/
def check_f11c667e11e8_28 : Clause := .duty "犬只因病死亡或者死因不明的" "" "按照动物防疫相关规定处理"
theorem rule_f11c667e11e8_28 (f : Key → Fact) :
    evaluate check_f11c667e11e8_28 f = .opposed ↔ Opposed check_f11c667e11e8_28 f :=
  opposed_iff _ _
example : probes check_f11c667e11e8_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第三十条（节选）　养犬人、养犬单位领回犬只的，应当按照有关规定承担犬只在收容留检场所产生的饲养等费用。
条件义务
-/
def check_f11c667e11e8_30 : Clause := .duty "养犬人、养犬单位领回犬只的" "" "按照有关规定承担犬只在收容留检场所产生的饲养等费用"
theorem rule_f11c667e11e8_30 (f : Key → Fact) :
    evaluate check_f11c667e11e8_30 f = .opposed ↔ Opposed check_f11c667e11e8_30 f :=
  opposed_iff _ _
example : probes check_f11c667e11e8_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第六条（节选）　国家湿地公园管理机构应当定期组织开展湿地资源调查和动态监测，并根据监测情况采取相应的保护管理措施。
并列义务
-/
def check_fab9b548bbe1_6 : Clause := .both "国家湿地公园管理机构" "定期组织开展湿地资源调查和动态监测" "根据监测情况采取相应的保护管理措施"
theorem rule_fab9b548bbe1_6 (f : Key → Fact) :
    evaluate check_fab9b548bbe1_6 f = .opposed ↔ Opposed check_fab9b548bbe1_6 f :=
  opposed_iff _ _
example : probes check_fab9b548bbe1_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第八条（节选）　举报事项属于其他部门职责的，接到举报的部门应当及时移送相关部门并告知举报人。
条件义务
-/
def check_fab9b548bbe1_8 : Clause := .duty "举报事项属于其他部门职责的" "接到举报的部门" "及时移送相关部门并告知举报人"
theorem rule_fab9b548bbe1_8 (f : Key → Fact) :
    evaluate check_fab9b548bbe1_8 f = .opposed ↔ Opposed check_fab9b548bbe1_8 f :=
  opposed_iff _ _
example : probes check_fab9b548bbe1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第九条（节选）　确需修改或者调整的，应当按照原批准程序办理。
条件义务
-/
def check_fab9b548bbe1_9 : Clause := .duty "确需修改或者调整的" "" "按照原批准程序办理"
theorem rule_fab9b548bbe1_9 (f : Key → Fact) :
    evaluate check_fab9b548bbe1_9 f = .opposed ↔ Opposed check_fab9b548bbe1_9 f :=
  opposed_iff _ _
example : probes check_fab9b548bbe1_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第十二条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_f3155e3327e6_12 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_f3155e3327e6_12 (f : Key → Fact) :
    evaluate check_f3155e3327e6_12 f = .opposed ↔ Opposed check_f3155e3327e6_12 f :=
  opposed_iff _ _
example : probes check_f3155e3327e6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第三十七条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_f3155e3327e6_37 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "予以反馈"
theorem rule_f3155e3327e6_37 (f : Key → Fact) :
    evaluate check_f3155e3327e6_37 f = .opposed ↔ Opposed check_f3155e3327e6_37 f :=
  opposed_iff _ _
example : probes check_f3155e3327e6_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第四十五条（节选）　举行听证会的，应当在听证会举行的十日前将听证会的内容、时间、地点、参加听证会的组织和人员等在市级媒体上予以公告。
条件义务
-/
def check_f3155e3327e6_45 : Clause := .duty "举行听证会的" "" "在听证会举行的十日前将听证会的内容、时间、地点、参加听证会的组织和人员等在市级媒体上予以公告"
theorem rule_f3155e3327e6_45 (f : Key → Fact) :
    evaluate check_f3155e3327e6_45 f = .opposed ↔ Opposed check_f3155e3327e6_45 f :=
  opposed_iff _ _
example : probes check_f3155e3327e6_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第七十三条（节选）　地方性法规被修改或者被废止的，应当公布新的法规文本或者废止决定。
条件义务
-/
def check_f3155e3327e6_73 : Clause := .duty "地方性法规被修改或者被废止的" "" "公布新的法规文本或者废止决定"
theorem rule_f3155e3327e6_73 (f : Key → Fact) :
    evaluate check_f3155e3327e6_73 f = .opposed ↔ Opposed check_f3155e3327e6_73 f :=
  opposed_iff _ _
example : probes check_f3155e3327e6_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第七十五条（节选）　有关国家机关未能在规定的期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_f3155e3327e6_75 : Clause := .duty "有关国家机关未能在规定的期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_f3155e3327e6_75 (f : Key → Fact) :
    evaluate check_f3155e3327e6_75 f = .opposed ↔ Opposed check_f3155e3327e6_75 f :=
  opposed_iff _ _
example : probes check_f3155e3327e6_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第十一条（节选）　新建建筑需要用热的，建设单位应当在项目设计阶段向供热主管部门申请确定供热企业。
条件义务
-/
def check_68e3f826fcbd_11 : Clause := .duty "新建建筑需要用热的" "建设单位" "在项目设计阶段向供热主管部门申请确定供热企业"
theorem rule_68e3f826fcbd_11 (f : Key → Fact) :
    evaluate check_68e3f826fcbd_11 f = .opposed ↔ Opposed check_68e3f826fcbd_11 f :=
  opposed_iff _ _
example : probes check_68e3f826fcbd_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第十二条（节选）　集中供热管线需要穿越建筑物等区域的，有关单位和个人应当予以配合。
条件义务
-/
def check_68e3f826fcbd_12 : Clause := .duty "集中供热管线需要穿越建筑物等区域的" "有关单位和个人" "予以配合"
theorem rule_68e3f826fcbd_12 (f : Key → Fact) :
    evaluate check_68e3f826fcbd_12 f = .opposed ↔ Opposed check_68e3f826fcbd_12 f :=
  opposed_iff _ _
example : probes check_68e3f826fcbd_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第二十六条（节选）　供热企业中止供热的，应当事先通知用户。
条件义务
-/
def check_68e3f826fcbd_26 : Clause := .duty "供热企业中止供热的" "" "事先通知用户"
theorem rule_68e3f826fcbd_26 (f : Key → Fact) :
    evaluate check_68e3f826fcbd_26 f = .opposed ↔ Opposed check_68e3f826fcbd_26 f :=
  opposed_iff _ _
example : probes check_68e3f826fcbd_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第三十二条（节选）　因供热企业原因导致室内温度未达标或者不符合合同约定的，供热企业应当及时采取改进措施。
条件义务
-/
def check_68e3f826fcbd_32 : Clause := .duty "因供热企业原因导致室内温度未达标或者不符合合同约定的" "供热企业" "及时采取改进措施"
theorem rule_68e3f826fcbd_32 (f : Key → Fact) :
    evaluate check_68e3f826fcbd_32 f = .opposed ↔ Opposed check_68e3f826fcbd_32 f :=
  opposed_iff _ _
example : probes check_68e3f826fcbd_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第十六条（节选）　保护责任人承担日常养护费用确有困难的，应当由公布该红色文化遗址的人民政府给予补助。
条件义务
-/
def check_833689853cc3_16 : Clause := .duty "保护责任人承担日常养护费用确有困难的" "" "由公布该红色文化遗址的人民政府给予补助"
theorem rule_833689853cc3_16 (f : Key → Fact) :
    evaluate check_833689853cc3_16 f = .opposed ↔ Opposed check_833689853cc3_16 f :=
  opposed_iff _ _
example : probes check_833689853cc3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第十九条（节选）　确需在原址重建的，应当按照有关规定履行报批手续。
条件义务
-/
def check_833689853cc3_19 : Clause := .duty "确需在原址重建的" "" "按照有关规定履行报批手续"
theorem rule_833689853cc3_19 (f : Key → Fact) :
    evaluate check_833689853cc3_19 f = .opposed ↔ Opposed check_833689853cc3_19 f :=
  opposed_iff _ _
example : probes check_833689853cc3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第六条（节选）　市、县人民政府应当将平遥牛肉传统加工技艺列入本级非物质文化遗产代表性项目名录，并依法做好推荐工作。
并列义务
-/
def check_57375bba726f_6 : Clause := .both "市、县人民政府" "将平遥牛肉传统加工技艺列入本级非物质文化遗产代表性项目名录" "依法做好推荐工作"
theorem rule_57375bba726f_6 (f : Key → Fact) :
    evaluate check_57375bba726f_6 f = .opposed ↔ Opposed check_57375bba726f_6 f :=
  opposed_iff _ _
example : probes check_57375bba726f_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第二十一条（节选）　超过三个月的，应当进行绿化、铺装或者覆盖。
条件义务
-/
def check_8ae9c336785c_21 : Clause := .duty "超过三个月的" "" "进行绿化、铺装或者覆盖"
theorem rule_8ae9c336785c_21 (f : Key → Fact) :
    evaluate check_8ae9c336785c_21 f = .opposed ↔ Opposed check_8ae9c336785c_21 f :=
  opposed_iff _ _
example : probes check_8ae9c336785c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第二十六条（节选）　生态环境主管部门和有关部门应当公布违反扬尘污染防治法律法规受到处罚的企业事业单位名单，并录入国家企业信用信息公示系统。
并列义务
-/
def check_8ae9c336785c_26 : Clause := .both "生态环境主管部门和有关部门" "公布违反扬尘污染防治法律法规受到处罚的企业事业单位名单" "录入国家企业信用信息公示系统"
theorem rule_8ae9c336785c_26 (f : Key → Fact) :
    evaluate check_8ae9c336785c_26 f = .opposed ↔ Opposed check_8ae9c336785c_26 f :=
  opposed_iff _ _
example : probes check_8ae9c336785c_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第二十条（节选）　市、县（市、区）人民政府市场监督管理部门应当将燃煤纳入年度抽检计划加强燃煤质量监督检查，并向社会公开检查结果。
并列义务
-/
def check_dd849316cd96_20 : Clause := .both "市、县（市、区）人民政府市场监督管理部门" "将燃煤纳入年度抽检计划加强燃煤质量监督检查" "向社会公开检查结果"
theorem rule_dd849316cd96_20 (f : Key → Fact) :
    evaluate check_dd849316cd96_20 f = .opposed ↔ Opposed check_dd849316cd96_20 f :=
  opposed_iff _ _
example : probes check_dd849316cd96_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第十四条（节选）　已经注册登记的电动自行车灭失、报废、因质量原因退车或者因其他情形需要注销的，电动自行车所有人应当向公安机关交通管理部门申请注销登记。
条件义务
-/
def check_3bd5ade0056f_14 : Clause := .duty "已经注册登记的电动自行车灭失、报废、因质量原因退车或者因其他情形需要注销的" "电动自行车所有人" "向公安机关交通管理部门申请注销登记"
theorem rule_3bd5ade0056f_14 (f : Key → Fact) :
    evaluate check_3bd5ade0056f_14 f = .opposed ↔ Opposed check_3bd5ade0056f_14 f :=
  opposed_iff _ _
example : probes check_3bd5ade0056f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第二十三条（节选）　电梯维护保养单位承接维护保养业务的，应当和电梯使用单位签订维护保养合同。
条件义务
-/
def check_8d97717d95e4_23 : Clause := .duty "电梯维护保养单位承接维护保养业务的" "" "和电梯使用单位签订维护保养合同"
theorem rule_8d97717d95e4_23 (f : Key → Fact) :
    evaluate check_8d97717d95e4_23 f = .opposed ↔ Opposed check_8d97717d95e4_23 f :=
  opposed_iff _ _
example : probes check_8d97717d95e4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第二十九条（节选）　电梯检验、检测机构及其检验、检测人员应当客观、公正、及时地出具检验、检测报告，并对检验、检测结果负责。
并列义务
-/
def check_8d97717d95e4_29 : Clause := .both "电梯检验、检测机构及其检验、检测人员" "客观、公正、及时地出具检验、检测报告" "对检验、检测结果负责"
theorem rule_8d97717d95e4_29 (f : Key → Fact) :
    evaluate check_8d97717d95e4_29 f = .opposed ↔ Opposed check_8d97717d95e4_29 f :=
  opposed_iff _ _
example : probes check_8d97717d95e4_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
原文节选
第十一条（节选）　劝导、劝阻无效的，应当及时向公安机关报告。
条件义务
-/
def check_e9fe932e6b89_11 : Clause := .duty "劝导、劝阻无效的" "" "及时向公安机关报告"
theorem rule_e9fe932e6b89_11 (f : Key → Fact) :
    evaluate check_e9fe932e6b89_11 f = .opposed ↔ Opposed check_e9fe932e6b89_11 f :=
  opposed_iff _ _
example : probes check_e9fe932e6b89_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第二十四条（节选）　集中式饮用水水源地管理单位、保护区内的风险源单位应当将饮用水水源地保护防范措施纳入本单位突发环境事件应急预案，并定期组织演练。
并列义务
-/
def check_a0f77e9bab36_24 : Clause := .both "集中式饮用水水源地管理单位、保护区内的风险源单位" "将饮用水水源地保护防范措施纳入本单位突发环境事件应急预案" "定期组织演练"
theorem rule_a0f77e9bab36_24 (f : Key → Fact) :
    evaluate check_a0f77e9bab36_24 f = .opposed ↔ Opposed check_a0f77e9bab36_24 f :=
  opposed_iff _ _
example : probes check_a0f77e9bab36_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第十二条（节选）　市、县（市、区）城市市容环境卫生行政主管部门应当通过招标等方式确定餐厨废弃物收集、运输和处理单位，并向社会公布。
并列义务
-/
def check_ec05bfbecb8b_12 : Clause := .both "市、县（市、区）城市市容环境卫生行政主管部门" "通过招标等方式确定餐厨废弃物收集、运输和处理单位" "向社会公布"
theorem rule_ec05bfbecb8b_12 (f : Key → Fact) :
    evaluate check_ec05bfbecb8b_12 f = .opposed ↔ Opposed check_ec05bfbecb8b_12 f :=
  opposed_iff _ _
example : probes check_ec05bfbecb8b_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
