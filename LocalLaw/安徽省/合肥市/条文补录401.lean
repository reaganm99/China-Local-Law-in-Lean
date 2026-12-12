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

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第七条（节选）　市、肥西县、三河镇人民政府应当安排三河历史文化名镇保护资金，并列入同级财政预算。
并列义务
-/
def check_bc246a44de47_7 : Clause := .both "市、肥西县、三河镇人民政府" "安排三河历史文化名镇保护资金" "列入同级财政预算"
theorem rule_bc246a44de47_7 (f : Key → Fact) :
    evaluate check_bc246a44de47_7 f = .opposed ↔ Opposed check_bc246a44de47_7 f :=
  opposed_iff _ _
example : probes check_bc246a44de47_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第十条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当依法办理报批手续。
条件义务
-/
def check_bc246a44de47_10 : Clause := .duty "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的" "" "依法办理报批手续"
theorem rule_bc246a44de47_10 (f : Key → Fact) :
    evaluate check_bc246a44de47_10 f = .opposed ↔ Opposed check_bc246a44de47_10 f :=
  opposed_iff _ _
example : probes check_bc246a44de47_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第二十九条（节选）　学校有未尽职责范围内相关义务过错的，应当在其能够防止或者制止损害的范围内承担补充赔偿责任。
条件义务
-/
def check_44043b58d5e1_29 : Clause := .duty "学校有未尽职责范围内相关义务过错的" "" "在其能够防止或者制止损害的范围内承担补充赔偿责任"
theorem rule_44043b58d5e1_29 (f : Key → Fact) :
    evaluate check_44043b58d5e1_29 f = .opposed ↔ Opposed check_44043b58d5e1_29 f :=
  opposed_iff _ _
example : probes check_44043b58d5e1_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第八条（节选）　因本市政策调整给投资者或者企业造成经济损失的，应当依法予以补偿。
条件义务
-/
def check_ff2f8f34ec24_8 : Clause := .duty "因本市政策调整给投资者或者企业造成经济损失的" "" "依法予以补偿"
theorem rule_ff2f8f34ec24_8 (f : Key → Fact) :
    evaluate check_ff2f8f34ec24_8 f = .opposed ↔ Opposed check_ff2f8f34ec24_8 f :=
  opposed_iff _ _
example : probes check_ff2f8f34ec24_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第四十三条（节选）　市、县（市）区人民政府有关部门及其工作人员因履行职务时的违法行为给投资者或者企业的合法权益造成损害的，应当依法予以赔偿。
条件义务
-/
def check_ff2f8f34ec24_43 : Clause := .duty "市、县（市）区人民政府有关部门及其工作人员因履行职务时的违法行为给投资者或者企业的合法权益造成损害的" "" "依法予以赔偿"
theorem rule_ff2f8f34ec24_43 (f : Key → Fact) :
    evaluate check_ff2f8f34ec24_43 f = .opposed ↔ Opposed check_ff2f8f34ec24_43 f :=
  opposed_iff _ _
example : probes check_ff2f8f34ec24_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第八条（节选）　国家制定的外商投资准入负面清单以外的，应当按照内外资一致原则实行管理。
条件义务
-/
def check_b99e924cb398_8 : Clause := .duty "国家制定的外商投资准入负面清单以外的" "" "按照内外资一致原则实行管理"
theorem rule_b99e924cb398_8 (f : Key → Fact) :
    evaluate check_b99e924cb398_8 f = .opposed ↔ Opposed check_b99e924cb398_8 f :=
  opposed_iff _ _
example : probes check_b99e924cb398_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第四十一条（节选）　同一部门同一时期对同一检查对象实行多项检查的，应当合并进行。
条件义务
-/
def check_b99e924cb398_41 : Clause := .duty "同一部门同一时期对同一检查对象实行多项检查的" "" "合并进行"
theorem rule_b99e924cb398_41 (f : Key → Fact) :
    evaluate check_b99e924cb398_41 f = .opposed ↔ Opposed check_b99e924cb398_41 f :=
  opposed_iff _ _
example : probes check_b99e924cb398_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第四十五条（节选）　在监督管理过程中获取市场主体商业秘密的，有关部门应当依法予以保密。
条件义务
-/
def check_b99e924cb398_45 : Clause := .duty "在监督管理过程中获取市场主体商业秘密的" "有关部门" "依法予以保密"
theorem rule_b99e924cb398_45 (f : Key → Fact) :
    evaluate check_b99e924cb398_45 f = .opposed ↔ Opposed check_b99e924cb398_45 f :=
  opposed_iff _ _
example : probes check_b99e924cb398_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第四十六条（节选）　依法实行行政强制的，应当尽可能减少对市场主体正常生产经营活动的影响。
条件义务
-/
def check_b99e924cb398_46 : Clause := .duty "依法实行行政强制的" "" "尽可能减少对市场主体正常生产经营活动的影响"
theorem rule_b99e924cb398_46 (f : Key → Fact) :
    evaluate check_b99e924cb398_46 f = .opposed ↔ Opposed check_b99e924cb398_46 f :=
  opposed_iff _ _
example : probes check_b99e924cb398_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第十六条（节选）　街道办事处、乡镇人民政府应当指导业主对业主委员会履职情况进行评估，并将评估结果在物业管理区域显著位置公示。
并列义务
-/
def check_acefd529c497_16 : Clause := .both "街道办事处、乡镇人民政府" "指导业主对业主委员会履职情况进行评估" "将评估结果在物业管理区域显著位置公示"
theorem rule_acefd529c497_16 (f : Key → Fact) :
    evaluate check_acefd529c497_16 f = .opposed ↔ Opposed check_acefd529c497_16 f :=
  opposed_iff _ _
example : probes check_acefd529c497_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第十七条（节选）　无公共收益或者公共收益不足的，街道办事处、乡镇人民政府应当给予适当补助。
条件义务
-/
def check_acefd529c497_17 : Clause := .duty "无公共收益或者公共收益不足的" "街道办事处、乡镇人民政府" "给予适当补助"
theorem rule_acefd529c497_17 (f : Key → Fact) :
    evaluate check_acefd529c497_17 f = .opposed ↔ Opposed check_acefd529c497_17 f :=
  opposed_iff _ _
example : probes check_acefd529c497_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第二十四条（节选）　物业管理区域符合业主大会成立条件的，建设单位不得更换物业服务企业。
条件禁止
-/
def check_acefd529c497_24 : Clause := .ban "物业管理区域符合业主大会成立条件的" "建设单位" "更换物业服务企业"
theorem rule_acefd529c497_24 (f : Key → Fact) :
    evaluate check_acefd529c497_24 f = .opposed ↔ Opposed check_acefd529c497_24 f :=
  opposed_iff _ _
example : probes check_acefd529c497_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第二十七条（节选）　业主对公示内容有异议的，物业服务企业应当及时答复。
条件义务
-/
def check_acefd529c497_27 : Clause := .duty "业主对公示内容有异议的" "物业服务企业" "及时答复"
theorem rule_acefd529c497_27 (f : Key → Fact) :
    evaluate check_acefd529c497_27 f = .opposed ↔ Opposed check_acefd529c497_27 f :=
  opposed_iff _ _
example : probes check_acefd529c497_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第三十五条（节选）　回迁安置小区、保障性住房、单位自管住房实行专业化物业服务的，业主或者物业使用人应当按照规定交纳物业服务费。
条件义务
-/
def check_acefd529c497_35 : Clause := .duty "回迁安置小区、保障性住房、单位自管住房实行专业化物业服务的" "业主或者物业使用人" "按照规定交纳物业服务费"
theorem rule_acefd529c497_35 (f : Key → Fact) :
    evaluate check_acefd529c497_35 f = .opposed ↔ Opposed check_acefd529c497_35 f :=
  opposed_iff _ _
example : probes check_acefd529c497_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第三十九条（节选）　业主的建筑物及其附属设施的维修资金账户余额低于首次交存的百分之三十或者未建立账户的，应当按照规定续筹、补建。
条件义务
-/
def check_acefd529c497_39 : Clause := .duty "业主的建筑物及其附属设施的维修资金账户余额低于首次交存的百分之三十或者未建立账户的" "" "按照规定续筹、补建"
theorem rule_acefd529c497_39 (f : Key → Fact) :
    evaluate check_acefd529c497_39 f = .opposed ↔ Opposed check_acefd529c497_39 f :=
  opposed_iff _ _
