import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第七条（节选）　代表以书面形式提出建议、批评和意见的，应当使用统一印制的建议、批评和意见专用纸，并亲笔签名；
条件下的两项义务
-/
def check_521b9a902060_7 : Branch := ⟨.dd, "代表以书面形式提出建议、批评和意见的", "", "使用统一印制的建议、批评和意见专用纸", "亲笔签名"⟩
theorem rule_521b9a902060_7 (e) :
    evaluate check_521b9a902060_7 e = .opposed ↔ Violated check_521b9a902060_7 e :=
  conflict_iff _ _
example : tests check_521b9a902060_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第十一条（节选）　新建住宅物业出售前，建设单位应当将划定的住宅物业管理区域向物业所在地县（市）、区物业管理主管部门备案，并将已备案的住宅物业管理区域在商品房买卖合同中明示。
条件下的两项义务
-/
def check_80715d826da0_11 : Branch := ⟨.dd, "新建住宅物业出售前", "建设单位", "将划定的住宅物业管理区域向物业所在地县（市）、区物业管理主管部门备案", "将已备案的住宅物业管理区域在商品房买卖合同中明示"⟩
theorem rule_80715d826da0_11 (e) :
    evaluate check_80715d826da0_11 e = .opposed ↔ Violated check_80715d826da0_11 e :=
  conflict_iff _ _
example : tests check_80715d826da0_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第四十条（节选）　逾期不整改的，建设单位应当向物业管理主管部门报告。
分句条件义务
-/
def check_80715d826da0_40 : Branch := ⟨.d, "逾期不整改的", "建设单位", "向物业管理主管部门报告", ""⟩
theorem rule_80715d826da0_40 (e) :
    evaluate check_80715d826da0_40 e = .opposed ↔ Violated check_80715d826da0_40 e :=
  conflict_iff _ _
example : tests check_80715d826da0_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第六十条（节选）　发现专业经营设施设备有安全隐患的，应当及时报告相关专业经营单位；
分句条件义务
-/
def check_80715d826da0_60 : Branch := ⟨.d, "发现专业经营设施设备有安全隐患的", "", "及时报告相关专业经营单位", ""⟩
theorem rule_80715d826da0_60 (e) :
    evaluate check_80715d826da0_60 e = .opposed ↔ Violated check_80715d826da0_60 e :=
  conflict_iff _ _
example : tests check_80715d826da0_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第六十六条（节选）　受让土地的住宅物业配置电梯的，建设单位应当按照规定交存电梯、消防等设施设备专项维修资金，纳入住宅物业管理区域物业专项维修资金管理。
分句条件义务
-/
def check_80715d826da0_66 : Branch := ⟨.d, "受让土地的住宅物业配置电梯的", "建设单位", "按照规定交存电梯、消防等设施设备专项维修资金，纳入住宅物业管理区域物业专项维修资金管理", ""⟩
theorem rule_80715d826da0_66 (e) :
    evaluate check_80715d826da0_66 e = .opposed ↔ Violated check_80715d826da0_66 e :=
  conflict_iff _ _
example : tests check_80715d826da0_66 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第二十四条（节选）　业主要求承租车位、车库的，建设单位不得只售不租。
分句条件禁止
-/
def check_afc6089e8fc8_24 : Branch := ⟨.b, "业主要求承租车位、车库的", "建设单位", "只售不租", ""⟩
theorem rule_afc6089e8fc8_24 (e) :
    evaluate check_afc6089e8fc8_24 e = .opposed ↔ Violated check_afc6089e8fc8_24 e :=
  conflict_iff _ _
example : tests check_afc6089e8fc8_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第三十五条（节选）　有关单位和个人应当配合监督检查并提供工作方便，不得妨碍与阻挠监督检查人员依法执行职务。
义务与禁止
-/
def check_afc6089e8fc8_35 : Branch := ⟨.db, "", "有关单位和个人", "配合监督检查并提供工作方便", "妨碍与阻挠监督检查人员依法执行职务"⟩
theorem rule_afc6089e8fc8_35 (e) :
    evaluate check_afc6089e8fc8_35 e = .opposed ↔ Violated check_afc6089e8fc8_35 e :=
  conflict_iff _ _
example : tests check_afc6089e8fc8_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第十五条（节选）　期满需要继续养犬的，应当在有效期届满前三十日内，持养犬登记证到原登记部门办理延期注册手续。
分句条件义务
-/
def check_eec5fca10179_15 : Branch := ⟨.d, "期满需要继续养犬的", "", "在有效期届满前三十日内，持养犬登记证到原登记部门办理延期注册手续", ""⟩
theorem rule_eec5fca10179_15 (e) :
    evaluate check_eec5fca10179_15 e = .opposed ↔ Violated check_eec5fca10179_15 e :=
  conflict_iff _ _
example : tests check_eec5fca10179_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第十一条（节选）　超过农村公路限载标准确需行驶的，应当经交通运输主管部门批准，并按照要求采取有效的防护措施；
条件下的两项义务
-/
def check_80198ae73d36_11 : Branch := ⟨.dd, "超过农村公路限载标准确需行驶的", "", "经交通运输主管部门批准", "按照要求采取有效的防护措施"⟩
theorem rule_80198ae73d36_11 (e) :
    evaluate check_80198ae73d36_11 e = .opposed ↔ Violated check_80198ae73d36_11 e :=
  conflict_iff _ _
