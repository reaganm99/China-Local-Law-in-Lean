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

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第十五条（节选）　专利权作价入股涉及国有资产的，应当将评估结果报国有资产管理部门备案。
条件义务
-/
def check_459260f1d5f9_15 : Clause := .duty "专利权作价入股涉及国有资产的" "" "将评估结果报国有资产管理部门备案"
theorem rule_459260f1d5f9_15 (f : Key → Fact) :
    evaluate check_459260f1d5f9_15 f = .opposed ↔ Opposed check_459260f1d5f9_15 f :=
  opposed_iff _ _
example : probes check_459260f1d5f9_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第十八条（节选）　对外贸易经营者出口货物涉及新技术和发明创造的，应当就所涉及技术领域检索进口方所在国家或地区的专利文献。
条件义务
-/
def check_459260f1d5f9_18 : Clause := .duty "对外贸易经营者出口货物涉及新技术和发明创造的" "" "就所涉及技术领域检索进口方所在国家或地区的专利文献"
theorem rule_459260f1d5f9_18 (f : Key → Fact) :
    evaluate check_459260f1d5f9_18 f = .opposed ↔ Opposed check_459260f1d5f9_18 f :=
  opposed_iff _ _
example : probes check_459260f1d5f9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第十九条（节选）　专利权入或者专利实施被许可人在其产品、产品包装或者产品说明书上标注专利标记的，应当同时标明专利类别和专利号。
条件义务
-/
def check_459260f1d5f9_19 : Clause := .duty "专利权入或者专利实施被许可人在其产品、产品包装或者产品说明书上标注专利标记的" "" "同时标明专利类别和专利号"
theorem rule_459260f1d5f9_19 (f : Key → Fact) :
    evaluate check_459260f1d5f9_19 f = .opposed ↔ Opposed check_459260f1d5f9_19 f :=
  opposed_iff _ _
example : probes check_459260f1d5f9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第十九条（节选）　市人民政府有关部门意见不一致的，主办单位应当提请市人民政府进行协调。
条件义务
-/
def check_254a9fbecb2d_19 : Clause := .duty "市人民政府有关部门意见不一致的" "主办单位" "提请市人民政府进行协调"
theorem rule_254a9fbecb2d_19 (f : Key → Fact) :
    evaluate check_254a9fbecb2d_19 f = .opposed ↔ Opposed check_254a9fbecb2d_19 f :=
  opposed_iff _ _
example : probes check_254a9fbecb2d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第二十四条（节选）　代表应当填写《人大代表建议、批评和意见办理情况征询意见表》，并及时寄送市人大常委会代表工作机构。
并列义务
-/
def check_254a9fbecb2d_24 : Clause := .both "代表" "填写《人大代表建议、批评和意见办理情况征询意见表》" "及时寄送市人大常委会代表工作机构"
theorem rule_254a9fbecb2d_24 (f : Key → Fact) :
    evaluate check_254a9fbecb2d_24 f = .opposed ↔ Opposed check_254a9fbecb2d_24 f :=
  opposed_iff _ _
example : probes check_254a9fbecb2d_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第十八条（节选）　当事人协商选择向其他人民调解委员会申请调解的，应当征得被申请的人民调解委员会的同意。
条件义务
-/
def check_059b6c9e0ed7_18 : Clause := .duty "当事人协商选择向其他人民调解委员会申请调解的" "" "征得被申请的人民调解委员会的同意"
theorem rule_059b6c9e0ed7_18 (f : Key → Fact) :
    evaluate check_059b6c9e0ed7_18 f = .opposed ↔ Opposed check_059b6c9e0ed7_18 f :=
  opposed_iff _ _
example : probes check_059b6c9e0ed7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第七条（节选）　人力资源和社会保障主管部门应当记录在履行职责过程中获取的工资集体协商的相关企业信用信息，并按照有关规定将其纳入企业信用信息数据库。
并列义务
-/
def check_724d51797d69_7 : Clause := .both "人力资源和社会保障主管部门" "记录在履行职责过程中获取的工资集体协商的相关企业信用信息" "按照有关规定将其纳入企业信用信息数据库"
theorem rule_724d51797d69_7 (f : Key → Fact) :
    evaluate check_724d51797d69_7 f = .opposed ↔ Opposed check_724d51797d69_7 f :=
  opposed_iff _ _
example : probes check_724d51797d69_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第三十六条（节选）　发现问题的，应当以书面形式提交双方首席代表共同研究处理。
条件义务
-/
def check_724d51797d69_36 : Clause := .duty "发现问题的" "" "以书面形式提交双方首席代表共同研究处理"
theorem rule_724d51797d69_36 (f : Key → Fact) :
    evaluate check_724d51797d69_36 f = .opposed ↔ Opposed check_724d51797d69_36 f :=
  opposed_iff _ _
example : probes check_724d51797d69_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第八条（节选）　利用财政性资金或者国有资本设立重大政府投资、重大自主创新、重大技术引进或者出口、重大人才管理和引进等项目涉及技术秘密的，项目主管单位应当组织开展技术秘密分析、评价。
条件义务
-/
def check_5bdcca577067_8 : Clause := .duty "利用财政性资金或者国有资本设立重大政府投资、重大自主创新、重大技术引进或者出口、重大人才管理和引进等项目涉及技术秘密的" "项目主管单位" "组织开展技术秘密分析、评价"
theorem rule_5bdcca577067_8 (f : Key → Fact) :
    evaluate check_5bdcca577067_8 f = .opposed ↔ Opposed check_5bdcca577067_8 f :=
  opposed_iff _ _
example : probes check_5bdcca577067_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第三十八条（节选）　公职人员兼任业主委员会事务工作人员或者担任业主委员会成员的，不得违反规定领取报酬和津贴。
条件禁止
-/
def check_b4d71d310d83_38 : Clause := .ban "公职人员兼任业主委员会事务工作人员或者担任业主委员会成员的" "" "违反规定领取报酬和津贴"
theorem rule_b4d71d310d83_38 (f : Key → Fact) :
    evaluate check_b4d71d310d83_38 f = .opposed ↔ Opposed check_b4d71d310d83_38 f :=
  opposed_iff _ _
example : probes check_b4d71d310d83_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第四十四条（节选）　承接查验发现问题的，建设单位应当及时整改。
条件义务
-/
def check_b4d71d310d83_44 : Clause := .duty "承接查验发现问题的" "建设单位" "及时整改"
theorem rule_b4d71d310d83_44 (f : Key → Fact) :
    evaluate check_b4d71d310d83_44 f = .opposed ↔ Opposed check_b4d71d310d83_44 f :=
  opposed_iff _ _
example : probes check_b4d71d310d83_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第五十四条（节选）　经业主大会决定由业主委员会自行经营管理物业共用部位、共用设施设备的，业主委员会应当每年定期在物业管理区域内公共信息宣传栏等显著位置向全体业主公布收支明细情况。
条件义务
-/
def check_b4d71d310d83_54 : Clause := .duty "经业主大会决定由业主委员会自行经营管理物业共用部位、共用设施设备的" "业主委员会" "每年定期在物业管理区域内公共信息宣传栏等显著位置向全体业主公布收支明细情况"
theorem rule_b4d71d310d83_54 (f : Key → Fact) :
    evaluate check_b4d71d310d83_54 f = .opposed ↔ Opposed check_b4d71d310d83_54 f :=
  opposed_iff _ _
example : probes check_b4d71d310d83_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第六十八条（节选）　业主大会决定自主管理的，应当按照规定设立专用账户并建立健全相关财务管理制度。
条件义务
-/
def check_b4d71d310d83_68 : Clause := .duty "业主大会决定自主管理的" "" "按照规定设立专用账户并建立健全相关财务管理制度"
theorem rule_b4d71d310d83_68 (f : Key → Fact) :
    evaluate check_b4d71d310d83_68 f = .opposed ↔ Opposed check_b4d71d310d83_68 f :=
  opposed_iff _ _
example : probes check_b4d71d310d83_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第七十六条（节选）　发现不符合法律、法规规定的，应当及时督促备案单位纠正。
条件义务
-/
def check_b4d71d310d83_76 : Clause := .duty "发现不符合法律、法规规定的" "" "及时督促备案单位纠正"
theorem rule_b4d71d310d83_76 (f : Key → Fact) :
    evaluate check_b4d71d310d83_76 f = .opposed ↔ Opposed check_b4d71d310d83_76 f :=
  opposed_iff _ _
example : probes check_b4d71d310d83_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第七十八条（节选）　劝阻、制止无效的，应当及时报告并协助有关行政执法部门依法查处。
条件义务
-/
def check_b4d71d310d83_78 : Clause := .duty "劝阻、制止无效的" "" "及时报告并协助有关行政执法部门依法查处"
theorem rule_b4d71d310d83_78 (f : Key → Fact) :
    evaluate check_b4d71d310d83_78 f = .opposed ↔ Opposed check_b4d71d310d83_78 f :=
  opposed_iff _ _
example : probes check_b4d71d310d83_78 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第八十条（节选）　经查验存在质量问题的，应当督促建设单位履行保修责任。
条件义务
-/
def check_b4d71d310d83_80 : Clause := .duty "经查验存在质量问题的" "" "督促建设单位履行保修责任"
theorem rule_b4d71d310d83_80 (f : Key → Fact) :
    evaluate check_b4d71d310d83_80 f = .opposed ↔ Opposed check_b4d71d310d83_80 f :=
  opposed_iff _ _
example : probes check_b4d71d310d83_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第十一条（节选）　生态环境主管部门应当依法对排污申请单位进行审查，并核发排污许可证。
并列义务
-/
def check_9ffaadf3ac04_11 : Clause := .both "生态环境主管部门" "依法对排污申请单位进行审查" "核发排污许可证"
theorem rule_9ffaadf3ac04_11 (f : Key → Fact) :
    evaluate check_9ffaadf3ac04_11 f = .opposed ↔ Opposed check_9ffaadf3ac04_11 f :=
  opposed_iff _ _
