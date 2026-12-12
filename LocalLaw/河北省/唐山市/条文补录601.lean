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

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第二十条（节选）　县级人民政府在承办诉求时，不得将县级人民政府工作部门职责范围内的诉求交由乡镇人民政府、街道办事处承办；
分句条件禁止
-/
def check_1880feb9a82f_20 : Branch := ⟨.b, "县级人民政府在承办诉求时", "", "将县级人民政府工作部门职责范围内的诉求交由乡镇人民政府、街道办事处承办", ""⟩
theorem rule_1880feb9a82f_20 (e) :
    evaluate check_1880feb9a82f_20 e = .opposed ↔ Violated check_1880feb9a82f_20 e :=
  conflict_iff _ _
example : tests check_1880feb9a82f_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第二十三条（节选）　承办单位对承办诉求工单有异议的，应当在一个工作日内向12345热线工作机构申请退单，并说明依据、理由和转办建议；
条件下的两项义务
-/
def check_1880feb9a82f_23 : Branch := ⟨.dd, "承办单位对承办诉求工单有异议的", "", "在一个工作日内向12345热线工作机构申请退单", "说明依据、理由和转办建议"⟩
theorem rule_1880feb9a82f_23 (e) :
    evaluate check_1880feb9a82f_23 e = .opposed ↔ Violated check_1880feb9a82f_23 e :=
  conflict_iff _ _
example : tests check_1880feb9a82f_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第三十八条（节选）　由于超出法律法规规定、受到政策等客观条件限制、诉求人期望过高等原因导致差评的，承办单位应当向诉求人耐心解释、积极引导、争取理解。
分句条件义务
-/
def check_1880feb9a82f_38 : Branch := ⟨.d, "由于超出法律法规规定、受到政策等客观条件限制、诉求人期望过高等原因导致差评的", "承办单位", "向诉求人耐心解释、积极引导、争取理解", ""⟩
theorem rule_1880feb9a82f_38 (e) :
    evaluate check_1880feb9a82f_38 e = .opposed ↔ Violated check_1880feb9a82f_38 e :=
  conflict_iff _ _
example : tests check_1880feb9a82f_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第七条（节选）　已经在线收取规范化电子材料的，不得要求申请人再提供纸质材料；
分句条件禁止
-/
def check_e0e297951f33_7 : Branch := ⟨.b, "已经在线收取规范化电子材料的", "", "要求申请人再提供纸质材料", ""⟩
theorem rule_e0e297951f33_7 (e) :
    evaluate check_e0e297951f33_7 e = .opposed ↔ Violated check_e0e297951f33_7 e :=
  conflict_iff _ _
example : tests check_e0e297951f33_7 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第十三条（节选）　投资主管部门审批景区等重大旅游建设项目时，应当告知旅游主管部门；
分句条件义务
-/
def check_7d91180beef9_13 : Branch := ⟨.d, "投资主管部门审批景区等重大旅游建设项目时", "", "告知旅游主管部门", ""⟩
theorem rule_7d91180beef9_13 (e) :
    evaluate check_7d91180beef9_13 e = .opposed ↔ Violated check_7d91180beef9_13 e :=
  conflict_iff _ _
example : tests check_7d91180beef9_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第三十八条（节选）　旅游者的人身、财产安全受到威胁或者侵害时，旅游经营者及其从业人员应当及时采取必要的处置措施，并同时报告当地公安和旅游等有关部门。
条件下的两项义务
-/
def check_7d91180beef9_38 : Branch := ⟨.dd, "旅游者的人身、财产安全受到威胁或者侵害时", "旅游经营者及其从业人员", "及时采取必要的处置措施", "同时报告当地公安和旅游等有关部门"⟩
theorem rule_7d91180beef9_38 (e) :
    evaluate check_7d91180beef9_38 e = .opposed ↔ Violated check_7d91180beef9_38 e :=
  conflict_iff _ _