example : tests check_80198ae73d36_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第十二条（节选）　设置限高、限宽设施的，县（市）、铜山区、贾汪区交通运输主管部门、镇人民政府应当进行会商、论证，并征求公安机关的意见。
条件下的两项义务
-/
def check_80198ae73d36_12 : Branch := ⟨.dd, "设置限高、限宽设施的", "县（市）、铜山区、贾汪区交通运输主管部门、镇人民政府", "进行会商、论证", "征求公安机关的意见"⟩
theorem rule_80198ae73d36_12 (e) :
    evaluate check_80198ae73d36_12 e = .opposed ↔ Violated check_80198ae73d36_12 e :=
  conflict_iff _ _
example : tests check_80198ae73d36_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第九条（节选）　从事出租汽车客运经营的，应当依法取得出租汽车客运经营许可、车辆道路运输许可和出租汽车驾驶员从业资格，根据经营区域向相应的交通运输主管部门提出申请并提交相关材料。
分句条件义务
-/
def check_c6581baf50d3_9 : Branch := ⟨.d, "从事出租汽车客运经营的", "", "依法取得出租汽车客运经营许可、车辆道路运输许可和出租汽车驾驶员从业资格，根据经营区域向相应的交通运输主管部门提出申请并提交相关材料", ""⟩
theorem rule_c6581baf50d3_9 (e) :
    evaluate check_c6581baf50d3_9 e = .opposed ↔ Violated check_c6581baf50d3_9 e :=
  conflict_iff _ _
example : tests check_c6581baf50d3_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第四十七条（节选）　涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的，应当专门听取有关群体和组织的意见。
分句条件义务
-/
def check_c2deb917b3d7_47 : Branch := ⟨.d, "涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的", "", "专门听取有关群体和组织的意见", ""⟩
theorem rule_c2deb917b3d7_47 (e) :
    evaluate check_c2deb917b3d7_47 e = .opposed ↔ Violated check_c2deb917b3d7_47 e :=
  conflict_iff _ _
example : tests check_c2deb917b3d7_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第十三条（节选）　矿井疏干排出的水用于生活和生产经营的，应当依法办理取水许可手续，缴纳水资源费。
分句条件义务
-/
def check_72edbd6f5322_13 : Branch := ⟨.d, "矿井疏干排出的水用于生活和生产经营的", "", "依法办理取水许可手续，缴纳水资源费", ""⟩
theorem rule_72edbd6f5322_13 (e) :
    evaluate check_72edbd6f5322_13 e = .opposed ↔ Violated check_72edbd6f5322_13 e :=
  conflict_iff _ _
example : tests check_72edbd6f5322_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第十三条（节选）　地名方案未涉及的，建设单位或者有关部门应当在编制规划、申请立项时提出预命名方案，并征求民政部门意见。
条件下的两项义务
-/
def check_9d4a8e95732d_13 : Branch := ⟨.dd, "地名方案未涉及的", "建设单位或者有关部门", "在编制规划、申请立项时提出预命名方案", "征求民政部门意见"⟩
theorem rule_9d4a8e95732d_13 (e) :
    evaluate check_9d4a8e95732d_13 e = .opposed ↔ Violated check_9d4a8e95732d_13 e :=
  conflict_iff _ _
example : tests check_9d4a8e95732d_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第二十八条（节选）　居民住宅二次供水设施交由供水单位运行、维护和管理的，建设单位、业主委员会或者其他代表业主的组织应当按照二次供水设施运行、维护和管理的指导性收费标准，与供水单位协商承担的具体费用。
分句条件义务
-/
def check_150bbff7aa16_28 : Branch := ⟨.d, "居民住宅二次供水设施交由供水单位运行、维护和管理的", "建设单位、业主委员会或者其他代表业主的组织", "按照二次供水设施运行、维护和管理的指导性收费标准，与供水单位协商承担的具体费用", ""⟩
theorem rule_150bbff7aa16_28 (e) :
    evaluate check_150bbff7aa16_28 e = .opposed ↔ Violated check_150bbff7aa16_28 e :=
  conflict_iff _ _
example : tests check_150bbff7aa16_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第三十七条（节选）　需要拆除供水设施的，应当通知供水单位予以拆除。
分句条件义务
-/
def check_150bbff7aa16_37 : Branch := ⟨.d, "需要拆除供水设施的", "", "通知供水单位予以拆除", ""⟩
theorem rule_150bbff7aa16_37 (e) :
    evaluate check_150bbff7aa16_37 e = .opposed ↔ Violated check_150bbff7aa16_37 e :=
  conflict_iff _ _
example : tests check_150bbff7aa16_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第十五条（节选）　属于下级网格化机构职责范围的，应当及时交办；
分句条件义务
-/
def check_82a0736ffbda_15 : Branch := ⟨.d, "属于下级网格化机构职责范围的", "", "及时交办", ""⟩
theorem rule_82a0736ffbda_15 (e) :
    evaluate check_82a0736ffbda_15 e = .opposed ↔ Violated check_82a0736ffbda_15 e :=
  conflict_iff _ _