example : probes check_9ffaadf3ac04_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第十二条（节选）　新建、扩建、改建的建筑物对水压要求超过公共供水管网服务水压的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_6a34b440c0dd_12 : Clause := .duty "新建、扩建、改建的建筑物对水压要求超过公共供水管网服务水压的" "建设单位" "配套建设二次供水设施"
theorem rule_6a34b440c0dd_12 (f : Key → Fact) :
    evaluate check_6a34b440c0dd_12 f = .opposed ↔ Opposed check_6a34b440c0dd_12 f :=
  opposed_iff _ _
example : probes check_6a34b440c0dd_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_6a34b440c0dd_13 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_6a34b440c0dd_13 (f : Key → Fact) :
    evaluate check_6a34b440c0dd_13 f = .opposed ↔ Opposed check_6a34b440c0dd_13 f :=
  opposed_iff _ _
example : probes check_6a34b440c0dd_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第七条（节选）　确需调整的，应当按照规定的程序办理审批手续。
条件义务
-/
def check_ee8ab006d478_7 : Clause := .duty "确需调整的" "" "按照规定的程序办理审批手续"
theorem rule_ee8ab006d478_7 (f : Key → Fact) :
    evaluate check_ee8ab006d478_7 f = .opposed ↔ Opposed check_ee8ab006d478_7 f :=
  opposed_iff _ _
example : probes check_ee8ab006d478_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第十一条（节选）　市和县（市）、区人民政府应当加强对政府投资的信息化工程项目的统筹规划和监督管理，并积极引导各种社会资金投资建设信息化工程。
并列义务
-/
def check_ee8ab006d478_11 : Clause := .both "市和县（市）、区人民政府" "加强对政府投资的信息化工程项目的统筹规划和监督管理" "积极引导各种社会资金投资建设信息化工程"
theorem rule_ee8ab006d478_11 (f : Key → Fact) :
    evaluate check_ee8ab006d478_11 f = .opposed ↔ Opposed check_ee8ab006d478_11 f :=
  opposed_iff _ _
example : probes check_ee8ab006d478_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第九条（节选）　停车位未达到规定配建指标的，不得批准改变建筑物用途。
条件禁止
-/
def check_26dac7a75827_9 : Clause := .ban "停车位未达到规定配建指标的" "" "批准改变建筑物用途"
theorem rule_26dac7a75827_9 (f : Key → Fact) :
    evaluate check_26dac7a75827_9 f = .opposed ↔ Opposed check_26dac7a75827_9 f :=
  opposed_iff _ _
example : probes check_26dac7a75827_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第三十七条（节选）　机动车驾驶人在道路停车泊位停放车辆的，应当按照规定时间、准停车型和标示的停车方向停放。
条件义务
-/
def check_26dac7a75827_37 : Clause := .duty "机动车驾驶人在道路停车泊位停放车辆的" "" "按照规定时间、准停车型和标示的停车方向停放"
theorem rule_26dac7a75827_37 (f : Key → Fact) :
    evaluate check_26dac7a75827_37 f = .opposed ↔ Opposed check_26dac7a75827_37 f :=
  opposed_iff _ _
example : probes check_26dac7a75827_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文节选
第八条（节选）　市和区县（市）机构编制部门应当会同同级公安、财政等部门编制本级公安机关的辅警用人额度，并且按照有关规定报请批准后实施。
并列义务
-/
def check_8a100655474b_8 : Clause := .both "市和区县（市）机构编制部门" "会同同级公安、财政等部门编制本级公安机关的辅警用人额度" "按照有关规定报请批准后实施"
theorem rule_8a100655474b_8 (f : Key → Fact) :
    evaluate check_8a100655474b_8 f = .opposed ↔ Opposed check_8a100655474b_8 f :=
  opposed_iff _ _
example : probes check_8a100655474b_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文节选
第二十一条（节选）　受理举报和投诉的机关应当及时查处，并按照有关规定将查处结果告知举报人、投诉人。
并列义务
-/
def check_8a100655474b_21 : Clause := .both "受理举报和投诉的机关" "及时查处" "按照有关规定将查处结果告知举报人、投诉人"
theorem rule_8a100655474b_21 (f : Key → Fact) :
    evaluate check_8a100655474b_21 f = .opposed ↔ Opposed check_8a100655474b_21 f :=
  opposed_iff _ _
example : probes check_8a100655474b_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第二十七条（节选）　物业服务企业、其他物业管理单位或者村（居）民委员会获知本区域内有犬只未依法办理准养登记的，应当告知属地公安机关。
条件义务
-/
def check_7b35da58f37a_27 : Clause := .duty "物业服务企业、其他物业管理单位或者村（居）民委员会获知本区域内有犬只未依法办理准养登记的" "" "告知属地公安机关"
theorem rule_7b35da58f37a_27 (f : Key → Fact) :
    evaluate check_7b35da58f37a_27 f = .opposed ↔ Opposed check_7b35da58f37a_27 f :=
  opposed_iff _ _
example : probes check_7b35da58f37a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第三十五条（节选）　能够查明养犬人身份信息的，应当通知养犬人在三日内领回。
条件义务
-/
def check_7b35da58f37a_35 : Clause := .duty "能够查明养犬人身份信息的" "" "通知养犬人在三日内领回"
theorem rule_7b35da58f37a_35 (f : Key → Fact) :
    evaluate check_7b35da58f37a_35 f = .opposed ↔ Opposed check_7b35da58f37a_35 f :=
  opposed_iff _ _
example : probes check_7b35da58f37a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第三十九条（节选）　相关主管部门应当及时查证处理，并将处理结果向投诉人、举报人反馈。
并列义务
-/
def check_7b35da58f37a_39 : Clause := .both "相关主管部门" "及时查证处理" "将处理结果向投诉人、举报人反馈"
theorem rule_7b35da58f37a_39 (f : Key → Fact) :
    evaluate check_7b35da58f37a_39 f = .opposed ↔ Opposed check_7b35da58f37a_39 f :=
  opposed_iff _ _
example : probes check_7b35da58f37a_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第四十一条（节选）　区县（市）人民政府应当将养犬管理工作纳入基层治理管理体系，并建立相应制度。
并列义务
-/
def check_7b35da58f37a_41 : Clause := .both "区县（市）人民政府" "将养犬管理工作纳入基层治理管理体系" "建立相应制度"
theorem rule_7b35da58f37a_41 (f : Key → Fact) :
    evaluate check_7b35da58f37a_41 f = .opposed ↔ Opposed check_7b35da58f37a_41 f :=
  opposed_iff _ _
example : probes check_7b35da58f37a_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第二十一条（节选）　登记前需要临时使用的，应当领取临时牌证。
条件义务
-/
def check_4c123555cc00_21 : Clause := .duty "登记前需要临时使用的" "" "领取临时牌证"
theorem rule_4c123555cc00_21 (f : Key → Fact) :
    evaluate check_4c123555cc00_21 f = .opposed ↔ Opposed check_4c123555cc00_21 f :=
  opposed_iff _ _
example : probes check_4c123555cc00_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第十六条（节选）　聘请物业服务企业作为统一管理人的，物业服务企业应当按照合同约定提供消防安全管理服务。
条件义务
-/
def check_51ede8742c23_16 : Clause := .duty "聘请物业服务企业作为统一管理人的" "物业服务企业" "按照合同约定提供消防安全管理服务"
theorem rule_51ede8742c23_16 (f : Key → Fact) :
    evaluate check_51ede8742c23_16 f = .opposed ↔ Opposed check_51ede8742c23_16 f :=
  opposed_iff _ _
example : probes check_51ede8742c23_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第二十条（节选）　原始设计为厨房、卫生间、阳台、贮藏室、车棚、车库以及其他非居住功能空间的，不得单独出租用于居住。
条件禁止
-/
def check_51ede8742c23_20 : Clause := .ban "原始设计为厨房、卫生间、阳台、贮藏室、车棚、车库以及其他非居住功能空间的" "" "单独出租用于居住"
theorem rule_51ede8742c23_20 (f : Key → Fact) :
    evaluate check_51ede8742c23_20 f = .opposed ↔ Opposed check_51ede8742c23_20 f :=
  opposed_iff _ _
example : probes check_51ede8742c23_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第三十条（节选）　公安机关应当会同消防救援、住房和城乡建设、应急管理等部门制定出租房管理的检查指导清单，并对镇（乡）人民政府、街道办事处开展出租房安全管理工作给予指导、支持。
并列义务
-/
def check_51ede8742c23_30 : Clause := .both "公安机关" "会同消防救援、住房和城乡建设、应急管理等部门制定出租房管理的检查指导清单" "对镇（乡）人民政府、街道办事处开展出租房安全管理工作给予指导、支持"
theorem rule_51ede8742c23_30 (f : Key → Fact) :
    evaluate check_51ede8742c23_30 f = .opposed ↔ Opposed check_51ede8742c23_30 f :=
  opposed_iff _ _
example : probes check_51ede8742c23_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第三十五条（节选）　有关部门发现出租房存在违法搭建、擅自改变房屋结构和规划用途等违法情形的，应当依照城乡规划、房屋使用安全、违法建筑处置等法律、法规处理。
条件义务
-/
def check_51ede8742c23_35 : Clause := .duty "有关部门发现出租房存在违法搭建、擅自改变房屋结构和规划用途等违法情形的" "" "依照城乡规划、房屋使用安全、违法建筑处置等法律、法规处理"
theorem rule_51ede8742c23_35 (f : Key → Fact) :
    evaluate check_51ede8742c23_35 f = .opposed ↔ Opposed check_51ede8742c23_35 f :=
  opposed_iff _ _
example : probes check_51ede8742c23_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第十三条（节选）　原出租汽车经营者需要继续经营的，应当在营运权证有效期届满三十日前向出租汽车管理机构提出继续经营的申请。
条件义务
-/
def check_3235b669d0ec_13 : Clause := .duty "原出租汽车经营者需要继续经营的" "" "在营运权证有效期届满三十日前向出租汽车管理机构提出继续经营的申请"
theorem rule_3235b669d0ec_13 (f : Key → Fact) :
    evaluate check_3235b669d0ec_13 f = .opposed ↔ Opposed check_3235b669d0ec_13 f :=
  opposed_iff _ _