example : probes check_acefd529c497_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第十六条（节选）　已建成居住区未达到规定配建标准的，应当结合老旧小区改造建设健身场地设施。
条件义务
-/
def check_f42f52b7c44c_16 : Clause := .duty "已建成居住区未达到规定配建标准的" "" "结合老旧小区改造建设健身场地设施"
theorem rule_f42f52b7c44c_16 (f : Key → Fact) :
    evaluate check_f42f52b7c44c_16 f = .opposed ↔ Opposed check_f42f52b7c44c_16 f :=
  opposed_iff _ _
example : probes check_f42f52b7c44c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第三十三条（节选）　公共资源交易行政主管部门应当会同有关部门对履约行为实施监督检查，并依法对违约行为开展调查处理。
并列义务
-/
def check_8d9ba4f5e1fb_33 : Clause := .both "公共资源交易行政主管部门" "会同有关部门对履约行为实施监督检查" "依法对违约行为开展调查处理"
theorem rule_8d9ba4f5e1fb_33 (f : Key → Fact) :
    evaluate check_8d9ba4f5e1fb_33 f = .opposed ↔ Opposed check_8d9ba4f5e1fb_33 f :=
  opposed_iff _ _
example : probes check_8d9ba4f5e1fb_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第十六条（节选）　已建成公园未建设公共厕所的，应当根据公园规模和实际需要建设相应的公共厕所。
条件义务
-/
def check_d615cb1ded8d_16 : Clause := .duty "已建成公园未建设公共厕所的" "" "根据公园规模和实际需要建设相应的公共厕所"
theorem rule_d615cb1ded8d_16 (f : Key → Fact) :
    evaluate check_d615cb1ded8d_16 f = .opposed ↔ Opposed check_d615cb1ded8d_16 f :=
  opposed_iff _ _
example : probes check_d615cb1ded8d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第三十一条（节选）　公园因特殊情况需要关闭的，应当经市、县（市）区公园主管部门依法批准。
条件义务
-/
def check_d615cb1ded8d_31 : Clause := .duty "公园因特殊情况需要关闭的" "" "经市、县（市）区公园主管部门依法批准"
theorem rule_d615cb1ded8d_31 (f : Key → Fact) :
    evaluate check_d615cb1ded8d_31 f = .opposed ↔ Opposed check_d615cb1ded8d_31 f :=
  opposed_iff _ _
example : probes check_d615cb1ded8d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第二十八条（节选）　养犬人领回犬只的，应当按照有关规定承担犬只在收容场所发生的饲养等费用。
条件义务
-/
def check_0ed234e1bec3_28 : Clause := .duty "养犬人领回犬只的" "" "按照有关规定承担犬只在收容场所发生的饲养等费用"
theorem rule_0ed234e1bec3_28 (f : Key → Fact) :
    evaluate check_0ed234e1bec3_28 f = .opposed ↔ Opposed check_0ed234e1bec3_28 f :=
  opposed_iff _ _
example : probes check_0ed234e1bec3_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第三十二条（节选）　从事犬只销售、护理、展览、训练等经营活动的，应当依法办理登记、防疫、检疫等相关手续。
条件义务
-/
def check_0ed234e1bec3_32 : Clause := .duty "从事犬只销售、护理、展览、训练等经营活动的" "" "依法办理登记、防疫、检疫等相关手续"
theorem rule_0ed234e1bec3_32 (f : Key → Fact) :
    evaluate check_0ed234e1bec3_32 f = .opposed ↔ Opposed check_0ed234e1bec3_32 f :=
  opposed_iff _ _
example : probes check_0ed234e1bec3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第五条（节选）　市、县（市）区文化和旅游部门应当加强旅游星级饭店质量等级评定标准中反对餐饮浪费的要求，并加强对标准实施的监督检查。
并列义务
-/
def check_19c55b744c7d_5 : Clause := .both "市、县（市）区文化和旅游部门" "加强旅游星级饭店质量等级评定标准中反对餐饮浪费的要求" "加强对标准实施的监督检查"
theorem rule_19c55b744c7d_5 (f : Key → Fact) :
    evaluate check_19c55b744c7d_5 f = .opposed ↔ Opposed check_19c55b744c7d_5 f :=
  opposed_iff _ _
example : probes check_19c55b744c7d_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第八条（节选）　职业中介机构变更名称、住所、法定代表人等事项或者终止的，应当按照设立许可程序办理变更或者注销登记手续。
条件义务
-/
def check_6b6e6808be09_8 : Clause := .duty "职业中介机构变更名称、住所、法定代表人等事项或者终止的" "" "按照设立许可程序办理变更或者注销登记手续"
theorem rule_6b6e6808be09_8 (f : Key → Fact) :
    evaluate check_6b6e6808be09_8 f = .opposed ↔ Opposed check_6b6e6808be09_8 f :=
  opposed_iff _ _
example : probes check_6b6e6808be09_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第十一条（节选）　职业中介机构提供职业中介服务不成功的，应当退还向求职者收取的中介服务费。
条件义务
-/
def check_6b6e6808be09_11 : Clause := .duty "职业中介机构提供职业中介服务不成功的" "" "退还向求职者收取的中介服务费"
theorem rule_6b6e6808be09_11 (f : Key → Fact) :
    evaluate check_6b6e6808be09_11 f = .opposed ↔ Opposed check_6b6e6808be09_11 f :=
  opposed_iff _ _
example : probes check_6b6e6808be09_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第十一条（节选）　县（市）区古树名木保护主管部门应当依法确定古树名木和古树后备资源日常养护责任人，并签订协议。
并列义务
-/
def check_982f50e8f9d3_11 : Clause := .both "县（市）区古树名木保护主管部门" "依法确定古树名木和古树后备资源日常养护责任人" "签订协议"
theorem rule_982f50e8f9d3_11 (f : Key → Fact) :
    evaluate check_982f50e8f9d3_11 f = .opposed ↔ Opposed check_982f50e8f9d3_11 f :=
  opposed_iff _ _
example : probes check_982f50e8f9d3_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第十四条（节选）　符合国家、省规定情形确需移植的，应当按照法定程序办理。
条件义务
-/
def check_982f50e8f9d3_14 : Clause := .duty "符合国家、省规定情形确需移植的" "" "按照法定程序办理"
theorem rule_982f50e8f9d3_14 (f : Key → Fact) :
    evaluate check_982f50e8f9d3_14 f = .opposed ↔ Opposed check_982f50e8f9d3_14 f :=
  opposed_iff _ _
example : probes check_982f50e8f9d3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第十六条（节选）　在巡查中发现古树名木和古树后备资源生长有异常或者环境状况影响古树名木和古树后备资源生长的，市、县（市）区古树名木保护主管部门应当及时采取保护措施。
条件义务
-/
def check_982f50e8f9d3_16 : Clause := .duty "在巡查中发现古树名木和古树后备资源生长有异常或者环境状况影响古树名木和古树后备资源生长的" "市、县（市）区古树名木保护主管部门" "及时采取保护措施"
theorem rule_982f50e8f9d3_16 (f : Key → Fact) :
    evaluate check_982f50e8f9d3_16 f = .opposed ↔ Opposed check_982f50e8f9d3_16 f :=
  opposed_iff _ _
example : probes check_982f50e8f9d3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第九条（节选）　有关部门和单位应当在各自职责范围内建立噪声污染公众举报受理和处理机制，并对社会公开。
并列义务
-/
def check_c18dfeedc321_9 : Clause := .both "有关部门和单位" "在各自职责范围内建立噪声污染公众举报受理和处理机制" "对社会公开"
theorem rule_c18dfeedc321_9 (f : Key → Fact) :
    evaluate check_c18dfeedc321_9 f = .opposed ↔ Opposed check_c18dfeedc321_9 f :=
  opposed_iff _ _
example : probes check_c18dfeedc321_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第三十八条（节选）　已建成的城市交通干线产生的噪声对两侧噪声敏感建筑物造成严重噪声污染的，市、县（市）区人民政府应当组织城乡建设、交通运输、自然资源和规划、生态环境、城市管理等有关部门制定交通噪声污染治理方案。
条件义务
-/
def check_c18dfeedc321_38 : Clause := .duty "已建成的城市交通干线产生的噪声对两侧噪声敏感建筑物造成严重噪声污染的" "市、县（市）区人民政府" "组织城乡建设、交通运输、自然资源和规划、生态环境、城市管理等有关部门制定交通噪声污染治理方案"
theorem rule_c18dfeedc321_38 (f : Key → Fact) :
    evaluate check_c18dfeedc321_38 f = .opposed ↔ Opposed check_c18dfeedc321_38 f :=
  opposed_iff _ _