example : tests check_82a0736ffbda_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第十三条（节选）　需要改变城市、镇总体规划的强制性内容的，应当先按照程序修改城市、镇总体规划。
分句条件义务
-/
def check_759c76a728db_13 : Branch := ⟨.d, "需要改变城市、镇总体规划的强制性内容的", "", "先按照程序修改城市、镇总体规划", ""⟩
theorem rule_759c76a728db_13 (e) :
    evaluate check_759c76a728db_13 e = .opposed ↔ Violated check_759c76a728db_13 e :=
  conflict_iff _ _
example : tests check_759c76a728db_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第十五条（节选）　市、县（市）人民政府及其自然资源和规划主管部门组织编制城乡规划时，各相关部门和单位应当根据制定城乡规划的需要，提供有关规划、计划、统计、勘察、测绘、地籍、气象、地名、人口、道路、消防、地震、地质、文物、水资源、水文、环境以及地下设施等基础资料。
分句条件义务
-/
def check_759c76a728db_15 : Branch := ⟨.d, "市、县（市）人民政府及其自然资源和规划主管部门组织编制城乡规划时", "各相关部门和单位", "根据制定城乡规划的需要，提供有关规划、计划、统计、勘察、测绘、地籍、气象、地名、人口、道路、消防、地震、地质、文物、水资源、水文、环境以及地下设施等基础资料", ""⟩
theorem rule_759c76a728db_15 (e) :
    evaluate check_759c76a728db_15 e = .opposed ↔ Violated check_759c76a728db_15 e :=
  conflict_iff _ _
example : tests check_759c76a728db_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第二十六条（节选）　自然资源和规划主管部门在核发建设用地规划许可证时，不得改变国有土地使用权出让合同中的规划条件；
分句条件禁止
-/
def check_759c76a728db_26 : Branch := ⟨.b, "自然资源和规划主管部门在核发建设用地规划许可证时", "", "改变国有土地使用权出让合同中的规划条件", ""⟩
theorem rule_759c76a728db_26 (e) :
    evaluate check_759c76a728db_26 e = .opposed ↔ Violated check_759c76a728db_26 e :=
  conflict_iff _ _
example : tests check_759c76a728db_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第二十八条（节选）　自然资源和规划主管部门在审查建设工程设计方案时，应当以公示、听证会、座谈会等形式，听取利害关系人的意见。
分句条件义务
-/
def check_759c76a728db_28 : Branch := ⟨.d, "自然资源和规划主管部门在审查建设工程设计方案时", "", "以公示、听证会、座谈会等形式，听取利害关系人的意见", ""⟩
theorem rule_759c76a728db_28 (e) :
    evaluate check_759c76a728db_28 e = .opposed ↔ Violated check_759c76a728db_28 e :=
  conflict_iff _ _
example : tests check_759c76a728db_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第四十二条（节选）　被监督检查的单位或者个人应当予以配合，不得妨碍和阻挠。
义务与禁止
-/
def check_759c76a728db_42 : Branch := ⟨.db, "", "被监督检查的单位或者个人", "予以配合", "妨碍和阻挠"⟩
theorem rule_759c76a728db_42 (e) :
    evaluate check_759c76a728db_42 e = .opposed ↔ Violated check_759c76a728db_42 e :=
  conflict_iff _ _
example : tests check_759c76a728db_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第三十二条（节选）　地下空间建设项目相关规划要求地下连通的，地下空间建设用地使用权人、建设单位应当依法履行地下连通义务，并确保连通工程符合相关规划和规定要求。
条件下的两项义务
-/
def check_54790fd5b64a_32 : Branch := ⟨.dd, "地下空间建设项目相关规划要求地下连通的", "地下空间建设用地使用权人、建设单位", "依法履行地下连通义务", "确保连通工程符合相关规划和规定要求"⟩
theorem rule_54790fd5b64a_32 (e) :
    evaluate check_54790fd5b64a_32 e = .opposed ↔ Violated check_54790fd5b64a_32 e :=
  conflict_iff _ _
example : tests check_54790fd5b64a_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第四十六条（节选）　在城市地下空间内发生安全事故以及其他突发性灾害时，应当立即采取应急救援措施，并向有关部门报告。
条件下的两项义务
-/
def check_54790fd5b64a_46 : Branch := ⟨.dd, "在城市地下空间内发生安全事故以及其他突发性灾害时", "", "立即采取应急救援措施", "向有关部门报告"⟩
theorem rule_54790fd5b64a_46 (e) :
    evaluate check_54790fd5b64a_46 e = .opposed ↔ Violated check_54790fd5b64a_46 e :=
  conflict_iff _ _
example : tests check_54790fd5b64a_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第二十三条（节选）　公民应当爱护公共环境卫生，不得随地吐痰、便溺、乱扔瓜果皮核、纸屑、烟头以及其他废弃物。
义务与禁止
-/
def check_17f102269b67_23 : Branch := ⟨.db, "", "公民", "爱护公共环境卫生", "随地吐痰、便溺、乱扔瓜果皮核、纸屑、烟头以及其他废弃物"⟩
theorem rule_17f102269b67_23 (e) :
    evaluate check_17f102269b67_23 e = .opposed ↔ Violated check_17f102269b67_23 e :=
  conflict_iff _ _