example : probes check_3235b669d0ec_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第八条（节选）　立法建议项目申请列入年度立法计划审议项目的，应当按照规定提交立法可行性报告、地方性法规草案建议稿和相关材料。
条件义务
-/
def check_ff1c158752a9_8 : Clause := .duty "立法建议项目申请列入年度立法计划审议项目的" "" "按照规定提交立法可行性报告、地方性法规草案建议稿和相关材料"
theorem rule_ff1c158752a9_8 (f : Key → Fact) :
    evaluate check_ff1c158752a9_8 f = .opposed ↔ Opposed check_ff1c158752a9_8 f :=
  opposed_iff _ _
example : probes check_ff1c158752a9_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第九条（节选）　省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的，市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_ff1c158752a9_9 : Clause := .duty "省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的" "市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_ff1c158752a9_9 (f : Key → Fact) :
    evaluate check_ff1c158752a9_9 f = .opposed ↔ Opposed check_ff1c158752a9_9 f :=
  opposed_iff _ _
example : probes check_ff1c158752a9_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第十一条（节选）　确有特殊原因不能如期完成年度立法计划任务的，应当及时向主任会议报告。
条件义务
-/
def check_ff1c158752a9_11 : Clause := .duty "确有特殊原因不能如期完成年度立法计划任务的" "" "及时向主任会议报告"
theorem rule_ff1c158752a9_11 (f : Key → Fact) :
    evaluate check_ff1c158752a9_11 f = .opposed ↔ Opposed check_ff1c158752a9_11 f :=
  opposed_iff _ _
example : probes check_ff1c158752a9_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第十七条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_ff1c158752a9_17 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_ff1c158752a9_17 (f : Key → Fact) :
    evaluate check_ff1c158752a9_17 f = .opposed ↔ Opposed check_ff1c158752a9_17 f :=
  opposed_iff _ _
example : probes check_ff1c158752a9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第三十二条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ff1c158752a9_32 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_ff1c158752a9_32 (f : Key → Fact) :
    evaluate check_ff1c158752a9_32 f = .opposed ↔ Opposed check_ff1c158752a9_32 f :=
  opposed_iff _ _
example : probes check_ff1c158752a9_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第四十四条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_ff1c158752a9_44 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_ff1c158752a9_44 (f : Key → Fact) :
    evaluate check_ff1c158752a9_44 f = .opposed ↔ Opposed check_ff1c158752a9_44 f :=
  opposed_iff _ _
example : probes check_ff1c158752a9_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第五十五条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_ff1c158752a9_55 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_ff1c158752a9_55 (f : Key → Fact) :
    evaluate check_ff1c158752a9_55 f = .opposed ↔ Opposed check_ff1c158752a9_55 f :=
  opposed_iff _ _
example : probes check_ff1c158752a9_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第二十六条（节选）　医疗纠纷索赔金额一万元以上（不含一万元）的，已参加医疗责任保险的医疗机构应当及时通知保险机构参与医疗纠纷的协商处理。
条件义务
-/
def check_50d1ce11ad48_26 : Clause := .duty "医疗纠纷索赔金额一万元以上（不含一万元）的" "已参加医疗责任保险的医疗机构" "及时通知保险机构参与医疗纠纷的协商处理"
theorem rule_50d1ce11ad48_26 (f : Key → Fact) :
    evaluate check_50d1ce11ad48_26 f = .opposed ↔ Opposed check_50d1ce11ad48_26 f :=
  opposed_iff _ _
example : probes check_50d1ce11ad48_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第三十三条（节选）　患方对参加医疗责任保险的医疗机构索赔金额一万元以上（不含一万元）的，医疗纠纷人民调解委员会应当通知保险机构参加。
条件义务
-/
def check_50d1ce11ad48_33 : Clause := .duty "患方对参加医疗责任保险的医疗机构索赔金额一万元以上（不含一万元）的" "医疗纠纷人民调解委员会" "通知保险机构参加"
theorem rule_50d1ce11ad48_33 (f : Key → Fact) :
    evaluate check_50d1ce11ad48_33 f = .opposed ↔ Opposed check_50d1ce11ad48_33 f :=
  opposed_iff _ _
example : probes check_50d1ce11ad48_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第三十五条（节选）　医疗纠纷经调解达成协议的，医疗纠纷人民调解委员会应当制作调解协议书。
条件义务
-/
def check_50d1ce11ad48_35 : Clause := .duty "医疗纠纷经调解达成协议的" "医疗纠纷人民调解委员会" "制作调解协议书"
theorem rule_50d1ce11ad48_35 (f : Key → Fact) :
    evaluate check_50d1ce11ad48_35 f = .opposed ↔ Opposed check_50d1ce11ad48_35 f :=
  opposed_iff _ _
example : probes check_50d1ce11ad48_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第十六条（节选）　历史文化街区、名镇、名村保护范围内新建、扩建基础设施以及进行绿化配置的，应当符合国家和省有关标准、规范。
条件义务
-/
def check_584f3ba643b1_16 : Clause := .duty "历史文化街区、名镇、名村保护范围内新建、扩建基础设施以及进行绿化配置的" "" "符合国家和省有关标准、规范"
theorem rule_584f3ba643b1_16 (f : Key → Fact) :
    evaluate check_584f3ba643b1_16 f = .opposed ↔ Opposed check_584f3ba643b1_16 f :=
  opposed_iff _ _
example : probes check_584f3ba643b1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第四十五条（节选）　各级人民政府应当统筹规划历史文化名镇、名村保护性生产经营活动，并依法实施规范管理、指导和服务。
并列义务
-/
def check_584f3ba643b1_45 : Clause := .both "各级人民政府" "统筹规划历史文化名镇、名村保护性生产经营活动" "依法实施规范管理、指导和服务"
theorem rule_584f3ba643b1_45 (f : Key → Fact) :
    evaluate check_584f3ba643b1_45 f = .opposed ↔ Opposed check_584f3ba643b1_45 f :=
  opposed_iff _ _
example : probes check_584f3ba643b1_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第四十九条（节选）　历史建筑保护责任人未按照历史建筑保护协议对历史建筑进行维护和修缮的，所在地历史建筑保护主管部门应当责令其限期履行维护和修缮义务。
条件义务
-/
def check_584f3ba643b1_49 : Clause := .duty "历史建筑保护责任人未按照历史建筑保护协议对历史建筑进行维护和修缮的" "所在地历史建筑保护主管部门" "责令其限期履行维护和修缮义务"
theorem rule_584f3ba643b1_49 (f : Key → Fact) :
    evaluate check_584f3ba643b1_49 f = .opposed ↔ Opposed check_584f3ba643b1_49 f :=
  opposed_iff _ _
example : probes check_584f3ba643b1_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第五十一条（节选）　对历史建筑进行外部修缮装饰、添加设备以及改变历史建筑的结构或者使用性质的，应当经有关部门依法批准。
条件义务
-/
def check_584f3ba643b1_51 : Clause := .duty "对历史建筑进行外部修缮装饰、添加设备以及改变历史建筑的结构或者使用性质的" "" "经有关部门依法批准"
theorem rule_584f3ba643b1_51 (f : Key → Fact) :
    evaluate check_584f3ba643b1_51 f = .opposed ↔ Opposed check_584f3ba643b1_51 f :=
  opposed_iff _ _
example : probes check_584f3ba643b1_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第五十二条（节选）　保护责任人不具备维护和修缮能力的，区（县、市）人民政府应当采取措施进行保护。
条件义务
-/
def check_584f3ba643b1_52 : Clause := .duty "保护责任人不具备维护和修缮能力的" "区（县、市）人民政府" "采取措施进行保护"
theorem rule_584f3ba643b1_52 (f : Key → Fact) :
    evaluate check_584f3ba643b1_52 f = .opposed ↔ Opposed check_584f3ba643b1_52 f :=
  opposed_iff _ _
example : probes check_584f3ba643b1_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第四十六条（节选）　在城镇开发边界外的乡村集体建设用地范围区内使用集体所有土地进行乡镇企业、乡村公共设施、公益事业以及村民住宅建设的，建设单位或者个人应当依法办理乡村建设规划许可。
条件义务
-/
def check_b3a1bd18e58b_46 : Clause := .duty "在城镇开发边界外的乡村集体建设用地范围区内使用集体所有土地进行乡镇企业、乡村公共设施、公益事业以及村民住宅建设的" "建设单位或者个人" "依法办理乡村建设规划许可"
theorem rule_b3a1bd18e58b_46 (f : Key → Fact) :
    evaluate check_b3a1bd18e58b_46 f = .opposed ↔ Opposed check_b3a1bd18e58b_46 f :=
  opposed_iff _ _
example : probes check_b3a1bd18e58b_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第五十一条（节选）　确需变更许可内容的，应当经原审批机关批准。
条件义务
-/
def check_b3a1bd18e58b_51 : Clause := .duty "确需变更许可内容的" "" "经原审批机关批准"
theorem rule_b3a1bd18e58b_51 (f : Key → Fact) :
    evaluate check_b3a1bd18e58b_51 f = .opposed ↔ Opposed check_b3a1bd18e58b_51 f :=
  opposed_iff _ _
example : probes check_b3a1bd18e58b_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第五十五条（节选）　确需改变房屋用途的，应当依照有关法律、法规的规定执行。
条件义务
-/
def check_b3a1bd18e58b_55 : Clause := .duty "确需改变房屋用途的" "" "依照有关法律、法规的规定执行"
theorem rule_b3a1bd18e58b_55 (f : Key → Fact) :
    evaluate check_b3a1bd18e58b_55 f = .opposed ↔ Opposed check_b3a1bd18e58b_55 f :=
  opposed_iff _ _
example : probes check_b3a1bd18e58b_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第二十八条（节选）　地理实体在原址重建的，应当使用原地名。
条件义务
-/
def check_f0863ea7d5ca_28 : Clause := .duty "地理实体在原址重建的" "" "使用原地名"
theorem rule_f0863ea7d5ca_28 (f : Key → Fact) :
    evaluate check_f0863ea7d5ca_28 f = .opposed ↔ Opposed check_f0863ea7d5ca_28 f :=
  opposed_iff _ _
