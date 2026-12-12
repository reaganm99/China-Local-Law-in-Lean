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

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第三十二条（节选）　塞罕坝机械林场周边区域森林草原的管理机构、乡（镇）人民政府及其所辖村民委员会应当按照规定编制森林草原火灾应急预案，并报上级人民政府备案。
并列义务
-/
def check_53829ec33b70_32 : Clause := .both "塞罕坝机械林场周边区域森林草原的管理机构、乡（镇）人民政府及其所辖村民委员会" "按照规定编制森林草原火灾应急预案" "报上级人民政府备案"
theorem rule_53829ec33b70_32 (f : Key → Fact) :
    evaluate check_53829ec33b70_32 f = .opposed ↔ Opposed check_53829ec33b70_32 f :=
  opposed_iff _ _
example : probes check_53829ec33b70_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第四条（节选）　确需改变用途的，应当由省人民政府报国务院批准。
条件义务
-/
def check_110a8015eabd_4 : Clause := .duty "确需改变用途的" "" "由省人民政府报国务院批准"
theorem rule_110a8015eabd_4 (f : Key → Fact) :
    evaluate check_110a8015eabd_4 f = .opposed ↔ Opposed check_110a8015eabd_4 f :=
  opposed_iff _ _
example : probes check_110a8015eabd_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第三十六条（节选）　电子商务平台经营者发现平台内经营者专利侵权、假冒专利行为的，应当依法及时采取措施。
条件义务
-/
def check_d0d27f7af7c3_36 : Clause := .duty "电子商务平台经营者发现平台内经营者专利侵权、假冒专利行为的" "" "依法及时采取措施"
theorem rule_d0d27f7af7c3_36 (f : Key → Fact) :
    evaluate check_d0d27f7af7c3_36 f = .opposed ↔ Opposed check_d0d27f7af7c3_36 f :=
  opposed_iff _ _
example : probes check_d0d27f7af7c3_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第九十二条（节选）　有关单位应当及时进行调查核实，并依法予以处理。
并列义务
-/
def check_8d090338a9f8_92 : Clause := .both "有关单位" "及时进行调查核实" "依法予以处理"
theorem rule_8d090338a9f8_92 (f : Key → Fact) :
    evaluate check_8d090338a9f8_92 f = .opposed ↔ Opposed check_8d090338a9f8_92 f :=
  opposed_iff _ _
example : probes check_8d090338a9f8_92 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第二十二条（节选）　由两个以上单位分别办理的，各有关承办单位应当依照各自职责分别做好答复工作。
条件义务
-/
def check_4a7ff8c618e2_22 : Clause := .duty "由两个以上单位分别办理的" "各有关承办单位" "依照各自职责分别做好答复工作"
theorem rule_4a7ff8c618e2_22 (f : Key → Fact) :
    evaluate check_4a7ff8c618e2_22 f = .opposed ↔ Opposed check_4a7ff8c618e2_22 f :=
  opposed_iff _ _
example : probes check_4a7ff8c618e2_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第二十五条（节选）　举报线索经查证属实的，有关部门应当按照规定对举报人给予奖励。
条件义务
-/
def check_0f9c5f9df0f8_25 : Clause := .duty "举报线索经查证属实的" "有关部门" "按照规定对举报人给予奖励"
theorem rule_0f9c5f9df0f8_25 (f : Key → Fact) :
    evaluate check_0f9c5f9df0f8_25 f = .opposed ↔ Opposed check_0f9c5f9df0f8_25 f :=
  opposed_iff _ _
example : probes check_0f9c5f9df0f8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第十三条（节选）　难以鉴定的，审判机关、检察机关应当结合案件其他证据以及行政执法机关的意见、专家意见等予以合理确定。
条件义务
-/
def check_8d9f8ee866f8_13 : Clause := .duty "难以鉴定的" "审判机关、检察机关" "结合案件其他证据以及行政执法机关的意见、专家意见等予以合理确定"
theorem rule_8d9f8ee866f8_13 (f : Key → Fact) :
    evaluate check_8d9f8ee866f8_13 f = .opposed ↔ Opposed check_8d9f8ee866f8_13 f :=
  opposed_iff _ _
example : probes check_8d9f8ee866f8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第十五条（节选）　对需要组织生态修复等协助执行事项的，应当及时通知相关行政机关。
条件义务
-/
def check_8d9f8ee866f8_15 : Clause := .duty "对需要组织生态修复等协助执行事项的" "" "及时通知相关行政机关"
theorem rule_8d9f8ee866f8_15 (f : Key → Fact) :
    evaluate check_8d9f8ee866f8_15 f = .opposed ↔ Opposed check_8d9f8ee866f8_15 f :=
  opposed_iff _ _
example : probes check_8d9f8ee866f8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第八条（节选）　已经检测又经调和或者与其他燃油混装的，应当重新送检。
条件义务
-/
def check_af2fb4a244c4_8 : Clause := .duty "已经检测又经调和或者与其他燃油混装的" "" "重新送检"
theorem rule_af2fb4a244c4_8 (f : Key → Fact) :
    evaluate check_af2fb4a244c4_8 f = .opposed ↔ Opposed check_af2fb4a244c4_8 f :=
  opposed_iff _ _
example : probes check_af2fb4a244c4_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第九条（节选）　船舶燃油供给单位应当如实填写燃油供受单证，并向船舶提供船舶燃油供受单证和燃油样品。
并列义务
-/
def check_af2fb4a244c4_9 : Clause := .both "船舶燃油供给单位" "如实填写燃油供受单证" "向船舶提供船舶燃油供受单证和燃油样品"
theorem rule_af2fb4a244c4_9 (f : Key → Fact) :
    evaluate check_af2fb4a244c4_9 f = .opposed ↔ Opposed check_af2fb4a244c4_9 f :=
  opposed_iff _ _
example : probes check_af2fb4a244c4_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第二十三条（节选）　因病或者其他特殊原因不能列席的，应当参照代表请假规定请假。
条件义务
-/
def check_e331197abdc3_23 : Clause := .duty "因病或者其他特殊原因不能列席的" "" "参照代表请假规定请假"
theorem rule_e331197abdc3_23 (f : Key → Fact) :
    evaluate check_e331197abdc3_23 f = .opposed ↔ Opposed check_e331197abdc3_23 f :=
  opposed_iff _ _
example : probes check_e331197abdc3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第五十九条（节选）　提供情况和材料的公民要求对情况、材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_e331197abdc3_59 : Clause := .duty "提供情况和材料的公民要求对情况、材料来源保密的" "调查委员会" "予以保密"
theorem rule_e331197abdc3_59 (f : Key → Fact) :
    evaluate check_e331197abdc3_59 f = .opposed ↔ Opposed check_e331197abdc3_59 f :=
  opposed_iff _ _
example : probes check_e331197abdc3_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第十二条（节选）　因战争等特殊情况需要平时使用人民防空工程的使用人停止使用人民防空工程的，应当无条件停止使用。
条件义务
-/
def check_a0f76a8a81c4_12 : Clause := .duty "因战争等特殊情况需要平时使用人民防空工程的使用人停止使用人民防空工程的" "" "无条件停止使用"
theorem rule_a0f76a8a81c4_12 (f : Key → Fact) :
    evaluate check_a0f76a8a81c4_12 f = .opposed ↔ Opposed check_a0f76a8a81c4_12 f :=
  opposed_iff _ _
example : probes check_a0f76a8a81c4_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第五十一条（节选）　职工代表和职工董事、职工监事以及工会工作人员本人不同意恢复工作的，企业应当给予本人年收入二倍的赔偿。
条件义务
-/
def check_0137303619b7_51 : Clause := .duty "职工代表和职工董事、职工监事以及工会工作人员本人不同意恢复工作的" "企业" "给予本人年收入二倍的赔偿"
theorem rule_0137303619b7_51 (f : Key → Fact) :
    evaluate check_0137303619b7_51 f = .opposed ↔ Opposed check_0137303619b7_51 f :=
  opposed_iff _ _
example : probes check_0137303619b7_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第四十七条（节选）　同一部门对经营主体实施多项检查的，应当合并进行。
条件义务
-/
def check_3fa898fd068d_47 : Clause := .duty "同一部门对经营主体实施多项检查的" "" "合并进行"
theorem rule_3fa898fd068d_47 (f : Key → Fact) :
    evaluate check_3fa898fd068d_47 f = .opposed ↔ Opposed check_3fa898fd068d_47 f :=
  opposed_iff _ _
example : probes check_3fa898fd068d_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第九条（节选）　已经投入使用的供热设备设施需要移交有关供热企业运营维护的，县级以上人民政府供热主管部门应当组织有关供热企业按照国家技术标准和规范进行验收。
条件义务
-/
def check_cd7fc4f3f073_9 : Clause := .duty "已经投入使用的供热设备设施需要移交有关供热企业运营维护的" "县级以上人民政府供热主管部门" "组织有关供热企业按照国家技术标准和规范进行验收"
theorem rule_cd7fc4f3f073_9 (f : Key → Fact) :
    evaluate check_cd7fc4f3f073_9 f = .opposed ↔ Opposed check_cd7fc4f3f073_9 f :=
  opposed_iff _ _
example : probes check_cd7fc4f3f073_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第十四条（节选）　连续停止供热二十四小时以上的，供热企业应当按照合同约定减收热费。
条件义务
-/
def check_cd7fc4f3f073_14 : Clause := .duty "连续停止供热二十四小时以上的" "供热企业" "按照合同约定减收热费"
theorem rule_cd7fc4f3f073_14 (f : Key → Fact) :
    evaluate check_cd7fc4f3f073_14 f = .opposed ↔ Opposed check_cd7fc4f3f073_14 f :=
  opposed_iff _ _