example : tests check_7d91180beef9_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第三十九条（节选）　当旅游者数量达到核定最大承载量的80%时，应当及时采取交通调控、入口调控等措施控制旅游者流量；
分句条件义务
-/
def check_7d91180beef9_39 : Branch := ⟨.d, "当旅游者数量达到核定最大承载量的80%时", "", "及时采取交通调控、入口调控等措施控制旅游者流量", ""⟩
theorem rule_7d91180beef9_39 (e) :
    evaluate check_7d91180beef9_39 e = .opposed ↔ Violated check_7d91180beef9_39 e :=
  conflict_iff _ _
example : tests check_7d91180beef9_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第四十九条（节选）　通过电子商务平台（企业网站）经营旅游业务的，应当取得经营资质、营业执照、经营许可，并在其网站主页的显著位置标明上述信息。
条件下的两项义务
-/
def check_7d91180beef9_49 : Branch := ⟨.dd, "通过电子商务平台（企业网站）经营旅游业务的", "", "取得经营资质、营业执照、经营许可", "在其网站主页的显著位置标明上述信息"⟩
theorem rule_7d91180beef9_49 (e) :
    evaluate check_7d91180beef9_49 e = .opposed ↔ Violated check_7d91180beef9_49 e :=
  conflict_iff _ _
example : tests check_7d91180beef9_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第二十一条（节选）　任何单位和个人不得擅自改变公共健身设施的建设项目和功能，不得缩小其建设规模和降低其用地指标。
两项禁止
-/
def check_3a09da08384f_21 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变公共健身设施的建设项目和功能", "缩小其建设规模和降低其用地指标"⟩
theorem rule_3a09da08384f_21 (e) :
    evaluate check_3a09da08384f_21 e = .opposed ↔ Violated check_3a09da08384f_21 e :=
  conflict_iff _ _
example : tests check_3a09da08384f_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第三十五条（节选）　对因承担政府指令性运输任务造成经济损失的，应当依法给予补偿。
分句条件义务
-/
def check_339beb2e424b_35 : Branch := ⟨.d, "对因承担政府指令性运输任务造成经济损失的", "", "依法给予补偿", ""⟩
theorem rule_339beb2e424b_35 (e) :
    evaluate check_339beb2e424b_35 e = .opposed ↔ Violated check_339beb2e424b_35 e :=
  conflict_iff _ _
example : tests check_339beb2e424b_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第六条（节选）　确需变更的，应当按照规定的程序重新报送批准。
分句条件义务
-/
def check_314aa3062457_6 : Branch := ⟨.d, "确需变更的", "", "按照规定的程序重新报送批准", ""⟩
theorem rule_314aa3062457_6 (e) :
    evaluate check_314aa3062457_6 e = .opposed ↔ Violated check_314aa3062457_6 e :=
  conflict_iff _ _
example : tests check_314aa3062457_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第三十七条（节选）　对有关专门委员会的重要意见没有采纳的，应当说明情况；
分句条件义务
-/
def check_f42f8f9dbd44_37 : Branch := ⟨.d, "对有关专门委员会的重要意见没有采纳的", "", "说明情况", ""⟩
theorem rule_f42f8f9dbd44_37 (e) :
    evaluate check_f42f8f9dbd44_37 e = .opposed ↔ Violated check_f42f8f9dbd44_37 e :=
  conflict_iff _ _
example : tests check_f42f8f9dbd44_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第十一条（节选）　确需修改的，应当依照法定程序和权限进行。
分句条件义务
-/
def check_67ab0d795a1d_11 : Branch := ⟨.d, "确需修改的", "", "依照法定程序和权限进行", ""⟩
theorem rule_67ab0d795a1d_11 (e) :
    evaluate check_67ab0d795a1d_11 e = .opposed ↔ Violated check_67ab0d795a1d_11 e :=
  conflict_iff _ _