example : probes check_f0863ea7d5ca_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第二十八条（节选）　物业服务企业、业主委员会、社区居民委员会、毗邻利害关系人对违法装修行为劝阻、制止无效的，应当及时告知住房和城乡建设行政主管部门。
条件义务
-/
def check_2106932b6914_28 : Clause := .duty "物业服务企业、业主委员会、社区居民委员会、毗邻利害关系人对违法装修行为劝阻、制止无效的" "" "及时告知住房和城乡建设行政主管部门"
theorem rule_2106932b6914_28 (f : Key → Fact) :
    evaluate check_2106932b6914_28 f = .opposed ↔ Opposed check_2106932b6914_28 f :=
  opposed_iff _ _
example : probes check_2106932b6914_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第三十六条（节选）　对鉴定为危险房屋的，鉴定单位应当将鉴定报告同时报送房屋所在地的县（市）区住房和城乡建设行政主管部门。
条件义务
-/
def check_2106932b6914_36 : Clause := .duty "对鉴定为危险房屋的" "鉴定单位" "将鉴定报告同时报送房屋所在地的县（市）区住房和城乡建设行政主管部门"
theorem rule_2106932b6914_36 (f : Key → Fact) :
    evaluate check_2106932b6914_36 f = .opposed ↔ Opposed check_2106932b6914_36 f :=
  opposed_iff _ _
example : probes check_2106932b6914_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第四十八条（节选）　危险房屋依照规定采取安全防范措施、解危处置措施后出租的，房屋使用安全责任人应当告知承租人房屋安全的相关信息和使用安全的相关要求。
条件义务
-/
def check_2106932b6914_48 : Clause := .duty "危险房屋依照规定采取安全防范措施、解危处置措施后出租的" "房屋使用安全责任人" "告知承租人房屋安全的相关信息和使用安全的相关要求"
theorem rule_2106932b6914_48 (f : Key → Fact) :
    evaluate check_2106932b6914_48 f = .opposed ↔ Opposed check_2106932b6914_48 f :=
  opposed_iff _ _
example : probes check_2106932b6914_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第十二条（节选）　确需调整相关指标和管控要求的，自然资源和规划部门应当按照国家和省规定的权限和程序组织修改、报批。
条件义务
-/
def check_f29068d5e79f_12 : Clause := .duty "确需调整相关指标和管控要求的" "自然资源和规划部门" "按照国家和省规定的权限和程序组织修改、报批"
theorem rule_f29068d5e79f_12 (f : Key → Fact) :
    evaluate check_f29068d5e79f_12 f = .opposed ↔ Opposed check_f29068d5e79f_12 f :=
  opposed_iff _ _
example : probes check_f29068d5e79f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第十九条（节选）　实施危险住房更新改造的，应当按照规定以加固、改建、重建、拆除等方式进行更新。
条件义务
-/
def check_f29068d5e79f_19 : Clause := .duty "实施危险住房更新改造的" "" "按照规定以加固、改建、重建、拆除等方式进行更新"
theorem rule_f29068d5e79f_19 (f : Key → Fact) :
    evaluate check_f29068d5e79f_19 f = .opposed ↔ Opposed check_f29068d5e79f_19 f :=
  opposed_iff _ _
example : probes check_f29068d5e79f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第四十六条（节选）　属于特殊建设工程的，应当按照规定开展消防设计审查。
条件义务
-/
def check_f29068d5e79f_46 : Clause := .duty "属于特殊建设工程的" "" "按照规定开展消防设计审查"
theorem rule_f29068d5e79f_46 (f : Key → Fact) :
    evaluate check_f29068d5e79f_46 f = .opposed ↔ Opposed check_f29068d5e79f_46 f :=
  opposed_iff _ _
example : probes check_f29068d5e79f_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第十五条（节选）　因调整绿线减少绿化规划用地的，应当在控制性详细规划内就近落实补足相同等级、面积的绿化规划用地。
条件义务
-/
def check_ff74d3ef57ae_15 : Clause := .duty "因调整绿线减少绿化规划用地的" "" "在控制性详细规划内就近落实补足相同等级、面积的绿化规划用地"
theorem rule_ff74d3ef57ae_15 (f : Key → Fact) :
    evaluate check_ff74d3ef57ae_15 f = .opposed ↔ Opposed check_ff74d3ef57ae_15 f :=
  opposed_iff _ _
example : probes check_ff74d3ef57ae_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第二十六条（节选）　养护管理责任人委托物业服务企业或者其他管理人、绿化养护专业单位进行养护管理的，应当在委托协议中约定养护管理责任。
条件义务
-/
def check_ff74d3ef57ae_26 : Clause := .duty "养护管理责任人委托物业服务企业或者其他管理人、绿化养护专业单位进行养护管理的" "" "在委托协议中约定养护管理责任"
theorem rule_ff74d3ef57ae_26 (f : Key → Fact) :
    evaluate check_ff74d3ef57ae_26 f = .opposed ↔ Opposed check_ff74d3ef57ae_26 f :=
  opposed_iff _ _
example : probes check_ff74d3ef57ae_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第二十八条（节选）　城市绿化行政主管部门应当对养护管理责任人履行养护管理责任情况进行监督，并给予技术指导。
并列义务
-/
def check_ff74d3ef57ae_28 : Clause := .both "城市绿化行政主管部门" "对养护管理责任人履行养护管理责任情况进行监督" "给予技术指导"
theorem rule_ff74d3ef57ae_28 (f : Key → Fact) :
    evaluate check_ff74d3ef57ae_28 f = .opposed ↔ Opposed check_ff74d3ef57ae_28 f :=
  opposed_iff _ _
example : probes check_ff74d3ef57ae_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第七条（节选）　专业公共卫生机构应当在其职责范围内开展基层公共卫生服务工作，并为基层医疗卫生机构开展相关工作提供技术指导。
并列义务
-/
def check_13ec7d6d111d_7 : Clause := .both "专业公共卫生机构" "在其职责范围内开展基层公共卫生服务工作" "为基层医疗卫生机构开展相关工作提供技术指导"
theorem rule_13ec7d6d111d_7 (f : Key → Fact) :
    evaluate check_13ec7d6d111d_7 f = .opposed ↔ Opposed check_13ec7d6d111d_7 f :=
  opposed_iff _ _
example : probes check_13ec7d6d111d_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第三十条（节选）　基层医疗卫生机构应当配合相关专业公共卫生机构开展传染病、重大疾病预防宣传活动，并按照要求做好肿瘤筛查、慢性疾病危险因素调查等工作。
并列义务
-/
def check_13ec7d6d111d_30 : Clause := .both "基层医疗卫生机构" "配合相关专业公共卫生机构开展传染病、重大疾病预防宣传活动" "按照要求做好肿瘤筛查、慢性疾病危险因素调查等工作"
theorem rule_13ec7d6d111d_30 (f : Key → Fact) :
    evaluate check_13ec7d6d111d_30 f = .opposed ↔ Opposed check_13ec7d6d111d_30 f :=
  opposed_iff _ _
example : probes check_13ec7d6d111d_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第四十三条（节选）　施工单位应当在施工组织设计中编制建设施工扬尘防治具体实施方案和文明施工方案，并报住房和城乡建设、城市管理等相关监督管理部门备案。
并列义务
-/
def check_32273f68a95a_43 : Clause := .both "施工单位" "在施工组织设计中编制建设施工扬尘防治具体实施方案和文明施工方案" "报住房和城乡建设、城市管理等相关监督管理部门备案"
theorem rule_32273f68a95a_43 (f : Key → Fact) :
    evaluate check_32273f68a95a_43 f = .opposed ↔ Opposed check_32273f68a95a_43 f :=
  opposed_iff _ _
example : probes check_32273f68a95a_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第四十九条（节选）　相关行政管理部门应当建立长效监管机制，并对餐饮服务经营场所的油烟排放状况进行监督检查。
并列义务
-/
def check_32273f68a95a_49 : Clause := .both "相关行政管理部门" "建立长效监管机制" "对餐饮服务经营场所的油烟排放状况进行监督检查"
theorem rule_32273f68a95a_49 (f : Key → Fact) :
    evaluate check_32273f68a95a_49 f = .opposed ↔ Opposed check_32273f68a95a_49 f :=
  opposed_iff _ _
example : probes check_32273f68a95a_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第十四条（节选）　前教育机构变更许可事项的，应当到原审批机关、登记机关办理变更手续。
条件义务
-/
def check_7fec29b3729d_14 : Clause := .duty "前教育机构变更许可事项的" "" "到原审批机关、登记机关办理变更手续"
theorem rule_7fec29b3729d_14 (f : Key → Fact) :
    evaluate check_7fec29b3729d_14 f = .opposed ↔ Opposed check_7fec29b3729d_14 f :=
  opposed_iff _ _
example : probes check_7fec29b3729d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第七条（节选）　宗教活动场所终止或者变更登记内容的，应当到原登记的宗教事务部门办理手续。
条件义务
-/
def check_674c77bc9eb8_7 : Clause := .duty "宗教活动场所终止或者变更登记内容的" "" "到原登记的宗教事务部门办理手续"
theorem rule_674c77bc9eb8_7 (f : Key → Fact) :
    evaluate check_674c77bc9eb8_7 f = .opposed ↔ Opposed check_674c77bc9eb8_7 f :=
  opposed_iff _ _
example : probes check_674c77bc9eb8_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第二十一条（节选）　拟征收的房屋、构筑物属于文物保护单位或者文物保护点的，应当按照文物保护的相关法律、法规的规定办理。
条件义务
-/
def check_674c77bc9eb8_21 : Clause := .duty "拟征收的房屋、构筑物属于文物保护单位或者文物保护点的" "" "按照文物保护的相关法律、法规的规定办理"
theorem rule_674c77bc9eb8_21 (f : Key → Fact) :
    evaluate check_674c77bc9eb8_21 f = .opposed ↔ Opposed check_674c77bc9eb8_21 f :=
  opposed_iff _ _