example : probes check_c18dfeedc321_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第十三条（节选）　暂缓建设的，应当按照规划要求预建管道或者预留地下管线位置。
条件义务
-/
def check_7e4dea7042cf_13 : Clause := .duty "暂缓建设的" "" "按照规划要求预建管道或者预留地下管线位置"
theorem rule_7e4dea7042cf_13 (f : Key → Fact) :
    evaluate check_7e4dea7042cf_13 f = .opposed ↔ Opposed check_7e4dea7042cf_13 f :=
  opposed_iff _ _
example : probes check_7e4dea7042cf_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第十六条（节选）　既有地下管线分布复杂或者现状资料不符合地下管线现状的，建设单位应当委托有相应资质的单位进行现场探测。
条件义务
-/
def check_7e4dea7042cf_16 : Clause := .duty "既有地下管线分布复杂或者现状资料不符合地下管线现状的" "建设单位" "委托有相应资质的单位进行现场探测"
theorem rule_7e4dea7042cf_16 (f : Key → Fact) :
    evaluate check_7e4dea7042cf_16 f = .opposed ↔ Opposed check_7e4dea7042cf_16 f :=
  opposed_iff _ _
example : probes check_7e4dea7042cf_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第十八条（节选）　未进行规划定位放线的，不得组织施工。
条件禁止
-/
def check_7e4dea7042cf_18 : Clause := .ban "未进行规划定位放线的" "" "组织施工"
theorem rule_7e4dea7042cf_18 (f : Key → Fact) :
    evaluate check_7e4dea7042cf_18 f = .opposed ↔ Opposed check_7e4dea7042cf_18 f :=
  opposed_iff _ _
example : probes check_7e4dea7042cf_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第二十二条（节选）　依附于道路建设的，测量单位应当对沿路各类管线进行竣工测量。
条件义务
-/
def check_7e4dea7042cf_22 : Clause := .duty "依附于道路建设的" "测量单位" "对沿路各类管线进行竣工测量"
theorem rule_7e4dea7042cf_22 (f : Key → Fact) :
    evaluate check_7e4dea7042cf_22 f = .opposed ↔ Opposed check_7e4dea7042cf_22 f :=
  opposed_iff _ _
example : probes check_7e4dea7042cf_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第二十四条（节选）　竣工验收不合格的，不得投入使用。
条件禁止
-/
def check_7e4dea7042cf_24 : Clause := .ban "竣工验收不合格的" "" "投入使用"
theorem rule_7e4dea7042cf_24 (f : Key → Fact) :
    evaluate check_7e4dea7042cf_24 f = .opposed ↔ Opposed check_7e4dea7042cf_24 f :=
  opposed_iff _ _
example : probes check_7e4dea7042cf_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第三十条（节选）　先期处置不能消除危害、控制事态发展的，有关地下管线行业管理部门应当提请市、县（市）区人民政府启动综合应急预案。
条件义务
-/
def check_7e4dea7042cf_30 : Clause := .duty "先期处置不能消除危害、控制事态发展的" "有关地下管线行业管理部门" "提请市、县（市）区人民政府启动综合应急预案"
theorem rule_7e4dea7042cf_30 (f : Key → Fact) :
    evaluate check_7e4dea7042cf_30 f = .opposed ↔ Opposed check_7e4dea7042cf_30 f :=
  opposed_iff _ _
example : probes check_7e4dea7042cf_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第四十条（节选）　公民、法人或者其他组织需要查阅、利用地下管线信息的，应当并依法办理相关手续并遵守国家有关保密规定。
条件义务
-/
def check_7e4dea7042cf_40 : Clause := .duty "公民、法人或者其他组织需要查阅、利用地下管线信息的" "" "并依法办理相关手续并遵守国家有关保密规定"
theorem rule_7e4dea7042cf_40 (f : Key → Fact) :
    evaluate check_7e4dea7042cf_40 f = .opposed ↔ Opposed check_7e4dea7042cf_40 f :=
  opposed_iff _ _
example : probes check_7e4dea7042cf_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第九条（节选）　镇、乡人民政府应当对代表的审议意见进行研究处理，并反馈处理情况。
并列义务
-/
def check_17f0adbb0342_9 : Clause := .both "镇、乡人民政府" "对代表的审议意见进行研究处理" "反馈处理情况"
theorem rule_17f0adbb0342_9 (f : Key → Fact) :
    evaluate check_17f0adbb0342_9 f = .opposed ↔ Opposed check_17f0adbb0342_9 f :=
  opposed_iff _ _
example : probes check_17f0adbb0342_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第二十一条（节选）　建设单位或者个人在城乡规划确定的建设用地上进行各项建设活动的，应当依法取得规划许可并按照许可的内容进行建设。
条件义务
-/
def check_17f0adbb0342_21 : Clause := .duty "建设单位或者个人在城乡规划确定的建设用地上进行各项建设活动的" "" "依法取得规划许可并按照许可的内容进行建设"
theorem rule_17f0adbb0342_21 (f : Key → Fact) :
    evaluate check_17f0adbb0342_21 f = .opposed ↔ Opposed check_17f0adbb0342_21 f :=
  opposed_iff _ _
example : probes check_17f0adbb0342_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第二十八条（节选）　超过有效期出让国有土地使用权的，应当重新申请核定规划条件。
条件义务
-/
def check_17f0adbb0342_28 : Clause := .duty "超过有效期出让国有土地使用权的" "" "重新申请核定规划条件"
theorem rule_17f0adbb0342_28 (f : Key → Fact) :
    evaluate check_17f0adbb0342_28 f = .opposed ↔ Opposed check_17f0adbb0342_28 f :=
  opposed_iff _ _
example : probes check_17f0adbb0342_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第二十九条（节选）　变更内容不符合控制性详细规划的，城乡规划主管部门不得批准。
条件禁止
-/
def check_17f0adbb0342_29 : Clause := .ban "变更内容不符合控制性详细规划的" "城乡规划主管部门" "批准"
theorem rule_17f0adbb0342_29 (f : Key → Fact) :
    evaluate check_17f0adbb0342_29 f = .opposed ↔ Opposed check_17f0adbb0342_29 f :=
  opposed_iff _ _
example : probes check_17f0adbb0342_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第三十一条（节选）　建设单位或者个人利用已取得国有土地使用权证书的土地进行改建、扩建或者重建的，应当向城乡规划主管部门申请核发或者变更建设用地规划许可证。
条件义务
-/
def check_17f0adbb0342_31 : Clause := .duty "建设单位或者个人利用已取得国有土地使用权证书的土地进行改建、扩建或者重建的" "" "向城乡规划主管部门申请核发或者变更建设用地规划许可证"
theorem rule_17f0adbb0342_31 (f : Key → Fact) :
    evaluate check_17f0adbb0342_31 f = .opposed ↔ Opposed check_17f0adbb0342_31 f :=
  opposed_iff _ _
example : probes check_17f0adbb0342_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第四十一条（节选）　申请房屋预售许可的内容与建设工程规划许可内容不一致的，房地产行政主管部门不得发放商品房预售许可证明。
条件禁止
-/
def check_17f0adbb0342_41 : Clause := .ban "申请房屋预售许可的内容与建设工程规划许可内容不一致的" "房地产行政主管部门" "发放商品房预售许可证明"
theorem rule_17f0adbb0342_41 (f : Key → Fact) :
    evaluate check_17f0adbb0342_41 f = .opposed ↔ Opposed check_17f0adbb0342_41 f :=
  opposed_iff _ _
example : probes check_17f0adbb0342_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第四十二条（节选）　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设的，建设单位或者个人应当申请办理乡村建设规划许可证。
条件义务
-/
def check_17f0adbb0342_42 : Clause := .duty "在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设的" "建设单位或者个人" "申请办理乡村建设规划许可证"
theorem rule_17f0adbb0342_42 (f : Key → Fact) :
    evaluate check_17f0adbb0342_42 f = .opposed ↔ Opposed check_17f0adbb0342_42 f :=
  opposed_iff _ _
example : probes check_17f0adbb0342_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第四十九条（节选）　镇、乡人民政府应当定期向本级人民代表大会报告城乡规划的实施情况，并接受监督。
并列义务
-/
def check_17f0adbb0342_49 : Clause := .both "镇、乡人民政府" "定期向本级人民代表大会报告城乡规划的实施情况" "接受监督"
theorem rule_17f0adbb0342_49 (f : Key → Fact) :
    evaluate check_17f0adbb0342_49 f = .opposed ↔ Opposed check_17f0adbb0342_49 f :=
  opposed_iff _ _