example : tests check_67ab0d795a1d_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第三十四条（节选）　纳入当年改造计划范围内的，产权单位和个人不得新建、扩建建设项目；
分句条件禁止
-/
def check_67ab0d795a1d_34 : Branch := ⟨.b, "纳入当年改造计划范围内的", "产权单位和个人", "新建、扩建建设项目", ""⟩
theorem rule_67ab0d795a1d_34 (e) :
    evaluate check_67ab0d795a1d_34 e = .opposed ↔ Violated check_67ab0d795a1d_34 e :=
  conflict_iff _ _
example : tests check_67ab0d795a1d_34 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第五十八条（节选）　确需占用农用地的，应当首先依照《中华人民共和国土地管理法》有关规定办理农用地转用审批手续。
分句条件义务
-/
def check_67ab0d795a1d_58 : Branch := ⟨.d, "确需占用农用地的", "", "首先依照《中华人民共和国土地管理法》有关规定办理农用地转用审批手续", ""⟩
theorem rule_67ab0d795a1d_58 (e) :
    evaluate check_67ab0d795a1d_58 e = .opposed ↔ Violated check_67ab0d795a1d_58 e :=
  conflict_iff _ _
example : tests check_67ab0d795a1d_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第七十条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_67ab0d795a1d_70 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_67ab0d795a1d_70 (e) :
    evaluate check_67ab0d795a1d_70 e = .opposed ↔ Violated check_67ab0d795a1d_70 e :=
  conflict_iff _ _
example : tests check_67ab0d795a1d_70 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第十八条（节选）　城市供水工程竣工后，应当按照国家和省有关规定组织验收；
分句条件义务
-/
def check_8f7c494d0a49_18 : Branch := ⟨.d, "城市供水工程竣工后", "", "按照国家和省有关规定组织验收", ""⟩
theorem rule_8f7c494d0a49_18 (e) :
    evaluate check_8f7c494d0a49_18 e = .opposed ↔ Violated check_8f7c494d0a49_18 e :=
  conflict_iff _ _
example : tests check_8f7c494d0a49_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第二十九条（节选）　取水期间水价发生变化的，应当分别计算。
分句条件义务
-/
def check_8f7c494d0a49_29 : Branch := ⟨.d, "取水期间水价发生变化的", "", "分别计算", ""⟩
theorem rule_8f7c494d0a49_29 (e) :
    evaluate check_8f7c494d0a49_29 e = .opposed ↔ Violated check_8f7c494d0a49_29 e :=
  conflict_iff _ _
example : tests check_8f7c494d0a49_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第四十四条（节选）　新建、改建、扩建的工程项目用水水压、水量要求超过供水管网的供水能力时，应当配套建设二次供水设施；
分句条件义务
-/
def check_8f7c494d0a49_44 : Branch := ⟨.d, "新建、改建、扩建的工程项目用水水压、水量要求超过供水管网的供水能力时", "", "配套建设二次供水设施", ""⟩
theorem rule_8f7c494d0a49_44 (e) :
    evaluate check_8f7c494d0a49_44 e = .opposed ↔ Violated check_8f7c494d0a49_44 e :=
  conflict_iff _ _
example : tests check_8f7c494d0a49_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第七条（节选）　单位和个人应当尊重城市市容和环境卫生工作人员的劳动，不得妨碍、阻挠城市市容和环境卫生工作人员履行职务。
义务与禁止
-/
def check_2c9bd2872cb0_7 : Branch := ⟨.db, "", "单位和个人", "尊重城市市容和环境卫生工作人员的劳动", "妨碍、阻挠城市市容和环境卫生工作人员履行职务"⟩
theorem rule_2c9bd2872cb0_7 (e) :
    evaluate check_2c9bd2872cb0_7 e = .opposed ↔ Violated check_2c9bd2872cb0_7 e :=
  conflict_iff _ _