example : probes check_cd7fc4f3f073_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第十八条（节选）　热用户逾期不支付热费的，应当按照合同约定支付违约金。
条件义务
-/
def check_cd7fc4f3f073_18 : Clause := .duty "热用户逾期不支付热费的" "" "按照合同约定支付违约金"
theorem rule_cd7fc4f3f073_18 (f : Key → Fact) :
    evaluate check_cd7fc4f3f073_18 f = .opposed ↔ Opposed check_cd7fc4f3f073_18 f :=
  opposed_iff _ _
example : probes check_cd7fc4f3f073_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第四十三条（节选）　任何单位和个人在企业技术创新活动中泄露、窃取企业商业、技术秘密的，应当依法承担相应的法律责任。
条件义务
-/
def check_7f143edc13b5_43 : Clause := .duty "任何单位和个人在企业技术创新活动中泄露、窃取企业商业、技术秘密的" "" "依法承担相应的法律责任"
theorem rule_7f143edc13b5_43 (f : Key → Fact) :
    evaluate check_7f143edc13b5_43 f = .opposed ↔ Opposed check_7f143edc13b5_43 f :=
  opposed_iff _ _
example : probes check_7f143edc13b5_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第十三条（节选）　散装水泥、预拌混凝土和预拌砂浆生产企业符合国家有关资源综合利用、环境保护、节能节水等方面税收优惠政策的，应当享受相关税收优惠。
条件义务
-/
def check_9a942f8bab6c_13 : Clause := .duty "散装水泥、预拌混凝土和预拌砂浆生产企业符合国家有关资源综合利用、环境保护、节能节水等方面税收优惠政策的" "" "享受相关税收优惠"
theorem rule_9a942f8bab6c_13 (f : Key → Fact) :
    evaluate check_9a942f8bab6c_13 f = .opposed ↔ Opposed check_9a942f8bab6c_13 f :=
  opposed_iff _ _
example : probes check_9a942f8bab6c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第二十四条（节选）　通过协议定价的，应当在本单位公示科技成果名称和拟交易价格。
条件义务
-/
def check_71bf86719977_24 : Clause := .duty "通过协议定价的" "" "在本单位公示科技成果名称和拟交易价格"
theorem rule_71bf86719977_24 (f : Key → Fact) :
    evaluate check_71bf86719977_24 f = .opposed ↔ Opposed check_71bf86719977_24 f :=
  opposed_iff _ _
example : probes check_71bf86719977_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第十条（节选）　受理举报机关的工作人员与被举报人是近亲属或者与本案有利害关系的，必须回避。
条件义务
-/
def check_d731baccf2d4_10 : Clause := .duty "受理举报机关的工作人员与被举报人是近亲属或者与本案有利害关系的" "" "回避"
theorem rule_d731baccf2d4_10 (f : Key → Fact) :
    evaluate check_d731baccf2d4_10 f = .opposed ↔ Opposed check_d731baccf2d4_10 f :=
  opposed_iff _ _
example : probes check_d731baccf2d4_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第四十五条（节选）　对企业实施限制生产经营活动、责令停产停业、责令关闭的，应当严格依照法定权限、条件和程序进行。
条件义务
-/
def check_094226f769fc_45 : Clause := .duty "对企业实施限制生产经营活动、责令停产停业、责令关闭的" "" "严格依照法定权限、条件和程序进行"
theorem rule_094226f769fc_45 (f : Key → Fact) :
    evaluate check_094226f769fc_45 f = .opposed ↔ Opposed check_094226f769fc_45 f :=
  opposed_iff _ _
example : probes check_094226f769fc_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第三十六条（节选）　辅警与案件有直接利害关系或者有其他关系可能影响公正履行职责的，应当回避。
条件义务
-/
def check_b4cb86695b0f_36 : Clause := .duty "辅警与案件有直接利害关系或者有其他关系可能影响公正履行职责的" "" "回避"
theorem rule_b4cb86695b0f_36 (f : Key → Fact) :
    evaluate check_b4cb86695b0f_36 f = .opposed ↔ Opposed check_b4cb86695b0f_36 f :=
  opposed_iff _ _
example : probes check_b4cb86695b0f_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第三十七条（节选）　受理检举、控告的机关应当依法及时查处，并将查处结果告知检举人、控告人。
并列义务
-/
def check_b4cb86695b0f_37 : Clause := .both "受理检举、控告的机关" "依法及时查处" "将查处结果告知检举人、控告人"
theorem rule_b4cb86695b0f_37 (f : Key → Fact) :
    evaluate check_b4cb86695b0f_37 f = .opposed ↔ Opposed check_b4cb86695b0f_37 f :=
  opposed_iff _ _
example : probes check_b4cb86695b0f_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第三十条（节选）　养老机构发现老年人为疑似精神障碍患者的，应当依照精神卫生相关法律、法规的规定处理。
条件义务
-/
def check_12d8829bab6e_30 : Clause := .duty "养老机构发现老年人为疑似精神障碍患者的" "" "依照精神卫生相关法律、法规的规定处理"
theorem rule_12d8829bab6e_30 (f : Key → Fact) :
    evaluate check_12d8829bab6e_30 f = .opposed ↔ Opposed check_12d8829bab6e_30 f :=
  opposed_iff _ _
example : probes check_12d8829bab6e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第三十二条（节选）　老年人需要安置的，养老机构应当根据服务协议约定与老年人或者其代理人协商确定安置事宜。
条件义务
-/
def check_12d8829bab6e_32 : Clause := .duty "老年人需要安置的" "养老机构" "根据服务协议约定与老年人或者其代理人协商确定安置事宜"
theorem rule_12d8829bab6e_32 (f : Key → Fact) :
    evaluate check_12d8829bab6e_32 f = .opposed ↔ Opposed check_12d8829bab6e_32 f :=
  opposed_iff _ _
example : probes check_12d8829bab6e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第五十八条（节选）　养老服务机构变更或者终止的，应当依照规定到有关部门办理手续。
条件义务
-/
def check_12d8829bab6e_58 : Clause := .duty "养老服务机构变更或者终止的" "" "依照规定到有关部门办理手续"
theorem rule_12d8829bab6e_58 (f : Key → Fact) :
    evaluate check_12d8829bab6e_58 f = .opposed ↔ Opposed check_12d8829bab6e_58 f :=
  opposed_iff _ _
example : probes check_12d8829bab6e_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第三十二条（节选）　未取得操作证件的，不得驾驶操作拖拉机、联合收割机。
条件禁止
-/
def check_f7dd40b06231_32 : Clause := .ban "未取得操作证件的" "" "驾驶操作拖拉机、联合收割机"
theorem rule_f7dd40b06231_32 (f : Key → Fact) :
    evaluate check_f7dd40b06231_32 f = .opposed ↔ Opposed check_f7dd40b06231_32 f :=
  opposed_iff _ _
example : probes check_f7dd40b06231_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第二十条（节选）　乡、镇人民政府应当向达成流转意向的承包方提供统一文本格式的流转合同，并指导签订。
并列义务
-/
def check_178af47c225c_20 : Clause := .both "乡、镇人民政府" "向达成流转意向的承包方提供统一文本格式的流转合同" "指导签订"
theorem rule_178af47c225c_20 (f : Key → Fact) :
    evaluate check_178af47c225c_20 f = .opposed ↔ Opposed check_178af47c225c_20 f :=
  opposed_iff _ _
example : probes check_178af47c225c_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第二十一条（节选）　承包方自愿委托发包方或者其他组织和个人进行土地承包经营权流转的，应当出具书面委托书。
条件义务
-/
def check_178af47c225c_21 : Clause := .duty "承包方自愿委托发包方或者其他组织和个人进行土地承包经营权流转的" "" "出具书面委托书"
theorem rule_178af47c225c_21 (f : Key → Fact) :
    evaluate check_178af47c225c_21 f = .opposed ↔ Opposed check_178af47c225c_21 f :=
  opposed_iff _ _
example : probes check_178af47c225c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第三十六条（节选）　互换或者转让当事人要求土地承包经营权流转登记的，应当向县级人民政府申请登记。
条件义务
-/
def check_178af47c225c_36 : Clause := .duty "互换或者转让当事人要求土地承包经营权流转登记的" "" "向县级人民政府申请登记"
theorem rule_178af47c225c_36 (f : Key → Fact) :
    evaluate check_178af47c225c_36 f = .opposed ↔ Opposed check_178af47c225c_36 f :=
  opposed_iff _ _
example : probes check_178af47c225c_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第十一条（节选）　农民合作社名称、住所、成员、成员出资总额、业务范围、法定代表人发生变更的，应当依法办理变更登记手续。
条件义务
-/
def check_93c79d4d222c_11 : Clause := .duty "农民合作社名称、住所、成员、成员出资总额、业务范围、法定代表人发生变更的" "" "依法办理变更登记手续"
theorem rule_93c79d4d222c_11 (f : Key → Fact) :
    evaluate check_93c79d4d222c_11 f = .opposed ↔ Opposed check_93c79d4d222c_11 f :=
  opposed_iff _ _
example : probes check_93c79d4d222c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第十五条（节选）　用人单位应当建立包括农民工在内的全部职工名册、考勤记录等基础资料，并至少保存两年备查。
并列义务
-/
def check_452f45bcf5e9_15 : Clause := .both "用人单位" "建立包括农民工在内的全部职工名册、考勤记录等基础资料" "至少保存两年备查"
theorem rule_452f45bcf5e9_15 (f : Key → Fact) :
    evaluate check_452f45bcf5e9_15 f = .opposed ↔ Opposed check_452f45bcf5e9_15 f :=
  opposed_iff _ _
example : probes check_452f45bcf5e9_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第十八条（节选）　用人单位实行不定时工作制的，应当采用集中工作、集中休息、轮休调休、弹性工作时间等工作和休息方式。
条件义务
-/
def check_452f45bcf5e9_18 : Clause := .duty "用人单位实行不定时工作制的" "" "采用集中工作、集中休息、轮休调休、弹性工作时间等工作和休息方式"
theorem rule_452f45bcf5e9_18 (f : Key → Fact) :
    evaluate check_452f45bcf5e9_18 f = .opposed ↔ Opposed check_452f45bcf5e9_18 f :=
  opposed_iff _ _