example : tests check_17f102269b67_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第十七条（节选）　沿墙水平槽道设置的，应当与地面平行；
分句条件义务
-/
def check_c7341430f932_17 : Branch := ⟨.d, "沿墙水平槽道设置的", "", "与地面平行", ""⟩
theorem rule_c7341430f932_17 (e) :
    evaluate check_c7341430f932_17 e = .opposed ↔ Violated check_c7341430f932_17 e :=
  conflict_iff _ _
example : tests check_c7341430f932_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第十四条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_5cc5a206a9e2_14 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_5cc5a206a9e2_14 (e) :
    evaluate check_5cc5a206a9e2_14 e = .opposed ↔ Violated check_5cc5a206a9e2_14 e :=
  conflict_iff _ _
example : tests check_5cc5a206a9e2_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第二十三条（节选）　提任中小学校长的，应当具有两年以上中小学副校长任职经历或者三年以上中小学中层管理工作经历；
分句条件义务
-/
def check_66676db82969_23 : Branch := ⟨.d, "提任中小学校长的", "", "具有两年以上中小学副校长任职经历或者三年以上中小学中层管理工作经历", ""⟩
theorem rule_66676db82969_23 (e) :
    evaluate check_66676db82969_23 e = .opposed ↔ Violated check_66676db82969_23 e :=
  conflict_iff _ _
example : tests check_66676db82969_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第三十四条（节选）　义务教育学校应当实行免试入学和均衡分班，不得设立重点班、实验班、快慢班、特长班、创新班等。
义务与禁止
-/
def check_66676db82969_34 : Branch := ⟨.db, "", "义务教育学校", "实行免试入学和均衡分班", "设立重点班、实验班、快慢班、特长班、创新班等"⟩
theorem rule_66676db82969_34 (e) :
    evaluate check_66676db82969_34 e = .opposed ↔ Violated check_66676db82969_34 e :=
  conflict_iff _ _
example : tests check_66676db82969_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第三十七条（节选）　市、县（市）、区人民政府及其教育主管部门应当规范、精简涉及中小学（幼儿园）及其教师的报表填报，不得多部门布置和重复上报。
义务与禁止
-/
def check_66676db82969_37 : Branch := ⟨.db, "", "市、县（市）、区人民政府及其教育主管部门", "规范、精简涉及中小学（幼儿园）及其教师的报表填报", "多部门布置和重复上报"⟩
theorem rule_66676db82969_37 (e) :
    evaluate check_66676db82969_37 e = .opposed ↔ Violated check_66676db82969_37 e :=
  conflict_iff _ _
example : tests check_66676db82969_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第十二条（节选）　在城市建成区的堤坝上建设市政公共设施的，应当经水行政主管部门批准；
分句条件义务
-/
def check_84b1cc281337_12 : Branch := ⟨.d, "在城市建成区的堤坝上建设市政公共设施的", "", "经水行政主管部门批准", ""⟩
theorem rule_84b1cc281337_12 (e) :
    evaluate check_84b1cc281337_12 e = .opposed ↔ Violated check_84b1cc281337_12 e :=
  conflict_iff _ _
example : tests check_84b1cc281337_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第十四条（节选）　学前教育机构的教师及其他工作人员应当尊重、爱护学龄前儿童，不得歧视、侮辱、虐待、恐吓、体罚或者变相体罚学龄前儿童。
义务与禁止
-/
def check_1c57a82d2139_14 : Branch := ⟨.db, "", "学前教育机构的教师及其他工作人员", "尊重、爱护学龄前儿童", "歧视、侮辱、虐待、恐吓、体罚或者变相体罚学龄前儿童"⟩
theorem rule_1c57a82d2139_14 (e) :
    evaluate check_1c57a82d2139_14 e = .opposed ↔ Violated check_1c57a82d2139_14 e :=
  conflict_iff _ _
example : tests check_1c57a82d2139_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第十五条（节选）　植被无法恢复的，应当进行美化。
分句条件义务
-/
def check_3c4888a1fbf9_15 : Branch := ⟨.d, "植被无法恢复的", "", "进行美化", ""⟩
theorem rule_3c4888a1fbf9_15 (e) :
    evaluate check_3c4888a1fbf9_15 e = .opposed ↔ Violated check_3c4888a1fbf9_15 e :=
  conflict_iff _ _
example : tests check_3c4888a1fbf9_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第十九条（节选）　未经聘任工会的同意，不得调动其工作岗位。
分句条件禁止
-/
def check_48f8df0f15a1_19 : Branch := ⟨.b, "未经聘任工会的同意", "", "调动其工作岗位", ""⟩
theorem rule_48f8df0f15a1_19 (e) :
    evaluate check_48f8df0f15a1_19 e = .opposed ↔ Violated check_48f8df0f15a1_19 e :=
  conflict_iff _ _
example : tests check_48f8df0f15a1_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第二十三条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_48f8df0f15a1_23 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_48f8df0f15a1_23 (e) :
    evaluate check_48f8df0f15a1_23 e = .opposed ↔ Violated check_48f8df0f15a1_23 e :=
  conflict_iff _ _