example : tests check_2c9bd2872cb0_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第十一条（节选）　在保修范围和保修期限内出现工程质量问题的，施工单位或者其他有关责任单位应当履行保修义务，并对造成的损失承担赔偿责任。
条件下的两项义务
-/
def check_935e61382b9c_11 : Branch := ⟨.dd, "在保修范围和保修期限内出现工程质量问题的", "施工单位或者其他有关责任单位", "履行保修义务", "对造成的损失承担赔偿责任"⟩
theorem rule_935e61382b9c_11 (e) :
    evaluate check_935e61382b9c_11 e = .opposed ↔ Violated check_935e61382b9c_11 e :=
  conflict_iff _ _
example : tests check_935e61382b9c_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第十五条（节选）　单位或者个人需要占用或者挖掘城市道路的，应当按照规定持自然资源和规划部门的批准文件和有关的技术资料到行政审批部门办理审批手续；
分句条件义务
-/
def check_935e61382b9c_15 : Branch := ⟨.d, "单位或者个人需要占用或者挖掘城市道路的", "", "按照规定持自然资源和规划部门的批准文件和有关的技术资料到行政审批部门办理审批手续", ""⟩
theorem rule_935e61382b9c_15 (e) :
    evaluate check_935e61382b9c_15 e = .opposed ↔ Violated check_935e61382b9c_15 e :=
  conflict_iff _ _
example : tests check_935e61382b9c_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第十九条（节选）　占用终止或者掘路工程竣工后，占用、挖掘单位应当在批准的期限内清理现场，通知市政工程设施主管部门检查验收。
分句条件义务
-/
def check_935e61382b9c_19 : Branch := ⟨.d, "占用终止或者掘路工程竣工后", "占用、挖掘单位", "在批准的期限内清理现场，通知市政工程设施主管部门检查验收", ""⟩
theorem rule_935e61382b9c_19 (e) :
    evaluate check_935e61382b9c_19 e = .opposed ↔ Violated check_935e61382b9c_19 e :=
  conflict_iff _ _
example : tests check_935e61382b9c_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第二十四条（节选）　利用桥体架设各种管线及其他设施的，应当按照规定持自然资源和规划部门的批准文件和有关技术资料，到行政审批部门办理占用审批手续。
分句条件义务
-/
def check_935e61382b9c_24 : Branch := ⟨.d, "利用桥体架设各种管线及其他设施的", "", "按照规定持自然资源和规划部门的批准文件和有关技术资料，到行政审批部门办理占用审批手续", ""⟩
theorem rule_935e61382b9c_24 (e) :
    evaluate check_935e61382b9c_24 e = .opposed ↔ Violated check_935e61382b9c_24 e :=
  conflict_iff _ _
example : tests check_935e61382b9c_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第十六条（节选）　招募时，应当向志愿者公布与志愿服务项目有关的真实、准确、完整的信息，并告知在志愿服务过程中可能出现的风险。
条件下的两项义务
-/
def check_871dc37d252a_16 : Branch := ⟨.dd, "招募时", "", "向志愿者公布与志愿服务项目有关的真实、准确、完整的信息", "告知在志愿服务过程中可能出现的风险"⟩
theorem rule_871dc37d252a_16 (e) :
    evaluate check_871dc37d252a_16 e = .opposed ↔ Violated check_871dc37d252a_16 e :=
  conflict_iff _ _
example : tests check_871dc37d252a_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第十九条（节选）　任何组织和个人不得强行指派志愿服务组织提供服务，不得强迫他人从事志愿服务活动。
两项禁止
-/
def check_871dc37d252a_19 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派志愿服务组织提供服务", "强迫他人从事志愿服务活动"⟩
theorem rule_871dc37d252a_19 (e) :
    evaluate check_871dc37d252a_19 e = .opposed ↔ Violated check_871dc37d252a_19 e :=
  conflict_iff _ _
example : tests check_871dc37d252a_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第二十二条（节选）　不能提供志愿服务的，应当及时答复申请人。
分句条件义务
-/
def check_871dc37d252a_22 : Branch := ⟨.d, "不能提供志愿服务的", "", "及时答复申请人", ""⟩
theorem rule_871dc37d252a_22 (e) :
    evaluate check_871dc37d252a_22 e = .opposed ↔ Violated check_871dc37d252a_22 e :=
  conflict_iff _ _