example : probes check_17f0adbb0342_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第二十六条（节选）　任何单位和个人发现水质受到污染的，应当及时向市、县（市）人民政府城市供水行政主管部门、卫生健康部门或者城市供水单位报告。
条件义务
-/
def check_26073ceee461_26 : Clause := .duty "任何单位和个人发现水质受到污染的" "" "及时向市、县（市）人民政府城市供水行政主管部门、卫生健康部门或者城市供水单位报告"
theorem rule_26073ceee461_26 (f : Key → Fact) :
    evaluate check_26073ceee461_26 f = .opposed ↔ Opposed check_26073ceee461_26 f :=
  opposed_iff _ _
example : probes check_26073ceee461_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第四十七条（节选）　当事人拒绝签名、盖章或者不在现场的，执法人员应当写明情况或者由有关基层组织、所在单位的代表、无利害关系的见证人签名或者盖章。
条件义务
-/
def check_c30e87c6a164_47 : Clause := .duty "当事人拒绝签名、盖章或者不在现场的" "执法人员" "写明情况或者由有关基层组织、所在单位的代表、无利害关系的见证人签名或者盖章"
theorem rule_c30e87c6a164_47 (f : Key → Fact) :
    evaluate check_c30e87c6a164_47 f = .opposed ↔ Opposed check_c30e87c6a164_47 f :=
  opposed_iff _ _
example : probes check_c30e87c6a164_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第五十条（节选）　拒绝、阻挠有关行政主管部门监督检查的，有关行政主管部门应当依法查处。
条件义务
-/
def check_c30e87c6a164_50 : Clause := .duty "拒绝、阻挠有关行政主管部门监督检查的" "有关行政主管部门" "依法查处"
theorem rule_c30e87c6a164_50 (f : Key → Fact) :
    evaluate check_c30e87c6a164_50 f = .opposed ↔ Opposed check_c30e87c6a164_50 f :=
  opposed_iff _ _
example : probes check_c30e87c6a164_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第十八条（节选）　城市高架道路、轨道交通等市政公用设施具备垂直绿化条件的，应当实施垂直绿化。
条件义务
-/
def check_b01603cd0151_18 : Clause := .duty "城市高架道路、轨道交通等市政公用设施具备垂直绿化条件的" "" "实施垂直绿化"
theorem rule_b01603cd0151_18 (f : Key → Fact) :
    evaluate check_b01603cd0151_18 f = .opposed ↔ Opposed check_b01603cd0151_18 f :=
  opposed_iff _ _
example : probes check_b01603cd0151_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第二十条（节选）　用地单位应当按照要求落实处置、保护措施，并接受绿化行政主管部门的监督。
并列义务
-/
def check_b01603cd0151_20 : Clause := .both "用地单位" "按照要求落实处置、保护措施" "接受绿化行政主管部门的监督"
theorem rule_b01603cd0151_20 (f : Key → Fact) :
    evaluate check_b01603cd0151_20 f = .opposed ↔ Opposed check_b01603cd0151_20 f :=
  opposed_iff _ _
example : probes check_b01603cd0151_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第十九条（节选）　新建房屋安装不符合国家标准的节水型卫生洁具和配件的，不得交付使用。
条件禁止
-/
def check_218386b4a27e_19 : Clause := .ban "新建房屋安装不符合国家标准的节水型卫生洁具和配件的" "" "交付使用"
theorem rule_218386b4a27e_19 (f : Key → Fact) :
    evaluate check_218386b4a27e_19 f = .opposed ↔ Opposed check_218386b4a27e_19 f :=
  opposed_iff _ _
example : probes check_218386b4a27e_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第十六条（节选）　与城市轨道交通站点连通的建筑物、构筑物产权发生变更的，不得影响城市轨道交通的正常运营。
条件禁止
-/
def check_e1d4b77b5a38_16 : Clause := .ban "与城市轨道交通站点连通的建筑物、构筑物产权发生变更的" "" "影响城市轨道交通的正常运营"
theorem rule_e1d4b77b5a38_16 (f : Key → Fact) :
    evaluate check_e1d4b77b5a38_16 f = .opposed ↔ Opposed check_e1d4b77b5a38_16 f :=
  opposed_iff _ _
example : probes check_e1d4b77b5a38_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第四十一条（节选）　沿线建筑物、构筑物、植物可能妨碍行车瞭望或者侵入线路限界的，责任人应当及时采取措施消除影响。
条件义务
-/
def check_e1d4b77b5a38_41 : Clause := .duty "沿线建筑物、构筑物、植物可能妨碍行车瞭望或者侵入线路限界的" "责任人" "及时采取措施消除影响"
theorem rule_e1d4b77b5a38_41 (f : Key → Fact) :
    evaluate check_e1d4b77b5a38_41 f = .opposed ↔ Opposed check_e1d4b77b5a38_41 f :=
  opposed_iff _ _
example : probes check_e1d4b77b5a38_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第四十八条（节选）　市城乡建设、交通运输行政主管部门应当分别制定本市城市轨道交通建设、运营突发事件专项应急预案，并定期组织开展应急演练。
并列义务
-/
def check_e1d4b77b5a38_48 : Clause := .both "市城乡建设、交通运输行政主管部门" "分别制定本市城市轨道交通建设、运营突发事件专项应急预案" "定期组织开展应急演练"
theorem rule_e1d4b77b5a38_48 (f : Key → Fact) :
    evaluate check_e1d4b77b5a38_48 f = .opposed ↔ Opposed check_e1d4b77b5a38_48 f :=
  opposed_iff _ _
example : probes check_e1d4b77b5a38_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第十一条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_ee7cbd50941c_11 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_ee7cbd50941c_11 (f : Key → Fact) :
    evaluate check_ee7cbd50941c_11 f = .opposed ↔ Opposed check_ee7cbd50941c_11 f :=
  opposed_iff _ _
example : probes check_ee7cbd50941c_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第十三条（节选）　暂缓建设的，应当按照规划要求预建管道或者预留地下管线位置。
条件义务
-/
def check_ee7cbd50941c_13 : Clause := .duty "暂缓建设的" "" "按照规划要求预建管道或者预留地下管线位置"
theorem rule_ee7cbd50941c_13 (f : Key → Fact) :
    evaluate check_ee7cbd50941c_13 f = .opposed ↔ Opposed check_ee7cbd50941c_13 f :=
  opposed_iff _ _
example : probes check_ee7cbd50941c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第二十八条（节选）　不符合有关标准和规范的，不得投入使用。
条件禁止
-/
def check_ee7cbd50941c_28 : Clause := .ban "不符合有关标准和规范的" "" "投入使用"
theorem rule_ee7cbd50941c_28 (f : Key → Fact) :
    evaluate check_ee7cbd50941c_28 f = .opposed ↔ Opposed check_ee7cbd50941c_28 f :=
  opposed_iff _ _
example : probes check_ee7cbd50941c_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第三十二条（节选）　用户需要变更名称、使用地址、供热负荷、用热性质以及需要停止用热的，应当与供热企业办理相关变更手续。
条件义务
-/
def check_ee7cbd50941c_32 : Clause := .duty "用户需要变更名称、使用地址、供热负荷、用热性质以及需要停止用热的" "" "与供热企业办理相关变更手续"
theorem rule_ee7cbd50941c_32 (f : Key → Fact) :
    evaluate check_ee7cbd50941c_32 f = .opposed ↔ Opposed check_ee7cbd50941c_32 f :=
  opposed_iff _ _
example : probes check_ee7cbd50941c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第十七条（节选）　需要在基本农田保护区内建设小型提水、引水和蓄水设施的，应当以使用劣质地和改造现有水利设施为主。
条件义务
-/
def check_3f953737490f_17 : Clause := .duty "需要在基本农田保护区内建设小型提水、引水和蓄水设施的" "" "以使用劣质地和改造现有水利设施为主"
theorem rule_3f953737490f_17 (f : Key → Fact) :
    evaluate check_3f953737490f_17 f = .opposed ↔ Opposed check_3f953737490f_17 f :=
  opposed_iff _ _
