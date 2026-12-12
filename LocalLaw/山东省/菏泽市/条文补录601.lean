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

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第十二条（节选）　能够在线答复的，应当在线答复；
分句条件义务
-/
def check_53de64e33115_12 : Branch := ⟨.d, "能够在线答复的", "", "在线答复", ""⟩
theorem rule_53de64e33115_12 (e) :
    evaluate check_53de64e33115_12 e = .opposed ↔ Violated check_53de64e33115_12 e :=
  conflict_iff _ _
example : tests check_53de64e33115_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第十九条（节选）　市场主体作出的承诺符合办理条件的，有关部门应当直接办理并作出决定；
分句条件义务
-/
def check_0a599f01b7f1_19 : Branch := ⟨.d, "市场主体作出的承诺符合办理条件的", "有关部门", "直接办理并作出决定", ""⟩
theorem rule_0a599f01b7f1_19 (e) :
    evaluate check_0a599f01b7f1_19 e = .opposed ↔ Violated check_0a599f01b7f1_19 e :=
  conflict_iff _ _
example : tests check_0a599f01b7f1_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第三十五条（节选）　同一部门实施的多项检查能够合并进行的，应当合并进行；
分句条件义务
-/
def check_0a599f01b7f1_35 : Branch := ⟨.d, "同一部门实施的多项检查能够合并进行的", "", "合并进行", ""⟩
theorem rule_0a599f01b7f1_35 (e) :
    evaluate check_0a599f01b7f1_35 e = .opposed ↔ Violated check_0a599f01b7f1_35 e :=
  conflict_iff _ _
example : tests check_0a599f01b7f1_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第三十二条（节选）　热用户选择向供热企业直接交纳热费的，供热企业不得拒绝。
分句条件禁止
-/
def check_bc7809cddabc_32 : Branch := ⟨.b, "热用户选择向供热企业直接交纳热费的", "供热企业", "拒绝", ""⟩
theorem rule_bc7809cddabc_32 (e) :
    evaluate check_bc7809cddabc_32 e = .opposed ↔ Violated check_bc7809cddabc_32 e :=
  conflict_iff _ _
example : tests check_bc7809cddabc_32 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第十二条（节选）　已经建成的，应当限期拆除或者关闭。
分句条件义务
-/
def check_b2a94ee0afa3_12 : Branch := ⟨.d, "已经建成的", "", "限期拆除或者关闭", ""⟩
theorem rule_b2a94ee0afa3_12 (e) :
    evaluate check_b2a94ee0afa3_12 e = .opposed ↔ Violated check_b2a94ee0afa3_12 e :=
  conflict_iff _ _
example : tests check_b2a94ee0afa3_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第十六条（节选）　非开挖施工的，地下管线建设单位应当对其走向、埋深等进行管线三维测绘定位，并对其真实性、准确性负责。
条件下的两项义务
-/
def check_8097b877f607_16 : Branch := ⟨.dd, "非开挖施工的", "地下管线建设单位", "对其走向、埋深等进行管线三维测绘定位", "对其真实性、准确性负责"⟩
theorem rule_8097b877f607_16 (e) :
    evaluate check_8097b877f607_16 e = .opposed ↔ Violated check_8097b877f607_16 e :=
  conflict_iff _ _
example : tests check_8097b877f607_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第二十条（节选）　地下管线工程施工前，地下管线建设单位应当将施工图设计文件送审查机构进行审查，并依法办理建设施工许可。
条件下的两项义务
-/
def check_8097b877f607_20 : Branch := ⟨.dd, "地下管线工程施工前", "地下管线建设单位", "将施工图设计文件送审查机构进行审查", "依法办理建设施工许可"⟩
theorem rule_8097b877f607_20 (e) :
    evaluate check_8097b877f607_20 e = .opposed ↔ Violated check_8097b877f607_20 e :=
  conflict_iff _ _
example : tests check_8097b877f607_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第五十一条（节选）　对未取得乡村建设规划许可证或者未按照乡村建设规划许可证的内容进行建设的，城乡规划执法部门或者镇（乡）人民政府应当及时依法查处。
分句条件义务
-/
def check_9565b474d907_51 : Branch := ⟨.d, "对未取得乡村建设规划许可证或者未按照乡村建设规划许可证的内容进行建设的", "城乡规划执法部门或者镇（乡）人民政府", "及时依法查处", ""⟩
theorem rule_9565b474d907_51 (e) :
    evaluate check_9565b474d907_51 e = .opposed ↔ Violated check_9565b474d907_51 e :=
  conflict_iff _ _
example : tests check_9565b474d907_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第二十五条（节选）　不能及时补装、更换或者正位的，应当采取避险措施；
分句条件义务
-/
def check_8a8b041c14cb_25 : Branch := ⟨.d, "不能及时补装、更换或者正位的", "", "采取避险措施", ""⟩
theorem rule_8a8b041c14cb_25 (e) :
    evaluate check_8a8b041c14cb_25 e = .opposed ↔ Violated check_8a8b041c14cb_25 e :=
  conflict_iff _ _
example : tests check_8a8b041c14cb_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第四十二条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_27cc98f88101_42 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_27cc98f88101_42 (e) :
    evaluate check_27cc98f88101_42 e = .opposed ↔ Violated check_27cc98f88101_42 e :=
  conflict_iff _ _
example : tests check_27cc98f88101_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
原文节选
第五条（节选）　有关部门在办理市场主体登记、婚姻登记、户籍登记、产权登记、殡葬登记等业务时，应当通过发放告知书、设立告知牌等形式，开展依法燃放烟花爆竹的宣传教育。
分句条件义务
-/
def check_2939248d8d4e_5 : Branch := ⟨.d, "有关部门在办理市场主体登记、婚姻登记、户籍登记、产权登记、殡葬登记等业务时", "", "通过发放告知书、设立告知牌等形式，开展依法燃放烟花爆竹的宣传教育", ""⟩
theorem rule_2939248d8d4e_5 (e) :
    evaluate check_2939248d8d4e_5 e = .opposed ↔ Violated check_2939248d8d4e_5 e :=
  conflict_iff _ _
example : tests check_2939248d8d4e_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第三十三条（节选）　收益资金由业主委员会自行管理的，应当以业主委员会名义开设账户，接受社区居民委员会的监督。
分句条件义务
-/
def check_1eda1e2d04f7_33 : Branch := ⟨.d, "收益资金由业主委员会自行管理的", "", "以业主委员会名义开设账户，接受社区居民委员会的监督", ""⟩
theorem rule_1eda1e2d04f7_33 (e) :
    evaluate check_1eda1e2d04f7_33 e = .opposed ↔ Violated check_1eda1e2d04f7_33 e :=
  conflict_iff _ _
example : tests check_1eda1e2d04f7_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第十八条（节选）　涉及历史文化名城、名镇、名村、街区或者文化生态名镇、名村的，应当执行有关法律、法规的规定，并协调好物质文化遗产保护与非物质文化遗产保护的关系。
条件下的两项义务
-/
def check_051a3892848a_18 : Branch := ⟨.dd, "涉及历史文化名城、名镇、名村、街区或者文化生态名镇、名村的", "", "执行有关法律、法规的规定", "协调好物质文化遗产保护与非物质文化遗产保护的关系"⟩
theorem rule_051a3892848a_18 (e) :
    evaluate check_051a3892848a_18 e = .opposed ↔ Violated check_051a3892848a_18 e :=
  conflict_iff _ _
example : tests check_051a3892848a_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