example : tests check_871dc37d252a_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第三十五条（节选）　志愿服务组织工作人员在工作中有违法行为的，应当依法承担相应的法律责任；
分句条件义务
-/
def check_871dc37d252a_35 : Branch := ⟨.d, "志愿服务组织工作人员在工作中有违法行为的", "", "依法承担相应的法律责任", ""⟩
theorem rule_871dc37d252a_35 (e) :
    evaluate check_871dc37d252a_35 e = .opposed ↔ Violated check_871dc37d252a_35 e :=
  conflict_iff _ _
example : tests check_871dc37d252a_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第十五条（节选）　购房人贷款的，放款机构应当将购房贷款直接转入监管账户。
分句条件义务
-/
def check_988c0010ec3c_15 : Branch := ⟨.d, "购房人贷款的", "放款机构", "将购房贷款直接转入监管账户", ""⟩
theorem rule_988c0010ec3c_15 (e) :
    evaluate check_988c0010ec3c_15 e = .opposed ↔ Violated check_988c0010ec3c_15 e :=
  conflict_iff _ _
example : tests check_988c0010ec3c_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第二十四条（节选）　房地产开发企业向购房人交付商品房时，应当提供住宅质量保证书和住宅使用说明书，并按照国家规定承担保修责任；
条件下的两项义务
-/
def check_988c0010ec3c_24 : Branch := ⟨.dd, "房地产开发企业向购房人交付商品房时", "", "提供住宅质量保证书和住宅使用说明书", "按照国家规定承担保修责任"⟩
theorem rule_988c0010ec3c_24 (e) :
    evaluate check_988c0010ec3c_24 e = .opposed ↔ Violated check_988c0010ec3c_24 e :=
  conflict_iff _ _
example : tests check_988c0010ec3c_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第三十三条（节选）　属于违法行为的，应当及时报告有关行政执法部门，并协助取证。
条件下的两项义务
-/
def check_0630051f09c8_33 : Branch := ⟨.dd, "属于违法行为的", "", "及时报告有关行政执法部门", "协助取证"⟩
theorem rule_0630051f09c8_33 (e) :
    evaluate check_0630051f09c8_33 e = .opposed ↔ Violated check_0630051f09c8_33 e :=
  conflict_iff _ _
example : tests check_0630051f09c8_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第十一条（节选）　发掘结束后，应当及时向市文化行政管理部门提交发掘工作报告，并附发掘资料和出土文物（含重要遗迹）清单。
条件下的两项义务
-/
def check_c63d367dcba8_11 : Branch := ⟨.dd, "发掘结束后", "", "及时向市文化行政管理部门提交发掘工作报告", "附发掘资料和出土文物（含重要遗迹）清单"⟩
theorem rule_c63d367dcba8_11 (e) :
    evaluate check_c63d367dcba8_11 e = .opposed ↔ Violated check_c63d367dcba8_11 e :=
  conflict_iff _ _
example : tests check_c63d367dcba8_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第十六条（节选）　移交时，应当按收购价格加一定比例的拣选费作价。
分句条件义务
-/
def check_c63d367dcba8_16 : Branch := ⟨.d, "移交时", "", "按收购价格加一定比例的拣选费作价", ""⟩
theorem rule_c63d367dcba8_16 (e) :
    evaluate check_c63d367dcba8_16 e = .opposed ↔ Violated check_c63d367dcba8_16 e :=
  conflict_iff _ _
example : tests check_c63d367dcba8_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第九条（节选）　需要提前或者推迟移交档案的，应当经同级档案行政管理部门批准。
分句条件义务
-/
def check_1ee9238dac74_9 : Branch := ⟨.d, "需要提前或者推迟移交档案的", "", "经同级档案行政管理部门批准", ""⟩
theorem rule_1ee9238dac74_9 (e) :
    evaluate check_1ee9238dac74_9 e = .opposed ↔ Violated check_1ee9238dac74_9 e :=
  conflict_iff _ _