example : probes check_3f953737490f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第十六条（节选）　运输、装卸、贮存能够散发有毒有害气体或者粉尘物质的，应当采取密闭措施或者其他防护措施。
条件义务
-/
def check_efcd18cdaea5_16 : Clause := .duty "运输、装卸、贮存能够散发有毒有害气体或者粉尘物质的" "" "采取密闭措施或者其他防护措施"
theorem rule_efcd18cdaea5_16 (f : Key → Fact) :
    evaluate check_efcd18cdaea5_16 f = .opposed ↔ Opposed check_efcd18cdaea5_16 f :=
  opposed_iff _ _
example : probes check_efcd18cdaea5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第二十一条（节选）　在用机动车不符合制造当时的在用机动车污染物排放标准的，不得上路行驶。
条件禁止
-/
def check_efcd18cdaea5_21 : Clause := .ban "在用机动车不符合制造当时的在用机动车污染物排放标准的" "" "上路行驶"
theorem rule_efcd18cdaea5_21 (f : Key → Fact) :
    evaluate check_efcd18cdaea5_21 f = .opposed ↔ Opposed check_efcd18cdaea5_21 f :=
  opposed_iff _ _
example : probes check_efcd18cdaea5_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第十七条（节选）　现有详细规划未明确或者不能满足有关居家养老服务设施标准的，应当按照标准将居家养老服务设施作为规划条件纳入土地出让合同。
条件义务
-/
def check_de787ca0874e_17 : Clause := .duty "现有详细规划未明确或者不能满足有关居家养老服务设施标准的" "" "按照标准将居家养老服务设施作为规划条件纳入土地出让合同"
theorem rule_de787ca0874e_17 (f : Key → Fact) :
    evaluate check_de787ca0874e_17 f = .opposed ↔ Opposed check_de787ca0874e_17 f :=
  opposed_iff _ _
example : probes check_de787ca0874e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第三十九条（节选）　宾馆、饭店、餐馆以及机关、院校等单位应当按照规定单独收集、存放本单位产生的厨余垃圾，并交城市生活垃圾收集、运输企业运至规定的城市生活垃圾处理场所。
并列义务
-/
def check_de04d8fbddfd_39 : Clause := .both "宾馆、饭店、餐馆以及机关、院校等单位" "按照规定单独收集、存放本单位产生的厨余垃圾" "交城市生活垃圾收集、运输企业运至规定的城市生活垃圾处理场所"
theorem rule_de04d8fbddfd_39 (f : Key → Fact) :
    evaluate check_de04d8fbddfd_39 f = .opposed ↔ Opposed check_de04d8fbddfd_39 f :=
  opposed_iff _ _
example : probes check_de04d8fbddfd_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第十条（节选）　建设工程毗邻市政设施的，应当按国家规定留出安全间距。
条件义务
-/
def check_bf2c6b460b4e_10 : Clause := .duty "建设工程毗邻市政设施的" "" "按国家规定留出安全间距"
theorem rule_bf2c6b460b4e_10 (f : Key → Fact) :
    evaluate check_bf2c6b460b4e_10 f = .opposed ↔ Opposed check_bf2c6b460b4e_10 f :=
  opposed_iff _ _
example : probes check_bf2c6b460b4e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第十八条（节选）　单位和个人确需对沿街人行道改建的，应当经市政管理部门批准。
条件义务
-/
def check_bf2c6b460b4e_18 : Clause := .duty "单位和个人确需对沿街人行道改建的" "" "经市政管理部门批准"
theorem rule_bf2c6b460b4e_18 (f : Key → Fact) :
    evaluate check_bf2c6b460b4e_18 f = .opposed ↔ Opposed check_bf2c6b460b4e_18 f :=
  opposed_iff _ _
example : probes check_bf2c6b460b4e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第二十二条（节选）　产权单位应当做好管理维护工作，并根据城市规划调整和道路建设、维护的要求及时迁移、清除相关设施。
并列义务
-/
def check_bf2c6b460b4e_22 : Clause := .both "产权单位" "做好管理维护工作" "根据城市规划调整和道路建设、维护的要求及时迁移、清除相关设施"
theorem rule_bf2c6b460b4e_22 (f : Key → Fact) :
    evaluate check_bf2c6b460b4e_22 f = .opposed ↔ Opposed check_bf2c6b460b4e_22 f :=
  opposed_iff _ _
example : probes check_bf2c6b460b4e_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第三十四条（节选）　因建设工程施工或其他原因需要使用城市排水设施临时排水的，应当办理临时排水许可证。
条件义务
-/
def check_bf2c6b460b4e_34 : Clause := .duty "因建设工程施工或其他原因需要使用城市排水设施临时排水的" "" "办理临时排水许可证"
theorem rule_bf2c6b460b4e_34 (f : Key → Fact) :
    evaluate check_bf2c6b460b4e_34 f = .opposed ↔ Opposed check_bf2c6b460b4e_34 f :=
  opposed_iff _ _
example : probes check_bf2c6b460b4e_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第五条（节选）　国家、省有关部门对专业技术职位有特殊要求的，应当在相近职位间进行转任。
条件义务
-/
def check_0f53aeecd945_5 : Clause := .duty "国家、省有关部门对专业技术职位有特殊要求的" "" "在相近职位间进行转任"
theorem rule_0f53aeecd945_5 (f : Key → Fact) :
    evaluate check_0f53aeecd945_5 f = .opposed ↔ Opposed check_0f53aeecd945_5 f :=
  opposed_iff _ _
example : probes check_0f53aeecd945_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第十八条（节选）　按照规定需要离任审计的，应当进行审计。
条件义务
-/
def check_0f53aeecd945_18 : Clause := .duty "按照规定需要离任审计的" "" "进行审计"
theorem rule_0f53aeecd945_18 (f : Key → Fact) :
    evaluate check_0f53aeecd945_18 f = .opposed ↔ Opposed check_0f53aeecd945_18 f :=
  opposed_iff _ _
example : probes check_0f53aeecd945_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第二十条（节选）　确因工作需要进行部门内转任或者系统内转任的，应当报市公务员主管部门批准。
条件义务
-/
def check_0f53aeecd945_20 : Clause := .duty "确因工作需要进行部门内转任或者系统内转任的" "" "报市公务员主管部门批准"
theorem rule_0f53aeecd945_20 (f : Key → Fact) :
    evaluate check_0f53aeecd945_20 f = .opposed ↔ Opposed check_0f53aeecd945_20 f :=
  opposed_iff _ _
example : probes check_0f53aeecd945_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第九条（节选）　因抢险、救灾需要处理建筑垃圾的，应当在险情、灾情消除后及时书面报告城市管理主管部门。
条件义务
-/
def check_5a8f058c4f93_9 : Clause := .duty "因抢险、救灾需要处理建筑垃圾的" "" "在险情、灾情消除后及时书面报告城市管理主管部门"
theorem rule_5a8f058c4f93_9 (f : Key → Fact) :
    evaluate check_5a8f058c4f93_9 f = .opposed ↔ Opposed check_5a8f058c4f93_9 f :=
  opposed_iff _ _
example : probes check_5a8f058c4f93_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第十二条（节选）　因施工回填或者现场利用等需要在施工现场临时贮存建筑垃圾的，工程施工单位应当在工程竣工验收前及时处理。
条件义务
-/
def check_5a8f058c4f93_12 : Clause := .duty "因施工回填或者现场利用等需要在施工现场临时贮存建筑垃圾的" "工程施工单位" "在工程竣工验收前及时处理"
theorem rule_5a8f058c4f93_12 (f : Key → Fact) :
    evaluate check_5a8f058c4f93_12 f = .opposed ↔ Opposed check_5a8f058c4f93_12 f :=
  opposed_iff _ _
example : probes check_5a8f058c4f93_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第二十六条（节选）　城市管理主管部门应当在核实后注销建筑垃圾处置核准，并予以公示。
并列义务
-/
def check_5a8f058c4f93_26 : Clause := .both "城市管理主管部门" "在核实后注销建筑垃圾处置核准" "予以公示"
theorem rule_5a8f058c4f93_26 (f : Key → Fact) :
    evaluate check_5a8f058c4f93_26 f = .opposed ↔ Opposed check_5a8f058c4f93_26 f :=
  opposed_iff _ _
example : probes check_5a8f058c4f93_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第二十五条（节选）　公民参加慈善公益活动成绩突出的，应当按照有关规定给予表彰。
条件义务
-/
def check_78a127bf9176_25 : Clause := .duty "公民参加慈善公益活动成绩突出的" "" "按照有关规定给予表彰"
theorem rule_78a127bf9176_25 (f : Key → Fact) :
    evaluate check_78a127bf9176_25 f = .opposed ↔ Opposed check_78a127bf9176_25 f :=
  opposed_iff _ _