example : probes check_452f45bcf5e9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第三十五条（节选）　未进行离岗职业健康检查的，用人单位不得解除劳动合同。
条件禁止
-/
def check_452f45bcf5e9_35 : Clause := .ban "未进行离岗职业健康检查的" "用人单位" "解除劳动合同"
theorem rule_452f45bcf5e9_35 (f : Key → Fact) :
    evaluate check_452f45bcf5e9_35 f = .opposed ↔ Opposed check_452f45bcf5e9_35 f :=
  opposed_iff _ _
example : probes check_452f45bcf5e9_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第五十二条（节选）　农民工因请求支付劳动报酬或者工伤赔偿申请法律援助的，各级法律援助机构应当积极提供法律援助。
条件义务
-/
def check_452f45bcf5e9_52 : Clause := .duty "农民工因请求支付劳动报酬或者工伤赔偿申请法律援助的" "各级法律援助机构" "积极提供法律援助"
theorem rule_452f45bcf5e9_52 (f : Key → Fact) :
    evaluate check_452f45bcf5e9_52 f = .opposed ↔ Opposed check_452f45bcf5e9_52 f :=
  opposed_iff _ _
example : probes check_452f45bcf5e9_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第五十七条（节选）　农民工违法解除劳动合同或者违反劳动合同约定给用人单位造成损失的，应当依法给予赔偿。
条件义务
-/
def check_452f45bcf5e9_57 : Clause := .duty "农民工违法解除劳动合同或者违反劳动合同约定给用人单位造成损失的" "" "依法给予赔偿"
theorem rule_452f45bcf5e9_57 (f : Key → Fact) :
    evaluate check_452f45bcf5e9_57 f = .opposed ↔ Opposed check_452f45bcf5e9_57 f :=
  opposed_iff _ _
example : probes check_452f45bcf5e9_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第十五条（节选）　县级以上人民政府发证机关应当依法受理、审查、发放动物防疫条件合格证，并将发放情况及时通报同级农业农村主管部门。
并列义务
-/
def check_91cccdceef71_15 : Clause := .both "县级以上人民政府发证机关" "依法受理、审查、发放动物防疫条件合格证" "将发放情况及时通报同级农业农村主管部门"
theorem rule_91cccdceef71_15 (f : Key → Fact) :
    evaluate check_91cccdceef71_15 f = .opposed ↔ Opposed check_91cccdceef71_15 f :=
  opposed_iff _ _
example : probes check_91cccdceef71_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第十九条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_91cccdceef71_19 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_91cccdceef71_19 (f : Key → Fact) :
    evaluate check_91cccdceef71_19 f = .opposed ↔ Opposed check_91cccdceef71_19 f :=
  opposed_iff _ _
example : probes check_91cccdceef71_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第二十六条（节选）　动物卫生监督机构应当根据动物养殖规模、分布和地域环境合理设置动物检疫申报点，并向社会公布动物检疫申报点、检疫范围和检疫对象。
并列义务
-/
def check_91cccdceef71_26 : Clause := .both "动物卫生监督机构" "根据动物养殖规模、分布和地域环境合理设置动物检疫申报点" "向社会公布动物检疫申报点、检疫范围和检疫对象"
theorem rule_91cccdceef71_26 (f : Key → Fact) :
    evaluate check_91cccdceef71_26 f = .opposed ↔ Opposed check_91cccdceef71_26 f :=
  opposed_iff _ _
example : probes check_91cccdceef71_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第三十条（节选）　通过铁路、航空、水路运输动物进入本省的，应当接受农业农村主管部门监督检查。
条件义务
-/
def check_91cccdceef71_30 : Clause := .duty "通过铁路、航空、水路运输动物进入本省的" "" "接受农业农村主管部门监督检查"
theorem rule_91cccdceef71_30 (f : Key → Fact) :
    evaluate check_91cccdceef71_30 f = .opposed ↔ Opposed check_91cccdceef71_30 f :=
  opposed_iff _ _
example : probes check_91cccdceef71_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第十二条（节选）　医疗机构应当对其医务人员进行医疗卫生法律、法规、规章和诊疗相关规范、常规的培训，并加强职业道德教育。
并列义务
-/
def check_fe38963de0b1_12 : Clause := .both "医疗机构" "对其医务人员进行医疗卫生法律、法规、规章和诊疗相关规范、常规的培训" "加强职业道德教育"
theorem rule_fe38963de0b1_12 (f : Key → Fact) :
    evaluate check_fe38963de0b1_12 f = .opposed ↔ Opposed check_fe38963de0b1_12 f :=
  opposed_iff _ _
example : probes check_fe38963de0b1_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第四十条（节选）　医患双方申请咨询专家、鉴定人员回避并且理由正当的，医疗损害鉴定机构应当予以调换。
条件义务
-/
def check_fe38963de0b1_40 : Clause := .duty "医患双方申请咨询专家、鉴定人员回避并且理由正当的" "医疗损害鉴定机构" "予以调换"
theorem rule_fe38963de0b1_40 (f : Key → Fact) :
    evaluate check_fe38963de0b1_40 f = .opposed ↔ Opposed check_fe38963de0b1_40 f :=
  opposed_iff _ _
example : probes check_fe38963de0b1_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第三十七条（节选）　明渠段沿线设区的市、县级人民政府公安等部门应当加强通过明渠段保护范围内的运输危险化学品车辆的管理，并采取有效安全防护措施。
并列义务
-/
def check_2d3df403292f_37 : Clause := .both "明渠段沿线设区的市、县级人民政府公安等部门" "加强通过明渠段保护范围内的运输危险化学品车辆的管理" "采取有效安全防护措施"
theorem rule_2d3df403292f_37 (f : Key → Fact) :
    evaluate check_2d3df403292f_37 f = .opposed ↔ Opposed check_2d3df403292f_37 f :=
  opposed_iff _ _
example : probes check_2d3df403292f_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第三十九条（节选）　明渠段沿线设区的市、县级人民政府应当组织编制本级配套工程水污染突发事件应急预案，并定期组织应急演练。
并列义务
-/
def check_2d3df403292f_39 : Clause := .both "明渠段沿线设区的市、县级人民政府" "组织编制本级配套工程水污染突发事件应急预案" "定期组织应急演练"
theorem rule_2d3df403292f_39 (f : Key → Fact) :
    evaluate check_2d3df403292f_39 f = .opposed ↔ Opposed check_2d3df403292f_39 f :=
  opposed_iff _ _
example : probes check_2d3df403292f_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第六条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_8cc259167bfe_6 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_8cc259167bfe_6 (f : Key → Fact) :
    evaluate check_8cc259167bfe_6 f = .opposed ↔ Opposed check_8cc259167bfe_6 f :=
  opposed_iff _ _
example : probes check_8cc259167bfe_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第二十八条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_8cc259167bfe_28 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_8cc259167bfe_28 (f : Key → Fact) :
    evaluate check_8cc259167bfe_28 f = .opposed ↔ Opposed check_8cc259167bfe_28 f :=
  opposed_iff _ _
example : probes check_8cc259167bfe_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第五十四条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_8cc259167bfe_54 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_8cc259167bfe_54 (f : Key → Fact) :
    evaluate check_8cc259167bfe_54 f = .opposed ↔ Opposed check_8cc259167bfe_54 f :=
  opposed_iff _ _
example : probes check_8cc259167bfe_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第九条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_5afa12e380ba_9 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_5afa12e380ba_9 (f : Key → Fact) :
    evaluate check_5afa12e380ba_9 f = .opposed ↔ Opposed check_5afa12e380ba_9 f :=
  opposed_iff _ _
example : probes check_5afa12e380ba_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第二十二条（节选）　其他密切接触未成年人行业的各类组织及其从业人员在工作中发现未成年人遭受或者疑似遭受家庭暴力的，应当及时向公安机关报案。
条件义务
-/
def check_5afa12e380ba_22 : Clause := .duty "其他密切接触未成年人行业的各类组织及其从业人员在工作中发现未成年人遭受或者疑似遭受家庭暴力的" "" "及时向公安机关报案"
theorem rule_5afa12e380ba_22 (f : Key → Fact) :
    evaluate check_5afa12e380ba_22 f = .opposed ↔ Opposed check_5afa12e380ba_22 f :=
  opposed_iff _ _
example : probes check_5afa12e380ba_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第三十三条（节选）　协助执行单位发现被申请人违反人身安全保护令的，应当向人民法院报告。
条件义务
-/
def check_5afa12e380ba_33 : Clause := .duty "协助执行单位发现被申请人违反人身安全保护令的" "" "向人民法院报告"
theorem rule_5afa12e380ba_33 (f : Key → Fact) :
    evaluate check_5afa12e380ba_33 f = .opposed ↔ Opposed check_5afa12e380ba_33 f :=
  opposed_iff _ _
example : probes check_5afa12e380ba_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第三十九条（节选）　家庭暴力受害人申请法律援助的，法律援助机构应当为其提供法律援助。
条件义务
-/
def check_5afa12e380ba_39 : Clause := .duty "家庭暴力受害人申请法律援助的" "法律援助机构" "为其提供法律援助"
theorem rule_5afa12e380ba_39 (f : Key → Fact) :
    evaluate check_5afa12e380ba_39 f = .opposed ↔ Opposed check_5afa12e380ba_39 f :=
  opposed_iff _ _
example : probes check_5afa12e380ba_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第十条（节选）　接到举报的部门应当及时调查处理，并为举报人保密。
并列义务
-/
def check_7403c2f65118_10 : Clause := .both "接到举报的部门" "及时调查处理" "为举报人保密"
theorem rule_7403c2f65118_10 (f : Key → Fact) :
    evaluate check_7403c2f65118_10 f = .opposed ↔ Opposed check_7403c2f65118_10 f :=
  opposed_iff _ _