example : probes check_674c77bc9eb8_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第三十七条（节选）　店名招牌、指示牌及其他户外设施出现外型污损、字体残缺、灯光显示不完整等影响市容的，应当及时维修或者更换。
条件义务
-/
def check_df9634484fae_37 : Clause := .duty "店名招牌、指示牌及其他户外设施出现外型污损、字体残缺、灯光显示不完整等影响市容的" "" "及时维修或者更换"
theorem rule_df9634484fae_37 (f : Key → Fact) :
    evaluate check_df9634484fae_37 f = .opposed ↔ Opposed check_df9634484fae_37 f :=
  opposed_iff _ _
example : probes check_df9634484fae_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第四十二条（节选）　因水、电、通讯设施建设等开挖路面或者因栽培、修剪树木、花草等作业留下渣土、树叶等杂物的，作业单位应当及时清除。
条件义务
-/
def check_df9634484fae_42 : Clause := .duty "因水、电、通讯设施建设等开挖路面或者因栽培、修剪树木、花草等作业留下渣土、树叶等杂物的" "作业单位" "及时清除"
theorem rule_df9634484fae_42 (f : Key → Fact) :
    evaluate check_df9634484fae_42 f = .opposed ↔ Opposed check_df9634484fae_42 f :=
  opposed_iff _ _
example : probes check_df9634484fae_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第四十四条（节选）　市容环境卫生行政主管部门应当制定生活垃圾分类的具体标准和方法，并向社会公布后组织实施。
并列义务
-/
def check_df9634484fae_44 : Clause := .both "市容环境卫生行政主管部门" "制定生活垃圾分类的具体标准和方法" "向社会公布后组织实施"
theorem rule_df9634484fae_44 (f : Key → Fact) :
    evaluate check_df9634484fae_44 f = .opposed ↔ Opposed check_df9634484fae_44 f :=
  opposed_iff _ _
example : probes check_df9634484fae_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第四十六条（节选）　委托环境卫生专业服务企业承担清扫、收集、运输和处置生活垃圾等废弃物的，应当按规定支付服务费。
条件义务
-/
def check_df9634484fae_46 : Clause := .duty "委托环境卫生专业服务企业承担清扫、收集、运输和处置生活垃圾等废弃物的" "" "按规定支付服务费"
theorem rule_df9634484fae_46 (f : Key → Fact) :
    evaluate check_df9634484fae_46 f = .opposed ↔ Opposed check_df9634484fae_46 f :=
  opposed_iff _ _
example : probes check_df9634484fae_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第五十五条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_df9634484fae_55 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_df9634484fae_55 (f : Key → Fact) :
    evaluate check_df9634484fae_55 f = .opposed ↔ Opposed check_df9634484fae_55 f :=
  opposed_iff _ _
example : probes check_df9634484fae_55 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第十五条（节选）　确需占用城市道路作为集贸市场的，应当经市、县（市）区人民政府批准。
条件义务
-/
def check_d9814042bbfa_15 : Clause := .duty "确需占用城市道路作为集贸市场的" "" "经市、县（市）区人民政府批准"
theorem rule_d9814042bbfa_15 (f : Key → Fact) :
    evaluate check_d9814042bbfa_15 f = .opposed ↔ Opposed check_d9814042bbfa_15 f :=
  opposed_iff _ _
example : probes check_d9814042bbfa_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第十七条（节选）　发现市政设施损毁、丢失等情形的，应当及时进行处置。
条件义务
-/
def check_d9814042bbfa_17 : Clause := .duty "发现市政设施损毁、丢失等情形的" "" "及时进行处置"
theorem rule_d9814042bbfa_17 (f : Key → Fact) :
    evaluate check_d9814042bbfa_17 f = .opposed ↔ Opposed check_d9814042bbfa_17 f :=
  opposed_iff _ _
example : probes check_d9814042bbfa_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第十九条（节选）　设施丢失、毁损、移位、标识不清或者影响行人、车辆安全的，市政设施主管部门应当督促产权人或者管理人立即采取安全保护措施并在规定时间内进行补缺、修复或者移除。
条件义务
-/
def check_d9814042bbfa_19 : Clause := .duty "设施丢失、毁损、移位、标识不清或者影响行人、车辆安全的" "市政设施主管部门" "督促产权人或者管理人立即采取安全保护措施并在规定时间内进行补缺、修复或者移除"
theorem rule_d9814042bbfa_19 (f : Key → Fact) :
    evaluate check_d9814042bbfa_19 f = .opposed ↔ Opposed check_d9814042bbfa_19 f :=
  opposed_iff _ _
example : probes check_d9814042bbfa_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第二十三条（节选）　损坏城市道路以及其他设施的，应当予以赔偿。
条件义务
-/
def check_d9814042bbfa_23 : Clause := .duty "损坏城市道路以及其他设施的" "" "予以赔偿"
theorem rule_d9814042bbfa_23 (f : Key → Fact) :
    evaluate check_d9814042bbfa_23 f = .opposed ↔ Opposed check_d9814042bbfa_23 f :=
  opposed_iff _ _
example : probes check_d9814042bbfa_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第三十条（节选）　委托市政设施主管部门修复的，应当按照规定交纳道路挖掘修复费。
条件义务
-/
def check_d9814042bbfa_30 : Clause := .duty "委托市政设施主管部门修复的" "" "按照规定交纳道路挖掘修复费"
theorem rule_d9814042bbfa_30 (f : Key → Fact) :
    evaluate check_d9814042bbfa_30 f = .opposed ↔ Opposed check_d9814042bbfa_30 f :=
  opposed_iff _ _
example : probes check_d9814042bbfa_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第三十二条（节选）　因意外事故损坏城市道路设施的，责任人应当采取保护措施并及时向市政设施主管部门报告。
条件义务
-/
def check_d9814042bbfa_32 : Clause := .duty "因意外事故损坏城市道路设施的" "责任人" "采取保护措施并及时向市政设施主管部门报告"
theorem rule_d9814042bbfa_32 (f : Key → Fact) :
    evaluate check_d9814042bbfa_32 f = .opposed ↔ Opposed check_d9814042bbfa_32 f :=
  opposed_iff _ _
example : probes check_d9814042bbfa_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第四十六条（节选）　因工程建设需要拆除、迁移、改动城市照明设施的，应当经市政设施主管部门同意。
条件义务
-/
def check_d9814042bbfa_46 : Clause := .duty "因工程建设需要拆除、迁移、改动城市照明设施的" "" "经市政设施主管部门同意"
theorem rule_d9814042bbfa_46 (f : Key → Fact) :
    evaluate check_d9814042bbfa_46 f = .opposed ↔ Opposed check_d9814042bbfa_46 f :=
  opposed_iff _ _
example : probes check_d9814042bbfa_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第七条（节选）　广播电视设施因城乡规划调整、技术升级改造等原因被废弃的，广播电视设施管理单位应当及时拆除。
条件义务
-/
def check_645e77e2a964_7 : Clause := .duty "广播电视设施因城乡规划调整、技术升级改造等原因被废弃的" "广播电视设施管理单位" "及时拆除"
theorem rule_645e77e2a964_7 (f : Key → Fact) :
    evaluate check_645e77e2a964_7 f = .opposed ↔ Opposed check_645e77e2a964_7 f :=
  opposed_iff _ _
example : probes check_645e77e2a964_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第十一条（节选）　供电、供水、通信等企业因检修、改造设施设备需要中断服务的，应当在中断服务七十二小时前通知广播电视设施管理单位。
条件义务
-/
def check_645e77e2a964_11 : Clause := .duty "供电、供水、通信等企业因检修、改造设施设备需要中断服务的" "" "在中断服务七十二小时前通知广播电视设施管理单位"
theorem rule_645e77e2a964_11 (f : Key → Fact) :
    evaluate check_645e77e2a964_11 f = .opposed ↔ Opposed check_645e77e2a964_11 f :=
  opposed_iff _ _
example : probes check_645e77e2a964_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第二十四条（节选）　广播电视网络运营单位应当向居民用户免费提供基本型机顶盒，并保障社会公众免费收看中央和本省、市以及所在地县级电视台第一套节目。
并列义务
-/
def check_645e77e2a964_24 : Clause := .both "广播电视网络运营单位" "向居民用户免费提供基本型机顶盒" "保障社会公众免费收看中央和本省、市以及所在地县级电视台第一套节目"
theorem rule_645e77e2a964_24 (f : Key → Fact) :
    evaluate check_645e77e2a964_24 f = .opposed ↔ Opposed check_645e77e2a964_24 f :=
  opposed_iff _ _
example : probes check_645e77e2a964_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第二十七条（节选）　用户申请安装、移装广播电视用户终端设备的，广播电视网络运营单位应当在其公布的时限内装机开通。
条件义务
-/
def check_645e77e2a964_27 : Clause := .duty "用户申请安装、移装广播电视用户终端设备的" "广播电视网络运营单位" "在其公布的时限内装机开通"
theorem rule_645e77e2a964_27 (f : Key → Fact) :
    evaluate check_645e77e2a964_27 f = .opposed ↔ Opposed check_645e77e2a964_27 f :=
  opposed_iff _ _
example : probes check_645e77e2a964_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第十一条（节选）　对公示结果有异议的，应当进行核实并及时公布核实结果。
条件义务
-/
def check_1c9aab94460e_11 : Clause := .duty "对公示结果有异议的" "" "进行核实并及时公布核实结果"
theorem rule_1c9aab94460e_11 (f : Key → Fact) :
    evaluate check_1c9aab94460e_11 f = .opposed ↔ Opposed check_1c9aab94460e_11 f :=
  opposed_iff _ _
example : probes check_1c9aab94460e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第二十二条（节选）　被补偿人家庭人员属于拟征收土地所在的村集体经济组织成员的，应当计入安置人口。
条件义务
-/
def check_1c9aab94460e_22 : Clause := .duty "被补偿人家庭人员属于拟征收土地所在的村集体经济组织成员的" "" "计入安置人口"
theorem rule_1c9aab94460e_22 (f : Key → Fact) :
    evaluate check_1c9aab94460e_22 f = .opposed ↔ Opposed check_1c9aab94460e_22 f :=
  opposed_iff _ _
example : probes check_1c9aab94460e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第二十五条（节选）　市、区（县、市）人民政府应当将确定的评估机构名单予以公告，并与其签订委托协议。
并列义务
-/
def check_1c9aab94460e_25 : Clause := .both "市、区（县、市）人民政府" "将确定的评估机构名单予以公告" "与其签订委托协议"
theorem rule_1c9aab94460e_25 (f : Key → Fact) :
    evaluate check_1c9aab94460e_25 f = .opposed ↔ Opposed check_1c9aab94460e_25 f :=
  opposed_iff _ _