example : probes check_78a127bf9176_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第三十条（节选）　博物馆、纪念馆及其他文物收藏单位应当开展各类社会教育和服务活动，并向社会公告服务项目和开放时间。
并列义务
-/
def check_c88ce677dfa7_30 : Clause := .both "博物馆、纪念馆及其他文物收藏单位" "开展各类社会教育和服务活动" "向社会公告服务项目和开放时间"
theorem rule_c88ce677dfa7_30 (f : Key → Fact) :
    evaluate check_c88ce677dfa7_30 f = .opposed ↔ Opposed check_c88ce677dfa7_30 f :=
  opposed_iff _ _
example : probes check_c88ce677dfa7_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第八条（节选）　申请开展智能网联汽车道路测试、示范应用的，应当按照国家规定向市、县（市）区工业和信息化主管部门提交安全性自我声明、道路测试或者示范应用方案、自动驾驶功能检测报告等材料。
条件义务
-/
def check_58d4255729b2_8 : Clause := .duty "申请开展智能网联汽车道路测试、示范应用的" "" "按照国家规定向市、县（市）区工业和信息化主管部门提交安全性自我声明、道路测试或者示范应用方案、自动驾驶功能检测报告等材料"
theorem rule_58d4255729b2_8 (f : Key → Fact) :
    evaluate check_58d4255729b2_8 f = .opposed ↔ Opposed check_58d4255729b2_8 f :=
  opposed_iff _ _
example : probes check_58d4255729b2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第十二条（节选）　道路测试、示范应用主体需要在同一道路测试、示范应用区域内增加同一型号车辆的，应当按照规定提交必要性说明等材料。
条件义务
-/
def check_58d4255729b2_12 : Clause := .duty "道路测试、示范应用主体需要在同一道路测试、示范应用区域内增加同一型号车辆的" "" "按照规定提交必要性说明等材料"
theorem rule_58d4255729b2_12 (f : Key → Fact) :
    evaluate check_58d4255729b2_12 f = .opposed ↔ Opposed check_58d4255729b2_12 f :=
  opposed_iff _ _
example : probes check_58d4255729b2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第十三条（节选）　道路测试、示范应用主体未按照规定开展有关活动的，市工业和信息化主管部门以及有关行业部门应当责令中止或者终止。
条件义务
-/
def check_58d4255729b2_13 : Clause := .duty "道路测试、示范应用主体未按照规定开展有关活动的" "市工业和信息化主管部门以及有关行业部门" "责令中止或者终止"
theorem rule_58d4255729b2_13 (f : Key → Fact) :
    evaluate check_58d4255729b2_13 f = .opposed ↔ Opposed check_58d4255729b2_13 f :=
  opposed_iff _ _
example : probes check_58d4255729b2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第二十三条（节选）　车路协同基础设施纳入新建、改建、扩建道路建设工程的，应当与道路主体工程同步设计、同步建设、同步投入使用。
条件义务
-/
def check_58d4255729b2_23 : Clause := .duty "车路协同基础设施纳入新建、改建、扩建道路建设工程的" "" "与道路主体工程同步设计、同步建设、同步投入使用"
theorem rule_58d4255729b2_23 (f : Key → Fact) :
    evaluate check_58d4255729b2_23 f = .opposed ↔ Opposed check_58d4255729b2_23 f :=
  opposed_iff _ _
example : probes check_58d4255729b2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第十一条（节选）　未按照规划要求建设机动车停车位、配建充电设施或者预留安装条件的，建设单位不得组织竣工验收。
条件禁止
-/
def check_f48c7f0b6012_11 : Clause := .ban "未按照规划要求建设机动车停车位、配建充电设施或者预留安装条件的" "建设单位" "组织竣工验收"
theorem rule_f48c7f0b6012_11 (f : Key → Fact) :
    evaluate check_f48c7f0b6012_11 f = .opposed ↔ Opposed check_f48c7f0b6012_11 f :=
  opposed_iff _ _
example : probes check_f48c7f0b6012_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第十条（节选）　因搭建违法建筑给当事人造成损失的，搭建单位或个人应当承担赔偿责任。
条件义务
-/
def check_5f508ca6ec35_10 : Clause := .duty "因搭建违法建筑给当事人造成损失的" "搭建单位或个人" "承担赔偿责任"
theorem rule_5f508ca6ec35_10 (f : Key → Fact) :
    evaluate check_5f508ca6ec35_10 f = .opposed ↔ Opposed check_5f508ca6ec35_10 f :=
  opposed_iff _ _
example : probes check_5f508ca6ec35_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第十三条（节选）　因占用农灌水源、排灌设施以及水工程管理范围内其他自然资源造成经济损失的，占用单位和个人应当依法补偿。
条件义务
-/
def check_5f508ca6ec35_13 : Clause := .duty "因占用农灌水源、排灌设施以及水工程管理范围内其他自然资源造成经济损失的" "占用单位和个人" "依法补偿"
theorem rule_5f508ca6ec35_13 (f : Key → Fact) :
    evaluate check_5f508ca6ec35_13 f = .opposed ↔ Opposed check_5f508ca6ec35_13 f :=
  opposed_iff _ _
example : probes check_5f508ca6ec35_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第二十三条（节选）　未依法办理规划环境影响评价审批手续或者环境基础设施建设不符合规划环境影响评价要求的，市、县（市）区生态环境主管部门不得审批园区内的建设项目环境影响评价文件。
条件禁止
-/
def check_9dc5c5065217_23 : Clause := .ban "未依法办理规划环境影响评价审批手续或者环境基础设施建设不符合规划环境影响评价要求的" "市、县（市）区生态环境主管部门" "审批园区内的建设项目环境影响评价文件"
theorem rule_9dc5c5065217_23 (f : Key → Fact) :
    evaluate check_9dc5c5065217_23 f = .opposed ↔ Opposed check_9dc5c5065217_23 f :=
  opposed_iff _ _
example : probes check_9dc5c5065217_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第二十四条（节选）　开发区和各类工业园区污水不能接入城镇污水集中处理设施的，应当配套建设园区污水集中处理设施。
条件义务
-/
def check_9dc5c5065217_24 : Clause := .duty "开发区和各类工业园区污水不能接入城镇污水集中处理设施的" "" "配套建设园区污水集中处理设施"
theorem rule_9dc5c5065217_24 (f : Key → Fact) :
    evaluate check_9dc5c5065217_24 f = .opposed ↔ Opposed check_9dc5c5065217_24 f :=
  opposed_iff _ _
example : probes check_9dc5c5065217_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第三十五条（节选）　房屋所有人或者使用人改变房屋使用性质需要变更排水状况的，应当向城镇排水主管部门申请办理排水变更手续并按规定同步改造排水设施。
条件义务
-/
def check_9dc5c5065217_35 : Clause := .duty "房屋所有人或者使用人改变房屋使用性质需要变更排水状况的" "" "向城镇排水主管部门申请办理排水变更手续并按规定同步改造排水设施"
theorem rule_9dc5c5065217_35 (f : Key → Fact) :
    evaluate check_9dc5c5065217_35 f = .opposed ↔ Opposed check_9dc5c5065217_35 f :=
  opposed_iff _ _
example : probes check_9dc5c5065217_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第三十六条（节选）　自备水源使用者向城镇污水集中处理设施排放污水的，应当缴纳污水处理费。
条件义务
-/
def check_9dc5c5065217_36 : Clause := .duty "自备水源使用者向城镇污水集中处理设施排放污水的" "" "缴纳污水处理费"
theorem rule_9dc5c5065217_36 (f : Key → Fact) :
    evaluate check_9dc5c5065217_36 f = .opposed ↔ Opposed check_9dc5c5065217_36 f :=
  opposed_iff _ _
example : probes check_9dc5c5065217_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第六条（节选）　市、县（市）区人民政府应当加强水利基础设施建设，并将其纳入本级国民经济和社会发展规划。
并列义务
-/
def check_c6737056e579_6 : Clause := .both "市、县（市）区人民政府" "加强水利基础设施建设" "将其纳入本级国民经济和社会发展规划"
theorem rule_c6737056e579_6 (f : Key → Fact) :
    evaluate check_c6737056e579_6 f = .opposed ↔ Opposed check_c6737056e579_6 f :=
  opposed_iff _ _