example : tests check_48f8df0f15a1_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第二十五条（节选）　对有不良信用记录的，应当增加监督检查的频次。
分句条件义务
-/
def check_43566d1db24d_25 : Branch := ⟨.d, "对有不良信用记录的", "", "增加监督检查的频次", ""⟩
theorem rule_43566d1db24d_25 (e) :
    evaluate check_43566d1db24d_25 e = .opposed ↔ Violated check_43566d1db24d_25 e :=
  conflict_iff _ _
example : tests check_43566d1db24d_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第九条（节选）　任何单位和个人应当尊重环境卫生工作人员的劳动，不得妨碍、阻挠其正常作业。
义务与禁止
-/
def check_8f2932b79cb1_9 : Branch := ⟨.db, "", "任何单位和个人", "尊重环境卫生工作人员的劳动", "妨碍、阻挠其正常作业"⟩
theorem rule_8f2932b79cb1_9 (e) :
    evaluate check_8f2932b79cb1_9 e = .opposed ↔ Violated check_8f2932b79cb1_9 e :=
  conflict_iff _ _
example : tests check_8f2932b79cb1_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第三十六条（节选）　任何单位和个人不得占用、损毁环境卫生设施，不得擅自迁移、拆除、关闭环境卫生设施或者改变环境卫生设施用途。
两项禁止
-/
def check_8f2932b79cb1_36 : Branch := ⟨.bb, "", "任何单位和个人", "占用、损毁环境卫生设施", "擅自迁移、拆除、关闭环境卫生设施或者改变环境卫生设施用途"⟩
theorem rule_8f2932b79cb1_36 (e) :
    evaluate check_8f2932b79cb1_36 e = .opposed ↔ Violated check_8f2932b79cb1_36 e :=
  conflict_iff _ _
example : tests check_8f2932b79cb1_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第四十五条（节选）　被监督检查的单位或者个人应当予以配合，不得妨碍和阻挠。
义务与禁止
-/
def check_8f2932b79cb1_45 : Branch := ⟨.db, "", "被监督检查的单位或者个人", "予以配合", "妨碍和阻挠"⟩
theorem rule_8f2932b79cb1_45 (e) :
    evaluate check_8f2932b79cb1_45 e = .opposed ↔ Violated check_8f2932b79cb1_45 e :=
  conflict_iff _ _
example : tests check_8f2932b79cb1_45 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第二十四条（节选）　有关部门接到物业服务企业的报告后，应当及时到现场检查核实，并依法处理。
条件下的两项义务
-/
def check_b363c780c26b_24 : Branch := ⟨.dd, "有关部门接到物业服务企业的报告后", "", "及时到现场检查核实", "依法处理"⟩
theorem rule_b363c780c26b_24 (e) :
    evaluate check_b363c780c26b_24 e = .opposed ↔ Violated check_b363c780c26b_24 e :=
  conflict_iff _ _
example : tests check_b363c780c26b_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第二十九条（节选）　建设单位或者物业服务企业、其他管理人应当为装修人提供房屋结构图、管线图以及其他相关图纸的查询服务，不得违法收取费用。
义务与禁止
-/
def check_b363c780c26b_29 : Branch := ⟨.db, "", "建设单位或者物业服务企业、其他管理人", "为装修人提供房屋结构图、管线图以及其他相关图纸的查询服务", "违法收取费用"⟩
theorem rule_b363c780c26b_29 (e) :
    evaluate check_b363c780c26b_29 e = .opposed ↔ Violated check_b363c780c26b_29 e :=
  conflict_iff _ _
example : tests check_b363c780c26b_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第二十四条（节选）　未经许可，任何单位和个人不得经营快递业务。
分句条件禁止
-/
def check_6d93102ff9e3_24 : Branch := ⟨.b, "未经许可", "任何单位和个人", "经营快递业务", ""⟩
theorem rule_6d93102ff9e3_24 (e) :
    evaluate check_6d93102ff9e3_24 e = .opposed ↔ Violated check_6d93102ff9e3_24 e :=
  conflict_iff _ _
example : tests check_6d93102ff9e3_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第二十二条（节选）　劝阻无效的，应当及时向房屋所在地的县（市）、区房屋安全行政主管部门报告；
分句条件义务
-/
def check_63d14417e4a3_22 : Branch := ⟨.d, "劝阻无效的", "", "及时向房屋所在地的县（市）、区房屋安全行政主管部门报告", ""⟩
theorem rule_63d14417e4a3_22 (e) :
    evaluate check_63d14417e4a3_22 e = .opposed ↔ Violated check_63d14417e4a3_22 e :=
  conflict_iff _ _
example : tests check_63d14417e4a3_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第三十五条（节选）　危险房屋在解除危险前，房屋使用安全责任人应当设置明显的危险房屋标志，并采取措施防止他人进入。
条件下的两项义务
-/
def check_63d14417e4a3_35 : Branch := ⟨.dd, "危险房屋在解除危险前", "房屋使用安全责任人", "设置明显的危险房屋标志", "采取措施防止他人进入"⟩
theorem rule_63d14417e4a3_35 (e) :
    evaluate check_63d14417e4a3_35 e = .opposed ↔ Violated check_63d14417e4a3_35 e :=
  conflict_iff _ _