example : probes check_1c9aab94460e_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第二十九条（节选）　采取提供安置房方式的，市、区（县、市）人民政府应当明确安置房源具体位置、面积以及交付时间。
条件义务
-/
def check_1c9aab94460e_29 : Clause := .duty "采取提供安置房方式的" "市、区（县、市）人民政府" "明确安置房源具体位置、面积以及交付时间"
theorem rule_1c9aab94460e_29 (f : Key → Fact) :
    evaluate check_1c9aab94460e_29 f = .opposed ↔ Opposed check_1c9aab94460e_29 f :=
  opposed_iff _ _
example : probes check_1c9aab94460e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第三十六条（节选）　因土地征收造成被补偿人搬迁的，应当给予搬迁费补偿。
条件义务
-/
def check_1c9aab94460e_36 : Clause := .duty "因土地征收造成被补偿人搬迁的" "" "给予搬迁费补偿"
theorem rule_1c9aab94460e_36 (f : Key → Fact) :
    evaluate check_1c9aab94460e_36 f = .opposed ↔ Opposed check_1c9aab94460e_36 f :=
  opposed_iff _ _
example : probes check_1c9aab94460e_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第四十条（节选）　非住宅用房内的生产设备确需搬迁、临时安置的，应当给予一次性的搬迁和临时安置费补偿。
条件义务
-/
def check_1c9aab94460e_40 : Clause := .duty "非住宅用房内的生产设备确需搬迁、临时安置的" "" "给予一次性的搬迁和临时安置费补偿"
theorem rule_1c9aab94460e_40 (f : Key → Fact) :
    evaluate check_1c9aab94460e_40 f = .opposed ↔ Opposed check_1c9aab94460e_40 f :=
  opposed_iff _ _
example : probes check_1c9aab94460e_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第四十二条（节选）　对因征地房屋补偿造成停产停业的，应当给予补偿。
条件义务
-/
def check_1c9aab94460e_42 : Clause := .duty "对因征地房屋补偿造成停产停业的" "" "给予补偿"
theorem rule_1c9aab94460e_42 (f : Key → Fact) :
    evaluate check_1c9aab94460e_42 f = .opposed ↔ Opposed check_1c9aab94460e_42 f :=
  opposed_iff _ _
example : probes check_1c9aab94460e_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第四十六条（节选）　被补偿人利用合法住宅用房从事经营活动或者依法盘活利用闲置宅基地、闲置住宅发展乡村旅游、餐饮民宿和文化体验等符合政策引导方向产业的，应当给予停产停业损失补助。
条件义务
-/
def check_1c9aab94460e_46 : Clause := .duty "被补偿人利用合法住宅用房从事经营活动或者依法盘活利用闲置宅基地、闲置住宅发展乡村旅游、餐饮民宿和文化体验等符合政策引导方向产业的" "" "给予停产停业损失补助"
theorem rule_1c9aab94460e_46 (f : Key → Fact) :
    evaluate check_1c9aab94460e_46 f = .opposed ↔ Opposed check_1c9aab94460e_46 f :=
  opposed_iff _ _
example : probes check_1c9aab94460e_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第四十七条（节选）　住宅用房被补偿人选择安置房补偿方式且安置房设置单元电梯的，应当给予安置房公摊面积补助。
条件义务
-/
def check_1c9aab94460e_47 : Clause := .duty "住宅用房被补偿人选择安置房补偿方式且安置房设置单元电梯的" "" "给予安置房公摊面积补助"
theorem rule_1c9aab94460e_47 (f : Key → Fact) :
    evaluate check_1c9aab94460e_47 f = .opposed ↔ Opposed check_1c9aab94460e_47 f :=
  opposed_iff _ _
example : probes check_1c9aab94460e_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第十七条（节选）　志愿服务组织、志愿服务团队安排志愿者参与的志愿服务活动需要专门知识、技能的，应当对志愿者开展相关培训。
条件义务
-/
def check_47fe2886eb36_17 : Clause := .duty "志愿服务组织、志愿服务团队安排志愿者参与的志愿服务活动需要专门知识、技能的" "" "对志愿者开展相关培训"
theorem rule_47fe2886eb36_17 (f : Key → Fact) :
    evaluate check_47fe2886eb36_17 f = .opposed ↔ Opposed check_47fe2886eb36_17 f :=
  opposed_iff _ _
example : probes check_47fe2886eb36_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第十三条（节选）　慈善组织在不同互联网公开募捐服务平台上发布同一个公开募捐信息的，应当在其公开募捐方案中予以说明。
条件义务
-/
def check_f432637d663b_13 : Clause := .duty "慈善组织在不同互联网公开募捐服务平台上发布同一个公开募捐信息的" "" "在其公开募捐方案中予以说明"
theorem rule_f432637d663b_13 (f : Key → Fact) :
    evaluate check_f432637d663b_13 f = .opposed ↔ Opposed check_f432637d663b_13 f :=
  opposed_iff _ _
example : probes check_f432637d663b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第三十二条（节选）　市和区（县、市）民政部门应当会同发展和改革等部门建立慈善组织及其负责人、慈善信托的受托人信用记录制度，并向社会公布。
并列义务
-/
def check_f432637d663b_32 : Clause := .both "市和区（县、市）民政部门" "会同发展和改革等部门建立慈善组织及其负责人、慈善信托的受托人信用记录制度" "向社会公布"
theorem rule_f432637d663b_32 (f : Key → Fact) :
    evaluate check_f432637d663b_32 f = .opposed ↔ Opposed check_f432637d663b_32 f :=
  opposed_iff _ _
example : probes check_f432637d663b_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第十七条（节选）　在核心保护区内新建、改建、扩建必要的基础设施和公共服务设施以及在风貌协调区和建设控制区内新建、改建、扩建建（构）筑物的，应当经规划等有关主管部门批准。
条件义务
-/
def check_8d7238f19493_17 : Clause := .duty "在核心保护区内新建、改建、扩建必要的基础设施和公共服务设施以及在风貌协调区和建设控制区内新建、改建、扩建建（构）筑物的" "" "经规划等有关主管部门批准"
theorem rule_8d7238f19493_17 (f : Key → Fact) :
    evaluate check_8d7238f19493_17 f = .opposed ↔ Opposed check_8d7238f19493_17 f :=
  opposed_iff _ _
example : probes check_8d7238f19493_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第十八条（节选）　对慈城古县城内的传统建筑进行外部修缮装饰、添加设施以及改变结构或者使用性质的，应当经规划主管部门会同同级文物主管部门批准。
条件义务
-/
def check_8d7238f19493_18 : Clause := .duty "对慈城古县城内的传统建筑进行外部修缮装饰、添加设施以及改变结构或者使用性质的" "" "经规划主管部门会同同级文物主管部门批准"
theorem rule_8d7238f19493_18 (f : Key → Fact) :
    evaluate check_8d7238f19493_18 f = .opposed ↔ Opposed check_8d7238f19493_18 f :=
  opposed_iff _ _
example : probes check_8d7238f19493_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第六条（节选）　从事房地产中介服务活动的，应当设立相应的中介服务机构。
条件义务
-/
def check_985123821291_6 : Clause := .duty "从事房地产中介服务活动的" "" "设立相应的中介服务机构"
theorem rule_985123821291_6 (f : Key → Fact) :
    evaluate check_985123821291_6 f = .opposed ↔ Opposed check_985123821291_6 f :=
  opposed_iff _ _
example : probes check_985123821291_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第十二条（节选）　市和区（县、市）人民政府及其有关行政主管部门应当建立文明行为表彰奖励制度，并对生活有困难的文明行为先进人物给予帮扶。
并列义务
-/
def check_c76c2ac3b521_12 : Clause := .both "市和区（县、市）人民政府及其有关行政主管部门" "建立文明行为表彰奖励制度" "对生活有困难的文明行为先进人物给予帮扶"
theorem rule_c76c2ac3b521_12 (f : Key → Fact) :
    evaluate check_c76c2ac3b521_12 f = .opposed ↔ Opposed check_c76c2ac3b521_12 f :=
  opposed_iff _ _
example : probes check_c76c2ac3b521_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第十五条（节选）　文物行政部门应当与保护管理责任人协商签订保护管理责任书，并制定有关应急预案。
并列义务
-/
def check_0620c51a80d2_15 : Clause := .both "文物行政部门" "与保护管理责任人协商签订保护管理责任书" "制定有关应急预案"
theorem rule_0620c51a80d2_15 (f : Key → Fact) :
    evaluate check_0620c51a80d2_15 f = .opposed ↔ Opposed check_0620c51a80d2_15 f :=
  opposed_iff _ _
example : probes check_0620c51a80d2_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第十一条（节选）　因旅游景区建设对相关权利人造成损失的，应当依法给予补偿。
条件义务
-/
def check_3973bc4a6843_11 : Clause := .duty "因旅游景区建设对相关权利人造成损失的" "" "依法给予补偿"
theorem rule_3973bc4a6843_11 (f : Key → Fact) :
    evaluate check_3973bc4a6843_11 f = .opposed ↔ Opposed check_3973bc4a6843_11 f :=
  opposed_iff _ _
example : probes check_3973bc4a6843_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第二十一条（节选）　旅游主管部门和有关部门应当建立旅游专业气象、地质灾害、生态环境等监测和预报预警系统，并及时向社会公众公布。
并列义务
-/
def check_3973bc4a6843_21 : Clause := .both "旅游主管部门和有关部门" "建立旅游专业气象、地质灾害、生态环境等监测和预报预警系统" "及时向社会公众公布"
theorem rule_3973bc4a6843_21 (f : Key → Fact) :
    evaluate check_3973bc4a6843_21 f = .opposed ↔ Opposed check_3973bc4a6843_21 f :=
  opposed_iff _ _