example : probes check_c6737056e579_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第十九条（节选）　取水许可证有效期届满需要延续的，取水单位或个人应当在期限届满四十五日前向原审批机关提出延续申请。
条件义务
-/
def check_c6737056e579_19 : Clause := .duty "取水许可证有效期届满需要延续的" "取水单位或个人" "在期限届满四十五日前向原审批机关提出延续申请"
theorem rule_c6737056e579_19 (f : Key → Fact) :
    evaluate check_c6737056e579_19 f = .opposed ↔ Opposed check_c6737056e579_19 f :=
  opposed_iff _ _
example : probes check_c6737056e579_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第二十二条（节选）　确需拆除、更换的，应当经水行政主管部门确认。
条件义务
-/
def check_c6737056e579_22 : Clause := .duty "确需拆除、更换的" "" "经水行政主管部门确认"
theorem rule_c6737056e579_22 (f : Key → Fact) :
    evaluate check_c6737056e579_22 f = .opposed ↔ Opposed check_c6737056e579_22 f :=
  opposed_iff _ _
example : probes check_c6737056e579_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第三十一条（节选）　已建项目未配套建设节水设施的，应当在市、县（市）区水行政主管部门或者建设行政部门规定的期限内进行节水设施的配套建设。
条件义务
-/
def check_c6737056e579_31 : Clause := .duty "已建项目未配套建设节水设施的" "" "在市、县（市）区水行政主管部门或者建设行政部门规定的期限内进行节水设施的配套建设"
theorem rule_c6737056e579_31 (f : Key → Fact) :
    evaluate check_c6737056e579_31 f = .opposed ↔ Opposed check_c6737056e579_31 f :=
  opposed_iff _ _
example : probes check_c6737056e579_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第十二条（节选）　河道整治涉及水源地、排污口、自然保护地、湿地、港口、航道、渔业等管理活动的，应当征求生态环境、城乡建设、林业、交通运输、农业农村等有关部门的意见。
条件义务
-/
def check_537a7c9d3a5a_12 : Clause := .duty "河道整治涉及水源地、排污口、自然保护地、湿地、港口、航道、渔业等管理活动的" "" "征求生态环境、城乡建设、林业、交通运输、农业农村等有关部门的意见"
theorem rule_537a7c9d3a5a_12 (f : Key → Fact) :
    evaluate check_537a7c9d3a5a_12 f = .opposed ↔ Opposed check_537a7c9d3a5a_12 f :=
  opposed_iff _ _
example : probes check_537a7c9d3a5a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第十五条（节选）　因工程建设设置施工围堰或者临时设置阻水设施的，应当及时清理现场并恢复河道原状。
条件义务
-/
def check_537a7c9d3a5a_15 : Clause := .duty "因工程建设设置施工围堰或者临时设置阻水设施的" "" "及时清理现场并恢复河道原状"
theorem rule_537a7c9d3a5a_15 (f : Key → Fact) :
    evaluate check_537a7c9d3a5a_15 f = .opposed ↔ Opposed check_537a7c9d3a5a_15 f :=
  opposed_iff _ _
example : probes check_537a7c9d3a5a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第二十条（节选）　确需围垦的，应当依法报经省人民政府批准。
条件义务
-/
def check_537a7c9d3a5a_20 : Clause := .duty "确需围垦的" "" "依法报经省人民政府批准"
theorem rule_537a7c9d3a5a_20 (f : Key → Fact) :
    evaluate check_537a7c9d3a5a_20 f = .opposed ↔ Opposed check_537a7c9d3a5a_20 f :=
  opposed_iff _ _
example : probes check_537a7c9d3a5a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第二十三条（节选）　自建排水设施未实行雨水、污水分流的，排水单位应当按照城镇排水部门规定的期限和要求进行分流改造。
条件义务
-/
def check_537a7c9d3a5a_23 : Clause := .duty "自建排水设施未实行雨水、污水分流的" "排水单位" "按照城镇排水部门规定的期限和要求进行分流改造"
theorem rule_537a7c9d3a5a_23 (f : Key → Fact) :
    evaluate check_537a7c9d3a5a_23 f = .opposed ↔ Opposed check_537a7c9d3a5a_23 f :=
  opposed_iff _ _
example : probes check_537a7c9d3a5a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第十三条（节选）　对依法取得许可但不再具备消防安全条件的，应当依法予以处理。
条件义务
-/
def check_d236f17a97c9_13 : Clause := .duty "对依法取得许可但不再具备消防安全条件的" "" "依法予以处理"
theorem rule_d236f17a97c9_13 (f : Key → Fact) :
    evaluate check_d236f17a97c9_13 f = .opposed ↔ Opposed check_d236f17a97c9_13 f :=
  opposed_iff _ _
example : probes check_d236f17a97c9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第二十一条（节选）　市、县（市）、乡镇人民政府应当编制消防规划，并纳入国土空间规划。
并列义务
-/
def check_d236f17a97c9_21 : Clause := .both "市、县（市）、乡镇人民政府" "编制消防规划" "纳入国土空间规划"
theorem rule_d236f17a97c9_21 (f : Key → Fact) :
    evaluate check_d236f17a97c9_21 f = .opposed ↔ Opposed check_d236f17a97c9_21 f :=
  opposed_iff _ _
example : probes check_d236f17a97c9_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第三十六条（节选）　单位承租房屋作为集体宿舍的，应当按照规定履行消防安全管理职责。
条件义务
-/
def check_d236f17a97c9_36 : Clause := .duty "单位承租房屋作为集体宿舍的" "" "按照规定履行消防安全管理职责"
theorem rule_d236f17a97c9_36 (f : Key → Fact) :
    evaluate check_d236f17a97c9_36 f = .opposed ↔ Opposed check_d236f17a97c9_36 f :=
  opposed_iff _ _
example : probes check_d236f17a97c9_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第十一条（节选）　老旧小区、餐饮场所尚未安装燃气管道的，应当逐步安装并使用管道燃气。
条件义务
-/
def check_4025f028eb97_11 : Clause := .duty "老旧小区、餐饮场所尚未安装燃气管道的" "" "逐步安装并使用管道燃气"
theorem rule_4025f028eb97_11 (f : Key → Fact) :
    evaluate check_4025f028eb97_11 f = .opposed ↔ Opposed check_4025f028eb97_11 f :=
  opposed_iff _ _
example : probes check_4025f028eb97_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第十七条（节选）　燃气经营企业、瓶装液化石油气供应站、车船用加气站从事气瓶充装活动的，应当依法取得气瓶充装许可证。
条件义务
-/
def check_4025f028eb97_17 : Clause := .duty "燃气经营企业、瓶装液化石油气供应站、车船用加气站从事气瓶充装活动的" "" "依法取得气瓶充装许可证"
theorem rule_4025f028eb97_17 (f : Key → Fact) :
    evaluate check_4025f028eb97_17 f = .opposed ↔ Opposed check_4025f028eb97_17 f :=
  opposed_iff _ _
example : probes check_4025f028eb97_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第二十四条（节选）　非居民用户购买瓶装液化石油气的，应当向瓶装液化石油气经营企业提供加载统一社会信用代码的法人登记证书复印件以及经办人身份证件。
条件义务
-/
def check_4025f028eb97_24 : Clause := .duty "非居民用户购买瓶装液化石油气的" "" "向瓶装液化石油气经营企业提供加载统一社会信用代码的法人登记证书复印件以及经办人身份证件"
theorem rule_4025f028eb97_24 (f : Key → Fact) :
    evaluate check_4025f028eb97_24 f = .opposed ↔ Opposed check_4025f028eb97_24 f :=
  opposed_iff _ _
example : probes check_4025f028eb97_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第三十四条（节选）　燃气经营企业应当制定本单位燃气安全事故应急预案，并定期组织演练。
并列义务
-/
def check_4025f028eb97_34 : Clause := .both "燃气经营企业" "制定本单位燃气安全事故应急预案" "定期组织演练"
theorem rule_4025f028eb97_34 (f : Key → Fact) :
    evaluate check_4025f028eb97_34 f = .opposed ↔ Opposed check_4025f028eb97_34 f :=
  opposed_iff _ _
example : probes check_4025f028eb97_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第九条（节选）　确需对规划的内容进行调整或变更的，应当按原审批程序报批。
条件义务
-/
def check_f0ff3d26269a_9 : Clause := .duty "确需对规划的内容进行调整或变更的" "" "按原审批程序报批"
theorem rule_f0ff3d26269a_9 (f : Key → Fact) :
    evaluate check_f0ff3d26269a_9 f = .opposed ↔ Opposed check_f0ff3d26269a_9 f :=
  opposed_iff _ _