example : probes check_7403c2f65118_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第三十五条（节选）　对工业企业使用再生水的，应当根据再生水使用量计算其重点污染物减排量。
条件义务
-/
def check_7403c2f65118_35 : Clause := .duty "对工业企业使用再生水的" "" "根据再生水使用量计算其重点污染物减排量"
theorem rule_7403c2f65118_35 (f : Key → Fact) :
    evaluate check_7403c2f65118_35 f = .opposed ↔ Opposed check_7403c2f65118_35 f :=
  opposed_iff _ _
example : probes check_7403c2f65118_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第十三条（节选）　系统成员终止使用商品条码的，应当向条码主管部门书面申请注销其商品条码。
条件义务
-/
def check_a64179e8574b_13 : Clause := .duty "系统成员终止使用商品条码的" "" "向条码主管部门书面申请注销其商品条码"
theorem rule_a64179e8574b_13 (f : Key → Fact) :
    evaluate check_a64179e8574b_13 f = .opposed ↔ Opposed check_a64179e8574b_13 f :=
  opposed_iff _ _
example : probes check_a64179e8574b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第二十二条（节选）　委托人不能出具上述证书或者证明的，印刷企业不得承接其印刷业务。
条件禁止
-/
def check_a64179e8574b_22 : Clause := .ban "委托人不能出具上述证书或者证明的" "印刷企业" "承接其印刷业务"
theorem rule_a64179e8574b_22 (f : Key → Fact) :
    evaluate check_a64179e8574b_22 f = .opposed ↔ Opposed check_a64179e8574b_22 f :=
  opposed_iff _ _
example : probes check_a64179e8574b_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第四十六条（节选）　属于危险废物的，应当委托具有危险废物经营资质的单位进行处置。
条件义务
-/
def check_9283ed4b6456_46 : Clause := .duty "属于危险废物的" "" "委托具有危险废物经营资质的单位进行处置"
theorem rule_9283ed4b6456_46 (f : Key → Fact) :
    evaluate check_9283ed4b6456_46 f = .opposed ↔ Opposed check_9283ed4b6456_46 f :=
  opposed_iff _ _
example : probes check_9283ed4b6456_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第五十一条（节选）　产生危险废物的单位没有自行利用、处置能力的，应当将危险废物委托有资质单位收集、利用、处置。
条件义务
-/
def check_9283ed4b6456_51 : Clause := .duty "产生危险废物的单位没有自行利用、处置能力的" "" "将危险废物委托有资质单位收集、利用、处置"
theorem rule_9283ed4b6456_51 (f : Key → Fact) :
    evaluate check_9283ed4b6456_51 f = .opposed ↔ Opposed check_9283ed4b6456_51 f :=
  opposed_iff _ _
example : probes check_9283ed4b6456_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第二十六条（节选）　其他治理责任人应当制定治理实施方案，并报所在地县级以上人民政府有关部门审查。
并列义务
-/
def check_205d0eab00a0_26 : Clause := .both "其他治理责任人" "制定治理实施方案" "报所在地县级以上人民政府有关部门审查"
theorem rule_205d0eab00a0_26 (f : Key → Fact) :
    evaluate check_205d0eab00a0_26 f = .opposed ↔ Opposed check_205d0eab00a0_26 f :=
  opposed_iff _ _
example : probes check_205d0eab00a0_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第十四条（节选）　因国家和本省重大战略调整、重大项目建设或者行政区划调整等原因确需修改的，应当按照法定程序修改。
条件义务
-/
def check_ee9f3207d4c1_14 : Clause := .duty "因国家和本省重大战略调整、重大项目建设或者行政区划调整等原因确需修改的" "" "按照法定程序修改"
theorem rule_ee9f3207d4c1_14 (f : Key → Fact) :
    evaluate check_ee9f3207d4c1_14 f = .opposed ↔ Opposed check_ee9f3207d4c1_14 f :=
  opposed_iff _ _
example : probes check_ee9f3207d4c1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第二十一条（节选）　设施农业用地不再使用的，应当恢复原用途。
条件义务
-/
def check_ee9f3207d4c1_21 : Clause := .duty "设施农业用地不再使用的" "" "恢复原用途"
theorem rule_ee9f3207d4c1_21 (f : Key → Fact) :
    evaluate check_ee9f3207d4c1_21 f = .opposed ↔ Opposed check_ee9f3207d4c1_21 f :=
  opposed_iff _ _
example : probes check_ee9f3207d4c1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第二十二条（节选）　开发农民集体所有荒山、荒地、荒滩的，应当符合相关法律、法规的规定。
条件义务
-/
def check_ee9f3207d4c1_22 : Clause := .duty "开发农民集体所有荒山、荒地、荒滩的" "" "符合相关法律、法规的规定"
theorem rule_ee9f3207d4c1_22 (f : Key → Fact) :
    evaluate check_ee9f3207d4c1_22 f = .opposed ↔ Opposed check_ee9f3207d4c1_22 f :=
  opposed_iff _ _
example : probes check_ee9f3207d4c1_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第三十一条（节选）　县级以上人民政府拟征收土地的，应当开展拟征收土地现状调查和社会稳定风险评估。
条件义务
-/
def check_ee9f3207d4c1_31 : Clause := .duty "县级以上人民政府拟征收土地的" "" "开展拟征收土地现状调查和社会稳定风险评估"
theorem rule_ee9f3207d4c1_31 (f : Key → Fact) :
    evaluate check_ee9f3207d4c1_31 f = .opposed ↔ Opposed check_ee9f3207d4c1_31 f :=
  opposed_iff _ _
example : probes check_ee9f3207d4c1_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第三十六条（节选）　有关费用未足额到位的，不得批准征收土地。
条件禁止
-/
def check_ee9f3207d4c1_36 : Clause := .ban "有关费用未足额到位的" "" "批准征收土地"
theorem rule_ee9f3207d4c1_36 (f : Key → Fact) :
    evaluate check_ee9f3207d4c1_36 f = .opposed ↔ Opposed check_ee9f3207d4c1_36 f :=
  opposed_iff _ _
example : probes check_ee9f3207d4c1_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第四十一条（节选）　工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一宗地有两个以上意向用地者的，应当采取招标、拍卖、挂牌的方式出让。
条件义务
-/
def check_ee9f3207d4c1_41 : Clause := .duty "工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一宗地有两个以上意向用地者的" "" "采取招标、拍卖、挂牌的方式出让"
theorem rule_ee9f3207d4c1_41 (f : Key → Fact) :
    evaluate check_ee9f3207d4c1_41 f = .opposed ↔ Opposed check_ee9f3207d4c1_41 f :=
  opposed_iff _ _
example : probes check_ee9f3207d4c1_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第十一条（节选）　涉及土地征收、收回以及转让、改变土地用途的，自然资源主管部门应当将土壤环境质量状况作为规划调整和供地审查的要素。
条件义务
-/
def check_81c1a6dd6b79_11 : Clause := .duty "涉及土地征收、收回以及转让、改变土地用途的" "自然资源主管部门" "将土壤环境质量状况作为规划调整和供地审查的要素"
theorem rule_81c1a6dd6b79_11 (f : Key → Fact) :
    evaluate check_81c1a6dd6b79_11 f = .opposed ↔ Opposed check_81c1a6dd6b79_11 f :=
  opposed_iff _ _
example : probes check_81c1a6dd6b79_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第四十条（节选）　转运的污染土壤属于危险废物的，修复施工单位应当按照法律、法规和相关标准的要求进行处置。
条件义务
-/
def check_81c1a6dd6b79_40 : Clause := .duty "转运的污染土壤属于危险废物的" "修复施工单位" "按照法律、法规和相关标准的要求进行处置"
theorem rule_81c1a6dd6b79_40 (f : Key → Fact) :
    evaluate check_81c1a6dd6b79_40 f = .opposed ↔ Opposed check_81c1a6dd6b79_40 f :=
  opposed_iff _ _
example : probes check_81c1a6dd6b79_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第四十九条（节选）　各级人民政府及其有关部门应当鼓励对严格管控类农用地采取调整种植结构、退耕还林还草还湿、轮作休耕、轮牧休牧等风险管控措施，并给予相应的政策支持。
并列义务
-/
def check_81c1a6dd6b79_49 : Clause := .both "各级人民政府及其有关部门" "鼓励对严格管控类农用地采取调整种植结构、退耕还林还草还湿、轮作休耕、轮牧休牧等风险管控措施" "给予相应的政策支持"
theorem rule_81c1a6dd6b79_49 (f : Key → Fact) :
    evaluate check_81c1a6dd6b79_49 f = .opposed ↔ Opposed check_81c1a6dd6b79_49 f :=
  opposed_iff _ _
example : probes check_81c1a6dd6b79_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第七十三条（节选）　举报人举报其所在单位的，该单位不得以解除、变更劳动合同或者其他方式对举报人进行打击报复。
条件禁止
-/
def check_81c1a6dd6b79_73 : Clause := .ban "举报人举报其所在单位的" "该单位" "以解除、变更劳动合同或者其他方式对举报人进行打击报复"
theorem rule_81c1a6dd6b79_73 (f : Key → Fact) :
    evaluate check_81c1a6dd6b79_73 f = .opposed ↔ Opposed check_81c1a6dd6b79_73 f :=
  opposed_iff _ _
example : probes check_81c1a6dd6b79_73 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第六条（节选）　行业主管部门应当制定职工教育规划和计划，并组织实施。
并列义务
-/
def check_5979f53dbc01_6 : Clause := .both "行业主管部门" "制定职工教育规划和计划" "组织实施"
theorem rule_5979f53dbc01_6 (f : Key → Fact) :
    evaluate check_5979f53dbc01_6 f = .opposed ↔ Opposed check_5979f53dbc01_6 f :=
  opposed_iff _ _