example : tests check_1ee9238dac74_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第二十七条（节选）　对水利工程造成损失的，应当依法赔偿损失。
分句条件义务
-/
def check_1e9999bb8be1_27 : Branch := ⟨.d, "对水利工程造成损失的", "", "依法赔偿损失", ""⟩
theorem rule_1e9999bb8be1_27 (e) :
    evaluate check_1e9999bb8be1_27 e = .opposed ↔ Violated check_1e9999bb8be1_27 e :=
  conflict_iff _ _
example : tests check_1e9999bb8be1_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
原文节选
第七条（节选）　对制止无效的，应当向消防救援机构或者公安派出所报告并协助处理。
分句条件义务
-/
def check_aabb976844c2_7 : Branch := ⟨.d, "对制止无效的", "", "向消防救援机构或者公安派出所报告并协助处理", ""⟩
theorem rule_aabb976844c2_7 (e) :
    evaluate check_aabb976844c2_7 e = .opposed ↔ Violated check_aabb976844c2_7 e :=
  conflict_iff _ _
example : tests check_aabb976844c2_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第三十八条（节选）　被检查单位的负责人拒绝签字的，监督检查人员应当将情况记录在案。
分句条件义务
-/
def check_931d96bd138a_38 : Branch := ⟨.d, "被检查单位的负责人拒绝签字的", "监督检查人员", "将情况记录在案", ""⟩
theorem rule_931d96bd138a_38 (e) :
    evaluate check_931d96bd138a_38 e = .opposed ↔ Violated check_931d96bd138a_38 e :=
  conflict_iff _ _
example : tests check_931d96bd138a_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第十六条（节选）　建设单位销售房屋时，应当公示物业管理区域内的物业共用部位、共用设施设备以及其他公共场所、公用设施，并在商品房买卖合同中予以明示。
条件下的两项义务
-/
def check_25c00395baee_16 : Branch := ⟨.dd, "建设单位销售房屋时", "", "公示物业管理区域内的物业共用部位、共用设施设备以及其他公共场所、公用设施", "在商品房买卖合同中予以明示"⟩
theorem rule_25c00395baee_16 (e) :
    evaluate check_25c00395baee_16 e = .opposed ↔ Violated check_25c00395baee_16 e :=
  conflict_iff _ _
example : tests check_25c00395baee_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第三十九条（节选）　规定时间内未组织的，街道办事处、乡镇人民政府应当予以督促；
分句条件义务
-/
def check_25c00395baee_39 : Branch := ⟨.d, "规定时间内未组织的", "街道办事处、乡镇人民政府", "予以督促", ""⟩
theorem rule_25c00395baee_39 (e) :
    evaluate check_25c00395baee_39 e = .opposed ↔ Violated check_25c00395baee_39 e :=
  conflict_iff _ _
example : tests check_25c00395baee_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第三十二条（节选）　给患者健康造成损害的，应当依法赔偿。
分句条件义务
-/
def check_effd397e1e1c_32 : Branch := ⟨.d, "给患者健康造成损害的", "", "依法赔偿", ""⟩
theorem rule_effd397e1e1c_32 (e) :
    evaluate check_effd397e1e1c_32 e = .opposed ↔ Violated check_effd397e1e1c_32 e :=
  conflict_iff _ _
example : tests check_effd397e1e1c_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第十七条（节选）　公共信用信息提供主体发现其提供的信息存在错误、遗漏的，应当及时更正，并将更正后的信息及时报送市社会信用主管部门。
条件下的两项义务
-/
def check_a34b40b41280_17 : Branch := ⟨.dd, "公共信用信息提供主体发现其提供的信息存在错误、遗漏的", "", "及时更正", "将更正后的信息及时报送市社会信用主管部门"⟩
theorem rule_a34b40b41280_17 (e) :
    evaluate check_a34b40b41280_17 e = .opposed ↔ Violated check_a34b40b41280_17 e :=
  conflict_iff _ _