example : tests check_63d14417e4a3_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第五条（节选）　制定或修订排水、污水处理、雨污分流和海绵城市建设等规划时，应当依据国民经济和社会发展规划、国土空间规划、水生态环境保护规划和防洪规划，与城乡开发建设、道路、绿地、水系、综合管廊等专项规划相衔接。
分句条件义务
-/
def check_a5a38bfea25f_5 : Branch := ⟨.d, "制定或修订排水、污水处理、雨污分流和海绵城市建设等规划时", "", "依据国民经济和社会发展规划、国土空间规划、水生态环境保护规划和防洪规划，与城乡开发建设、道路、绿地、水系、综合管廊等专项规划相衔接", ""⟩
theorem rule_a5a38bfea25f_5 (e) :
    evaluate check_a5a38bfea25f_5 e = .opposed ↔ Violated check_a5a38bfea25f_5 e :=
  conflict_iff _ _
example : tests check_a5a38bfea25f_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第三十五条（节选）　被监督检查单位和个人应当予以配合，不得拒绝或者阻挠监督检查活动。
义务与禁止
-/
def check_a5a38bfea25f_35 : Branch := ⟨.db, "", "被监督检查单位和个人", "予以配合", "拒绝或者阻挠监督检查活动"⟩
theorem rule_a5a38bfea25f_35 (e) :
    evaluate check_a5a38bfea25f_35 e = .opposed ↔ Violated check_a5a38bfea25f_35 e :=
  conflict_iff _ _
example : tests check_a5a38bfea25f_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第十二条（节选）　公共管理和服务机构应当通过公共数据平台进行数据共享开放，不得在公共数据平台之外新建跨部门、跨层级、跨地区的公共数据共享、开放、运营通道；
义务与禁止
-/
def check_bbd1aecc70a7_12 : Branch := ⟨.db, "", "公共管理和服务机构", "通过公共数据平台进行数据共享开放", "在公共数据平台之外新建跨部门、跨层级、跨地区的公共数据共享、开放、运营通道"⟩
theorem rule_bbd1aecc70a7_12 (e) :
    evaluate check_bbd1aecc70a7_12 e = .opposed ↔ Violated check_bbd1aecc70a7_12 e :=
  conflict_iff _ _
example : tests check_bbd1aecc70a7_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第四十一条（节选）　旅游者要求投保的，高风险旅游项目经营者应当及时协助办理。
分句条件义务
-/
def check_fd78f67ece92_41 : Branch := ⟨.d, "旅游者要求投保的", "高风险旅游项目经营者", "及时协助办理", ""⟩
theorem rule_fd78f67ece92_41 (e) :
    evaluate check_fd78f67ece92_41 e = .opposed ↔ Violated check_fd78f67ece92_41 e :=
  conflict_iff _ _
example : tests check_fd78f67ece92_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第七条（节选）　景区内政府投资的建设项目竣工后，建设单位应当办理资产移交手续；
分句条件义务
-/
def check_60a15d8de365_7 : Branch := ⟨.d, "景区内政府投资的建设项目竣工后", "建设单位", "办理资产移交手续", ""⟩
theorem rule_60a15d8de365_7 (e) :
    evaluate check_60a15d8de365_7 e = .opposed ↔ Violated check_60a15d8de365_7 e :=
  conflict_iff _ _
example : tests check_60a15d8de365_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第三十二条（节选）　违反会计管理规定的，县（市）、区农业农村主管部门应当责令改正；
分句条件义务
-/
def check_430f518651dd_32 : Branch := ⟨.d, "违反会计管理规定的", "县（市）、区农业农村主管部门", "责令改正", ""⟩
theorem rule_430f518651dd_32 (e) :
    evaluate check_430f518651dd_32 e = .opposed ↔ Violated check_430f518651dd_32 e :=
  conflict_iff _ _
example : tests check_430f518651dd_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第二十一条（节选）　没有工作单位或者在校就读的，组织单位应当给予补助。
分句条件义务
-/
def check_77dfcd2e29d2_21 : Branch := ⟨.d, "没有工作单位或者在校就读的", "组织单位", "给予补助", ""⟩
theorem rule_77dfcd2e29d2_21 (e) :
    evaluate check_77dfcd2e29d2_21 e = .opposed ↔ Violated check_77dfcd2e29d2_21 e :=
  conflict_iff _ _
example : tests check_77dfcd2e29d2_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第十二条（节选）　航道养护施工时，应当在施工地段设置明显的标志，采取必要的安全措施。
分句条件义务
-/
def check_ce61188afabf_12 : Branch := ⟨.d, "航道养护施工时", "", "在施工地段设置明显的标志，采取必要的安全措施", ""⟩
theorem rule_ce61188afabf_12 (e) :
    evaluate check_ce61188afabf_12 e = .opposed ↔ Violated check_ce61188afabf_12 e :=
  conflict_iff _ _
example : tests check_ce61188afabf_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第十七条（节选）　损坏航道驳岸、护坡等航道设施的，应当依法依规予以修复或者赔偿；
分句条件义务
-/
def check_ce61188afabf_17 : Branch := ⟨.d, "损坏航道驳岸、护坡等航道设施的", "", "依法依规予以修复或者赔偿", ""⟩
theorem rule_ce61188afabf_17 (e) :
    evaluate check_ce61188afabf_17 e = .opposed ↔ Violated check_ce61188afabf_17 e :=
  conflict_iff _ _