example : probes check_3973bc4a6843_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第十条（节选）　利用无居民海岛从事旅游、娱乐经营性项目的，市或县（市）、区人民政府应当采取招标、拍卖或挂牌出让方式确认无居民海岛利用人。
条件义务
-/
def check_f9bcf2b6665a_10 : Clause := .duty "利用无居民海岛从事旅游、娱乐经营性项目的" "市或县（市）、区人民政府" "采取招标、拍卖或挂牌出让方式确认无居民海岛利用人"
theorem rule_f9bcf2b6665a_10 (f : Key → Fact) :
    evaluate check_f9bcf2b6665a_10 f = .opposed ↔ Opposed check_f9bcf2b6665a_10 f :=
  opposed_iff _ _
example : probes check_f9bcf2b6665a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第三十三条（节选）　档案馆和其他档案工作机构提供利用重要、珍贵档案的，应当用缩微品或者其他形式的复制件代替原件。
条件义务
-/
def check_3cae32e0732e_33 : Clause := .duty "档案馆和其他档案工作机构提供利用重要、珍贵档案的" "" "用缩微品或者其他形式的复制件代替原件"
theorem rule_3cae32e0732e_33 (f : Key → Fact) :
    evaluate check_3cae32e0732e_33 f = .opposed ↔ Opposed check_3cae32e0732e_33 f :=
  opposed_iff _ _
example : probes check_3cae32e0732e_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第三十四条（节选）　因国家或者公共利益需要利用档案的，档案馆和有关单位档案工作机构应当提供。
条件义务
-/
def check_3cae32e0732e_34 : Clause := .duty "因国家或者公共利益需要利用档案的" "档案馆和有关单位档案工作机构" "提供"
theorem rule_3cae32e0732e_34 (f : Key → Fact) :
    evaluate check_3cae32e0732e_34 f = .opposed ↔ Opposed check_3cae32e0732e_34 f :=
  opposed_iff _ _
example : probes check_3cae32e0732e_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第七条（节选）　其他正常死亡的，丧户或有关单位应当及时向所在地公安部门报告。
条件义务
-/
def check_75aea8d96bfc_7 : Clause := .duty "其他正常死亡的" "丧户或有关单位" "及时向所在地公安部门报告"
theorem rule_75aea8d96bfc_7 (f : Key → Fact) :
    evaluate check_75aea8d96bfc_7 f = .opposed ↔ Opposed check_75aea8d96bfc_7 f :=
  opposed_iff _ _
example : probes check_75aea8d96bfc_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第九条（节选）　本市人员在外地死亡或者外地人员在本市死亡的，应当在就近殡仪馆火化。
条件义务
-/
def check_75aea8d96bfc_9 : Clause := .duty "本市人员在外地死亡或者外地人员在本市死亡的" "" "在就近殡仪馆火化"
theorem rule_75aea8d96bfc_9 (f : Key → Fact) :
    evaluate check_75aea8d96bfc_9 f = .opposed ↔ Opposed check_75aea8d96bfc_9 f :=
  opposed_iff _ _
example : probes check_75aea8d96bfc_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第十三条（节选）　举行宗教丧葬仪式的，应当在规定的宗教场所内或经县级以上民族宗教部门认可的场所内进行。
条件义务
-/
def check_75aea8d96bfc_13 : Clause := .duty "举行宗教丧葬仪式的" "" "在规定的宗教场所内或经县级以上民族宗教部门认可的场所内进行"
theorem rule_75aea8d96bfc_13 (f : Key → Fact) :
    evaluate check_75aea8d96bfc_13 f = .opposed ↔ Opposed check_75aea8d96bfc_13 f :=
  opposed_iff _ _
example : probes check_75aea8d96bfc_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第八条（节选）　对不批准正式设立的，应当书面说明理由。
条件义务
-/
def check_3ee3c60b51c1_8 : Clause := .duty "对不批准正式设立的" "" "书面说明理由"
theorem rule_3ee3c60b51c1_8 (f : Key → Fact) :
    evaluate check_3ee3c60b51c1_8 f = .opposed ↔ Opposed check_3ee3c60b51c1_8 f :=
  opposed_iff _ _
example : probes check_3ee3c60b51c1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第二十九条（节选）　市和县（市）、区人民政府委托民办学校承担义务教育、高级中等教育任务的，应当按照当地同类公办学校生均教育经费标准拨付相应的教育经费。
条件义务
-/
def check_3ee3c60b51c1_29 : Clause := .duty "市和县（市）、区人民政府委托民办学校承担义务教育、高级中等教育任务的" "" "按照当地同类公办学校生均教育经费标准拨付相应的教育经费"
theorem rule_3ee3c60b51c1_29 (f : Key → Fact) :
    evaluate check_3ee3c60b51c1_29 f = .opposed ↔ Opposed check_3ee3c60b51c1_29 f :=
  opposed_iff _ _
example : probes check_3ee3c60b51c1_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第三十四条（节选）　因变更举办者涉及资产转让的，应当依法办理有关手续。
条件义务
-/
def check_3ee3c60b51c1_34 : Clause := .duty "因变更举办者涉及资产转让的" "" "依法办理有关手续"
theorem rule_3ee3c60b51c1_34 (f : Key → Fact) :
    evaluate check_3ee3c60b51c1_34 f = .opposed ↔ Opposed check_3ee3c60b51c1_34 f :=
  opposed_iff _ _
example : probes check_3ee3c60b51c1_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第十五条（节选）　气候资源开发利用中涉及规划、土地、建设、环保等管理事项的，有关单位和个人应当依照相关法律、法规规定办理。
条件义务
-/
def check_ef22c24a3374_15 : Clause := .duty "气候资源开发利用中涉及规划、土地、建设、环保等管理事项的" "有关单位和个人" "依照相关法律、法规规定办理"
theorem rule_ef22c24a3374_15 (f : Key → Fact) :
    evaluate check_ef22c24a3374_15 f = .opposed ↔ Opposed check_ef22c24a3374_15 f :=
  opposed_iff _ _
example : probes check_ef22c24a3374_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第六条（节选）　学校应当开展气象灾害防御和应急自救知识教育，并定期组织演练。
并列义务
-/
def check_8699ace607c4_6 : Clause := .both "学校" "开展气象灾害防御和应急自救知识教育" "定期组织演练"
theorem rule_8699ace607c4_6 (f : Key → Fact) :
    evaluate check_8699ace607c4_6 f = .opposed ↔ Opposed check_8699ace607c4_6 f :=
  opposed_iff _ _
example : probes check_8699ace607c4_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第十四条（节选）　确因实施城乡规划或者重点工程建设需要迁移气象台站的，应当依法报经有审批权的气象主管机构批准。
条件义务
-/
def check_8699ace607c4_14 : Clause := .duty "确因实施城乡规划或者重点工程建设需要迁移气象台站的" "" "依法报经有审批权的气象主管机构批准"
theorem rule_8699ace607c4_14 (f : Key → Fact) :
    evaluate check_8699ace607c4_14 f = .opposed ↔ Opposed check_8699ace607c4_14 f :=
  opposed_iff _ _
example : probes check_8699ace607c4_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第十六条（节选）　用水单位有条件利用海水的，应当积极利用海水资源。
条件义务
-/
def check_684860845023_16 : Clause := .duty "用水单位有条件利用海水的" "" "积极利用海水资源"
theorem rule_684860845023_16 (f : Key → Fact) :
    evaluate check_684860845023_16 f = .opposed ↔ Opposed check_684860845023_16 f :=
  opposed_iff _ _
example : probes check_684860845023_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第二十条（节选）　取用城市规划区内地下水的，应当将年度用水计划同时抄报城市管理部门。
条件义务
-/
def check_684860845023_20 : Clause := .duty "取用城市规划区内地下水的" "" "将年度用水计划同时抄报城市管理部门"
theorem rule_684860845023_20 (f : Key → Fact) :
    evaluate check_684860845023_20 f = .opposed ↔ Opposed check_684860845023_20 f :=
  opposed_iff _ _
example : probes check_684860845023_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第二十二条（节选）　在其他水域内从事上述活动的，不得影响河道行洪、危及水工程安全以及危害水体、水质。
条件禁止
-/
def check_4b613b7f200e_22 : Clause := .ban "在其他水域内从事上述活动的" "" "影响河道行洪、危及水工程安全以及危害水体、水质"
theorem rule_4b613b7f200e_22 (f : Key → Fact) :
    evaluate check_4b613b7f200e_22 f = .opposed ↔ Opposed check_4b613b7f200e_22 f :=
  opposed_iff _ _
example : probes check_4b613b7f200e_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第二十三条（节选）　未取得规划同意书的，不得开工建设。
条件禁止
-/
def check_4b613b7f200e_23 : Clause := .ban "未取得规划同意书的" "" "开工建设"
theorem rule_4b613b7f200e_23 (f : Key → Fact) :
    evaluate check_4b613b7f200e_23 f = .opposed ↔ Opposed check_4b613b7f200e_23 f :=
  opposed_iff _ _
example : probes check_4b613b7f200e_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第三十一条（节选）　对劝阻无效的，应当及时报告区县（市）水行政主管部门依法处理。
条件义务
-/
def check_4b613b7f200e_31 : Clause := .duty "对劝阻无效的" "" "及时报告区县（市）水行政主管部门依法处理"
theorem rule_4b613b7f200e_31 (f : Key → Fact) :
    evaluate check_4b613b7f200e_31 f = .opposed ↔ Opposed check_4b613b7f200e_31 f :=
  opposed_iff _ _
example : probes check_4b613b7f200e_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第六条（节选）　各级人民政府应当将法制宣传教育工作纳入国民经济和社会发展规划，并组织实施。
并列义务
-/
def check_ad434c1bc0a2_6 : Clause := .both "各级人民政府" "将法制宣传教育工作纳入国民经济和社会发展规划" "组织实施"
theorem rule_ad434c1bc0a2_6 (f : Key → Fact) :
    evaluate check_ad434c1bc0a2_6 f = .opposed ↔ Opposed check_ad434c1bc0a2_6 f :=
  opposed_iff _ _