example : probes check_5979f53dbc01_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第二十三条（节选）　省人民政府地质矿产行政主管部门采用招标、拍卖、挂牌等方式出让矿泉水、地热水采矿权的，应当事前征求省人民政府水行政主管部门的意见。
条件义务
-/
def check_128de23a49b2_23 : Clause := .duty "省人民政府地质矿产行政主管部门采用招标、拍卖、挂牌等方式出让矿泉水、地热水采矿权的" "" "事前征求省人民政府水行政主管部门的意见"
theorem rule_128de23a49b2_23 (f : Key → Fact) :
    evaluate check_128de23a49b2_23 f = .opposed ↔ Opposed check_128de23a49b2_23 f :=
  opposed_iff _ _
example : probes check_128de23a49b2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第三十六条（节选）　已建成的建设项目未配套建设节水设施的，应当按照国家和本省有关规定完善配套建设。
条件义务
-/
def check_128de23a49b2_36 : Clause := .duty "已建成的建设项目未配套建设节水设施的" "" "按照国家和本省有关规定完善配套建设"
theorem rule_128de23a49b2_36 (f : Key → Fact) :
    evaluate check_128de23a49b2_36 f = .opposed ↔ Opposed check_128de23a49b2_36 f :=
  opposed_iff _ _
example : probes check_128de23a49b2_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第四十八条（节选）　省、设区的市人民政府应当对下一级人民政府地下水管理总量控制、水位控制等目标完成情况和制度建设、措施落实情况进行考核，并将考核结果作为对下一级人民政府及其负责人综合考核评价的依据。
并列义务
-/
def check_128de23a49b2_48 : Clause := .both "省、设区的市人民政府" "对下一级人民政府地下水管理总量控制、水位控制等目标完成情况和制度建设、措施落实情况进行考核" "将考核结果作为对下一级人民政府及其负责人综合考核评价的依据"
theorem rule_128de23a49b2_48 (f : Key → Fact) :
    evaluate check_128de23a49b2_48 f = .opposed ↔ Opposed check_128de23a49b2_48 f :=
  opposed_iff _ _
example : probes check_128de23a49b2_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第九条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请本级人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_acb76ce5812d_9 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请本级人民代表大会或者其常务委员会制定地方性法规"
theorem rule_acb76ce5812d_9 (f : Key → Fact) :
    evaluate check_acb76ce5812d_9 f = .opposed ↔ Opposed check_acb76ce5812d_9 f :=
  opposed_iff _ _
example : probes check_acb76ce5812d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第二十四条（节选）　承担起草职责的有关机关和部门不能按照立法计划提请审议的，应当向主任会议报告未提请审议原因和有关情况。
条件义务
-/
def check_acb76ce5812d_24 : Clause := .duty "承担起草职责的有关机关和部门不能按照立法计划提请审议的" "" "向主任会议报告未提请审议原因和有关情况"
theorem rule_acb76ce5812d_24 (f : Key → Fact) :
    evaluate check_acb76ce5812d_24 f = .opposed ↔ Opposed check_acb76ce5812d_24 f :=
  opposed_iff _ _
example : probes check_acb76ce5812d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第五十九条（节选）　发现其同省人民政府的规章相抵触的，应当作出处理决定。
条件义务
-/
def check_acb76ce5812d_59 : Clause := .duty "发现其同省人民政府的规章相抵触的" "" "作出处理决定"
theorem rule_acb76ce5812d_59 (f : Key → Fact) :
    evaluate check_acb76ce5812d_59 f = .opposed ↔ Opposed check_acb76ce5812d_59 f :=
  opposed_iff _ _
example : probes check_acb76ce5812d_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第七十四条（节选）　制定地方性法规涉及京津冀协同发展内容的，应当征求北京市、天津市人民代表大会及其常务委员会意见。
条件义务
-/
def check_acb76ce5812d_74 : Clause := .duty "制定地方性法规涉及京津冀协同发展内容的" "" "征求北京市、天津市人民代表大会及其常务委员会意见"
theorem rule_acb76ce5812d_74 (f : Key → Fact) :
    evaluate check_acb76ce5812d_74 f = .opposed ↔ Opposed check_acb76ce5812d_74 f :=
  opposed_iff _ _
example : probes check_acb76ce5812d_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第八十八条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_acb76ce5812d_88 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向省人民代表大会常务委员会说明情况"
theorem rule_acb76ce5812d_88 (f : Key → Fact) :
    evaluate check_acb76ce5812d_88 f = .opposed ↔ Opposed check_acb76ce5812d_88 f :=
  opposed_iff _ _
example : probes check_acb76ce5812d_88 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第七条（节选）　省、设区的市人民政府应当编制本行政区域的金融发展规划，并征求所在地国家金融管理部门派出机构意见。
并列义务
-/
def check_62e00ae2e86d_7 : Clause := .both "省、设区的市人民政府" "编制本行政区域的金融发展规划" "征求所在地国家金融管理部门派出机构意见"
theorem rule_62e00ae2e86d_7 (f : Key → Fact) :
    evaluate check_62e00ae2e86d_7 f = .opposed ↔ Opposed check_62e00ae2e86d_7 f :=
  opposed_iff _ _
example : probes check_62e00ae2e86d_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第十一条（节选）　举报属实的，应当给予奖励。
条件义务
-/
def check_62e00ae2e86d_11 : Clause := .duty "举报属实的" "" "给予奖励"
theorem rule_62e00ae2e86d_11 (f : Key → Fact) :
    evaluate check_62e00ae2e86d_11 f = .opposed ↔ Opposed check_62e00ae2e86d_11 f :=
  opposed_iff _ _
example : probes check_62e00ae2e86d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第十八条（节选）　因地方铁路建设影响公路、管道、港航、水利、电力、通讯等设施正常使用的，建设单位应当依法征得相关部门同意。
条件义务
-/
def check_7f664a7cd69b_18 : Clause := .duty "因地方铁路建设影响公路、管道、港航、水利、电力、通讯等设施正常使用的" "建设单位" "依法征得相关部门同意"
theorem rule_7f664a7cd69b_18 (f : Key → Fact) :
    evaluate check_7f664a7cd69b_18 f = .opposed ↔ Opposed check_7f664a7cd69b_18 f :=
  opposed_iff _ _
example : probes check_7f664a7cd69b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第十九条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_7f664a7cd69b_19 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_7f664a7cd69b_19 (f : Key → Fact) :
    evaluate check_7f664a7cd69b_19 f = .opposed ↔ Opposed check_7f664a7cd69b_19 f :=
  opposed_iff _ _
example : probes check_7f664a7cd69b_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第三十九条（节选）　因侵占地方铁路建设用地造成经济损失的，应当依法予以赔偿。
条件义务
-/
def check_7f664a7cd69b_39 : Clause := .duty "因侵占地方铁路建设用地造成经济损失的" "" "依法予以赔偿"
theorem rule_7f664a7cd69b_39 (f : Key → Fact) :
    evaluate check_7f664a7cd69b_39 f = .opposed ↔ Opposed check_7f664a7cd69b_39 f :=
  opposed_iff _ _
example : probes check_7f664a7cd69b_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第十二条（节选）　在城市规划区内开采地热资源的，采矿权申请人应当征得当地城市规划行政主管部门的同意。
条件义务
-/
def check_a3371e1abf57_12 : Clause := .duty "在城市规划区内开采地热资源的" "采矿权申请人" "征得当地城市规划行政主管部门的同意"
theorem rule_a3371e1abf57_12 (f : Key → Fact) :
    evaluate check_a3371e1abf57_12 f = .opposed ↔ Opposed check_a3371e1abf57_12 f :=
  opposed_iff _ _
example : probes check_a3371e1abf57_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第十五条（节选）　需要变更井位、热储层或者开采限量的，应当经原审批机关批准。
条件义务
-/
def check_a3371e1abf57_15 : Clause := .duty "需要变更井位、热储层或者开采限量的" "" "经原审批机关批准"
theorem rule_a3371e1abf57_15 (f : Key → Fact) :
    evaluate check_a3371e1abf57_15 f = .opposed ↔ Opposed check_a3371e1abf57_15 f :=
  opposed_iff _ _
example : probes check_a3371e1abf57_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第十条（节选）　地质勘查单位合并、分立、重组的，应当重新申请领取地质勘查资格证书。
条件义务
-/
def check_edd9a7f1d50c_10 : Clause := .duty "地质勘查单位合并、分立、重组的" "" "重新申请领取地质勘查资格证书"
theorem rule_edd9a7f1d50c_10 (f : Key → Fact) :
    evaluate check_edd9a7f1d50c_10 f = .opposed ↔ Opposed check_edd9a7f1d50c_10 f :=
  opposed_iff _ _
example : probes check_edd9a7f1d50c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第十四条（节选）　现有设施和场所不符合标准和要求的，应当予以升级改造。
条件义务
-/
def check_8b9a2175b1ed_14 : Clause := .duty "现有设施和场所不符合标准和要求的" "" "予以升级改造"
theorem rule_8b9a2175b1ed_14 (f : Key → Fact) :
    evaluate check_8b9a2175b1ed_14 f = .opposed ↔ Opposed check_8b9a2175b1ed_14 f :=
  opposed_iff _ _
example : probes check_8b9a2175b1ed_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第十六条（节选）　封场后的卫生填埋场具备条件的，应当开展生态修复治理。
条件义务
-/
def check_8b9a2175b1ed_16 : Clause := .duty "封场后的卫生填埋场具备条件的" "" "开展生态修复治理"
theorem rule_8b9a2175b1ed_16 (f : Key → Fact) :
    evaluate check_8b9a2175b1ed_16 f = .opposed ↔ Opposed check_8b9a2175b1ed_16 f :=
  opposed_iff _ _