example : tests check_ce61188afabf_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第四十三条（节选）　河湖管理范围内的工程设施开工前，建设单位或者施工单位应当将施工方案报水行政主管部门备案，严格按照施工方案、工程建设方案、工程位置和界限进行施工。
分句条件义务
-/
def check_1e49854159e3_43 : Branch := ⟨.d, "河湖管理范围内的工程设施开工前", "建设单位或者施工单位", "将施工方案报水行政主管部门备案，严格按照施工方案、工程建设方案、工程位置和界限进行施工", ""⟩
theorem rule_1e49854159e3_43 (e) :
    evaluate check_1e49854159e3_43 e = .opposed ↔ Violated check_1e49854159e3_43 e :=
  conflict_iff _ _
example : tests check_1e49854159e3_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第十七条（节选）　许可证有效期满或者累计采砂达到许可总量的，发证机关应当注销《河道采砂许可证》、《采矿许可证》，并向采砂权人下达终止采砂及撤离采砂现场通知书。
条件下的两项义务
-/
def check_0080b88d8c11_17 : Branch := ⟨.dd, "许可证有效期满或者累计采砂达到许可总量的", "发证机关", "注销《河道采砂许可证》、《采矿许可证》", "向采砂权人下达终止采砂及撤离采砂现场通知书"⟩
theorem rule_0080b88d8c11_17 (e) :
    evaluate check_0080b88d8c11_17 e = .opposed ↔ Violated check_0080b88d8c11_17 e :=
  conflict_iff _ _
example : tests check_0080b88d8c11_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第七条（节选）　利用天然水源作为消防水源的，应当建设消防车通道和取水设施，并设置醒目标识。
条件下的两项义务
-/
def check_87418de26d2b_7 : Branch := ⟨.dd, "利用天然水源作为消防水源的", "", "建设消防车通道和取水设施", "设置醒目标识"⟩
theorem rule_87418de26d2b_7 (e) :
    evaluate check_87418de26d2b_7 e = .opposed ↔ Violated check_87418de26d2b_7 e :=
  conflict_iff _ _
example : tests check_87418de26d2b_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第十一条（节选）　设置保持开启状态的防火门的，应当保证火灾时能自动关闭；
分句条件义务
-/
def check_87418de26d2b_11 : Branch := ⟨.d, "设置保持开启状态的防火门的", "", "保证火灾时能自动关闭", ""⟩
theorem rule_87418de26d2b_11 (e) :
    evaluate check_87418de26d2b_11 e = .opposed ↔ Violated check_87418de26d2b_11 e :=
  conflict_iff _ _
example : tests check_87418de26d2b_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第十五条（节选）　已经交付使用但未设置消防车通道、消防车登高操作场地标识的，物业服务企业或者建筑物所有人应当按照工程建设消防技术标准予以设置，并确保其完好有效。
条件下的两项义务
-/
def check_87418de26d2b_15 : Branch := ⟨.dd, "已经交付使用但未设置消防车通道、消防车登高操作场地标识的", "物业服务企业或者建筑物所有人", "按照工程建设消防技术标准予以设置", "确保其完好有效"⟩
theorem rule_87418de26d2b_15 (e) :
    evaluate check_87418de26d2b_15 e = .opposed ↔ Violated check_87418de26d2b_15 e :=
  conflict_iff _ _
example : tests check_87418de26d2b_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第十七条（节选）　使用瓶装燃气管道供气的，应当单独设置瓶装燃气间。
分句条件义务
-/
def check_87418de26d2b_17 : Branch := ⟨.d, "使用瓶装燃气管道供气的", "", "单独设置瓶装燃气间", ""⟩
theorem rule_87418de26d2b_17 (e) :
    evaluate check_87418de26d2b_17 e = .opposed ↔ Violated check_87418de26d2b_17 e :=
  conflict_iff _ _
example : tests check_87418de26d2b_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第二十七条（节选）　同一建筑物由两个以上单位管理或者使用的，应当明确各方的消防安全责任，并确定责任人对共用的建筑消防设施、安全出口、疏散通道和消防车通道进行统一管理。
条件下的两项义务
-/
def check_87418de26d2b_27 : Branch := ⟨.dd, "同一建筑物由两个以上单位管理或者使用的", "", "明确各方的消防安全责任", "确定责任人对共用的建筑消防设施、安全出口、疏散通道和消防车通道进行统一管理"⟩
theorem rule_87418de26d2b_27 (e) :
    evaluate check_87418de26d2b_27 e = .opposed ↔ Violated check_87418de26d2b_27 e :=
  conflict_iff _ _
example : tests check_87418de26d2b_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第十四条（节选）　任何单位和个人不得擅自设置、移动、涂污、篡改、损毁保护标识和纪念标识，不得将保护标识和纪念标识用于或者变相用于商标、商业广告。
两项禁止
-/
def check_735915ceab09_14 : Branch := ⟨.bb, "", "任何单位和个人", "擅自设置、移动、涂污、篡改、损毁保护标识和纪念标识", "将保护标识和纪念标识用于或者变相用于商标、商业广告"⟩
theorem rule_735915ceab09_14 (e) :
    evaluate check_735915ceab09_14 e = .opposed ↔ Violated check_735915ceab09_14 e :=
  conflict_iff _ _