example : probes check_ad434c1bc0a2_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第九条（节选）　市和区县（市）人民政府及其相关部门应当及时制定和完善涉及村民合法权益维护、农村社会矛盾化解等方面的行政规范性文件，并及时做好公布和解读工作。
并列义务
-/
def check_baaeaea0ec70_9 : Clause := .both "市和区县（市）人民政府及其相关部门" "及时制定和完善涉及村民合法权益维护、农村社会矛盾化解等方面的行政规范性文件" "及时做好公布和解读工作"
theorem rule_baaeaea0ec70_9 (f : Key → Fact) :
    evaluate check_baaeaea0ec70_9 f = .opposed ↔ Opposed check_baaeaea0ec70_9 f :=
  opposed_iff _ _
example : probes check_baaeaea0ec70_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第十八条（节选）　燃气经营者变更企业名称、法定代表人、登记注册地址的，应当依法申请办理变更手续。
条件义务
-/
def check_96e9ff15fea7_18 : Clause := .duty "燃气经营者变更企业名称、法定代表人、登记注册地址的" "" "依法申请办理变更手续"
theorem rule_96e9ff15fea7_18 (f : Key → Fact) :
    evaluate check_96e9ff15fea7_18 f = .opposed ↔ Opposed check_96e9ff15fea7_18 f :=
  opposed_iff _ _
example : probes check_96e9ff15fea7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第十九条（节选）　瓶装燃气经营者应当具有足够数量的自有产权气瓶，并推行即时便民的送瓶服务。
并列义务
-/
def check_96e9ff15fea7_19 : Clause := .both "瓶装燃气经营者" "具有足够数量的自有产权气瓶" "推行即时便民的送瓶服务"
theorem rule_96e9ff15fea7_19 (f : Key → Fact) :
    evaluate check_96e9ff15fea7_19 f = .opposed ↔ Opposed check_96e9ff15fea7_19 f :=
  opposed_iff _ _
example : probes check_96e9ff15fea7_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第二十三条（节选）　市、县（市）燃气主管部门应当会同自然资源和规划等部门按照国家标准和技术规范划定本行政区域的燃气设施安全保护范围，并向社会公布。
并列义务
-/
def check_96e9ff15fea7_23 : Clause := .both "市、县（市）燃气主管部门" "会同自然资源和规划等部门按照国家标准和技术规范划定本行政区域的燃气设施安全保护范围" "向社会公布"
theorem rule_96e9ff15fea7_23 (f : Key → Fact) :
    evaluate check_96e9ff15fea7_23 f = .opposed ↔ Opposed check_96e9ff15fea7_23 f :=
  opposed_iff _ _
example : probes check_96e9ff15fea7_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第三十二条（节选）　管道燃气用户需要变更名称、地址、燃气用途、燃气用量或者停止使用燃气的，应当办理变更或者停用手续。
条件义务
-/
def check_96e9ff15fea7_32 : Clause := .duty "管道燃气用户需要变更名称、地址、燃气用途、燃气用量或者停止使用燃气的" "" "办理变更或者停用手续"
theorem rule_96e9ff15fea7_32 (f : Key → Fact) :
    evaluate check_96e9ff15fea7_32 f = .opposed ↔ Opposed check_96e9ff15fea7_32 f :=
  opposed_iff _ _
example : probes check_96e9ff15fea7_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第四十六条（节选）　燃气主管部门、应急管理等部门应当按照各自职责将燃气安全管理纳入本部门安全生产管理的范围，并履行相应的监督管理职责。
并列义务
-/
def check_96e9ff15fea7_46 : Clause := .both "燃气主管部门、应急管理等部门" "按照各自职责将燃气安全管理纳入本部门安全生产管理的范围" "履行相应的监督管理职责"
theorem rule_96e9ff15fea7_46 (f : Key → Fact) :
    evaluate check_96e9ff15fea7_46 f = .opposed ↔ Opposed check_96e9ff15fea7_46 f :=
  opposed_iff _ _
example : probes check_96e9ff15fea7_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第十七条（节选）　市和县（市）、区疾病预防控制机构应当在辖区内开展老鼠、苍蝇、蚊子、蟑螂密度监测，并向同级爱卫会报告。
并列义务
-/
def check_6189c2d16e07_17 : Clause := .both "市和县（市）、区疾病预防控制机构" "在辖区内开展老鼠、苍蝇、蚊子、蟑螂密度监测" "向同级爱卫会报告"
theorem rule_6189c2d16e07_17 (f : Key → Fact) :
    evaluate check_6189c2d16e07_17 f = .opposed ↔ Opposed check_6189c2d16e07_17 f :=
  opposed_iff _ _
example : probes check_6189c2d16e07_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第十二条（节选）　国家机关、社会团体、企业事业单位、村（居）民委员会应当动员本单位和本居住区的适龄健康公民参加献血，并为献血工作提供必要的支持。
并列义务
-/
def check_34e2718ac47e_12 : Clause := .both "国家机关、社会团体、企业事业单位、村（居）民委员会" "动员本单位和本居住区的适龄健康公民参加献血" "为献血工作提供必要的支持"
theorem rule_34e2718ac47e_12 (f : Key → Fact) :
    evaluate check_34e2718ac47e_12 f = .opposed ↔ Opposed check_34e2718ac47e_12 f :=
  opposed_iff _ _
example : probes check_34e2718ac47e_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第四条（节选）　市环境保护主管部门应当督促该地区人民政府采取措施落实有关要求，并对整改情况进行监督检查。
并列义务
-/
def check_2acdb610d04e_4 : Clause := .both "市环境保护主管部门" "督促该地区人民政府采取措施落实有关要求" "对整改情况进行监督检查"
theorem rule_2acdb610d04e_4 (f : Key → Fact) :
    evaluate check_2acdb610d04e_4 f = .opposed ↔ Opposed check_2acdb610d04e_4 f :=
  opposed_iff _ _
example : probes check_2acdb610d04e_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第十四条（节选）　国家对高危行业领域依法实施强制安全生产责任保险的，相关生产经营单位应当按照国家规定投保安全生产责任保险。
条件义务
-/
def check_5502998de470_14 : Clause := .duty "国家对高危行业领域依法实施强制安全生产责任保险的" "相关生产经营单位" "按照国家规定投保安全生产责任保险"
theorem rule_5502998de470_14 (f : Key → Fact) :
    evaluate check_5502998de470_14 f = .opposed ↔ Opposed check_5502998de470_14 f :=
  opposed_iff _ _
example : probes check_5502998de470_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第十五条（节选）　区县（市）人民政府通过跨行政区域输出处置生活垃圾的，应当向处置设施所在地的人民政府支付补偿费。
条件义务
-/
def check_1532cc55f251_15 : Clause := .duty "区县（市）人民政府通过跨行政区域输出处置生活垃圾的" "" "向处置设施所在地的人民政府支付补偿费"
theorem rule_1532cc55f251_15 (f : Key → Fact) :
    evaluate check_1532cc55f251_15 f = .opposed ↔ Opposed check_1532cc55f251_15 f :=
  opposed_iff _ _
example : probes check_1532cc55f251_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第十六条（节选）　市市容环境卫生主管部门应当组织制定生活垃圾分类指南，并向社会公布。
并列义务
-/
def check_1532cc55f251_16 : Clause := .both "市市容环境卫生主管部门" "组织制定生活垃圾分类指南" "向社会公布"
theorem rule_1532cc55f251_16 (f : Key → Fact) :
    evaluate check_1532cc55f251_16 f = .opposed ↔ Opposed check_1532cc55f251_16 f :=
  opposed_iff _ _
example : probes check_1532cc55f251_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第二十三条（节选）　大件垃圾、装修垃圾就地拆解、分拣的，应当符合环境保护相关规定。
条件义务
-/
def check_1532cc55f251_23 : Clause := .duty "大件垃圾、装修垃圾就地拆解、分拣的" "" "符合环境保护相关规定"
theorem rule_1532cc55f251_23 (f : Key → Fact) :
    evaluate check_1532cc55f251_23 f = .opposed ↔ Opposed check_1532cc55f251_23 f :=
  opposed_iff _ _
example : probes check_1532cc55f251_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第二十九条（节选）　因突发事由暂停或者在许可期限内需要终止收集、运输经营活动的，应当按照签订的经营服务协议办理。
条件义务
-/
def check_1532cc55f251_29 : Clause := .duty "因突发事由暂停或者在许可期限内需要终止收集、运输经营活动的" "" "按照签订的经营服务协议办理"
theorem rule_1532cc55f251_29 (f : Key → Fact) :
    evaluate check_1532cc55f251_29 f = .opposed ↔ Opposed check_1532cc55f251_29 f :=
  opposed_iff _ _
example : probes check_1532cc55f251_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第三十四条（节选）　因设施检修、调整等事由暂停处置或者许可限期内需要终止处置经营活动的，应当按照与市容环境卫生主管部门签订的经营协议办理。
条件义务
-/
def check_1532cc55f251_34 : Clause := .duty "因设施检修、调整等事由暂停处置或者许可限期内需要终止处置经营活动的" "" "按照与市容环境卫生主管部门签订的经营协议办理"
theorem rule_1532cc55f251_34 (f : Key → Fact) :
    evaluate check_1532cc55f251_34 f = .opposed ↔ Opposed check_1532cc55f251_34 f :=
  opposed_iff _ _
example : probes check_1532cc55f251_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第三十五条（节选）　实行就近就地处置的，应当符合环境污染防治相关要求。
条件义务
-/
def check_1532cc55f251_35 : Clause := .duty "实行就近就地处置的" "" "符合环境污染防治相关要求"
theorem rule_1532cc55f251_35 (f : Key → Fact) :
    evaluate check_1532cc55f251_35 f = .opposed ↔ Opposed check_1532cc55f251_35 f :=
  opposed_iff _ _
example : probes check_1532cc55f251_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第六条（节选）　劝阻和制止无效的，应当及时报告水行政主管部门依法处理。
条件义务
-/
def check_786be5bc8a2a_6 : Clause := .duty "劝阻和制止无效的" "" "及时报告水行政主管部门依法处理"
theorem rule_786be5bc8a2a_6 (f : Key → Fact) :
    evaluate check_786be5bc8a2a_6 f = .opposed ↔ Opposed check_786be5bc8a2a_6 f :=
  opposed_iff _ _
example : probes check_786be5bc8a2a_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