example : probes check_8b9a2175b1ed_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第三十三条（节选）　与地面建设工程同时开发利用地下空间的，应当与地面建设工程一并办理规划许可手续。
条件义务
-/
def check_0713ee63705a_33 : Clause := .duty "与地面建设工程同时开发利用地下空间的" "" "与地面建设工程一并办理规划许可手续"
theorem rule_0713ee63705a_33 (f : Key → Fact) :
    evaluate check_0713ee63705a_33 f = .opposed ↔ Opposed check_0713ee63705a_33 f :=
  opposed_iff _ _
example : probes check_0713ee63705a_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第三十六条（节选）　确实需要改变的，应当重新申请办理建设工程规划许可。
条件义务
-/
def check_0713ee63705a_36 : Clause := .duty "确实需要改变的" "" "重新申请办理建设工程规划许可"
theorem rule_0713ee63705a_36 (f : Key → Fact) :
    evaluate check_0713ee63705a_36 f = .opposed ↔ Opposed check_0713ee63705a_36 f :=
  opposed_iff _ _
example : probes check_0713ee63705a_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第四十六条（节选）　需要建设单位编制修建性详细规划的，应当在规划条件中予以明确。
条件义务
-/
def check_0713ee63705a_46 : Clause := .duty "需要建设单位编制修建性详细规划的" "" "在规划条件中予以明确"
theorem rule_0713ee63705a_46 (f : Key → Fact) :
    evaluate check_0713ee63705a_46 f = .opposed ↔ Opposed check_0713ee63705a_46 f :=
  opposed_iff _ _
example : probes check_0713ee63705a_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第十九条（节选）　因特殊情况需要挖掘的，应当报设区的市、县（市）人民政府批准并向社会公告。
条件义务
-/
def check_18369956bb4f_19 : Clause := .duty "因特殊情况需要挖掘的" "" "报设区的市、县（市）人民政府批准并向社会公告"
theorem rule_18369956bb4f_19 (f : Key → Fact) :
    evaluate check_18369956bb4f_19 f = .opposed ↔ Opposed check_18369956bb4f_19 f :=
  opposed_iff _ _
example : probes check_18369956bb4f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第二十八条（节选）　涉及城市道路的，应当与道路的新建、改建、扩建工程同步施工。
条件义务
-/
def check_18369956bb4f_28 : Clause := .duty "涉及城市道路的" "" "与道路的新建、改建、扩建工程同步施工"
theorem rule_18369956bb4f_28 (f : Key → Fact) :
    evaluate check_18369956bb4f_28 f = .opposed ↔ Opposed check_18369956bb4f_28 f :=
  opposed_iff _ _
example : probes check_18369956bb4f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第四十五条（节选）　城市地下管线工程施工过程中发现不明或未建档城市地下管线的，建设单位应当及时向所在地人民政府城市地下管网综合管理部门报告。
条件义务
-/
def check_18369956bb4f_45 : Clause := .duty "城市地下管线工程施工过程中发现不明或未建档城市地下管线的" "建设单位" "及时向所在地人民政府城市地下管网综合管理部门报告"
theorem rule_18369956bb4f_45 (f : Key → Fact) :
    evaluate check_18369956bb4f_45 f = .opposed ↔ Opposed check_18369956bb4f_45 f :=
  opposed_iff _ _
example : probes check_18369956bb4f_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第二十九条（节选）　因特殊情况确需变更的，应当依法按照有关规定和程序报原审批机关批准。
条件义务
-/
def check_204ded70c591_29 : Clause := .duty "因特殊情况确需变更的" "" "依法按照有关规定和程序报原审批机关批准"
theorem rule_204ded70c591_29 (f : Key → Fact) :
    evaluate check_204ded70c591_29 f = .opposed ↔ Opposed check_204ded70c591_29 f :=
  opposed_iff _ _
example : probes check_204ded70c591_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第四十三条（节选）　由财政性资金支付城市市容和环境卫生作业费用的，应当采取招标的方式确定城市市容和环境卫生作业项目承揽的单位。
条件义务
-/
def check_204ded70c591_43 : Clause := .duty "由财政性资金支付城市市容和环境卫生作业费用的" "" "采取招标的方式确定城市市容和环境卫生作业项目承揽的单位"
theorem rule_204ded70c591_43 (f : Key → Fact) :
    evaluate check_204ded70c591_43 f = .opposed ↔ Opposed check_204ded70c591_43 f :=
  opposed_iff _ _
example : probes check_204ded70c591_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第四十二条（节选）　当事人不同意诉前化解或者诉前化解不成的，应当及时转入诉讼程序。
条件义务
-/
def check_e8c1c5396bf2_42 : Clause := .duty "当事人不同意诉前化解或者诉前化解不成的" "" "及时转入诉讼程序"
theorem rule_e8c1c5396bf2_42 (f : Key → Fact) :
    evaluate check_e8c1c5396bf2_42 f = .opposed ↔ Opposed check_e8c1c5396bf2_42 f :=
  opposed_iff _ _
example : probes check_e8c1c5396bf2_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第四十四条（节选）　当事人不能达成和解或者调解不成的，应当依法及时作出裁决。
条件义务
-/
def check_e8c1c5396bf2_44 : Clause := .duty "当事人不能达成和解或者调解不成的" "" "依法及时作出裁决"
theorem rule_e8c1c5396bf2_44 (f : Key → Fact) :
    evaluate check_e8c1c5396bf2_44 f = .opposed ↔ Opposed check_e8c1c5396bf2_44 f :=
  opposed_iff _ _
example : probes check_e8c1c5396bf2_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第四十五条（节选）　调解不成的，应当引导当事人通过其他途径解决纠纷。
条件义务
-/
def check_e8c1c5396bf2_45 : Clause := .duty "调解不成的" "" "引导当事人通过其他途径解决纠纷"
theorem rule_e8c1c5396bf2_45 (f : Key → Fact) :
    evaluate check_e8c1c5396bf2_45 f = .opposed ↔ Opposed check_e8c1c5396bf2_45 f :=
  opposed_iff _ _
example : probes check_e8c1c5396bf2_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第四十八条（节选）　当事人在人民调解、行政调解等调解过程中就全部或者部分争议事项达成协议的，调解组织应当制作调解协议书。
条件义务
-/
def check_e8c1c5396bf2_48 : Clause := .duty "当事人在人民调解、行政调解等调解过程中就全部或者部分争议事项达成协议的" "调解组织" "制作调解协议书"
theorem rule_e8c1c5396bf2_48 (f : Key → Fact) :
    evaluate check_e8c1c5396bf2_48 f = .opposed ↔ Opposed check_e8c1c5396bf2_48 f :=
  opposed_iff _ _
example : probes check_e8c1c5396bf2_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第三十三条（节选）　可燃性气体回收利用装置不能正常作业的，应当及时修复或者更新。
条件义务
-/
def check_72943cdb3206_33 : Clause := .duty "可燃性气体回收利用装置不能正常作业的" "" "及时修复或者更新"
theorem rule_72943cdb3206_33 (f : Key → Fact) :
    evaluate check_72943cdb3206_33 f = .opposed ↔ Opposed check_72943cdb3206_33 f :=
  opposed_iff _ _
example : probes check_72943cdb3206_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第四十三条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_72943cdb3206_43 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_72943cdb3206_43 (f : Key → Fact) :
    evaluate check_72943cdb3206_43 f = .opposed ↔ Opposed check_72943cdb3206_43 f :=
  opposed_iff _ _
example : probes check_72943cdb3206_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第五十五条（节选）　可能发生重污染天气的，应当及时向所在地人民政府报告。
条件义务
-/
def check_72943cdb3206_55 : Clause := .duty "可能发生重污染天气的" "" "及时向所在地人民政府报告"
theorem rule_72943cdb3206_55 (f : Key → Fact) :
    evaluate check_72943cdb3206_55 f = .opposed ↔ Opposed check_72943cdb3206_55 f :=
  opposed_iff _ _
example : probes check_72943cdb3206_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第七十条（节选）　举报线索经查证属实的，有关部门应当按照规定对举报人给予奖励。
条件义务
-/
def check_72943cdb3206_70 : Clause := .duty "举报线索经查证属实的" "有关部门" "按照规定对举报人给予奖励"
theorem rule_72943cdb3206_70 (f : Key → Fact) :
    evaluate check_72943cdb3206_70 f = .opposed ↔ Opposed check_72943cdb3206_70 f :=
  opposed_iff _ _
example : probes check_72943cdb3206_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第十六条（节选）　大运河沿线县级以上人民政府文化和旅游、文物主管部门应当按照国家相关规定组织开展大运河文化遗产考古、调查、认定、记录、建档等工作，并依照各类文化遗产的特点分别制定保护利用措施。
并列义务
-/
def check_c9a2d7f9d701_16 : Clause := .both "大运河沿线县级以上人民政府文化和旅游、文物主管部门" "按照国家相关规定组织开展大运河文化遗产考古、调查、认定、记录、建档等工作" "依照各类文化遗产的特点分别制定保护利用措施"
theorem rule_c9a2d7f9d701_16 (f : Key → Fact) :
    evaluate check_c9a2d7f9d701_16 f = .opposed ↔ Opposed check_c9a2d7f9d701_16 f :=
  opposed_iff _ _
example : probes check_c9a2d7f9d701_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第二十一条（节选）　大运河沿线的土地经文物主管部门核定可能存在历史文化遗存的，应当在划拨、出让土地使用权前依法完成考古调查、勘探、发掘。
条件义务
-/
def check_c9a2d7f9d701_21 : Clause := .duty "大运河沿线的土地经文物主管部门核定可能存在历史文化遗存的" "" "在划拨、出让土地使用权前依法完成考古调查、勘探、发掘"
theorem rule_c9a2d7f9d701_21 (f : Key → Fact) :
    evaluate check_c9a2d7f9d701_21 f = .opposed ↔ Opposed check_c9a2d7f9d701_21 f :=
  opposed_iff _ _