example : tests check_735915ceab09_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第十八条（节选）　住宿经营者应当优先采购可重复使用、可再生利用产品，不得在经营活动中主动提供客房一次性日用品。
义务与禁止
-/
def check_ccf36245318f_18 : Branch := ⟨.db, "", "住宿经营者", "优先采购可重复使用、可再生利用产品", "在经营活动中主动提供客房一次性日用品"⟩
theorem rule_ccf36245318f_18 (e) :
    evaluate check_ccf36245318f_18 e = .opposed ↔ Violated check_ccf36245318f_18 e :=
  conflict_iff _ _
example : tests check_ccf36245318f_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第十三条（节选）　未经监督检验或者监督检验不合格的，不得交付使用。
分句条件禁止
-/
def check_5df0436db855_13 : Branch := ⟨.b, "未经监督检验或者监督检验不合格的", "", "交付使用", ""⟩
theorem rule_5df0436db855_13 (e) :
    evaluate check_5df0436db855_13 e = .opposed ↔ Violated check_5df0436db855_13 e :=
  conflict_iff _ _
example : tests check_5df0436db855_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第三十三条（节选）　电梯检验、检测机构在实施检验、检测活动中发现事故隐患的，应当书面告知电梯使用单位；
分句条件义务
-/
def check_5df0436db855_33 : Branch := ⟨.d, "电梯检验、检测机构在实施检验、检测活动中发现事故隐患的", "", "书面告知电梯使用单位", ""⟩
theorem rule_5df0436db855_33 (e) :
    evaluate check_5df0436db855_33 e = .opposed ↔ Violated check_5df0436db855_33 e :=
  conflict_iff _ _
example : tests check_5df0436db855_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第三十四条（节选）　电梯检验、检测机构和检验、检测人员不得从事电梯的制造、安装、改造、修理、维护保养、销售等活动，不得以其名义推荐或者监制、监销电梯。
两项禁止
-/
def check_5df0436db855_34 : Branch := ⟨.bb, "", "电梯检验、检测机构和检验、检测人员", "从事电梯的制造、安装、改造、修理、维护保养、销售等活动", "以其名义推荐或者监制、监销电梯"⟩
theorem rule_5df0436db855_34 (e) :
    evaluate check_5df0436db855_34 e = .opposed ↔ Violated check_5df0436db855_34 e :=
  conflict_iff _ _
example : tests check_5df0436db855_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第三十八条（节选）　电梯存在严重事故隐患的，应当予以查封。
分句条件义务
-/
def check_5df0436db855_38 : Branch := ⟨.d, "电梯存在严重事故隐患的", "", "予以查封", ""⟩
theorem rule_5df0436db855_38 (e) :
    evaluate check_5df0436db855_38 e = .opposed ↔ Violated check_5df0436db855_38 e :=
  conflict_iff _ _
example : tests check_5df0436db855_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第十六条（节选）　有关单位和个人应当予以配合，不得推诿、拒绝。
义务与禁止
-/
def check_e3947e19bafc_16 : Branch := ⟨.db, "", "有关单位和个人", "予以配合", "推诿、拒绝"⟩
theorem rule_e3947e19bafc_16 (e) :
    evaluate check_e3947e19bafc_16 e = .opposed ↔ Violated check_e3947e19bafc_16 e :=
  conflict_iff _ _
example : tests check_e3947e19bafc_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第十四条（节选）　轨道交通沿线以及车站周边用地尚未出让（划拨）的，市自然资源和规划主管部门应当将整体设计要求纳入土地规划条件；
分句条件义务
-/
def check_9394495c249c_14 : Branch := ⟨.d, "轨道交通沿线以及车站周边用地尚未出让（划拨）的", "市自然资源和规划主管部门", "将整体设计要求纳入土地规划条件", ""⟩
theorem rule_9394495c249c_14 (e) :
    evaluate check_9394495c249c_14 e = .opposed ↔ Violated check_9394495c249c_14 e :=
  conflict_iff _ _
example : tests check_9394495c249c_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第十五条（节选）　造成损失的，应当依法予以补偿或者赔偿。
分句条件义务
-/
def check_9394495c249c_15 : Branch := ⟨.d, "造成损失的", "", "依法予以补偿或者赔偿", ""⟩
theorem rule_9394495c249c_15 (e) :
    evaluate check_9394495c249c_15 e = .opposed ↔ Violated check_9394495c249c_15 e :=
  conflict_iff _ _
example : tests check_9394495c249c_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第三十五条（节选）　乘客超程乘车的，应当补交超过部分的票款；
分句条件义务
-/
def check_9394495c249c_35 : Branch := ⟨.d, "乘客超程乘车的", "", "补交超过部分的票款", ""⟩
theorem rule_9394495c249c_35 (e) :
    evaluate check_9394495c249c_35 e = .opposed ↔ Violated check_9394495c249c_35 e :=
  conflict_iff _ _
example : tests check_9394495c249c_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