example : probes check_f0ff3d26269a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第十四条（节选）　已有的生活垃圾设施不符合生活垃圾分类要求的，应当予以改造。
条件义务
-/
def check_e29b95f24a95_14 : Clause := .duty "已有的生活垃圾设施不符合生活垃圾分类要求的" "" "予以改造"
theorem rule_e29b95f24a95_14 (f : Key → Fact) :
    evaluate check_e29b95f24a95_14 f = .opposed ↔ Opposed check_e29b95f24a95_14 f :=
  opposed_iff _ _
example : probes check_e29b95f24a95_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第十五条（节选）　符合条件的，市、县（市）区人民政府应当予以支持。
条件义务
-/
def check_9f4cb42d018c_15 : Clause := .duty "符合条件的" "市、县（市）区人民政府" "予以支持"
theorem rule_9f4cb42d018c_15 (f : Key → Fact) :
    evaluate check_9f4cb42d018c_15 f = .opposed ↔ Opposed check_9f4cb42d018c_15 f :=
  opposed_iff _ _
example : probes check_9f4cb42d018c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第九条（节选）　市、县（市）区人民政府规划主管部门应当将绿色建筑发展规划的相关要求纳入控制性详细规划，并在建设用地规划设计条件中明确绿色建筑等级和技术指标。
并列义务
-/
def check_70211215ceab_9 : Clause := .both "市、县（市）区人民政府规划主管部门" "将绿色建筑发展规划的相关要求纳入控制性详细规划" "在建设用地规划设计条件中明确绿色建筑等级和技术指标"
theorem rule_70211215ceab_9 (f : Key → Fact) :
    evaluate check_70211215ceab_9 f = .opposed ↔ Opposed check_70211215ceab_9 f :=
  opposed_iff _ _
example : probes check_70211215ceab_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第八条（节选）　未依法登记的，不得上道路行驶。
条件禁止
-/
def check_c8b59d605363_8 : Clause := .ban "未依法登记的" "" "上道路行驶"
theorem rule_c8b59d605363_8 (f : Key → Fact) :
    evaluate check_c8b59d605363_8 f = .opposed ↔ Opposed check_c8b59d605363_8 f :=
  opposed_iff _ _
example : probes check_c8b59d605363_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第十八条（节选）　交通安全设施未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_c8b59d605363_18 : Clause := .ban "交通安全设施未经验收或者验收不合格的" "" "投入使用"
theorem rule_c8b59d605363_18 (f : Key → Fact) :
    evaluate check_c8b59d605363_18 f = .opposed ↔ Opposed check_c8b59d605363_18 f :=
  opposed_iff _ _
example : probes check_c8b59d605363_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第二十二条（节选）　需要车辆绕行的，应当在绕行处设置标志。
条件义务
-/
def check_c8b59d605363_22 : Clause := .duty "需要车辆绕行的" "" "在绕行处设置标志"
theorem rule_c8b59d605363_22 (f : Key → Fact) :
    evaluate check_c8b59d605363_22 f = .opposed ↔ Opposed check_c8b59d605363_22 f :=
  opposed_iff _ _
example : probes check_c8b59d605363_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第二十三条（节选）　道路作业单位在高架道路、立交桥、下穿道路等特殊路段进行作业的，应当按照公安机关交通管理部门同意的方案进行作业。
条件义务
-/
def check_c8b59d605363_23 : Clause := .duty "道路作业单位在高架道路、立交桥、下穿道路等特殊路段进行作业的" "" "按照公安机关交通管理部门同意的方案进行作业"
theorem rule_c8b59d605363_23 (f : Key → Fact) :
    evaluate check_c8b59d605363_23 f = .opposed ↔ Opposed check_c8b59d605363_23 f :=
  opposed_iff _ _
example : probes check_c8b59d605363_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第三十五条（节选）　因特殊情况需要临时调整行驶路线、站点的，有关部门应当会同公安机关交通管理部门商定并及时公告。
条件义务
-/
def check_c8b59d605363_35 : Clause := .duty "因特殊情况需要临时调整行驶路线、站点的" "有关部门" "会同公安机关交通管理部门商定并及时公告"
theorem rule_c8b59d605363_35 (f : Key → Fact) :
    evaluate check_c8b59d605363_35 f = .opposed ↔ Opposed check_c8b59d605363_35 f :=
  opposed_iff _ _
example : probes check_c8b59d605363_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第四十三条（节选）　道路交通事故当事人无正当理由不到公安机关交通管理部门接受事故调查的，公安机关交通管理部门应当在道路交通事故认定书中注明。
条件义务
-/
def check_c8b59d605363_43 : Clause := .duty "道路交通事故当事人无正当理由不到公安机关交通管理部门接受事故调查的" "公安机关交通管理部门" "在道路交通事故认定书中注明"
theorem rule_c8b59d605363_43 (f : Key → Fact) :
    evaluate check_c8b59d605363_43 f = .opposed ↔ Opposed check_c8b59d605363_43 f :=
  opposed_iff _ _
example : probes check_c8b59d605363_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第五条（节选）　相关行政主管部门在防震减灾工作中未履行相应监督管理职责的，地震工作主管部门应当向同级人民政府或者上一级地震工作主管部门提出整改意见或者建议。
条件义务
-/
def check_4c977261ece8_5 : Clause := .duty "相关行政主管部门在防震减灾工作中未履行相应监督管理职责的" "地震工作主管部门" "向同级人民政府或者上一级地震工作主管部门提出整改意见或者建议"
theorem rule_4c977261ece8_5 (f : Key → Fact) :
    evaluate check_4c977261ece8_5 f = .opposed ↔ Opposed check_4c977261ece8_5 f :=
  opposed_iff _ _
example : probes check_4c977261ece8_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第十条（节选）　地震监测台网规划需要变更的，应当报原批准机关批准。
条件义务
-/
def check_4c977261ece8_10 : Clause := .duty "地震监测台网规划需要变更的" "" "报原批准机关批准"
theorem rule_4c977261ece8_10 (f : Key → Fact) :
    evaluate check_4c977261ece8_10 f = .opposed ↔ Opposed check_4c977261ece8_10 f :=
  opposed_iff _ _
example : probes check_4c977261ece8_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第二十二条（节选）　已建成的建（构）筑物未设立应急疏散通道的，业主单位应当及时设置。
条件义务
-/
def check_4c977261ece8_22 : Clause := .duty "已建成的建（构）筑物未设立应急疏散通道的" "业主单位" "及时设置"
theorem rule_4c977261ece8_22 (f : Key → Fact) :
    evaluate check_4c977261ece8_22 f = .opposed ↔ Opposed check_4c977261ece8_22 f :=
  opposed_iff _ _
example : probes check_4c977261ece8_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第二十八条（节选）　地震工作主管部门应当指导、督促、协助有关单位做好防震减灾宣传教育和地震应急救援演练等工作，并给予技术咨询、指导和帮助。
并列义务
-/
def check_4c977261ece8_28 : Clause := .both "地震工作主管部门" "指导、督促、协助有关单位做好防震减灾宣传教育和地震应急救援演练等工作" "给予技术咨询、指导和帮助"
theorem rule_4c977261ece8_28 (f : Key → Fact) :
    evaluate check_4c977261ece8_28 f = .opposed ↔ Opposed check_4c977261ece8_28 f :=
  opposed_iff _ _
example : probes check_4c977261ece8_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第三十五条（节选）　造成毁损或者灭失的，应当给予补偿。
条件义务
-/
def check_4c977261ece8_35 : Clause := .duty "造成毁损或者灭失的" "" "给予补偿"
theorem rule_4c977261ece8_35 (f : Key → Fact) :
    evaluate check_4c977261ece8_35 f = .opposed ↔ Opposed check_4c977261ece8_35 f :=
  opposed_iff _ _
example : probes check_4c977261ece8_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第十八条（节选）　未同步配套规划建设的，其所有人或者管理人应当设置非机动车停放场地。
条件义务
-/
def check_a761f4bb454d_18 : Clause := .duty "未同步配套规划建设的" "其所有人或者管理人" "设置非机动车停放场地"
theorem rule_a761f4bb454d_18 (f : Key → Fact) :
    evaluate check_a761f4bb454d_18 f = .opposed ↔ Opposed check_a761f4bb454d_18 f :=
  opposed_iff _ _
example : probes check_a761f4bb454d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