example : probes check_c9a2d7f9d701_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第十一条（节选）　公安机关办理治安案件和刑事案件时发现见义勇为行为的，应当通报当地县（市、区）综治机构。
条件义务
-/
def check_98777e5c8912_11 : Clause := .duty "公安机关办理治安案件和刑事案件时发现见义勇为行为的" "" "通报当地县（市、区）综治机构"
theorem rule_98777e5c8912_11 (f : Key → Fact) :
    evaluate check_98777e5c8912_11 f = .opposed ↔ Opposed check_98777e5c8912_11 f :=
  opposed_iff _ _
example : probes check_98777e5c8912_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第二十九条（节选）　见义勇为行为人因实施见义勇为行为造成就业困难的，县级以上人民政府及其有关部门应当按照就业困难人员予以援助和扶持。
条件义务
-/
def check_98777e5c8912_29 : Clause := .duty "见义勇为行为人因实施见义勇为行为造成就业困难的" "县级以上人民政府及其有关部门" "按照就业困难人员予以援助和扶持"
theorem rule_98777e5c8912_29 (f : Key → Fact) :
    evaluate check_98777e5c8912_29 f = .opposed ↔ Opposed check_98777e5c8912_29 f :=
  opposed_iff _ _
example : probes check_98777e5c8912_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第八条（节选）　制定地方性法规、政府规章和规范性文件涉及妇女权益的，应当组织相关部门、专家进行性别平等评估。
条件义务
-/
def check_efb3addc320f_8 : Clause := .duty "制定地方性法规、政府规章和规范性文件涉及妇女权益的" "" "组织相关部门、专家进行性别平等评估"
theorem rule_efb3addc320f_8 (f : Key → Fact) :
    evaluate check_efb3addc320f_8 f = .opposed ↔ Opposed check_efb3addc320f_8 f :=
  opposed_iff _ _
example : probes check_efb3addc320f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第三十四条（节选）　受害妇女需要临时庇护的，公安机关应当通知并协助民政部门将其安置到临时庇护场所。
条件义务
-/
def check_efb3addc320f_34 : Clause := .duty "受害妇女需要临时庇护的" "公安机关" "通知并协助民政部门将其安置到临时庇护场所"
theorem rule_efb3addc320f_34 (f : Key → Fact) :
    evaluate check_efb3addc320f_34 f = .opposed ↔ Opposed check_efb3addc320f_34 f :=
  opposed_iff _ _
example : probes check_efb3addc320f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第三十五条（节选）　医疗机构、村民委员会、居民委员会、社会工作服务机构、社会救助机构等部门及其工作人员在工作中发现妇女遭受严重家庭暴力无法报警的，应当及时向公安机关报案。
条件义务
-/
def check_efb3addc320f_35 : Clause := .duty "医疗机构、村民委员会、居民委员会、社会工作服务机构、社会救助机构等部门及其工作人员在工作中发现妇女遭受严重家庭暴力无法报警的" "" "及时向公安机关报案"
theorem rule_efb3addc320f_35 (f : Key → Fact) :
    evaluate check_efb3addc320f_35 f = .opposed ↔ Opposed check_efb3addc320f_35 f :=
  opposed_iff _ _
example : probes check_efb3addc320f_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第三十一条（节选）　幼儿园、中小学校使用校车接送学生的，应当明确学生监护人定时定站点接送的安全责任。
条件义务
-/
def check_e731cc5329d4_31 : Clause := .duty "幼儿园、中小学校使用校车接送学生的" "" "明确学生监护人定时定站点接送的安全责任"
theorem rule_e731cc5329d4_31 (f : Key → Fact) :
    evaluate check_e731cc5329d4_31 f = .opposed ↔ Opposed check_e731cc5329d4_31 f :=
  opposed_iff _ _
example : probes check_e731cc5329d4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第三十三条（节选）　发现不合格产品的，检验机构应当及时向市场监督管理等有关部门和单位报告。
条件义务
-/
def check_e731cc5329d4_33 : Clause := .duty "发现不合格产品的" "检验机构" "及时向市场监督管理等有关部门和单位报告"
theorem rule_e731cc5329d4_33 (f : Key → Fact) :
    evaluate check_e731cc5329d4_33 f = .opposed ↔ Opposed check_e731cc5329d4_33 f :=
  opposed_iff _ _
example : probes check_e731cc5329d4_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第三十九条（节选）　学校委托其他单位组织学生参加校外活动的，应当签订安全保障协议。
条件义务
-/
def check_e731cc5329d4_39 : Clause := .duty "学校委托其他单位组织学生参加校外活动的" "" "签订安全保障协议"
theorem rule_e731cc5329d4_39 (f : Key → Fact) :
    evaluate check_e731cc5329d4_39 f = .opposed ↔ Opposed check_e731cc5329d4_39 f :=
  opposed_iff _ _
example : probes check_e731cc5329d4_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第五十五条（节选）　学校或者学校主管部门发现学校周边存在危害学校安全的情形或者重大安全隐患的，应当立即采取相应措施并向当地人民政府或者有关部门报告。
条件义务
-/
def check_e731cc5329d4_55 : Clause := .duty "学校或者学校主管部门发现学校周边存在危害学校安全的情形或者重大安全隐患的" "" "立即采取相应措施并向当地人民政府或者有关部门报告"
theorem rule_e731cc5329d4_55 (f : Key → Fact) :
    evaluate check_e731cc5329d4_55 f = .opposed ↔ Opposed check_e731cc5329d4_55 f :=
  opposed_iff _ _
example : probes check_e731cc5329d4_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第六十五条（节选）　县级人民政府应当对乡镇人民政府和街道办事处实际承接能力定期组织评估，并根据评估结果适时调整下放行政执法事项。
并列义务
-/
def check_16c5d607e5bb_65 : Clause := .both "县级人民政府" "对乡镇人民政府和街道办事处实际承接能力定期组织评估" "根据评估结果适时调整下放行政执法事项"
theorem rule_16c5d607e5bb_65 (f : Key → Fact) :
    evaluate check_16c5d607e5bb_65 f = .opposed ↔ Opposed check_16c5d607e5bb_65 f :=
  opposed_iff _ _
example : probes check_16c5d607e5bb_65 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第二十二条（节选）　宗教活动场所终止或者变更登记内容的，应当到原登记管理机关办理相应的注销或者变更登记手续。
条件义务
-/
def check_111af4b3a8ea_22 : Clause := .duty "宗教活动场所终止或者变更登记内容的" "" "到原登记管理机关办理相应的注销或者变更登记手续"
theorem rule_111af4b3a8ea_22 (f : Key → Fact) :
    evaluate check_111af4b3a8ea_22 f = .opposed ↔ Opposed check_111af4b3a8ea_22 f :=
  opposed_iff _ _
example : probes check_111af4b3a8ea_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第三十三条（节选）　未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员身份从事活动。
条件禁止
-/
def check_111af4b3a8ea_33 : Clause := .ban "未取得或者已丧失宗教教职人员资格的" "" "以宗教教职人员身份从事活动"
theorem rule_111af4b3a8ea_33 (f : Key → Fact) :
    evaluate check_111af4b3a8ea_33 f = .opposed ↔ Opposed check_111af4b3a8ea_33 f :=
  opposed_iff _ _
example : probes check_111af4b3a8ea_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第五十九条（节选）　村民委员会、居民委员会发现非法宗教组织、非法传教人员、非法宗教活动以及利用宗教干预基层公共事务的，应当及时向当地人民政府、宗教事务部门或者有关部门报告。
条件义务
-/
def check_111af4b3a8ea_59 : Clause := .duty "村民委员会、居民委员会发现非法宗教组织、非法传教人员、非法宗教活动以及利用宗教干预基层公共事务的" "" "及时向当地人民政府、宗教事务部门或者有关部门报告"
theorem rule_111af4b3a8ea_59 (f : Key → Fact) :
    evaluate check_111af4b3a8ea_59 f = .opposed ↔ Opposed check_111af4b3a8ea_59 f :=
  opposed_iff _ _
example : probes check_111af4b3a8ea_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第十二条（节选）　代表因健康等特殊原因不能出席会议的，应当直接或者通过原选举单位事先向本级人民代表大会常务委员会或者乡镇的人民代表大会主席团书面请假。
条件义务
-/
def check_ba99343dfed8_12 : Clause := .duty "代表因健康等特殊原因不能出席会议的" "" "直接或者通过原选举单位事先向本级人民代表大会常务委员会或者乡镇的人民代表大会主席团书面请假"
theorem rule_ba99343dfed8_12 (f : Key → Fact) :
    evaluate check_ba99343dfed8_12 f = .opposed ↔ Opposed check_ba99343dfed8_12 f :=
  opposed_iff _ _
example : probes check_ba99343dfed8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第四十八条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_ba99343dfed8_48 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_ba99343dfed8_48 (f : Key → Fact) :
    evaluate check_ba99343dfed8_48 f = .opposed ↔ Opposed check_ba99343dfed8_48 f :=
  opposed_iff _ _
example : probes check_ba99343dfed8_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第十二条（节选）　报告人需要变更的，报告机关应当于常务委员会会议举行三日之前报告常务委员会。
条件义务
-/
def check_8d5e0ad5b425_12 : Clause := .duty "报告人需要变更的" "报告机关" "于常务委员会会议举行三日之前报告常务委员会"
theorem rule_8d5e0ad5b425_12 (f : Key → Fact) :
    evaluate check_8d5e0ad5b425_12 f = .opposed ↔ Opposed check_8d5e0ad5b425_12 f :=
  opposed_iff _ _