example : tests check_a34b40b41280_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第四十六条（节选）　查询他人信用状况的，应当获得信用主体的授权，并提供有效身份证明和授权证明。
条件下的两项义务
-/
def check_a34b40b41280_46 : Branch := ⟨.dd, "查询他人信用状况的", "", "获得信用主体的授权", "提供有效身份证明和授权证明"⟩
theorem rule_a34b40b41280_46 (e) :
    evaluate check_a34b40b41280_46 e = .opposed ↔ Violated check_a34b40b41280_46 e :=
  conflict_iff _ _
example : tests check_a34b40b41280_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第十三条（节选）　企业尚未建立工会的，首席代表应当从协商代表中推举产生；
分句条件义务
-/
def check_eebbfd0624f9_13 : Branch := ⟨.d, "企业尚未建立工会的", "首席代表", "从协商代表中推举产生", ""⟩
theorem rule_eebbfd0624f9_13 (e) :
    evaluate check_eebbfd0624f9_13 e = .opposed ↔ Violated check_eebbfd0624f9_13 e :=
  conflict_iff _ _
example : tests check_eebbfd0624f9_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第四十三条（节选）　不能恢复工作的或者协商代表本人不同意恢复工作的，企业应当按照劳动合同法第四十七条规定的标准支付经济补偿金，并给予本人上年年收入二倍的赔偿金。
条件下的两项义务
-/
def check_eebbfd0624f9_43 : Branch := ⟨.dd, "不能恢复工作的或者协商代表本人不同意恢复工作的", "企业", "按照劳动合同法第四十七条规定的标准支付经济补偿金", "给予本人上年年收入二倍的赔偿金"⟩
theorem rule_eebbfd0624f9_43 (e) :
    evaluate check_eebbfd0624f9_43 e = .opposed ↔ Violated check_eebbfd0624f9_43 e :=
  conflict_iff _ _
example : tests check_eebbfd0624f9_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第三十七条（节选）　使用完毕或者自然灾害应急处置工作结束后，应当及时归还，并依法给予补偿。
条件下的两项义务
-/
def check_bd806be771ec_37 : Branch := ⟨.dd, "使用完毕或者自然灾害应急处置工作结束后", "", "及时归还", "依法给予补偿"⟩
theorem rule_bd806be771ec_37 (e) :
    evaluate check_bd806be771ec_37 e = .opposed ↔ Violated check_bd806be771ec_37 e :=
  conflict_iff _ _
example : tests check_bd806be771ec_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第四十二条（节选）　自然灾害应急救助阶段结束后，受灾地区人民政府应当对因灾无生活来源、无自救能力以及住房损毁严重无房可住的受灾人员给予过渡期生活救助，保障其基本生活需求。
分句条件义务
-/
def check_bd806be771ec_42 : Branch := ⟨.d, "自然灾害应急救助阶段结束后", "受灾地区人民政府", "对因灾无生活来源、无自救能力以及住房损毁严重无房可住的受灾人员给予过渡期生活救助，保障其基本生活需求", ""⟩
theorem rule_bd806be771ec_42 (e) :
    evaluate check_bd806be771ec_42 e = .opposed ↔ Violated check_bd806be771ec_42 e :=
  conflict_iff _ _
example : tests check_bd806be771ec_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第十四条（节选）　已纳入本市地震监测台网的台站、监测点正式运行后，不得擅自中止或者终止运行；
分句条件禁止
-/
def check_514c960d3cd1_14 : Branch := ⟨.b, "已纳入本市地震监测台网的台站、监测点正式运行后", "", "擅自中止或者终止运行", ""⟩
theorem rule_514c960d3cd1_14 (e) :
    evaluate check_514c960d3cd1_14 e = .opposed ↔ Violated check_514c960d3cd1_14 e :=
  conflict_iff _ _
example : tests check_514c960d3cd1_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第十九条（节选）　任何单位和个人不得违反规定擅自向社会散布地震预测预报意见，不得制造、传播地震谣言。
两项禁止
-/
def check_514c960d3cd1_19 : Branch := ⟨.bb, "", "任何单位和个人", "违反规定擅自向社会散布地震预测预报意见", "制造、传播地震谣言"⟩
theorem rule_514c960d3cd1_19 (e) :
    evaluate check_514c960d3cd1_19 e = .opposed ↔ Violated check_514c960d3cd1_19 e :=
  conflict_iff _ _
example : tests check_514c960d3cd1_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第十四条（节选）　确实无法避开的，市、县级人民政府及公安机关等有关部门应当采取相应的安全防护措施。
分句条件义务
-/
def check_481b91635ff2_14 : Branch := ⟨.d, "确实无法避开的", "市、县级人民政府及公安机关等有关部门", "采取相应的安全防护措施", ""⟩
theorem rule_481b91635ff2_14 (e) :
    evaluate check_481b91635ff2_14 e = .opposed ↔ Violated check_481b91635ff2_14 e :=
  conflict_iff _ _
example : tests check_481b91635ff2_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第二十七条（节选）　生态环境主管部门接到报告后，应当及时向本级人民政府报告，并抄送有关部门。
条件下的两项义务
-/
def check_481b91635ff2_27 : Branch := ⟨.dd, "生态环境主管部门接到报告后", "", "及时向本级人民政府报告", "抄送有关部门"⟩
theorem rule_481b91635ff2_27 (e) :
    evaluate check_481b91635ff2_27 e = .opposed ↔ Violated check_481b91635ff2_27 e :=
  conflict_iff _ _
example : tests check_481b91635ff2_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第二十八条（节选）　发生饮用水水源污染事故后，所在地人民政府应当及时启动污染事故应急预案；
分句条件义务
-/
def check_481b91635ff2_28 : Branch := ⟨.d, "发生饮用水水源污染事故后", "所在地人民政府", "及时启动污染事故应急预案", ""⟩
theorem rule_481b91635ff2_28 (e) :
    evaluate check_481b91635ff2_28 e = .opposed ↔ Violated check_481b91635ff2_28 e :=
  conflict_iff _ _
example : tests check_481b91635ff2_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第二十条（节选）　学校应当关心、爱护未成年学生，不得因家庭、身体、心理、学习能力等情况歧视学生。
义务与禁止
-/
def check_81ba530044de_20 : Branch := ⟨.db, "", "学校", "关心、爱护未成年学生", "因家庭、身体、心理、学习能力等情况歧视学生"⟩
theorem rule_81ba530044de_20 (e) :
    evaluate check_81ba530044de_20 e = .opposed ↔ Violated check_81ba530044de_20 e :=
  conflict_iff _ _
example : tests check_81ba530044de_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第二十五条（节选）　无法与其父母或者其他监护人、学校取得联系的，应当护送未成年人到救助保护机构接受救助。
分句条件义务
-/
def check_81ba530044de_25 : Branch := ⟨.d, "无法与其父母或者其他监护人、学校取得联系的", "", "护送未成年人到救助保护机构接受救助", ""⟩
theorem rule_81ba530044de_25 (e) :
    evaluate check_81ba530044de_25 e = .opposed ↔ Violated check_81ba530044de_25 e :=
  conflict_iff _ _
example : tests check_81ba530044de_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第四十六条（节选）　公安机关、人民检察院、人民法院发现未成年人的父母或者其他监护人不依法履行监护职责的，应当对其进行批评教育，并责令改正；
条件下的两项义务
-/
def check_81ba530044de_46 : Branch := ⟨.dd, "公安机关、人民检察院、人民法院发现未成年人的父母或者其他监护人不依法履行监护职责的", "", "对其进行批评教育", "责令改正"⟩
theorem rule_81ba530044de_46 (e) :
    evaluate check_81ba530044de_46 e = .opposed ↔ Violated check_81ba530044de_46 e :=
  conflict_iff _ _
example : tests check_81ba530044de_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