example : probes check_8d5e0ad5b425_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第五十三条（节选）　受质询机关口头答复质询案的，应当在人民代表大会相关专门委员会会议上或者常务委员会会议上由受质询机关的负责人答复。
条件义务
-/
def check_8d5e0ad5b425_53 : Clause := .duty "受质询机关口头答复质询案的" "" "在人民代表大会相关专门委员会会议上或者常务委员会会议上由受质询机关的负责人答复"
theorem rule_8d5e0ad5b425_53 (f : Key → Fact) :
    evaluate check_8d5e0ad5b425_53 f = .opposed ↔ Opposed check_8d5e0ad5b425_53 f :=
  opposed_iff _ _
example : probes check_8d5e0ad5b425_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第七十四条（节选）　经审查确属不当的，应当依法予以变更或者撤销。
条件义务
-/
def check_8d5e0ad5b425_74 : Clause := .duty "经审查确属不当的" "" "依法予以变更或者撤销"
theorem rule_8d5e0ad5b425_74 (f : Key → Fact) :
    evaluate check_8d5e0ad5b425_74 f = .opposed ↔ Opposed check_8d5e0ad5b425_74 f :=
  opposed_iff _ _
example : probes check_8d5e0ad5b425_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第十二条（节选）　本省行政区域内确需使用方言或者保留、使用繁体字和异体字的，应当符合《中华人民共和国国家通用语言文字法》的有关规定。
条件义务
-/
def check_e8c2bda906c2_12 : Clause := .duty "本省行政区域内确需使用方言或者保留、使用繁体字和异体字的" "" "符合《中华人民共和国国家通用语言文字法》的有关规定"
theorem rule_e8c2bda906c2_12 (f : Key → Fact) :
    evaluate check_e8c2bda906c2_12 f = .opposed ↔ Opposed check_e8c2bda906c2_12 f :=
  opposed_iff _ _
example : probes check_e8c2bda906c2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第二十九条（节选）　设区的市和县（市、区）人民政府应当指导街道办事处、乡（镇）人民政府和社区居民委员会向劳动者提供就业服务，并对就业困难人员提供重点帮助。
并列义务
-/
def check_72cbf271705b_29 : Clause := .both "设区的市和县（市、区）人民政府" "指导街道办事处、乡（镇）人民政府和社区居民委员会向劳动者提供就业服务" "对就业困难人员提供重点帮助"
theorem rule_72cbf271705b_29 (f : Key → Fact) :
    evaluate check_72cbf271705b_29 f = .opposed ↔ Opposed check_72cbf271705b_29 f :=
  opposed_iff _ _
example : probes check_72cbf271705b_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第十二条（节选）　需要建立女职工委员会的，应当与工会委员会同时建立。
条件义务
-/
def check_a3679e52960b_12 : Clause := .duty "需要建立女职工委员会的" "" "与工会委员会同时建立"
theorem rule_a3679e52960b_12 (f : Key → Fact) :
    evaluate check_a3679e52960b_12 f = .opposed ↔ Opposed check_a3679e52960b_12 f :=
  opposed_iff _ _
example : probes check_a3679e52960b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第十二条（节选）　国有企业、事业单位改制或者转制的，应当将归侨、侨眷职工安排到改制或者转制后的企业就业。
条件义务
-/
def check_5f2a07c0d2c5_12 : Clause := .duty "国有企业、事业单位改制或者转制的" "" "将归侨、侨眷职工安排到改制或者转制后的企业就业"
theorem rule_5f2a07c0d2c5_12 (f : Key → Fact) :
    evaluate check_5f2a07c0d2c5_12 f = .opposed ↔ Opposed check_5f2a07c0d2c5_12 f :=
  opposed_iff _ _
example : probes check_5f2a07c0d2c5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第十六条（节选）　因国家建设需要依法拆迁归侨、侨眷私有房屋的，建设单位应当按国家和本省有关规定给予相应补偿。
条件义务
-/
def check_5f2a07c0d2c5_16 : Clause := .duty "因国家建设需要依法拆迁归侨、侨眷私有房屋的" "建设单位" "按国家和本省有关规定给予相应补偿"
theorem rule_5f2a07c0d2c5_16 (f : Key → Fact) :
    evaluate check_5f2a07c0d2c5_16 f = .opposed ↔ Opposed check_5f2a07c0d2c5_16 f :=
  opposed_iff _ _
example : probes check_5f2a07c0d2c5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第二十一条（节选）　归侨、侨眷职工获准出境后再回本省定居并恢复工作的，应当退还全部离职费。
条件义务
-/
def check_5f2a07c0d2c5_21 : Clause := .duty "归侨、侨眷职工获准出境后再回本省定居并恢复工作的" "" "退还全部离职费"
theorem rule_5f2a07c0d2c5_21 (f : Key → Fact) :
    evaluate check_5f2a07c0d2c5_21 f = .opposed ↔ Opposed check_5f2a07c0d2c5_21 f :=
  opposed_iff _ _
example : probes check_5f2a07c0d2c5_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第二十三条（节选）　归侨、侨眷因私事出境或者其他情况需要办理公证的，公证机构应当依法及时办理。
条件义务
-/
def check_5f2a07c0d2c5_23 : Clause := .duty "归侨、侨眷因私事出境或者其他情况需要办理公证的" "公证机构" "依法及时办理"
theorem rule_5f2a07c0d2c5_23 (f : Key → Fact) :
    evaluate check_5f2a07c0d2c5_23 f = .opposed ↔ Opposed check_5f2a07c0d2c5_23 f :=
  opposed_iff _ _
example : probes check_5f2a07c0d2c5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第二十四条（节选）　归侨、侨眷在引进项目、资金、技术、人才、设备和商品出口、劳务输出中做出突出贡献的，当地人民政府及其有关部门应当予以表彰、奖励。
条件义务
-/
def check_5f2a07c0d2c5_24 : Clause := .duty "归侨、侨眷在引进项目、资金、技术、人才、设备和商品出口、劳务输出中做出突出贡献的" "当地人民政府及其有关部门" "予以表彰、奖励"
theorem rule_5f2a07c0d2c5_24 (f : Key → Fact) :
    evaluate check_5f2a07c0d2c5_24 f = .opposed ↔ Opposed check_5f2a07c0d2c5_24 f :=
  opposed_iff _ _
example : probes check_5f2a07c0d2c5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第二十一条（节选）　需要变更的，应当报原审批部门批准。
条件义务
-/
def check_b2b559d2d279_21 : Clause := .duty "需要变更的" "" "报原审批部门批准"
theorem rule_b2b559d2d279_21 (f : Key → Fact) :
    evaluate check_b2b559d2d279_21 f = .opposed ↔ Opposed check_b2b559d2d279_21 f :=
  opposed_iff _ _
example : probes check_b2b559d2d279_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第四十九条（节选）　无固定收入的，举办单位应当予以补贴。
条件义务
-/
def check_cfdf99c13294_49 : Clause := .duty "无固定收入的" "举办单位" "予以补贴"
theorem rule_cfdf99c13294_49 (f : Key → Fact) :
    evaluate check_cfdf99c13294_49 f = .opposed ↔ Opposed check_cfdf99c13294_49 f :=
  opposed_iff _ _
example : probes check_cfdf99c13294_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第二十九条（节选）　上级人民政府及其有关部门应当优先帮助自治县建立健全计划生育技术服务网络，并在资金、技术、设备、人才等方面予以支持。
并列义务
-/
def check_5756c71ddf44_29 : Clause := .both "上级人民政府及其有关部门" "优先帮助自治县建立健全计划生育技术服务网络" "在资金、技术、设备、人才等方面予以支持"
theorem rule_5756c71ddf44_29 (f : Key → Fact) :
    evaluate check_5756c71ddf44_29 f = .opposed ↔ Opposed check_5756c71ddf44_29 f :=
  opposed_iff _ _
example : probes check_5756c71ddf44_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第十三条（节选）　因特殊情况确需改变播发时间的，应当事先征得气象台站同意。
条件义务
-/
def check_39d6bb55eb58_13 : Clause := .duty "因特殊情况确需改变播发时间的" "" "事先征得气象台站同意"
theorem rule_39d6bb55eb58_13 (f : Key → Fact) :
    evaluate check_39d6bb55eb58_13 f = .opposed ↔ Opposed check_39d6bb55eb58_13 f :=
  opposed_iff _ _
example : probes check_39d6bb55eb58_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第五十条（节选）　对已使用非节水型产品的，使用单位和个人应当逐步更换或者进行节水技术改造。
条件义务
-/
def check_68cbbe0d7045_50 : Clause := .duty "对已使用非节水型产品的" "使用单位和个人" "逐步更换或者进行节水技术改造"
theorem rule_68cbbe0d7045_50 (f : Key → Fact) :
    evaluate check_68cbbe0d7045_50 f = .opposed ↔ Opposed check_68cbbe0d7045_50 f :=
  opposed_iff _ _
example : probes check_68cbbe0d7045_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第五十四条（节选）　有关单位和个人应当予以协助，并无偿提供。
并列义务
-/
def check_50416c5d08e1_54 : Clause := .both "有关单位和个人" "予以协助" "无偿提供"
theorem rule_50416c5d08e1_54 (f : Key → Fact) :
    evaluate check_50416c5d08e1_54 f = .opposed ↔ Opposed check_50416c5d08e1_54 f :=
  opposed_iff _ _
example : probes check_50416c5d08e1_54 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第六十条（节选）　当事人共同请求公安机关交通管理部门对交通事故损害赔偿进行调解的，应当以书面形式提出申请。
条件义务
-/
def check_50416c5d08e1_60 : Clause := .duty "当事人共同请求公安机关交通管理部门对交通事故损害赔偿进行调解的" "" "以书面形式提出申请"
theorem rule_50416c5d08e1_60 (f : Key → Fact) :
    evaluate check_50416c5d08e1_60 f = .opposed ↔ Opposed check_50416c5d08e1_60 f :=
  opposed_iff _ _
example : probes check_50416c5d08e1_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
